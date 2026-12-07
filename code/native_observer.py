"""Record source and published scalar rewrites with a native Windows Script Host."""
import csv
import hashlib
import json
import os
import platform
import subprocess
import sys
from pathlib import Path
from tempfile import TemporaryDirectory
import argparse

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root',type=Path,default=Path(__file__).resolve().parents[1])
    parser.add_argument('--out',type=Path,required=True)
    parser.add_argument('--prepare-only',action='store_true',help='write the neutral observation batches without running a host')
    args=parser.parse_args();args.out.mkdir(parents=True,exist_ok=True)
    sys.path.insert(0,str(Path(__file__).resolve().parent))
    from vbs_differential import load_sites, vbs_for, parse_wine
    from allowlist import is_constant_literal, check_expression
    sites,_=load_sites(args.root/'scalar/wine-input.csv',500)
    if any(not s['accepted'] for s in sites):raise ValueError('source outside numeric grammar')
    by={s['site_id']:s for s in sites};targets={k:{None} for k in by}
    for r in csv.DictReader((args.root/'scalar/vbSparkle.csv').open(encoding='utf-8',newline='')):
        if r['status'] not in ('constant_output','rewritten_expression'):continue
        rhs=r['tool_rhs'];s=by[r['site_id']]
        if not is_constant_literal(rhs):check_expression(rhs,s['kind'])
        targets[s['site_id']].add(rhs)
    mapping={};items=[]
    for k in sorted(by):
        for rhs in sorted(targets[k],key=lambda v:v or ''):
            token=f'q{len(items)+1:04d}'
            items.append((token,by[k]['expr'],rhs))
            mapping[token]={'site_id':k,'source':by[k]['expr'],'tool_rhs':rhs}
    with (args.out/'mapping.json').open('w',encoding='utf-8') as f:json.dump(mapping,f,indent=2)
    batches=[]
    for i in range(0,len(items),90):
        path=args.out/f'neutral-{1+i//90:02d}.vbs'
        path.write_bytes(vbs_for(items[i:i+90]).encode('ascii'));batches.append(path)
    if args.prepare_only:
        print(len(sites),'authentic sites;',len(items),'source / paired queries');return
    if os.name!='nt':raise SystemExit('To observe native semantics, run on a Windows host.')
    import winreg
    try:
        key=winreg.OpenKey(winreg.HKEY_LOCAL_MACHINE,r'SOFTWARE\Wine')
    except FileNotFoundError:pass
    else:
        winreg.CloseKey(key);raise SystemExit('Wine detected; this run is for native observations.')
    system=Path(os.environ['SystemRoot'])/'System32';exe=system/'cscript.exe'
    manifest={'host':'native Windows','os':platform.platform(),'python':sys.version.split()[0],'host_binaries':{},'engines':[]}
    for f in (exe,system/'vbscript.dll'):
        manifest['host_binaries'][f.name]=hashlib.sha256(f.read_bytes()).hexdigest()
    seen={}
    for i,b in enumerate(batches,1):
        proc=subprocess.run([str(exe),'//nologo','//T:60',str(b.resolve())],capture_output=True,timeout=90)
        (args.out/f'host-{i:02d}.stdout').write_bytes(proc.stdout)
        (args.out/f'host-{i:02d}.stderr').write_bytes(proc.stderr)
        proc.check_returncode()
        engine,obs=parse_wine(proc.stdout)
        if not engine:raise ValueError('missing engine identifier')
        manifest['engines'].append(engine);seen.update(obs)
    if seen.keys()!=mapping.keys():raise ValueError('incomplete native observations')
    (args.out/'environment.json').write_text(json.dumps(manifest,indent=2),encoding='utf-8')
    (args.out/'observations.json').write_text(json.dumps(seen,indent=2),encoding='utf-8')
    print(len(seen),'native observations')
if __name__=='__main__':main()
