"""Compare a type-aware AST and typed instructions using identical serialization."""

from dataclasses import asdict
import argparse
import csv
import hashlib
import json
from pathlib import Path
import re
import sys

sys.path.insert(0,str(Path(__file__).resolve().parent))

from benchmark import Abstain, VbError, Val, INT, reference_eval, format_value
from guarded_ir import analyze, render_candidate

EMITTED = re.compile(r"(?:-?\d{1,16}(?:\.\d{1,16})?|(?:CInt|CLng)\(-?\d{1,10}\))\Z")
POLICIES = ("numeric-literal", "explicit-type")


def main():
    p=argparse.ArgumentParser(description=__doc__)
    for k in ("positions","runner","out"):
        p.add_argument("--"+k,type=Path,required=True)
    args=p.parse_args()
    args.out.mkdir(parents=True,exist_ok=True)
    sys.path.insert(0,str(args.runner.resolve()))
    from allowlist import check_expression
    from vbs_differential import vbs_for
    records=[]
    mapping={}
    queries=[]
    with args.positions.open(encoding="utf-8",newline="") as f:
        for row in csv.DictReader(f):
            text=row["expr"]
            if hashlib.sha256(text.encode("ascii")).hexdigest()!=row["span_sha256"]:
                raise ValueError(f"invalid expression origin: {row['site_id']}")
            bound=row["kind"]=="increment_known"
            check_expression(text,"conditional" if bound else "numeric")
            ref_status,ref_value,ref_tag,ref_reason=reference_eval(row)
            obs={k:row[k] for k in ("site_id","report_id","sha256","kind","expr","span_sha256")}
            obs.update(ast_status=ref_status, ast_type=ref_tag, ast_value=ref_value, ast_note=ref_reason,
                       binding="waited=Integer(0)" if bound else "")
            try:
                ir,steps=analyze(text,{"waited":Val(INT,0)} if bound else {})
                obs.update(ir_status="ok", ir_value=format_value(ir), ir_type=ir.tag,
                           instruction_count=len(steps), trace=[asdict(s) for s in steps])
            except (Abstain,VbError) as e:
                obs.update(ir_status="abstain" if isinstance(e,Abstain) else "error",ir_note=str(e))
            outputs={}
            if obs["ir_status"]=="ok" and ref_status=="ok":
                ast=Val(ref_tag, float(ref_value) if ref_tag=="Double" else int(ref_value))
                for mode in POLICIES:
                    for method,val in (("ast",ast),("ir",ir)):
                        try:
                            candidate=render_candidate(val,mode)
                        except Abstain as err:
                            outputs[f"{method}/{mode}"]={"status":"abstain","reason":str(err)}
                            continue
                        if not EMITTED.fullmatch(candidate):
                            raise ValueError("emitter produced an out-of-domain rendering")
                        key=(row["site_id"],candidate)
                        if key not in mapping:
                            mapping[key]=f"m{len(mapping)+1:04d}"
                            queries.append((mapping[key],text,candidate))
                        outputs[f"{method}/{mode}"]={"status":"candidate","text":candidate,"query":mapping[key]}
            obs["emission"]=outputs
            records.append(obs)
    (args.out/"records.json").write_text(json.dumps(records,indent=2)+"\n",encoding="utf-8")
    with (args.out/"paired-queries.csv").open("w", newline="", encoding="ascii") as f:
        w=csv.writer(f);w.writerow(("query","original","candidate"));w.writerows(queries)
    for n in range(0,len(queries),90):
        (args.out/f"typed-{1+n//90:02d}.vbs").write_bytes(vbs_for(queries[n:n+90]).encode("ascii"))
    print(len(records),"authentic positions;",len(queries),"distinct paired observation queries")

if __name__=="__main__":
    main()
