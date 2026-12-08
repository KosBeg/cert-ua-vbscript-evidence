"""Measure the effect of printing a genuine nested numeric conversion as a literal."""

import argparse
from collections import Counter
import csv
import hashlib
import json
from pathlib import Path
import re
import sys

sys.path.insert(0,str(Path(__file__).resolve().parent))
from allowlist import check_expression
from guarded_ir import analyze
from vbs_differential import parse_wine, vbs_for


CONVERSION = re.compile(r'CLng\("&H([0-9A-Fa-f]{1,8})"\)',re.I)
SOURCE_SHA = "f76254d626993e4ae656ca4d7a3571de23644ec1d3c161331d734e64e894852e"


def read_csv(path):
    with path.open(encoding="utf-8",newline="") as f:
        return list(csv.DictReader(f))


def prepare(root):
    sources=[r for r in read_csv(root/"scalar/positions.csv") if r["sha256"]==SOURCE_SHA]
    known=Counter(r["expression"] for r in read_csv(root/"native/supplementary-map/intermediate.csv"))
    statements=Counter()
    queries=[]
    evidence=[]
    for i, pos in enumerate(sources,1):
        source=pos["expr"]
        if hashlib.sha256(source.encode("ascii")).hexdigest()!=pos["span_sha256"]:
            raise ValueError("source scalar digest mismatch")
        matches=list(CONVERSION.finditer(source))
        if len(matches)!=1:
            raise ValueError("either missing or ambiguous inner conversion")
        match=matches[0]
        statements[match.group()]+=1
        term=str(int(match[1],16))
        if not 0<=int(term)<2**31:
            raise ValueError("literal outside modeled integer range")
        a,b=match.span()
        numeric=source[:a]+term+source[b:]
        explicit=source[:a]+f"CLng({term})"+source[b:]
        for text in (source,numeric,explicit):
            check_expression(text,"numeric")
        original,_=analyze(source,{})
        predicted,_=analyze(numeric,{})
        inner_id,plain_id,typed_id=(f"{tag}{i:04d}" for tag in "ipt")
        queries.extend(((inner_id,match.group(),term),(plain_id,source,numeric),(typed_id,source,explicit)))
        evidence.append({"site":pos["site_id"],"span_sha256":pos["span_sha256"],
                         "root_operation":"division" if "/" in source else "addition_or_subtraction",
                         "queries":{"inner":inner_id,"bare_outer":plain_id,"typed_outer":typed_id},
                         "numeric_equals_in_model":original.v==predicted.v,
                         "subtype_equals_in_model":original.tag==predicted.tag})
    if statements!=known or len(sources)!=188:
        raise ValueError("source and measured inner expressions do not correspond")
    return queries,evidence


def audit(paths,evidence):
    measurements={}
    engines=set()
    for p in paths:
        engine,record=parse_wine(p.read_bytes())
        if engine is None or record.keys() & measurements.keys():
            raise ValueError("incomplete or overlapping measurement batches")
        engines.add(engine["engine"])
        measurements.update(record)
    if len(engines)!=1 or measurements.keys()!={k for e in evidence for k in e["queries"].values()}:
        raise ValueError("native scope or source coverage is different")
    groups=Counter()
    for e in evidence:
        rows={k:measurements[q] for k,q in e["queries"].items()}
        if any(r["src_err"]!="0" or r["rhs_err"]!="0" for r in rows.values()):
            raise ValueError("at least one scalar query failed")
        if (rows["bare_outer"]["eq"]=="True")!=e["numeric_equals_in_model"] or (
            (rows["bare_outer"]["vartype_eq"]=="True")!=e["subtype_equals_in_model"]
        ):
            raise ValueError("outer observation disagrees with the static model")
        for key,value in rows.items():
            groups[e["root_operation"],key,value["eq"],value["vartype_eq"]]+=1
    r=[{"operation":o,"query":q,"same_number":n,"same_subtype":t,"positions":count}
       for (o,q,n,t),count in sorted(groups.items())]
    return {"engine":next(iter(engines)),"groups":r}


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--root",type=Path,default=Path(__file__).resolve().parents[1])
    p.add_argument("--probe-dir",type=Path)
    p.add_argument("--log",type=Path,action="append",default=[])
    p.add_argument("--out",type=Path,required=True)
    a=p.parse_args()
    queries,evidence=prepare(a.root)
    if a.probe_dir:
        a.probe_dir.mkdir(parents=True,exist_ok=True)
        for n in range(0,len(queries),90):
            f=a.probe_dir/f"typed-lrewrite-{1+n//90:02d}.vbs"
            f.write_bytes(vbs_for(queries[n:n+90]).encode("ascii"))
    out={"positions":evidence,"measurements":audit(a.log,evidence) if a.log else None}
    a.out.write_text(json.dumps(out,indent=2)+"\n",encoding="utf-8")


if __name__=="__main__":
    main()
