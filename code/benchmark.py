#!/usr/bin/env python3
"""Benchmark: independent typed-AST reference evaluator vs. the unchanged legacy two-tag observer.

Usage: python benchmark.py --sites sites.csv --legacy-zip ORIGINAL.zip --out out.csv

Reference side (written from scratch; no generic eval, no reuse of any baseline):
  tokenizer -> recursive descent -> tuple AST -> typed evaluation over Integer / Long / Double.
  * decimal integer literal: Integer if <= 32767, Long if <= 2^31-1, otherwise abstain.
  * decimal fraction literal (digits '.' digits): native Double (float(text), correctly rounded).
  * CLng("&H<1-8 hex>"): Long. Values 0..0x7FFFFFFF are read as positive. This is a DECLARED
    MODELED CONVENTION (not a claim about any host); 0x8000..0xFFFF is flagged in the reason.
  * unary +/-: keep the tag; Integer promotes to Long when it leaves the 16-bit range;
    Double negation preserves signed zero.
  * binary +/-: Double if either side is Double (IEEE float arithmetic); otherwise exact integer
    arithmetic, Long is sticky, Integer promotes to Long outside 16-bit, abstain outside int32.
  * '/': always Double (true division). Zero divisor is a definite 'error' (runtime error 11).
  * '*': NOT modeled and NOT measured; always abstains.
  * Identifiers: unknown unless the single conditional binding below applies.
  * Conditional binding: only report_id 6318634 + kind increment_known + the token stream
    exactly `waited + 0.5` binds waited to the initial Integer 0. Nothing else is bound.
  Statuses: ok | error (definite modeled runtime error) | abstain (unsupported or uncertain).

Legacy side: the real, unmodified `tagged_observer.py` and the vendored `prototype/` and
`experiments/` modules are extracted (only whitelisted .py members, path-checked) from the
original ZIP into a private temporary directory and imported from there. Real functions used:
  is_allowlisted_expression, load_and_verify_vendored_modules (pinned SHA-256 checks),
  analyze_expression, VBExpr(...).all, map_expr, constant_integer, render, eval_t1_ast.
Differences from the original entry point (run_experiment / main): the original only accepts the
three registry scalars pinned by SHA-256 and compares to recorded Wine output; this adapter feeds
each site expression through the same per-expression steps (allowlist, admit guard, pre-fold AST,
cross-check, T1 transfer) and skips registry, Wine and CSV/JSON regeneration. Legacy statuses:
  ok       -> T1 value and tag
  refused  -> outside allowlist, admit guard refusal, or the observer's own Unsupported
  error    -> any other exception (type name recorded) or failure to load the legacy code;
              no result is ever substituted.
"""
from __future__ import annotations

import argparse
import csv
import importlib.util
import math
import re
import sys
import tempfile
import zipfile
from dataclasses import dataclass
from pathlib import Path

I16_MIN, I16_MAX = -(1 << 15), (1 << 15) - 1
I32_MIN, I32_MAX = -(1 << 31), (1 << 31) - 1
INT, LNG, DBL = "Integer", "Long", "Double"
OUT_FIELDS = ["site_id", "scope", "reference_status", "reference_value", "reference_type",
              "legacy_status", "legacy_value", "legacy_type", "reason"]


class Abstain(Exception):
    """Unsupported or uncertain: no claim is made."""


class VbError(Exception):
    """Definite modeled runtime error."""


@dataclass(frozen=True)
class Val:
    tag: str
    v: int | float


# ---------------------------------------------------------------- reference evaluator
TOKEN = re.compile(
    r'\s*(?:(?P<hex>CLng\("&H(?P<hd>[0-9A-Fa-f]{1,8})"\))'
    r'|(?P<barehex>&H(?P<bhd>[0-9A-Fa-f]{1,8}))(?![\w&])'
    r'|(?P<num>\d+\.\d+|\.\d+|\d+)|(?P<id>[A-Za-z_]\w*)|(?P<op>[-+*/()]))', re.I)


def tokenize(s: str) -> list[tuple[str, str]]:
    toks, pos = [], 0
    while True:
        m = TOKEN.match(s, pos)
        if not m:
            if s[pos:].strip():
                raise Abstain(f"unrecognized syntax at offset {pos}")
            return toks
        kind = m.lastgroup
        digits = {"hex": "hd", "barehex": "bhd"}.get(kind, kind)
        toks.append((kind, m.group(digits)))
        pos = m.end()


class Parser:
    def __init__(self, toks):
        self.t, self.i = toks, 0

    def peek(self):
        return self.t[self.i] if self.i < len(self.t) else (None, None)

    def take(self):
        tok = self.peek()
        if tok[0] is None:
            raise Abstain("unexpected end of expression")
        self.i += 1
        return tok

    def parse(self):
        node = self.add()
        if self.i != len(self.t):
            raise Abstain("trailing tokens")
        return node

    def add(self):
        node = self.mul()
        while self.peek() in (("op", "+"), ("op", "-")):
            node = ("bin", self.take()[1], node, self.mul())
        return node

    def mul(self):
        node = self.unary()
        while self.peek() in (("op", "/"), ("op", "*")):
            node = ("bin", self.take()[1], node, self.unary())
        return node

    def unary(self):
        if self.peek() in (("op", "-"), ("op", "+")):
            return ("neg" if self.take()[1] == "-" else "pos", self.unary())
        return self.atom()

    def atom(self):
        kind, text = self.take()
        if kind == "num":
            if "." in text:
                return ("lit", Val(DBL, float(text)))
            n = int(text)
            if n > I32_MAX:
                raise Abstain(f"integer literal {n} above int32 range")
            return ("lit", Val(INT if n <= I16_MAX else LNG, n))
        if kind == "hex":
            u = int(text, 16)
            if u > I32_MAX:
                raise Abstain(f"hex &H{text} above 0x7FFFFFFF")
            return ("hexlit", Val(LNG, u))
        if kind == "barehex":
            if len(text) not in (2, 3):
                raise Abstain("width outside the measured bare hexadecimal literal profile")
            return ("lit", Val(INT, int(text, 16)))
        if kind == "id":
            return ("id", text)
        if text == "(":
            node = self.add()
            if self.take() != ("op", ")"):
                raise Abstain("missing closing parenthesis")
            return node
        raise Abstain(f"unexpected token {text!r}")


def integer_result(n: int, forced_long: bool) -> Val:
    if not I32_MIN <= n <= I32_MAX:
        raise Abstain(f"integer result {n} outside int32; promotion not modeled")
    return Val(LNG if forced_long or not I16_MIN <= n <= I16_MAX else INT, n)


def checked_double(x: float) -> Val:
    if not math.isfinite(x):
        raise Abstain("non-finite Double result")
    return Val(DBL, x)


def evaluate(node, env: dict[str, Val], notes: list[str]) -> Val:
    op = node[0]
    if op == "lit":
        return node[1]
    if op == "hexlit":
        if 0x8000 <= node[1].v <= 0xFFFF:
            notes.append("hex in 0x8000..0xFFFF read positive by declared modeled convention")
        return node[1]
    if op == "id":
        if node[1] not in env:
            raise Abstain(f"unknown identifier {node[1]!r}")
        return env[node[1]]
    if op in ("neg", "pos"):
        x = evaluate(node[1], env, notes)
        if op == "pos":
            return x
        return Val(DBL, -x.v) if x.tag == DBL else integer_result(-x.v, x.tag == LNG)
    _, sym, left, right = node
    a, b = evaluate(left, env, notes), evaluate(right, env, notes)
    if sym == "*":
        raise Abstain("operator * is not modeled or measured")
    if sym == "/":
        if b.v == 0:
            raise VbError("division by zero")
        return checked_double(a.v / b.v)
    if DBL in (a.tag, b.tag):
        return checked_double(float(a.v) + float(b.v) if sym == "+" else float(a.v) - float(b.v))
    return integer_result(a.v + b.v if sym == "+" else a.v - b.v, LNG in (a.tag, b.tag))


def format_value(v: Val) -> str:
    return repr(v.v) if v.tag == DBL else str(v.v)


def reference_eval(row: dict[str, str]) -> tuple[str, str, str, str]:
    """Return (status, value, type, reason)."""
    notes: list[str] = []
    try:
        toks = tokenize(row["expr"])
        env: dict[str, Val] = {}
        if (row["report_id"].strip() == "6318634" and row["kind"].strip() == "increment_known"
                and toks == [("id", "waited"), ("op", "+"), ("num", "0.5")]):
            env["waited"] = Val(INT, 0)
            notes.append("waited bound to initial Integer 0")
        val = evaluate(Parser(toks).parse(), env, notes)
        return "ok", format_value(val), val.tag, "; ".join(notes)
    except Abstain as exc:
        return "abstain", "", "", str(exc)
    except VbError as exc:
        return "error", "", "", str(exc)


# ---------------------------------------------------------------- legacy adapter
class LegacyLoadError(Exception):
    pass


SRC_MEMBER = re.compile(r"(?:prototype/[^/]+|experiments/(?:cert_ua/)?[^/]+)\.py\Z")
MAX_MEMBER_BYTES = 4 << 20


def extract_legacy(zip_path: Path, dest: Path) -> tuple[Path, Path]:
    """Extract only whitelisted .py members; return (observer_path, src_dir)."""
    with zipfile.ZipFile(zip_path) as zf:
        infos = {i.filename: i for i in zf.infolist()
                 if not i.is_dir() and not i.filename.startswith("/")
                 and ".." not in i.filename.split("/") and i.file_size <= MAX_MEMBER_BYTES}
        observers = [n for n in infos if n.rsplit("/", 1)[-1] == "tagged_observer.py"]
        fronts = [n for n in infos if n == "prototype/frontends.py"
                  or n.endswith("/prototype/frontends.py")]
        if len(observers) != 1 or len(fronts) != 1:
            raise LegacyLoadError(f"expected one tagged_observer.py and one prototype/frontends.py "
                                  f"in zip, found {len(observers)} and {len(fronts)}")
        prefix = fronts[0][: -len("prototype/frontends.py")]
        src_dir, obs_path = dest / "src", dest / "three-scalars" / "tagged_observer.py"
        wanted = [(n, src_dir / n[len(prefix):]) for n in infos
                  if n.startswith(prefix) and SRC_MEMBER.fullmatch(n[len(prefix):])]
        wanted.append((observers[0], obs_path))
        for name, target in wanted:
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_bytes(zf.read(name))
    if not (src_dir / "experiments" / "cert_ua" / "expression.py").is_file():
        raise LegacyLoadError("experiments/cert_ua/expression.py missing from zip")
    return obs_path, src_dir


def load_legacy(zip_path: Path, dest: Path):
    obs_path, src_dir = extract_legacy(zip_path, dest)
    spec = importlib.util.spec_from_file_location("legacy_tagged_observer", obs_path)
    module = importlib.util.module_from_spec(spec)
    sys.modules[spec.name] = module  # required by the observer's dataclasses
    try:
        spec.loader.exec_module(module)
        handles, _hashes = module.load_and_verify_vendored_modules(src_dir)
    except SystemExit as exc:  # the observer reports pin/import failures via SystemExit
        raise LegacyLoadError(f"SystemExit: {exc}") from exc
    return module, handles


def legacy_eval(module, handles, expr: str) -> tuple[str, str, str, str]:
    if not module.is_allowlisted_expression(expr):
        return "refused", "", "", "outside legacy allowlisted grammar"
    try:
        analyzed = handles["analyze_expression"]("vbs", expr, ("raw", "local", "full"))
        raw = analyzed["raw"]
        if raw["status"] != "ok":
            return "refused", "", "", f"admit guard: {raw.get('reason', '')}"
        ir_value = raw["observation"]["value"]
        raw_ast = handles["VBExpr"](expr, {}).all()
        mapped = handles["map_expr"](raw_ast, {})
        if mapped.typ != "bv32" or handles["constant_integer"](mapped, {}) != ir_value:
            raise AssertionError("pre-fold AST cross-check failed")
        t1, _trace = module.eval_t1_ast(raw_ast, handles["render"], handles["Unsupported"])
        if t1.value != ir_value:
            raise AssertionError(f"T1 value {t1.value} disagrees with IR value {ir_value}")
        return "ok", str(t1.value), t1.typename, ""
    except handles["Unsupported"] as exc:
        return "refused", "", "", f"observer: {exc}"
    except Exception as exc:  # noqa: BLE001 - recorded verbatim, never replaced by a result
        return "error", "", "", f"{type(exc).__name__}: {exc}"


# ---------------------------------------------------------------- driver
def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--sites", type=Path, required=True)
    ap.add_argument("--legacy-zip", type=Path, required=True)
    ap.add_argument("--out", type=Path, required=True)
    args = ap.parse_args(argv)

    with args.sites.open(newline="", encoding="utf-8-sig") as fh:
        reader = csv.DictReader(fh)
        missing = {"report_id", "kind", "site_id", "expr"} - set(reader.fieldnames or [])
        if missing:
            ap.error(f"sites file lacks columns: {sorted(missing)}")
        sites = list(reader)

    load_failure = ""
    module = handles = None
    with tempfile.TemporaryDirectory(prefix="legacy_zip_") as tmp:
        try:
            module, handles = load_legacy(args.legacy_zip, Path(tmp))
        except Exception as exc:  # noqa: BLE001
            load_failure = f"legacy load failed: {type(exc).__name__}: {exc}"
            print(load_failure, file=sys.stderr)

        counts: dict[tuple[str, str], int] = {}
        args.out.parent.mkdir(parents=True, exist_ok=True)
        with args.out.open("w", newline="", encoding="utf-8") as fh:
            writer = csv.writer(fh, lineterminator="\n")
            writer.writerow(OUT_FIELDS)
            for row in sites:
                ref = reference_eval(row)
                leg = legacy_eval(module, handles, row["expr"]) if module else (
                    "error", "", "", load_failure)
                reason = "; ".join(p for p in (f"ref: {ref[3]}" if ref[3] else "",
                                               f"legacy: {leg[3]}" if leg[3] else "") if p)
                writer.writerow([row["site_id"], ("initial_waited_zero" if row["kind"] == "increment_known" else "closed"), ref[0], ref[1], ref[2],
                                 leg[0], leg[1], leg[2], reason])
                counts[(ref[0], leg[0])] = counts.get((ref[0], leg[0]), 0) + 1
    print(f"rows={len(sites)} (reference_status, legacy_status) counts: "
          f"{ {f'{k[0]}/{k[1]}': v for k, v in sorted(counts.items())} }", file=sys.stderr)
    return 2 if load_failure else 0


if __name__ == "__main__":
    raise SystemExit(main())
