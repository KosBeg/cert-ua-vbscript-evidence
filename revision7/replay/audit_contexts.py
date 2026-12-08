"""Reproduce cross-context coordinate loss and verify the repair on authentic spans."""
import argparse
from collections import Counter
from copy import deepcopy
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))


def read(path):
    return json.loads(path.read_text(encoding="utf-8"))


def require(verified, message):
    if not verified:
        raise ValueError(message)


def direct_regions(run):
    for row in run["results"]:
        loc = row["locations"][0]["physicalLocation"]
        region = loc["region"]
        digest = run["artifacts"][loc["artifactLocation"]["index"]]["hashes"]["sha-256"]
        key = digest, region["byteOffset"], region["byteLength"]
        yield loc, key, row["properties"]["spanSha256"]


def status(report, originals, audit_report):
    return dict(sorted(Counter(x["status"] for x in audit_report(report, originals)).items()))


def remove_coordinates(report, coordinates, locations):
    exact = deepcopy(report)
    for run in exact["runs"]:
        for row in run["results"]:
            for _, _, loc in locations(row):
                if loc is None or "physicalLocation" not in loc:
                    continue
                region = loc["physicalLocation"].get("region")
                if region is not None:
                    for name in coordinates:
                        region.pop(name, None)
    return exact


def reproduce_newlines(base, originals, audit_report, repair_regions, legacy, draft_validator):
    series = (
        (base / "coordinate-audit/newline-policy/default.sarif",
         base / "coordinate-audit/newline-policy/nel.sarif"),
        (base / "revision6/coordinates/holdout-default.sarif",
         base / "revision6/coordinates/holdout-nel.sarif"),
    )
    normal, nel = zip(*[(read(a)["runs"][0], read(b)["runs"][0]) for a, b in series], strict=True)
    document = {"version": "2.1.0", "runs": [normal[0], nel[0], normal[1], nel[1]]}
    authoritative = {}
    changes = []
    for a, b in zip(normal, nel, strict=True):
        changed = 0
        for (before, key, fingerprint), (after, other_key, other_fingerprint) in zip(
            direct_regions(a), direct_regions(b), strict=True
        ):
            require((key, fingerprint) == (other_key, other_fingerprint), "comparison changed trusted bytes")
            authoritative[key] = (fingerprint, before["region"])
            changed += before["region"] != after["region"]
        changes.append(changed)
    total = sum(len(r["results"]) for r in document["runs"])
    expected_new = {"bounds-match": total}
    require(status(document, originals, audit_report) == expected_new, "archived text controls do not agree")
    damaged, _, _ = legacy(document, authoritative, originals)
    legacy_status = status(damaged, originals, audit_report)
    require(legacy_status.get("bounds-match") == total - sum(changes)
            and set(legacy_status) <= {"bounds-match", "bounds-mismatch", "invalid-text-location"}
            and sum(legacy_status.values()) == total, "could not reproduce legacy context error")

    fixed, counts, edits = repair_regions(damaged, {key: value[0] for key, value in authoritative.items()}, originals)
    require(status(fixed, originals, audit_report) == expected_new, "context-aware repair lost expected source bytes")
    require(draft_validator.is_valid(fixed), "contextual result failed SARIF schema")
    for original_run, repaired_run in zip(document["runs"], fixed["runs"], strict=True):
        # Independent archived documents defined the line/column reference.
        for (a, key, digest), (b, target_key, target_digest) in zip(
            direct_regions(original_run), direct_regions(repaired_run), strict=True
        ):
            require((key, digest) == (target_key, target_digest), "repair changed verified byte anchors")
            require(all(b["region"][f] == v for f, v in a["region"].items()),
                    "computed line/column fields differ from archived reference")
    repeat, _, replay = repair_regions(fixed, {key: value[0] for key, value in authoritative.items()}, originals)
    require(repeat == fixed and not replay, "context-aware repair repeat changed document")
    return {"runs": len(document["runs"]), "unique_anchors": len(authoritative), "representations": total,
            "original_consistency": expected_new, "after_revision6_propagation": legacy_status,
            "changed_by_nel_per_series": changes, "after_contextual_repair": expected_new,
            "fields_changed": len(edits), "matched": counts["locations"]["matched"]}


def encoding_checks(base, originals, audit_report, repair_regions, draft_validator):
    archive = read(base / "coordinate-audit/prefix-audit/requests.json")
    baseline_document = read(base / "coordinate-audit/newline-policy/default.sarif")
    tool = baseline_document["runs"][0]["tool"]
    aliases = {"utf-8": "UTF-8", "cp1251": "windows-1251", "cp1252": "windows-1252",
               "latin-1": "ISO-8859-1", "cp866": "IBM866", "koi8-u": "KOI8-U"}
    run = {"tool": tool, "defaultEncoding": "UTF-8", "columnKind": "utf16CodeUnits",
           "newlineSequences": ["\r\n", "\n"], "results": [], "artifacts": []}
    approved, expected, alternate = {}, [], {}
    for entry in archive:
        if entry["group"] != "own-coordinate":
            continue
        sha, codec = entry["sourceSha256"], entry["codec"]
        if codec not in aliases or entry["preambleBytes"] != 0:
            raise ValueError("unexpected codec in the archived control")
        region = entry["region"]
        label = sha, region["byteOffset"], region["byteLength"]
        approved[label] = entry["spanSha256"]
        expected.append(region)
        index = len(run["artifacts"])
        art = {"location": {"uri": f"urn:coordinate-control:{index}"}, "hashes": {"sha-256": sha}}
        if codec != "utf-8":
            art["encoding"] = aliases[codec]
        run["artifacts"].append(art)
        run["results"].append({
            "ruleId": "source-region", "message": {"text": "Archived control keyword or literal"},
            "locations": [{"physicalLocation": {"artifactLocation": {"index": index},
                "region": {"byteOffset": label[1], "byteLength": label[2]}}}],
            "properties": {"spanSha256": entry["spanSha256"]},
        })
        alternate.setdefault(label, set()).add((region["startColumn"], region["endColumn"]))
    doc = {"version": "2.1.0", "runs": [run]}
    fixed, counts, _ = repair_regions(doc, approved, originals)
    require(draft_validator.is_valid(fixed), "encoding control failed SARIF schema")
    observed = status(fixed, originals, audit_report)
    require(observed == {"bounds-match": len(expected)}, "encoding control not exact")
    for (actual, _, _), archived in zip(direct_regions(fixed["runs"][0]), expected, strict=True):
        require(all(actual["region"][field] == val for field, val in archived.items()),
                "computed artifact-specific columns differ from independent archived control")
    require(counts["locations"]["paired"] == len(expected), "no actual text repair happened")
    other_units = deepcopy(doc)
    other_units["runs"][0]["columnKind"] = "unicodeCodePoints"
    units, _, _ = repair_regions(other_units, approved, originals)
    require(status(units, originals, audit_report) == observed, "alternate unit did not round-trip")
    shared = sum(x["region"] == y["region"] for (x, _, _), (y, _, _) in zip(
        direct_regions(fixed["runs"][0]), direct_regions(units["runs"][0]), strict=True
    ))
    return {"independent_reference_regions": len(expected), "unique_anchors": len(approved),
            "anchors_whose_columns_differ_by_encoding": sum(len(s) > 1 for s in alternate.values()),
            "utf16_and_code_point_regions_identical_on_control": shared, "utf16_round_trips": observed,
            "code_point_round_trips": status(units, originals, audit_report)}


def measure(base, samples, out):
    sys.path[:0] = [str(base / "code"), str(base / "revision6/replay")]
    from coordinate_audit import collect, historical_geometry
    from contextual_repair import COORDINATES, repair_regions
    from region_repair import propagate_verified_regions
    from report_integrity import _locations, audit_report
    from jsonschema import Draft4Validator

    scanner, records, _ = collect(base, samples)
    originals = {key: item[0] for key, item in records.items()}
    requested = set()
    for label in ("holdout-default", "holdout-nel"):
        for run in read(base / f"revision6/coordinates/{label}.sarif")["runs"]:
            requested.update(a["hashes"]["sha-256"] for a in run["artifacts"])
    for row in scanner.load_inventory(base / "revision6/corpus/inventory.csv"):
        if row["sha"] in requested:
            raw, failure = scanner.safe_read(samples, row)
            require(not failure, "new held-out source failed source hash check")
            originals[row["sha"]] = raw
    history = read(base / "coordinate-audit/baseline/observations.sarif")
    evidence, prior = historical_geometry(scanner, history, records)
    anchors = {(e["sha256"], e["published_byte_span"][0],
                e["published_byte_span"][1] - e["published_byte_span"][0]): e["span_sha256"] for e in evidence}
    fixed, stats, log = repair_regions(prior, anchors, originals)
    require(fixed == read(base / "revision6/coordinates/complete-repair.sarif"), "one-run historical result changed")
    require(remove_coordinates(fixed, COORDINATES, _locations) == remove_coordinates(prior, COORDINATES, _locations),
            "repair touched non-coordinate fields")
    require(status(fixed, originals, audit_report) == {"bounds-match": 2, "byte-only": 22},
            "unexpected historical result")
    fix_missing_unit, _, _ = repair_regions(history, anchors, originals)
    require(status(fix_missing_unit, originals, audit_report) == {"byte-only": 24}, "invented unknown textual unit")
    notes = audit_report(history, originals)
    validator = Draft4Validator(read(base / "schema/sarif-schema-2.1.0.json"))
    require(validator.is_valid(fixed), "historic repaired output failed schema")
    summary = {
        "historic": {"one_run_without_required_columnKind": not any("columnKind" in d for d in history["runs"]),
                     "locations_with_missing_unit_note": sum("column-kind-missing" in n["notes"] for n in notes),
                     "fully_paired": 2, "byte_only": 22, "edits": len(log),
                     "fallback_when_unit_missing": 24, "by_container": stats},
        "newlines": reproduce_newlines(base, originals, audit_report, repair_regions, propagate_verified_regions, validator),
        "artifact_encodings_and_column_units": encoding_checks(base, originals, audit_report, repair_regions, validator),
    }
    out.mkdir()
    (out / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
    print(json.dumps(summary, indent=2))


def main():
    p = argparse.ArgumentParser(description=__doc__)
    for option in ("base", "samples", "out"):
        p.add_argument("--" + option, type=Path, required=True)
    a = p.parse_args()
    measure(a.base.resolve(), a.samples.resolve(), a.out)


if __name__ == "__main__":
    main()
