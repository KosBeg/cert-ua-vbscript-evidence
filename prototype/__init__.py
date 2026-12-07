"""Entry points for offline analysis of the specified acyclic fragment languages."""

from __future__ import annotations

from operator import add, and_, eq, invert, or_, sub, xor

from .decision import Semantics
from .frontends import lift, names, signed32
from .ir import BudgetExceeded, Unsupported, listing, literal, map_expr, metric, to_ssa
from .optimize import direct_outputs, optimize


def _compare(left, right, observations, sem, mappings, dialects):
    different = 0
    for a, b in observations.items():
        different = sem.bdd.disj(different, sem.difference(left[a], right[b]))
    result = {"verdict": "proved" if different == 0 else "disproved", "nodes": len(sem.bdd.nodes)}
    if different:
        witness = sem.bdd.witness(different)
        result["counterexample"] = {
            side: sem.external_state(mapping, witness, dialect)
            for side, mapping, dialect in zip(("left", "right"), mappings, dialects)
        }
        result["observed"] = {
            side: {name: sem.decode(value, witness, dialect) for name, value in observation.items()}
            for side, observation, dialect in zip(("left", "right"), (left, right), dialects)
        }
    return result


def _failure(error, sem=None):
    if isinstance(error, Unsupported):
        return {"verdict": "unsupported", "nodes": 0, "reason": str(error)}
    return {"verdict": "unknown", "nodes": len(sem.bdd.nodes) if sem else 0,
            "reason": str(error) if isinstance(error, BudgetExceeded) else "recursion budget reached"}


def analyze(dialect, source, outputs, *, inputs=(), mode="full", node_limit=200000):
    """Validate source-variable CFG -> selected SSA form for the entire input domain."""
    sem = None
    try:
        if not isinstance(mode, str) or mode not in {"raw", "local", "full"}:
            raise Unsupported(f"unknown optimization mode: {mode}")
        raw = lift(dialect, source, outputs, inputs)
        graph = optimize(to_ssa(raw), mode)
        sem = Semantics(raw.inputs, node_limit)
        identity = {name: name for name in raw.inputs}
        before = sem.source(raw, identity)
        after = sem.ssa(graph, identity)
        result = _compare(before, after, {name: name for name in raw.outputs}, sem,
                          (identity, identity), (dialect, dialect))
        result.update(verification=result["verdict"], mode=mode)
        if result["verdict"] == "proved":
            result.update(status="ok", metrics=metric(graph), ir=listing(graph),
                          direct_outputs=direct_outputs(graph, dialect))
        else:
            result["status"] = result["verdict"]
        return result
    except (Unsupported, BudgetExceeded, RecursionError) as error:
        result = _failure(error, sem)
        result.update(status=result["verdict"], verification=result["verdict"], mode=mode)
        return result


def _verify(left_dialect, left_source, right_dialect, right_source, observations,
            bindings, left_inputs, right_inputs, node_limit):
    sem = None
    try:
        if not isinstance(observations, dict) or not observations:
            raise Unsupported("observations must be a nonempty mapping")
        observations = dict(zip(names(observations.keys()), names(observations.values())))
        left = lift(left_dialect, left_source, observations.keys(), left_inputs)
        right = lift(right_dialect, right_source, observations.values(), right_inputs)
        ls, rs = to_ssa(left), to_ssa(right)
        for a, b in observations.items():
            if ls.outputs[a].typ != rs.outputs[b].typ:
                raise Unsupported(f"incompatible output sorts: {a} and {b}")
        if bindings is None:
            bindings = {n: n for n in left.inputs}
        if not isinstance(bindings, dict):
            raise Unsupported("bindings must be a mapping")
        bindings = dict(zip(names(bindings.keys()), names(bindings.values())))
        lm = {n: f"L.{n}" for n in left.inputs}
        rm = {n: f"R.{n}" for n in right.inputs}
        for a, b in bindings.items():
            if a not in left.inputs or b not in right.inputs or left.inputs[a] != right.inputs[b]:
                raise Unsupported(f"unknown input or incompatible sorts: {a} and {b}")
            rm[b] = lm[a]
        types = {lm[name]: typ for name, typ in left.inputs.items()}
        types.update({rm[name]: typ for name, typ in right.inputs.items()})
        sem = Semantics(types, node_limit)
        a, b = sem.source(left, lm), sem.source(right, rm)
        return _compare(a, b, observations, sem, (lm, rm), (left_dialect, right_dialect))
    except (Unsupported, BudgetExceeded, RecursionError) as error:
        return _failure(error, sem)


def verify_sources(dialect, left, right, outputs, *, inputs=(), node_limit=200000):
    """Check fragments with the same dialect, names and input store."""
    try:
        observed, inputs = names(outputs), names(inputs)
    except Unsupported as error:
        return _failure(error)
    return _verify(dialect, left, dialect, right, dict(zip(observed, observed)), None, inputs, inputs, node_limit)


def verify_pair(left_dialect, left_source, right_dialect, right_source, *, bindings, observations,
                left_inputs=(), right_inputs=(), node_limit=200000):
    """Mapped same-sort inputs coincide. Every unmapped input varies independently."""
    return _verify(left_dialect, left_source, right_dialect, right_source, observations, bindings,
                   left_inputs, right_inputs, node_limit)


def evaluate(dialect, source, outputs, *, inputs=(), state=None):
    """Interpret the lifted source-variable IR on one supplied input (no target code execution)."""
    def scalar(expr):
        if expr.op == "lit":
            return expr
        args = [scalar(arg).value for arg in expr.args]
        if expr.op == "chr":
            value = chr(args[0])
        elif expr.op == "hexlong":
            value = int(args[0][2:], 16)
        elif expr.op == "cat":
            if len(args[0]) + len(args[1]) > 4096:
                raise BudgetExceeded("string length exceeds 4096")
            value = args[0] + args[1]
        elif expr.op == "not" and expr.typ == "bool":
            value = not args[0]
        else:
            funcs = {"add": add, "sub": sub, "and": and_, "or": or_, "xor": xor, "not": invert, "eq": eq}
            value = funcs[expr.op](*args)
        if expr.typ.startswith("bv"):
            value %= 1 << int(expr.typ[2:])
        return literal(value, expr.typ)

    try:
        raw = lift(dialect, source, outputs, inputs)
        to_ssa(raw)  # Apply exactly the same syntactic/type domain as the symbolic comparison.
        env = {}
        if state is None:
            state = {}
        if not isinstance(state, dict):
            raise Unsupported("state must map input names to concrete values")
        for name, value in zip(names(state.keys()), state.values()):
            typ = raw.inputs.get(name)
            if typ is None:
                raise Unsupported(f"unknown input: {name}")
            if typ == "bool":
                if type(value) is not bool:
                    raise Unsupported(f"{name} requires Boolean input")
            else:
                width = int(typ[2:])
                upper = 2**(width - 1) if dialect == "vbs" else 2**width
                if type(value) is not int or not -(2**(width - 1)) <= value < upper:
                    raise Unsupported(f"input outside the numeric domain: {name}")
                value %= 2**width
            env[name] = literal(value, typ)
        index = raw.entry
        while index != raw.exit:
            block = raw.blocks[index]
            for item in block.body:
                env[item.name] = scalar(map_expr(item.rhs, env))
            term = block.term
            choose_false = term.condition and not scalar(map_expr(term.condition, env)).value
            index = term.targets[1 if choose_false else 0]
        result = {}
        for name, expr in raw.outputs.items():
            value = map_expr(expr, env)
            result[name] = signed32(value.value) if dialect == "vbs" and value.typ == "bv32" else value.value
        return {"status": "ok", "outputs": result}
    except (Unsupported, BudgetExceeded, RecursionError) as error:
        result = _failure(error)
        return {"status": result["verdict"], "reason": result["reason"]}
