from __future__ import annotations

from collections import Counter
from html.parser import HTMLParser
import re

MAX_BYTES = 65_536
_ASCII_WS = " \t\r\n\f"
_ATTR_RE = re.compile(
    r"[ \t\r\n\f]+(?P<name>[A-Za-z][A-Za-z0-9_-]*)[ \t\r\n\f]*=[ \t\r\n\f]*"
    r"(?:\"(?P<dq>[^\"<>&\x00]*)\"|'(?P<sq>[^'<>&\x00]*)')",
    re.ASCII,
)
_END_TAG_RE = re.compile(r"</script[ \t\r\n\f]*>", re.ASCII | re.IGNORECASE)
_BODY_AMBIGUOUS_RE = re.compile(
    r"<!--|-->|--!>|<\s*/?\s*script(?=[\s/>]|$)", re.IGNORECASE
)
_DATA_AMBIGUOUS_RE = re.compile(r"<!--|<\s*/?\s*script\b", re.IGNORECASE)
_BLOCKED_CONTAINERS = frozenset({
    "textarea", "title", "xmp", "iframe", "noembed",
    "noframes", "noscript", "template", "svg", "math",
})


def _validate_start_tag(raw: str) -> str | None:
    if not (raw[:7].isascii() and raw[:7].lower() == "<script" and raw.endswith(">")):
        return "malformed_start_tag"
    pos, end = 7, len(raw) - 1
    if pos < end and raw[pos] not in _ASCII_WS:
        return "malformed_start_tag"
    attrs: dict[str, str] = {}
    has_dup = False
    while pos < end:
        m = _ATTR_RE.match(raw, pos, end)
        if m is None:
            if raw[pos:end].strip(_ASCII_WS) == "":
                break
            return "malformed_start_tag"
        name = m.group("name").lower()
        val = m.group("dq") if m.group("dq") is not None else m.group("sq")
        if name in attrs:
            has_dup = True
        attrs[name] = val
        pos = m.end()
    if "src" in attrs:
        return "has_src"
    if has_dup:
        return "duplicate_attr"
    if set(attrs) - {"language", "type"}:
        return "unexpected_attr"
    lang, typ = attrs.get("language"), attrs.get("type")
    if lang is None and typ is None:
        return "missing_vbscript_attr"
    lang_ok = lang is not None and lang.isascii() and lang.strip(_ASCII_WS).lower() == "vbscript"
    typ_ok = typ is not None and typ.isascii() and typ.strip(_ASCII_WS).lower() == "text/vbscript"
    if lang is not None and typ is not None:
        if lang_ok and typ_ok:
            return None
        return "conflicting_attr" if (lang_ok or typ_ok) else "non_vbscript_attr"
    return None if (lang_ok or typ_ok) else "non_vbscript_attr"


def strict_scripts(
    text: str, *, max_bytes: int = MAX_BYTES
) -> tuple[Counter[str], list[tuple[int, int]]]:
    if not isinstance(text, str):
        raise TypeError("text must be str")
    reasons: Counter[str] = Counter()
    if len(text) > max_bytes:
        reasons["input_too_large"] += 1
        return reasons, []

    line_starts = [0]
    nl = text.find("\n")
    while nl != -1:
        line_starts.append(nl + 1)
        nl = text.find("\n", nl + 1)

    ranges: list[tuple[int, int]] = []

    class _Parser(HTMLParser):
        def __init__(self) -> None:
            super().__init__(convert_charrefs=False)
            self.in_script = False
            self.in_style = False
            self.pending_start: int | None = None
            self.in_plaintext = False
            self.blocked: Counter[str] = Counter()
            self.tainted = False

        def _idx(self) -> int:
            lineno, offset = self.getpos()
            return line_starts[lineno - 1] + offset

        def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
            if tag == "style":
                self.in_style = True
                return
            if tag == "plaintext":
                self.in_plaintext = True
                return
            if tag in _BLOCKED_CONTAINERS:
                self.blocked[tag] += 1
                return
            if tag != "script":
                return
            self.in_script = True
            self.pending_start = None
            if self.tainted:
                reasons["rejected_after_taint"] += 1
                return
            if self.in_plaintext or any(self.blocked.values()):
                reasons["script_in_blocked_container"] += 1
                return
            raw = self.get_starttag_text()
            start = self._idx()
            if raw is None or text[start : start + len(raw)] != raw:
                reasons["offset_mismatch"] += 1
                self.tainted = True
                return
            err = _validate_start_tag(raw)
            if err is not None:
                reasons[err] += 1
                return
            self.pending_start = start + len(raw)

        def handle_startendtag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
            if tag == "script":
                reasons["self_closing_script"] += 1
                self.tainted = True
            elif tag == "plaintext":
                self.in_plaintext = True
            elif tag in _BLOCKED_CONTAINERS and tag not in ("svg", "math"):
                self.blocked[tag] += 1

        def handle_endtag(self, tag: str) -> None:
            if tag == "style":
                self.in_style = False
                return
            if tag in _BLOCKED_CONTAINERS:
                if self.blocked[tag] > 0:
                    self.blocked[tag] -= 1
                return
            if tag != "script":
                return
            if not self.in_script:
                reasons["orphan_end_tag"] += 1
                return
            body_start = self.pending_start
            self.in_script = False
            self.pending_start = None
            body_end = self._idx()
            if not _END_TAG_RE.match(text, body_end):
                reasons["malformed_end_tag"] += 1
                self.tainted = True
                return
            if body_start is None:
                return
            if body_end < body_start:
                reasons["offset_mismatch"] += 1
                self.tainted = True
                return
            body = text[body_start:body_end]
            if "\x00" in body:
                reasons["nul_in_body"] += 1
                return
            if _BODY_AMBIGUOUS_RE.search(body):
                reasons["ambiguous_body_markup"] += 1
                return
            ranges.append((body_start, body_end))
            reasons["accepted"] += 1

        def handle_comment(self, data: str) -> None:
            if "<script" in data.lower():
                reasons["script_in_comment"] += 1
            cstart = self._idx()
            close_pos = cstart + 4 + len(data)
            if (
                not text.startswith("<!--", cstart)
                or text[cstart + 4 : close_pos] != data
                or data.startswith((">", "->"))
                or "--!>" in data
                or not text.startswith("-->", close_pos)
            ):
                reasons["ambiguous_comment"] += 1
                self.tainted = True

        def handle_decl(self, decl: str) -> None:
            if not decl.lstrip(_ASCII_WS).lower().startswith("doctype"):
                reasons["non_doctype_decl"] += 1
                self.tainted = True

        def unknown_decl(self, data: str) -> None:
            reasons["unknown_decl"] += 1
            self.tainted = True

        def handle_pi(self, data: str) -> None:
            reasons["processing_instruction"] += 1

        def handle_data(self, data: str) -> None:
            if not self.in_script and not self.in_style and _DATA_AMBIGUOUS_RE.search(data):
                reasons["unparsed_script_or_comment_in_data"] += 1

    parser = _Parser()
    parser.feed(text)
    parser.close()
    if parser.in_script:
        reasons["unclosed_script"] += 1
    return reasons, ranges
