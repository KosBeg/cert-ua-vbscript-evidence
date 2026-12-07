"""Structural simplifiers. None of these passes consults the equivalence checker."""

from __future__ import annotations

from .ir import Assignment, Block, BudgetExceeded, Expr, Graph, Term, literal, refs


def constant_op(expr, args):
    op = expr.op
    if op == "not" and expr.typ == "bool":
        return not args[0]
    if op == "eq":
        return args[0] == args[1]
    if op == "chr":
        return chr(args[0])
    if op == "hexlong":
        return int(args[0][2:], 16)
    if op == "cat":
        if len(args[0]) + len(args[1]) > 4096:
            raise BudgetExceeded("string length exceeds 4096")
        return args[0] + args[1]
    width = int(expr.typ[2:])
    if op == "not":
        result = ~args[0]
    elif op == "xor":
        result = args[0] ^ args[1]
    elif op == "or":
        result = args[0] | args[1]
    elif op == "and":
        result = args[0] & args[1]
    elif op == "add":
        result = args[0] + args[1]
    elif op == "sub":
        result = args[0] - args[1]
    else:
        raise AssertionError(op)
    return result & ((1 << width) - 1)


def simplify(expr, substitutions):
    if expr.op == "ref":
        return substitutions.get(expr.value, expr)
    if expr.op == "lit":
        return expr
    args = tuple(simplify(arg, substitutions) for arg in expr.args)
    op = expr.op
    if all(arg.op == "lit" for arg in args):
        return literal(constant_op(expr, [arg.value for arg in args]), expr.typ)
    a = args[0]
    if op == "not" and a.op == "not":
        return a.args[0]
    if len(args) == 2:
        b = args[1]
        if a == b:
            if op in {"xor", "sub"}:
                return literal(0, expr.typ)
            if op in {"and", "or"}:
                return a
            if op == "eq":
                return literal(True, "bool")
        if a.op == "lit" and op in {"or", "and", "xor", "add"}:
            a, b = b, a
        if b.op == "lit":
            if b.value == 0:
                if op in {"or", "xor", "add", "sub"}:
                    return a
                if op == "and":
                    return b
            if op in {"and", "or"} and b.value == (1 << int(expr.typ[2:])) - 1:
                return a if op == "and" else b
            if op == "cat" and b.value == "":
                return a
        if op == "cat" and a.op == "lit" and a.value == "":
            return b
        if op == "xor" and a.op == "xor" and a.args[1] == b:
            return a.args[0]
        if op in {"add", "sub"} and a.op == ("sub" if op == "add" else "add") and a.args[1] == b:
            return a.args[0]
        args = (a, b)
    return Expr(op, expr.typ, args=args)


def eliminate_dead(graph):
    needed = {name for value in graph.outputs.values() for name in refs(value)}
    for index in reversed(graph.order):
        block = graph.blocks[index]
        if block.term.condition:
            needed.update(refs(block.term.condition))
        kept = []
        for item in reversed(block.body):
            if item.name in needed:
                needed.update(refs(item.rhs))
                kept.append(item)
        block.body = list(reversed(kept))
        for name in list(block.phis):
            if name not in needed:
                del block.phis[name]
                continue
            for value in block.phis[name].values():
                needed.update(refs(value))


def optimize(graph, mode):
    if mode == "raw":
        return graph
    full = mode == "full"
    result = {}
    reaching = {graph.entry: []}
    substitutions = {}
    for index in graph.order:
        if index not in reaching:
            continue
        src = graph.blocks[index]
        block = Block()
        for name, incoming in src.phis.items():
            args = {p: simplify(incoming[p], substitutions) for p in reaching[index]}
            first = next(iter(args.values()))
            if full and all(v == first for v in args.values()):
                substitutions[name] = first
            else:
                block.phis[name] = args
        for item in src.body:
            expr = simplify(item.rhs, substitutions)
            block.body.append(Assignment(item.name, expr))
            if full:
                # Bounded forwarding: copy, literal, or one primitive over leaves.
                if all(arg.op in {"lit", "ref"} for arg in expr.args):
                    substitutions[item.name] = expr
        targets = src.term.targets
        cond = simplify(src.term.condition, substitutions) if src.term.condition else None
        if full and cond and (cond.op == "lit" or targets[0] == targets[1]):
            targets = (targets[0] if cond.op != "lit" or cond.value else targets[1],)
            cond = None
        block.term = Term(targets, cond)
        for succ in dict.fromkeys(targets):
            reaching.setdefault(succ, []).append(index)
        result[index] = block
    outputs = {name: simplify(expr, substitutions) for name, expr in graph.outputs.items()}
    transformed = Graph(result, list(result), graph.entry, graph.exit, graph.inputs, outputs)
    if full:
        eliminate_dead(transformed)
    return transformed


def direct_outputs(graph, dialect):
    """Trace copies and uniform joins only. Primitive operators are 'other'."""
    defs = {}
    other = ("other", "", None)

    def classify(expr):
        if expr.op == "lit":
            return ("literal", expr.typ, expr.value)
        if expr.op == "ref":
            if expr.value.startswith("@"):
                return ("input", expr.typ, expr.value[1:])
            return defs.get(expr.value, other)
        return other

    for index in graph.order:
        block = graph.blocks[index]
        for name, args in block.phis.items():
            proposals = {classify(v) for v in args.values()}
            defs[name] = proposals.pop() if len(proposals) == 1 else other
        for item in block.body:
            defs[item.name] = classify(item.rhs)
    result = {}
    for name, expr in graph.outputs.items():
        kind, typ, value = classify(expr)
        item = {"kind": kind}
        if kind != "other":
            if kind == "literal" and dialect == "vbs" and typ == "bv32" and value >= 2**31:
                value -= 2**32
            item["value"] = value
        result[name] = item
    return result
