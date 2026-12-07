"""Run deterministic, prepared scalar batches under Wine in two fresh sandboxes."""
import argparse
import csv
import re
from pathlib import Path
import sys
from tempfile import TemporaryDirectory
from types import SimpleNamespace

def main():
    p=argparse.ArgumentParser(description=__doc__)
    for key in ("probe-dir","runner","wine-root","out"):
        p.add_argument("--"+key, type=Path,required=True)
    a=p.parse_args()
    sys.path.insert(0,str(a.runner.resolve()))
    from vbs_differential import Sandbox,Wine,parse_wine
    win=Wine(SimpleNamespace(wine_root=a.wine_root,wine=a.wine_root/'usr/bin/wine'),Sandbox(False))
    a.out.mkdir(parents=True,exist_ok=True)
    from allowlist import check_expression
    from vbs_differential import vbs_for
    with (a.probe_dir/"paired-queries.csv").open(encoding="ascii",newline="") as f:
        pairs=list(csv.DictReader(f))
    query_ids=set()
    checked=[]
    for row in pairs:
        key=row["query"];original=row["original"];candidate=row["candidate"]
        if key in query_ids or not re.fullmatch(r"m[0-9]{4}",key):
            raise ValueError("invalid scalar query id")
        query_ids.add(key)
        check_expression(original,"conditional" if "waited" in original.lower() else "numeric")
        check_expression(candidate,"numeric")
        checked.append((key,original,candidate))
    raw=vbs_for(checked).encode("ascii")
    with TemporaryDirectory(dir=a.out.resolve()) as d:
        root=Path(d);tmp=root/'isolated';tmp.mkdir();(tmp/'scalars.vbs').write_bytes(raw)
        for i in (1,2):
            state=root/f'run-{i}';state.mkdir()
            z=win.run(state,tmp,['cscript.exe','//nologo','//T:90',r'Z:\work\scalars.vbs'],140)
            (a.out/f'wine-{i}.stdout').write_bytes(z.stdout);(a.out/f'wine-{i}.stderr').write_bytes(z.stderr)
            z.check_returncode()
            engine,values=parse_wine(z.stdout)
            if len(values)!=raw.count(b'WScript.Echo "R"'):raise ValueError("incomplete observation")
            print(i,engine,len(values))

if __name__=="__main__":main()
