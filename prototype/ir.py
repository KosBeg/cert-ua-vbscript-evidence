"""A typed acyclic IR. Block identifiers also identify predecessors at phi sites."""

from __future__ import annotations

from dataclasses import dataclass, field
from heapq import heapify, heappop, heappush


class Unsupported(ValueError):
    """The source or observation is outside the stated language contract."""


class BudgetExceeded(Exception):
    """A resource bound prevented a decision."""


@dataclass(frozen=True)
class Expr:
    op: str
    typ: str = ""
    value: object = None
    args: tuple[Expr, ...] = ()


def literal(value, typ):
    return Expr("lit", typ, value)


def reference(name, typ=""):
    return Expr("ref", typ, name)


def call(op, *args):
    return Expr(op, args=tuple(args))


def make(op, args):
    types = tuple(arg.typ for arg in args)
    if op in {"add", "sub", "and", "or", "xor"}:
        if len(types) == 2 and types[0] == types[1] and types[0] in {"bv32", "bv64"}:
            return Expr(op, types[0], args=args)
    elif op == "not" and types in {("bv32",), ("bv64",), ("bool",)}:
        return Expr(op, types[0], args=args)
    elif op == "eq" and len(types) == 2 and types[0] == types[1] and types[0] in {"bv32", "bv64"}:
        return Expr(op, "bool", args=args)
    elif op == "cat" and types == ("str", "str"):
        return Expr(op, "str", args=args)
    elif op == "chr" and types == ("bv32",):
        return Expr(op, "str", args=args)
    elif op == "hexlong" and types == ("str",):
        return Expr(op, "bv32", args=args)
    elif op == "long" and types == ("bv32",):
        return args[0]
    raise Unsupported(f"unsupported operand types for {op}: {types}")


def map_expr(expr, env):
    if expr.op == "ref":
        if expr.value not in env:
            raise Unsupported(f"undefined on at least one path: {expr.value}")
        return env[expr.value]
    if expr.op == "lit":
        return expr
    return make(expr.op, tuple(map_expr(arg, env) for arg in expr.args))


def refs(expr):
    if expr.op == "ref":
        yield expr.value
    for arg in expr.args:
        yield from refs(arg)


@dataclass(frozen=True)
class Assignment:
    name: str
    rhs: Expr


@dataclass(frozen=True)
class Term:
    targets: tuple[int, ...] = ()
    condition: Expr | None = None


@dataclass
class Block:
    body: list[Assignment] = field(default_factory=list)
    term: Term = field(default_factory=Term)
    phis: dict[str, dict[int, Expr]] = field(default_factory=dict)


@dataclass
class Graph:
    blocks: dict[int, Block]
    order: list[int]
    entry: int
    exit: int
    inputs: dict[str, str]
    outputs: dict[str, Expr]


def topology(blocks, entry):
    """Kahn order and incoming lists for the structurally reachable graph."""
    live = set()
    pending = [entry]
    while pending:
        index = pending.pop()
        if index not in live:
            live.add(index)
            pending.extend(blocks[index].term.targets)
    predecessors = {index: [] for index in live}
    for index in sorted(live):
        for succ in dict.fromkeys(blocks[index].term.targets):
            predecessors[succ].append(index)
    remaining = {index: len(preds) for index, preds in predecessors.items()}
    ready = [index for index, degree in remaining.items() if degree == 0]
    heapify(ready)
    order = []
    while ready:
        index = heappop(ready)
        order.append(index)
        for succ in dict.fromkeys(blocks[index].term.targets):
            remaining[succ] -= 1
            if remaining[succ] == 0:
                heappush(ready, succ)
    if len(order) != len(live):
        raise Unsupported("reachable cycle in control flow")
    return order, predecessors


def live_at_entry(graph):
    """Only values read before redefinition can require a phi function."""
    live = {}
    for index in reversed(graph.order):
        block = graph.blocks[index]
        needed = set(graph.outputs) if index == graph.exit else set()
        for succ in block.term.targets:
            needed.update(live[succ])
        if block.term.condition:
            needed.update(refs(block.term.condition))
        for assign in reversed(block.body):
            needed.discard(assign.name)
            needed.update(refs(assign.rhs))
        live[index] = needed
    return live


def to_ssa(graph):
    order, preds = topology(graph.blocks, graph.entry)
    live = live_at_entry(graph)
    initial = {name: reference(f"@{name}", typ) for name, typ in graph.inputs.items()}
    outgoing = {}
    result = {}
    serial = 0
    for index in order:
        src = graph.blocks[index]
        block = Block()
        env = {}
        for name in sorted(live[index]):
            if index == graph.entry:
                if name not in initial:
                    raise Unsupported(f"undeclared fragment input: {name}")
                env[name] = initial[name]
                continue
            incoming = {p: outgoing[p][name] for p in preds[index]}
            values = set(incoming.values())
            if len(values) == 1:
                env[name] = next(iter(values))
                continue
            types = {v.typ for v in values}
            if len(types) != 1:
                raise Unsupported(f"incompatible value types at merge: {name}")
            serial += 1
            phi = f"{name}.{serial}"
            block.phis[phi] = incoming
            env[name] = reference(phi, types.pop())
        for assign in src.body:
            rhs = map_expr(assign.rhs, env)
            serial += 1
            version = f"{assign.name}.{serial}"
            block.body.append(Assignment(version, rhs))
            env[assign.name] = reference(version, rhs.typ)
        cond = map_expr(src.term.condition, env) if src.term.condition else None
        if cond and cond.typ != "bool":
            raise Unsupported("branch condition must be Boolean")
        block.term = Term(src.term.targets, cond)
        outgoing[index] = env
        result[index] = block
    outputs = {name: outgoing[graph.exit][name] for name in graph.outputs}
    return Graph(result, order, graph.entry, graph.exit, graph.inputs, outputs)


def metric(graph):
    counts = dict(blocks=len(graph.blocks), assignments=0, operations=0, phis=0, branches=0, jumps=0)

    def ops(expr):
        if expr.op in {"lit", "ref"}:
            return 0
        return 1 + sum(ops(a) for a in expr.args)

    for block in graph.blocks.values():
        counts["assignments"] += len(block.body)
        counts["operations"] += sum(ops(a.rhs) for a in block.body)
        counts["phis"] += len(block.phis)
        counts["operations"] += sum(ops(expr) for args in block.phis.values() for expr in args.values())
        if block.term.condition:
            counts["branches"] += 1
            counts["operations"] += ops(block.term.condition)
        elif block.term.targets:
            counts["jumps"] += 1
    counts["operations"] += sum(ops(v) for v in graph.outputs.values())
    counts["ir_nodes"] = sum(n for key, n in counts.items() if key != "blocks")
    return counts


def render(expr):
    if expr.op == "ref":
        return str(expr.value)
    if expr.op == "lit":
        return repr(expr.value)
    return f"{expr.op}(" + ", ".join(render(arg) for arg in expr.args) + ")"


def listing(graph):
    lines = []
    for index in graph.order:
        lines.append(f"b{index}:")
        block = graph.blocks[index]
        for name, incoming in block.phis.items():
            args = ", ".join(f"b{p}={render(v)}" for p, v in sorted(incoming.items()))
            typ = next(iter(incoming.values())).typ
            lines.append(f"  {name}:{typ} = phi({args})")
        for assign in block.body:
            lines.append(f"  {assign.name}:{assign.rhs.typ} = {render(assign.rhs)}")
        term = block.term
        if term.condition:
            lines.append(f"  branch {render(term.condition)} b{term.targets[0]} b{term.targets[1]}")
        elif term.targets:
            lines.append(f"  jump b{term.targets[0]}")
        else:
            values = ", ".join(f"{name}={render(expr)}:{expr.typ}" for name, expr in graph.outputs.items())
            lines.append(f"  observe {values}")
    return "\n".join(lines)
