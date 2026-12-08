"""Verify byte-only SARIF locations against the original files and archived anchors."""

import copy
import csv
import hashlib
import json
import sys
from argparse import ArgumentParser
from pathlib import Path

sys.dont_write_bytecode = True  # never write .pyc into the repo

BULLETIN = "6318634"


def require(condition, message):
    if not condition:
        raise ValueError(message)


def sample_path(root, name):
    path = root / name
    require(path.name == name and not path.is_symlink(), f"unsafe sample name: {name!r}")
    require(path.is_file() and path.resolve().parent == root, f"sample missing or outside samples directory: {name}")
    return path


def main():
    ap = ArgumentParser()
    ap.add_argument("repo", type=Path)
    ap.add_argument("samples", type=Path)
    args = ap.parse_args()
    repo, samples = args.repo.resolve(), args.samples.resolve()
    phase = repo / "phase"

    sarif_bytes = (phase / "phase.sarif").read_bytes()
    sarif = json.loads(sarif_bytes)
    require(len(sarif["runs"]) == 1, "expected exactly one run")
    run = sarif["runs"][0]
    require("columnKind" not in run, "run must not declare columnKind")
    require("defaultEncoding" not in run, "run must not declare a default encoding")
    require(all("encoding" not in artifact for artifact in run["artifacts"]), "artifact encoding declared")
    require(len(run["artifacts"]) == 3, "expected 3 artifacts")
    sarif_hashes = {a["hashes"]["sha-256"].lower(): a["hashes"]["md5"].lower() for a in run["artifacts"]}
    require(len(sarif_hashes) == 3, "artifact SHA-256 values are not unique")

    # Pinned inventory -> original sample bytes
    with open(phase / "source-inventory.csv", newline="", encoding="utf-8") as f:
        inv = [r for r in csv.DictReader(f) if r["cert_ua_article_id"] == BULLETIN]
    require(len(inv) == 3, f"expected 3 inventory rows for bulletin {BULLETIN}, got {len(inv)}")
    require({r["sha256"].lower() for r in inv} == set(sarif_hashes), "inventory/SARIF SHA-256 sets differ")
    blobs = {}
    for r in inv:
        require(r["md5_source"] == r["sha256_source"] == "CERT-UA", "expected two CERT-UA file identifiers")
        sha = r["sha256"].lower()
        data = sample_path(samples, r["local_filename"]).read_bytes()
        require(len(data) == int(r["bytes"]), f"size mismatch: {r['local_filename']}")
        require(hashlib.sha256(data).hexdigest() == sha, f"sha256 mismatch: {r['local_filename']}")
        require(hashlib.md5(data, usedforsecurity=False).hexdigest() == r["md5"].lower() == sarif_hashes[sha],
             f"md5 mismatch: {r['local_filename']}")
        blobs[sha] = data

    # Anchor map from span CSV, each verified against raw slices
    anchors = {}
    with open(phase / "source-spans.csv", newline="", encoding="utf-8") as f:
        for r in csv.DictReader(f):
            sha = r["sha256"].lower()
            if sha not in blobs:
                continue
            start, end = int(r["start"]), int(r["end"])
            require(0 <= start < end <= len(blobs[sha]), f"span out of range: {sha[:12]} {start}-{end}")
            require(r["md5"].lower() == sarif_hashes[sha], f"span md5 mismatch: {sha[:12]}")
            span = hashlib.sha256(blobs[sha][start:end]).hexdigest()
            require(span == r["span_sha256"].lower(), f"span hash mismatch: {sha[:12]} {start}-{end}")
            key = (sha, start, end - start)
            require(anchors.setdefault(key, span) == span, f"conflicting anchor {key}")
    require(anchors, "no anchors for the pinned files")

    # Stored definitions from audit.json
    with open(phase / "audit.json", encoding="utf-8") as f:
        projections = {}
        for p in json.load(f)["join_projections"]:
            sha = p["sha256"].lower()
            off, ln = p["definition_byte_offset"], p["definition_byte_length"]
            key = (sha, off, ln)
            fingerprint = p["definition_sha256"].lower()
            require(anchors.get(key) == fingerprint, f"definition differs from verified span: {sha[:12]}")
            require(projections.setdefault(key, fingerprint) == fingerprint, "conflicting definition")
    require(len(projections) == 6, "expected six archived definition intervals")

    # Independent walk of results/relatedLocations
    related = []
    for res in run["results"]:
        for rl in res.get("relatedLocations", []):
            pl = rl["physicalLocation"]
            sha = run["artifacts"][pl["artifactLocation"]["index"]]["hashes"]["sha-256"].lower()
            related.append((sha, pl["region"]["byteOffset"], pl["region"]["byteLength"]))
    slice_hashes = set()
    for key in related:
        sha, off, ln = key
        h = hashlib.sha256(blobs[sha][off:off + ln]).hexdigest()
        require(anchors.get(key) == h, f"relatedLocation not anchored: {key}")
        require(projections.get(key) == h, f"relatedLocation not in audit projections: {key}")
        slice_hashes.add(h)
    require(len(related) == 6, f"expected 6 relatedLocations, got {len(related)}")
    require(len(set(related)) == 6, "relatedLocation anchors are not unique")
    require(len({k[0] for k in related}) == 3, "relatedLocations must span 3 files")
    require(len(slice_hashes) == 2, f"expected 2 distinct slice hashes, got {len(slice_hashes)}")

    # Existing repair function, twice
    for sub in ("revision6", "revision7"):
        sys.path.insert(0, str(repo / sub / "replay"))
    from contextual_repair import repair_regions
    from report_integrity import audit_report

    original = copy.deepcopy(sarif)
    out, stats, changes = repair_regions(sarif, anchors, blobs)
    require(sarif == original == out and not changes, "repair changed the archive")
    expected = {"locations": 9, "relatedLocations": 6, "threadFlows": 12}
    for container, count in expected.items():
        require(stats[container] == {"matched": count, "changed": 0, "paired": 0, "byte_only": count},
                f"unexpected byte-only result for {container}: {stats[container]}")
    findings = audit_report(out, blobs)
    require(len(findings) == sum(expected.values()) and all(f["status"] == "byte-only" for f in findings),
            "byte-only audit disagrees with the container results")
    out2, stats2, second_changes = repair_regions(out, anchors, blobs)
    require(out2 == out == original and stats2 == stats and not second_changes, "repeat changed the archive")

    evidence = {
        f"phase/{name}": hashlib.sha256((phase / name).read_bytes()).hexdigest()
        for name in ("phase.sarif", "source-inventory.csv", "source-spans.csv", "audit.json")
    }
    report = {
        "bulletin_ids": [BULLETIN],
        "counts": {
            "anchors": len(anchors),
            "artifacts": len(run["artifacts"]),
            "audit_projections": len(projections),
            "distinct_slice_hashes": len(slice_hashes),
            "files_with_related_locations": len({k[0] for k in related}),
            "related_locations": len(related),
            "repair": stats,
            "unique_related_anchors": len(set(related)),
        },
        "evidence_sha256": evidence,
        "coordinate_edits": len(changes),
        "document_unchanged": out == original,
        "repeat_document_unchanged": out2 == out,
        "column_kind_declared": "columnKind" in run,
    }
    sys.stdout.buffer.write(
        json.dumps(report, sort_keys=True, indent=2).encode("utf-8") + b"\n"
    )


if __name__ == "__main__":
    main()
