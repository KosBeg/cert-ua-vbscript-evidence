"""Check only the Boolean observation at authentic immediately enclosing Chr calls."""
import argparse
import csv
import hashlib
import re
import sys
from pathlib import Path
from tempfile import TemporaryDirectory

def records(path):
    with open(path, encoding='utf-8', newline='') as stream:
        return list(csv.DictReader(stream))

def main():
    p=argparse.ArgumentParser(description=__doc__)
    for key in ('sites','results','inventory','samples','runner','out','wine-root'):
        p.add_argument('--'+key, required=True, type=Path)
    p.add_argument('--all-folded-consumers',action='store_true',help='also check exact printed literals at every supported immediate character consumer')
    args=p.parse_args()
    sys.path.insert(0,str(args.runner.resolve()))
    from allowlist import check_expression, is_constant_literal
    from vbs_differential import Wine, Sandbox
    from types import SimpleNamespace
    inventory={r['md5']:r for r in records(args.inventory)}
    sites={r['site_id']:r for r in records(args.sites)}
    selected={}
    for row in records(args.results):
        if row['mode']!='assign' or (row['status']!='constant_output' if args.all_folded_consumers else row['verdict']!='VALUE_DIFFERS'):
            continue
        s=sites[row['site_id']]
        if args.all_folded_consumers and s['kind']!='chr_arg':continue
        sid=s['site_id']
        if args.all_folded_consumers:
            fp='|'.join(s[k] for k in ('report_id','sha256','start','end','span_sha256'))
            sid='s-'+hashlib.sha256(fp.encode('ascii')).hexdigest()[:32]
        key=(sid, row['tool_rhs'])
        if key in selected:
            selected[key]['versions'].append(row['version'])
            continue
        expr=row['expr']
        if s['kind']!='chr_arg' or expr!=s['expr'] or not is_constant_literal(row['tool_rhs']):
            raise ValueError('unexpected consumer or tool output')
        check_expression(expr,'numeric')
        f=inventory[s['md5']]
        raw=(args.samples/f['local_filename']).read_bytes()
        start,end=int(s['start']),int(s['end'])
        if hashlib.sha256(raw).hexdigest()!=s['sha256'] or raw[start:end]!=expr.encode('ascii'):
            raise ValueError('source bytes mismatch')
        # Verify the actual call name, opening parenthesis, and matching right boundary.
        left=re.search(rb'\b(ChrW?)\s*\(\s*$',raw[max(0,start-20):start],re.I)
        if left is None or not re.match(rb'\s*\)',raw[end:end+20]):
            raise ValueError('no immediate source consumer')
        selected[key]={'name':left[1].decode('ascii'),'expr':expr,'rhs':row['tool_rhs'],'versions':[row['version']]}
    if not selected:
        raise ValueError('no eligible observations')
    args.out.mkdir(parents=True,exist_ok=True)
    names=sorted(selected) if args.all_folded_consumers else list(selected)
    lines=['Option Explicit']
    for i,key in enumerate(names):
        t=selected[key];call=t['name']
        lines.append(f'WScript.Echo "{i} " & CStr({call}({t["expr"]}) = {call}({t["rhs"]}))')
    probe=('\r\n'.join(lines)+'\r\n').encode('ascii')
    (args.out/'equals.vbs').write_bytes(probe)
    wine=Wine(SimpleNamespace(wine_root=args.wine_root, wine=args.wine_root/'usr/bin/wine'),Sandbox(False))
    repeats=[]
    with TemporaryDirectory(dir=args.out.resolve()) as work:
        wd=Path(work);scripts=wd/'probes';scripts.mkdir();(scripts/'equals.vbs').write_bytes(probe)
        for run in (1,2):
            state=wd/str(run);state.mkdir()
            proc=wine.run(state,scripts,['cscript.exe','//nologo','//T:20',r'Z:\work\equals.vbs'],120)
            (args.out/f'wine-{run}.stderr').write_bytes(proc.stderr)
            proc.check_returncode()
            (args.out/f'wine-{run}.stdout').write_bytes(proc.stdout)
            answers=[line.strip().split() for line in proc.stdout.decode('ascii').splitlines() if line.strip()]
            if [x[0] for x in answers]!=list(map(str,range(len(names)))) or any(x[1] not in ('True','False') for x in answers):
                raise ValueError('incomplete Boolean responses')
            repeats.append([x[1] for x in answers])
    with (args.out/'comparisons.csv').open('w',newline='',encoding='utf-8') as f:
        writer=csv.writer(f);writer.writerow(['site_id','numeric_tool_rhs','source_consumer','versions','wine_1_equal','wine_2_equal'])
        for i,key in enumerate(names):
            t=selected[key];writer.writerow([*key,t['name'],';'.join(t['versions']),repeats[0][i],repeats[1][i]])
    print(len(names), 'source positions;',sum(x=='True' for x in repeats[0]),'equal consumer results; repeat agrees:',repeats[0]==repeats[1])
if __name__=='__main__': main()
