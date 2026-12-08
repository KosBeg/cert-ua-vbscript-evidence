"""Reproduce both editions' summaries and inspect the matching native journals."""

import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

def main():
    root=Path(__file__).resolve().parents[1]
    previous=root/"native/run-1"
    native=root/"native/run-2"
    common=[p for p in previous.glob("*.txt") if p.name not in ("host.txt","status.txt")]
    if len(common)!=15 or any(p.read_bytes()!=(native/p.name).read_bytes() for p in common):
        raise ValueError("native repeat does not match the first set of measurements")
    if not (native/"host.txt").read_bytes().strip().startswith(b"Microsoft Windows [Version 10.0.20348.587]"):
        raise ValueError("wrong native environment")
    def phase_values(file):
        return [line for line in file.read_bytes().splitlines() if not line.startswith(b"ENV\t")]
    if phase_values(root/"phase/wine.stdout")!=phase_values(native/"phase.txt"):
        raise ValueError("phase host observations differ")
    def run(file,*args):
        return subprocess.run([sys.executable,"-IB",str(root/"code"/file),*map(str,args)],check=True,capture_output=True)
    def same(left,right):
        if json.loads(left.read_text())!=json.loads(right.read_text()):
            raise ValueError(f"repeated calculation differs: {left.name}")
    with TemporaryDirectory(prefix="cert-reproduce-") as tmp:
        work=Path(tmp)
        run("verify.py","--out",work/"base.json")
        same(root/"summary.json",work/"base.json")
        run("typed_experiment.py","--positions",root/"scalar/positions.csv","--runner",root/"code","--out",work/"typed")
        same(work/"typed/records.json",root/"typed-ir/records.json")
        args=[v for f in sorted(native.glob("typed-*.txt")) for v in ("--native",f)]
        run("summarize_typed.py","--records",work/"typed/records.json","--runner",root/"code",
            "--out",work/"comp","--wine",root/"typed-ir/wine-1.stdout","--wine",root/"typed-ir/wine-2.stdout",*args)
        same(work/"comp/summary.json",root/"typed-ir/summary.json")
        if (work/"comp/comparison.csv").read_bytes()!=(root/"typed-ir/comparison.csv").read_bytes():
            raise ValueError("typed comparison differs")
        run("compare_windows.py","--runner",root/"code","--evidence",root,"--results",native,"--extra",
            root/"native/supplementary-map","--mapping",root/"native/query-map.json","--out",work/"native")
        for n in ("summary.json","comparison.json"):
            same(work/"native"/n,root/"native"/n)
        logs=[v for f in (root/"timer/wine-1.stdout",root/"timer/wine-2.stdout",previous/"timer.txt",native/"timer.txt") for v in ("--log",f)]
        # The two files have the same basename. Readable per-run names identify both raw data sets.
        run("verify_timer.py","--sources",root/"timer/sources.json","--experiment",
            root/"timer/experiment.json","--root",root,"--out",work/"timer.json",*logs)
        same(work/"timer.json",root/"timer/summary.json")
        run("check_observations.py","--sources",root/"timer/sources.json","--timer",root/"timer/wine-1.stdout",
            "--phase",root/"phase/audit.json","--initializations",root/"locale/paired-state/observations.csv","--out",work/"state")
        for n in ("pairs.json","claims.json","claims.sarif"):
            same(work/"state"/n,root/"state-audit"/n)
        run("compare_control_literals.py","--mapping",root/"conditions/literal-probes.csv","--runner",root/"code",
            "--wine",root/"conditions/wine.stdout","--native",native/"controls.txt","--out",work/"controls.json")
        same(work/"controls.json",root/"conditions/observed.json")
        run("loop_observations.py", "--root", root, "--out", work/"loop")
        for filename in ("summary.json", "loop-flows.sarif"):
            same(work/"loop"/filename, root/"cut-audit/loop-observations"/filename)
        run("newline_audit.py", "--root", root, "--verify-archive")
    print("Reproduced native comparisons, typed round trips, conditional exit proof, and SARIF flow and newline checks.")

if __name__=="__main__":
    main()
