"""Geometry corpus for VBScript-identified CERT-UA samples (defensive SARIF study).

Records carry source identity, byte bounds and line/column numbers, with no source
text. The caller supplies block ranges using indices in the existing lexer view.
"""
import re

KEYWORDS = frozenset(("dim", "if", "for", "do", "while", "sub", "function"))
BOMS = (b"\xef\xbb\xbf", b"\xff\xfe", b"\xfe\xff")
LB_DEFAULT = re.compile(rb"\r\n|\n")        # ordered default: CRLF, LF
LB_NEL = re.compile(rb"\r\n|\n|\x85")       # default plus ISO-8859-1 C1 NEL


def _require(ok, msg):
    """Explicit invariant: raises ValueError instead of a bare assert."""
    if not ok:
        raise ValueError(msg)


def pick_anchors(scanner, raw, source, ranges, view, base, unit, codec):
    """Return (anchors, duplicate_count): earliest and latest control keyword per file."""
    cands = []
    for start, end, line in ranges:
        _require(0 <= start <= end and base + end * unit <= len(raw), "range outside raw bytes")
        for tokens, conditional in scanner.statements(view, start, end, line):
            if conditional or not tokens or any(t[0] in ("amb", "cont") for t in tokens):
                continue
            kind, text, pos, _ln = tokens[0]
            kw = text.lower()
            if kind != "id" or kw not in KEYWORDS:
                continue
            _require(start <= pos < pos + len(kw) <= end, "token position outside its range")
            off, size = base + pos * unit, len(kw) * unit
            _require(raw[off:off + size].decode(codec) == text, "lexer conflicts with source bytes")
            cands.append((off, off + size, kw))
    cands = sorted(set(cands))
    seen, dups = set(), 0
    for _b, _e, kw in cands:
        dups += kw in seen
        seen.add(kw)
    picked = cands[:1] + (cands[-1:] if len(cands) > 1 else [])
    return [{"begin": b, "end": e, "bounds": source.resolve(b, e)} for b, e, _ in picked], dups


def c1_eligible(raw):
    """8-bit controlled reading: has 0x85, no NUL, no BOM, no isolated CR."""
    return (b"\x85" in raw and b"\x00" not in raw and not raw.startswith(BOMS)
            and re.search(rb"\r(?!\n)", raw) is None)


def line_col(raw, endpoint, rx):
    """1-based line/column from raw[:endpoint] by plain terminator counting."""
    _require(0 <= endpoint <= len(raw), "endpoint outside raw bytes")
    marks = list(rx.finditer(raw[:endpoint]))
    return len(marks) + 1, endpoint - (marks[-1].end() if marks else 0) + 1


def infer_geometry(raw, anchors):
    """Compare default vs default+NEL line geometry per anchor; None if not eligible."""
    if not c1_eligible(raw):
        return None
    rows = []
    for a in anchors:
        d = [line_col(raw, p, LB_DEFAULT) for p in (a["begin"], a["end"])]
        n = [line_col(raw, p, LB_NEL) for p in (a["begin"], a["end"])]
        rows.append({"begin": a["begin"], "end": a["end"], "default": d, "nel": n, "changed": d != n})
    return rows
