"""Recompute numeric round-trip success, separately from subtype preservation."""

import argparse
from collections import Counter
import csv
import json
from pathlib import Path
import sys


def corpus_log(files, parse_wine):
    all_values={}
    environment=None
    for f in files:
        engine,rows=parse_wine(f.read_bytes())
        if not engine or all_values.keys() & rows.keys():
            raise ValueError("duplicate measurements or missing engine identity")
        if environment is None:
            environment=engine
        elif environment!=engine:
            raise ValueError("inconsistent native/Wine environment")
        all_values.update(rows)
    return environment,all_values


def collect(records, passed):
    rows=[]
    for rec in records:
        for cell,emission in rec["emission"].items():
            def host_status(rows):
                if emission["status"]!="candidate":
                    return "emitter_abstention"
                row=rows[emission["query"]]
                if row["src_err"]!="0" or row["rhs_err"]!="0":
                    return "runtime_error"
                if row["eq"]!="True":
                    return "different_value"
                if row["vartype_eq"]!="True":
                    return "same_value_different_type"
                return "same_value_and_type"

            probe=emission.get("query")
            for host,values in passed.items():
                observation=values.get(probe) if probe else None
                rows.append({"site_id":rec["site_id"],"report_id":rec["report_id"],"kind":rec["kind"],
                             "host":host,"method":cell.split("/")[0],"policy":cell.split("/")[1],
                             "source":rec["expr"],"emitted":emission.get("text",""),
                             "source_value":observation["src"]["cstr"] if observation else "",
                             "source_type":observation["src"]["typename"] if observation else "",
                             "emitted_value":observation["rhs"]["cstr"] if observation else "",
                             "emitted_type":observation["rhs"]["typename"] if observation else "",
                             "verdict":host_status(values)})
    return rows


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    for name in ("records","runner","out"):
        parser.add_argument("--"+name,type=Path,required=True)
    parser.add_argument("--wine",action="append",type=Path,required=True)
    parser.add_argument("--native",action="append",type=Path)
    a=parser.parse_args()
    sys.path.insert(0,str(a.runner.resolve()))
    from vbs_differential import parse_wine
    records=json.loads(a.records.read_text())
    es=[]
    for f in a.wine:
        es.append(corpus_log([f],parse_wine))
    if len(es)<2 or len(set(json.dumps(x,sort_keys=True) for x in es))!=1:
        raise ValueError("Wine repeat disagreement")
    logs={"wine":es[0][1]}
    env={"wine":es[0][0]}
    if a.native:
        env["native"],logs["native"]=corpus_log(a.native,parse_wine)
    for host,values in logs.items():
        want={t["query"] for r in records for t in r["emission"].values() if t["status"]=="candidate"}
        if want!=values.keys():
            raise ValueError(f"{host}: missing or extraneous observation")
    rows=collect(records,logs)
    a.out.mkdir(parents=True,exist_ok=True)
    with (a.out/"comparison.csv").open("w",encoding="utf-8",newline="") as f:
        writer=csv.DictWriter(f,list(rows[0]));writer.writeheader();writer.writerows(rows)
    groups={}
    for r in rows:
        st=r["host"]+"/"+r["method"]+"/"+r["policy"]
        groups.setdefault(st,Counter())[r["verdict"]]+=1
    matched=sum(v["ast_status"]==v["ir_status"]=="ok" and (v["ast_value"],v["ast_type"])==(v["ir_value"],v["ir_type"]) for v in records)
    report={"positions":len(records),"typed_ast_ir_agreement":matched,"hosts":env,"outcomes":groups}
    (a.out/"summary.json").write_text(json.dumps(report,indent=2)+"\n")
    print(json.dumps(report))

if __name__=="__main__":main()
