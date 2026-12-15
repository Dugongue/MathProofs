# Reproducing the finite checks

Save each Python block under its heading as UTF-8 with LF line endings, preserving the final newline. Run `python -B check.py` with Python 3.11 or later in that folder. See [the expected results](Checks.md). The reference to Graphs.md in the original module describes the broader Engine. Both files required for this test are included here.

## check.py

~~~python
"""Run python -B check.py with the bundled Universal Engine graphs module."""
from itertools import product, combinations
from collections import Counter
from pathlib import Path
from hashlib import sha256
import json
import graphs

assert __debug__
stats = Counter()

def solve(p):
    a = graphs.solve(p)
    assert a is not None and graphs.verify(p, a)
    stats["replayed"] += 1
    stats["bag_assignments"] += a["work"]
    return a["certificate"]

def step(values):
    return ({15 ^ x for x in values} |
            {x & y for x, y in combinations(values, 2)} |
            {x | y for x, y in combinations(values, 2)}) - set(values)

def mcsp():
    free = frozenset([0, 15, 10, 12])
    choices = sorted(set(range(16)) - free)
    seen = {x: 0 for x in free}
    states = {free}
    rules = []
    for g in range(1, 5):
        states = {s | {x} for s in states for x in step(s)}
        for s in states:
            for x in s:
                seen.setdefault(x, g)
        rows = []
        for prefix in product(range(len(choices)), repeat=g-1):
            values = free.union(choices[i] for i in prefix)
            rows.extend([*prefix, choices.index(x)] for x in step(values))
        rules.append(dict(scope=list(range(g)), allowed=rows))
        for i, x in enumerate(choices):
            if seen.get(x, 5) < g:
                continue
            cert = solve(dict(kind="graphs", domains=[len(choices)]*g,
                              constraints=rules+[dict(scope=[g-1], allowed=[[i]])]))
            assert bool(cert["count"]) == (seen.get(x) == g)
    assert len(seen) == 16 and seen[6] == seen[9] == 4
    return dict(sorted(seen.items()))

def boost(f, H, k):
    w = [1]*len(f)
    votes = [0]*len(f)
    for _ in range(4*k*k*len(f).bit_length()):
        def score(h):
            return sum(a*b*c for a,b,c in zip(w,f,h))
        h = max(H, key=score)
        if k*score(h) < sum(w):
            return False
        w = [a*(2*k-b*c) for a,b,c in zip(w,f,h)]
        votes = [a+b for a,b in zip(votes,h)]
    assert all(a*b > 0 for a,b in zip(votes,f))
    return True

def sections():
    f = (1,1,-1,-1)
    U = range(4)
    free = [(i,j) for i,j in product(U,repeat=2) if f[i] != f[j]]
    lines = [[(i,j) for j in U] for i in U]+[[(i,j) for i in U] for j in U]
    def table(bits):
        z = {(i,j):f[i] for i,j in product(U,repeat=2)}
        z.update(zip(free, bits))
        return z
    def bound(limit):
        rules = []
        for line in lines:
            scope = [free.index(x) for x in line if x in free]
            allowed = []
            for a in product([0,1],repeat=len(scope)):
                bits = [1]*len(free)
                for i,b in zip(scope,a):
                    bits[i] = 2*b-1
                z = table(bits)
                if abs(sum(z[x]*y for x,y in zip(line,f))) <= limit:
                    allowed.append(list(a))
            rules.append(dict(scope=scope, allowed=allowed))
        return solve(dict(kind="graphs",domains=[2]*len(free),constraints=rules))["count"]
    dist = Counter()
    for bits in product([-1,1], repeat=len(free)):
        z = table(bits)
        H = {tuple(a*z[x] for x in line) for line in lines for a in [-1,1]}
        dist[max(sum(a*b for a,b in zip(h,f)) for h in H)] += 1
        if f not in H:
            assert boost(f,H,2)
    assert all(bound(t) == sum(n for i,n in dist.items() if i<=t) for t in [0,2,4])
    for k in (2,3,4):
        key = tuple([1,-1]*k)
        H = set()
        for offset, same, other in product(range(k),[-1,1],[-1,1]):
            H.add(tuple(same*b if (offset+i//2)%k == 0 else other
                        for i,b in enumerate(key)))
        assert {abs(sum(a*b for a,b in zip(key,h))) for h in H} == {2}
        assert boost(key,H,k)
    return dict(sorted(dist.items()))

def selection():
    cases = Counter()
    for rows in product(range(16),repeat=4):
        if any((a|b|c)==15 for a,b,c in combinations(rows,3)):
            continue
        residual = list(rows)
        length = 0
        while residual:
            best = min(([x for x in residual if x>>i&1] for i in range(4)),key=len)
            assert 2*len(best)<=len(residual)
            residual = best
            length += 1
        cases[length] += 1
    edges = [[i for i in range(4) if not (x>>i&1)] for x in [1,2,4,8]]
    a = solve(dict(kind="graphs",task="catalyst",vertices=4,edges=edges,budget=4))
    assert a["optimum"] == 4 and a["count"] == 6
    return dict(sorted(cases.items()))

if __name__ == "__main__":
    print(json.dumps(dict(graphs_sha256=sha256(Path(graphs.__file__).read_bytes()).hexdigest(),
        two_input_minima=mcsp(), single_mask_max_dot=sections(),
        greedy_lengths=selection(), engine=stats),indent=2))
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
