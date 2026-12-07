"""Read two genuine assignments, pass them to vbSparkle, and record the emitted text."""
import argparse, csv, hashlib, json, sys
from tempfile import TemporaryDirectory
from pathlib import Path

def main():
    p=argparse.ArgumentParser(description=__doc__)
    for k in ('runner','adapters','dotnet','locators','samples','out'):
        p.add_argument('--'+k, type=Path, required=True)
    a=p.parse_args(); sys.path.insert(0,str(a.runner.resolve()))
    from vbs_differential import Sandbox
    sb=Sandbox(False);a.out.mkdir(parents=True,exist_ok=True)
    cases={}
    for variant in json.loads(a.locators.read_text())['files']:
        raw=(a.samples/variant['rel_path']).read_bytes()
        if hashlib.sha256(raw).hexdigest()!=variant['sha256']:raise ValueError('file digest mismatch')
        lines=[]
        for role,expect in [('init_waited','waited = 0'),('step_waited','waited = waited + 0.5')]:
            site=variant['sites'][role];i=site['byte_offset']
            block=raw[i:i+site['byte_length']]
            if hashlib.sha256(block).hexdigest()!=site['slice_sha256'] or block.decode('ascii')!=expect:raise ValueError(role)
            lines.append(block.decode('ascii'))
        cases.setdefault('\r\n'.join(lines),[]).append(variant['sha256'])
    rows=[]
    with TemporaryDirectory(dir=a.out.resolve()) as d:
        wd=Path(d)
        for n,(source,digests) in enumerate(cases.items()):
            req=[{'key':'original-assignments','mode':'public','text':source}]
            (wd/'case.json').write_text(json.dumps(req))
            for ver in ('1.0.0','1.2.1.1'):
                bindir=(a.adapters/('adapter_'+ver.replace('.','_'))/'bin').resolve()
                for tag,locale,invariant in [('invariant','C','1'),('english','en_US.UTF-8','0'),('ukrainian','uk_UA.UTF-8','0')]:
                    out=wd/'out.json'; out.unlink(missing_ok=True)
                    env={'HOME':'/tmp','PATH':'/usr/bin:/bin','DOTNET_ROOT':'/dotnet','LC_ALL':locale,'DOTNET_SYSTEM_GLOBALIZATION_INVARIANT':invariant,'DOTNET_NOLOGO':'1'}
                    proc=sb.run(['/dotnet/dotnet','/app/adapter.dll','/work/case.json','/work/out.json'],env,maps=[(a.dotnet.resolve().parent,'/dotnet','ro'),(bindir,'/app','ro'),(wd,'/work','rw')],chdir='/work',timeout=60)
                    if proc.returncode or not out.is_file():raise RuntimeError(proc.stderr.decode('utf-8','replace')[:300])
                    obj=json.loads(out.read_text());res=obj['results'][0]
                    (a.out/f'clause-{n}-{ver}-{tag}.json').write_text(json.dumps(obj,ensure_ascii=False,indent=2)+'\n')
                    rows.append((ver,tag,locale,invariant,len(digests),source,res['output'],res.get('exception_type'),res.get('syntax_errors')))
    with (a.out/'clauses.csv').open('w',newline='',encoding='utf-8') as f:
        w=csv.writer(f);w.writerow(['version','setting','requested_locale','invariant','original_files','input','output','exception_type','parser_errors']);w.writerows(rows)
    for r in rows:print(r[0],r[1],repr(r[6]))
if __name__=='__main__':main()
