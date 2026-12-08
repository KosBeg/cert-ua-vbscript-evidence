"""Repair overlapping coordinate descriptions from verified byte anchors.

Scope is the direct locations, related locations and inlined thread-flow locations
already handled in revision 6. Text coordinates are computed for each run and
artifact, never supplied by the caller as part of the byte anchor.
"""
from bisect import bisect_left, bisect_right
from collections import Counter
from copy import deepcopy
from hashlib import sha256

from report_integrity import _locations, _plan, _run_ctx, resolve_artifact
from sarif_positions import CODE_POINTS, TextIndex

COORDINATES = ("startLine", "startColumn", "endLine", "endColumn",
               "charOffset", "charLength", "byteOffset", "byteLength")
CONTAINERS = ("locations", "relatedLocations", "threadFlows")


class InverseTextIndex(TextIndex):
    """Keep the forward range rules and invert them only at exact character boundaries."""

    def _char_index(self, byte):
        # Text columns do not count a byte-order mark. The byte index does.
        indexes = range(len(self._text) + 1)
        char = bisect_left(indexes, byte, key=self._byte)
        if char == len(indexes) or self._byte(char) != byte:
            raise ValueError("byte position is not an exact text boundary")
        return char

    def _units(self, start, stop, kind):
        if kind == CODE_POINTS:
            return stop - start
        return len(self._text[start:stop].encode("utf-16-le")) // 2

    def _line_position(self, char, kind):
        starts, ends = self._lines()
        line = bisect_right(starts, char) - 1
        if char > ends[line]:
            raise ValueError("boundary is inside a newline sequence")
        return line + 1, 1 + self._units(starts[line], char, kind)

    def coordinates(self, start, size, kind):
        first, stop = self._char_index(start), self._char_index(start + size)
        line, column = self._line_position(first, kind)
        end_line, end_column = self._line_position(stop, kind)
        result = {
            "startLine": line, "startColumn": column, "endLine": end_line, "endColumn": end_column,
            "charOffset": self._units(0, first, kind), "charLength": self._units(first, stop, kind),
        }
        bounds = start, start + size
        if self.line_span(result, kind) != bounds or self.char_span(result, kind) != bounds:
            raise ValueError("derived region does not round-trip")
        return result


def _validate_anchors(anchors, originals):
    file_hashes = {}
    for key, fingerprint in anchors.items():
        if not isinstance(key, tuple) or len(key) != 3:
            raise ValueError("expected a file digest and verified byte range")
        artifact, offset, length = key
        raw = originals.get(artifact)
        if not isinstance(raw, bytes):
            raise ValueError("missing trusted original")
        if artifact not in file_hashes:
            file_hashes[artifact] = sha256(raw).hexdigest()
        if file_hashes[artifact] != artifact:
            raise ValueError("trusted original hash differs")
        if (type(offset) is not int or type(length) is not int or offset < 0 or length < 0
                or offset + length > len(raw)):
            raise ValueError("anchor outside original bytes")
        if sha256(raw[offset:offset + length]).hexdigest() != fingerprint:
            raise ValueError("anchor slice hash differs")


def _text_index(ctx, artifact_index, resolved):
    # ctx is allocated per run. The artifact index also captures distinct
    # encodings of the same byte digest within one run.
    if artifact_index in ctx.text_indices:
        return ctx.text_indices[artifact_index]
    index = None
    if ctx.err is None and len(ctx.units) == 1:
        artifact_encoding = resolved.artifact.get("encoding", ctx.run.get("defaultEncoding"))
        if artifact_encoding is None or isinstance(artifact_encoding, str):
            status, plan, _ = _plan(resolved.raw, artifact_encoding)
            if status == "definite":
                try:
                    index = InverseTextIndex(resolved.raw, *plan, ctx.nl)
                except ValueError:
                    pass
    ctx.text_indices[artifact_index] = index
    return index


def _replace(region, target, path, log):
    previous = len(log)
    for field in COORDINATES:
        label = f"{path}/physicalLocation/region/{field}"
        if field not in target:
            if field in region:
                log.append({"path": label, "old": region.pop(field), "action": "remove"})
        elif field not in region or type(region[field]) is not type(target[field]) or region[field] != target[field]:
            entry = {"path": label, "new": target[field], "action": "add"}
            if field in region:
                entry.update(action="replace", old=region[field])
            region[field] = target[field]
            log.append(entry)
    return len(log) != previous


def repair_regions(document, anchors, originals):
    """Return a repaired copy, counts by container, and coordinate-only edit records.

    anchors maps (artifact sha256, byte offset, length) to the trusted span sha256.
    Text fields are restored only with definite decoding, one declared column unit,
    and a verified inverse line and character interval.
    """
    _validate_anchors(anchors, originals)
    output = deepcopy(document)
    counts = {key: Counter(matched=0, changed=0, paired=0, byte_only=0) for key in CONTAINERS}
    log = []
    cache = {}
    for run_index, run in enumerate(output["runs"]):
        ctx = _run_ctx(run, originals, cache)
        for result_index, result in enumerate(run.get("results", [])):
            for kind, item, location in _locations(result):
                physical = location.get("physicalLocation") if isinstance(location, dict) else None
                if not isinstance(physical, dict):
                    continue
                region, locator = physical.get("region"), physical.get("artifactLocation")
                if not isinstance(region, dict) or not isinstance(locator, dict):
                    continue
                start, length = region.get("byteOffset"), region.get("byteLength")
                if type(start) is not int or type(length) is not int:
                    continue
                resolved = resolve_artifact(run, locator, originals, cache)
                if resolved.category is not None or (resolved.digest, start, length) not in anchors:
                    continue
                target = {"byteOffset": start, "byteLength": length}
                index = _text_index(ctx, locator["index"], resolved)
                if index is not None:
                    try:
                        target.update(index.coordinates(start, length, ctx.units[0]))
                    except ValueError:
                        pass
                container = "threadFlows" if kind.startswith("codeFlows/") else kind
                path = f"/runs/{run_index}/results/{result_index}/{kind}/{item}"
                if container == "threadFlows":
                    path += "/location"
                totals = counts[container]
                totals["matched"] += 1
                totals["paired" if "startLine" in target else "byte_only"] += 1
                totals["changed"] += _replace(region, target, path, log)
    return output, {key: dict(group) for key, group in counts.items()}, log
