"""Graceful forest completion on reflected rows. See Trees.md."""
from itertools import combinations
import graphs


def require(ok):
    if not ok:
        raise ValueError("Invalid row forest or pattern")


def _pair(edge, n):
    require(type(edge) is list and len(edge) == 2 and
            all(type(i) is int and 0 <= i < n for i in edge))
    return tuple(edge)


def _components(size, edges):
    parent = list(range(size))

    def root(x):
        while x != parent[x]:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x

    for a, b in edges:
        a, b = root(a), root(b)
        require(a != b)
        parent[a] = b
    ids = {}
    return [ids.setdefault(root(x), len(ids)) for x in range(size)]


def synthesize(n, shape):
    """Use finite-domain elimination to count columnings of a fixed forest."""
    require(type(shape) is list and len(shape) == 2*n - 2)
    links = [_pair(edge, n) for edge in shape]
    _components(2*n, [(i, j+n) for i, j in links])
    offsets = [d for d in range(1-n, n) if d]
    rules = []
    for start, width in [(0, n), (n, n), (2*n, len(offsets))]:
        neq = [[x, y] for x in range(width) for y in range(width) if x != y]
        for u, v in combinations(range(start, start+width), 2):
            rules.append(dict(scope=[u, v], allowed=neq))
    allowed = [[i, i+d, k] for i in range(n) for k, d in enumerate(offsets)
               if 0 <= i+d < n]
    for k, (a, b) in enumerate(links):
        rules.append(dict(scope=[a, n+b, 2*n+k], allowed=allowed))
    model = dict(kind="graphs", domains=[n]*(2*n)+[len(offsets)]*len(offsets),
                 constraints=rules)
    out = graphs.solve(model)
    if not graphs.verify(model, out):
        raise ArithmeticError("Failed graph verification")
    cert = out["certificate"]
    x = cert["witness"]
    return dict(count=cert["count"], columns=x and x[:2*n],
                pair=None if x is None else [[x[a], x[n+b]] for a, b in links])


def _independent(vectors):
    # Fraction-free elimination, with primitive rows to control bit lengths.
    from math import gcd
    basis = {}
    for row in vectors:
        while True:
            p = next((i for i, v in enumerate(row) if v), None)
            if p is None:
                return False
            if p not in basis:
                basis[p] = row
                break
            pivot = basis[p]
            row = [pivot[p]*u-row[p]*v for u, v in zip(row, pivot)]
            g = gcd(*row)
            if g > 1:
                row = [z//g for z in row]
    return True


def _round(m, n, comp, pattern):
    columns, means = [], []
    for r, s in pattern:
        options = []
        mean = [0]*m
        for j in range(n):
            u, v = comp[r*n+j], comp[s*n+j]
            a = [0]*m
            a[u] += 1
            a[v] -= 1
            options.append(a)
            mean[u] += 1 << j
            mean[v] -= 1 << j
        columns.append(options)
        means.append(mean)
    for k, (r, s) in enumerate(pattern):
        for j, a in enumerate(columns[k]):
            means[k] = a
            if _independent(means):
                yield (r*n+j, s*n+j)
                break
        else:
            raise ArithmeticError("Singular rounding")


def _det(a):
    # Bareiss elimination on a positive semidefinite cofactor.
    prev = 1
    for k in range(len(a)-1):
        pivot = a[k][k]
        if not pivot:
            return 0
        for i in range(k+1, len(a)):
            for j in range(k+1, len(a)):
                a[i][j] = (a[i][j]*pivot - a[i][k]*a[k][j]) // prev
        prev = pivot
    return a[-1][-1]


def _count(m, n, comp, pattern):
    colors = [[] for _ in range(m-1)]
    for r, s in pattern:
        for j in range(n):
            colors[abs(r-s)-1].append((comp[r*n+j], comp[s*n+j]))
    total = 0
    for mask in range(1 << (m-1)):
        lap = [[0]*m for _ in range(m)]
        for i, edges in enumerate(colors):
            if mask >> i & 1:
                for u, v in edges:
                    lap[u][u] += 1
                    lap[v][v] += 1
                    lap[u][v] -= 1
                    lap[v][u] -= 1
        total += (-1)**(m-1-mask.bit_count()) * _det([row[:-1] for row in lap[:-1]])
    return total


def solve(spec):
    require(type(spec) is dict and type(spec.get("width")) is int)
    n = spec["width"]
    require(n > 0 and spec.get("kind", "trees") == "trees")
    if "shape" in spec:
        require(set(spec) <= {"width", "shape", "kind"})
        return synthesize(n, spec["shape"])
    require(set(spec) <= {"width", "pairs", "middle", "pattern", "kind", "count"})
    pairs = spec.get("pairs")
    require(type(pairs) is list and len(pairs) > 0)
    m = 2*len(pairs) + int("middle" in spec)
    edges = []
    for r, pair in enumerate(pairs):
        require(type(pair) is list)
        links = [_pair(edge, n) for edge in pair]
        require(sorted(j-i for i, j in links) == [d for d in range(1-n, n) if d])
        edges.extend((r*n+i, (m-1-r)*n+j) for i, j in links)
    if m % 2:
        require(type(spec["middle"]) is list)
        links = [_pair(edge, n) for edge in spec["middle"]]
        require(sorted(abs(j-i) for i, j in links) == list(range(1, n)))
        z = (m//2)*n
        edges.extend((z+i, z+j) for i, j in links)
    comp = _components(m*n, edges)
    split = [[j for j in range(n) if comp[r*n+j] != comp[(m-1-r)*n+j]]
             for r in range(len(pairs))]
    out = dict(separators=split, completable=bool(split[0]), universal=all(split))
    require(type(spec.get("count", False)) is bool)
    if spec.get("count") and "pattern" not in spec:
        out["count"] = _count(m, n, comp, combinations(range(m), 2))
    if "pattern" in spec:
        # This mode requests the universal guarantee, not a pattern decision.
        require(type(spec["pattern"]) is list)
        pattern = [_pair(e, m) for e in spec["pattern"]]
        require(sorted(abs(u-v) for u, v in pattern) == list(range(1, m)))
        _components(m, pattern)
        if spec.get("count"):
            out["count"] = _count(m, n, comp, pattern)
        if not out["universal"]:
            return out
        common = next((j for j in range(n)
                       if all(comp[r*n+j] != comp[(m-1-r)*n+j]
                              for r in range(len(pairs)))), None)
        if common is None:
            joins = list(_round(m, n, comp, pattern))
        else:
            joins = [(r*n+common, s*n+common) for r, s in pattern]
    elif out["completable"]:
        j = split[0][0]
        joins = [(j, (m-1)*n+j)]
        for r in range(1, len(pairs)):
            s = m-1-r
            i = j = 0
            if comp[r*n] == comp[s*n]:
                q, k = next((q, k) for q in (r, s) for k in range(1, n)
                            if comp[q*n+k] != comp[r*n])
                if q == r:
                    i = k
                else:
                    j = k
            joins.extend([(i, r*n+i), (j, s*n+j)])
        if m % 2:
            joins.append((0, (m//2)*n))
    else:
        return out
    _components(m*n, edges+joins)
    require(sorted(abs(a-b) for a, b in edges+joins) == list(range(1, m*n)))
    out["joins"] = [[a+1, b+1] for a, b in joins]
    out["tree"] = [[a+1, b+1] for a, b in edges+joins]
    return out



