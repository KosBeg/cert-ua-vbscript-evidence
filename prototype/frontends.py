"""Lift a stated fragment grammar into source-variable CFG, without execution."""

from __future__ import annotations

import re
from collections.abc import Iterable
from dataclasses import dataclass

from .ir import Assignment, Block, Expr, Graph, Term, Unsupported, call, literal, reference, topology


REGS32 = tuple("e" + suffix for suffix in ("ax", "bx", "cx", "dx", "si", "di", "bp", "sp"))
REGS64 = tuple("r" + s[1:] for s in REGS32) + tuple(f"r{i}" for i in range(8, 16))
ID = r"[A-Za-z][A-Za-z_0-9]*"
REGISTER_TOKEN = re.compile(
    r"(?:[er]?(?:ax|bx|cx|dx|sp|bp|si|di|ip)|[abcd][hl]|(?:sp|bp|si|di)l|"
    r"r[0-9]+[bwd]?|[cdefgs]s|(?:[xyz]mm|mm|st|cr|dr|tr|bnd|k|tmm)[0-9]*|[er]?flags)",
    re.IGNORECASE | re.ASCII,
)
RESERVED = set("""
and as boolean byref byval call case class const dim do each else elseif empty end eqv erase
error event exit false for function get goto if imp in is let loop me mod new next not nothing
null on option optional or preserve private property public redim rem resume select set step
stop sub then to true until wend while with xor chr chrw clng
abs array asc ascb ascw atn cbool cbyte ccur cdate cdbl cint cos createobject csng cstr date
dateadd datediff datepart dateserial datevalue day escape eval execute executeglobal exp filter
fix formatcurrency formatdatetime formatnumber formatpercent getobject getref hex hour
inputbox instr instrb instrrev int isarray isdate isempty isnull isnumeric isobject join
lbound lcase left leftb len lenb loadpicture log ltrim mid midb minute month monthname msgbox
now oct randomize replace rgb right rightb rnd round rtrim scriptengine scriptenginebuildversion
scriptenginemajorversion scriptengineminorversion second setlocale getlocale sgn sin space split sqr
strcomp string strreverse tan time timer timeserial timevalue trim typename ubound ucase unescape
vartype weekday weekdayname year err wscript
""".split())


def vb_name(value):
    if not re.fullmatch(ID, value, re.ASCII) or value.lower() in RESERVED or value.lower().startswith("vb"):
        raise Unsupported(f"invalid fragment variable: {value}")
    return value.lower()


def names(values):
    if isinstance(values, (str, bytes)) or not isinstance(values, Iterable):
        raise Unsupported("expected an iterable of names")
    result = []
    for value in values:
        if not isinstance(value, str) or not re.fullmatch(ID, value, re.ASCII):
            raise Unsupported("each fragment name must be an ASCII identifier")
        result.append(value.lower())
    if len(set(result)) != len(result):
        raise Unsupported("duplicate names after case normalization")
    return tuple(result)


def unsigned(value, width):
    return value & ((1 << width) - 1)


@dataclass(frozen=True)
class Jump:
    label: str
    condition: Expr | None = None


class Sequence:
    def __init__(self):
        self.rows = []
        self.labels = {}

    def label(self, name):
        if name in self.labels:
            raise Unsupported(f"duplicate label: {name}")
        self.labels[name] = len(self.rows)

    def assign(self, name, expr):
        self.rows.append(Assignment(name, expr))

    def jump(self, label, condition=None):
        self.rows.append(Jump(label, condition))

    def graph(self, inputs, outputs):
        end = len(self.rows)
        leaders = {0, end, *self.labels.values()}
        for i, row in enumerate(self.rows):
            if isinstance(row, Jump):
                if row.label not in self.labels:
                    raise Unsupported(f"undefined label: {row.label}")
                leaders.add(i + 1)
        starts = sorted(leaders)
        blocks = {key: Block() for key in starts}
        for begin, stop in zip(starts, starts[1:]):
            body = self.rows[begin:stop]
            term = Term((stop,))
            if isinstance(body[-1], Jump):
                branch = body.pop()
                target = self.labels[branch.label]
                if branch.condition:
                    term = Term((target, stop), branch.condition)
                else:
                    term = Term((target,))
            blocks[begin] = Block(body, term)
        order, _ = topology(blocks, 0)
        blocks = {key: blocks[key] for key in order}
        return Graph(blocks, order, 0, end, inputs, {name: reference(name) for name in outputs})


def x86(source, dialect, outputs):
    width = 32 if dialect == "x86" else 64
    typ = f"bv{width}"
    registers = set(REGS32 if width == 32 else REGS64)
    inputs = {name: typ for name in sorted(registers)}
    inputs["zf"] = "bool"
    for out in outputs:
        if out not in inputs:
            raise Unsupported(f"unmodeled register or flag: {out}")
    seq = Sequence()
    for line_no, line in enumerate(source.splitlines(), 1):
        text = line.partition(";")[0].strip()
        if not text:
            continue
        label = re.fullmatch(fr"({ID}):", text, re.ASCII)
        if label:
            if REGISTER_TOKEN.fullmatch(label[1]):
                raise Unsupported(f"line {line_no}: register spelling cannot be a block label")
            seq.label(label[1])
            continue
        parts = text.split(None, 1)
        op = parts[0].lower()
        args = [s.strip() for s in parts[1].split(",")] if len(parts) == 2 else []
        try:
            if op == "nop" and not args:
                continue
            if op in {"je", "jz", "jne", "jnz", "jmp"} and len(args) == 1 and re.fullmatch(ID, args[0]):
                if REGISTER_TOKEN.fullmatch(args[0]):
                    raise Unsupported("indirect register branch")
                cond = None
                if op != "jmp":
                    cond = reference("zf")
                    if op in {"jne", "jnz"}:
                        cond = call("not", cond)
                seq.jump(args[0], cond)
                continue
            args = [arg.lower() for arg in args]
            if op == "not" and len(args) == 1 and args[0] in registers:
                seq.assign(args[0], call("not", reference(args[0])))
                continue
            if len(args) != 2 or args[0] not in registers or op not in {
                    "mov", "xor", "and", "or", "add", "sub", "cmp", "test"}:
                raise Unsupported("unsupported instruction or operand")
            dst, src = args
            if src in registers:
                right = reference(src)
            else:
                if len(src) > 32:
                    raise Unsupported("immediate spelling exceeds 32 characters")
                if re.fullmatch(r"-?0x[0-9a-f]+", src):
                    imm = int(src, 16)
                elif re.fullmatch(r"[0-9][0-9a-f]*h", src):
                    imm = int(src[:-1], 16)
                elif re.fullmatch(r"-?[0-9]+", src):
                    imm = int(src)
                else:
                    raise Unsupported(f"unsupported source operand: {src}")
                if not -(1 << (width - 1)) <= imm < (1 << width):
                    raise Unsupported("immediate exceeds operand width")
                value = unsigned(imm, width)
                if width == 64 and op != "mov" and (1 << 31) <= value < (1 << 64) - (1 << 31):
                    raise Unsupported("immediate cannot be encoded by signed imm32 extension")
                right = literal(value, typ)
            left = reference(dst)
            zero = literal(0, typ)
            if op == "mov":
                seq.assign(dst, right)
            elif op == "cmp":
                seq.assign("zf", call("eq", left, right))
            elif op == "test":
                seq.assign("zf", call("eq", call("and", left, right), zero))
            else:
                seq.assign(dst, call(op, left, right))
                seq.assign("zf", call("eq", reference(dst), zero))
        except Unsupported as err:
            raise Unsupported(f"line {line_no}: {err}") from err
    return seq.graph(inputs, outputs)


TOKEN = re.compile(r'\s*(?:(?P<quoted>"(?:[^"]|"")*")|(?P<hex>&[hH][0-9A-Fa-f]+)|(?P<num>[0-9]+)|(?P<id>[A-Za-z][A-Za-z0-9_]*)|(?P<sym><>|[()+&=\-]))', re.ASCII)


def signed32(value):
    value &= 0xffffffff
    return value if value < 2**31 else value - 2**32


def constant_integer(expr, known):
    if expr.op == "lit" and expr.typ == "bv32":
        return signed32(expr.value)
    if expr.op == "ref" and expr.value in known:
        return known[expr.value]
    if expr.op == "hexlong":
        return int(expr.args[0].value[2:], 16)
    if expr.op == "long":
        return constant_integer(expr.args[0], known)
    if expr.op == "not":
        return ~constant_integer(expr.args[0], known)
    if expr.op in {"add", "sub", "xor", "and", "or"}:
        a, b = (constant_integer(x, known) for x in expr.args)
        if expr.op == "add":
            value = a + b
        elif expr.op == "sub":
            value = a - b
        elif expr.op == "xor":
            value = a ^ b
        elif expr.op == "and":
            value = a & b
        else:
            value = a | b
        if not -2**31 <= value < 2**31:
            raise Unsupported("closed integer expression exceeds signed Long range")
        return value
    raise Unsupported("integer operand must be statically constant")


class VBExpr:
    # Higher number binds more tightly. VB comparisons precede logical Not.
    precedence = {"xor": 1, "or": 2, "and": 3, "=": 5, "<>": 5, "&": 6, "+": 7, "-": 7}
    operators = {"=": "eq", "<>": "eq", "&": "cat", "+": "add", "-": "sub"}

    def __init__(self, source, known):
        self.known = known
        self.tokens = []
        pos = 0
        while pos < len(source):
            match = TOKEN.match(source, pos)
            if not match:
                raise Unsupported(f"unsupported expression near {source[pos:pos+12]!r}")
            kind = match.lastgroup
            token = match.group(kind)
            self.tokens.append((kind, token.lower() if kind == "id" else token))
            pos = match.end()
        self.pos = 0

    def consume(self):
        if self.pos == len(self.tokens):
            raise Unsupported("incomplete expression")
        item = self.tokens[self.pos]
        self.pos += 1
        return item

    def expect(self, token):
        if self.consume()[1] != token:
            raise Unsupported(f"expected {token}")

    def expression(self, minimum=0):
        kind, token = self.consume()
        if kind == "quoted":
            value = token[1:-1].replace('""', '"')
            if not value.isascii() and value:
                raise Unsupported("only ASCII string literals are modeled")
            left = literal(value, "str")
        elif kind in {"num", "hex"}:
            if len(token) > 32:
                raise Unsupported("numeric literal spelling exceeds 32 characters")
            value = int(token[2:], 16) if kind == "hex" else int(token)
            if value > (32767 if kind == "hex" else 2**31 - 1):
                raise Unsupported("numeric literal requires an unmodeled subtype or hex extension")
            left = literal(value, "bv32")
        elif token == "(":
            left = self.expression()
            self.expect(")")
        elif token == "-":
            left = call("sub", literal(0, "bv32"), self.expression(8))
            constant_integer(left, self.known)
        elif token == "not":
            left = call("not", self.expression(4))
        elif kind == "id" and token in {"chr", "chrw", "clng"}:
            self.expect("(")
            arg = self.expression()
            self.expect(")")
            if token == "clng":
                if arg.op == "lit" and arg.typ == "str":
                    if not re.fullmatch(r"&[hH][0-9A-Fa-f]{1,8}", arg.value):
                        raise Unsupported("CLng string outside the restricted hexadecimal form")
                    value = int(arg.value[2:], 16)
                    if not (0 <= value < 32768 or 65536 <= value < 2**31):
                        raise Unsupported("unsupported hexadecimal sign extension")
                    left = call("hexlong", arg)
                else:
                    left = call("long", arg)
            else:
                if not 0 <= constant_integer(arg, self.known) <= 127:
                    raise Unsupported("Chr/ChrW argument outside proven constant ASCII range")
                left = call("chr", arg)
        elif kind == "id":
            left = reference(vb_name(token))
        else:
            raise Unsupported(f"unexpected token: {token}")
        while self.pos < len(self.tokens):
            op = self.tokens[self.pos][1]
            prec = self.precedence.get(op, -1)
            if prec < minimum:
                break
            self.pos += 1
            right = self.expression(prec + 1)
            left = call(self.operators.get(op, op), left, right)
            if op == "<>":
                left = call("not", left)
            if op in {"+", "-"}:
                constant_integer(left, self.known)
        return left

    def all(self):
        result = self.expression()
        if self.pos != len(self.tokens):
            raise Unsupported("remaining tokens after expression")
        return result


def uncomment(line):
    quoted = False
    for i, char in enumerate(line):
        if char == '"':
            quoted = not quoted
        elif char == "'" and not quoted:
            return line[:i].strip()
    return line.strip()


def vbscript(source, inputs, outputs):
    for name in (*inputs, *outputs):
        vb_name(name)
    seq = Sequence()
    frames = []
    known = {}
    for line_no, line in enumerate(source.splitlines(), 1):
        text = uncomment(line)
        if not text or re.fullmatch(r"rem(?:\s.*)?", text, re.IGNORECASE):
            continue
        try:
            cond = re.fullmatch(r"if\s+(.+?)\s+then", text, re.IGNORECASE | re.ASCII)
            if cond:
                condition = VBExpr(cond[1], known).all()
                tag = f"if{line_no}"
                seq.jump(tag + "else", call("not", condition))
                frames.append((tag, known.copy(), None))
            elif text.lower() == "else":
                if not frames or frames[-1][2] is not None:
                    raise Unsupported("unmatched Else")
                tag, before, _ = frames[-1]
                frames[-1] = (tag, before, known)
                known = before.copy()
                seq.jump(tag + "end")
                seq.label(tag + "else")
            elif re.fullmatch(r"end\s+if", text, re.ASCII | re.IGNORECASE):
                if not frames:
                    raise Unsupported("unmatched End If")
                tag, before, then_values = frames.pop()
                seq.label(tag + ("end" if then_values is not None else "else"))
                alternative = before if then_values is None else then_values
                known = {name: value for name, value in known.items() if alternative.get(name) == value}
            else:
                assign = re.fullmatch(fr"({ID})\s*=\s*(.+)", text, re.ASCII)
                if not assign:
                    raise Unsupported("unsupported VBScript statement")
                rhs = VBExpr(assign[2].strip(), known).all()
                name = vb_name(assign[1])
                try:
                    known[name] = constant_integer(rhs, known)
                except Unsupported:
                    known.pop(name, None)
                seq.assign(name, rhs)
        except Unsupported as err:
            raise Unsupported(f"line {line_no}: {err}") from err
    if frames:
        raise Unsupported("unterminated If")
    return seq.graph({name: "bv32" for name in inputs}, outputs)


def lift(dialect, source, outputs, inputs):
    if not isinstance(source, str):
        raise Unsupported("source must be text")
    if len(source.encode("utf-8", errors="surrogatepass")) > 65536 or len(source.splitlines()) > 512:
        raise Unsupported("source exceeds the supported 64 KiB / 512-line fragment grammar")
    if re.search(r"[\x00-\x08\x0b\x0c\x0e-\x1f\x7f\x85\u2028\u2029]", source):
        raise Unsupported("unsupported control character or line separator")
    outputs, inputs = names(outputs), names(inputs)
    if not outputs:
        raise Unsupported("at least one observation is required")
    if len(inputs) > 32:
        raise Unsupported("at most 32 numeric external inputs")
    if isinstance(dialect, str) and dialect in {"x86", "x64"}:
        if inputs:
            raise Unsupported("native register inputs are implicit")
        return x86(source, dialect, outputs)
    if dialect == "vbs":
        return vbscript(source, inputs, outputs)
    raise Unsupported(f"unknown dialect: {dialect}")
