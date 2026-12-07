"""Check native Microsoft WSH against the previous Wine scalar observations."""

import argparse
from collections import Counter
import csv
from decimal import Decimal
import json
from pathlib import Path
import sys

def rows(path):
    with path.open(encoding="utf-8",newline="") as f:
        return list(csv.DictReader(f))

def aggregate(paths,parse):
    measurements={}
    engines=[]
    for p in paths:
        engine,records=parse(p.read_bytes())
        if not engine or measurements.keys() & records.keys():
            raise ValueError("missing engine or repeated query")
        engines.append(engine)
        measurements.update(records)
    if not measurements or any(x!=engines[0] for x in engines):
        raise ValueError("mismatched runtime across batches")
    return measurements,engines[0]

def number_and_tag(obs,prior):
    return obs["typename"]+"("+obs["vartype"]+")"==prior["src_subtype"] and Decimal(obs["cstr"])==Decimal(prior["src_value"])

def main():
    p=argparse.ArgumentParser(description=__doc__)
    for k in ("runner","evidence","results","mapping","out"):
        p.add_argument("--"+k,type=Path,required=True)
    p.add_argument("--extra", type=Path)
    a=p.parse_args()
    sys.path.insert(0,str(a.runner.resolve()))
    from vbs_differential import parse_wine
    prior=a.evidence
    data=json.loads(a.mapping.read_text())
    responses,engine=aggregate(sorted(a.results.glob("neutral-*.txt")),parse_wine)
    if responses.keys()!=data.keys():
        raise ValueError("unexpected native query coverage")
    measured={(v["site_id"],v["tool_rhs"]):responses[key] for key,v in data.items()}
    sources=rows(prior/"scalar/source-wine.csv")
    same_src=0
    source_delta=[]
    for r in sources:
        n=measured[r["site_id"],None]
        if n["src_err"]=="0" and number_and_tag(n["src"],r):
            same_src+=1
        else:
            source_delta.append({"site_id":r["site_id"],"wine_value":r["src_value"],"wine_tag":r["src_subtype"],"native":n["src"]})
    all_tool=[]
    counts={}
    for t in rows(prior/"scalar/vbSparkle.csv"):
        old=t["verdict"] or t["status"]
        if t["status"] in ("constant_output","rewritten_expression"):
            obs=measured[t["site_id"],t["tool_rhs"]]
            if obs["rhs_err"]!="0" or obs["src_err"]!="0":
                new="runtime_error"
            elif obs["eq"]=="False":new="VALUE_DIFFERS"
            elif obs["vartype_eq"]=="False":new="VALUE_EQUAL_SUBTYPE_CHANGED"
            else:new="VALUE_AND_SUBTYPE_PRESERVED"
            outputs={"source_value":obs["src"]["cstr"],"source_type":obs["src"]["typename"],
                     "output_value":obs["rhs"]["cstr"],"output_type":obs["rhs"]["typename"],
                     "source_error":obs["src_err"],"output_error":obs["rhs_err"]}
        else:
            new=t["status"];outputs={}
        counts.setdefault(t["version"]+"/"+t["mode"],Counter())[new]+=1
        all_tool.append({"site_id":t["site_id"],"version":t["version"],"mode":t["mode"],"wine":old,"native":new,**outputs})
    chr_expected=rows(prior/"consumers/all/comparisons.csv")
    actual=[r.split() for r in (a.results/"consumers.txt").read_text().splitlines()]
    if [int(v[0]) for v in actual]!=list(range(len(chr_expected))):
        raise ValueError("unexpected native Chr coverage")
    matched=sum(v[1]=="True" for v in actual)
    summary={"native_environment":engine,"native_probes":len(responses),"source_positions":len(sources),
             "matching_Wine_number_and_tag":same_src,"src_differences":source_delta,"tool_comparisons":counts,
             "tool_policy_disagreements":[x for x in all_tool if x["wine"]!=x["native"]],
             "chr_distinct_pairs":len(chr_expected),"chr_native_outputs_equal":matched}
    if a.extra:
        sections={}
        for folder in ("intermediate","figure"):
            logs,_=aggregate([a.results/(folder+".txt")],parse_wine)
            m={v["site_id"]: logs[v["query"]] for v in rows(a.extra/(folder+".csv"))}
            count=len(m)
            w={v["site_id"]:v for v in rows(prior/f"{folder}/source-wine.csv")}
            if m.keys()!=w.keys():
                raise ValueError("measurement mismatch: "+folder)
            sections[folder]={"total":count,"same_as_Wine":sum(n["src_err"]=="0" and number_and_tag(n["src"],w[k]) for k,n in m.items())}
        summary["additional_source_positions"]=sections
    a.out.mkdir(parents=True,exist_ok=True)
    (a.out/"summary.json").write_text(json.dumps(summary,indent=2)+"\n")
    (a.out/"comparison.json").write_text(json.dumps(all_tool,indent=2)+"\n")
    print(json.dumps({k:v for k,v in summary.items() if k not in ("src_differences","tool_policy_disagreements","tool_comparisons")}))
    print("Different host verdicts:",len(summary["tool_policy_disagreements"]))

if __name__=="__main__":main()
