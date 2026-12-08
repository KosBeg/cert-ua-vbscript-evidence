"""Measure released vbSparkle parts on the same verified, closed scalar probes."""
import argparse
from collections import Counter, defaultdict
from decimal import Decimal
import json
from pathlib import Path
from tempfile import TemporaryDirectory
from types import SimpleNamespace
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from deliberate_scalar_trials import ASCII_SOURCE


def test(base, trials, dotnet, builds, private):
    sys.path.insert(0, str(base / "code"))
    from allowlist import check_expression, is_constant_literal, normalize
    from vbs_differential import Sandbox, Tool, extract_rhs, sha256_file

    results, provenance = {}, {}
    queries = json.loads((trials / "private-queries.json").read_text())
    lookup = {q["id"]: q for q in queries}
    work_items = []
    for q in queries:
        e = q["actual"]
        if q["site"]["series"] == "hex-discovery":
            if not ASCII_SOURCE.fullmatch(e):
                raise ValueError("expected exact previously verified hex syntax")
        else:
            check_expression(e)
        work_items += [
            {"key": q["id"] + "/assignment", "mode":"public", "text": "x = " + e},
            {"key": q["id"] + "/visitor", "mode": "visitor", "text": e},
        ]
    private.mkdir()
    (private / "raw").mkdir()
    with TemporaryDirectory(dir=private.resolve()) as dir:
        opt = SimpleNamespace(dotnet=dotnet, adapter_src=base / "code/adapter",
                              nuget_packages=None, tool_timeout=90)
        tool = Tool(opt, private, Path(dir), Sandbox(False))
        for version, dll in builds:
            version_counts = defaultdict(Counter)
            result = []
            for first in range(0, len(work_items), 100):
                subset = work_items[first:first + 100]
                rc, output = tool.run_batch(dll.resolve(), subset, f"{version}-{first}")
                if rc != 0 or not output:
                    raise ValueError(f"adapter failed: {version}/{first}")
                records = output["results"]
                if len(records) != len(subset) or [r["key"] for r in records] != [r["key"] for r in subset]:
                    raise ValueError("adapter did not return every input in order")
                for rec, task in zip(records, subset):
                    if rec["text_sent"] != task["text"]:
                        raise ValueError("adapter changed admitted input")
                    key, mode = rec["key"].split("/")
                    q = lookup[key]
                    rhs, reason = extract_rhs(rec["mode"], rec)
                    if rhs is None:
                        category = "refused-or-error"
                    elif is_constant_literal(rhs):
                        category = "matches-oracle" if Decimal(rhs) == Decimal(q["expected"]) else "different-number"
                    elif normalize(q["actual"]) == normalize(rhs):
                        category = "unchanged-expression"
                    else:
                        category = "different-nonliteral"
                    bucket = version_counts[q["site"]["series"] + "/" + mode]
                    bucket[category] += 1
                    result.append({"key": key, "kind": q["site"]["series"], "mode": mode, "category": category, "reason": reason})
            results[version] = dict(version_counts)
            provenance[version] = {role: sha256_file(dll.parent / name) for role, name in (
                ("adapter_sha256", "adapter.dll"), ("vbSparkle_sha256", "vbSparkle.dll"),
                ("MathNetSymbolics_sha256", "MathNet.Symbolics.dll"))}
            (private / f"{version}-queries-categories.json").write_text(json.dumps(result, indent=2) + "\n")
    return {"by_version_profile_and_mode": results, "libraries": provenance, "dotnet_sha256": sha256_file(dotnet)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for field in ("base", "trials", "dotnet", "private"):
        parser.add_argument("--" + field, type=Path, required=True)
    parser.add_argument("--build", action="append", required=True, nargs=2, metavar=("VERSION", "DLL"))
    args = parser.parse_args()
    answer = test(args.base, args.trials, args.dotnet, [(x, Path(y)) for x, y in args.build], args.private)
    print(json.dumps(answer, indent=2))


if __name__ == "__main__":
    main()
