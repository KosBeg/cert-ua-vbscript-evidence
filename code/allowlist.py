"""Reviewed numeric allowlist shared by the runner, the site extractor and the tests.

Input grammar (ASCII only, spaces only as whitespace, max 120 chars):

    expr    := term (('+' | '-') term)*
    term    := factor (('*' | '/') factor)*
    factor  := ['-' | '+'] primary
    primary := NUMBER | '(' expr ')' | CALL '(' (HEXSTR | expr) ')' | 'waited'
    CALL    := CInt | CLng              (case-insensitive)
    HEXSTR  := '"&H' [0-9A-Fa-f]{1,8} '"'   (only as the direct argument of CInt/CLng)
    NUMBER  := digits ['.' digits]          (<= 15 digits total)

`waited` is accepted only for kind == "conditional" and only for the one reviewed
expression `waited + 0.5` (spaces ignored, case-insensitive); the harness binds waited = 0.

No strings other than HEXSTR, no identifiers other than `waited`, no statements, no
newlines or colons, no other function calls. Nothing is ever decoded or evaluated here.

Output grammar (what a tool may emit and still be executed under Wine):
    constant literal  := '-'? digits ('.' digits)?   (<= 20 digits each side)
    anything else is executed only if it also passes the input grammar for that site
    (kind rules included); otherwise it is recorded as refused and never run.
"""
import re

MAX_LEN = 120
MAX_TOKENS = 60
MAX_DEPTH = 8
MAX_DIGITS = 15
KINDS = ("numeric", "conditional")
CONDITIONAL_EXPR = "waited+0.5"

_TOKEN = re.compile(
    r' *(?:(?P<hex>"&H[0-9A-Fa-f]{1,8}")'
    r'|(?P<num>\d+(?:\.\d+)?)'
    r'|(?P<call>(?i:CInt|CLng))(?= *\()'
    r'|(?P<id>(?i:waited)(?![A-Za-z0-9_]))'
    r'|(?P<op>[-+*/()]))')
_CONST = re.compile(r'\A-?\d{1,20}(?:\.\d{1,20})?\Z')


class Refused(ValueError):
    """Raised with a short machine-readable reason."""


def _tokens(s):
    toks, pos = [], 0
    while pos < len(s):
        if s[pos:].strip(" ") == "":
            break  # trailing spaces only
        m = _TOKEN.match(s, pos)
        if not m:
            raise Refused("char_or_token_not_allowed@%d" % pos)
        toks.append((m.lastgroup, m.group(m.lastgroup)))
        pos = m.end()
        if len(toks) > MAX_TOKENS:
            raise Refused("too_many_tokens")
    if not toks:
        raise Refused("empty")
    return toks


class _P:
    def __init__(self, toks, allow_waited):
        self.t, self.i, self.allow_waited = toks, 0, allow_waited

    def peek(self):
        return self.t[self.i] if self.i < len(self.t) else (None, None)

    def take(self):
        tok = self.peek()
        self.i += 1
        return tok

    def expr(self, depth):
        if depth > MAX_DEPTH:
            raise Refused("too_deep")
        self.term(depth)
        while self.peek() in (("op", "+"), ("op", "-")):
            self.take()
            self.term(depth)

    def term(self, depth):
        self.factor(depth)
        while self.peek() in (("op", "*"), ("op", "/")):
            self.take()
            self.factor(depth)

    def factor(self, depth):
        if self.peek() in (("op", "-"), ("op", "+")):
            self.take()
        self.primary(depth)

    def primary(self, depth):
        kind, val = self.take()
        if kind == "num":
            if len(val.replace(".", "")) > MAX_DIGITS:
                raise Refused("number_too_long")
        elif kind == "id":
            if not self.allow_waited:
                raise Refused("identifier_not_allowed")
        elif kind == "call":
            if self.take() != ("op", "("):
                raise Refused("call_without_paren")
            if self.peek()[0] == "hex":
                self.take()
            else:
                self.expr(depth + 1)
            if self.take() != ("op", ")"):
                raise Refused("call_not_closed")
        elif (kind, val) == ("op", "("):
            self.expr(depth + 1)
            if self.take() != ("op", ")"):
                raise Refused("paren_not_closed")
        else:
            raise Refused("unexpected_token:%s" % (val,))


def check_expression(expr, kind="numeric"):
    """Return None if `expr` is allowlisted for `kind`, else raise Refused(reason)."""
    if kind not in KINDS:
        raise Refused("unknown_kind")
    if not isinstance(expr, str) or not expr.isascii() or not expr.isprintable():
        raise Refused("non_ascii_or_control")
    if len(expr) > MAX_LEN:
        raise Refused("too_long")
    if kind == "conditional" and expr.replace(" ", "").lower() != CONDITIONAL_EXPR:
        raise Refused("conditional_not_the_reviewed_expression")
    p = _P(_tokens(expr), allow_waited=(kind == "conditional"))
    p.expr(0)
    if p.i != len(p.t):
        raise Refused("trailing_tokens")


def is_allowed(expr, kind="numeric"):
    try:
        check_expression(expr, kind)
        return True
    except Refused:
        return False


def is_constant_literal(s):
    return bool(_CONST.match(s))


def normalize(expr):
    """Case/space-insensitive form used only to decide 'unchanged'."""
    return expr.replace(" ", "").lower()
