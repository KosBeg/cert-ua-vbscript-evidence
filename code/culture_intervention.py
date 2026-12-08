"""Replay real Windows number separators in the Linux process running pinned vbSparkle."""

import argparse
from hashlib import sha256
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

sys.path.insert(0, str(Path(__file__).resolve().parent))
from tool_culture import authentic_work, outcome_of, read_json
from vbs_differential import Sandbox


def variants(change):
    linux = tuple(change["linux_separators"])
    windows = tuple(change["windows_separators"])
    return {
        "linux": linux,
        "decimal-from-windows": (windows[0], linux[1]),
        "group-from-windows": (linux[0], windows[1]),
        "both-from-windows": windows,
    }


def work_bytes(root):
    return json.dumps(authentic_work(root), ensure_ascii=False).encode("utf-8")


def settings(root):
    return read_json(root / "serialization-audit/windows-culture/summary.json")["changed_separators"]


def measure(root, dotnet, runner, adapters):
    measured = []
    sandbox = Sandbox(allow_unsandboxed=False)
    env = {"PATH": f"{dotnet.parent}:/usr/bin:/bin", "DOTNET_ROOT": str(dotnet.parent),
           "DOTNET_EnableDiagnostics": "0", "DOTNET_SYSTEM_GLOBALIZATION_INVARIANT": "0", "LC_ALL": "C"}
    with TemporaryDirectory(prefix="number-separators-") as name:
        io = Path(name)
        (io / "work.json").write_bytes(work_bytes(root))
        for row in settings(root):
            culture, version = row["culture"], row["version"]
            adapter = adapters[version]
            candidates = dict.fromkeys(variants(row).values())
            for pair in candidates:
                override = [new if new != old else "@default" for new, old in zip(pair, row["linux_separators"], strict=True)]
                cmd = [str(dotnet), str(runner), str(adapter), "/io/work.json", "/io/result.json",
                       "/io/environment.json", culture, *override]
                run = sandbox.run(cmd, env, ro=[dotnet.parent, runner.parent, adapter.parent],
                                  maps=[(io, "/io", "rw")], timeout=20)
                if run.returncode != 0:
                    raise RuntimeError(f"{version}, {culture}: {run.stderr.decode(errors='replace')}")
                measured.append({"version": version, "requested_culture": culture, "separators": pair,
                                 "environment": read_json(io / "environment.json"), "result": read_json(io / "result.json")})
    return measured


def summarize(root, measured):
    pin = read_json(root / "serialization-audit/assemblies.json")
    work = authentic_work(root)
    digest = sha256(work_bytes(root)).hexdigest()
    changes = settings(root)
    tables = {(row["version"], row["culture"]): row for row in changes}
    outcomes = {}
    adapters = {}
    for row in measured:
        version, culture, separator = row["version"], row["requested_culture"], tuple(row["separators"])
        different = tables[version, culture]
        metadata, observed = row["environment"], row["result"]
        key = version, culture, separator
        if key in outcomes or separator not in variants(different).values():
            raise ValueError("unexpected duplicate or untested condition")
        if (metadata["effectiveSeparators"] != list(separator)
                or metadata["defaultSeparators"] != different["linux_separators"]
                or metadata["workSha256"] != digest or metadata["exitCode"] != 0
                or metadata["runtime"] != pin["runtime"] or observed["runtime"] != pin["runtime"]):
            raise ValueError("substitution did not isolate the two numeric separators")
        previous = adapters.setdefault(version, metadata["adapterSha256"])
        if previous != metadata["adapterSha256"]:
            raise ValueError("the adapter changed during the same-platform intervention")
        observed = {**observed, "version": version, "requested_culture": culture,
                    "culture": metadata["culture"], "decimal_separator": separator[0], "group_separator": separator[1]}
        outcomes[key] = outcome_of(observed, work, pin)

    comparisons = []
    for change in changes:
        version, culture = change["version"], change["culture"]
        found = {name: outcomes[version, culture, pair] for name, pair in variants(change).items()}
        if found["linux"] != change["linux_outcome"] or found["both-from-windows"] != change["windows_outcome"]:
            raise ValueError("separator intervention failed to reproduce the cross-platform result")
        comparisons.append({"version": version, "culture": culture, **found})
    return {"distinct_conditions": len(outcomes), "matched_settings": len(comparisons),
            "changed_outcomes": sum(r["linux"] != r["both-from-windows"] for r in comparisons),
            "per_setting": comparisons}


def write_json(path, value):
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, required=True)
    parser.add_argument("--dotnet", type=Path)
    parser.add_argument("--runner", type=Path)
    parser.add_argument("--legacy", type=Path)
    parser.add_argument("--current", type=Path)
    parser.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()
    args.out.mkdir(parents=True, exist_ok=True)
    archived = args.out / "observations.json"
    supplied = (args.dotnet, args.runner, args.legacy, args.current)
    if any(supplied):
        if not all(supplied):
            parser.error("measurement requires --dotnet, --runner, --legacy and --current")
        adapters = {"1.0.0": args.legacy.resolve(), "1.2.1.1": args.current.resolve()}
        write_json(archived, measure(args.root, args.dotnet.resolve(), args.runner.resolve(), adapters))
    write_json(args.out / "summary.json", summarize(args.root, read_json(archived)))


if __name__ == "__main__":
    main()
