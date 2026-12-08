"""Run pinned vbSparkle under explicit cultures on one authenticated update."""

import argparse
from collections import Counter
from decimal import Decimal
import hashlib
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

sys.path.insert(0, str(Path(__file__).resolve().parent))
from vbs_differential import Sandbox


CULTURES = ("invariant", "en-US", "en-GB", "uk-UA", "de-DE", "fr-FR", "pl-PL", "de-CH", "ar-SA", "fa-IR")


def read_json(path):
    return json.loads(path.read_text(encoding="utf-8"))


def authentic_work(root):
    sources = read_json(root / "timer/sources.json")
    if len(sources) != 3:
        raise ValueError("unexpected number of source variants")
    exact = {"init_waited": "waited = 0", "step_waited": "waited = waited + 0.5"}
    for row in sources:
        if row["report"] != "6318634":
            raise ValueError("unexpected bulletin for the update")
        for key, source in exact.items():
            point = row["points"][key]
            digest = hashlib.sha256(source.encode("ascii")).hexdigest()
            if point["text"] != source or point["sha256"] != digest or point["end"] - point["start"] != len(source):
                raise ValueError("unsupported or inconsistent source slice")
    step = exact["step_waited"]
    return [
        {"key": "initialization-and-update", "mode": "public", "text": exact["init_waited"] + "\r\n" + step},
        {"key": "update", "mode": "public", "text": step},
        {"key": "literal", "mode": "visitor", "text": step.rsplit(" ", 1)[1]},
    ]


def measure(root, dotnet, adapters):
    expected = read_json(root / "serialization-audit/assemblies.json")
    work = authentic_work(root)
    sandbox = Sandbox(allow_unsandboxed=False)
    env = {"PATH": f"{dotnet.parent}:/usr/bin:/bin", "DOTNET_ROOT": str(dotnet.parent),
           "DOTNET_EnableDiagnostics": "0", "DOTNET_SYSTEM_GLOBALIZATION_INVARIANT": "0", "LC_ALL": "C"}
    report = {"cases": []}
    for version, assembly, adapter in adapters:
        with TemporaryDirectory(prefix="vb-culture-") as tmp:
            io = Path(tmp)
            (io / "work.json").write_text(json.dumps(work), encoding="utf-8")
            for culture in CULTURES:
                (io / "out.json").unlink(missing_ok=True)
                cmd = [str(dotnet), str(adapter), "/io/work.json", "/io/out.json", culture]
                result = sandbox.run(cmd, env, ro=[dotnet.parent, adapter.parent], maps=[(io, "/io", "rw")], timeout=30)
                if result.returncode or not (io / "out.json").is_file():
                    raise RuntimeError(f"{version}, {culture}: adapter did not return a report: {result.stderr!r}")
                record = read_json(io / "out.json")
                if record["vbsparkle_dll_sha256"] != expected[assembly]["sha256"]:
                    raise ValueError(f"{version}: unexpected vbSparkle assembly")
                record.pop("os")
                report["cases"].append({"version": version, "requested_culture": culture, **record})
    return report


def outcome_of(case, work, expected):
    version, culture = case["version"], case["requested_culture"]
    if case["culture"] != ("" if culture == "invariant" else culture):
        raise ValueError("mismatched .NET culture")
    assembly = "legacy_vbSparkle" if version == "1.0.0" else "vbSparkle"
    if case["vbsparkle_dll_sha256"] != expected[assembly]["sha256"]:
        raise ValueError("recorded vbSparkle digest is not the pinned assembly")
    literal_separator = "." if version == "1.0.0" else ","
    if literal_separator == case["decimal_separator"]:
        prediction = "0.5"
    elif literal_separator == case["group_separator"]:
        prediction = "5"
    else:
        prediction = "format-error"
    for returned, source in zip(case["results"], work, strict=True):
        if any(returned[k] != source[k] for k in ("key", "mode")) or returned["text_sent"] != source["text"]:
            raise ValueError("culture observation lost the exact input")
        if returned["syntax_errors"] != 0:
            raise ValueError("unexpected syntax error in the authenticated input")
        if returned["exception_type"] == "System.FormatException" and returned["output"] is None:
            outcome = "format-error"
        elif returned["exception_type"] is None and returned["output"] is not None:
            value = Decimal(returned["output"].strip().split()[-1])
            outcome = format(value.normalize(), "f")
        else:
            raise ValueError("unexpected tool failure or missing output")
        if outcome != prediction:
            raise ValueError("tool output differs from the recorded separator-class prediction")
    return prediction


def summarize(root, report):
    work = authentic_work(root)
    expected = read_json(root / "serialization-audit/assemblies.json")
    counts = {"1.0.0": Counter(), "1.2.1.1": Counter()}
    seen = set()
    for case in report["cases"]:
        version, culture = case["version"], case["requested_culture"]
        if (version, culture) in seen:
            raise ValueError("duplicate .NET culture")
        seen.add((version, culture))
        counts[version][outcome_of(case, work, expected)] += 1
    if seen != {(version, culture) for version in counts for culture in CULTURES}:
        raise ValueError("culture report omitted an expected comparison")
    return {version: dict(v) for version, v in counts.items()}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parent.parent)
    parser.add_argument("--dotnet", type=Path, required=True)
    parser.add_argument("--legacy", type=Path, required=True, help="adapter.dll built against vbSparkle 1.0.0")
    parser.add_argument("--current", type=Path, required=True, help="adapter.dll built against vbSparkle 1.2.1.1")
    parser.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()
    adapters = [("1.0.0", "legacy_vbSparkle", args.legacy.resolve()),
                ("1.2.1.1", "vbSparkle", args.current.resolve())]
    report = measure(args.root, args.dotnet.resolve(), adapters)
    report["summary"] = summarize(args.root, report)
    args.out.write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
