"""Compare native SARIF SDK region handling with authenticated source bytes."""

import argparse
from collections import Counter
import csv
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

sys.path.insert(0, str(Path(__file__).resolve().parent))
from coordinate_audit import collect
from vbs_differential import Sandbox


def read_json(path):
    return json.loads(path.read_text(encoding="utf-8"))


def sarif_regions(path):
    for run in read_json(path)["runs"]:
        for record in run["results"]:
            for item in record["locations"]:
                physical = item["physicalLocation"]
                artifact = run["artifacts"][physical["artifactLocation"]["index"]]
                yield artifact["hashes"]["sha-256"], physical["region"]


def make_requests(root, expanded=()):
    with (root / "origins/inventory.csv").open(encoding="utf-8", newline="") as stream:
        registry = {row["sha256"]: row["local_filename"] for row in csv.DictReader(stream)}
    verified = read_json(root / "coordinate-audit/regions.json")
    codecs = {r["file_sha256"]: r["encoding"] for r in (*verified, *expanded)}
    geometry = read_json(root / "coordinate-audit/historical-geometry.json")
    rows = []

    def add(group, sha, region, span_sha):
        codec = codecs[sha] or "latin-1"
        preamble = {"utf-8": 3, "utf-16-le": 2, "utf-16-be": 2}.get(codec, 0)
        rows.append({"id": len(rows), "group": group, "name": registry[sha], "sourceSha256": sha,
                     "spanSha256": span_sha, "codec": codec, "preambleBytes": preamble, "region": region})

    docs = {"historical": "baseline/observations.sarif", "corrected": "historical-byte-regions-verified.sarif"}
    for group, document in docs.items():
        for (sha, region), row in zip(sarif_regions(root / "coordinate-audit" / document), geometry, strict=True):
            end = region["byteOffset"] + region["byteLength"]
            if sha != row["sha256"] or [region["byteOffset"], end] != row["published_byte_span"]:
                raise ValueError("corresponding source or byte location does not match the coordinate audit")
            add(group, sha, region, row["span_sha256"])
    for row in expanded:
        add("expanded", row["file_sha256"], row["region"], row["span_sha256"])
    return rows


def summarize(root, report, requests=None):
    if report["sdkVersion"] != "5.8.0+33e5e287d4136acf2b1358c6cee0671126d61e6c" or report["sdkSha256"] != (
        "30575bb72af54b22dc72d9964a3954648fd11ba0bce268c7f512d47bedfbe025"
    ):
        raise ValueError("unexpected SARIF SDK assembly")
    counts = {key: Counter() for key in ("historical", "corrected", "expanded")}
    geometry = read_json(root / "coordinate-audit/historical-geometry.json")
    expected = make_requests(root) if requests is None else requests
    plan = read_json(root / "coordinate-audit/summary.json")
    if requests is None and len(report["cases"]) != len(expected) + plan["positions"]:
        raise ValueError("incomplete release of the aggregated SDK outcomes")
    for i, row in enumerate(report["cases"]):
        if row["id"] != i or not row["sdkReturnedInput"] or not row["byteDigestMatches"]:
            raise ValueError("unexpected external SDK result")
        group = row["group"]
        agree = row["textAndByteAgree"]
        if i >= len(expected):
            if requests is not None or group != "expanded" or {"textByteStart", "textByteEnd"} & row.keys():
                raise ValueError("unexpected public fields or position in the expanded SDK audit")
        else:
            request = expected[i]
            if group != request["group"]:
                raise ValueError("external SDK result does not match its input group")
            text_span = [row["textByteStart"], row["textByteEnd"]]
            if group == "historical" and text_span != geometry[i]["line_defaults_imply_byte_span"]:
                raise ValueError("SDK text-only defaults differ from the independently computed region")
            source = request["region"]
            has_text = "startLine" in source or "charOffset" in source
            if has_text != (agree is not None):
                raise ValueError("unexpected applicability of text coordinates")
            if has_text and agree != (text_span == [source["byteOffset"], source["byteOffset"] + source["byteLength"]]):
                raise ValueError("SDK agreement flag does not match returned ranges")
        counts[group]["total"] += 1
        counts[group]["sdk_returned_input"] += row["sdkReturnedInput"]
        counts[group]["text_agrees"] += agree is True
        counts[group]["text_differs"] += agree is False
        counts[group]["no_text"] += agree is None
    if requests is not None and len(report["cases"]) != len(expected):
        raise ValueError("the external SDK omitted an expected region")
    expanded = counts["expanded"]
    byte_only = sum(r["positions"] for r in plan["by_role_encoding_and_coordinate"] if r["mapping"] == "unavailable")
    if expanded["no_text"] != byte_only or expanded["text_agrees"] + expanded["text_differs"] != plan["positions"] - byte_only:
        raise ValueError("expanded SDK outcomes do not cover all measured coordinate groups")
    return {key: dict(v) for key, v in counts.items()}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parent.parent)
    parser.add_argument("--samples", type=Path, required=True)
    parser.add_argument("--dotnet", type=Path, required=True)
    parser.add_argument("--adapter", type=Path, required=True)
    parser.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()
    dotnet, adapter = args.dotnet.resolve(), args.adapter.resolve()
    sandbox = Sandbox(allow_unsandboxed=False)
    env = {"PATH": f"{dotnet.parent}:/usr/bin:/bin", "DOTNET_ROOT": str(dotnet.parent), "DOTNET_EnableDiagnostics": "0"}
    _, _, expanded = collect(args.root, args.samples)
    requests = make_requests(args.root, expanded)
    with TemporaryDirectory(prefix="sdk-regions-") as temporary:
        io = Path(temporary)
        (io / "requests.json").write_text(json.dumps(requests), encoding="utf-8")
        cmd = [str(dotnet), str(adapter), "/io/requests.json", "/samples", "/io/out.json"]
        result = sandbox.run(cmd, env, ro=[dotnet.parent, adapter.parent],
                             maps=[(args.samples.resolve(), "/samples", "ro"), (io, "/io", "rw")], timeout=30)
        if result.returncode:
            raise RuntimeError(f"external SDK comparison failed: {result.stderr!r}")
        report = read_json(io / "out.json")
    report["summary"] = summarize(args.root, report, requests)
    for row in report["cases"]:
        if row["group"] == "expanded":
            del row["textByteStart"], row["textByteEnd"]
    args.out.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
