"""Reduced ordered binary decision diagrams and exact finite observation semantics."""

from __future__ import annotations

from dataclasses import dataclass

from .ir import BudgetExceeded, Unsupported, live_at_entry, topology


class ROBDD:
    def __init__(self, node_limit):
        if not isinstance(node_limit, int) or node_limit < 2:
            raise Unsupported("node_limit must be an integer >= 2, including the terminals")
        self.limit = node_limit
        self.nodes = [None, None]
        self.unique = {}
        self.cache = {}

    def node(self, var, low, high):
        if low == high:
            return low
        key = (var, low, high)
        identifier = self.unique.get(key)
        if identifier is not None:
            return identifier
        if len(self.nodes) >= self.limit:
            raise BudgetExceeded(f"ROBDD node limit {self.limit} reached")
        identifier = len(self.nodes)
        self.nodes.append(key)
        self.unique[key] = identifier
        return identifier

    def ite(self, c, yes, no):
        if c == 1 or yes == no:
            return yes
        if c == 0:
            return no
        if yes == 1 and no == 0:
            return c
        key = (c, yes, no)
        known = self.cache.get(key)
        if known is not None:
            return known
        var = min(self.nodes[i][0] for i in key if i > 1)

        def split(i):
            if i > 1 and self.nodes[i][0] == var:
                return self.nodes[i][1:]
            return i, i

        (cl, ch), (yl, yh), (nl, nh) = map(split, key)
        value = self.node(var, self.ite(cl, yl, nl), self.ite(ch, yh, nh))
        if len(self.cache) >= max(4096, 4 * self.limit):
            raise BudgetExceeded("ROBDD computed-table budget reached")
        self.cache[key] = value
        return value

    def neg(self, a):
        return self.ite(a, 0, 1)

    def conj(self, a, b):
        return self.ite(a, b, 0)

    def disj(self, a, b):
        return self.ite(a, 1, b)

    def xor(self, a, b):
        if a == b:
            return 0
        return self.ite(a, self.neg(b), b)

    def witness(self, root):
        assignment = {}
        while root > 1:
            var, low, high = self.nodes[root]
            assignment[var] = low == 0
            root = high if low == 0 else low
        assert root == 1
        return assignment

    def get(self, root, assignment):
        while root > 1:
            var, low, high = self.nodes[root]
            root = high if assignment.get(var, False) else low
        return root


@dataclass
class Value:
    typ: str
    data: object


class Semantics:
    def __init__(self, shared_types, node_limit):
        self.bdd = ROBDD(node_limit)
        self.types = shared_types
        self.names = sorted(shared_types)
        self.ranks = {name: i for i, name in enumerate(self.names)}
        self.symbols = {}

    def number(self, name, bit):
        return bit * len(self.names) + self.ranks[name]

    def symbol(self, name):
        if name not in self.symbols:
            typ = self.types[name]
            width = 1 if typ == "bool" else int(typ[2:])
            bits = tuple(self.bdd.node(self.number(name, i), 0, 1) for i in range(width))
            self.symbols[name] = Value(typ, bits[0] if typ == "bool" else bits)
        return self.symbols[name]

    def literal(self, typ, value):
        if typ == "str":
            if len(value) > 4096:
                raise BudgetExceeded("string length exceeds 4096")
            return Value(typ, {value: 1})
        if typ == "bool":
            return Value(typ, int(value))
        return Value(typ, tuple((value >> i) & 1 for i in range(int(typ[2:]))))

    def merge(self, guard, yes, no):
        if yes.typ != no.typ:
            raise Unsupported("observation or guarded merge has incompatible types")
        if guard in (0, 1):
            return yes if guard else no
        ite = self.bdd.ite
        if yes.typ == "str":
            union = set(yes.data) | set(no.data)
            result = {s: ite(guard, yes.data.get(s, 0), no.data.get(s, 0)) for s in sorted(union)}
            return self.strings(result)
        if yes.typ == "bool":
            return Value("bool", ite(guard, yes.data, no.data))
        return Value(yes.typ, tuple(ite(guard, x, y) for x, y in zip(yes.data, no.data)))

    def strings(self, pairs):
        result = {value: guard for value, guard in pairs.items() if guard != 0}
        if len(result) > 256:
            raise BudgetExceeded("more than 256 possible strings in one value")
        return Value("str", result)

    def difference(self, a, b):
        if a.typ != b.typ:
            raise Unsupported(f"incompatible observed types: {a.typ}, {b.typ}")
        bdd = self.bdd
        if a.typ == "bool":
            return bdd.xor(a.data, b.data)
        if a.typ == "str":
            equal = 0
            for value in sorted(set(a.data) & set(b.data)):
                equal = bdd.disj(equal, bdd.conj(a.data[value], b.data[value]))
            return bdd.neg(equal)
        diff = 0
        for x, y in zip(a.data, b.data):
            diff = bdd.disj(diff, bdd.xor(x, y))
        return diff

    def operation(self, op, vals):
        a = vals[0]
        bdd = self.bdd
        if op == "long":
            return a
        if op == "hexlong":
            word, = a.data
            return self.literal("bv32", int(word[2:], 16))
        if op == "not":
            if a.typ == "bool":
                return Value("bool", bdd.neg(a.data))
            return Value(a.typ, tuple(bdd.neg(bit) for bit in a.data))
        if op == "chr":
            if any(bit > 1 for bit in a.data):
                raise Unsupported("nonconstant character code")
            number = sum(bit << i for i, bit in enumerate(a.data))
            if number > 127:
                raise Unsupported("character code outside ASCII")
            return self.literal("str", chr(number))
        b = vals[1]
        if op == "eq":
            return Value("bool", bdd.neg(self.difference(a, b)))
        if op == "cat":
            result = {}
            for left, p in sorted(a.data.items()):
                for right, q in sorted(b.data.items()):
                    guard = bdd.conj(p, q)
                    if not guard:
                        continue
                    if len(left) + len(right) > 4096:
                        raise BudgetExceeded("string length exceeds 4096")
                    word = left + right
                    result[word] = bdd.disj(result.get(word, 0), guard)
                    if len(result) > 256:
                        raise BudgetExceeded("more than 256 possible strings in one value")
            return self.strings(result)
        if op in {"and", "xor", "or"}:
            func = {"and": bdd.conj, "xor": bdd.xor, "or": bdd.disj}[op]
            return Value(a.typ, tuple(func(i, j) for i, j in zip(a.data, b.data)))
        if op not in {"add", "sub"}:
            raise AssertionError(op)
        carry = int(op == "sub")
        bits = []
        for i, j in zip(a.data, b.data):
            if op == "sub":
                j = bdd.neg(j)
            parity = bdd.xor(i, j)
            bits.append(bdd.xor(parity, carry))
            carry = bdd.ite(parity, carry, i)
        return Value(a.typ, tuple(bits))

    def expr(self, expr, lookup):
        if expr.op == "lit":
            return self.literal(expr.typ, expr.value)
        if expr.op == "ref":
            return lookup(expr.value)
        return self.operation(expr.op, [self.expr(arg, lookup) for arg in expr.args])

    def guards(self, reach, term, lookup):
        if term.condition is None:
            return {successor: reach for successor in term.targets}
        condition = self.expr(term.condition, lookup).data
        yes, no = term.targets
        if yes == no:
            return {yes: reach}
        return {yes: self.bdd.conj(reach, condition), no: self.bdd.conj(reach, self.bdd.neg(condition))}

    def collect(self, pairs):
        values = list(pairs)
        assert values
        value = values[0][1]
        for guard, new in values[1:]:
            value = self.merge(guard, new, value)
        return value

    def source(self, graph, names):
        """Unversioned assignment and guarded merge, independent of SSA renaming."""
        live = live_at_entry(graph)
        order, predecessors = topology(graph.blocks, graph.entry)
        edges = {}
        stores = {}
        for index in order:
            if index == graph.entry:
                reach = 1
                env = {name: self.symbol(names[name]) for name in sorted(live[index])}
            else:
                incoming = [(p, edges.get((p, index), 0)) for p in predecessors[index]]
                incoming = [(p, g) for p, g in incoming if g != 0]
                if not incoming:
                    continue
                reach = 0
                for _, guard in incoming:
                    reach = self.bdd.disj(reach, guard)
                env = {name: self.collect((g, stores[p][name]) for p, g in incoming)
                       for name in sorted(live[index])}
            block = graph.blocks[index]
            for item in block.body:
                env[item.name] = self.expr(item.rhs, env.__getitem__)
            stores[index] = env
            for succ, guard in self.guards(reach, block.term, env.__getitem__).items():
                edges[index, succ] = guard
        return {name: stores[graph.exit][name] for name in graph.outputs}

    def ssa(self, graph, names):
        """Version definitions and predecessor-indexed phi, guarded by incoming edges."""
        order, predecessors = topology(graph.blocks, graph.entry)
        edges = {}
        versions = {}

        def lookup(name):
            return self.symbol(names[name[1:]]) if name.startswith("@") else versions[name]

        for index in order:
            incoming = [(p, edges.get((p, index), 0)) for p in predecessors[index]]
            incoming = [(p, g) for p, g in incoming if g != 0]
            reach = int(index == graph.entry)
            for _, guard in incoming:
                reach = self.bdd.disj(reach, guard)
            if not reach:
                continue
            block = graph.blocks[index]
            for name, args in block.phis.items():
                versions[name] = self.collect((g, self.expr(args[p], lookup)) for p, g in incoming)
            for item in block.body:
                versions[item.name] = self.expr(item.rhs, lookup)
            for succ, guard in self.guards(reach, block.term, lookup).items():
                edges[index, succ] = guard
        return {name: self.expr(expr, lookup) for name, expr in graph.outputs.items()}

    def decode(self, value, assignment, dialect):
        bdd = self.bdd
        if value.typ == "str":
            return next(s for s, guard in value.data.items() if bdd.get(guard, assignment))
        if value.typ == "bool":
            return bool(bdd.get(value.data, assignment))
        number = sum(bdd.get(b, assignment) << i for i, b in enumerate(value.data))
        if dialect == "vbs" and number >= 2**31:
            number -= 2**32
        return number

    def external_state(self, mapping, assignment, dialect):
        result = {}
        for name, shared in sorted(mapping.items()):
            if shared in self.symbols:
                result[name] = self.decode(self.symbols[shared], assignment, dialect)
            else:
                result[name] = False if self.types[shared] == "bool" else 0
        return result
