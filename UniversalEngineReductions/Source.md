# Python implementation and regression tests

Use Python 3.11 or later. Save this Markdown file as `Source.md` in a
fresh directory and run the following Python snippet there. The snippet
creates each module once. Run `python -m unittest discover` for the
standalone suite. The optional `route_engine`, `graph_count` and
`check_engine` modules use the existing EngineArithmetic modules.
See [the examples and commands](README.md).

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf8")
for name in ['boolean.py', 'color.py', 'finite.py', 'packing.py', 'solvers.py', 'routes.py', 'route_engine.py', 'graph_count.py', 'test_boolean.py', 'test_color.py', 'test_finite.py', 'test_routes.py', 'test_solvers.py', 'check_engine.py']:
    body = text.split("## " + name + "\n\n~~~python\n", 1)[1].split("\n~~~\n",1)[0]
    with Path(name).open("x", encoding="utf8", newline="\n") as f:
        f.write(body + "\n")
~~~

## boolean.py

~~~python
"""Functional, bit-size reductions to signed, one-based CNF."""
from collections import Counter
from dataclasses import dataclass
from itertools import combinations, product

KINDS = ("boolean", "subset_sum", "cardinality", "parity", "circuit")
_ARITY = {"not": 1, "and": 2, "or": 2, "xor": 2, "maj": 3, "xor3": 3}
# Clause width multiplicities for a single defining equation.
_SHAPE = {
    "not": {2: 2}, "and": {2: 2, 3: 1}, "or": {2: 2, 3: 1},
    "xor": {3: 4}, "maj": {3: 6}, "xor3": {4: 8},
}


def _check(p, msg):
    if not p:
        raise ValueError(msg)


def _seq(x):
    _check(isinstance(x, (tuple, list)), "expected array")
    return x


def _nat(n):
    _check(type(n) is int and n >= 0, "expected nonnegative integer")
    return n


def _literal(lit, n):
    _check(type(lit) is int and 1 <= abs(lit) <= n, "invalid literal")
    return lit


def _normalize(p):
    _check(isinstance(p, dict), "expected object")
    k = p.get("kind")
    _check(k in KINDS, "unknown Boolean problem")
    fields = {
        "boolean": {"n", "constraints"}, "subset_sum": {"weights", "target"},
        "cardinality": {"n", "op", "bound"}, "parity": {"n", "rows"},
        "circuit": {"n", "gates", "outputs"},
    }
    _check(set(p) == fields[k] | {"kind"}, "missing or unexpected problem field")
    n = len(_seq(p["weights"])) if k == "subset_sum" else _nat(p["n"])
    gates = []
    if k == "circuit":
        for i, gate in enumerate(_seq(p["gates"])):
            _check(_seq(gate) and isinstance(gate[0], str) and
                   _ARITY.get(gate[0]) == len(gate) - 1, "invalid circuit gate")
            gates.append((gate[0], tuple(_literal(a, n + i) for a in gate[1:])))
        constraints = tuple(("clause", (_literal(a, n + len(gates)),))
                            for a in _seq(p["outputs"]))
        return n, tuple(gates), constraints
    if k == "cardinality":
        _check(p["op"] in ("<=", ">=", "=") and type(p["bound"]) is int,
               "invalid comparison")
        return n, (), (("card", range(1, n + 1), p["op"], p["bound"]),)
    if k == "subset_sum":
        _check(type(p["target"]) is int, "invalid target")
        weights = tuple(_nat(w) for w in p["weights"])
        return n, (), (("pb", weights, range(1, n + 1), "=", p["target"]),)
    if k == "parity":
        raw = (("xor", *_seq(r)) for r in _seq(p["rows"]))
    else:
        raw = _seq(p["constraints"])
    rows = []
    for row in raw:
        _check(_seq(row) and isinstance(row[0], str) and
               {"pb": 5, "card": 4, "xor": 3, "clause": 2}.get(row[0]) == len(row),
               "invalid constraint")
        tag = row[0]
        lits = tuple(_literal(a, n) for a in _seq(row[2 if tag == "pb" else 1]))
        if tag == "clause":
            rows.append((tag, lits))
        elif tag == "xor":
            _check(_nat(row[2]) <= 1, "invalid parity")
            rows.append((tag, lits, row[2]))
        else:
            op, bound = row[-2:]
            _check(op in ("<=", ">=", "=") and type(bound) is int, "invalid comparison")
            if tag == "pb":
                weights = tuple(_nat(w) for w in _seq(row[1]))
                _check(len(weights) == len(lits), "weight/literal length mismatch")
                rows.append((tag, weights, lits, op, bound))
            else:
                rows.append((tag, lits, op, bound))
    return n, (), tuple(rows)


def size(problem):
    return _normalize(problem)[0]


def _bits(xs, n):
    _check(len(_seq(xs)) == n and all(type(x) in (int, bool) and x in (0, 1) for x in xs),
           "invalid bit vector")
    return tuple(map(bool, xs))


def _read(bits, a):
    return bits[a - 1] if a > 0 else not bits[-a - 1]


def _extend(xs, gates):
    bits = list(xs)
    for op, args in gates:
        values = tuple(_read(bits, a) for a in args)
        if op == "not":
            out = not values[0]
        elif op == "and":
            out = all(values)
        elif op == "or":
            out = any(values)
        elif op == "maj":
            out = sum(values) >= 2
        else:
            out = bool(sum(values) % 2)
        bits.append(out)
    return tuple(bits)


def _satisfies(source, xs):
    _, gates, constraints = source
    bits = _extend(xs, gates)
    for row in constraints:
        tag = row[0]
        vals = (_read(bits, a) for a in row[2 if tag == "pb" else 1])
        if tag == "clause":
            ok = any(vals)
        elif tag == "xor":
            ok = sum(vals) % 2 == row[2]
        else:
            s = sum(w * v for w, v in zip(row[1], vals)) if tag == "pb" else sum(vals)
            op, k = row[-2:]
            ok = s <= k if op == "<=" else s >= k if op == ">=" else s == k
        if not ok:
            return False
    return True


def valid(problem, bits):
    """A malformed problem raises ValueError. A bad witness returns False."""
    source = _normalize(problem)
    try:
        xs = _bits(bits, source[0])
    except ValueError:
        return False
    return _satisfies(source, xs)


def _equation(op, args, z):
    a = args[0]
    if op == "not":
        return ((a, z), (-a, -z))
    if op == "and":
        return ((-z, a), (-z, args[1]), (z, -a, -args[1]))
    if op == "or":
        return ((z, -a), (z, -args[1]), (-z, a, args[1]))
    if op == "maj":
        a, b, c = args
        return ((-a, -b, z), (-a, -c, z), (-b, -c, z),
                (a, b, -z), (a, c, -z), (b, c, -z))
    # Block one incorrect output on each possible input pattern.
    return [tuple(-a if b else a for a, b in zip(args, pattern)) +
            ((z if sum(pattern) % 2 else -z),)
            for pattern in product((0, 1), repeat=len(args))]


def _digits(value):
    for byte in value.to_bytes((value.bit_length() + 7) // 8, "little"):
        for j in range(8):
            yield (byte >> j) & 1
    while True:
        yield 0


class _Builder:
    def __init__(self, n, emit):
        self.n = n
        self.emit = emit
        self.gates = []
        self.clauses = []
        self.counts = Counter()

    def clause(self, row):
        self.counts[len(row)] += 1
        if self.emit:
            self.clauses.append(row)

    def batch(self, op, count):
        if count:
            self.n += count
            for width, mult in _SHAPE[op].items():
                self.counts[width] += mult * count

    def gate(self, op, *args):
        self.batch(op, 1)
        if self.emit:
            self.gates.append((op, args))
            self.clauses.extend(_equation(op, args, self.n))
        return self.n

    def impose(self, lit):
        if lit is not True:
            self.clause(() if lit is False else (lit,))

    def add_column(self, col):
        # Preflight holds only counts. Each group of three wires leaves
        # one at this position, and each carry goes to the next position.
        if not self.emit:
            pairs = col // 2
            half = int(col > 0 and col % 2 == 0)
            self.batch("xor3", pairs - half)
            self.batch("maj", pairs - half)
            self.batch("xor", half)
            self.batch("and", half)
            return (1 if col else False), pairs
        carries = []
        while len(col) >= 3:
            args = (col.pop(), col.pop(), col.pop())
            carries.append(self.gate("maj", *args))
            col.append(self.gate("xor3", *args))
        if len(col) == 2:
            carries.append(self.gate("and", *col))
            return self.gate("xor", *col), carries
        return (col[0] if col else False), carries

    def one(self, lits, n, flip, exact):
        if n <= 6:
            wires = tuple(-a if flip else a for a in lits)
            for a, b in combinations(wires, 2):
                self.clause((-a, -b))
            if exact:
                self.clause(wires)
            return
        if not self.emit:
            self.batch("or", n - 2)
            self.counts[2] += n - 1 + int(exact)
            return
        wires = iter(-a if flip else a for a in lits)
        prefix = next(wires)
        for i, wire in enumerate(wires, 2):
            self.clause((-prefix, -wire))
            if i < n:
                prefix = self.gate("or", prefix, wire)
            elif exact:
                self.clause((prefix, wire))

    def compare(self, row):
        op, k = row[-2:]
        weighted = row[0] == "pb"
        lits = row[2] if weighted else row[1]
        if weighted:
            total = sum(row[1])
        else:
            total = lits.stop - 1 if isinstance(lits, range) else len(lits)
        if op == ">=":
            k = total - k
        if k < 0 or (op == "=" and k > total):
            self.impose(False)
            return
        if total == 0 or (op != "=" and k >= total):
            return
        # Extreme comparisons require only pins on nonzero terms.
        if k == 0 or k == total:
            positive = (op == ">=") != (k == total)
            if self.emit:
                for i, a in enumerate(lits):
                    if not weighted or row[1][i]:
                        self.impose(a if positive else -a)
            else:
                self.counts[1] += sum(w > 0 for w in row[1]) if weighted else total
            return
        if not weighted:
            if k == 1 or (op == "=" and k == total - 1):
                self.one(lits, total, op == ">=" or k != 1, op == "=")
                return
            if k == total - 1:
                # Upper bound n-1 forbids the all-true vector.
                if self.emit:
                    self.clause(tuple(a if op == ">=" else -a for a in lits))
                else:
                    self.counts[total] += 1
                return
        cols = [[] if self.emit else 0 for _ in range(total.bit_length())]
        if not weighted:
            cols[0] = [(-a if op == ">=" else a) for a in lits] if self.emit else total
        else:
            for w, a in zip(row[1], lits):
                for j, bit in zip(range(w.bit_length()), _digits(w)):
                    if bit:
                        if self.emit:
                            cols[j].append(-a if op == ">=" else a)
                        else:
                            cols[j] += 1
        carry = [] if self.emit else 0
        le = True
        for col, target in zip(cols, _digits(k)):
            col += carry
            bit, carry = self.add_column(col)
            if op == "=":
                if bit is False:
                    if target:
                        self.impose(False)
                else:
                    self.impose(bit if target else -bit)
            elif bit is False:
                if target:
                    le = True
            elif target:
                if le is not True:
                    le = self.gate("or", -bit, le)
            else:
                le = -bit if le is True else self.gate("and", -bit, le)
        if op != "=":
            self.impose(le)


def _build(source, emit):
    n, gates, constraints = source
    b = _Builder(n, emit)
    for op, args in gates:
        b.gate(op, *args)
    for row in constraints:
        if row[0] == "clause":
            b.clause(row[1])
        elif row[0] == "xor":
            _, lits, rhs = row
            if not lits:
                b.impose(rhs == 0)
            else:
                wire = lits[0]
                for a in lits[1:]:
                    wire = b.gate("xor", wire, a)
                b.impose(wire if rhs else -wire)
        else:
            b.compare(row)
    return b


def widths(problem):
    return dict(_build(_normalize(problem), False).counts)


def estimate(problem):
    b = _build(_normalize(problem), False)
    return b.n, sum(b.counts.values()), sum(w * c for w, c in b.counts.items())


@dataclass(frozen=True)
class Reduction:
    cnf: tuple
    _source: tuple
    _gates: tuple

    def encode(self, bits):
        xs = _bits(bits, self._source[0])
        _check(_satisfies(self._source, xs), "source witness fails")
        return _extend(xs, self._gates)

    def decode(self, bits):
        n, clauses = self.cnf
        xs = _bits(bits, n)
        _check(all(any(_read(xs, a) for a in c) for c in clauses), "CNF witness fails")
        result = xs[:self._source[0]]
        _check(_satisfies(self._source, result), "source witness fails")
        return result


def compile_problem(problem):
    source = _normalize(problem)
    b = _build(source, True)
    return Reduction((b.n, tuple(b.clauses)), source, tuple(b.gates))
~~~

## color.py

~~~python
"""Linear-size, witness-preserving CNF to simple graph 3-coloring."""

from collections import Counter
from dataclasses import dataclass


F, T, BASE = 0, 1, 2


def _natural(x):
    return type(x) is int and x >= 0


def _read(cnf):
    if not isinstance(cnf, (tuple, list)) or len(cnf) != 2 or not _natural(cnf[0]):
        raise ValueError("expected (nonnegative variable count, clauses)")
    n, rows = cnf
    if not isinstance(rows, (tuple, list)):
        raise ValueError("expected a list or tuple of clauses")
    clauses = []
    for row in rows:
        if not isinstance(row, (tuple, list)) or any(
            type(x) is not int or not 1 <= abs(x) <= n for x in row
        ):
            raise ValueError("expected a clause of signed one-based variable indices")
        clauses.append(tuple(row))
    return n, tuple(clauses)


def _units(clauses):
    return {row[0] for row in clauses if len(row) == 1}


def estimate_widths(n, widths):
    """Return (vertices, upper bound on edges) from a width histogram."""
    if not _natural(n) or not isinstance(widths, dict):
        raise ValueError("invalid variable count or width histogram")
    vertices, edges = 3 + 2 * n, 3 + 3 * n
    for k, count in widths.items():
        if not _natural(k) or not _natural(count):
            raise ValueError("width and multiplicity must be nonnegative integers")
        if k == 0 and count:
            vertices += 1
            edges += 3
        elif k == 1:
            edges += min(count, 2 * n)
        elif k >= 2:
            vertices += (3 * k - 4) * count
            edges += 5 * (k - 1) * count
    return vertices, edges


def estimate(cnf):
    """Return the exact counts, without allocating any graph vertices."""
    n, clauses = _read(cnf)
    widths = Counter(map(len, clauses))
    widths[1] = len(_units(clauses))
    return estimate_widths(n, widths)


def counted_size(n, widths):
    """With fixed palette, each OR gate has a unique extension."""
    v, e = estimate_widths(n, {k:c for k,c in widths.items() if k < 2})
    gates = sum((k-1)*c for k,c in widths.items() if k >= 2)
    pins = sum(c for k,c in widths.items() if k >= 2)
    return v + 4*gates, e + 10*gates + pins


def _vertex(literal):
    return 2 * abs(literal) + 1 + (literal < 0)


def _gates(clauses, start):
    """Yield (left, right, output, first auxiliary) in vertex creation order."""
    for row in clauses:
        if len(row) < 2:
            continue
        x = _vertex(row[0])
        for i in range(1, len(row)):
            z = T if i == len(row) - 1 else start
            a = start if z == T else start + 1
            yield x, _vertex(row[i]), z, a
            x, start = z, a + 2


@dataclass(frozen=True, slots=True)
class Coloring:
    cnf: tuple
    graph: tuple
    counted: bool = False

    def encode(self, bits):
        """Extend a satisfying assignment to a coloring with palette (0,1,2)."""
        n, clauses = self.cnf
        if not isinstance(bits, (tuple, list)) or len(bits) != n or any(
            type(x) not in (bool, int) or x not in (0, 1) for x in bits
        ):
            raise ValueError("expected one bit per variable")
        colors = [F, T, BASE]
        for bit in bits:
            colors.extend((int(bit), 1 - bit))
        if any(not any(colors[_vertex(x)] == T for x in row) for row in clauses):
            raise ValueError("assignment violates a clause")
        if self.counted:
            for row in clauses:
                if len(row) < 2:
                    continue
                x = colors[_vertex(row[0])]
                for lit in row[1:]:
                    y = colors[_vertex(lit)]
                    colors.extend((BASE,F,BASE,T) if x else (T,BASE,1-y,y))
                    x |= y
            return tuple(colors)
        for x, y, z, _ in _gates(clauses, len(colors)):
            value = colors[x] | colors[y]
            if z != T:
                colors.append(value)
            # Color the other triangle vertices while avoiding x and y.
            colors.extend((F, BASE) if colors[x] == T else (BASE, 1 - value))
        return tuple(colors)

    def decode(self, colors):
        """Validate any 3-coloring and read the bits relative to its palette."""
        order, edges = self.graph
        if not isinstance(colors, (tuple, list)) or len(colors) != order or any(
            type(c) is not int or not 0 <= c <= 2 for c in colors
        ):
            raise ValueError("expected one color in {0,1,2} per vertex")
        if any(colors[u] == colors[v] for u, v in edges):
            raise ValueError("monochromatic edge")
        return tuple(colors[_vertex(i)] == colors[T] for i in range(1, self.cnf[0] + 1))


def compile_cnf(cnf):
    """Build an undirected graph with lexicographically ordered zero-based edges."""
    n, clauses = _read(cnf)
    units = _units(clauses)
    # Store each edge at its lower endpoint, appending neighbors in order.
    forward = [[T, BASE], [BASE], []]
    for i in range(1, n + 1):
        p, q = _vertex(i), _vertex(-i)
        forward.extend(([q], []))
        forward[BASE].extend((p, q))
        if i in units:
            forward[F].append(p)
        if -i in units:
            forward[F].append(q)
    if () in clauses:
        for v in (F, T, BASE):
            forward[v].append(len(forward))
        forward.append([])
    for x, y, z, a in _gates(clauses, len(forward)):
        if z != T:
            forward.append([])
        b = a + 1
        forward.extend(([b], []))
        forward[x].append(a)
        forward[y].append(b)
        forward[z].extend((a, b))
    edges = tuple((u, v) for u, row in enumerate(forward) for v in row)
    return Coloring((n, clauses), (len(forward), edges))


def compile_counted(cnf):
    """A simple graph with six labeled colorings per satisfying assignment."""
    n, rows = _read(cnf)
    start, initial = compile_cnf((n, tuple(r for r in rows if len(r)<2))).graph
    edges = list(initial)
    for row in rows:
        if len(row) < 2:
            continue
        x = _vertex(row[0])
        for lit in row[1:]:
            y = _vertex(lit)
            a, b, c, z = range(start, start+4)
            edges.extend(((x,a), (x,b), (a,b), (F,a), (T,b),
                          (b,c), (b,z), (c,z), (y,c), (BASE,z)))
            x = z
            start += 4
        edges.append((F,x))
    return Coloring((n, rows), (start, tuple(edges)), counted=True)
~~~

## finite.py

~~~python
"""Parsimonious finite-domain reductions. See Finite.md for sizes and schemas."""

from bisect import bisect_left
from collections import Counter
from dataclasses import dataclass

KINDS = ("csp", "list_coloring", "scheduling", "homomorphism", "graphs")


def _check(ok, message="invalid finite-domain problem"):
    if not ok:
        raise ValueError(message)


def _fields(obj, required, optional=()):
    _check(isinstance(obj, dict) and set(required) <= obj.keys()
           and obj.keys() <= set(required).union(optional), "missing or unexpected field")


def _nat(x):
    _check(type(x) is int and x >= 0, "expected a nonnegative integer")
    return x


def _array(xs):
    _check(isinstance(xs, (list, tuple)), "expected an array")
    return xs


def _indices(xs, n, size=None):
    xs = tuple(_array(xs))
    _check((size is None or len(xs) == size) and all(_nat(x) < n for x in xs),
           "invalid scope or edge")
    return xs


def _contains(domain, x):
    if isinstance(domain, range):
        return x in domain
    j = bisect_left(domain, x)
    return j < len(domain) and domain[j] == x


def _table(scope, rows, domains):
    unique = {}
    for raw in _array(rows):
        row = tuple(_array(raw))
        _check(len(row) == len(scope) and
               all(_contains(domains[i], _nat(a)) for i, a in zip(scope, row)),
               "row outside scoped domains")
        unique[row] = None
    return tuple(unique)


def _domain(xs):
    domain = tuple(sorted(map(_nat, _array(xs))))
    _check(len(domain) == len(set(domain)), "duplicate domain element")
    return domain


@dataclass(frozen=True)
class _Plan:
    domains: tuple
    rules: tuple
    copies: int = 1

    def accepts(self, values):
        if not isinstance(values, (list, tuple)) or len(values) != len(self.domains) * self.copies:
            return False
        for i, x in enumerate(values):
            if type(x) is not int or not _contains(self.domains[i % len(self.domains)], x):
                return False
        for op, scope, rows in self.rules:
            row = tuple(values[i] for i in scope)
            if op == "allow" and row not in rows or op == "forbid" and row in rows:
                return False
            if op == "eq" and row[0] != row[1] or op == "ne" and row[0] == row[1]:
                return False
            if op == "before" and row[0] >= row[1]:
                return False
        return True


def _parse(p):
    _check(isinstance(p, dict) and p.get("kind") in KINDS)
    kind = p["kind"]
    rules = []
    if kind == "homomorphism":
        _fields(p, ("kind", "n", "edges", "target_n", "target_edges"), ("directed",))
        n, m = _nat(p["n"]), _nat(p["target_n"])
        directed = p.get("directed", False)
        _check(type(directed) is bool)
        target = {}
        for edge in _array(p["target_edges"]):
            a, b = _indices(edge, m, 2)
            target[a, b] = None
            if not directed:
                target[b, a] = None
        rows = tuple(target)
        for edge in _array(p["edges"]):
            rules.append(("allow", _indices(edge, n, 2), rows))
        return _Plan((range(m),), tuple(rules), n)

    if kind == "graphs":
        _fields(p, ("kind", "domains", "constraints"), ("task", "order"))
        _check(p.get("task", "csp") == "csp", "requires a feasibility CSP")
        domains = tuple(range(_nat(d)) for d in _array(p["domains"]))
        _check(all(domains))
        n = len(domains)
        if "order" in p:
            _check(len(set(_indices(p["order"], n, n))) == n)
        for spec in _array(p["constraints"]):
            _fields(spec, ("scope", "allowed"))
            scope = _indices(spec["scope"], n)
            _check(len(set(scope)) == len(scope))
            rules.append(("allow", scope, _table(scope, spec["allowed"], domains)))
    elif kind == "csp":
        _fields(p, ("kind", "domains", "constraints"))
        domains = tuple(map(_domain, _array(p["domains"])))
        for spec in _array(p["constraints"]):
            _fields(spec, ("scope", "op"), ("rows",))
            op = spec["op"]
            if op in ("eq", "ne", "before"):
                _check("rows" not in spec)
                rules.append((op, _indices(spec["scope"], len(domains), 2), ()))
            else:
                _check(op in ("allow", "forbid") and "rows" in spec)
                scope = _indices(spec["scope"], len(domains))
                rules.append((op, scope, _table(scope, spec["rows"], domains)))
    else:
        if kind == "list_coloring":
            _fields(p, ("kind", "lists", "edges"))
            slots, conflicts = p["lists"], p["edges"]
        else:
            _fields(p, ("kind", "slots"), ("conflicts", "before"))
            slots, conflicts = p["slots"], p.get("conflicts", ())
        domains = tuple(map(_domain, _array(slots)))
        for op, pairs in (("ne", conflicts), ("before", p.get("before", ()))):
            rules.extend((op, _indices(edge, len(domains), 2), ()) for edge in _array(pairs))
    return _Plan(domains, tuple(rules))


def valid(problem, values):
    """Check a source witness. Malformed problems raise ValueError."""
    return _parse(problem).accepts(values)


def _pairs(op, a, b):
    """Domain indices for each implication, or None for a unit clause."""
    if op == "before":
        k = 0
        for j, x in enumerate(b):
            while k < len(a) and a[k] < x:
                k += 1
            if k < len(a):
                yield j, k - 1 if k else None
    else:
        for i, x in enumerate(a):
            j = bisect_left(b, x)
            if j < len(b) and b[j] == x:
                yield i, j
            elif op == "eq":
                yield i, None


def _stats(plan):
    hist = Counter()
    variables = 0
    for domain in plan.domains:
        d = domain.stop if isinstance(domain, range) else len(domain)
        extra = max(0, d - 2)
        variables += (d + extra) * plan.copies
        hist[d] += plan.copies
        hist[2] += (3 * extra + int(d >= 2)) * plan.copies
        hist[3] += extra * plan.copies
    for op, scope, rows in plan.rules:
        if op == "allow":
            variables += len(rows)
            hist[len(rows)] += 1
            hist[2] += len(rows) * len(scope)
        elif op == "forbid":
            hist[len(scope)] += len(rows)
        else:
            for _, j in _pairs(op, *(plan.domains[i] for i in scope)):
                hist[1 if j is None else 2] += 1
    return variables, dict(+hist)


def widths(problem):
    """Return the exact clause-width histogram before construction."""
    return _stats(_parse(problem))[1]


def estimate(problem):
    """Return variables, clauses and literal occurrences."""
    n, hist = _stats(_parse(problem))
    return n, sum(hist.values()), sum(k * v for k, v in hist.items())


@dataclass(frozen=True)
class _Encoding:
    cnf: tuple
    plan: _Plan

    def encode(self, values):
        _check(self.plan.accepts(values), "invalid finite-domain witness")
        bits = []
        for x, domain in zip(values, self.plan.domains * self.plan.copies):
            bits.extend(x == a for a in domain)
            bits.extend(x <= domain[i] for i in range(1, len(domain) - 1))
        for op, scope, rows in self.plan.rules:
            if op == "allow":
                actual = tuple(values[i] for i in scope)
                bits.extend(actual == row for row in rows)
        return tuple(bits)

    def decode(self, bits):
        n, clauses = self.cnf
        _check(isinstance(bits, (tuple, list)) and len(bits) == n
               and all(type(x) in (int, bool) and x in (0, 1) for x in bits)
               and all(any(bits[abs(t) - 1] == (t > 0) for t in c) for c in clauses),
               "invalid Boolean witness")
        values = []
        start = 0
        for domain in self.plan.domains * self.plan.copies:
            values.append(domain[bits.index(True, start, start + len(domain)) - start])
            start += len(domain) + max(0, len(domain) - 2)
        return tuple(values)


def compile_problem(problem):
    plan = _parse(problem)
    domains = plan.domains * plan.copies
    n = 0
    clauses, choices, prefixes = [], [], []
    for domain in domains:
        d = len(domain)
        xs = tuple(range(n + 1, n + d + 1))
        n += d
        choices.append(xs)
        clauses.append(xs)
        prefix = list(xs[:1])
        for x in xs[1:-1]:
            previous = prefix[-1]
            n += 1
            clauses.extend(((-previous, -x), (-previous, n), (-x, n), (previous, x, -n)))
            prefix.append(n)
        if d >= 2:
            clauses.append((-prefix[-1], -xs[-1]))
        prefixes.append(prefix)
    for op, scope, rows in plan.rules:
        if op in ("allow", "forbid"):
            if op == "allow":
                clauses.append(tuple(range(n + 1, n + len(rows) + 1)))
            for row in rows:
                xs = tuple(choices[i][bisect_left(domains[i], a)] for i, a in zip(scope, row))
                if op == "allow":
                    n += 1
                    clauses.extend((-n, x) for x in xs)
                else:
                    clauses.append(tuple(-x for x in xs))
        else:
            a, b = scope
            source, target = (choices[b], prefixes[a]) if op == "before" else (choices[a], choices[b])
            for i, j in _pairs(op, domains[a], domains[b]):
                first = -source[i]
                if j is None:
                    clauses.append((first,))
                else:
                    clauses.append((first, -target[j] if op == "ne" else target[j]))
    return _Encoding((n, tuple(clauses)), plan)
~~~

## packing.py

~~~python
"""Count-preserving reductions from CNF to sparse graph thresholds."""
from collections import Counter
from itertools import combinations


def require(condition):
    if not condition:
        raise ValueError("invalid instance or witness")


def check(cnf, bits):
    n, clauses = cnf
    require(isinstance(bits, (list, tuple)) and len(bits) == n)
    require(all(type(b) in (bool, int) and b in (0, 1) for b in bits))
    out = tuple(map(bool, bits))
    require(all(any(out[abs(x)-1] == (x > 0) for x in row) for row in clauses))
    return out


def narrow_size(n, widths):
    hist = Counter()
    for w, count in widths.items():
        extra = max(0, w-3) * count
        n += extra
        hist[2] += 2 * extra
        hist[3] += extra
        hist[min(3, w)] += count
    return n, hist


class Narrow:
    """Introduce only functional OR gates. Clauses have width at most three."""
    def __init__(self, cnf):
        self.source = cnf
        n, rows = cnf
        self.gates = []
        result = []
        for row in rows:
            if len(row) <= 3:
                result.append(row)
                continue
            x = row[0]
            for y in row[1:-2]:
                n += 1
                self.gates.append((x, y))
                result.extend(((-x, n), (-y, n), (x, y, -n)))
                x = n
            result.append((x, *row[-2:]))
        self.cnf = n, tuple(result)

    def encode(self, bits):
        out = list(check(self.source, bits))
        for gate in self.gates:
            out.append(any(out[abs(x)-1] == (x > 0) for x in gate))
        return tuple(out)

    def decode(self, bits):
        return check(self.source, check(self.cnf, bits)[:self.source[0]])


def size(n, widths):
    if widths.get(0, 0):
        return 3, 3, 2
    n, hist = narrow_size(n, widths)
    length = sum(w*c for w, c in hist.items())
    pairs = 2*n + length
    internal = sum(c*w*(w-1)//2 for w, c in hist.items())
    return 2*pairs + length, 2*pairs + 2*internal + length, pairs + sum(hist.values())


class Packing:
    """Each clause chooses its first true position in a maximum-size packing."""
    def __init__(self, cnf):
        if any(not row for row in cnf[1]):
            self.graph = (3, ((0,1), (0,2), (1,2)))
            self.threshold = 2
            self.narrow = None
            return
        self.narrow = Narrow(cnf)
        n, rows = self.narrow.cnf
        # Each Boolean pair is (false, true). Two base pairs ensure simple cycles.
        edges = []
        last = [4*i + 2 for i in range(n)]
        for i in range(n):
            a = 4*i
            edges.extend(((a,a+1), (a+1,a+2), (a+2,a+3)))
        offset = 4*n
        for row in rows:
            choices = range(offset, offset+len(row))
            edges.extend(combinations(choices, 2))
            offset += len(row)
            for j, x in enumerate(row):
                i = abs(x)-1
                edges.extend(((last[i]+1, offset), (offset, offset+1)))
                last[i] = offset
                # Choosing j requires this literal true. Any later choice requires false.
                edges.append((choices[j], offset + int(x < 0)))
                edges.extend((later, offset + int(x > 0)) for later in choices[j+1:])
                offset += 2
        edges.extend((4*i, end+1) for i, end in enumerate(last))
        self.graph = offset, tuple(edges)
        self.threshold = (offset-4*n)//3 + 2*n + len(rows)

    def encode(self, bits):
        require(self.narrow is not None)
        bits = self.narrow.encode(bits)
        chosen = []
        for i, b in enumerate(bits):
            chosen.extend((4*i+b, 4*i+2+b))
        offset = 4*len(bits)
        for row in self.narrow.cnf[1]:
            j = next(i for i,x in enumerate(row) if bits[abs(x)-1] == (x>0))
            chosen.append(offset+j)
            offset += len(row)
            for x in row:
                chosen.append(offset+bits[abs(x)-1])
                offset += 2
        return tuple(chosen)

    def decode(self, vertices):
        order, edges = self.graph
        require(isinstance(vertices, (tuple, list)) and
                all(type(i) is int and 0 <= i < order for i in vertices))
        chosen = set(vertices)
        require(len(chosen) == len(vertices) == self.threshold)
        require(all(u not in chosen or v not in chosen for u,v in edges))
        return self.narrow.decode(tuple(4*i+1 in chosen for i in range(self.narrow.cnf[0])))
~~~

## solvers.py

~~~python
"""Deterministic reference solvers for signed CNF and binary linear systems."""

import boolean


def _two_sat(n, clauses):
    # Consecutive vertices represent a variable and its negation.
    graph = [[] for _ in range(2 * n)]
    reverse = [[] for _ in graph]
    for row in clauses:
        if not row:
            return None
        a, b = (2 * (abs(x) - 1) + (x < 0) for x in (row[0], row[-1]))
        for u, v in ((a ^ 1, b), (b ^ 1, a)):
            graph[u].append(v)
            reverse[v].append(u)

    seen = bytearray(2 * n)
    order = []
    for root in range(2 * n):
        if seen[root]:
            continue
        stack = [root]
        while stack:
            v = stack.pop()
            if v < 0:  # Exit marker after visiting all successors.
                order.append(~v)
            elif not seen[v]:
                seen[v] = 1
                stack.append(~v)
                stack.extend(graph[v])

    component = [-1] * (2 * n)
    for rank, root in enumerate(reversed(order)):
        if component[root] != -1:
            continue
        stack = [root]
        while stack:
            v = stack.pop()
            if component[v] == -1:
                component[v] = rank
                stack.extend(reverse[v])
    bits = []
    for i in range(0, 2 * n, 2):
        if component[i] == component[i + 1]:
            return None
        # The later component in topological order is true.
        bits.append(component[i] > component[i + 1])
    return tuple(bits)


def _dpll(n, clauses):
    # A trail records assignments for rollback. Branch on the first literal
    # of a shortest unresolved clause, propagating unit clauses first.
    values = [None] * (n + 1)
    trail = []
    choices = []
    while True:
        best = None
        for row in clauses:
            width = 0
            for x in row:
                value = values[abs(x)]
                if value is None:
                    if not width:
                        first = x
                    width += 1
                elif value == (x > 0):
                    break
            else:
                if width == 0:
                    if not choices:
                        return None
                    checkpoint, literal = choices.pop()
                    while len(trail) > checkpoint:
                        values[trail.pop()] = None
                    break
                if width == 1:
                    literal = first
                    break
                if best is None or width < best[0]:
                    best = (width, first)
        else:
            if best is None:
                return tuple(bool(v) for v in values[1:])
            literal = best[1]
            choices.append((len(trail), -literal))
        trail.append(abs(literal))
        values[abs(literal)] = literal > 0


def sat(cnf):
    """Return one Boolean tuple, or None for unsatisfiable CNF."""
    n, clauses = cnf
    if type(n) is not int or n < 0 or not isinstance(clauses, (list, tuple)):
        raise ValueError("invalid CNF")
    for row in clauses:
        if not isinstance(row, (list, tuple)) or any(
            type(x) is not int or not 1 <= abs(x) <= n for x in row
        ):
            raise ValueError("invalid CNF clause")
    if all(len(row) <= 2 for row in clauses):
        return _two_sat(n, clauses)
    return _dpll(n, [tuple(dict.fromkeys(row)) for row in clauses])


def linear_system(p):
    """Normalize signed parity constraints into sparse zero-based rows."""
    n = boolean.size(p)
    if p["kind"] != "parity":
        raise ValueError("expected a parity problem")
    rows = []
    for literals, rhs in p["rows"]:
        indices = set()
        for x in literals:
            rhs ^= int(x < 0)
            i = abs(x) - 1
            if i in indices:
                indices.remove(i)
            else:
                indices.add(i)
        rows.append((tuple(sorted(indices)), rhs))
    return n, tuple(rows)


def eliminate(system):
    """Solve over GF(2) by packed row elimination, setting free bits to zero."""
    n, rows = system
    if type(n) is not int or n < 0:
        raise ValueError("invalid dimension")
    pivots = {}
    for indices, rhs in rows:
        if type(rhs) not in (int, bool) or rhs not in (0, 1):
            raise ValueError("invalid right-hand side")
        mask = 0
        for i in indices:
            if type(i) is not int or not 0 <= i < n:
                raise ValueError("invalid column")
            mask ^= 1 << i
        while mask:
            i = mask.bit_length() - 1
            if i not in pivots:
                pivots[i] = (mask, rhs)
                break
            other, value = pivots[i]
            mask ^= other
            rhs ^= value
        else:
            if rhs:
                return None
    solution = 0
    for i in sorted(pivots):
        mask, rhs = pivots[i]
        if (mask & solution).bit_count() % 2 != rhs:
            solution |= 1 << i
    data = solution.to_bytes((n + 7) // 8, "little")
    return tuple(bool(data[i // 8] & (1 << (i % 8))) for i in range(n))
~~~

## routes.py

~~~python
"""Plan, build and check reductions for finite feasibility problems."""
import argparse
import json
from dataclasses import dataclass
from pathlib import Path

import boolean
import color
import finite
import packing
import solvers
from packing import require


def natural(n):
    return type(n) is int and n >= 0


def catalyst(p):
    require(set(p) <= {"kind", "task", "vertices", "budget", "edges", "inverted", "order"})
    n, b = p["vertices"], p["budget"]
    require(natural(n) and natural(b) and b > 0 and type(p["edges"]) is list)

    def indices(row):
        require(type(row) is list and all(natural(i) and i < n for i in row))
        require(len(row) == len(set(row)))
        return row

    if "order" in p:
        require(len(indices(p["order"])) == n)
    constraints = []
    for edge in p["edges"]:
        require(indices(edge))
        constraints.append(["clause", [i+1 for i in edge]])
    if "inverted" in p:
        allowed = set(indices(p["inverted"]))
        constraints.extend(["clause", [-i-1]] for i in range(n) if i not in allowed)
    constraints.append(["card", list(range(1,n+1)), "<=", b.bit_length()-1])
    return dict(kind="boolean", n=n, constraints=constraints)


def normalize(p):
    require(type(p) is dict)
    kind = p["kind"]
    if kind == "graphs" and p.get("task") == "catalyst":
        p = catalyst(p)
    elif kind == "cnf":
        require(set(p) == {"kind", "n", "clauses"} and type(p["clauses"]) in (list, tuple))
        p = dict(kind="boolean", n=p["n"], constraints=[["clause", c] for c in p["clauses"]])
    elif kind in ("exact_cover", "set_cover", "set_packing"):
        extra = set() if kind == "exact_cover" else {"k"}
        require(set(p) == {"kind", "n", "sets"} | extra and natural(p["n"]))
        require(type(p["sets"]) is list)
        incidences = [[] for _ in range(p["n"])]
        for j, row in enumerate(p["sets"], 1):
            require(type(row) is list and all(natural(i) and i < p["n"] for i in row))
            require(len(set(row)) == len(row))
            for i in row:
                incidences[i].append(j)
        n = len(p["sets"])
        op = {"exact_cover":"=", "set_cover":">=", "set_packing":"<="}[kind]
        constraints = [["card", row, op, 1] for row in incidences]
        if extra:
            require(natural(p["k"]))
            constraints.append(["card", list(range(1,n+1)),
                                "<=" if kind == "set_cover" else ">=", p["k"]])
        p = dict(kind="boolean", n=n, constraints=constraints)
    mod = boolean if p["kind"] in boolean.KINDS else finite
    require(p["kind"] in mod.KINDS)
    return mod, p


def dimensions(n, widths):
    return dict(variables=n, clauses=sum(widths.values()),
                literals=sum(w*c for w,c in widths.items()))


def palette(p):
    """Direct route for lists over the three labeled colors."""
    if p["kind"] != "list_coloring" or any(x > 2 for row in p["lists"] for x in row):
        return None
    pairs = {tuple(sorted(e)) for e in p["edges"]}
    if any(i == j for i,j in pairs):
        return 4, 6
    return 3+len(p["lists"]), 3+len(pairs)+sum(3-len(row) for row in p["lists"])


def direct_color(p):
    lists = tuple(frozenset(row) for row in p["lists"])
    edges = {(0,1),(1,2),(0,2)}
    for i,j in p["edges"]:
        if i == j:
            def impossible(_):
                raise ValueError("self-loop")
            return Reduction(dict(kind="3color", n=4,
                                  edges=tuple((u,v) for v in range(4) for u in range(v))),
                             impossible, impossible)
        edges.add((3+min(i,j),3+max(i,j)))
    for i,row in enumerate(lists):
        edges.update((x,3+i) for x in range(3) if x not in row)
    order = 3+len(lists)

    def decode(colors):
        require(type(colors) in (tuple,list) and len(colors)==order)
        require(all(natural(c) and c<3 for c in colors))
        require(all(colors[u]!=colors[v] for u,v in edges))
        return tuple(colors[:3].index(c) for c in colors[3:])

    def encode(values):
        require(type(values) in (tuple,list))
        colors = (0,1,2,*values)
        decode(colors)
        return colors
    return Reduction(dict(kind="3color", n=order, edges=tuple(sorted(edges))), encode, decode)


def plan(problem):
    mod, p = normalize(problem)
    n, clauses, literals = mod.estimate(p)
    hist = mod.widths(p)
    require(dimensions(n, hist) == dict(variables=n, clauses=clauses, literals=literals))
    v, e = color.estimate_widths(n, hist)
    a, b, k = packing.size(n, hist)
    options = {}

    def add(name, data, **notes):
        options[name] = dict(records=sum(data.values()), size=data, **notes)

    add("sat", dimensions(n, hist), algorithm="2sat" if not any(
        w > 2 and count for w,count in hist.items()) else "dpll")
    add("3sat", dimensions(*packing.narrow_size(n, hist)))
    add("3color", dict(vertices=v, edges=e), edge_upper_bound=True, count_factor=None)
    v, e = color.counted_size(n, hist)
    add("3color_count", dict(vertices=v, edges=e), edge_upper_bound=True, count_factor=6)
    direct = palette(p)
    if direct is not None:
        for name in ("3color","3color_count"):
            add(name, dict(vertices=direct[0], edges=direct[1]), count_factor=6, direct=True)
    add("independent_set", dict(vertices=a, edges=b), minimum=k)
    add("vertex_cover", dict(vertices=a, edges=b), maximum=a-k)
    if p["kind"] == "parity":
        _, rows = solvers.linear_system(p)
        add("gf2", dict(variables=p["n"], equations=len(rows),
                        coefficients=sum(len(xs) for xs,_ in rows)))
    return options


def choose(problem, prices, limit=None, preserve_count=False):
    """Cheapest eligible target given (setup cost, price per record) pairs."""
    options = plan(problem)
    require(type(prices) is dict and prices and (limit is None or natural(limit)))
    require(type(preserve_count) is bool)
    offers = []
    for name, price in prices.items():
        require(name in {"gf2","sat","3sat","3color","3color_count","independent_set","vertex_cover"})
        require(type(price) in (tuple,list) and len(price)==2 and all(map(natural,price)))
        if name not in options or (preserve_count and options[name].get("count_factor",1) is None):
            continue
        size = options[name]["records"]
        if limit is None or size <= limit:
            offers.append((price[0] + price[1]*size, name))
    if not offers:
        raise ValueError("no eligible route within the record limit")
    cost, name = min(offers)
    return dict(target=name, price=cost, **options[name])


def complement(order, vertices):
    require(type(vertices) in (tuple,list) and all(natural(i) and i<order for i in vertices))
    selected = set(vertices)
    require(len(selected) == len(vertices))
    return tuple(i for i in range(order) if i not in selected)


@dataclass(frozen=True)
class Reduction:
    instance: dict
    encode: object
    decode: object


def compile_problem(problem, target="sat", limit=None):
    quotes = plan(problem)
    require(target in quotes)
    if limit is not None and (not natural(limit) or quotes[target]["records"] > limit):
        raise ValueError("target exceeds record limit")
    mod, p = normalize(problem)
    if quotes[target].get("direct"):
        return direct_color(p)
    if target == "gf2":
        n, rows = solvers.linear_system(p)

        def validate(bits):
            require(type(bits) in (tuple,list) and len(bits)==n)
            require(all(type(b) in (bool,int) and b in (0,1) for b in bits))
            require(all(sum(bits[i] for i in indices)%2 == rhs for indices,rhs in rows))
            return tuple(map(bool, bits))
        return Reduction(dict(kind=target, n=n, rows=rows), validate, validate)

    base = mod.compile_problem(p)
    if target in ("sat", "3sat"):
        narrow = packing.Narrow(base.cnf) if target == "3sat" else None
        n, rows = narrow.cnf if narrow else base.cnf
        instance = dict(kind="cnf", n=n, clauses=rows)
        if not narrow:
            return Reduction(instance, base.encode, base.decode)
        layer = narrow
    elif target in ("3color","3color_count"):
        layer = (color.compile_counted if target == "3color_count" else color.compile_cnf)(base.cnf)
        v, edges = layer.graph
        instance = dict(kind="3color", n=v, edges=edges)
    else:
        layer = packing.Packing(base.cnf)
        v, edges = layer.graph
        k = layer.threshold if target == "independent_set" else v-layer.threshold
        instance = dict(kind=target, n=v, edges=edges, k=k)

    def encode(values):
        result = layer.encode(base.encode(values))
        return complement(v,result) if target == "vertex_cover" else result

    def decode(witness):
        if target == "vertex_cover":
            witness = complement(v,witness)
        return base.decode(layer.decode(witness))

    return Reduction(instance, encode, decode)


def solve(problem, limit=None):
    target = "gf2" if problem["kind"] == "parity" else "sat"
    reduction = compile_problem(problem, target, limit)
    q = reduction.instance
    bits = (solvers.eliminate((q["n"],q["rows"])) if target == "gf2"
            else solvers.sat((q["n"],q["clauses"])))
    return dict(answer=bits is not None, witness=None if bits is None else list(reduction.decode(bits)))


def verify(problem, result, limit=None):
    try:
        require(type(result) is dict and set(result) == {"answer","witness"})
        require(type(result["answer"]) is bool)
        if not result["answer"]:
            return result["witness"] is None and not solve(problem, limit)["answer"]
        mod, p = normalize(problem)
        if limit is not None:
            require(natural(limit) and plan(problem)["gf2" if p["kind"]=="parity" else "sat"]["records"] <= limit)
        return mod.valid(p, result["witness"])
    except (ValueError, KeyError, TypeError, IndexError, ArithmeticError, AttributeError):
        return False


def load(path):
    def unique(pairs):
        result = dict(pairs)
        require(len(result) == len(pairs))
        return result
    return json.loads(Path(path).read_bytes(), object_pairs_hook=unique)


def dimacs(q):
    """Yield a DIMACS formula or a one-based simple graph."""
    if q["kind"] == "cnf":
        yield f'p cnf {q["n"]} {len(q["clauses"])}'
        for row in q["clauses"]:
            yield " ".join(map(str, (*row,0)))
    elif "edges" in q:
        if "k" in q:
            yield f'c {q["kind"]} {q["k"]}'
        yield f'p edge {q["n"]} {len(q["edges"])}'
        for u,v in q["edges"]:
            yield f'e {u+1} {v+1}'
    else:
        raise ValueError("binary linear systems use JSON")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=["plan","choose","build","dimacs","encode","decode","solve","verify"])
    parser.add_argument("problem")
    parser.add_argument("data", nargs="?")
    parser.add_argument("--target")
    parser.add_argument("--limit", type=int)
    parser.add_argument("--preserve-count", action="store_true")
    args = parser.parse_args()
    try:
        action, p = args.action, load(args.problem)
        require(args.target is None or action in ("build","dimacs","encode","decode"))
        require(not args.preserve_count or action == "choose")
        require(args.limit is None or action != "plan")
        require((args.data is not None) == (action in ("choose","encode","decode","verify")))
        data = load(args.data) if args.data else None
        if action == "plan":
            result = plan(p)
        elif action == "choose":
            result = choose(p, data, args.limit, args.preserve_count)
        elif action == "solve":
            result = solve(p, args.limit)
        elif action == "verify":
            result = verify(p, data, args.limit)
        else:
            route = compile_problem(p, args.target or "sat", args.limit)
            if action == "dimacs":
                for line in dimacs(route.instance):
                    print(line)
                return 0
            result = route.instance if action == "build" else getattr(route, action)(data)
        print(json.dumps(result, allow_nan=False))
        return int(action == "verify" and not result)
    except (ValueError, KeyError, TypeError, IndexError, ArithmeticError, OSError, AttributeError) as error:
        parser.error(str(error))


if __name__ == "__main__":
    raise SystemExit(main())
~~~

## route_engine.py

~~~python
"""Install finite reductions in an existing Universal Engine process."""
import sys

import engine
import routes


def unpack(atom):
    if atom["kind"] != "reduction":
        return atom, None
    routes.require(set(atom) <= {"kind","problem","limit"})
    routes.require("limit" not in atom or routes.natural(atom["limit"]))
    return atom["problem"], atom.get("limit")


def bounds(atom):
    p, limit = unpack(atom)
    quotes = routes.plan(p)
    selected = "gf2" if "gf2" in quotes else "sat"
    routes.require(limit is None or quotes[selected]["records"] <= limit)
    return dict(law="finite reduction", selected=selected, routes=quotes)


def recognizes(atom):
    try:
        bounds(atom)
        return True
    except (ValueError, KeyError, TypeError, IndexError, ArithmeticError, AttributeError):
        return False


def solve(atom):
    if not recognizes(atom):
        return None
    return routes.solve(*unpack(atom))


def verify(atom, result):
    if not recognizes(atom):
        return False
    p, limit = unpack(atom)
    return routes.verify(p, result, limit)


def register():
    module = sys.modules[__name__]
    kinds = ("reduction","cnf","exact_cover","set_cover","set_packing",
             *routes.boolean.KINDS, *routes.finite.KINDS)
    for kind in kinds:
        if kind != "graphs":
            if kind == "reduction" and engine.MODULES.get(kind, module) is not module:
                raise ValueError("the reduction adapter is already registered")
            engine.MODULES.setdefault(kind, module)


register()
if __name__ == "__main__":
    raise SystemExit(engine.main())
~~~

## graph_count.py

~~~python
"""Use the Engine graph adapter to plan and certify exact counts."""
from itertools import product

import graphs
import routes
from packing import require

TARGETS = ("3sat", "3color_count", "independent_set")


def translate(instance):
    n = instance["n"]
    rules = []
    task = dict(kind="graphs", domains=[2]*n, constraints=rules)
    if instance["kind"] == "cnf":
        for row in instance["clauses"]:
            scope = list(dict.fromkeys(abs(x)-1 for x in row))
            require(len(scope) <= 3)
            allowed = []
            for values in product(range(2), repeat=len(scope)):
                env = dict(zip(scope, values))
                if any(env[abs(x)-1] == (x>0) for x in row):
                    allowed.append(list(values))
            rules.append(dict(scope=scope, allowed=allowed))
    else:
        if instance["kind"] == "3color":
            task["domains"] = [3]*n
            rules.extend(dict(scope=[i], allowed=[[i]]) for i in range(3))
            allowed = [[i,j] for i in range(3) for j in range(3) if i != j]
        else:
            require(instance["kind"] == "independent_set")
            task.update(costs=[[1,0] for _ in range(n)], budget=n-instance["k"])
            allowed = [[0,0],[0,1],[1,0]]
        rules.extend(dict(scope=list(edge), allowed=allowed) for edge in instance["edges"])
    return task


def prepare(problem, target, limit):
    require(target in TARGETS)
    reduction = routes.compile_problem(problem, target, limit)
    return reduction, translate(reduction.instance)


def costs(problem, limit):
    """Exact numbers of local assignments under the Engine's default orders."""
    require(routes.natural(limit))
    sizes = routes.plan(problem)
    result = {}
    for name in TARGETS:
        if sizes[name]["records"] <= limit:
            _, task = prepare(problem, name, limit)
            result[name] = graphs.bound(task)
            require(routes.natural(result[name]))
    return result


def read_result(name, reduction, evidence):
    cert = evidence["certificate"]
    if not evidence["answer"]:
        return 0, None
    raw = cert["witness"]
    if name == "3sat":
        raw = tuple(map(bool, raw))
    if name == "independent_set":
        raw = [i for i,b in enumerate(raw) if b]
    return cert["count"], list(reduction.decode(raw))


def count(problem, limit, max_work, target=None):
    require(routes.natural(max_work) and routes.natural(limit))
    if target is None:
        work = costs(problem, limit)
        if not work:
            raise ValueError("no count route within the record limit")
        target = min(work, key=lambda t: (work[t],t))
    reduction, task = prepare(problem, target, limit)
    if graphs.bound(task) > max_work:
        raise ValueError("bag assignment limit exceeded")
    evidence = graphs.solve(task)
    require(graphs.verify(task, evidence))
    number, witness = read_result(target, reduction, evidence)
    return dict(target=target, count=number, witness=witness, evidence=evidence)


def verify(problem, result, limit, max_work):
    try:
        require(routes.natural(max_work) and routes.natural(limit))
        require(set(result) == {"target","count","witness","evidence"})
        target, evidence = result["target"], result["evidence"]
        reduction, task = prepare(problem, target, limit)
        require(graphs.bound(task) <= max_work and graphs.verify(task, evidence))
        number, witness = read_result(target, reduction, evidence)
        require(routes.natural(result["count"]) and result["count"] == number)
        supplied = result["witness"]
        return (supplied is None if witness is None else
                supplied == witness and routes.verify(problem, dict(answer=True,witness=supplied)))
    except (ValueError, KeyError, TypeError, ArithmeticError, IndexError, AttributeError):
        return False
~~~

## test_boolean.py

~~~python
"""Exhaustive witness checks against direct semantics for small Boolean inputs."""
from collections import Counter
from itertools import product
import operator
import unittest

import boolean


def assignments(n):
    return product((False, True), repeat=n)


def satisfies(clauses, bits):
    return all(any(bits[abs(a) - 1] == (a > 0) for a in row) for row in clauses)


class BooleanTests(unittest.TestCase):
    def check_route(self, p, predicate, exhaustive=True):
        r = boolean.compile_problem(p)
        n = boolean.size(p)
        m, clauses = r.cnf
        self.assertEqual(boolean.estimate(p), (m, len(clauses), sum(map(len, clauses))))
        self.assertEqual(boolean.widths(p), Counter(map(len, clauses)))
        self.assertTrue(all(1 <= abs(a) <= m for row in clauses for a in row))
        expected = set()
        for xs in assignments(n):
            ok = predicate(xs)
            self.assertEqual(boolean.valid(p, xs), ok)
            if ok:
                ys = r.encode(xs)
                self.assertEqual(ys[:n], xs)
                self.assertTrue(satisfies(clauses, ys))
                self.assertEqual(r.decode(ys), xs)
                expected.add(ys)
            else:
                with self.assertRaises(ValueError):
                    r.encode(xs)
        if exhaustive:
            actual = {ys for ys in assignments(m) if satisfies(clauses, ys)}
            self.assertEqual(expected, actual)

    def test_boolean_system(self):
        self.check_route({"kind": "boolean", "n": 3, "constraints": [
            ["pb", [2, 1], [1, -3], ">=", 2],
            ["card", [1, 2], "=", 1],
            ["xor", [1, 2], 1], ["clause", [1, 2, -3]]]},
            lambda xs: xs[0] and not xs[1])
        self.check_route(dict(kind="boolean", n=0, constraints=[["clause", []]]),
                         lambda _: False)
        self.check_route(dict(kind="boolean", n=0, constraints=[]), lambda _: True)

    def test_circuits(self):
        for gate, f in [("and", all), ("or", any), ("xor", lambda xs: sum(xs) == 1),
                        ("not", lambda xs: not xs[0]),
                        ("maj", lambda xs: sum(xs) >= 2),
                        ("xor3", lambda xs: sum(xs) % 2 == 1)]:
            n = {"not": 1, "maj": 3, "xor3": 3}.get(gate, 2)
            for sign in (-1, 1):
                self.check_route(dict(kind="circuit", n=n, gates=[[gate, *range(1, n + 1)]],
                                      outputs=[sign * (n + 1)]),
                                 lambda xs: f(xs) == (sign > 0))
        self.check_route(dict(kind="circuit", n=3, gates=[
            ["xor", 1, -2], ["maj", 4, 3, -1], ["not", -5]], outputs=[6, -2]),
            lambda x: not x[1] and sum([x[0] == x[1], x[2], not x[0]]) >= 2)
        self.check_route(dict(kind="circuit", n=1, gates=[["xor3", 1, -1, 1]],
                              outputs=[]), lambda x: True)

    def test_cardinality(self):
        for n in range(9):
            for k in range(-1, n + 2):
                for op, f in [("<=", operator.le), (">=", operator.ge), ("=", operator.eq)]:
                    self.check_route(dict(kind="cardinality", n=n, op=op, bound=k),
                                     lambda x: f(sum(x), k), n <= 4)
        for op, k in [("=", 1), ("=", 6), ("<=", 1), (">=", 6)]:
            f = {"=": operator.eq, "<=": operator.le, ">=": operator.ge}[op]
            self.check_route(dict(kind="cardinality", n=7, op=op, bound=k),
                             lambda x: f(sum(x), k))
        self.check_route(dict(kind="boolean", n=2, constraints=[
            ["card", [1, 1, -2], "=", 1]]), lambda xs: not any(xs))

    def test_parity(self):
        self.check_route(dict(kind="parity", n=3, rows=[
            [[1, 1, 2, -3], 1], [[-1, 2, 3], 0], [[], 0]]),
            lambda x: x[1] == x[2] and x[0])
        self.check_route(dict(kind="parity", n=0, rows=[[[], 1]]), lambda _: False)

    def test_weights(self):
        for a, b in product(range(5), repeat=2):
            for k in range(-1, a + b + 2):
                self.check_route(dict(kind="subset_sum", weights=[a, b], target=k),
                                 lambda x: a * x[0] + b * x[1] == k)
        for weights in ([0, 0, 1, 8], [3, 2, 5, 3], [1, 1, 1, 1], [16, 4, 9, 16]):
            for k in range(-1, sum(weights) + 2):
                for op, f in [("<=", operator.le), (">=", operator.ge), ("=", operator.eq)]:
                    self.check_route(dict(kind="boolean", n=3, constraints=[
                        ["pb", weights, [1, -2, 3, -1], op, k]]),
                        lambda x: f(sum(w * b for w, b in zip(
                            weights, [x[0], not x[1], x[2], not x[0]])), k), False)

    def test_bit_cost_and_preflight(self):
        big = (1 << 150) - 1
        p = dict(kind="subset_sum", weights=[big, big, 1], target=big + 1)
        self.check_route(p, lambda x: x[0] != x[1] and x[2], False)
        self.assertLess(boolean.estimate(p)[0], 500)
        # The compact cardinality adapter can preflight in logarithmically
        # many columns even if no explicit literal list would fit in memory.
        n = 10**30
        v, c, l = boolean.estimate(dict(kind="cardinality", n=n, op="=", bound=10))
        self.assertLess(v, 3 * n)
        self.assertLess(c, 15 * n)
        self.assertLess(l, 51 * n)

    def test_rejections_and_snapshot(self):
        p = dict(kind="subset_sum", weights=[0, 1], target=1)
        r = boolean.compile_problem(p)
        p["weights"][1] = 0
        self.assertEqual(r.decode(r.encode([0, 1])), (False, True))
        for bad in ([1], [1, 1, 1], [1, 0], [1, 1.0], [2, 1], "11", None):
            with self.assertRaises(ValueError):
                r.decode(bad)
            with self.assertRaises(ValueError):
                r.encode(bad)
        for bad in [dict(kind="subset_sum", weights=[-1], target=2),
                    dict(kind="boolean", n=1, constraints=[["pb", [], [1], "=", 0]]),
                    dict(kind="parity", n=1, rows=[[[0], 0]]),
                    dict(kind="parity", n=1, rows=[[[1], 2]]),
                    dict(kind="cardinality", n=True, op="<=", bound=1),
                    dict(kind="circuit", n=1, gates=[["and", 2, 1]], outputs=[]),
                    dict(kind="circuit", n=1, gates=[["xor", 1]], outputs=[]),
                    dict(kind="boolean", n=2, constraints=[], extra=True)]:
            for fn in (boolean.estimate, boolean.compile_problem):
                with self.assertRaises(ValueError):
                    fn(bad)


if __name__ == "__main__":
    unittest.main()
~~~

## test_color.py

~~~python
"""Independent small-instance checks of both directions of the reduction."""

from collections import Counter
from itertools import permutations, product
import unittest

from color import compile_cnf, estimate, estimate_widths


def extensions(graph, bits):
    """Enumerate every coloring with fixed palette and positive literal colors."""
    order, edges = graph
    prior = [[] for _ in range(order)]
    for u, v in edges:
        prior[v].append(u)
    fixed = {0: 0, 1: 1, 2: 2}
    fixed.update({3 + 2*i: int(bit) for i, bit in enumerate(bits)})
    colors = []

    def visit(v):
        if v == order:
            yield tuple(colors)
            return
        for c in (fixed[v],) if v in fixed else range(3):
            if all(colors[u] != c for u in prior[v]):
                colors.append(c)
                yield from visit(v + 1)
                colors.pop()

    yield from visit(0)


def satisfied(clauses, bits):
    return all(any(bits[abs(x)-1] == (x > 0) for x in row) for row in clauses)


class ColorTests(unittest.TestCase):
    def check_graph(self, cnf):
        result = compile_cnf(cnf)
        order, edges = result.graph
        self.assertEqual(tuple(sorted(set(edges))), edges)
        self.assertTrue(all(0 <= u < v < order for u, v in edges))
        self.assertEqual(estimate(cnf), (order, len(edges)))
        v, e = estimate_widths(cnf[0], Counter(map(len, cnf[1])))
        self.assertEqual(order, v)
        self.assertLessEqual(len(edges), e)
        return result

    def check_small(self, cnf):
        result = self.check_graph(cnf)
        for bits in product((False, True), repeat=cnf[0]):
            valid = satisfied(cnf[1], bits)
            solutions = set(extensions(result.graph, bits))
            self.assertEqual(bool(solutions), valid, (cnf, bits))
            for witness in solutions:
                self.assertEqual(result.decode(witness), bits)
            if valid:
                self.assertIn(result.encode(bits), solutions)
            else:
                with self.assertRaises(ValueError):
                    result.encode(bits)

    def test_exhaustive(self):
        for clauses in ((), ((),), ((), ())):
            self.check_small((0, clauses))
        self.check_small((2, ()))
        alphabet = (1, -1, 2, -2)
        short = []
        for width in range(5):
            for row in product(alphabet, repeat=width):
                self.check_small((2, (row,)))
                if width <= 2:
                    short.append(row)
        for pair in product(short, repeat=2):
            self.check_small((2, pair))

    def test_mixed(self):
        cnf = (4, ((1,), (1,), (-3,), (-1, 2, 3), (-2, 3, 4), (-4, 2)))
        self.check_small(cnf)
        result = self.check_graph(cnf)
        bits = (1, 1, 0, 1)
        for p in permutations(range(3)):
            colors = [p[c] for c in result.encode(bits)]
            self.assertEqual(result.decode(colors), bits)
            self.assertTrue(all(type(b) is bool for b in result.decode(colors)))

    def test_large(self):
        self.assertEqual(estimate((10**12, ((1,), (1,)))), (2*10**12+3, 3*10**12+4))
        result = self.check_graph((1, ((1,)*4096 + (-1,),)))
        for bit in (False, True):
            self.assertEqual(result.decode(result.encode([bit])), (bit,))

    def test_invalid(self):
        for cnf in ((1, [(0,)]), (1, [(-2,)]), (-1, []), (True, []), (2, [[True]])):
            for func in (compile_cnf, estimate):
                with self.assertRaises(ValueError):
                    func(cnf)
        for widths in ({1: -1}, {-1: 2}, {True: 3}, {1: 2.0}):
            with self.assertRaises(ValueError):
                estimate_widths(1, widths)
        result = compile_cnf([1, [[1]]])
        for bits in ([], [2], [0], [1.0], [True, False]):
            with self.assertRaises(ValueError):
                result.encode(bits)
        for colors in ([], [0,1,2,0,1], [0,1,2,1,1], [0,1,2,1,3], [0,1,2,1,False]):
            with self.assertRaises(ValueError):
                result.decode(colors)


if __name__ == "__main__":
    unittest.main()
~~~

## test_finite.py

~~~python
"""Cross-check raw CNF model sets and direct finite-domain semantics."""

from collections import Counter
from itertools import product
import unittest

import finite


class FiniteTests(unittest.TestCase):
    def compare(self, p, domains, accepts):
        enc = finite.compile_problem(p)
        n, clauses = enc.cnf
        self.assertEqual(finite.estimate(p), (n, len(clauses), sum(map(len, clauses))))
        self.assertEqual(finite.widths(p), Counter(map(len, clauses)))
        expected = set()
        for values in product(*domains):
            self.assertEqual(finite.valid(p, values), accepts(values))
            if accepts(values):
                bits = enc.encode(values)
                self.assertEqual(enc.decode(bits), values)
                expected.add(bits)
            else:
                with self.assertRaises(ValueError):
                    enc.encode(values)
        observed = {
            bits for bits in product((False, True), repeat=n)
            if all(any(bits[abs(x)-1] == (x > 0) for x in c) for c in clauses)
        }
        self.assertEqual(observed, expected)
        with self.assertRaises(ValueError):
            enc.decode((False,) * (n + 1))

    def test_tables(self):
        d = [[0, 1], [0, 1]]
        for op in ("allow", "forbid"):
            for flags in product((False, True), repeat=4):
                rows = [r for r, ok in zip(product(*d), flags) if ok]
                p = dict(kind="csp", domains=d,
                         constraints=[dict(op=op, scope=[0, 1], rows=rows + rows)])
                self.compare(p, d, lambda v: (v in rows) == (op == "allow"))
            for rows in ([], [[]]):
                p = dict(kind="csp", domains=[], constraints=[dict(op=op, scope=[], rows=rows)])
                self.compare(p, [], lambda v: bool(rows) == (op == "allow"))
        self.compare(dict(kind="csp", domains=[[0, 1]], constraints=[
            dict(op="allow", scope=[0, 0], rows=[[0, 1], [1, 1]])
        ]), [[0, 1]], lambda v: v == (1,))

    def test_pairs(self):
        for d in (([], [1]), ([1], []), ([3, 1, 6, 7], [5, 1, 7]), ([1], [2])):
            for op in ("eq", "ne", "before"):
                p = dict(kind="csp", domains=d, constraints=[dict(op=op, scope=[0, 1])])
                self.compare(p, d, lambda v: {"eq": v[0] == v[1], "ne": v[0] != v[1],
                                              "before": v[0] < v[1]}[op])
        d = [[3, 4], [4, 7], [4, 3]]
        self.compare(dict(kind="scheduling", slots=d, before=[[0, 1]], conflicts=[[0, 2]]),
                     d, lambda v: v[0] < v[1] and v[0] != v[2])
        self.compare(dict(kind="list_coloring", lists=d, edges=[[0, 0]]), d, lambda v: False)

    def test_graphs(self):
        p = dict(kind="graphs", domains=[2, 2], order=[1, 0],
                 constraints=[dict(scope=[1, 0], allowed=[[0, 1]])])
        self.compare(p, [range(2)] * 2, lambda v: v == (1, 0))
        for directed in (False, True):
            p = dict(kind="homomorphism", n=2, target_n=2, directed=directed,
                     edges=[[0, 1]], target_edges=[[1, 0]])
            self.compare(p, [range(2)] * 2, lambda v: v[0] > v[1] if directed else v[0] != v[1])
        self.assertEqual(finite.estimate(dict(kind="homomorphism", n=10**12, edges=[],
                                             target_n=3, target_edges=[]))[0], 4 * 10**12)

    def test_rejections(self):
        p = dict(kind="graphs", domains=[2, 2], constraints=[])
        for bad in (dict(p, costs=[]), dict(p, order=[0, 0]), dict(p, domains=[0]),
                    dict(p, constraints=[dict(scope=[0], allowed=[[2]])]),
                    dict(kind="list_coloring", lists=[[1, 1]], edges=[])):
            with self.assertRaises(ValueError):
                finite.estimate(bad)
        enc = finite.compile_problem(p)
        with self.assertRaises(ValueError):
            enc.encode([False, 1])
        self.assertEqual(enc.decode([0, 1, 1, 0]), (1, 0))
        for bits in ([False] * 4, [0, 1, 1, 0.0]):
            with self.assertRaises(ValueError):
                enc.decode(bits)


if __name__ == "__main__":
    unittest.main()
~~~

## test_routes.py

~~~python
"""Round trips, independent enumeration and optional Engine integration."""
from collections import Counter
from itertools import combinations, permutations, product
import unittest

import routes
from test_color import extensions, satisfied

CASES = [
    (dict(kind="cnf",n=3,clauses=[[1,2,3],[-1,2]]), [1,1,0]),
    (dict(kind="cnf",n=1,clauses=[[1,-1,1,1,-1,1]]), [0]),
    (dict(kind="boolean",n=2,constraints=[["pb",[2,1],[1,-2],">=",2]]), [1,0]),
    (dict(kind="circuit",n=2,gates=[["xor",1,2]],outputs=[3]), [0,1]),
    (dict(kind="parity",n=3,rows=[[[1,-2,3],1]]), [1,1,0]),
    (dict(kind="cardinality",n=4,op="<=",bound=2), [0,1,0,1]),
    (dict(kind="subset_sum",weights=[4,2,3],target=5), [0,1,1]),
    (dict(kind="exact_cover",n=2,sets=[[0,1],[0],[1]]), [1,0,0]),
    (dict(kind="set_cover",n=2,sets=[[0,1],[0],[1]],k=1), [1,0,0]),
    (dict(kind="set_packing",n=2,sets=[[0,1],[0],[1]],k=2), [0,1,1]),
    (dict(kind="graphs",task="catalyst",vertices=3,edges=[[0,1],[1,2]],budget=3), [0,1,0]),
    (dict(kind="graphs",domains=[2],constraints=[dict(scope=[0],allowed=[[1]])]), [1]),
    (dict(kind="list_coloring",lists=[[5,6],[5]],edges=[[0,1]]), [6,5]),
    (dict(kind="scheduling",slots=[[4,6],[7]],before=[[0,1]]), [6,7]),
    (dict(kind="homomorphism",n=2,edges=[[0,1]],target_n=2,target_edges=[[1,0]]), [0,1]),
    (dict(kind="csp",domains=[[1,2],[2]],constraints=[dict(op="ne",scope=[0,1])]), [1,2]),
]


class Tests(unittest.TestCase):
    def test_composition(self):
        for p, witness in CASES:
            self.assertTrue(routes.verify(p, routes.solve(p)))
            self.assertTrue(routes.solve(p)["answer"])
            for target, quote in routes.plan(p).items():
                r = routes.compile_problem(p, target, quote["records"])
                self.assertEqual(tuple(witness), r.decode(r.encode(witness)))
                with self.assertRaises(ValueError):
                    r.decode([])
                q = r.instance
                if "edges" in q:
                    self.assertEqual(q["n"], quote["size"]["vertices"])
                    self.assertEqual(len(q["edges"]), len(set(q["edges"])))
                    self.assertTrue(all(0 <= a < b < q["n"] for a,b in q["edges"]))
                    self.assertLessEqual(len(q["edges"]), quote["size"]["edges"])
                    if target in ("independent_set","vertex_cover"):
                        self.assertEqual(len(q["edges"]), quote["size"]["edges"])
                        self.assertLessEqual(max(Counter(i for e in q["edges"] for i in e).values()),5)
                elif "clauses" in q:
                    self.assertEqual(quote["records"], q["n"]+sum(len(c)+1 for c in q["clauses"]))
                    if target == "3sat":
                        self.assertTrue(all(len(c)<=3 for c in q["clauses"]))

    def test_counted_colors(self):
        for k in range(5):
            for row in product((1,-1,2,-2), repeat=k):
                p = dict(kind="cnf",n=2,clauses=[row])
                r = routes.compile_problem(p, "3color_count")
                graph = r.instance["n"], r.instance["edges"]
                for bits in product((False,True), repeat=2):
                    actual = list(extensions(graph,bits))
                    self.assertEqual(len(actual), int(satisfied([row],bits)))
                    if actual:
                        self.assertEqual(actual[0], r.encode(bits))
                        for perm in permutations(range(3)):
                            self.assertEqual(r.decode(tuple(perm[c] for c in actual[0])), bits)

    def test_packings(self):
        for n, rows in [(0,[]),(0,[[]]),(1,[[1,1]]),(1,[[1,-1]]),
                        (1,[[1],[-1]]),(2,[[1,-2]]),(2,[]),(1,[[-1,1,1]])]:
            p = dict(kind="cnf", n=n, clauses=rows)
            r = routes.compile_problem(p,"independent_set")
            q = r.instance
            seen = []
            for selected in combinations(range(q["n"]),q["k"]):
                if all(a not in selected or b not in selected for a,b in q["edges"]):
                    seen.append(r.decode(selected))
            expected = [b for b in product((False,True),repeat=n) if satisfied(rows,b)]
            self.assertCountEqual(seen, expected)

    def test_direct(self):
        p = dict(kind="list_coloring", lists=[[0,2],[0,1]], edges=[[0,1],[1,0]])
        self.assertEqual(routes.plan(p)["3color_count"]["records"],11)
        r = routes.compile_problem(p,"3color")
        self.assertEqual(next(routes.dimacs(r.instance)), "p edge 5 6")
        self.assertEqual(r.decode((2,0,1,1,2)),(2,0))
        self.assertEqual(r.encode((2,0)),(0,1,2,2,0))
        with self.assertRaises(ValueError):
            r.encode((1,0))
        loop = dict(p,edges=[[0,0]])
        self.assertEqual(len(routes.compile_problem(loop,"3color").instance["edges"]),6)
        self.assertFalse(routes.solve(loop)["answer"])
        self.assertEqual(list(routes.dimacs(routes.compile_problem(CASES[0][0]).instance)),
                         ["p cnf 3 2","1 2 3 0","-1 2 0"])

    def test_limits(self):
        p = CASES[0][0]
        prices = {"3color":[0,1],"3color_count":[0,1],"sat":[100,1]}
        self.assertEqual(routes.choose(p,prices)["target"],"3color")
        self.assertEqual(routes.choose(p,prices,preserve_count=True)["target"],"3color_count")
        self.assertEqual(routes.choose(p,prices,limit=10)["target"],"sat")
        with self.assertRaises(ValueError):
            routes.choose(p,prices,limit=9)
        with self.assertRaises(ValueError):
            routes.compile_problem(dict(kind="cardinality",n=10**20,op="=",bound=4),"3color",100)
        for p in [dict(kind="cnf",n=0,clauses=[[]]),
                  dict(CASES[10][0],inverted=[0,2]), dict(CASES[8][0], k=0),
                  dict(CASES[9][0], k=3),dict(CASES[7][0],sets=[[1]])]:
            self.assertTrue(routes.verify(p,dict(answer=False,witness=None)))
            self.assertFalse(routes.verify(p,dict(answer=True,witness=[])))
        self.assertFalse(routes.verify(CASES[0][0],dict(answer=False,witness=None)))


if __name__ == "__main__":
    unittest.main()
~~~

## test_solvers.py

~~~python
from itertools import product
import unittest

from solvers import eliminate, linear_system, sat


def words(limit):
    return [row for k in range(limit + 1) for row in product((-2, -1, 1, 2), repeat=k)]


class SolverTests(unittest.TestCase):
    def check_result(self, result, n, predicate):
        expected = [xs for xs in product((False, True), repeat=n) if predicate(xs)]
        if expected:
            self.assertIn(result, expected)
            self.assertTrue(all(type(x) is bool for x in result))
        else:
            self.assertIsNone(result)

    def check_cnf(self, n, rows):
        self.check_result(sat((n, rows)), n, lambda xs: all(
            any(xs[abs(x)-1] == (x > 0) for x in row) for row in rows
        ))

    def test_pairs(self):
        for rows in product(words(3), repeat=2):
            self.check_cnf(2, rows)
        self.assertEqual(sat((0, ())), ())
        self.assertIsNone(sat((0, ((),))))

    def test_all_subsets(self):
        for n in (2, 3):
            clauses = list(product(*[(i, -i) for i in range(1, n + 1)]))
            for selected in product((True, False), repeat=len(clauses)):
                rows = [row for row, keep in zip(clauses, selected) if keep]
                self.check_cnf(n, rows)

    def test_long_chain(self):
        n = 5000
        rows = [(1,)] + [(-i, i + 1) for i in range(1, n)]
        self.assertEqual(sat((n, rows)), (True,) * n)
        self.assertIsNone(sat((n, rows + [(-n,)])))

    def test_parity_pairs(self):
        for rows in product(product(words(2), (0, 1)), repeat=2):
            system = linear_system({"kind": "parity", "n": 2, "rows": rows})
            self.check_result(eliminate(system), 2, lambda xs: all(
                sum(xs[abs(x)-1] == (x > 0) for x in row) % 2 == rhs
                for row, rhs in rows
            ))

    def test_parity_columns(self):
        p = {"kind": "parity", "n": 83, "rows": [
            [[83, -1, 2, -2], 1], [[-1, -1], 0], [[1], 0]
        ]}
        system = linear_system(p)
        self.assertEqual(system, (83, (((0, 82), 1), ((), 0), ((0,), 0))))
        self.assertEqual(eliminate(system), (False,) * 82 + (True,))
        self.assertEqual(eliminate((0, ())), ())
        self.assertIsNone(eliminate((0, (((), 1),))))


if __name__ == "__main__":
    unittest.main()
~~~

## check_engine.py

~~~python
"""Optional regression suite. Run with EngineArithmetic on the module path."""
import unittest

import engine
import graph_count
import route_engine
from test_routes import CASES


class EngineTests(unittest.TestCase):
    def test_portfolio(self):
        self.assertIs(engine.MODULES["graphs"], engine.graphs)
        for p, _ in CASES:
            q = dict(kind="reduction", problem=p, limit=10000)
            top = dict(kind="portfolio", atoms={"a":q,"b":q}, goal=["and","a","b"])
            result = engine.solve(top)
            self.assertTrue(result["answer"] and engine.verify(top,result))
            self.assertEqual(result["paid"],1)
            next(iter(result["evidence"].values()))["witness"] = []
            self.assertFalse(engine.verify(top,result))
            self.assertFalse(route_engine.recognizes(dict(q,limit=0)))
        self.assertEqual(engine.rate(CASES[0][0],0)["rating"],"over_budget")
        self.assertFalse(engine.solve(dict(kind="cnf",n=1,clauses=[[1],[-1]]))["answer"])

    def test_counts(self):
        for p, count in [(CASES[0][0],5),(CASES[7][0],2),
                         (dict(kind="cnf", n=0,clauses=[[]]),0),
                         (dict(kind="cnf", n=0,clauses=[]),1),
                         (dict(kind="cnf", n=1,clauses=[[1],[-1]]),0),
                         (dict(kind="cnf", n=2,clauses=[[1,1,-1,-2]]),4)]:
            quotes = graph_count.costs(p,1000)
            for name in (*graph_count.TARGETS, None):
                r = graph_count.count(p,1000,500000,name)
                self.assertEqual(r["count"], count)
                self.assertEqual(r["evidence"]["work"],quotes[r["target"]])
                if name is None:
                    self.assertEqual(r["evidence"]["work"],min(quotes.values()))
                self.assertTrue(graph_count.verify(p,r,1000,500000))
                r["count"] += 1
                self.assertFalse(graph_count.verify(p,r,1000,500000))
        with self.assertRaises(ValueError):
            graph_count.count(CASES[0][0],1000,13)


if __name__ == "__main__":
    unittest.main()
~~~
