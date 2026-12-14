# Executable reference implementation

Use Python 3.11 or later. All modules use only the standard library. To extract the files, save this Markdown file as `Source.md` and run the following snippet from its directory. It creates new files and refuses to overwrite an existing file.

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf8")
for name in ["engine", "arithmetic", "geometry", "graphs", "strategies", "test_engine"]:
    body = text.split("## " + name + ".py\n\n~~~python\n", 1)[1].split("\n~~~\n", 1)[0]
    with open(name + ".py", "x", encoding="utf8", newline="\n") as out:
        out.write(body + "\n")
~~~

See the [overview](README.md) for the supported contracts, proof status and commands.

## engine.py

~~~python
"""Structural solvability and minimum worst-case observation cost."""
import argparse
import hashlib
import json
import sys
from functools import lru_cache
from itertools import combinations
from pathlib import Path

import arithmetic
import geometry
import graphs
import strategies

MODULES = dict(arithmetic=arithmetic, geometry=geometry, graphs=graphs,
               strategies=strategies)


def require(condition, message):
    if not condition:
        raise ValueError(message)


def canonical(x):
    return json.dumps(x, sort_keys=True, separators=(",", ":"), allow_nan=False)


def identity(p):
    return hashlib.sha256(canonical(p).encode()).hexdigest()


def truth(expr, lookup):
    if type(expr) is bool:
        return expr
    if type(expr) is str:
        return lookup[expr]
    require(type(expr) is list and expr, "invalid formula")
    op, *args = expr
    values = [truth(x, lookup) for x in args]
    if op == "and":
        return all(values)
    if op == "or":
        return any(values)
    if op == "not" and len(values) == 1:
        return not values[0]
    if op == "if" and len(values) == 3:
        return values[1] if values[0] else values[2]
    if op == "xor" and len(values) == 2:
        return values[0] != values[1]
    raise ValueError("unknown operator or arity")


def single(p):
    return {"kind": "portfolio", "atoms": {"test": p}, "goal": "test"}


def attributes(atom, mod):
    if mod is arithmetic:
        prefix, code = arithmetic._parse(atom)
        return {"law": "integer elimination", "variables": len(prefix),
                "alternations": sum(a[0] != b[0] for a,b in zip(prefix, prefix[1:])),
                "linear_atoms": sum(len(row) == 4 for row in code),
                "modular_atoms": sum(row[0] in ("mod", "nmod") for row in code)}
    if mod is graphs:
        task, dom, _, rules, _, _, borders, work = graphs._plan(atom)
        return {"law": "separator elimination", "task": task,
                "variables": len(dom), "relations": len(rules),
                "induced_width": max(map(len, borders), default=0),
                "bag_assignments": work}
    if mod is geometry:
        n, r, _, field = geometry._parse(atom)
        info = geometry._run(atom, True)
        return {"law": "symmetric pencil" if info is True else info["certificate"]["route"],
                "field": field, "matrix_side": n, "single_copy_threshold": r, "power": atom.get("power", 1),
                "uniform_over_positive_powers": True}
    return {"law": "finite views over integer plays", **strategies.bounds(atom)}


class Profile:
    """Finite outcome worlds. Equal normalized JSON means one shared question."""

    def __init__(self, problem):
        p = problem if problem.get("kind") == "portfolio" else single(problem)
        require(set(p) <= {"kind", "atoms", "costs", "goal", "accept"},
                "unexpected field")
        require(("goal" in p) != ("accept" in p), "choose goal or accept")
        self.decision = "goal" in p
        accept = ({"yes": p["goal"], "no": ["not", p["goal"]]}
                  if self.decision else p["accept"])
        require(isinstance(accept, dict) and accept and all(
            type(a) is str and a for a in accept), "need named answers")
        costs = p.get("costs", {})
        require(isinstance(p["atoms"], dict) and isinstance(costs, dict)
                and costs.keys() <= p["atoms"].keys(), "invalid names or costs")
        self.names, self.atoms, self.costs, self.alias = [], [], [], {}
        known = {}
        for name, atom in sorted(p["atoms"].items()):
            require(type(name) is str and name and type(atom) is dict
                    and type(atom.get("kind")) is str, "invalid atom")
            require(atom["kind"] != "portfolio", "flatten portfolio formulas")
            c = costs.get(name, 1)
            require(type(c) is int and c > 0, "expected positive question price")
            key = canonical(atom)
            if key not in known:
                known[key] = len(self.names)
                self.names.append(name)
                self.atoms.append(atom)
                self.costs.append(c)
            i = known[key]
            require(c == self.costs[i], "shared question has multiple prices")
            self.alias[name] = i
        self.n = len(self.names)
        require(self.n <= 12, "explicit planner supports up to 12 distinct questions")
        self.available, self.diagnostics = [], {}
        for i, atom in enumerate(self.atoms):
            mod = MODULES.get(atom["kind"])
            covered = bool(mod and mod.recognizes(atom))
            if covered:
                self.available.append(i)
            info = {"kind": atom["kind"], "covered": covered,
                    "price": self.costs[i]}
            if covered:
                info.update(attributes(atom, mod))
            self.diagnostics[self.names[i]] = info

        self.worlds = (1 << (1 << self.n)) - 1
        self.bits = [0] * self.n
        self.ok = {a: 0 for a in sorted(accept)}
        for w in range(1 << self.n):
            mask = 1 << w
            for i in range(self.n):
                if (w >> i) & 1:
                    self.bits[i] |= mask
            env = {a: bool((w >> i) & 1) for a, i in self.alias.items()}
            for a, f in accept.items():
                if truth(f, env):
                    self.ok[a] |= mask

    def common(self, worlds):
        return next((a for a, good in self.ok.items() if not worlds & ~good), None)

    def cell_failure(self, indices):
        """An empty intersection needs at most one rejecting world per output."""
        cells = [self.worlds]
        for i in indices:
            cells = [half for s in cells
                     for half in (s & ~self.bits[i], s & self.bits[i]) if half]
        for s in cells:
            if self.common(s) is None:
                block = {}
                for a, good in self.ok.items():
                    bad = s & ~good
                    w = (bad & -bad).bit_length() - 1
                    block[a] = {key: bool((w >> i) & 1)
                                for i, key in enumerate(self.names)}
                return block
        return None

    def minimal_extensions(self):
        hidden = sorted(set(range(self.n)) - set(self.available))
        found = []
        for k in range(1, len(hidden) + 1):
            for extra in combinations(hidden, k):
                if any(old.issubset(extra) for old in found):
                    continue
                if self.cell_failure(self.available + list(extra)) is None:
                    found.append(set(extra))
        return [[self.names[i] for i in sorted(S)] for S in found]

    def optimize(self):
        @lru_cache(None)
        def visit(s):
            answer = self.common(s)
            if answer is not None:
                return 0, {"return": answer}
            best, tree = None, None
            for i in self.available:
                t = s & self.bits[i]
                f = s ^ t
                if not f or not t:
                    continue
                left, l = visit(f)
                right, r = visit(t)
                price = self.costs[i] + max(left, right)
                if best is None or price < best:
                    best, tree = price, {"ask": self.names[i], "false": l, "true": r}
            require(best is not None, "coverage invariant failed")
            return best, tree
        return visit(self.worlds)

    def check_plan(self, tree, worlds):
        if set(tree) == {"return"}:
            require(not worlds & ~self.ok[tree["return"]], "invalid answer")
            return 0
        require(set(tree) == {"ask", "true", "false"}, "invalid node")
        i = self.alias[tree["ask"]]
        hi = worlds & self.bits[i]
        lo = worlds ^ hi
        require(i in self.available and hi and lo, "unavailable or redundant query")
        return self.costs[i] + max(self.check_plan(tree["false"], lo),
                                   self.check_plan(tree["true"], hi))

    def report(self, budget=None):
        require(budget is None or type(budget) is int and budget >= 0, "invalid budget")
        report = {"attributes": self.diagnostics,
                  "aliases": {k: self.names[i] for k, i in self.alias.items()}}
        block = self.cell_failure(self.available)
        if block is not None:
            fixes = self.minimal_extensions()
            return dict(report, rating="needs_coverage" if fixes else "incomplete_contract",
                        conflict=block, minimal_extensions=fixes)
        price, tree = self.optimize()
        require(self.check_plan(tree, self.worlds) == price, "plan replay failed")
        status = "guaranteed" if budget is None or price <= budget else "over_budget"
        return dict(report, rating=status, minimum_worst_cost=price, plan=tree)


def rate(problem, budget=None):
    return Profile(problem).report(budget)


def solve(problem, budget=None):
    p = Profile(problem)
    report = p.report(budget)
    if report["rating"] != "guaranteed":
        return report
    tree, path, paid = report["plan"], {}, 0
    while "ask" in tree:
        name = tree["ask"]
        i = p.alias[name]
        atom = p.atoms[i]
        mod = MODULES[atom["kind"]]
        result = mod.solve(atom)
        require(result is not None and type(result["answer"]) is bool and
                mod.verify(atom, result), "adapter did not deliver checked evidence")
        path[name] = result
        paid += p.costs[i]
        tree = tree["true" if result["answer"] else "false"]
    a = tree["return"]
    return {"rating": "checked", "problem_sha256": identity(problem),
            "answer": (a == "yes") if p.decision else a,
            "paid": paid, "evidence": path}


def verify(problem, result, budget=None):
    """Check the answer from the actual transcript without calling the optimizer."""
    try:
        p = Profile(problem)
        if set(result) != {"rating", "problem_sha256", "answer", "paid", "evidence"}:
            return False
        if result["rating"] != "checked" or result["problem_sha256"] != identity(problem):
            return False
        worlds, paid = p.worlds, 0
        for name, ev in result["evidence"].items():
            i = p.alias[name]
            if p.names[i] != name or type(ev["answer"]) is not bool:
                return False
            atom = p.atoms[i]
            if not MODULES[atom["kind"]].verify(atom, ev):
                return False
            worlds &= p.bits[i] if ev["answer"] else ~p.bits[i]
            paid += p.costs[i]
        a = result["answer"]
        if p.decision:
            if type(a) is not bool:
                return False
            a = "yes" if a else "no"
        return (type(result["paid"]) is int and paid == result["paid"] and
                (budget is None or type(budget) is int and paid <= budget) and
                worlds != 0 and not worlds & ~p.ok[a])
    except (KeyError, TypeError, ValueError, IndexError, AttributeError, ArithmeticError):
        return False



def probe(problem, budget=None):
    """Try to close a specific instance even without a uniform plan."""
    p = Profile(problem)
    require(budget is None or type(budget) is int and budget >= 0, "invalid budget")
    remaining, spent, path = p.worlds, 0, {}
    for i in sorted(range(p.n), key=lambda i: (p.costs[i], i)):
        if p.common(remaining) is not None:
            break
        if budget is not None and spent + p.costs[i] > budget:
            continue
        atom = p.atoms[i]
        mod = MODULES.get(atom["kind"])
        if mod is None:
            continue
        spent += p.costs[i]
        result = mod.solve(atom)
        if result is None:
            continue
        require(type(result["answer"]) is bool and mod.verify(atom, result),
                "invalid certificate")
        path[p.names[i]] = result
        remaining &= p.bits[i] if result["answer"] else ~p.bits[i]
    a = p.common(remaining)
    if a is None:
        return {"rating": "unresolved", "attempt_cost": spent}
    paid = sum(p.costs[p.alias[k]] for k in path)
    proof = {"rating": "checked", "problem_sha256": identity(problem),
             "answer": (a == "yes") if p.decision else a, "paid": paid, "evidence": path}
    return {"rating": "resolved", "attempt_cost": spent, "proof": proof}


def _unique(pairs):
    d = dict(pairs)
    require(len(pairs) == len(d), "duplicate JSON key")
    return d


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=["rate", "solve", "verify", "probe", "frontier"])
    parser.add_argument("problem", type=Path)
    parser.add_argument("proof", nargs="?", type=Path)
    parser.add_argument("--budget", type=int)
    args = parser.parse_args()
    def load(path):
        return json.loads(path.read_bytes(), object_pairs_hook=_unique)
    try:
        task = load(args.problem)
        if args.action == "verify":
            require(args.proof is not None, "supply a result file")
            data = load(args.proof)
            ok = verify(task, data.get("proof", data) if isinstance(data, dict) else data,
                        args.budget)
            print(json.dumps({"verified": ok}))
            return 0 if ok else 1
        require(args.proof is None, "unexpected result file")
        if args.action == "frontier":
            require(args.budget is None, "frontier is unbudgeted")
            result = strategies.information_frontier(task)
        else:
            action = {"rate": rate, "solve": solve, "probe": probe}[args.action]
            result = action(task, args.budget)
        print(json.dumps(result, indent=2, allow_nan=False))
        return 0
    except (OSError, ValueError, TypeError, KeyError, AttributeError, IndexError,
            ArithmeticError, RecursionError, MemoryError) as exc:
        print(json.dumps({"rating": "unassessed", "reason": str(exc)}))
        return 2


if __name__ == "__main__":
    sys.exit(main())
~~~

## arithmetic.py

~~~python
"""Quantified linear integer arithmetic with exact, replayable elimination.

The external language and the proof of the finite projection rules are in
Arithmetic.md. Only Python 3.9+ standard library modules are required.
"""
from hashlib import sha256
from itertools import combinations
from math import gcd, lcm
from fractions import Fraction

_TRUE, _FALSE = ((),), ()
_CMP = {"<", "<=", "=", "!=", ">", ">="}
_MOD = {"mod", "nmod"}


def _require(ok):
    if not ok:
        raise ValueError("invalid arithmetic syntax or certificate")


def _parse(problem):
    """Return prefix and a flat, fully checked postfix program."""
    _require(type(problem) is dict and set(problem) == {"kind", "prefix", "formula"})
    _require(type(problem["kind"]) is str and problem["kind"] == "arithmetic")
    prefix = problem["prefix"]
    _require(type(prefix) is list)
    names = {}
    for entry in prefix:
        _require(type(entry) is list and len(entry) == 2)
        q, name = entry
        _require(type(q) is str and q in ("exists", "forall"))
        _require(type(name) is str and name and name not in names)
        names[name] = len(names)
    todo = [(problem["formula"], False)]
    opened, code = set(), []
    while todo:
        node, closing = todo.pop()
        if closing:
            opened.remove(id(node))
            code.append((node[0], len(node) - 1))
        elif type(node) is bool:
            code.append(("constant", node))
        else:
            _require(type(node) is list and node and type(node[0]) is str)
            op = node[0]
            if op in ("and", "or", "not"):
                _require(id(node) not in opened and (op != "not" or len(node) == 2))
                opened.add(id(node))
                todo.append((node, True))
                todo.extend((part, False) for part in reversed(node[1:]))
                continue
            _require(op in _CMP | _MOD and len(node) == (4 if op in _MOD else 3))
            terms, b = node[1:3]
            _require(type(terms) is dict and type(b) is int)
            m = node[3] if op in _MOD else 0
            _require(type(m) is int and (op not in _MOD or m > 0))
            a = [0] * len(names)
            for key, value in terms.items():
                _require(type(key) is str and key in names and type(value) is int)
                a[names[key]] = value
            code.append((op, tuple(a), b, m))
    return prefix, code


def recognizes(problem):
    try:
        _parse(problem)
        return True
    except (ValueError, TypeError, KeyError, IndexError, RecursionError):
        return False


def _digest(rows):
    """Bounded-depth encoding, with no decimal conversion of large integers."""
    h = sha256()
    for row in rows:
        h.update(repr(row).encode("ascii", "backslashreplace"))
        h.update(b"\n")
    return h.hexdigest()


def _input_id(prefix, code):
    def rows():
        for q, var in prefix:
            yield q, ascii(var)
        for item in code:
            if len(item) == 2:
                yield item
            else:
                op, a, b, m = item
                yield op, tuple(map(hex, a)), hex(b), hex(m)
    return _digest(rows())


def _stage_id(dnf):
    return _digest(tuple((op, tuple(map(hex, a)), hex(b), hex(m))
                         for op, a, b, m in clause) for clause in dnf)


def _neg(a):
    return tuple(-v for v in a)


def _atom(op, a, b, m=0):
    """Normalized literal a dot x <= b, = b, or (not) congruent b mod m."""
    g = gcd(m, *a)
    if not g:
        return b >= 0 if op == "le" else b == 0
    if op != "le" and b % g:
        return op == "nmod"
    a, b, m = tuple(v // g for v in a), b // g, m // g
    if m:
        if m == 1:
            return op == "mod"
        a = tuple(v % m for v in a)
        b %= m
        a, b = min((a, b), (tuple(-v % m for v in a), -b % m))
    elif op == "eq" and a < _neg(a):
        a, b = _neg(a), -b
    return op, a, b, m


def _clause(items):
    constraints, bounds = set(), {}
    for literal in items:
        if literal is False:
            return None
        if literal is True:
            continue
        op, a, b, m = literal
        if op == "le":
            bounds[a] = min(bounds.get(a, b), b)
        else:
            if m and ("nmod" if op == "mod" else "mod", a, b, m) in constraints:
                return None
            constraints.add(literal)
    for a, b in bounds.items():
        other = bounds.get(_neg(a))
        if other is not None:
            if b + other < 0:
                return None
            if b + other == 0:
                constraints.add(_atom("eq", a, b))
                continue
        constraints.add(("le", a, b, 0))
    return tuple(sorted(constraints))


def _dnf(clauses):
    values = set()
    for clause in clauses:
        if clause == ():
            return _TRUE
        if clause is not None:
            values.add(clause)
    return tuple(sorted(values))


def _product(left, right):
    if not left or not right:
        return _FALSE
    return _dnf(_clause(x + y) for x in left for y in right)


def _single(op, a, b, m=0):
    return _dnf([_clause([_atom(op, a, b, m)])])


def _opposite(literal):
    op, a, b, m = literal
    if op == "le":
        return _single("le", _neg(a), -b - 1)
    if op == "eq":
        return _dnf(_single("le", a, b - 1) + _single("le", _neg(a), -b - 1))
    return _single("mod" if op == "nmod" else "nmod", a, b, m)


def _complement(dnf):
    out = _TRUE
    for clause in dnf:
        out = _product(out, _dnf(piece for atom in clause for piece in _opposite(atom)))
    return out


def _start(code, invert):
    # Mark polarity in a backwards pass. Only needed disjunctive forms are built.
    signs, todo = [], [invert]
    for item in reversed(code):
        sign = todo.pop()
        signs.append(sign)
        if item[0] in ("and", "or", "not"):
            todo.extend([sign ^ (item[0] == "not")] * item[1])
    stack = []
    for item, sign in zip(code, reversed(signs)):
        op = item[0]
        if op == "constant":
            stack.append(_TRUE if sign ^ item[1] else _FALSE)
        elif op == "not":
            pass
        elif op in ("and", "or"):
            count = item[1]
            pieces = [stack.pop() for _ in range(count)]
            if (op == "and") ^ sign:
                combined = _TRUE
                for piece in pieces:
                    combined = _product(combined, piece)
            else:
                combined = _dnf(c for piece in pieces for c in piece)
            stack.append(combined)
        else:
            op, a, b, m = item
            if op in (">", ">="):
                a, b = _neg(a), -b
            if op in ("<", ">"):
                b -= 1
            if op == "!=":
                sign = not sign
            kind = op if m else "eq" if op in ("=", "!=") else "le"
            stack.append(_opposite((kind, a, b, m)) if sign else _single(kind, a, b, m))
    return stack[0]


def _without(a, j):
    return a[:j] + (0,) + a[j+1:]


def _plan(c, j):
    indices = [i for i, (_, a, _, _) in enumerate(c) if a[j]]
    eqs = [i for i in indices if c[i][0] == "eq"]
    if not indices:
        return "skip", [], 1, 1
    if eqs:
        return "pivot", [min(eqs, key=lambda i: abs(c[i][1][j]))], 1, 1
    low = [i for i in indices if c[i][0] == "le" and c[i][1][j] < 0]
    high = [i for i in indices if c[i][0] == "le" and c[i][1][j] > 0]
    mods = [i for i in indices if c[i][3]]
    banned = sum(c[i][0] == "nmod" for i in mods)
    period = lcm(*(c[i][3] // gcd(c[i][3], c[i][1][j]) for i in mods))
    if not low or not high:
        if not banned:
            return "compatibility", mods, period, 1 + len(mods)*(len(mods)+1)//2
        choice = ("residues", mods, period, period)
    else:
        side = min((low, high), key=lambda rows: sum(abs(c[i][1][j]) for i in rows))
        choice = ("boundary", side, period, period*sum(abs(c[i][1][j]) for i in side))
        # A narrow strip can be enumerated even when the period is enormous.
        for i in low:
            for k in high:
                if c[k][1] == _neg(c[i][1]):
                    width = c[i][2] + c[k][2] + 1
                    if width < choice[3]:
                        choice = ("strip", [i, k], period, width)
    if (1 << banned) < choice[3] and all(not any(_without(c[i][1], j)) for i in indices):
        return "interval", indices, period, 1 << banned
    return choice


def _join(left, right):
    if left is None or right is None:
        return None
    x, m = left
    y, n = right
    g = gcd(m, n)
    if (y-x) % g:
        return None
    step = (y-x)//g * pow(m//g, -1, n//g) % (n//g)
    return x + m*step, m*(n//g)


def _count_interval(active, j, period):
    lo = hi = None
    base, forbidden = (0, 1), []
    for op, a, b, m in active:
        u = a[j]
        if not m:
            if u > 0:
                hi = b//u if hi is None else min(hi, b//u)
            else:
                lo = -((-b)//u) if lo is None else max(lo, -((-b)//u))
        else:
            # A primitive unary modular literal has invertible coefficient.
            pair = (b * pow(u, -1, m) % m, m)
            if op == "mod":
                base = _join(base, pair)
            else:
                forbidden.append(pair)
    if lo is None:
        lo = 0 if hi is None else hi - period + 1
    hi = lo + period - 1 if hi is None else min(hi, lo + period - 1)
    if hi < lo or base is None:
        return 0
    total = 0
    for size in range(len(forbidden)+1):
        for subset in combinations(forbidden, size):
            group = base
            for pair in subset:
                group = _join(group, pair)
            if group is not None:
                x, m = group
                total += (-1)**size * ((hi-x)//m - (lo-1-x)//m)
    return total


def _solve_clause(c, j, plan):
    mode, rows, period, cost = plan
    if mode == "skip":
        return [c], None
    fixed = [atom for atom in c if not atom[1][j]]
    active = [atom for atom in c if atom[1][j]]
    if mode == "interval":
        count = _count_interval(active, j, period)
        return ([tuple(fixed)] if count else []), hex(count)
    if mode == "compatibility":
        out = list(fixed)
        for i in rows:
            _, a, b, m = c[i]
            out.append(_atom("mod", _without(a, j), b, gcd(a[j], m)))
        for i, k in combinations(rows, 2):
            _, a, b, m = c[i]
            _, z, d, n = c[k]
            div = gcd(m*n, m*z[j], n*a[j])
            out.append(_atom("mod", tuple(z[j]*v-a[j]*w for v,w in zip(a,z)),
                             z[j]*b-a[j]*d, div))
        return [_clause(out)], None
    if mode == "residues":
        return [_clause(fixed + [_atom(op, _without(a,j), b-a[j]*r, m)
                                  for op,a,b,m in (c[i] for i in rows)])
                for r in range(period)], None
    out = []
    for i in rows[:1] if mode == "strip" else rows:
        _, a, b, _ = c[i]
        den, sign = abs(a[j]), (1 if a[j] > 0 else -1)
        linear = tuple(-sign*v for v in _without(a,j))
        for slack in range(cost if mode != "boundary" else den*period):
            const = sign*(b-slack)
            branch = fixed + [_atom("mod", linear, -const, den)]
            for op,z,d,n in active:
                v = tuple(den*r+z[j]*s for r,s in zip(_without(z,j),linear))
                branch.append(_atom(op, v, den*d-z[j]*const, den*n))
            out.append(_clause(branch))
    return out, None


def solve(problem):
    """Return a truth value and a compressed trace. No artificial variable box."""
    try:
        prefix, code = _parse(problem)
    except (ValueError, TypeError, KeyError, IndexError, RecursionError):
        return None
    inverted = bool(prefix) and prefix[-1][0] == "forall"
    dnf = _start(code, inverted)
    stages = []
    work = len(code)
    for j in reversed(range(len(prefix))):
        if (prefix[j][0] == "forall") != inverted:
            dnf = _complement(dnf)
            inverted = not inverted
        outputs, rules = [], []
        for clause in dnf:
            plan = _plan(clause,j)
            mode, rows, period, cost = plan
            branches, detail = _solve_clause(clause, j, plan)
            work += cost
            outputs.extend(branches)
            rules.append([mode, rows, hex(period), hex(cost), detail])
        dnf = _dnf(outputs)
        stages.append([rules, _stage_id(dnf)])
    _require(dnf in (_TRUE, _FALSE))
    return {"answer": bool(dnf) ^ inverted,
            "certificate": {"input": _input_id(prefix, code), "stages": stages},
            "work": work}


# The checker has its own Boolean compiler, interval counter and projection
# engine. It shares syntax checking and canonical literal/set arithmetic.
def _audit_formula(node, prefix, negated):
    flips = {"<":">=", "<=":">", ">":"<=", ">=":"<", "=":"!=", "!=":"=",
             "mod":"nmod", "nmod":"mod"}
    queue, results = [(node, negated, False)], []
    while queue:
        f, inv, reduce = queue.pop()
        if type(f) is bool:
            results.append(_TRUE if f != inv else _FALSE)
        elif reduce:
            out = _TRUE if (f[0] == "and") != inv else _FALSE
            for _ in f[1:]:
                part = results.pop()
                if (f[0] == "and") != inv:
                    out = _product(part,out)
                else:
                    out = _dnf(part+out)
            results.append(out)
        elif f[0] == "not":
            queue.append((f[1], not inv, False))
        elif f[0] in ("and","or"):
            queue.append((f,inv,True))
            # Reproduce the right-to-left fold. Joining adjacent opposite
            # inequalities into an equation can depend on grouping.
            queue.extend((sub,inv,False) for sub in reversed(f[1:]))
        else:
            rel = flips[f[0]] if inv else f[0]
            row = tuple(f[1].get(name,0) for _,name in prefix)
            rhs = f[2]
            if rel in _MOD:
                out = _single(rel,row,rhs,f[3])
            elif rel == "=":
                out = _single("eq",row,rhs)
            else:
                out = _FALSE
                if rel in ("<", "<=", "!="):
                    out += _single("le",row,rhs-int(rel!="<="))
                if rel in (">", ">=", "!="):
                    out += _single("le",_neg(row),-rhs-int(rel!=">="))
                out = _dnf(out)
            results.append(out)
    return results[0]


def _audit_count(c, j, period):
    # A signed collection of progressions, intersected one literal at a time.
    lower, upper = [], []
    weights = {(0,1): 1}
    for op,a,b,n in c:
        v = a[j]
        if not v:
            continue
        if op == "le":
            bound = Fraction(b,v)
            if v < 0:
                lower.append(bound.__ceil__())
            else:
                upper.append(bound.__floor__())
            continue
        next_weights = dict(weights) if op == "nmod" else {}
        for (x,d),w in weights.items():
            common = gcd(v*d,n)
            offset = b - v*x
            if offset % common:
                continue
            size = n // common
            k = (offset//common * pow(v*d//common, -1, size)) % size
            key = (x+d*k, d*size)
            next_weights[key] = next_weights.get(key,0) + (w if op=="mod" else -w)
        weights = {key:w for key,w in next_weights.items() if w}
    start = max(lower) if lower else min(upper)-period+1 if upper else 0
    stop = min(upper+[start+period-1])
    total = 0
    for (x,d),w in weights.items():
        first = start + (x-start)%d
        if first <= stop:
            total += w*(1 + (stop-first)//d)
    return total


def _audit_rule(c, j, rule):
    _require(type(rule) is list and len(rule)==5)
    mode, rows, tag, budget, detail = rule
    _require(type(mode) is str and type(rows) is list and all(type(i) is int for i in rows))
    _require(type(tag) is str and type(budget) is str)
    # Reject noncanonical, potentially expensive substitutions before replay.
    policy = _plan(c, j)
    _require((mode, rows, tag, budget) == (*policy[:2], hex(policy[2]), hex(policy[3])))
    _require(detail is None or (mode=="interval" and type(detail) is str))
    used = [i for i,(_,a,_,_) in enumerate(c) if a[j]]
    _require(all(i in used for i in rows))
    fixed = tuple(t for t in c if not t[1][j])
    low, high, tests, equal = [], [], [], []
    period = 1
    for i in used:
        op,a,b,m = c[i]
        if m:
            tests.append(i)
            period = lcm(period, m//gcd(a[j],m))
        elif op=="eq":
            equal.append(i)
        elif a[j]>0:
            high.append(i)
        else:
            low.append(i)
    if mode == "skip":
        _require(not used and rows == [] and tag == "0x1" and budget == "0x1")
        return [c],1
    _require(used)
    if mode == "pivot":
        _require(len(rows)==1 and rows[0] in equal and tag=="0x1")
        cost = 1
    else:
        _require(not equal and tag == hex(period))
        if mode == "compatibility":
            _require(rows==tests and (not low or not high))
            _require(all(c[i][0]=="mod" for i in tests))
            cost = 1 + len(rows)*(len(rows)+1)//2
        elif mode == "residues":
            _require(rows==tests and (not low or not high))
            cost = period
        elif mode == "interval":
            _require(rows==used and all(not any(_without(c[i][1],j)) for i in used))
            cost = 2**sum(c[i][0]=="nmod" for i in tests)
        elif mode == "boundary":
            _require(rows and (rows==low or rows==high))
            cost = sum(abs(c[i][1][j])*period for i in rows)
        else:
            _require(mode=="strip" and len(rows)==2 and rows[0] in low and rows[1] in high)
            p,q = (c[i] for i in rows)
            _require(p[1] == _neg(q[1]))
            cost = p[2]+q[2]+1
    _require(cost>0 and budget == hex(cost))
    if mode=="interval":
        count = _audit_count(c,j,period)
        _require(detail==hex(count))
        return ([fixed] if count else []), cost
    if mode=="compatibility":
        passed = list(fixed)
        for idx,i in enumerate(tests):
            _,a,b,m = c[i]
            ga = gcd(a[j],m)
            passed.append(_atom("mod",_without(a,j),b,ga))
            for k in tests[:idx]:
                _,v,d,n = c[k]
                gv = gcd(v[j],n)
                divisor = ga*gv*gcd(m//ga,n//gv)
                diff = tuple(a[j]*w-v[j]*u for u,w in zip(a,v))
                passed.append(_atom("mod",diff,a[j]*d-v[j]*b,divisor))
        return [_clause(passed)],cost
    if mode=="residues":
        outputs = []
        for residue in range(period):
            implications = list(fixed)
            for idx in tests:
                op,a,b,m = c[idx]
                implications.append(_atom(op,_without(a,j),b-a[j]*residue,m))
            outputs.append(_clause(implications))
        return outputs,cost

    # Project using integer cross-products with the tested boundary row.
    outputs = []
    for idx in rows if mode=="boundary" else rows[:1]:
        _,p,q,_ = c[idx]
        u = p[j]
        for offset in range(abs(u)*period if mode=="boundary" else cost):
            atoms = [_atom("mod",_without(p,j),q-offset,abs(u))]
            for op,a,b,m in c:
                if not a[j]:
                    atoms.append((op,a,b,m))
                    continue
                other = tuple(u*y - a[j]*x for x,y in zip(p,a))
                rhs = u*b - a[j]*(q-offset)
                if u < 0:
                    other, rhs = _neg(other), -rhs
                atoms.append(_atom(op,other,rhs,abs(u)*m))
            outputs.append(_clause(atoms))
    return outputs,cost


def verify(problem, result):
    """Replay the certificate with checked coverage and independent projections."""
    try:
        prefix, code = _parse(problem)
        _require(type(result) is dict and set(result)=={"answer","certificate","work"})
        _require(type(result["answer"]) is bool and type(result["work"]) is int)
        proof = result["certificate"]
        _require(type(proof) is dict and set(proof)=={"input","stages"})
        _require(type(proof["input"]) is str and proof["input"]==_input_id(prefix,code))
        stages = proof["stages"]
        _require(type(stages) is list and len(stages)==len(prefix))
        polarity = bool(prefix) and prefix[-1][0]=="forall"
        formula = _audit_formula(problem["formula"],prefix,polarity)
        units = len(code)
        for j, stage in zip(reversed(range(len(prefix))),stages):
            _require(type(stage) is list and len(stage)==2)
            negative = prefix[j][0]=="forall"
            if negative != polarity:
                formula = _complement(formula)
                polarity = negative
            rules, end_id = stage
            _require(type(rules) is list and len(rules)==len(formula))
            _require(type(end_id) is str)
            residual = []
            for clause, rule in zip(formula,rules):
                branch, amount = _audit_rule(clause,j,rule)
                units += amount
                residual.extend(branch)
            formula = _dnf(residual)
            _require(end_id==_stage_id(formula))
        _require(formula in (_TRUE,_FALSE))
        return (units == result["work"] and result["answer"] == ((formula==_TRUE) != polarity))
    except (ValueError, TypeError, IndexError, KeyError, RecursionError, ArithmeticError):
        return False


def _choose(clause):
    """A concrete integer in a satisfiable normalized one-variable clause."""
    if clause is None:
        return None
    eq = next((b for op,a,b,m in clause if op == "eq"), None)
    if eq is not None:
        # Normalization gives the primitive equation x = eq.
        return eq if all(_atom(op, (), b-a[0]*eq, m) is True
                         for op,a,b,m in clause) else None
    lo = next((-b for op,a,b,m in clause if op=="le" and a[0]<0), None)
    hi = next((b for op,a,b,m in clause if op=="le" and a[0]>0), None)
    modular = [row for row in clause if row[3]]
    period = lcm(*(row[3] for row in modular))
    if lo is None:
        lo = 0 if hi is None else hi-period+1
    hi = min(hi,lo+period-1) if hi is not None else lo+period-1
    if period <= (1 << sum(row[0]=="nmod" for row in modular)):
        return next((x for x in range(lo,hi+1) if
                     all((((a[0]*x-b) % m)==0) == (op=="mod")
                         for op,a,b,m in modular)),None)

    def count(start,stop):
        return _count_interval(modular+[("le",(-1,),-start,0),("le",(1,),stop,0)],0,period)
    if not count(lo,hi):
        return None
    while lo < hi:
        mid = (lo+hi)//2
        if count(lo,mid):
            hi = mid
        else:
            lo = mid+1
    return lo


def move(problem, history):
    """Return an integer winning next move or None if no such move exists.

    History assigns an initial segment of the quantified variables. Existential
    turns aim to make the matrix true, universal turns to make it false.
    A malformed or complete history raises ValueError.
    """
    prefix, code = _parse(problem)
    _require(type(history) is list and len(history)<len(prefix)
             and all(type(n) is int for n in history))
    index = len(history)
    inv = prefix[-1][0]=="forall"
    dnf = _start(code,inv)
    for j in reversed(range(index,len(prefix))):
        if (prefix[j][0]=="forall") != inv:
            dnf = _complement(dnf)
            inv = not inv
        if j == index:
            break
        dnf = _dnf(branch for c in dnf for branch in _solve_clause(c,j,_plan(c,j))[0])
    for c in dnf:
        unary = _clause(_atom(op,(a[index],),b-sum(u*v for u,v in zip(a,history)),m)
                        for op,a,b,m in c)
        value = _choose(unary)
        if value is not None:
            return value
    return None


def examples():
    """Representative sentences, including unbounded alternating quantifiers."""
    def sentence(prefix,formula):
        return {"kind":"arithmetic","prefix":prefix,"formula":formula}
    xy = [["forall","x"],["exists","y"]]
    return [
        (sentence(xy,["and",["<=",{"y":7,"x":-1},0],["<",{"x":1,"y":-7},7]]), True),
        (sentence(xy,["=",{"y":2,"x":-1},0]), False),
        (sentence([["exists","x"],["forall","y"]],[">=",{"x":1,"y":-1},0]), False),
        (sentence(xy,["and",["mod",{"y":1,"x":-1},0,12],
                            ["mod",{"y":1,"x":-1},6,18],[">",{"y":1,"x":-3},4]]), True),
        (sentence([["exists","n"]],["and",["mod",{"n":1},7,10**60+7],
                                          ["nmod",{"n":1},7,19],[">",{"n":1},10**100]]),True),
        (sentence([["exists","n"]],["and",["nmod",{"n":1},0,2],
                                          ["nmod",{"n":1},1,2]]),False),
        (sentence([],["not",["or"]]), True)
    ]
~~~

## geometry.py

~~~python
"""Exact threshold tests for independent symmetric slice spaces. See Geometry.md."""
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement as multisets
from math import comb, gcd

__all__ = ["solve", "recognizes", "verify", "examples"]


def _scalar(x):
    if type(x) not in (int, str):
        raise ValueError
    return Q(x)


def _echelon(rows):
    """Sparse row echelon basis with normalized leading coefficients."""
    E = {}
    for row in rows:
        p = dict(row)
        while p:
            k = min(p)
            a = p[k]
            if k not in E:
                E[k] = {j: Q(b, a) for j, b in p.items() if b}
                break
            for j, b in E[k].items():
                v = p.get(j, 0) - a*b
                if v:
                    p[j] = v
                else:
                    p.pop(j, None)
    return E


def _parse(problem):
    if not isinstance(problem, dict) or problem.get("kind") != "geometry":
        raise ValueError
    if set(problem) - {"kind", "slices", "field", "power"}:
        raise ValueError
    field = problem.get("field", "complex")
    power = problem.get("power", 1)
    if field not in ("real", "complex") or type(power) is not int or power < 1:
        raise ValueError
    S = problem["slices"]
    if not isinstance(S, list) or not S or not isinstance(S[0], list):
        raise ValueError
    n, r = len(S[0]), len(S)
    if not n or r > n*(n+1)//2:
        raise ValueError
    rows = []
    for M in S:
        if not isinstance(M, list) or len(M) != n or any(
                not isinstance(row, list) or len(row) != n for row in M):
            raise ValueError
        a = [[_scalar(x) for x in row] for row in M]
        if any(a[i][j] != a[j][i] for i, j in combinations(range(n), 2)):
            raise ValueError
        rows.append({(i,j): a[i][j] for i,j in multisets(range(n),2) if a[i][j]})
    if len(_echelon(rows)) != r:
        raise ValueError
    return n, r, rows, field


def _coordinates(rows):
    support = set().union(*rows)
    return len(support) == len(rows) and all(
        (i,i) in support and (j,j) in support for i,j in support)


def _minors(n, rows):
    cells = {}
    for s, M in enumerate(rows):
        for (i,j), v in M.items():
            cells.setdefault((i,j), []).append((s, v))
            if i != j:
                cells.setdefault((j,i), []).append((s, v))
    pairs = list(combinations(range(n), 2))
    for p, (i,j) in enumerate(pairs):
        for a,b in pairs[p:]:
            row = {}
            for k,l,sign in ((a,b,1),(b,a,-1)):
                for s,x in cells.get((i,k), ()):
                    for t,y in cells.get((j,l), ()):
                        h = (s,t) if s <= t else (t,s)
                        row[h] = row.get(h, 0) + sign*x*y
            yield {h: v for h,v in row.items() if v}


def _next(E, r):
    return _echelon({tuple(sorted(k+(i,))): v for k,v in p.items()}
                    for p in E.values() for i in range(r))


def _quotient(E, r):
    forms = list(multisets(range(r), 2))
    free = [k for k in forms if k not in E]
    d = len(free)
    coords = {k: [int(i == j) for i in range(d)] for j,k in enumerate(free)}
    for k in sorted(E, reverse=True):
        row = [0]*d
        for m,b in E[k].items():
            if m != k:
                _add(row, coords[m], -b)
        coords[k] = row
    return [[coords[min(i,j),max(i,j)] for j in range(r)] for i in range(r)]


def _add(a, b, c):
    if c:
        for i,x in enumerate(b):
            if x:
                a[i] += c*x


def _combination(v, rows):
    a = [0]*len(rows[0])
    for x,row in zip(v,rows):
        _add(a, row, x)
    return a


def _invert(rows):
    n = len(rows)
    a = [list(row)+[int(i==j) for j in range(n)] for i,row in enumerate(rows)]
    for k in range(n):
        p = next((i for i in range(k,n) if a[i][k]), None)
        if p is None:
            return None
        a[k], a[p] = a[p], a[k]
        a[k] = [Q(v,a[k][k]) if v else 0 for v in a[k]]
        for i in range(n):
            if i != k:
                _add(a[i],a[k],-a[i][k])
    return [row[n:] for row in a]


def _chart(B, h):
    # All coefficient vectors are rows. Invert multiplication by h.
    inv = _invert([_combination(h,row) for row in B])
    if inv is None:
        return None
    return [[_combination(b,inv) for b in row] for row in B]


def _mul(A, x, y):
    a = [0]*len(A)
    for i,v in enumerate(x):
        if v:
            _add(a, _combination(y,A[i]),v)
    return a


def _associative(A):
    # Clearing one common denominator preserves the associativity equations.
    scale = 1
    for M in A:
        for row in M:
            for a in row:
                scale = (scale // gcd(scale, a.denominator))*a.denominator
    A = [[[a.numerator*(scale//a.denominator) for a in row] for row in M] for M in A]
    r = len(A)
    for i,j in combinations(range(r),2):
        for k in range(r):
            if _combination(A[j][k], A[i]) != _combination(A[i][k], A[j]):
                return False
    return True


def _trace(A):
    t = [sum(row[j] for j,row in enumerate(M)) for M in A]
    return [[sum(a*b for a,b in zip(t,row) if a and b) for row in M] for M in A]


def _psd(B):
    a = [row[:] for row in B]
    for i in range(len(a)):
        p = a[i][i]
        if p < 0 or not p and any(a[i][i+1:]):
            return False
        if p:
            for j in range(i+1,len(a)):
                if a[j][i]:
                    _add(a[j],a[i],-Q(a[j][i],p))
    return True


def _kernel(B):
    n = len(B)
    E = _echelon({i:x for i,x in enumerate(row) if x} for row in B)
    for j in range(n):
        if j not in E:
            v = [0]*n
            v[j] = 1
            for i in sorted(E,reverse=True):
                v[i] = -sum(v[k]*x for k,x in E[i].items() if i != k and v[k])
            yield v


def _cyclic(A, h, g):
    v = h
    rows = []
    for _ in range(len(A)):
        rows.append({i:x for i,x in enumerate(v) if x})
        v = _mul(A,v,g)
    return len(_echelon(rows)) == len(A)


def _moment(r, t):
    return [t**i for i in range(r)]


def _result(route, yes, cost, exact=False, **data):
    return {"answer":yes,"work":cost,
            "certificate":{"route":route, "exact_at_threshold":exact, **data}}


def _shape(A, h, B):
    """Recognize a local algebra with a standard monomial basis."""
    n = len(A)
    if len(list(_kernel(B))) != n-1:
        return None
    gens = []
    for i in range(n):
        v = [int(j==i) for j in range(n)]
        _add(v, h, -Q(sum(B[i][j]*h[j] for j in range(n)), n))
        gens.append(v)
    # Keep a coordinate basis modulo the square of the maximal ideal.
    def row(v):
        return {i:x for i,x in enumerate(v) if x}
    basis = list(_echelon(row(_mul(A,x,y)) for x,y in multisets(gens,2)).values())
    selected = []
    for i,v in enumerate(gens):
        if len(_echelon(basis+[row(v)])) > len(basis):
            selected.append(i)
            basis.append(row(v))
    # Each nonzero product in sorted order must add a dimension.
    seen = [row(h)]
    todo = [(0,h)]
    while todo:
        j,v = todo.pop()
        for k in range(j,len(selected)):
            p = _mul(A,v,gens[selected[k]])
            if any(p):
                seen.append(row(p))
                if len(seen) > n or len(_echelon(seen)) < len(seen):
                    return None
                todo.append((k,p))
    return selected if len(seen) == n else None


def _algebra(A, h, field, work, planning):
    """At planning time stop at structural coverage, without trying generators."""
    if not _associative(A):
        return _result("nonassociative",False,work,chart=h)
    B = _trace(A)
    if field == "real" and not _psd(B):
        return _result("trace", False, work, chart=h)
    rad = list(_kernel(B))
    if all(not any(_mul(A,x,y)) for x,y in multisets(rad,2)):
        return _result("square_zero",True,work,not rad,chart=h)
    shape = _shape(A,h,B)
    if shape is not None:
        return _result("monomial",True,work,False,chart=h,generators=shape)
    r = len(A)
    # Try the individual coordinates, then a finite moment curve.
    for i in range(r+1+(r-1)*(comb(r,2)+r)):
        g = ([int(j==i) for j in range(r)] if i < r else _moment(r,i-r+1))
        if _cyclic(A,h,g):
            return _result("cyclic",True,work,False,chart=h,generator=g)
    return None


def _run(problem, planning):
    n,r,rows,field = _parse(problem)
    if _coordinates(rows):
        return _result("coordinates",True,n*n*r,True)
    if planning and r <= 2:
        return True
    # Units of work are source entries and generated coefficient rows.
    w = n*n*r
    p = comb(n,2)
    w += p*(p+1)//2
    E = _echelon(_minors(n,rows))
    s = comb(r+1,2)-len(E)
    if s < r:
        return _result("deficit",False,w,degree=2,dimension=s)
    if s == r:
        B = _quotient(E,r)
        for t in range(1+r*(r-1)):
            h = _moment(r,t)
            A = _chart(B,h)
            if A is not None:
                ans = _algebra(A,h,field,w,planning)
                if ans is not None or planning:
                    return ans
                break
    if planning:
        return None
    for j in range(3,7):
        count = comb(r+j-1,j)
        if count > 600:
            break
        w += len(E)*r
        E = _next(E,r)
        s = count-len(E)
        if s < r:
            return _result("deficit",False,w,degree=j,dimension=s)
    return None


def recognizes(problem_dict):
    """Guaranteed coverage. False allows further optional searches."""
    try:
        return _run(problem_dict,True) is not None
    except (KeyError,TypeError,ValueError,ZeroDivisionError):
        return False


def solve(problem_dict):
    """Return a certificate at every positive grouped power, or None."""
    try:
        return _run(problem_dict,False)
    except (KeyError,TypeError,ValueError,ZeroDivisionError):
        return None

def _check(problem, result):
    """Check one submitted witness directly, without a chart or generator search."""
    if type(result) is not dict or set(result) != {"work","certificate","answer"}:
        return False
    if type(result["answer"]) is not bool or type(result["work"]) is not int:
        return False
    c = result["certificate"]
    if type(c) is not dict or type(c["exact_at_threshold"]) is not bool:
        return False
    tag = c["route"]
    n,r,rows,field = _parse(problem)
    w = n*n*r
    if tag == "coordinates":
        return _coordinates(rows) and result == _result(tag,True,w,True)
    p = comb(n,2)
    w += p*(p+1)//2
    E = _echelon(_minors(n,rows))
    if tag == "deficit":
        j = c["degree"]
        if type(j) is not int or not 2 <= j <= 6 or type(c["dimension"]) is not int:
            return False
        for _ in range(3,j+1):
            w += len(E)*r
            E = _next(E,r)
        s = comb(r+j-1,j)-len(E)
        return s < r and result == _result(tag,False,w,degree=j,dimension=s)
    if comb(r+1,2)-len(E) != r:
        return False
    h = c["chart"]
    if type(h) is not list or len(h) != r or any(type(x) is not int for x in h):
        return False
    A = _chart(_quotient(E,r),h)
    if A is None:
        return False
    if not _associative(A):
        return result == _result("nonassociative",False,w,chart=h)
    B = _trace(A)
    if field == "real" and not _psd(B):
        return result == _result("trace",False,w,chart=h)
    rad = list(_kernel(B))
    data = {"chart":h}
    if tag == "square_zero":
        if any(any(_mul(A,x,y)) for x,y in multisets(rad,2)):
            return False
    elif tag == "cyclic":
        g = c["generator"]
        if type(g) is not list or len(g) != r or any(type(x) is not int for x in g):
            return False
        if not _cyclic(A,h,g):
            return False
        data["generator"] = g
    elif tag == "monomial":
        chosen = c["generators"]
        if type(chosen) is not list or any(type(x) is not int for x in chosen):
            return False
        if _shape(A,h,B) != chosen:
            return False
        data["generators"] = chosen
    else:
        return False
    return result == _result(tag,True,w,not rad,**data)


def verify(problem_dict, result_dict):
    try:
        return _check(problem_dict,result_dict)
    except (KeyError,TypeError,ValueError,ZeroDivisionError,IndexError,OverflowError):
        return False


def _staircase(words):
    return [[[int(tuple(a+b for a,b in zip(x,y)) == z)
              for x in words] for y in words] for z in words]


def examples():
    """Inputs are dense arrays of slices. Answers concern border rank."""
    def case(S, yes, **kw):
        return (dict(kind="geometry",slices=S,**kw),yes)
    pencil = [[[1,0],[0,-1]],[[0,1],[1,0]]]
    tangent = _staircase([(0,),(1,)])
    return [
        case([[[1,0],[0,1]]],False),
        case(tangent,True,field="real",power=7),
        case(pencil,False,field="real"),
        case(pencil,True,field="complex"),
        case(_staircase([(i,) for i in range(4)]),True),
        case(_staircase([(0,0),(1,0),(0,1),(1,1)]),True,field="real"),
        case([[[1,0,0],[0,1,0],[0,0,0]],[[0,0,0],[0,1,0],[0,0,1]]],False),
        case([[[1,0],[0,0]],[[0,1],[1,0]],[[0,0],[0,1]]],True)
    ]
~~~

## graphs.py

~~~python
"""Finite-domain elimination with checkable minima and multiplicities.

See Graphs.md for the input format, the work unit, and the catalyst theorem.
"""

from itertools import product
from math import prod


def _require(ok):
    if not ok:
        raise ValueError("Invalid graph or certificate")


def _nat(v):
    return type(v) is int and v >= 0


def _indices(seq, n):
    _require(type(seq) is list and all(_nat(i) and i < n for i in seq))
    _require(len(set(seq)) == len(seq))
    return tuple(seq)


def _parse(p):
    _require(type(p) is dict and p.get("kind") == "graphs")
    task = p.get("task", "csp")
    common = {"kind", "task", "order", "budget"}
    budget = p.get("budget")
    _require("budget" not in p or _nat(budget))
    rules = []
    if task == "catalyst":
        _require(set(p) <= common | {"vertices", "edges", "inverted"})
        n = p["vertices"]
        _require(_nat(n) and budget is not None and budget > 0)
        _require(type(p["edges"]) is list)
        available = set(_indices(p["inverted"], n)) if "inverted" in p else range(n)
        dom = tuple(2 if i in available else 1 for i in range(n))
        for edge in p["edges"]:
            scope = _indices(edge, n)
            _require(scope)
            rules.append((scope, None))
        costs = None
    else:
        _require(task == "csp" and set(p) <= common | {"domains", "constraints", "costs"})
        _require(type(p["domains"]) is list)
        dom = tuple(p["domains"])
        n = len(dom)
        _require(all(_nat(d) and d for d in dom))
        costs = p.get("costs")
        if "costs" in p:
            _require(type(costs) is list and len(costs) == n)
            for d, row in zip(dom, costs):
                _require(type(row) is list and len(row) == d and all(map(_nat, row)))
        _require(type(p["constraints"]) is list)
        for spec in p["constraints"]:
            _require(type(spec) is dict and set(spec) == {"scope", "allowed"})
            scope = _indices(spec["scope"], n)
            _require(type(spec["allowed"]) is list)
            allowed = set()
            for row in spec["allowed"]:
                _require(type(row) is list and len(row) == len(scope))
                _require(all(_nat(a) and a < dom[i] for a, i in zip(row, scope)))
                allowed.add(tuple(row))
            rules.append((scope, allowed))
    given = _indices(p["order"], n) if "order" in p else None
    _require(given is None or len(given) == n)
    return task, dom, costs, rules, budget, given


def _plan(p):
    task, dom, costs, rules, budget, given = _parse(p)
    adj = {i: set() for i in range(len(dom))}
    for scope, _ in rules:
        for i in scope:
            adj[i].update(scope)
            adj[i].discard(i)
    order, borders = [], []
    work = 0
    while adj:
        if given is None:
            v = min(adj, key=lambda i: (dom[i] * prod(dom[j] for j in adj[i]), i))
        else:
            v = given[len(order)]
        border = adj.pop(v)
        order.append(v)
        borders.append(tuple(sorted(border)))
        work += dom[v] * prod(dom[j] for j in border)
        for j in border:
            adj[j].update(border)
            adj[j].difference_update((j, v))
    return task, dom, costs, rules, budget, order, borders, work


def bound(problem):
    """Exact number of bag assignments evaluated before any pruning."""
    try:
        return _plan(problem)[-1]
    except (ValueError, TypeError, KeyError, OverflowError):
        return None


def recognizes(problem):
    return bound(problem) is not None


def _tuples(dom, scope):
    for code in range(prod(dom[i] for i in scope)):
        values = []
        for i in reversed(scope):
            code, digit = divmod(code, dom[i])
            values.append(digit)
        yield tuple(reversed(values))


def solve(problem):
    try:
        task, dom, costs, rules, budget, order, borders, total = _plan(problem)
    except (ValueError, TypeError, KeyError, OverflowError):
        return None
    n = len(dom)
    pos = {v: k for k, v in enumerate(order)}
    original = [[] for _ in range(n + 1)]
    children = [[] for _ in range(n + 1)]
    for scope, allowed in rules:
        original[min((pos[v] for v in scope), default=n)].append((scope, allowed))
    tables, choices = [], []
    spent = 0
    for k, (v, sep) in enumerate(zip(order, borders)):
        table, pick = {}, {}
        for key in _tuples(dom, sep):
            values = dict(zip(sep, key))
            best, count = None, 0
            for a in range(dom[v]):
                spent += 1
                values[v] = a
                cost = a if task == "catalyst" else (costs[v][a] if costs else 0)
                weight = 1
                for scope, allowed in original[k]:
                    t = tuple(values[i] for i in scope)
                    if not (any(t) if allowed is None else t in allowed):
                        weight = 0
                        break
                if not weight:
                    continue
                for j in children[k]:
                    low, num = tables[j][tuple(values[i] for i in borders[j])]
                    if not num:
                        weight = 0
                        break
                    cost += low
                    weight *= num
                if weight and (best is None or cost < best):
                    best, count = cost, weight
                    pick[key] = a
                elif weight and cost == best:
                    count += weight
            table[key] = [best, count]
        tables.append(table)
        choices.append(pick)
        children[min((pos[i] for i in sep), default=n)].append(k)

    low, count = 0, 1
    for k in children[n]:
        c, t = tables[k][()]
        low += c or 0
        count *= t
    if any(() not in allowed for _, allowed in original[n]):
        count = 0
    witness = None
    if count:
        witness = [0] * n
        for k in reversed(range(n)):
            witness[order[k]] = choices[k][tuple(witness[i] for i in borders[k])]
    optimum = None if not count else ((1 << low) if task == "catalyst" else low)
    cert = {"order": order, "tables": [list(t.values()) for t in tables],
            "optimum": optimum, "count": count, "witness": witness}
    if spent != total:
        raise ArithmeticError("Enumeration disagrees with the plan")
    return {"answer": optimum is not None and (budget is None or optimum <= budget),
            "certificate": cert, "work": spent}


def _check(p, result):
    # Scope elimination here uses a list of live relations, independently of
    # the solver's parent links and border construction.
    task, dom, costs, rules, budget, requested = _parse(p)
    n = len(dom)
    _require(type(result) is dict and set(result) == {"answer", "certificate", "work"})
    _require(type(result["answer"]) is bool and _nat(result["work"]))
    cert = result["certificate"]
    _require(type(cert) is dict and set(cert) ==
             {"order", "tables", "optimum", "count", "witness"})
    order = _indices(cert["order"], n)
    _require(len(order) == n and (requested is None or order == requested))
    _require(type(cert["tables"]) is list and len(cert["tables"]) == n)
    live = [(scope, "hard", allowed) for scope, allowed in rules]
    remaining = set(range(n))
    spent = 0
    for v, table in zip(order, cert["tables"]):
        if requested is None:
            around = {i: {i} for i in remaining}
            for scope, _, _ in live:
                for i in scope:
                    around[i].update(scope)
            _require(v == min(remaining, key=lambda i: (prod(dom[j] for j in around[i]), i)))
        remaining.remove(v)
        bucket = [rel for rel in live if v in rel[0]]
        live = [rel for rel in live if v not in rel[0]]
        sep = sorted({i for scope, _, _ in bucket for i in scope if i != v})
        rows = prod(dom[i] for i in sep)
        spent += dom[v] * rows
        _require(spent <= result["work"] and type(table) is list and len(table) == rows)
        for key, pair in zip(product(*(range(dom[i]) for i in sep)), table):
            _require(type(pair) is list and len(pair) == 2)
            target, multiplicity = pair
            _require((target is None or _nat(target)) and _nat(multiplicity))
            # A row has to certify a lower bound on *each* feasible alternative
            # and account exactly for the mass attaining that bound.
            mass = 0
            values = dict(zip(sep, key))
            for a in range(dom[v]):
                values[v] = a
                score = a if task == "catalyst" else (costs[v][a] if costs else 0)
                ways = 1
                for scope, typ, entries in bucket:
                    if typ == "hard":
                        if entries is None:
                            legal = sum(values[i] for i in scope) >= 1
                        else:
                            legal = tuple(values[i] for i in scope) in entries
                        if not legal:
                            ways = 0
                            break
                    else:
                        index = 0
                        for i in scope:
                            index = index * dom[i] + values[i]
                        term, how_many = entries[index]
                        if not how_many:
                            ways = 0
                            break
                        score += term
                        ways *= how_many
                if ways:
                    _require(target is not None and target <= score)
                    if target == score:
                        mass += ways
            _require(mass == multiplicity and (target is None) == (mass == 0))
        live.append((sep, "message", table))

    _require(spent == result["work"] and _nat(cert["count"]))
    value, count = 0, 1
    for scope, typ, entries in live:
        _require(not scope)
        if typ == "hard":
            count *= int(() in entries)
        else:
            val, num = entries[0]
            value += val or 0
            count *= num
    _require(count == cert["count"])
    witness = cert["witness"]
    optimum = cert["optimum"]
    if not count:
        return witness is None and optimum is None and result["answer"] is False
    _require(_nat(optimum) and optimum == ((1 << value) if task == "catalyst" else value))
    _require(type(witness) is list and len(witness) == n)
    _require(all(_nat(a) and a < d for a, d in zip(witness, dom)))
    if task == "catalyst":
        _require(sum(witness) == value)
        _require(all(any(witness[i] for i in edge) for edge in p["edges"]))
    else:
        _require(sum(costs[i][a] if costs else 0 for i, a in enumerate(witness)) == value)
        for rule in p["constraints"]:
            _require([witness[i] for i in rule["scope"]] in rule["allowed"])
    return result["answer"] == (budget is None or optimum <= budget)


def verify(problem, result):
    """Check every local inequality and attainment count, then the witness."""
    try:
        return _check(problem, result)
    except (ValueError, TypeError, KeyError, IndexError, OverflowError):
        return False


def examples():
    star = {"kind": "graphs", "task": "catalyst", "vertices": 5,
            "edges": [[0, i] for i in range(1, 5)], "budget": 2}
    return [
        (star, True),
        ({**star, "inverted": [1, 2, 3, 4]}, False),
        ({**star, "inverted": [1, 2]}, False),
        ({"kind": "graphs", "task": "catalyst", "vertices": 5,
          "edges": [[0, 1, 2], [2, 3, 4]], "budget": 2}, True),
        ({"kind": "graphs", "domains": [2, 3, 2],
          "constraints": [{"scope": [0, 1], "allowed": [[0, 1], [1, 2]]},
                          {"scope": [1, 2], "allowed": [[1, 1], [2, 0]]}],
          "costs": [[0, 2], [0, 0, 0], [1, 0]], "budget": 1}, True),
        ({"kind": "graphs", "domains": [2] * 3,
          "constraints": [{"scope": [i, (i + 1) % 3], "allowed": [[0, 1], [1, 0]]}
                          for i in range(3)]}, False),
    ]
~~~

## strategies.py

~~~python
"""Uniform strategies under partial observations of an unbounded integer play."""
from itertools import product
from math import prod
import arithmetic
import graphs


def _need(ok):
    if not ok:
        raise ValueError("Invalid strategy problem or transcript")


def _sentence(p, formula):
    return {"kind": "arithmetic", "prefix": [["exists", v] for v in p["variables"]],
            "formula": formula}


def _layout(p):
    _need(type(p) is dict and set(p) == {
        "kind", "variables", "legal", "signals", "players", "rules"})
    _need(p["kind"] == "strategies" and all(type(p[k]) is list for k in
          ["variables", "signals", "players", "rules"]))
    _need(arithmetic.recognizes(_sentence(p, p["legal"])))
    for signal in p["signals"]:
        _need(arithmetic.recognizes(_sentence(p, signal)))
    dom, offset = [], []
    players = p["players"]
    for player in players:
        _need(type(player) is dict and set(player) == {"sees", "actions"})
        d, sees = player["actions"], player["sees"]
        _need(type(d) is int and d > 0 and type(sees) is list)
        _need(all(type(i) is int and 0 <= i < len(p["signals"]) for i in sees))
        _need(len(set(sees)) == len(sees))
        offset.append(len(dom))
        dom.extend([d] * (1 << len(sees)))
    tests, scopes = 0, []
    for rule in p["rules"]:
        _need(type(rule) is dict and set(rule) == {"players", "payoffs"})
        P, F = rule["players"], rule["payoffs"]
        _need(type(P) is list and type(F) is list)
        _need(all(type(i) is int and 0 <= i < len(players) for i in P)
              and len(set(P)) == len(P))
        _need(len(F) == prod(players[i]["actions"] for i in P))
        for f in F:
            _need(arithmetic.recognizes(_sentence(p, f)))
        seen = sorted({i for j in P for i in players[j]["sees"]})
        for bits in product((0, 1), repeat=len(seen)):
            vals = dict(zip(seen, bits))
            cond = ["and", p["legal"]]
            for i in seen:
                s = p["signals"][i]
                cond.append(s if vals[i] else ["not", s])
            scope = []
            for j in P:
                code = 0
                for i in players[j]["sees"]:
                    code = 2 * code + vals[i]
                scope.append(offset[j] + code)
            scopes.append((scope, cond, F))
            tests += len(F)
    return dom, scopes, tests


def _graph(dom, scopes):
    return {"kind": "graphs", "domains": dom, "constraints": [
        {"scope": scope, "allowed": []} for scope, _, _ in scopes]}


def bounds(p):
    dom, scopes, tests = _layout(p)
    return {"strategy_entries": len(dom), "integer_queries": tests,
            "bag_assignments": graphs.bound(_graph(dom, scopes))}


def recognizes(p):
    try:
        _layout(p)
        return True
    except (ValueError, TypeError, KeyError, IndexError, ArithmeticError):
        return False


def _compile(p, supplied=None):
    dom, scopes, tests = _layout(p)
    graph = _graph(dom, scopes)
    if supplied is not None:
        _need(type(supplied) is list and len(supplied) == tests)
    evidence = []
    for constraint, (scope, cond, F) in zip(graph["constraints"], scopes):
        actions = product(*(range(dom[i]) for i in scope))
        for moves, f in zip(actions, F, strict=True):
            query = _sentence(p, ["and", cond, ["not", f]])
            result = arithmetic.solve(query) if supplied is None else supplied[len(evidence)]
            _need(arithmetic.verify(query, result))
            if not result["answer"]:
                constraint["allowed"].append(list(moves))
            evidence.append(result)
    return graph, evidence


def solve(p):
    if not recognizes(p):
        return None
    graph, checks = _compile(p)
    decision = graphs.solve(graph)
    _need(graphs.verify(graph, decision))
    return {"answer": decision["answer"], "work": len(checks) + decision["work"],
            "certificate": {"checks": checks, "decision": decision}}


def verify(p, result):
    try:
        _need(type(result) is dict and set(result) == {"answer", "work", "certificate"})
        c = result["certificate"]
        _need(type(c) is dict and set(c) == {"checks", "decision"}
              and type(c["checks"]) is list)
        graph, checks = _compile(p, c["checks"])
        d = c["decision"]
        return (graphs.verify(graph, d) and result["answer"] is d["answer"]
                and type(result["work"]) is int
                and result["work"] == len(checks) + d["work"])
    except (ValueError, TypeError, KeyError, IndexError, ArithmeticError, AttributeError):
        return False


def examples():
    x = ["mod", {"x": 1}, 1, 2]
    y = ["mod", {"y": 1}, 1, 2]
    odd = ["mod", {"x": 1, "y": 1}, 1, 2]
    even = ["not", odd]

    def task(view):
        return {"kind": "strategies", "variables": ["x", "y"],
                "signals": [x, y], "legal": True,
                "players": [{"sees": [0], "actions": 2},
                            {"sees": view, "actions": 2}],
                "rules": [{"players": [0, 1], "payoffs": [even, odd, odd, even]}]}
    return [(task([1]), True), (task([]), False)]



def information_frontier(problem):
    """Every minimal winning information extension and maximal losing one."""
    from itertools import combinations
    _need(recognizes(problem))
    candidates = [(j, i) for j, a in enumerate(problem["players"])
                  for i in range(len(problem["signals"])) if i not in a["sees"]]
    wins, losses = {}, {}
    for k in range(len(candidates) + 1):
        for extra in combinations(candidates, k):
            s = frozenset(extra)
            if any(old <= s for old in wins):
                continue
            p = dict(problem)
            p["players"] = [dict(actions=a["actions"], sees=list(a["sees"]))
                            for a in problem["players"]]
            for j, i in extra:
                p["players"][j]["sees"].append(i)
            r = solve(p)
            _need(verify(p, r))
            if r["answer"]:
                wins[s] = r
            else:
                losses = {old: z for old, z in losses.items() if not old < s}
                losses[s] = r
    def rows(d):
        return [{"add": [list(t) for t in sorted(s)], "proof": z} for s, z in d.items()]
    edges = [[i for i, t in enumerate(candidates) if t not in s] for s in losses]
    result = {"minimal_winning": rows(wins), "maximal_losing": rows(losses),
              "candidate_order": [list(t) for t in candidates], "edges": edges}
    if edges and wins:
        task = {"kind": "graphs", "task": "catalyst", "vertices": len(candidates),
                "edges": edges, "budget": 1 << len(candidates)}
        proof = graphs.solve(task)
        _need(graphs.verify(task, proof))
        _need(proof["certificate"]["optimum"] == 1 << min(map(len, wins)))
        result["cover"] = proof
    return result


def from_edges(n, edges):
    """One integer and one binary action realize an arbitrary access rule."""
    _need(type(n) is int and n >= 0 and type(edges) is list)
    for e in edges:
        _need(type(e) is list and all(type(i) is int and 0 <= i < n for i in e))
    zero = ["=", {"x": 1}, 0]
    signals = [["or"] + [["=", {"x": 1}, j + 1] for j, e in enumerate(edges) if i in e]
               for i in range(n)]
    return {"kind": "strategies", "variables": ["x"],
            "legal": ["and", [">=", {"x": 1}, 0], ["<=", {"x": 1}, len(edges)]],
            "players": [{"sees": [], "actions": 2}], "signals": signals,
            "rules": [{"players": [0], "payoffs": [zero, ["not", zero]]}]}
~~~

## test_engine.py

~~~python
"""Regression and independent finite comparisons. Run with python -B test_engine.py."""
from copy import deepcopy
from itertools import product
import json
import random
import engine as E
import strategies as S


def check(p, expected):
    report = E.rate(p)
    assert report["rating"] == "guaranteed", report
    b = report["minimum_worst_cost"]
    result = json.loads(json.dumps(E.solve(p, b)))
    assert E.verify(p, result, b) and result["answer"] == expected, result
    if b:
        assert E.rate(p, b - 1)["rating"] == "over_budget"
    corrupted = deepcopy(result)
    corrupted["paid"] += 1
    assert not E.verify(p, corrupted)
    for name, ev in result["evidence"].items():
        old = ev["answer"]
        ev["answer"] = not old
        assert not E.verify(p, result)
        ev["answer"] = old
    return result


def mixed():
    return {"kind": "portfolio", "atoms": {
        "condition": E.arithmetic.examples()[0][0],
        "left": E.geometry.examples()[2][0],
        "right": E.graphs.examples()[0][0]},
        "costs": {"condition": 1, "left": 4, "right": 4},
        "goal": ["if", "condition", "left", "right"]}


def uniform():
    u = {"kind": "opaque", "statement": "First unknown"}
    v = {"kind": "opaque", "statement": "Second unknown"}
    return {"kind": "portfolio", "atoms": {"u": u, "v": v},
            "accept": {"red": "u", "green": "v",
                       "blue": ["not", ["and", "u", "v"]]}}


def finite():
    """Enumerate all three-bit functions and compare with a separate depth game."""
    atoms = {str(i): E.arithmetic.examples()[i][0] for i in range(3)}
    names = list(atoms)
    worlds = list(product([False, True], repeat=3))
    terms = [["and"] + [name if bit else ["not", name]
                        for name, bit in zip(names, w)] for w in worlds]
    costs = [1, 2, 3]
    for f in range(256):
        ones = {w for j, w in enumerate(worlds) if (f >> j) & 1}
        goal = ["or"] + [t for t, w in zip(terms, worlds) if w in ones]
        def can(ws, args, b):
            return (not (set(ws) & ones) or set(ws) <= ones or
                    any(costs[i] <= b and all(can([w for w in ws if w[i] == bit],
                        args - {i}, b - costs[i]) for bit in (0, 1)) for i in args))
        p = dict(kind="portfolio", atoms=atoms, costs=dict(zip(names, costs)), goal=goal)
        b = next(j for j in range(7) if can(worlds, set(range(3)), j))
        assert E.rate(p)["minimum_worst_cost"] == b
        check(p, (True, False, False) in ones)


def repairs():
    rnd = random.Random(71)
    ids = ["x", "y", "z"]
    worlds = list(product([0, 1], repeat=3))
    terms = [["and", *[x if b else ["not", x] for b,x in zip(w,ids)]] for w in worlds]
    for _ in range(256):
        answers = [{w for w in worlds if rnd.randrange(2)} for _ in range(3)]
        p = dict(kind="portfolio", atoms={x: {"kind": "opaque", "statement": x} for x in ids},
                 accept={str(j): ["or"]+[t for t,w in zip(terms, worlds) if w in S]
                         for j,S in enumerate(answers)})
        sufficient = []
        for mask in range(8):
            indices = [i for i in range(3) if mask & (1 << i)]
            if all(any(all(w in a for w in worlds if all(w[i] == v[i] for i in indices))
                       for a in answers) for v in worlds):
                sufficient.append(frozenset(ids[i] for i in indices))
        minimal = {s for s in sufficient if not any(t < s for t in sufficient)}
        report = E.rate(p)
        if frozenset() in minimal:
            assert report["rating"] == "guaranteed"
        else:
            assert set(map(frozenset, report["minimal_extensions"])) == minimal


def triple_pencil(t):
    rows = [
        [0,0,0,0,0,0,-1,1,0,0,0,0,-1,1,0,0,0,0],
        [0,0,0,1,0,0,0,0,-1,0,0,0,1,0,0,0,0,-1],
        [0,-1,0,0,1,-1,0,0,1,0,0,-1,0,0,0,0,0,1],
    ]
    S = []
    for b,i,j in product(range(2),range(3),range(3)):
        c = len(S)
        x = [row[c] for row in rows]+[0]*9
        x[3+i]=x[6+j]=x[9+(i+j+b)%3]=1
        S.append([[p*q for p in x] for q in x])
    H = [[0]*12 for _ in range(12)]
    H[0][0],H[1][1],H[2][2]=1,8,-t
    return dict(kind="geometry", slices=S+[H])


def tests():
    for t, diagonal, expected in [(0, 8, False), (2, 1, True)]:
        p = triple_pencil(t)
        p["slices"][-1][1][1] = diagonal
        p["power"] = 1000000
        check(p, expected)
    game = S.from_edges(1, [[0]])
    game["players"] *= 2
    assert [t["add"] for t in S.information_frontier(game)["minimal_winning"]] == [[[0,0]]]
    # All nonempty-edge hypergraphs on three labelled vertices.
    universe = [[i for i in range(3) if (m >> i) & 1] for m in range(1,8)]
    for mask in range(128):
        edges = [e for j,e in enumerate(universe) if (mask >> j) & 1]
        result = S.information_frontier(S.from_edges(3, edges))
        minimal = [e for e in edges if not any(set(f) < set(e) for f in edges)]
        assert sorted(result["edges"]) == sorted(minimal)
    print("Both 19-slice thresholds, shared input objects and 128 access families passed")
    count = 0
    for mod in E.MODULES.values():
        for p, answer in mod.examples():
            check(p, answer)
            count += 1
    print(count, "individual examples passed, including answer tampering")
    p = mixed()
    assert E.rate(p)["minimum_worst_cost"] == 5
    assert check(p, False)["paid"] == 5
    p = uniform()
    assert E.rate(p)["minimal_extensions"] == [["u"], ["v"]]
    p["atoms"]["v"] = p["atoms"]["u"]
    p.pop("accept")
    p["goal"] = ["xor", "u", "v"]
    assert check(p, False)["paid"] == 0
    p["atoms"]["v"] = E.arithmetic.examples()[0][0]
    p["goal"] = ["or", "u", "v"]
    assert E.rate(p)["rating"] == "needs_coverage"
    assert E.verify(p, E.probe(p)["proof"])
    p = S.examples()[1][0]
    frontier = S.information_frontier(p)
    win = frontier["minimal_winning"]
    assert sorted(row["add"] for row in win) == [[[0,1]], [[1,1]]]
    assert len(frontier["maximal_losing"]) == 1
    path = {"kind":"graphs", "task":"catalyst", "vertices":1000,
            "edges":[[i,i+1] for i in range(999)], "order":list(range(1000)),
            "budget": 2**500}
    assert E.rate(path)["attributes"]["test"]["bag_assignments"] == 3998
    proof = check(path, True)["evidence"]["test"]["certificate"]
    assert (proof["optimum"], proof["count"]) == (2**500, 501)
    finite()
    repairs()
    print("256 budgets, 256 repair families, information frontier and 1000-vertex path passed")


if __name__ == "__main__":
    tests()
~~~
