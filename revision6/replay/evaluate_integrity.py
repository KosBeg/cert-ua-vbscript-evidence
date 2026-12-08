"""Compare SARIF structural and source-boundary diagnostics on the recorded corpus."""

import argparse
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from report_integrity import audit_report
from region_repair import propagate_verified_regions


REPORTS = {
    "historical": "coordinate-audit/baseline/observations.sarif",
    "corrected": "coordinate-audit/historical-byte-regions-verified.sarif",
    "published_regions": "coordinate-audit/regions.sarif",
    "encoding_conditional": "coordinate-audit/relative-repair/conditional.sarif",
    "declared_default_newlines": "coordinate-audit/newline-policy/default.sarif",
    "declared_alternative_newlines": "coordinate-audit/newline-policy/nel.sarif",
    "timer_observations": "cut-audit/scope/local-order.sarif",
    "loop_observations": "cut-audit/loop-observations/loop-flows.sarif",
}


def digest(document):
    return sha256(json.dumps(document, separators=(",", ":"), sort_keys=True).encode()).hexdigest()


def totals(findings):
    claims = Counter(row["status"] for row in findings)
    assumptions = Counter(row["assessment"] for row in findings if row.get("assessment"))
    verifier_notes = Counter(note for row in findings for note in row["notes"])
    by_container = {}
    for row in findings:
        kind = row["locator"][2].split("/")[0]
        group = by_container.setdefault(kind, Counter())
        group[row.get("assessment") or row["status"]] += 1
    return {"locations": len(findings), "results": dict(sorted(claims.items())),
            "conditional_results": dict(sorted(assumptions.items())),
            "notes": dict(sorted(verifier_notes.items())),
            "by_container": {kind: dict(counts) for kind, counts in by_container.items()}}


def evaluate(root, samples, include_schema):
    sys.path.insert(0, str(root / "code"))
    from coordinate_audit import collect, historical_geometry, sarif

    scanner, records, regions = collect(root, samples)
    originals = {key: item[0] for key, item in records.items()}
    tests = {name: json.loads((root / file).read_text()) for name, file in REPORTS.items()}
    evidence, prior = historical_geometry(scanner, tests["historical"], records)
    if prior != tests["corrected"]:
        raise ValueError("could not independently reproduce the earlier partial repair")
    anchors = {
        (e["sha256"], e["published_byte_span"][0],
         e["published_byte_span"][1] - e["published_byte_span"][0]):
        (e["span_sha256"], e["semantic_region"])
        for e in evidence
    }
    if len(anchors) != 12:
        raise ValueError("historical span keys unexpectedly collapsed")
    fixed, edits, changes = propagate_verified_regions(prior, anchors, originals)
    repeat, repeat_totals, repeat_edits = propagate_verified_regions(fixed, anchors, originals)
    if repeat != fixed or repeat_edits or any(v["changed"] for v in repeat_totals.values()):
        raise ValueError("verified repair must be idempotent")
    if edits != {"locations": {"matched": 12, "changed": 0},
                 "relatedLocations": {"matched": 0, "changed": 0},
                 "threadFlows": {"matched": 12, "changed": 12}}:
        raise ValueError("unexpected direct or nested repair counts")
    tests["complete_repair"] = fixed
    tests["full_region_series"] = sarif(regions)
    schema_check = None
    if include_schema:
        from jsonschema import Draft4Validator
        schema = json.loads((root / "schema/sarif-schema-2.1.0.json").read_text())
        schema_check = Draft4Validator(schema)

    summary, audit = {}, {}
    for name, document in tests.items():
        findings = audit_report(document, originals)
        audit[name] = findings
        summary[name] = {**totals(findings), "canonical_document_sha256": digest(document),
                         "schema_errors": sum(1 for _ in schema_check.iter_errors(document))
                         if schema_check is not None else None}

    # Check the source-evidence contrast against the archived labels.
    expected = {
        "corrected": {"bounds-match": 1, "byte-only": 11, "bounds-mismatch": 1, "undecidable": 11},
        "complete_repair": {"bounds-match": 2, "byte-only": 22},
        "full_region_series": {"bounds-match": 199, "byte-only": 68},
        "declared_default_newlines": {"bounds-match": 68},
        "declared_alternative_newlines": {"bounds-match": 68},
    }
    for name, claims in expected.items():
        if summary[name]["results"] != claims:
            raise ValueError(f"{name} did not reproduce its independently measured reference")
    historical = summary["historical"]
    if historical["results"].get("bounds-mismatch", 0) + historical["conditional_results"].get("conditional-mismatch", 0) != 24:
        raise ValueError("historical span disagreement coverage changed")

    # Test identity handling by ignoring local copies in the validation call.
    summary["historical_originals_unavailable"] = totals(audit_report(tests["historical"], {}))
    summary["repair"] = {"verified_anchor_count": len(anchors), "location_changes": edits,
                         "changed_coordinates": len(changes), "idempotent": True}
    return summary, audit, fixed, changes


def main():
    p = argparse.ArgumentParser(description=__doc__)
    for option in ("base", "samples", "out"):
        p.add_argument("--" + option, required=True, type=Path)
    p.add_argument("--schema", action="store_true")
    args = p.parse_args()
    summary, audit, fixed, changes = evaluate(args.base.resolve(), args.samples.resolve(), args.schema)
    args.out.mkdir()
    for name, data in (("summary", summary), ("findings", audit)):
        (args.out / f"{name}.json").write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")
    for name, data in (("complete-repair.sarif", fixed), ("repair-edits.json", changes)):
        (args.out / name).write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(summary, indent=2))


if __name__ == "__main__":
    main()
