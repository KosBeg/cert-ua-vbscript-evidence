"""Lift the measured scalar VBScript profile to single-assignment instructions."""

from __future__ import annotations

from dataclasses import dataclass
import math
from typing import Mapping

from benchmark import (
    Abstain, DBL, I16_MIN, I16_MAX, I32_MIN, I32_MAX, INT, LNG,
    Parser, Val, VbError, tokenize,
)


@dataclass(frozen=True)
class HexText:
    v: str
    tag = "String"


@dataclass(frozen=True)
class Instruction:
    slot: int
    operator: str
    operands: tuple[int, ...]
    sort: str
    value: str | int | float
    ast_path: tuple[int, ...]


class SourceParser(Parser):
    """Distinguish a bare hexadecimal literal from text converted with CLng."""

    def atom(self):
        token, digits = self.peek()
        if token == "hex":
            self.take()
            return ("hex_call", digits)
        if token == "barehex":
            _, value = super().atom()
            return ("bare_hex", value)
        return super().atom()


def as_integer(value: int, keep_long: bool) -> Val:
    if not I32_MIN <= value <= I32_MAX:
        raise Abstain("integer intermediate outside modeled Long range")
    tag = LNG if keep_long or not I16_MIN <= value <= I16_MAX else INT
    return Val(tag, value)


def as_double(value: float) -> Val:
    if not math.isfinite(value):
        raise Abstain("non-finite result outside modeled Double range")
    return Val(DBL, value)


def apply(operator: str, operands: tuple[Val | HexText, ...]) -> Val:
    if operator == "convert.hex":
        source, = operands
        if not isinstance(source, HexText):
            raise Abstain("expected hexadecimal text")
        return as_integer(int(source.v[2:], 16), keep_long=True)
    if any(isinstance(value, HexText) for value in operands):
        raise Abstain("expected numeric operands")
    if operator in ("pos", "neg"):
        value, = operands
        if operator == "pos":
            return value
        if value.tag == DBL:
            return as_double(-value.v)
        return as_integer(-value.v, keep_long=value.tag == LNG)
    left, right = operands
    if operator == "/":
        if not right.v:
            raise VbError("division by zero")
        return as_double(left.v / right.v)
    if operator not in ("+", "-"):
        raise Abstain("operator outside measured profile")
    result = left.v + right.v if operator == "+" else left.v - right.v
    if DBL in (left.tag, right.tag):
        return as_double(float(result))
    return as_integer(result, keep_long=LNG in (left.tag, right.tag))


def analyze(expr: str, bindings: Mapping[str, Val]) -> tuple[Val, tuple[Instruction, ...]]:
    if not expr.isascii() or not 0 < len(expr) <= 120:
        raise Abstain("expression outside scalar input limits")
    tree = SourceParser(tokenize(expr)).parse()
    graph: list[Instruction] = []
    values: list[Val | HexText] = []

    def emit(op, args, path, literal=None):
        value = literal if literal is not None else apply(op, tuple(values[i] for i in args))
        slot = len(graph)
        graph.append(Instruction(slot, op, args, value.tag, value.v, path))
        values.append(value)
        return slot

    def lower(node, path=()):
        kind = node[0]
        if len(path) > 24:
            raise Abstain("expression exceeds supported depth")
        if kind == "lit":
            return emit("literal", (), path, node[1])
        if kind == "bare_hex":
            return emit("literal.hex", (), path, node[1])
        if kind == "hex_call":
            text = emit("literal", (), path + (0,), HexText("&H" + node[1]))
            return emit("convert.hex", (text,), path)
        if kind == "id":
            if node[1].casefold() not in bindings:
                raise Abstain("unknown input binding")
            return emit("load." + node[1].casefold(), (), path, bindings[node[1].casefold()])
        if kind in ("neg", "pos"):
            child = lower(node[1], path + (0,))
            return emit(kind, (child,), path)
        _, op, left, right = node
        a = lower(left, path + (0,))
        b = lower(right, path + (1,))
        return emit(op, (a, b), path)

    result = lower(tree)
    value = values[result]
    if isinstance(value, HexText):
        raise Abstain("expected a numeric result")
    return value, tuple(graph)


def render_candidate(value: Val, policy: str) -> str:
    if policy not in ("numeric-literal", "explicit-type"):
        raise ValueError("unknown serialization policy")
    if value.tag == DBL:
        v = value.v
        text = repr(v)
        if not math.isfinite(v) or "e" in text.lower() or (not v and math.copysign(1, v) < 0):
            raise Abstain("Double outside tested text representations")
        return text if "." in text else text + ".0"
    if value.tag not in (INT, LNG):
        raise Abstain("expected a supported numeric subtype")
    v = str(value.v)
    if policy == "numeric-literal":
        return v
    convert = "CInt" if value.tag == INT else "CLng"
    return f"{convert}({v})"
