"""Verify separately measured literal operands of authentic control conditions."""

import argparse
from collections import Counter
import csv
import json
from pathlib import Path
import sys

def main():
    p=argparse.ArgumentParser(description=__doc__)
    for name in ("mapping","runner","wine","native","out"):
        p.add_argument("--"+name,type=Path,required=True)
    a=p.parse_args()
    sys.path.insert(0,str(a.runner.resolve()))
    from vbs_differential import parse_wine
    env_w,wine=parse_wine(a.wine.read_bytes())
    env_n,native=parse_wine(a.native.read_bytes())
    with a.mapping.open(encoding="utf-8",newline="") as f:
        probes=list(csv.DictReader(f))
    if set(wine)!=set(native) or set(wine)!={r["query"] for r in probes}:
        raise ValueError("control operand coverage differs")
    counts=Counter()
    for p in probes:
        q=p["query"]
        w,n=wine[q],native[q]
        if w["src_err"]!="0" or n["src_err"]!="0" or w["src"]!=n["src"]:
            raise ValueError("host disagreement on a control operand")
        counts[(p["report"],p["expression"],n["src"]["typename"])]+=1
    out={"source_positions":len(probes),"matching_hosts":sum(counts.values()),"wine":env_w,"native":env_n,
         "by_report_literal":[{"report":rep,"literal":v,"subtype":t,"positions":ct} for (rep,v,t),ct in sorted(counts.items())]}
    a.out.write_text(json.dumps(out,indent=2)+"\n")
    print(json.dumps(out))
if __name__=="__main__":main()
