"""Count labelled six-covers extending a designated matching. See Covers.md."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from math import prod
import graphs

COLORS = frozenset(range(5))


@lru_cache(maxsize=16)
def patterns(n):
    """Restricted-growth partner words with their exact completion weights."""
    rows = {}
    for start in combinations(COLORS, 2):
        def visit(word, used, last, path):
            if len(word) == n:
                if last == frozenset(start):
                    rows.setdefault(word, []).append(path)
                return
            for a in range(min(used + 1, 5)):
                if a not in last:
                    nxt = COLORS - last - {a}
                    visit(word + (a,), max(used, a + 1), nxt, path + (tuple(sorted(nxt)),))
        visit((), 0, frozenset(start), ())
    return tuple((w, len(paths), paths[0]) for w, paths in rows.items())


def quotient(cycles, states, size):
    parent = list(range(size))
    def find(i):
        while parent[i] != i:
            i = parent[i]
        return i

    reps = []
    for cycle, (word, _, _) in zip(cycles, states):
        row = {}
        for e, a in zip(cycle, word):
            parent[find(e)] = find(row.setdefault(a, e))
        reps.append(row)
    classes = [find(i) for i in range(size)]
    idx = {i: j for j, i in enumerate(sorted(set(classes)))}
    mapping = [idx[i] for i in classes]
    edges = set()
    for row in reps:
        vs = [mapping[e] for e in row.values()]
        if len(set(vs)) != len(vs):
            return None
        edges.update(combinations(sorted(vs), 2))
    return mapping, (len(idx), tuple(sorted(edges)))


def color(key):
    n, edges = key
    allowed = [[a, b] for a in COLORS for b in COLORS if a != b]
    p = {"kind": "graphs", "domains": [5] * n,
         "constraints": [{"scope": list(e), "allowed": allowed} for e in edges]}
    out = graphs.solve(p)
    if not graphs.verify(p, out):
        raise ArithmeticError("Color count failed verification")
    cert = out["certificate"]
    return cert["count"], cert["witness"]


def lift(cycles, states, partner):
    rims = []
    for cycle, (word, _, path) in zip(cycles, states):
        palette = dict(zip(word, (partner[i] for i in cycle)))
        unused = iter(sorted(COLORS - set(palette.values())))
        for a in sorted(COLORS - set(palette)):
            palette[a] = next(unused)
        rims.append([[palette[a], palette[b]] for a, b in path])
    return {"matching": [[5, a] for a in partner], "rims": rims}


def solve(spec):
    """Input cycles list matching-edge IDs around disjoint complementary rims."""
    cycles = spec["cycles"]
    if type(cycles) is not list or any(type(c) is not list or len(c) < 2 for c in cycles):
        raise ValueError("Expected cycles of length at least two")
    ids = [i for c in cycles for i in c]
    size = len(ids) // 2
    if any(type(i) is not int for i in ids) or Counter(ids) != Counter({i: 2 for i in range(size)}):
        raise ValueError("Each consecutive matching ID must occur twice")
    total, witness = 0, None
    cached = lru_cache(maxsize=1024)(color)
    for states in product(*(patterns(len(c)) for c in cycles)):
        q = quotient(cycles, states, size)
        if q is None:
            continue
        mapping, key = q
        count, labels = cached(key)
        total += count * prod(s[1] for s in states)
        if count and witness is None:
            witness = lift(cycles, states, [labels[i] for i in mapping])
    return {"answer": bool(total), "count": total, "witness": witness}


def _regular_subgraph(n, arcs, degree):
    """Select degree edges at each vertex of an oriented bipartite multigraph."""
    source, sink = n, n+1
    adj = [[] for _ in range(n+2)]
    def add(x, y, cap):
        forward, reverse = [y, cap, len(adj[y])], [x, 0, len(adj[x])]
        adj[x].append(forward)
        adj[y].append(reverse)
        return forward

    handles = {i: add(x, y, 1) for i, (x, y) in arcs.items()}
    left = {x for x, _ in arcs.values()}
    for v in range(n):
        if v in left:
            add(source, v, degree)
        else:
            add(v, sink, degree)
    for _ in range(n * degree // 2):
        prev = {source: None}
        queue = [source]
        for u in queue:
            for arc in adj[u]:
                v, cap, _ = arc
                if cap and v not in prev:
                    prev[v] = (u, arc)
                    queue.append(v)
        if sink not in prev:
            return None
        v = sink
        while v != source:
            u, arc = prev[v]
            arc[1] -= 1
            adj[v][arc[2]][1] += 1
            v = u
    return {i for i, arc in handles.items() if not arc[1]}


def route(spec):
    """One-sided polynomial construction. Rotate even rims to change the routing."""
    cycles = spec["cycles"]
    paths = {}
    links = {}
    long = set()
    n = 0
    for c in cycles:
        if len(c) == 5:
            for i in c:
                paths.setdefault(i, []).append(n)
            n += 1
        elif len(c) >= 2 and len(c) % 2 == 0:
            for a, b in zip(c[::2], c[1::2]):
                links.setdefault(a, []).append(b)
                links.setdefault(b, []).append(a)
            if len(c) > 6:
                long.update(c)
        else:
            return None
    size = sum(map(len, cycles)) // 2
    if Counter(i for c in cycles for i in c) != Counter({i: 2 for i in range(size)}):
        raise ValueError("Invalid matching IDs")
    seen, routes, arcs = set(), {}, {}
    adj = [[] for _ in range(n)]
    for i in range(size):
        if i in seen:
            continue
        seen.add(i)
        queue, ends = [i], []
        for j in queue:
            ends.extend(paths.get(j, []))
            for k in links.get(j, []):
                if k not in seen:
                    seen.add(k)
                    queue.append(k)
        routes[i] = queue
        if ends:
            x, y = ends
            adj[x].append(y)
            adj[y].append(x)
            arcs[i] = (x, y)
    side = {}
    for i in range(n):
        if i in side:
            continue
        side[i] = 0
        queue = [i]
        for u in queue:
            for v in adj[u]:
                if v not in side:
                    side[v] = 1-side[u]
                    queue.append(v)
                elif side[v] == side[u]:
                    return None
    arcs = {i: (y, x) if side[x] else (x, y) for i, (x, y) in arcs.items()}
    short = {i: e for i, e in arcs.items() if long.isdisjoint(routes[i])}
    two = _regular_subgraph(n, short, 2)
    if two is None:
        return None
    partner = [0] * size
    for palette, subset in [(range(3), set(arcs) - two), (range(3, 5), two)]:
        for a in palette:
            matching = _regular_subgraph(n, {i: arcs[i] for i in subset}, 1)
            for i in matching:
                for e in routes[i]:
                    partner[e] = a
            subset -= matching
    rims = []
    for c in cycles:
        for start in combinations(COLORS, 2):
            last, rim = set(start), []
            for e in c:
                if partner[e] in last:
                    break
                last = COLORS - last - {partner[e]}
                rim.append(sorted(last))
            else:
                if set(start) == last:
                    rims.append(rim)
                    break
        else:
            raise ArithmeticError("Invalid routing")
    return {"matching": [[5, a] for a in partner], "rims": rims}

def cubic(spec):
    """Count all ordered covers of a nonempty loopless cubic multigraph."""
    edges = spec["edges"]
    if set(spec) != {"edges"} or type(edges) is not list or not edges:
        raise ValueError("expected edges")
    incident = {}
    for i, pair in enumerate(edges):
        if (type(pair) is not list or len(pair) != 2 or pair[0] == pair[1]
                or any(type(v) is not int or v < 0 for v in pair)):
            raise ValueError("expected a loopless pair")
        for v in pair:
            incident.setdefault(v, []).append(i)
    if any(len(row) != 3 for row in incident.values()):
        raise ValueError("expected cubic graph")

    def visit(rest):
        if not rest:
            yield []
            return
        for e in incident[min(rest)]:
            if set(edges[e]) <= rest:
                for tail in visit(rest.difference(edges[e])):
                    yield [e] + tail

    count, checks, witness = 0, 0, None
    for tail in visit(set(incident).difference(edges[0])):
        matching = [0] + tail
        label = {v:i for i,e in enumerate(matching) for v in edges[e]}
        remaining = set(range(len(edges))).difference(matching)
        cycles, order = [], []
        while remaining:
            start = edges[min(remaining)][0]
            v, word, rim = start, [], []
            while True:
                edge = next(e for e in incident[v] if e in remaining)
                remaining.remove(edge)
                word.append(label[v])
                rim.append(edge)
                v = sum(edges[edge])-v
                if v == start:
                    break
            cycles.append(word)
            order.extend(rim)
        result = solve({"cycles":cycles})
        count += 3*result["count"]
        checks += 1
        if witness is None and result["answer"]:
            w = result["witness"]
            witness = [None]*len(edges)
            for e, pair in zip(matching+order, w["matching"]+sum(w["rims"],[])):
                witness[e] = sorted(pair)
            for row in incident.values():
                if sorted(a for e in row for a in witness[e]) != list(range(6)):
                    raise ArithmeticError("invalid lift")
    return dict(answer=bool(count), count=count, pinned_matchings=checks, witness=witness)
