"""Check relative-coordinate portability on authenticated bytes with and without ASCII prefixes."""

import argparse
from collections import Counter
import csv
from hashlib import sha256
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from coordinate_audit import collect
from encoding_sensitivity import candidates_for, decodable
from sdk_region_audit import read_json


def punctuation_after_multibyte(raw, file, bulletin, encodings):
    offset = 0
    punctuation = b"()'\".:,;"
    for physical in raw.splitlines(keepends=True):
        line = physical.rstrip(b"\r\n")
        end_of_multibyte = next((i for i in range(len(line) - 1, -1, -1) if line[i] >= 128), None)
        if end_of_multibyte is not None:
            index = next((i for i in range(end_of_multibyte + 1, len(line)) if line[i] in punctuation), None)
            if index is not None:
                start = offset + index
                site = {
                    "region": {"byteOffset": start, "byteLength": 1},
                    "span_sha256": sha256(raw[start:start + 1]).hexdigest(),
                    "file_sha256": file,
                    "bulletin": bulletin,
                    "role": "punctuation after a multibyte prefix",
                }
                return candidates_for(site, raw, encodings)
        offset += len(physical)
    raise ValueError("the source does not have a control after a multibyte prefix")


def prepare(root, samples):
    with (root / "origins/inventory.csv").open(encoding="utf-8", newline="") as stream:
        names = {row["sha256"]: row["local_filename"] for row in csv.DictReader(stream)}
    _, originals, regions = collect(root, samples)
    opaque = [r for r in regions if r["encoding"] is None]
    files = {r["file_sha256"]: r["bulletin"] for r in opaque}
    historical = read_json(root / "coordinate-audit/relative-repair/sites.json")
    selected = {(r["file"], r["region"]["byteOffset"], r["region"]["byteLength"]) for r in historical}
    counts = Counter()
    for row in opaque:
        file = row["file_sha256"]
        data = originals[file][0]
        start, length = (row["region"][key] for key in ("byteOffset", "byteLength"))
        end = start + length
        ascii_endpoints = all(data[data.rfind(b"\n", 0, p) + 1:p].isascii() for p in (start, end))
        counts["expanded"] += 1
        counts["expanded_with_ascii_prefixes"] += ascii_endpoints
        if (file, start, length) in selected:
            counts["historical"] += 1
            counts["historical_with_ascii_prefixes"] += ascii_endpoints

    controls = []
    requests = []
    for file, bulletin in sorted(files.items()):
        raw = originals[file][0]
        control = punctuation_after_multibyte(raw, file, bulletin, tuple(decodable(raw)))
        controls.append(control)
        start, end = control["byte_span"]
        for codec, coords in control["alternatives"].items():
            cases = {"own-coordinate": coords}
            if codec != "utf-8":
                cases["copied-utf8-coordinate"] = control["alternatives"]["utf-8"]
            for kind, points in cases.items():
                line, column = points["text_begin"]
                end_line, end_column = points["text_end"]
                region = {"byteOffset": start, "byteLength": end - start, "startLine": line,
                          "startColumn": column, "endLine": end_line, "endColumn": end_column}
                requests.append({"id": len(requests), "group": kind, "name": names[file],
                                 "sourceSha256": file, "spanSha256": control["span_sha256"],
                                 "codec": codec, "preambleBytes": 0, "region": region})
    return {**counts, "files": len(files), "bulletins": len(set(files.values())), "controls": controls}, requests


def summarize(root, selection, requests, report):
    pin = read_json(root / "coordinate-audit/sdk/results.json")
    if any(report[key] != pin[key] for key in ("sdkVersion", "sdkSha256")):
        raise ValueError("unexpected SARIF SDK assembly in the encoding control")
    counts = Counter()
    differences = set()
    for control in selection["controls"]:
        utf8_line, utf8_column = control["alternatives"]["utf-8"]["text_begin"]
        for codec, points in control["alternatives"].items():
            if codec != "utf-8":
                line, column = points["text_begin"]
                if line != utf8_line or column <= utf8_column:
                    raise ValueError("control does not distinguish the relative columns")
                differences.add(column - utf8_column)
    for request, result in zip(requests, report["cases"], strict=True):
        if (result["id"], result["group"]) != (request["id"], request["group"]) or not result["byteDigestMatches"]:
            raise ValueError("coordinate control did not return the requested authentic span")
        own = request["group"] == "own-coordinate"
        target = request["region"]
        same = (result["textByteStart"], result["textByteEnd"]) == (
            target["byteOffset"], target["byteOffset"] + target["byteLength"],
        )
        if same != own or result["textAndByteAgree"] != same:
            raise ValueError("coordinate control did not distinguish the two classes")
        counts[request["group"]] += 1
    return {**{k: v for k, v in selection.items() if k != "controls"},
            "control_positions": len(selection["controls"]), "column_differences": sorted(differences),
            "own_coordinate_matches": counts["own-coordinate"],
            "copied_utf8_coordinate_mismatches": counts["copied-utf8-coordinate"]}


def write(path, value):
    path.write_text(json.dumps(value, indent=2) + "\n", encoding="utf-8")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, required=True)
    parser.add_argument("--samples", type=Path)
    parser.add_argument("--out", type=Path, required=True)
    parser.add_argument("--measurements", type=Path)
    args = parser.parse_args()
    args.out.mkdir(parents=True, exist_ok=True)
    if args.samples is not None:
        selection, requests = prepare(args.root, args.samples)
        write(args.out / "sites.json", selection)
        write(args.out / "requests.json", requests)
    if args.measurements is not None:
        selection, requests = (read_json(args.out / name) for name in ("sites.json", "requests.json"))
        write(args.out / "summary.json", summarize(args.root, selection, requests, read_json(args.measurements)))


if __name__ == "__main__":
    main()
