"""Build private editor line tables from hash-verified original bytes. No source text is serialized."""
from collections import Counter
import argparse
import csv
from hashlib import sha256
import json
from pathlib import Path
import re
import sys


NEWLINE = re.compile(rb"\r\n|\r|\n")


def ranges(data):
    # JS whitespace differs from Python for 0x85 and 0xa0; classify the latter
    # as indentation and 0x85 as data, following the UTF-16 text editor API.
    indent = lambda start, end: len(data[start:end]) - len(data[start:end].lstrip(b" \v\t\f\xa0"))
    start = 0
    lines = []
    for br in NEWLINE.finditer(data):
        stop = br.start()
        lines.append({"offset": start, "length": stop - start, "leading": indent(start, stop)})
        start = br.end()
    lines.append({"offset": start, "length": len(data) - start, "leading": indent(start, len(data))})
    return lines


def enumerate_locations(result):
    for key in ("locations", "relatedLocations"):
        for loc in result.get(key, []):
            yield key, loc
    for flow in result.get("codeFlows", []):
        for thread in flow.get("threadFlows", []):
            for loc in thread.get("locations", []):
                yield "codeFlows", loc.get("location", {})


def read_cases(reports, raw_records):
    documents, cases, excludes = {}, [], Counter()
    for name, filename in reports.items():
        report = json.loads(filename.read_text())
        for run in report["runs"]:
            units = run.get("columnKind") or "utf16CodeUnits"
            if units != "utf16CodeUnits":
                raise ValueError("editor profile only supports UTF-16 columns")
            for row in run["results"]:
                for container, loc in enumerate_locations(row):
                    physical = loc.get("physicalLocation")
                    if physical is None or "region" not in physical:
                        continue
                    a = run["artifacts"][physical["artifactLocation"]["index"]]
                    f = a["hashes"]["sha-256"]
                    raw = raw_records[f]
                    encoding = a.get("encoding", run.get("defaultEncoding"))
                    # Only clear single-byte text, or ISO-8859-1 when the SARIF explicitly specifies it.
                    if encoding == "ISO-8859-1" or raw.isascii() and b"\0" not in raw:
                        if f not in documents:
                            if sha256(raw).hexdigest() != f:
                                raise ValueError("source identity changed in editor replay")
                            documents[f] = ranges(raw)
                    else:
                        excludes[name + "/" + container] += 1
                        continue
                    region = physical["region"]
                    if "byteOffset" not in region:
                        raise ValueError("no held-out expected byte interval")
                    start, length = region["byteOffset"], region["byteLength"]
                    if not 0 <= start < start + length <= len(raw):
                        raise ValueError("range in report outside authentic bytes")
                    cases.append({"report": name, "container": container, "document": f,
                                  "region": region, "expected": [start, start + length]})
    return {"documents": documents, "cases": cases, "excluded": dict(excludes)}


def main():
    p = argparse.ArgumentParser(description=__doc__)
    for key in ("base", "samples", "fixed", "new-study", "inventory", "out"):
        p.add_argument("--" + key, type=Path, required=True)
    args = p.parse_args()
    sys.path.insert(0, str(args.base / "code"))
    from coordinate_audit import collect
    scanner, source, _ = collect(args.base, args.samples)
    raw_records = {key: record[0] for key, record in source.items()}
    with args.inventory.open(encoding="utf-8", newline="") as handle:
        inventory = list(csv.DictReader(handle))
    for row in inventory:
        source_sha = row["sha256"]
        if source_sha not in raw_records:
            source_bytes, error = scanner.safe_read(args.samples, {
                "name": row["local_filename"], "md5": row["md5"],
                "sha": source_sha, "size": int(row["bytes"])
            })
            if error:
                raise ValueError("could not verify editor input " + error)
            raw_records[source_sha] = source_bytes
    reports = {
        "historic": args.base / "coordinate-audit/baseline/observations.sarif",
        "primary-only": args.base / "coordinate-audit/historical-byte-regions-verified.sarif",
        "complete": args.fixed,
        "default-68": args.base / "coordinate-audit/newline-policy/default.sarif",
        "nel-68": args.base / "coordinate-audit/newline-policy/nel.sarif",
    }
    for name in ("holdout-regions", "holdout-default", "holdout-nel"):
        candidate = args.new_study / (name + ".sarif")
        if candidate.exists():
            reports[name] = candidate
    output = read_cases(reports, raw_records)
    args.out.write_text(json.dumps(output, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
