"""report_integrity: offline SARIF 2.1.0 location audit against caller-verified original bytes.

Pure function of (document, originals). No file or network access, nothing printed, no source text in output.

Assumptions about sarif_positions (not verifiable here):
  * TextIndex(raw, codec, preamble, newline_sequences) takes the WHOLE original bytes; `preamble` is the
    BOM length in bytes. SARIF byte offsets are absolute, so the BOM is never removed from raw.
  * line_span(region, unit) / char_span(region, unit) return absolute (start, end) byte offsets into raw.
  * Every failure raises ValueError. Its message is never copied, since it could contain source text.

Conventions:
  * Units: run.columnKind (utf16CodeUnits / unicodeCodePoints) selects the unit for BOTH the line/column
    form and the charOffset/charLength form. If columnKind is absent, both units are evaluated and must
    agree exactly (note "column-kind-missing"; conformance is never claimed).
  * Locator = (run, result, kind, item). kind is "locations", "relatedLocations" or
    "codeFlows/<c>/threadFlows/<t>/locations". item is an index, or None for a malformed container.
    Malformed containers are reported, never skipped.
  * Statuses: unverified, inconsistent, partial, malformed, byte-only, bounds-match, bounds-mismatch,
    text-only, undecidable. "assessment" (conditional-match / conditional-mismatch / unresolved) appears
    only for an unproven finite codec hypothesis, and is always scoped to the listed candidate set.
  * evidence: only declared, byte-order-mark, ascii-text, encoding-hypothesis. Other facts go in "notes".
  * result.properties.spanSha256 is applied only to result.locations[0] when that is the single primary
    location. It is never applied to code-flow or related locations.
  * Digests come only from artifact.hashes["sha-256"]. A urn:sha256: URI is only checked for consistency.
    No other URI is dereferenced, and nothing is learned from file names.
"""
import hashlib
import re
from collections.abc import Mapping
from typing import NamedTuple

from sarif_positions import CODE_POINTS, UTF16, TextIndex

_UNITS = {"utf16CodeUnits": UTF16, "unicodeCodePoints": CODE_POINTS}
_URN = "urn:sha256:"
_HYP = ("utf-8", "cp1251", "cp1252", "latin-1", "cp866", "koi8-u")
_BOMS = ((b"\xef\xbb\xbf", "utf-8"), (b"\xff\xfe", "utf-16-le"), (b"\xfe\xff", "utf-16-be"))
_ALIASES = {
    "iso-8859-1": "latin-1", "iso_8859-1": "latin-1", "latin1": "latin-1", "l1": "latin-1",
    "cp819": "latin-1", "ibm819": "latin-1",
    "us-ascii": "ascii", "ascii": "ascii", "ansi_x3.4-1968": "ascii", "iso646-us": "ascii",
    "utf-8": "utf-8", "utf8": "utf-8", "utf-16": "utf-16", "utf-16le": "utf-16-le",
    "utf-16be": "utf-16-be", "windows-1251": "cp1251", "cp1251": "cp1251",
    "windows-1252": "cp1252", "cp1252": "cp1252", "cp866": "cp866", "ibm866": "cp866",
    "csibm866": "cp866", "koi8-u": "koi8-u",
}
_PRINTABLE = bytes(range(32, 127)) + b"\t\r\n"
_CTRL = bytes(set(range(32)) - {9, 10, 13} | {127})
_LOCATORS = ("byteOffset", "startLine", "charOffset")
_PAIRS = (("byteLength", "byteOffset"), ("charLength", "charOffset"), ("endLine", "startLine"),
          ("startColumn", "startLine"), ("endColumn", "startLine"))
_EVALUATED = {"byte-only", "text-only", "bounds-match", "bounds-mismatch", "invalid-text-location", "undecidable"}


class Resolved(NamedTuple):
    """Artifact resolution. category is None only when `raw` is verified; else 'unverified'/'inconsistent'."""
    artifact: dict | None
    raw: bytes | None
    digest: str | None
    category: str | None
    code: str | None


class _Ctx(NamedTuple):
    run: dict
    originals: Mapping
    cache: dict
    text_indices: dict
    decode_plans: dict
    units: tuple
    nl: tuple
    err: str | None
    notes: tuple


class _Disagree(ValueError):
    """The two column units gave different byte spans."""


# ---------------------------------------------------------------- small helpers
def _int(v):
    return isinstance(v, int) and not isinstance(v, bool)


def _hex(v):
    return isinstance(v, str) and re.fullmatch(r"[0-9a-f]{64}", v) is not None


def _has(region, key):
    return region.get(key, -1) != -1


def _f(status, reason=None, evidence=(), notes=(), **extra):
    d = {"status": status, "reason": reason, "evidence": list(evidence), "notes": list(notes)}
    d.update({k: v for k, v in extra.items() if v is not None})
    return d


def _finding(locator, f):
    return {"locator": locator, **f}


def _urn_ok(uri, digest):
    return uri is None or (isinstance(uri, str)
                           and (not uri.lower().startswith(_URN) or uri[len(_URN):] == digest))


# ---------------------------------------------------------------- artifact resolution
def _fail(category, code, art=None, digest=None):
    return Resolved(art, None, digest, category, code)


def _load(art, originals):
    h = art.get("hashes")
    d = h.get("sha-256") if isinstance(h, dict) else None
    if not _hex(d):
        return _fail("unverified", "no-sha256", art)
    raw = originals.get(d)
    if type(raw) is not bytes:
        return _fail("unverified", "original-missing", art, d)
    if hashlib.sha256(raw).hexdigest() != d:
        return _fail("inconsistent", "registry-hash-mismatch", art, d)
    n = art.get("length", -1)
    if n != -1 and not (_int(n) and n == len(raw)):
        return _fail("inconsistent", "length-mismatch", art, d)
    loc = art.get("location")
    if not _urn_ok(loc.get("uri") if isinstance(loc, dict) else None, d):
        return _fail("inconsistent", "artifact-uri-hash-mismatch", art, d)
    return Resolved(art, raw, d, None, None)


def resolve_artifact(run, artifact_location, originals, cache=None):
    """Resolve artifactLocation.index inside `run` to verified original bytes (hashed once per artifact).

    `cache` is an optional dict valid for one document only (keys use id(run)). Never dereferences a URI.
    """
    arts = run.get("artifacts") if isinstance(run, dict) else None
    idx = artifact_location.get("index") if isinstance(artifact_location, dict) else None
    if not (isinstance(arts, list) and _int(idx) and 0 <= idx < len(arts) and isinstance(arts[idx], dict)):
        return _fail("unverified", "bad-artifact-index")
    cache = {} if cache is None else cache
    key = (id(run), idx)
    if key not in cache:
        cache[key] = _load(arts[idx], originals)
    res = cache[key]
    if res.category is None and not _urn_ok(artifact_location.get("uri"), res.digest):
        return _fail("inconsistent", "location-uri-hash-mismatch", res.artifact, res.digest)
    return res


# ---------------------------------------------------------------- encoding
def _bom(raw):
    return next(((c, len(b)) for b, c in _BOMS if raw.startswith(b)), (None, 0))


def _fixed(raw, codec, n, ev):
    try:
        raw[n:].decode(codec)
    except UnicodeError:
        return "error", "decode-failed", ev
    return "definite", (codec, n), ev


def _round_trips(raw, codec):
    try:
        return raw.decode(codec).encode(codec) == raw
    except UnicodeError:
        return False


def _plan(raw, name):
    """-> (mode, plan | reason, evidence); mode in definite / hypothesis / error."""
    if raw.startswith((b"\xff\xfe\x00\x00", b"\x00\x00\xfe\xff")):
        return "error", "encoding-unrecognized", []
    bom, n = _bom(raw)
    if name is None:
        if bom:
            return _fixed(raw, bom, n, ["byte-order-mark"])
        if not raw.translate(None, _PRINTABLE):
            return _fixed(raw, "ascii", 0, ["ascii-text"])
        if raw.translate(None, _CTRL) != raw:
            return "error", "binary-or-nul", []
        return "hypothesis", [(c, 0) for c in _HYP if _round_trips(raw, c)], ["encoding-hypothesis"]
    codec = _ALIASES.get(name.strip().lower())
    if codec is None:
        return "error", "encoding-unrecognized", []
    allowed = ("utf-16-le", "utf-16-be") if codec == "utf-16" else (codec,)
    ev = ["declared"] + (["byte-order-mark"] if bom else [])
    if bom and bom not in allowed:
        return "error", "bom-conflict", ev
    if codec == "utf-16" and not bom:
        return "error", "bom-required", ev
    return _fixed(raw, bom if codec == "utf-16" else codec, n, ev)


# ---------------------------------------------------------------- spans
def _byte_span(region, size):
    off = region.get("byteOffset", -1)
    if off == -1:
        return None, None
    ln = region.get("byteLength", 0)
    if not (_int(off) and _int(ln)) or off < 0 or ln < 0 or off + ln > size:
        return None, "bad-byte-range"
    return (off, off + ln), None


def _spans(ctx, raw, plan, region):
    key = id(raw), *plan
    if key not in ctx.text_indices:
        ctx.text_indices[key] = TextIndex(raw, plan[0], plan[1], ctx.nl)
    idx = ctx.text_indices[key]
    found = {}
    if _has(region, "startLine"):
        found["line"] = {tuple(idx.line_span(region, u)) for u in ctx.units}
    if _has(region, "charOffset"):
        found["char"] = {tuple(idx.char_span(region, u)) for u in ctx.units}
    if any(len(s) > 1 for s in found.values()):
        raise _Disagree
    return {k: next(iter(s)) for k, s in found.items()}


def _definite(ctx, raw, plan, region, bspan, base):
    try:
        spans = _spans(ctx, raw, plan, region)
    except _Disagree:
        return _f("undecidable", "unit-disagreement", **base), bspan
    except ValueError:
        return _f("invalid-text-location", "text-index-error", **base), bspan
    if bspan:
        spans["byte"] = bspan
    distinct = set(spans.values())
    if len(distinct) > 1:
        return _f("bounds-mismatch", "span-differs", spans=spans, **base), bspan
    return _f("bounds-match" if bspan else "text-only", **base), bspan or distinct.pop()


def _hypothesis(ctx, raw, plans, region, bspan, base):
    out = {c: "decode-failed" for c in _HYP}
    seen = set()
    for plan in plans:
        try:
            sp = _spans(ctx, raw, plan, region)
        except _Disagree:
            out[plan[0]] = "unit-disagreement"
            continue
        except ValueError:
            out[plan[0]] = "error"
            continue
        if bspan:
            sp["byte"] = bspan
        if len(sp) < 2:
            out[plan[0]] = "computed"
            seen.update(sp.values())
        else:
            out[plan[0]] = "match" if len(set(sp.values())) == 1 else "mismatch"
    live = set(out.values()) - {"decode-failed"}
    if live == {"match"}:
        a = "conditional-match"
    elif live == {"mismatch"}:
        a = "conditional-mismatch"
    elif live == {"computed"}:
        a = "unresolved" if len(seen) > 1 else None
    else:
        a = "unresolved"
    return _f("undecidable", "encoding-unproven", assessment=a, outcomes=out, scope=list(_HYP), **base)


# ---------------------------------------------------------------- per-location audit
def _run_ctx(run, originals, cache):
    ck = run.get("columnKind")
    seq = run.get("newlineSequences", ["\r\n", "\n"])
    de = run.get("defaultEncoding")
    err, notes, units = None, (), ()
    if ck is None:
        units, notes = (UTF16, CODE_POINTS), ("column-kind-missing",)
    elif isinstance(ck, str) and ck in _UNITS:
        units = (_UNITS[ck],)
    else:
        err = "bad-column-kind"
    nl_ok = (isinstance(seq, (list, tuple)) and seq and all(isinstance(s, str) and s for s in seq)
             and len(set(seq)) == len(seq))
    err = err or (None if nl_ok else "bad-newline-sequences")
    err = err or (None if de is None or isinstance(de, str) else "bad-default-encoding")
    return _Ctx(run, originals, cache, {}, {}, units, tuple(seq) if nl_ok else (), err, notes)


def _shape(pl):
    if not isinstance(pl, dict):
        return "malformed", "physical-location"
    for k in ("artifactLocation", "region"):
        v = pl.get(k)
        if v is None:
            return "partial", f"no-{k}"
        if not isinstance(v, dict):
            return "malformed", f"bad-{k}"
    rg = pl["region"]
    if not any(_has(rg, k) for k in _LOCATORS) or any(_has(rg, a) and not _has(rg, b) for a, b in _PAIRS):
        return "partial", "region-fields"
    return None


def _classify(ctx, region, res):
    """-> (finding, target byte span for spanSha256 or None)."""
    raw, art = res.raw, res.artifact
    bspan, bad = _byte_span(region, len(raw))
    if bad:
        return _f("inconsistent", bad), None
    if not (_has(region, "startLine") or _has(region, "charOffset")):
        return _f("byte-only"), bspan
    name = art.get("encoding")
    name = ctx.run.get("defaultEncoding") if name is None else name
    if ctx.err or not (name is None or isinstance(name, str)):
        return _f("undecidable", ctx.err or "bad-encoding", notes=ctx.notes), bspan
    plan_key = id(raw), name
    if plan_key not in ctx.decode_plans:
        ctx.decode_plans[plan_key] = _plan(raw, name)
    mode, plan, ev = ctx.decode_plans[plan_key]
    base = {"evidence": ev, "notes": ctx.notes}
    if mode == "error":
        return _f("undecidable", plan, **base), bspan
    if mode == "definite":
        return _definite(ctx, raw, plan, region, bspan, base)
    return _hypothesis(ctx, raw, plan, region, bspan, base), bspan


def _apply_fp(raw, f, target, fp):
    if fp is None or f["status"] not in _EVALUATED:
        return f
    if not _hex(fp):
        return _f("inconsistent", "bad-span-sha256", f["evidence"], f["notes"])
    if target is None:
        return f
    if hashlib.sha256(raw[target[0]:target[1]]).hexdigest() != fp:
        return _f("inconsistent", "span-sha256-mismatch", f["evidence"], f["notes"])
    f["notes"].append("span-sha256-verified")
    return f


def _audit_location(ctx, loc, fp):
    if not isinstance(loc, dict):
        return _f("malformed", "location")
    pl = loc.get("physicalLocation")
    if pl is None:
        return None  # logical-only location: outside this profile
    bad = _shape(pl)
    if bad:
        return _f(*bad)
    res = resolve_artifact(ctx.run, pl["artifactLocation"], ctx.originals, ctx.cache)
    if res.category:
        return _f(res.category, res.code)
    f, target = _classify(ctx, pl["region"], res)
    return _apply_fp(res.raw, f, target, fp)


# ---------------------------------------------------------------- traversal
def _items(parent, key, kind):
    v = parent.get(key, [])
    if not isinstance(v, list):
        yield kind, None, None
        return
    for i, x in enumerate(v):
        yield kind, i, x


def _locations(result):
    yield from _items(result, "locations", "locations")
    yield from _items(result, "relatedLocations", "relatedLocations")
    for _, c, cf in _items(result, "codeFlows", "codeFlows"):
        if c is None:
            yield "codeFlows", None, None
            continue
        base = f"codeFlows/{c}/threadFlows"
        if not isinstance(cf, dict):
            yield f"codeFlows/{c}", None, None
            continue
        for _, t, tf in _items(cf, "threadFlows", base):
            kind = f"{base}/{t}/locations"
            if t is None or not isinstance(tf, dict):
                yield (base if t is None else kind), None, None
                continue
            for k, i, tl in _items(tf, "locations", kind):
                if i is None or not isinstance(tl, dict):
                    yield k, i, tl  # malformed element or container
                elif "location" in tl:
                    yield k, i, tl["location"]


def _audit_result(ctx, r, j, result):
    props = result.get("properties")
    # a non-dict `properties` becomes an invalid fingerprint (0), so it fails closed on the primary location
    fp = props.get("spanSha256") if isinstance(props, dict) else (None if props is None else 0)
    locs = result.get("locations")
    out = []
    for kind, item, loc in _locations(result):
        key = (r, j, kind, item)
        if item is None:
            out.append(_finding(key, _f("malformed", "container")))
            continue
        primary = kind == "locations" and item == 0 and isinstance(locs, list) and len(locs) == 1
        try:
            f = _audit_location(ctx, loc, fp if primary else None)
        except (TypeError, KeyError, AttributeError):
            f = _f("malformed", "unexpected-shape")
        if f is not None:
            out.append(_finding(key, f))
    return out


def _audit_run(r, run, originals, cache):
    results = run.get("results", []) if isinstance(run, dict) else None
    if not isinstance(results, list):
        return [_finding((r, None, "run", None), _f("malformed", "run"))]
    ctx = _run_ctx(run, originals, cache)
    out = []
    for j, res in enumerate(results):
        if isinstance(res, dict):
            out.extend(_audit_result(ctx, r, j, res))
        else:
            out.append(_finding((r, j, "result", None), _f("malformed", "result")))
    return out


def audit_report(document, originals):
    """Audit every physical location of a parsed SARIF report; returns a list of finding dicts.

    originals: Mapping sha256-hex -> immutable `bytes`, already verified by the caller against a trusted
    registry. Each finding has locator, status, reason, evidence, notes and, where applicable, spans,
    assessment, outcomes and scope. Anything malformed fails closed as a "malformed" finding.
    """
    if not (isinstance(originals, Mapping) and isinstance(document, dict)
            and document.get("version") == "2.1.0" and isinstance(document.get("runs"), list)):
        return [_finding((None, None, None, None), _f("malformed", "document-or-originals"))]
    out, cache = [], {}
    for r, run in enumerate(document["runs"]):
        out.extend(_audit_run(r, run, originals, cache))
    return out
