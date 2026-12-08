"""sarif_positions: map SARIF regions to byte ranges over trusted, in-memory bytes.

Pure computation: never opens files and never executes anything.
"""
import re
from collections.abc import Mapping

UTF16 = "utf16CodeUnits"
CODE_POINTS = "unicodeCodePoints"

_SINGLE_BYTE = frozenset({"ascii", "latin-1", "cp1251", "cp1252", "cp866", "koi8-u"})
_CODECS = _SINGLE_BYTE | {"utf-8", "utf-16-le", "utf-16-be"}
_BOMS = {
    (2, "utf-16-le"): b"\xff\xfe",
    (2, "utf-16-be"): b"\xfe\xff",
    (3, "utf-8"): b"\xef\xbb\xbf",
}


def _int(region, key, default, low):
    """Return a plain int field (bool rejected) >= low, or default if absent."""
    if key not in region:
        if default is None:
            raise ValueError(f"missing required field {key!r}")
        return default
    value = region[key]
    if type(value) is not int or value < low:
        raise ValueError(f"invalid {key!r}: must be an integer >= {low}")
    return value


def _check_kind(kind):
    if kind not in (UTF16, CODE_POINTS):
        raise ValueError(f"unsupported column kind {kind!r}")


def _advance(text, start, end, units, kind):
    """Return the char index reached by moving `units` units from `start`.

    The result must not pass `end` (one-past-end is allowed) and, for UTF-16
    units, must not fall inside a surrogate pair.
    """
    if kind == CODE_POINTS:
        if start + units > end:
            raise ValueError("position outside allowed range")
        return start + units
    pos, done = start, 0
    while done < units:
        if pos >= end:
            raise ValueError("position outside allowed range")
        done += 2 if ord(text[pos]) > 0xFFFF else 1
        pos += 1
    if done != units:
        raise ValueError("position splits a surrogate pair")
    return pos


class TextIndex:
    def __init__(self, raw, codec, preamble, newline_sequences=("\r\n", "\n")):
        if not isinstance(raw, (bytes, bytearray)):
            raise ValueError("raw must be bytes or bytearray")
        if type(codec) is not str or codec not in _CODECS:
            raise ValueError(f"unsupported codec {codec!r}")
        if type(preamble) is not int or preamble not in (0, 2, 3):
            raise ValueError("preamble must be 0, 2 or 3")
        if preamble and bytes(raw[:preamble]) != _BOMS.get((preamble, codec)):
            raise ValueError("preamble does not match codec's byte order mark")
        seqs = newline_sequences
        if (not isinstance(seqs, tuple) or not seqs
                or any(type(s) is not str or not s for s in seqs)
                or len(set(seqs)) != len(seqs)):
            raise ValueError("newline_sequences must be a nonempty tuple of unique nonempty str")
        body = bytes(raw[preamble:])
        try:
            text = body.decode(codec, errors="strict")
            round_trips = text.encode(codec, errors="strict") == body
        except UnicodeError as exc:
            raise ValueError(f"cannot strictly decode as {codec}: {exc}") from exc
        if not round_trips:
            raise ValueError("decoded text does not round-trip to the original bytes")
        self._text, self._codec, self._pre = text, codec, preamble
        # Regex alternation is ordered and literal: first listed match wins at each position.
        self._newline = re.compile("|".join(re.escape(s) for s in seqs))
        self._starts = self._ends = None

    def _lines(self):
        if self._starts is None:
            starts, ends = [0], []
            for m in self._newline.finditer(self._text):
                ends.append(m.start())
                starts.append(m.end())
            ends.append(len(self._text))  # terminal (possibly empty) line
            self._starts, self._ends = starts, ends
        return self._starts, self._ends

    def _byte(self, index):
        """Byte offset (BOM included) of char index; slicing on code points is safe to encode."""
        if self._codec in _SINGLE_BYTE:
            return self._pre + index
        return self._pre + len(self._text[:index].encode(self._codec))

    def line_span(self, region, column_kind):
        _check_kind(column_kind)
        if not isinstance(region, Mapping):
            raise ValueError("region must be a mapping")
        start_line = _int(region, "startLine", None, 1)
        end_line = _int(region, "endLine", start_line, 1)
        start_col = _int(region, "startColumn", 1, 1)
        starts, ends = self._lines()
        if end_line < start_line or end_line > len(starts):
            raise ValueError("line range invalid or outside text")
        text = self._text
        s = _advance(text, starts[start_line - 1], ends[start_line - 1], start_col - 1, column_kind)
        if "endColumn" in region:
            end_col = _int(region, "endColumn", None, 1)
            e = _advance(text, starts[end_line - 1], ends[end_line - 1], end_col - 1, column_kind)
        else:
            e = ends[end_line - 1]
        if e < s:
            raise ValueError("region endpoints are reversed")
        return self._byte(s), self._byte(e)

    def char_span(self, region, unit):
        _check_kind(unit)
        if not isinstance(region, Mapping):
            raise ValueError("region must be a mapping")
        offset = _int(region, "charOffset", None, 0)
        length = _int(region, "charLength", 0, 0)
        text = self._text
        s = _advance(text, 0, len(text), offset, unit)
        e = _advance(text, s, len(text), length, unit)
        return self._byte(s), self._byte(e)
