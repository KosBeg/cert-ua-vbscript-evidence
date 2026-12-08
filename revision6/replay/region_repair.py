"""Propagate independently verified byte-span regions to every direct SARIF location.

Scope: runs[].results[].{locations, relatedLocations, codeFlows[].threadFlows[].locations[].location}.
Nothing else is walked. A region is touched only when:
  * its artifact resolves via report_integrity.resolve_artifact with category None (bytes verified),
  * it carries int byteOffset/byteLength, and (digest, byteOffset, byteLength) is a preapproved anchor.
Regions without byte coordinates are never matched. Only COORD_KEYS are written;
properties, snippet, message, etc. are untouched. The input document is never mutated.
"""
from __future__ import annotations

import copy
from hashlib import sha256

from report_integrity import resolve_artifact

COORD_KEYS = frozenset({"startLine", "startColumn", "endLine", "endColumn",
                        "charOffset", "charLength", "byteOffset", "byteLength"})
CONTAINERS = ("locations", "relatedLocations", "threadFlows")


def _is_int(v) -> bool:
    return type(v) is int


def _validate_anchors(anchors: dict, originals: dict) -> None:
    verified_files = {}
    for key, (fingerprint, repl) in anchors.items():
        if not (isinstance(key, tuple) and len(key) == 3):
            raise ValueError(f"anchor key must be (sha256, byteOffset, byteLength): {key!r}")
        sha, off, ln = key
        data = originals.get(sha)
        if not isinstance(data, (bytes, bytearray)):
            raise ValueError(f"no authoritative bytes for anchor digest {sha!r}")
        if sha not in verified_files:
            verified_files[sha] = sha256(data).hexdigest()
        if verified_files[sha] != sha:
            raise ValueError(f"artifact differs from anchor digest {sha!r}")
        if not (_is_int(off) and _is_int(ln)) or off < 0 or ln < 0 or off + ln > len(data):
            raise ValueError(f"anchor span out of bounds for {sha!r}: offset={off!r} length={ln!r}")
        if sha256(data[off:off + ln]).hexdigest() != fingerprint:
            raise ValueError(f"span differs from independently obtained anchor digest {sha!r}")
        if not isinstance(repl, dict):
            raise ValueError(f"replacement for {key!r} must be a dict")
        extra = set(repl) - COORD_KEYS
        if extra:
            raise ValueError(f"replacement for {key!r} has non-coordinate keys: {sorted(extra)}")
        if repl.get("byteOffset") != off or repl.get("byteLength") != ln \
                or not (_is_int(repl.get("byteOffset")) and _is_int(repl.get("byteLength"))):
            raise ValueError(f"replacement byte span differs from anchor span for {key!r}")


def _seq(obj, key) -> list:
    val = obj.get(key) if isinstance(obj, dict) else None
    return val if isinstance(val, list) else []


def _patch(run, loc, path, container, anchors, originals, counts, audit) -> None:
    phys = loc.get("physicalLocation") if isinstance(loc, dict) else None
    if not isinstance(phys, dict):
        return
    region, locator = phys.get("region"), phys.get("artifactLocation")
    if not isinstance(region, dict) or not isinstance(locator, dict):
        return
    off, ln = region.get("byteOffset"), region.get("byteLength")
    if not (_is_int(off) and _is_int(ln)):
        return
    res = resolve_artifact(run, locator, originals)
    if res.category is not None:  # bytes not verified -> do not trust this artifact
        return
    anchor = anchors.get((res.digest, off, ln))
    if anchor is None:
        return
    _, repl = anchor
    counts[container]["matched"] += 1
    before = len(audit)
    for k in sorted(COORD_KEYS & region.keys() - repl.keys()):
        audit.append({"path": f"{path}/physicalLocation/region/{k}", "old": region.pop(k),
                      "action": "remove"})
    for k, new in repl.items():
        old = region.get(k, None)
        if k not in region or old != new or type(old) is not type(new):
            audit.append({"path": f"{path}/physicalLocation/region/{k}", "old": old,
                          "new": new, "action": "replace" if k in region else "add"})
            region[k] = new
    if len(audit) > before:
        counts[container]["changed"] += 1


def propagate_verified_regions(sarif: dict, anchors: dict, originals: dict):
    """Return (patched_document, counts, audit).

    counts: {container: {"matched": n, "changed": n}} for locations / relatedLocations / threadFlows.
    audit: JSON-pointer-addressed coordinate edits with old and new values.
    anchors: (artifact SHA-256, byte offset, length) -> (span SHA-256, coordinate fields).
    """
    _validate_anchors(anchors, originals)
    doc = copy.deepcopy(sarif)
    counts = {c: {"matched": 0, "changed": 0} for c in CONTAINERS}
    audit: list[dict] = []
    for ri, run in enumerate(_seq(doc, "runs")):
        for pi, result in enumerate(_seq(run, "results")):
            base = f"/runs/{ri}/results/{pi}"
            for name in ("locations", "relatedLocations"):
                for i, loc in enumerate(_seq(result, name)):
                    _patch(run, loc, f"{base}/{name}/{i}", name, anchors, originals, counts, audit)
            for ci, flow in enumerate(_seq(result, "codeFlows")):
                for ti, thread in enumerate(_seq(flow, "threadFlows")):
                    for li, tfl in enumerate(_seq(thread, "locations")):
                        loc = tfl.get("location") if isinstance(tfl, dict) else None
                        p = f"{base}/codeFlows/{ci}/threadFlows/{ti}/locations/{li}/location"
                        _patch(run, loc, p, "threadFlows", anchors, originals, counts, audit)
    return doc, counts, audit
