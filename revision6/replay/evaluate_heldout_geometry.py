"""Compare report locators against authenticated control-keyword spans."""
from collections import Counter, defaultdict
from copy import deepcopy
import argparse
import csv
from hashlib import sha256
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from heldout_geometry import pick_anchors, infer_geometry
from report_integrity import audit_report


def shaped_region(physical, points):
    (line, column), (end_line, end_column) = points
    return {"startLine": line, "startColumn": column,
            "endLine": end_line, "endColumn": end_column} | physical


def bind_case(root, input_csv, samples, scalar_code):
    sys.path.insert(0, str(root / "code"))
    sys.path.insert(0, str(scalar_code))
    from coordinate_audit import SCANNER_PATH, SourceText, sarif, scanner_from
    from screen_delivery import qualified_ranges

    with input_csv.open(encoding="utf-8", newline="") as handle:
        inventory = list(csv.DictReader(handle))
    scanner = scanner_from(root / SCANNER_PATH)
    counters, artifacts, considered = Counter(), {}, defaultdict(Counter)
    matched_rows, control_rows, default_geometry, nel_geometry = [], [], [], []
    for a in inventory:
        sha, bid = a["sha256"], a["cert_ua_article_id"]
        raw, refuse = scanner.safe_read(samples, {
            "name": a["local_filename"], "sha": sha, "md5": a["md5"], "size": int(a["bytes"])
        })
        if refuse:
            raise ValueError("source unavailable: " + refuse)
        counts = considered[bid]
        counts["files"] += 1
        enc, fmt, base, width, view = scanner.classify(raw, a["filename_in_report"])
        if view is None:
            continue
        blocks = qualified_ranges(scanner, view, fmt, a["file_class"], Counter())
        if not blocks:
            continue
        counts["parsed_vbscript"] += 1
        codec = "latin-1" if width == 1 else ("utf-16-le" if "le" in enc else "utf-16-be")
        source_text = SourceText(raw)
        anchors, duplicates = pick_anchors(scanner, raw, source_text, blocks, view, base, width, codec)
        if not anchors:
            continue
        counters["candidate_repeated_control_words_within_file"] += duplicates
        counts["anchor_files"] += 1
        counts["anchors"] += len(anchors)
        artifacts[sha] = raw
        for anchor in anchors:
            begin, end = anchor["begin"], anchor["end"]
            matched_rows.append({
                "file_sha256": sha, "bulletin": bid, "role": "control-flow keyword",
                "encoding": source_text.codec, "region": anchor["bounds"],
                "span_sha256": sha256(raw[begin:end]).hexdigest(),
            })
        geometry = infer_geometry(raw, anchors) if width == 1 else None
        if geometry is None:
            continue
        counts["nel_control_files"] += 1
        changed = sum(g["changed"] for g in geometry)
        counts["nel_affected_files"] += bool(changed)
        counts["nel_test_positions"] += len(geometry)
        counts["nel_affected_positions"] += changed
        for g in geometry:
            begin, end = g["begin"], g["end"]
            control_rows.append({"file_sha256": sha, "bulletin": bid, "role": "control-flow keyword",
                                 "encoding": None, "region": {"byteOffset": begin, "byteLength": end - begin},
                                 "span_sha256": sha256(raw[begin:end]).hexdigest()})
            default_geometry.append(g["default"])
            nel_geometry.append(g["nel"])
    experiments = {"holdout-regions": sarif(matched_rows)}
    if control_rows:
        control = sarif(control_rows)
        for name, breaks, bounds in (
            ("holdout-default", ["\r\n", "\n"], default_geometry),
            ("holdout-nel", ["\r\n", "\n", "\x85"], nel_geometry),
        ):
            doc = deepcopy(control)
            run = doc["runs"][0]
            run["newlineSequences"] = breaks
            run["defaultEncoding"] = "ISO-8859-1"
            for row, geo in zip(run["results"], bounds, strict=True):
                fixture = row["locations"][0]["physicalLocation"]
                fixture["region"] = shaped_region(fixture["region"], geo)
            experiments[name] = doc
    summary = {key: sum(x[key] for x in considered.values()) for key in (
        "files", "parsed_vbscript", "anchor_files", "anchors", "nel_control_files",
        "nel_affected_files", "nel_test_positions", "nel_affected_positions")}
    summary |= {"parsed_bulletins": sum(count["parsed_vbscript"] > 0 for count in considered.values()),
                "anchor_bulletins": sum(count["anchor_files"] > 0 for count in considered.values()),
                "nel_affected_bulletins": sum(count["nel_affected_files"] > 0 for count in considered.values()),
                "by_bulletin": {k: dict(v) for k, v in sorted(considered.items())}}
    return summary, experiments, artifacts


def main():
    p = argparse.ArgumentParser(description=__doc__)
    for name in ("base", "inventory", "samples", "scalar-code", "out"):
        p.add_argument("--" + name, type=Path, required=True)
    args = p.parse_args()
    summary, documents, artifacts = bind_case(args.base, args.inventory, args.samples, args.scalar_code)
    from jsonschema import Draft4Validator
    validator = Draft4Validator(json.loads((args.base / "schema/sarif-schema-2.1.0.json").read_text()))
    summary["validations"] = {}
    args.out.mkdir()
    for name, document in documents.items():
        findings = audit_report(document, artifacts)
        schema_count = sum(1 for _ in validator.iter_errors(document))
        status_counts = Counter(r["status"] for r in findings)
        summary["validations"][name] = {"schema_errors": schema_count, "findings": dict(status_counts)}
        intended = {"bounds-match", "byte-only"} if name == "holdout-regions" else {"bounds-match"}
        if schema_count or not set(status_counts) <= intended or len(findings) != len(document["runs"][0]["results"]):
            raise ValueError("independently found source locators did not validate consistently")
        (args.out / (name + ".sarif")).write_text(json.dumps(document, indent=2) + "\n")
    (args.out / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
    print(json.dumps({key: value for key, value in summary.items() if key != "by_bulletin"}, indent=2))


if __name__ == "__main__":
    main()
