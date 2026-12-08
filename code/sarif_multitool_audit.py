"""Collect rule diagnostics from Microsoft's validator for the archived SARIF comparisons."""

import argparse
from collections import Counter
import json
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory


DOCUMENTS = {
    "historical geometry":"coordinate-audit/baseline/observations.sarif",
    "paired corrected regions":"coordinate-audit/historical-byte-regions-verified.sarif",
    "corrected primary output":"sites/observations.sarif",
    "historical order with controlled metadata":"cut-audit/historical-order.sarif",
    "verified order":"cut-audit/verified-order.sarif",
    "native state audit":"state-audit/claims.sarif",
    "phase audit":"phase/phase.sarif",
    "region audit":"coordinate-audit/regions.sarif",
    "conditional relative regions":"coordinate-audit/relative-repair/conditional.sarif",
    "independent codeFlow order":"cut-audit/scope/local-order.sarif",
    "calibrated codeFlow order":"cut-audit/scope/calibrated-order.sarif",
    "loop index observations":"cut-audit/loop-observations/loop-flows.sarif",
}


def verify(root,tool):
    records={}
    proc=subprocess.run([str(tool),"version"],capture_output=True,text=True,check=True,timeout=20)
    version=next((line.strip() for line in (proc.stdout+proc.stderr).splitlines() if "5.8.0" in line), None)
    if version is None:
        raise ValueError("the archived validation is pinned to Sarif.Multitool 5.8.0")
    schema=root/"schema/sarif-schema-2.1.0.json"
    with TemporaryDirectory(prefix="sarif-audit-") as temporary:
        for i,(name,path) in enumerate(DOCUMENTS.items()):
            log=Path(temporary)/f"{i+1}.sarif"
            cmd=[str(tool),"validate","--config","default","--rule-kind","Sarif","--json-schema",str(schema),
                 "--output",str(log),str(root/path)]
            result=subprocess.run(cmd,capture_output=True,text=True,check=False,timeout=30)
            if not log.is_file():
                raise ValueError(f"SARIF Multitool did not emit a report for {name}")
            doc=json.loads(log.read_text())
            counts=Counter((r["ruleId"],r.get("level","warning")) for run in doc["runs"] for r in run.get("results",[]))
            records[name]={"document":path,"exit":result.returncode,
                           "diagnostics":[{"rule":r,"level":level,"count":n} for (r,level),n in sorted(counts.items())]}
    return {"tool":version,"configuration":"default","rule_kind":"Sarif","documents":records}


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--tool",type=Path,required=True)
    p.add_argument("--out",type=Path,required=True)
    args=p.parse_args()
    root=Path(__file__).resolve().parents[1]
    args.out.write_text(json.dumps(verify(root,args.tool.resolve()),indent=2)+"\n",encoding="utf-8")


if __name__ == "__main__":
    main()
