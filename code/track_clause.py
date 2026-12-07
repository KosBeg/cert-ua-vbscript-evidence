"""Observe the scalar state after each of two source-derived assignments and each tool rendering."""
import argparse,csv,json,re,sys
from pathlib import Path
from tempfile import TemporaryDirectory
from types import SimpleNamespace

def main():
    pa=argparse.ArgumentParser(description=__doc__)
    for k in ('clauses','runner','wine-root','out'):pa.add_argument('--'+k,type=Path,required=True)
    a=pa.parse_args();sys.path.insert(0,str(a.runner.resolve()))
    from vbs_differential import Wine,Sandbox
    from allowlist import check_expression,is_constant_literal
    src=list(csv.DictReader(a.clauses.open(encoding='utf-8',newline='')));texts={'source':src[0]['input']}
    for r in src:
        if r['input']!=texts['source']:raise ValueError('source differs')
        if r['output']:texts[r['version']+'/'+r['setting']]=r['output']
    lines=['Option Explicit','Dim waited'];keys=[]
    for name,txt in texts.items():
        ss=txt.splitlines()
        if len(ss)!=2:raise ValueError('expected two assignments')
        for i,line in enumerate(ss,1):
            m=re.fullmatch(r'waited = (.+)',line)
            if not m:raise ValueError('unexpected target')
            rhs=m[1]
            if not is_constant_literal(rhs):check_expression(rhs,'conditional')
            keys.append((name,i));lines.append(line)
            lines.append(f'WScript.Echo "{len(keys)}" & vbTab & CStr(waited) & vbTab & VarType(waited) & vbTab & TypeName(waited)')
    a.out.mkdir(exist_ok=True,parents=True);w=Wine(SimpleNamespace(wine_root=a.wine_root,wine=a.wine_root/'usr/bin/wine'),Sandbox(False))
    batch=('\r\n'.join(lines)+'\r\n').encode('ascii');(a.out/'probe.vbs').write_bytes(batch);all_runs=[]
    with TemporaryDirectory(dir=a.out.resolve()) as tmp:
        tmp=Path(tmp);wd=tmp/'script';wd.mkdir();(wd/'probe.vbs').write_bytes(batch)
        for i in (1,2):
            p=tmp/str(i);p.mkdir();z=w.run(p,wd,['cscript.exe','//nologo',r'Z:\work\probe.vbs'],120);z.check_returncode();(a.out/f'run-{i}.stdout').write_bytes(z.stdout)
            obs=[x.split('\t') for x in z.stdout.decode('ascii').splitlines() if x];all_runs.append(obs)
    if all_runs[0]!=all_runs[1] or [x[0] for x in all_runs[0]]!=list(map(str,range(1,len(keys)+1))):raise ValueError('inconsistent or missing output')
    with (a.out/'observations.csv').open('w',newline='',encoding='utf-8') as f:
        wt=csv.writer(f);wt.writerow(['version_setting','step','value','vartype','typename']);wt.writerows([*k,*obs[1:]] for k,obs in zip(keys,all_runs[0]))
if __name__=='__main__':main()
