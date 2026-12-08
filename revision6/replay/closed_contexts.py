"""closed_contexts.py - read-only static inventory of numeric-operand spans.

Scope (deliberately conservative):
  * Input is a sequence of upstream tokens ``(kind, spelling, position, line)``
    with kind in {id, num, str, op, cont, amb}.  Nothing is evaluated, decoded,
    read from disk, or assembled into strings; only token index spans are
    reported.  Upstream validates the exact source bytes of each span.
  * Input is one statement emitted by the existing source lexer. A statement
    with an ambiguous quote, continuation, unbalanced parentheses, or depth
    greater than 40 is skipped. Parentheses are tracked on operator tokens only.
  * Predicate contexts: If/ElseIf (before the single top-level Then), While,
    Do While, Do Until, Loop While, Loop Until.  The predicate is split into
    conjuncts at top-level And/Or/Xor; matched outer parentheses around a whole
    conjunct are allowed.  A conjunct with exactly one top-level comparator
    (= < > <= >= <>) yields its left and right operand spans.  Conjuncts with
    no comparator, several comparators, Not/Is/Like or nested logical keywords,
    empty sides, or top-level commas are skipped, and so is a predicate with a
    top-level Eqv/Imp or an empty conjunct.  The ELSE part of inline If is
    never examined.
  * For context: ``For <id> = ... To ... Step <expr>``; the Step expression to
    the end of the statement is yielded.  ``For Each`` and non-simple loop
    variables are skipped.
  * Operands retain their complete token spans. The numeric grammar used by
    the caller decides whether an operand can be observed in isolation.
  * Yielded triples are (family, first_index, exclusive_last_index) into the
    original token sequence.  Families: 'if', 'elseif', 'while', 'do_while',
    'do_until', 'loop_while', 'loop_until', 'for_step'.
"""

MAX_DEPTH = 40
_LOGIC = ("and", "or", "xor")
_UNSUPPORTED = ("not", "is", "like", "and", "or", "xor", "eqv", "imp")


def _kw(tok, *names):
    """True if tok is an identifier token whose lowercase spelling is in names."""
    return tok[0] == "id" and tok[1].lower() in names


def _is_op(tok, spelling):
    return tok[0] == "op" and tok[1] == spelling


def _levels(st):
    """Per-token parenthesis level (operator tokens only); None if unusable."""
    depth, out = 0, []
    for t in st:
        if _is_op(t, "("):
            out.append(depth)
            depth += 1
            if depth > MAX_DEPTH:
                return None
        elif _is_op(t, ")"):
            depth -= 1
            if depth < 0:
                return None
            out.append(depth)
        else:
            out.append(depth)
    return out if depth == 0 else None


def _predicate(st, lv):
    """Return (family, first, last_exclusive) of the predicate, or None."""
    head = st[0]
    if _kw(head, "if", "elseif"):
        thens = [i for i, t in enumerate(st) if lv[i] == 0 and _kw(t, "then")]
        if len(thens) != 1 or thens[0] <= 1:
            return None
        return head[1].lower(), 1, thens[0]
    if _kw(head, "while") and len(st) > 1:
        return "while", 1, len(st)
    if _kw(head, "do", "loop") and len(st) > 2 and _kw(st[1], "while", "until"):
        return head[1].lower() + "_" + st[1][1].lower(), 2, len(st)
    return None


def _conjuncts(st, lv, a, b):
    """Split [a, b) at top-level And/Or/Xor; [] if malformed or Eqv/Imp."""
    spans, cur = [], a
    for i in range(a, b):
        if lv[i] != 0:
            continue
        if _kw(st[i], *_LOGIC):
            spans.append((cur, i))
            cur = i + 1
        elif _kw(st[i], "eqv", "imp"):
            return []
    spans.append((cur, b))
    return [] if any(s >= e for s, e in spans) else spans


def _strip_parens(st, lv, a, b):
    """Remove matched outer parentheses; return (a, b, base_level)."""
    base = 0
    while (b - a > 2 and _is_op(st[a], "(") and _is_op(st[b - 1], ")")
           and lv[a] == lv[b - 1] == base
           and all(lv[i] > base for i in range(a + 1, b - 1))):
        a, b, base = a + 1, b - 1, base + 1
    return a, b, base


def _comparators(st, lv, a, b, base):
    """List of (index, width) comparators at base level; None if unsupported."""
    found, i = [], a
    while i < b:
        t = st[i]
        if lv[i] == base:
            if _kw(t, *_UNSUPPORTED) or _is_op(t, ","):
                return None
            if t[0] == "op" and t[1] in ("<=", ">=", "<>"):
                found.append((i, 1))
            elif t[0] == "op" and t[1] in ("=", "<", ">"):
                nxt = st[i + 1] if i + 1 < b else None
                pair = {"<": ("=", ">"), ">": ("=",)}.get(t[1], ())
                if (nxt is not None and nxt[0] == "op" and nxt[1] in pair
                        and lv[i + 1] == base and t[2] + len(t[1]) == nxt[2]):
                    found.append((i, 2))
                    i += 2
                    continue
                found.append((i, 1))
        i += 1
    return found


def _comparison_operands(st, lv, a, b):
    """Yield (first, last_exclusive) for both sides of a lone comparison."""
    a, b, base = _strip_parens(st, lv, a, b)
    comps = _comparators(st, lv, a, b, base)
    if not comps or len(comps) != 1:
        return
    pos, width = comps[0]
    sides = ((a, pos), (pos + width, b))
    if any(s >= e for s, e in sides):
        return
    yield from sides


def _for_step(st, lv):
    """Return the Step expression span of a simple For header, or None."""
    if (len(st) < 6 or not _kw(st[0], "for") or st[1][0] != "id"
            or _kw(st[1], "each") or not _is_op(st[2], "=")):
        return None
    tos = [i for i, t in enumerate(st) if lv[i] == 0 and _kw(t, "to")]
    steps = [i for i, t in enumerate(st) if lv[i] == 0 and _kw(t, "step")]
    if len(tos) != 1 or len(steps) != 1:
        return None
    to, step = tos[0], steps[0]
    if to <= 3 or step <= to + 1 or step + 1 >= len(st):
        return None
    return "for_step", step + 1, len(st)


def extra_contexts(tokens):
    """Yield (family, first_index, exclusive_last_index) operand spans.

    See the module docstring for the exact, conservative grammar.  Indices
    refer to the original ``tokens`` sequence; nothing is evaluated.
    """
    if not tokens or any(token[0] in ("amb", "cont") for token in tokens):
        return
    levels = _levels(tokens)
    if levels is None:
        return
    step = _for_step(tokens, levels)
    if step is not None:
        yield step
        return
    predicate = _predicate(tokens, levels)
    if predicate is None:
        return
    family, start, end = predicate
    for first, last in _conjuncts(tokens, levels, start, end):
        for left, right in _comparison_operands(tokens, levels, first, last):
            yield family, left, right
