# Executable graph and tensor isomorphism calculations

Use Python 3.11 or later with the standard library. Place the finite constraint module `graphs.py` from EngineArithmetic in a fresh folder. The required source block is headed `## graphs.py` in that package's Source.md. Its SHA-256 with LF endings and one final newline is `fb639f5f3f8c9ddf9f370ecd0255ae54d255c8c0872f5cbbd8fccfd3bafeb364`.

Save the present file as Source.md in that folder and run the following snippet there. It creates the six files, refusing to overwrite existing files.

~~~python
from pathlib import Path
s = Path("Source.md").read_text(encoding="utf8")
for name in ['coordinate.py', 'graph_iso.py', 'charges.py', 'bridge.py', 'test_hidden.py', 'test_bridge.py']:
    body = s.split("## " + name + "\n\n~~~python\n", 1)[1].split("\n~~~\n", 1)[0]
    with open(name, "x", encoding="utf8", newline="\n") as out:
        out.write(body + "\n")
~~~

Run the following commands with assertions enabled.

~~~text
python -B graph_iso.py
python -B charges.py
python -B test_hidden.py
python -B test_bridge.py
~~~

See [the worked example](README.md) for an ordinary isomorphism witness and two determinant counts. Running the full binary test can take a few minutes.

## coordinate.py

~~~python
"""Recognize spans of matrix units in unknown bases over a prime field."""

from math import isqrt


def _transpose(a):
    return [list(row) for row in zip(*a)]


def _flat(a):
    return [v for row in a for v in row]


def _reshape(v, cols):
    return [v[j:j + cols] for j in range(0, len(v), cols)]


def _combine(weights, rows, p):
    pairs = [(c, r) for c, r in zip(weights, rows) if c]
    out = [0] * len(rows[0])
    for c, r in pairs:
        for i, x in enumerate(r):
            out[i] += c * x
    return [x % p for x in out]


def _mul(a, b, p):
    return [_combine(row, b, p) for row in a]


def _eye(n):
    return [[int(i == j) for j in range(n)] for i in range(n)]


def _reduce(rows, width, p):
    a = [[x % p for x in r] for r in rows]
    pivots = []
    for j in range(width):
        k = len(pivots)
        t = next((i for i in range(k, len(a)) if a[i][j]), None)
        if t is None:
            continue
        a[k], a[t] = a[t], a[k]
        scale = pow(a[k][j], -1, p)
        a[k] = [scale * x % p for x in a[k]]
        for i, row in enumerate(a):
            if i != k and row[j]:
                a[i] = [(x - row[j] * y) % p for x, y in zip(row, a[k])]
        pivots.append(j)
    return a[:len(pivots)], pivots


def _kernel(rows, width, p):
    a, pivots = _reduce(rows, width, p)
    vectors = []
    for j in range(width):
        if j not in pivots:
            v = [0] * width
            v[j] = 1
            for k, row in zip(pivots, a):
                v[k] = -row[j] % p
            vectors.append(v)
    return vectors


def _inverse(a, p):
    n = len(a)
    full = [row + e for row, e in zip(a, _eye(n))]
    rows, _ = _reduce(full, n, p)
    if len(rows) == n:
        return [r[n:] for r in rows]
    return None


def _idealizer(basis, n, m, p):
    # The equations for X are <Z, X S> = 0 for S in W and Z in W-perp.
    ann = [_reshape(v, m) for v in _kernel(basis, n * m, p)]
    forms = [_flat(_mul(z, _transpose(_reshape(s, m)), p))
             for z in ann for s in basis]
    return [_reshape(v, n) for v in _kernel(forms, n * n, p)]


def _pair(x, y):
    return sum(a * b for a, b in zip(_flat(x), _flat(_transpose(y))))


def _central_lifts(algebra, p):
    """Yield lifts of primitive central idempotents modulo the trace radical."""
    n = len(algebra[0])
    gram = [[_pair(x, y) for y in algebra] for x in algebra]
    _, pivots = _reduce(gram, len(algebra), p)
    q = [algebra[i] for i in pivots]
    if not q:
        return

    def signature(x):
        return [_pair(x, y) % p for y in q]

    # tr(X [Y,Z]) = tr([X,Y] Z), so these rows cut out the center.
    forms = []
    for i, y in enumerate(q):
        for z in q[:i]:
            a, b = signature(_mul(y, z, p)), signature(_mul(z, y, p))
            forms.append([(s - t) % p for s, t in zip(a, b)])
    flat_q = [_flat(y) for y in q]
    center = [_combine(c, flat_q, p) for c in _kernel(forms, len(q), p)]
    if not 1 <= len(center) <= n:
        return
    spaces = [center]
    for z in center:
        split = []
        for block in spaces:
            if len(block) == 1:
                split.append(block)
                continue
            mats = [_reshape(v, n) for v in block]
            lhs = [signature(_mul(_reshape(z, n), y, p)) for y in mats]
            rhs = [signature(y) for y in mats]
            for t in range(p):
                diff = [[(a - t * b) % p for a, b in zip(r, s)]
                        for r, s in zip(lhs, rhs)]
                part = _kernel(_transpose(diff), len(block), p)
                if part:
                    split.append([_combine(v, block, p) for v in part])
        spaces = split
    if len(spaces) != len(center):
        return
    for (v,) in spaces:
        x = _reshape(v, n)
        a = signature(x)
        b = signature(_mul(x, x, p))
        j = next(i for i, val in enumerate(a) if val)
        if not b[j]:
            return
        factor = a[j] * pow(b[j], -1, p)
        if any((factor * t - s) % p for s, t in zip(a, b)):
            return
        yield [[factor * t % p for t in row] for row in x]


def _basis(basis, n, m, p):
    columns = []
    for x in _central_lifts(_idealizer(basis, n, m, p), p):
        for i in range(n):
            x[i][i] = (x[i][i] - 1) % p
        power = 1
        while power < n:
            x = _mul(x, x, p)
            power *= 2
        columns.extend(_kernel(x, n, p))
    if len(columns) == n:
        return _transpose(columns)
    return None


def recognize(slices, p):
    """Return a coordinate certificate or None. Indices start at zero.

    Inputs are a nonempty list of equally sized nonempty integer matrices
    and a prime. In the result the basis vectors are columns. For every l,
    slices[l] equals the sum over edges[k] = (i,j) of coefficients[l][k]
    times left[:,i] right[:,j]^T modulo p.
    """
    if type(p) is not int or p < 2 or any(p % d == 0 for d in range(2, isqrt(p) + 1)):
        raise ValueError("expected a prime")
    if not slices or not slices[0] or not slices[0][0]:
        raise ValueError("expected positive dimensions")
    n, m = len(slices[0]), len(slices[0][0])
    if any(len(s) != n or any(len(row) != m or any(type(x) is not int for x in row)
                              for row in s) for s in slices):
        raise ValueError("inconsistent shapes or noninteger entries")
    basis, _ = _reduce(map(_flat, slices), n * m, p)
    if not basis or len(basis) == n * m:
        left, right = _eye(n), _eye(m)
    else:
        dual = [_flat(_transpose(_reshape(v, m))) for v in basis]
        left, right = _basis(basis, n, m, p), _basis(dual, m, n, p)
        if left is None or right is None:
            return None
    a, b = _inverse(left, p), _inverse(right, p)
    if a is None or b is None:
        return None
    matrices = [_mul(_mul(a, s, p), _transpose(b), p) for s in slices]
    edges = [(i, j) for i in range(n) for j in range(m)
             if any(s[i][j] for s in matrices)]
    if len(edges) != len(basis):
        return None
    return dict(left=left, right=right, edges=edges,
                coefficients=[[s[i][j] for i, j in edges] for s in matrices])
~~~

## graph_iso.py

~~~python
"""Count isomorphisms of vertex-colored simple graphs. See Graphs.md."""
from collections import Counter, defaultdict
from itertools import combinations, combinations_with_replacement, permutations, product
from math import factorial, prod

import graphs


def _input(a, colors):
    n = len(a)
    c = [0] * n if colors is None else list(colors)
    if len(c) != n or any(type(x) is not int for x in c):
        raise ValueError("Expected one integer color per vertex")
    if (any(len(row) != n for row in a)
            or any(type(x) not in (bool, int) or x not in (0, 1) for row in a for x in row)
            or any(a[i][i] for i in range(n))
            or any(a[i][j] != a[j][i] for i, j in combinations(range(n), 2))):
        raise ValueError("Expected a simple undirected adjacency matrix")
    return c


def _twins(a, c):
    parts = []
    for u in range(len(a)):
        for part in parts:
            v = part[0]
            if c[u] == c[v] and all(a[u][i] == a[v][i] for i in range(len(a))
                                     if i != u and i != v):
                part.append(u)
                break
        else:
            parts.append([u])
    colors = [(c[p[0]], len(p), a[p[0]][p[1]] if len(p) > 1 else 0) for p in parts]
    return [[a[p[0]][q[0]] for q in parts] for p in parts], colors, parts


def _cells(colors):
    out = defaultdict(list)
    for i, x in enumerate(colors):
        out[x].append(i)
    return dict(out)


def _refine(a, b, c, d):
    def signatures(g, col):
        return [(x, tuple(sorted(col[j] for j, e in enumerate(g[i]) if e)))
                for i, x in enumerate(col)]

    while Counter(c) == Counter(d):
        k = len(set(c))
        x, y = signatures(a, c), signatures(b, d)
        if Counter(x) != Counter(y):
            break
        ranks = {s: i for i, s in enumerate(sorted(set(x)))}
        c, d = [ranks[s] for s in x], [ranks[s] for s in y]
        if len(ranks) == k:
            return _cells(c), _cells(d)
    return None


def _components(vertices, adj):
    seen = set()
    for v in vertices:
        if v not in seen:
            seen.add(v)
            block = [v]
            for u in block:
                for w in adj[u]:
                    if w not in seen:
                        seen.add(w)
                        block.append(w)
            yield block


def _split(a, b, ca, cb):
    # Each vertex has at most one distinguished neighbor of each color.
    la, lb = [dict() for _ in a], [dict() for _ in b]
    adj = {i: set() for i in ca}
    mixed = set()
    for i, j in combinations_with_replacement(sorted(ca), 2):
        u = ca[i][0]
        size = len(ca[j]) - (i == j)
        degree = sum(a[u][v] for v in ca[j])
        if degree in (0, size):
            continue
        if len(ca[i]) != len(ca[j]) or min(degree, size - degree) != 1:
            mixed.add((i, j))
            continue
        adj[i].add(j)
        adj[j].add(i)
        for g, cells, links in ((a, ca, la), (b, cb, lb)):
            for v in cells[i]:
                w, = [w for w in cells[j] if v != w and g[v][w] == (degree == 1)]
                links[v][j], links[w][i] = w, v
    return list(_components(sorted(ca), adj)), mixed, la, lb


def _piece_options(piece, targets, la, lb):
    # A choice at the anchor forces the entire connected piece.
    for v in targets:
        f = {piece[0]: v}
        for u in piece:
            for j, w in la[u].items():
                t = lb[f[u]][j]
                if f.setdefault(w, t) != t:
                    break
            else:
                continue
            break
        else:
            if len(set(f.values())) == len(f):
                yield f


def _compatible(a, b, f, g):
    return all(a[u][v] == b[x][y] for u, x in f.items() for v, y in g.items())


def _extensions(a, b, options):
    stack = [(0, {})]
    while stack:
        depth, f = stack.pop()
        if depth == len(options):
            yield f
            continue
        used = set(f.values())
        for g in options[depth]:
            if used.isdisjoint(g.values()) and _compatible(a, b, f, g):
                stack.append((depth + 1, f | g))


def _compile(a, b, c, d):
    a, c, pa = _twins(a, c)
    b, d, pb = _twins(b, d)
    cells = _refine(a, b, c, d)
    if cells is None:
        return None
    ca, cb = cells
    blocks, mixed, la, lb = _split(a, b, ca, cb)
    factor = prod(factorial(len(p)) for p in pa)
    fixed, domains, index = {}, [], {}
    active = {i for pair in mixed for i in pair}
    for block in blocks:
        # Each piece meets the first cell, so traversal starts there.
        vertices = [u for i in block for u in ca[i]]
        pieces = _components(vertices, [row.values() for row in la])
        pure = active.isdisjoint(block)
        available = set(cb[block[0]])
        options = []
        for piece in pieces:
            choices = list(_piece_options(piece, sorted(available), la, lb))
            if pure:
                if not choices:
                    return None
                factor *= len(choices)
                fixed.update(choices[0])
                available.difference_update(choices[0].values())
            else:
                options.append([f for f in choices if _compatible(a, b, f, f)])
        if not pure:
            for i in block:
                index[i] = len(domains)
            domain = list(_extensions(a, b, options))
            if not domain:
                return None
            domains.append(domain)
    edges = {tuple(sorted((index[i], index[j]))) for i, j in mixed if index[i] != index[j]}
    constraints = []
    for i, j in sorted(edges):
        allowed = [[s, t] for s, f in enumerate(domains[i])
                   for t, g in enumerate(domains[j]) if _compatible(a, b, f, g)]
        constraints.append({"scope": [i, j], "allowed": allowed})
    problem = {"kind": "graphs", "domains": list(map(len, domains)), "constraints": constraints}
    return problem, factor, fixed, domains, pa, pb


def _answer(compiled, result):
    if compiled is None:
        return {"count": 0, "witness": None, "work": 0, "certificate": None}
    _, factor, fixed, domains, pa, pb = compiled
    count = factor * result["certificate"]["count"]
    p = None
    if count:
        f = fixed.copy()
        for domain, choice in zip(domains, result["certificate"]["witness"]):
            f.update(domain[choice])
        p = [None] * sum(map(len, pa))
        for i, j in f.items():
            for u, v in zip(pa[i], pb[j]):
                p[u] = v
    return {"count": count, "witness": p, "work": result["work"], "certificate": result}


def solve(A, B, colors_a=None, colors_b=None):
    """Return count, witness A -> B, elimination work and proof of residual count."""
    q = _compile(A, B, _input(A, colors_a), _input(B, colors_b))
    return _answer(q, graphs.solve(q[0]) if q else None)


def verify(A, B, result, colors_a=None, colors_b=None):
    """Recompile, replay elimination and check any witness on the original graphs."""
    try:
        c, d = _input(A, colors_a), _input(B, colors_b)
        q = _compile(A, B, c, d)
        cert = result["certificate"]
        if q and not graphs.verify(q[0], cert):
            return False
        if (type(result["count"]) is not int or type(result["work"]) is not int
                or result != _answer(q, cert)):
            return False
        p = result["witness"]
        return p is None or (all(type(i) is int for i in p)
                             and sorted(p) == list(range(len(B)))
                             and all(c[u] == d[v] for u, v in enumerate(p))
                             and all(A[i][j] == B[p[i]][p[j]]
                                     for i, j in combinations(range(len(A)), 2)))
    except (ValueError, TypeError, IndexError, KeyError, OverflowError):
        return False


def _test():
    def check(a, b, count, c=None, d=None):
        r = solve(a, b, c, d)
        assert r["count"] == count and verify(a, b, r, c, d), (r, count)
        assert not verify(a, b, dict(r, count=count + 1), c, d)
        return r

    def graph(n, edges):
        a = [[0] * n for _ in range(n)]
        for u, v in edges:
            a[u][v] = a[v][u] = 1
        return a

    total = 0
    for n in range(5):
        pairs = list(combinations(range(n), 2))
        family = [graph(n, [e for e, bit in zip(pairs, bits) if bit])
                  for bits in product((0, 1), repeat=len(pairs))]
        for a, b in product(family, repeat=2):
            count = sum(all(a[i][j] == b[p[i]][p[j]] for i, j in pairs)
                        for p in permutations(range(n)))
            check(a, b, count)
            total += 1
    print("All labeled graph pairs through order four:", total)

    def ring(k, shift):
        return graph(3*k, [(i, i+k) for i in range(2*k)]
                     + [(i+2*k, (i+shift) % k) for i in range(k)])

    k = 64
    colors = [i // k for i in range(3*k)]
    check(ring(k, 1), ring(k, 3), k, colors, colors)
    check(ring(k, 1), ring(k, 2), 0, colors, colors)
    check(ring(k, 0), ring(k, 0), factorial(k), colors, colors)
    print("Covers with 64 sheets passed")

    # A uniform blowup of a cycle, with the two sides colored separately.
    a = graph(8, [(i, (i+1) % 8) for i in range(8)])
    b = graph(8, [(i, (i//4)*4 + (i+1) % 4) for i in range(8)])
    c = [i % 2 for i in range(8)]
    check(a, b, 0, c, c)
    r = check(a, a, 8, c, c)
    r["certificate"]["certificate"]["tables"][0][0][1] += 1
    assert not verify(a, a, r, c, c)
    blown = [[a[i//10][j//10] for j in range(80)] for i in range(80)]
    f = [x for x in c for _ in range(10)]
    r = check(blown, blown, 8 * factorial(10)**8, f, f)
    print("Blown-up cycle count and elimination work:", r["count"], r["work"])

    # Three four-element classes with cyclic or disconnected bipartite links.
    def chain(last):
        return graph(12, [(u+i*4, ((u+e) % 4)+(i+1)*4)
                          for i in range(2) for u in range(4) for e in (0, 1)]
                     + [(8+u, (u+e) % 4) for u in range(4) for e in (0, last)])

    c = [i // 4 for i in range(12)]
    r = check(chain(1), chain(2), 0, c, c)
    assert r["work"] > 0
    print("Negative residual check, elimination work:", r["work"])


if __name__ == "__main__":
    _test()
~~~

## charges.py

~~~python
"""Exact simultaneous determinant counts. Requires EngineArithmetic's graphs.py."""
from collections import Counter
from itertools import combinations, product
from math import factorial, gcd, isqrt, prod

import graphs


def _sides(m, n, edges):
    left, right = [set() for _ in range(m)], [set() for _ in range(n)]
    for i, j in edges:
        if not (type(i) is type(j) is int and 0 <= i < m and 0 <= j < n):
            raise ValueError("Invalid edge")
        if j in left[i]:
            raise ValueError("Repeated edge")
        left[i].add(j)
        right[j].add(i)
    return left, right


def _orders(p, side):
    sizes = Counter(map(frozenset, side)).values()
    free = sum(u < v for u in side for v in side)
    return (p**free * prod(p**k - p**i for k in sizes for i in range(k)),
            prod(map(factorial, sizes)))


def _eligible(source, target, parity):
    """Count labeled isomorphisms with optional inversion parity."""
    left, right = source
    m = len(left)
    domains = [[j for j, y in enumerate(t) if len(y) == len(x)]
               for s, t in zip(source, target) for x in s]
    sizes = list(map(len, domains))
    rules = []

    def pairs(i, j):
        return product(range(sizes[i]), range(sizes[j]))

    def rule(scope, rows):
        rules.append({"scope": scope, "allowed": list(rows)})

    for i in range(m):
        for j in range(m, len(domains)):
            rule([i, j], ([a, b] for a, b in pairs(i, j)
                          if (j-m in left[i]) ==
                          (domains[j][b] in target[0][domains[i][a]])))

    prev = None
    for offset, side in ((0, left), (m, right)):
        for h, k in combinations(range(len(side)), 2):
            i, j = offset+h, offset+k
            if set(domains[i]).intersection(domains[j]):
                rule([i, j], ([a, b] for a, b in pairs(i, j)
                              if domains[i][a] != domains[j][b]))
            weight = (len(side[h])*len(side[k]) if offset == 0
                      else len(side[h] & side[k]))
            if parity is None or (weight + len(side[0])) % 2 == 0:
                continue
            cur = len(sizes)
            sizes.append(2)
            scope = [i, j] + ([] if prev is None else [prev]) + [cur]
            rows = []
            for a, b in pairs(i, j):
                bit = int(domains[i][a] > domains[j][b])
                if prev is None:
                    rows.append([a, b, bit])
                else:
                    rows.extend(([a, b, 0, bit], [a, b, 1, 1-bit]))
            rule(scope, rows)
            prev = cur
    if parity is not None:
        if prev is None and parity:
            return 0
        if prev is not None:
            rule([prev], [[parity]])
    problem = {"kind": "graphs", "domains": sizes, "constraints": rules}
    result = graphs.solve(problem)
    if result is None or not graphs.verify(problem, result):
        raise ArithmeticError("Unverified isomorphism count")
    return result["certificate"]["count"]


def count(p, m, n, E, F, abc=(1, 1, 1)):
    """Prime field, positive side sizes, zero-based edge pairs in any order.

    Both tensors use lexicographic edge order. abc gives nonzero residues.
    Unequal edge counts give zero by convention.
    """
    if type(p) is not int or p < 2 or any(p % k == 0 for k in range(2, isqrt(p)+1)):
        raise ValueError("Prime field required")
    if not (type(m) is type(n) is int and min(m, n) > 0):
        raise ValueError("Positive dimensions required")
    a, b, c = abc
    if not all(type(x) is int and 1 <= x < p for x in (a, b, c)):
        raise ValueError("Nonzero residues required")
    source, target = _sides(m, n, E), _sides(m, n, F)
    for s, t in zip(source, target):
        if sorted(map(len, s)) != sorted(map(len, t)):
            return 0
    d, e = (len(s[0]) for s in source)
    h = p-1
    g = gcd(h, *(len(x)-len(s[0]) for s in source for x in s))
    z = pow(a, d, p)*pow(b, e, p)*c % p
    signs = [k for k in range(2) if pow((-1)**k * z, h//g, p) == 1]
    if not signs:
        return 0
    eligible = _eligible(source, target, None if len(signs) == 2 else signs[0])
    u, t = _orders(p, source[0])
    v, w = _orders(p, source[1])
    total, rem = divmod(eligible*u*v*g, t*w*h**3)
    if rem:
        raise ArithmeticError("Nonintegral count")
    return total


def _brute(p, edges):
    """Direct two-by-two calculation without the block formulas."""
    def det(cols):
        if not cols:
            return 1
        return sum((-1)**i * x * det([c[:i]+c[i+1:] for c in cols[1:]])
                   for i, x in enumerate(cols[0]) if x) % p

    gl = []
    for flat in product(range(p), repeat=4):
        matrix = [flat[:2], flat[2:]]
        if det(matrix):
            gl.append((matrix, det(matrix)))
    universe = tuple(product(range(2), repeat=2))
    histogram = Counter()
    for (A, a), (B, b) in product(gl, repeat=2):
        cols = [[A[i][k]*B[j][l] % p for k, l in universe] for i, j in edges]
        active = [k for k in range(4) if any(col[k] for col in cols)]
        if len(active) == len(edges):
            image = tuple(universe[k] for k in active)
            c = pow(det([[col[k] for k in active] for col in cols]), -1, p)
            histogram[image, (a, b, c)] += 1
    return histogram


def _test():
    trials = 0
    universe = tuple(product(range(2), repeat=2))
    for p in (2, 3, 5):
        for size in range(5):
            for E in combinations(universe, size):
                if p == 5 and E != ((0, 0), (1, 1)):
                    continue
                expected = _brute(p, E)
                for F in combinations(universe, size):
                    for abc in product(range(1, p), repeat=3):
                        observed = count(p, 2, 2, E, F, abc)
                        if observed != expected[F, abc]:
                            raise AssertionError((p, E, F, abc, observed, expected[F, abc]))
                        trials += 1
    matching = [(i, i) for i in range(3)]
    if count(3, 3, 3, matching, matching) != 48:
        raise AssertionError("Matching parity")
    print(trials, "direct histogram comparisons and one matching check passed")


if __name__ == "__main__":
    _test()
~~~

## bridge.py

~~~python
"""Transport a list of slices. Matrix conventions are in README.md."""
from math import prod
import coordinate as co
import charges
import graph_iso


def _complete(cols, p):
    """Complete the columns by unit vectors outside their pivot rows."""
    n = len(cols)
    _, pivots = co._reduce(co._transpose(cols), n, p)
    missing = [j for j in range(n) if j not in pivots]
    return [r + [int(i == j) for j in missing] for i, r in enumerate(cols)]


def _graph(m, n, edges):
    a = [[0]*(m+n) for _ in range(m+n)]
    for i, j in edges:
        a[i][m+j] = a[m+j][i] = 1
    return a


def _det(a, p):
    a = [r[:] for r in a]
    d = 1
    for i in range(len(a)):
        j = next(k for k in range(i, len(a)) if a[k][i])
        if i != j:
            a[i], a[j] = a[j], a[i]
            d = -d
        d = d*a[i][i] % p
        for r in a[i+1:]:
            t = r[i]*pow(a[i][i], -1, p) % p
            for k in range(i, len(a)):
                r[k] = (r[k] - t*a[i][k]) % p
    return d


def act(slices, maps, p):
    a, b, c = maps
    flat = [co._flat(co._mul(co._mul(a, s, p), co._transpose(b), p))
            for s in slices]
    return [co._reshape(r, len(b)) for r in co._mul(c, flat, p)]


def _solve(x, y, p, abc):
    m, n = len(x["left"]), len(x["right"])
    E, F = x["edges"], y["edges"]
    colors = [0]*m + [1]*n
    args = (_graph(m, n, E), _graph(m, n, F), colors, colors)
    r = graph_iso.solve(*args)
    if not graph_iso.verify(*args[:2], r, colors, colors):
        raise ArithmeticError("Residual count failed verification")
    if not r["count"]:
        return 0, None, 0 if abc else None
    f = r["witness"]
    u, v = f[:m], [j-m for j in f[m:]]
    pos = {e: i for i, e in enumerate(F)}
    d = len(x["coefficients"])
    w = [pos[u[i], v[j]] for i, j in E] + list(range(len(E), d))
    src = [x["left"], x["right"], _complete(x["coefficients"], p)]
    tgt = [y["left"], y["right"], _complete(y["coefficients"], p)]
    maps = []
    for a, b, perm in zip(src, tgt, (u, v, w)):
        bp = [[row[j] for j in perm] for row in b]
        maps.append(co._mul(bp, co._inverse(a, p), p))
    k = d-len(E)
    extensions = p**(k*len(E)) * prod(p**k-p**j for j in range(k))
    total = r["count"] * extensions
    for side in charges._sides(m, n, E):
        order, duplicates = charges._orders(p, side)
        total, rem = divmod(total*order, duplicates)
        if rem:
            raise ArithmeticError("Twin factor failed")
    fixed = None
    if abc:
        if k:
            fixed = total // (p-1)**3
        else:
            converted = [t*_det(a, p)*pow(_det(b, p), -1, p) % p
                         for t, a, b in zip(abc, src, tgt)]
            fixed = charges.count(p, m, n, E, F, converted)
    return total, maps, fixed


def solve(S, T, p, abc=None):
    """Return (ordinary count, ordinary witness, optional fixed count).

    Return None when neither slice space is coordinate. Both inputs must
    have the same positive dimensions. abc uses canonical nonzero residues.
    """
    x, y = co.recognize(S, p), co.recognize(T, p)
    if (len(S), len(S[0]), len(S[0][0])) != (len(T), len(T[0]), len(T[0][0])):
        raise ValueError("Expected equal dimensions")
    if abc is not None and (len(abc) != 3 or any(type(t) is not int or
                                                not 0 < t < p for t in abc)):
        raise ValueError("Expected three nonzero determinants")
    if x is None and y is None:
        return None
    if x is None or y is None:
        return 0, None, 0 if abc else None
    result = _solve(x, y, p, abc)
    if result[0]:
        if (any(co._inverse(a, p) is None for a in result[1]) or
                act(S, result[1], p) != [[[v % p for v in r] for r in s] for s in T]):
            raise ArithmeticError("Transporter failed on original entries")
    return result
~~~

## test_hidden.py

~~~python
"""Check the finite recognizer against exhaustive binary changes of bases."""

from itertools import permutations
from random import Random
from coordinate import recognize


def enlarge(space, x):
    return space | frozenset(v ^ x for v in space)


def subspaces(d):
    bases = {frozenset([0]): ()}
    for x in range(1, 1 << d):
        for space, basis in list(bases.items()):
            if x not in space:
                bases.setdefault(enlarge(space, x), basis + (x,))
    return bases


def frames(d):
    for vectors in permutations(range(1, 1 << d), d):
        space = frozenset([0])
        for x in vectors:
            space = enlarge(space, x)
        if len(space) == 1 << d:
            yield vectors


def signature(n, m, edges):
    return min(tuple(sorted((r[i], c[j]) for i, j in edges))
               for r in permutations(range(n)) for c in permutations(range(m)))


def det(a):
    if not a:
        return 1
    return sum((-1) ** i * x * det([r[:i] + r[i+1:] for r in a[1:]])
               for i, x in enumerate(a[0]))


def check(slices, p, cert):
    a, b, edges = cert["left"], cert["right"], cert["edges"]
    assert det(a) % p and det(b) % p
    assert len(cert["coefficients"]) == len(slices)
    for s, c in zip(slices, cert["coefficients"]):
        for i in range(len(a)):
            for j in range(len(b)):
                total = sum(t * a[i][u] * b[j][v] for t, (u, v) in zip(c, edges))
                assert (total - s[i][j]) % p == 0


def binary():
    sig = [signature(2, 3, [divmod(i, 3) for i in range(6) if mask >> i & 1])
           for mask in range(64)]
    positives = {}
    for a in frames(2):
        for b in frames(3):
            spaces = [frozenset([0])]
            for x in a:
                for y in b:
                    v = (x & 1) * y + (x >> 1) * (y << 3)
                    spaces += [enlarge(s, v) for s in spaces]
            for s, g in zip(spaces, sig):
                assert positives.setdefault(s, g) == g
    all_spaces = subspaces(6)
    assert len(all_spaces) == 2825
    for s, basis in all_spaces.items():
        slices = [[[(x >> (3*i + j)) & 1 for j in range(3)] for i in range(2)]
                  for x in (basis or [0])]
        cert = recognize(slices, 2)
        assert (cert is not None) == (s in positives)
        if cert:
            check(slices, 2, cert)
            assert signature(2, 3, cert["edges"]) == positives[s]
    print("Binary 2 by 3:", len(positives), "positive of", len(all_spaces))


def mixed():
    rng = Random(128)
    for p in (2, 3, 5, 7):
        for _ in range(50):
            n, m = rng.randrange(1, 6), rng.randrange(1, 6)
            edges = [(i, j) for i in range(n) for j in range(m) if rng.randrange(2)]

            def mix(a):
                for i in range(8 * len(a)):
                    if len(a) > 1:
                        j, k = rng.sample(range(len(a)), 2)
                        c = rng.randrange(p)
                        a[j] = [(x + c*y) % p for x, y in zip(a[j], a[k])]
                return a

            def frame(size):
                return mix([[int(i == j) for j in range(size)] for i in range(size)])

            a, b = frame(n), frame(m)
            generators = [[a[r][i] * b[s][j] for r in range(n) for s in range(m)]
                          for i, j in edges]
            slices = [[v[i:i+m] for i in range(0, n*m, m)]
                      for v in mix(generators + [[0] * (n * m)])]
            cert = recognize(slices, p)
            assert cert
            check(slices, p, cert)
            assert signature(n, m, edges) == signature(n, m, cert["edges"])
    print("Mixed and dependent: 200 passed")


if __name__ == "__main__":
    binary()
    mixed()
~~~

## test_bridge.py

~~~python
"""Run with assertions enabled. The optional arguments select a shard."""
from itertools import product
from collections import Counter
from random import Random
from sys import argv
from bridge import solve, act
from coordinate import recognize, _inverse, _eye


def cube(x):
    return [[list(x[4*k+2*i:4*k+2*i+2]) for i in range(2)] for k in range(2)]


def gl2(p):
    return [([[a, b], [c, d]], (a*d-b*c) % p)
            for a, b, c, d in product(range(p), repeat=4) if (a*d-b*c) % p]


def histogram(s, p):
    # Direct action on eight entries, independent of the reduction.
    counts = Counter()
    for (a, da), (b, db) in product(gl2(p), repeat=2):
        z = [[sum(a[i][x]*b[j][y]*r[x][y]
                  for x, y in product(range(2), repeat=2)) % p
              for i, j in product(range(2), repeat=2)] for r in s]
        for c, dc in gl2(p):
            key = tuple((u*x+v*y) % p for u, v in c for x, y in zip(*z))
            counts[key, (da, db, dc)] += 1
    return counts


def binary(first=0, step=1):
    xs = list(product(range(2), repeat=8))
    spaces = {x: recognize(cube(x), 2) is not None for x in xs}
    stats = Counter()
    for x in xs[first::step]:
        s = cube(x)
        brute = histogram(s, 2)
        for y in xs:
            answer = solve(s, cube(y), 2)
            n = brute[y, (1, 1, 1)]
            if not (spaces[x] or spaces[y]):
                assert answer is None
                stats["outside"] += 1
            else:
                assert answer is not None and answer[0] == n and bool(answer[1]) == bool(n)
                stats["yes" if n else "no"] += 1
    print(first, dict(stats), flush=True)


def ternary():
    tested = 0
    for x in ((0,)*8, (1, 0, 0, 0)*2, (1, 0, 0, 0, 0, 0, 0, 1),
              (1, 0, 0, 0, 0, 1, 0, 0)):
        s = cube(x)
        brute = histogram(s, 3)
        targets = sorted({y for y, abc in brute})
        for y in targets[::max(1, len(targets)//16)]:
            total = 0
            for abc in product((1, 2), repeat=3):
                n, maps, fixed = solve(s, cube(y), 3, abc)
                assert fixed == brute[y, abc]
                total += fixed
                tested += 1
            assert n == total
    print("Ternary determinant comparisons:", tested)


def rectangular():
    r = Random(713)
    for p in (2, 3, 5, 7):
        def change(n):
            m = _eye(n)
            for _ in range(4*n):
                i, j = r.sample(range(n), 2)
                m[i] = [(x+y) % p for x, y in zip(m[i], m[j])]
            assert _inverse(m, p)
            return m

        for _ in range(12):
            e = r.sample(list(product(range(3), range(4))), r.randrange(1, 7))
            s = [[[int((i, j) == a) for j in range(4)] for i in range(3)]
                 for a in e+[None, None]]
            t = act(s, [change(n) for n in (3, 4, len(s))], p)
            n, maps, fixed = solve(s, t, p, (1, 1, 1))
            assert fixed and fixed*(p-1)**3 == n and n == solve(s, s, p)[0]
    print("Rectangular mixed pairs: 48")


if __name__ == "__main__":
    if len(argv) == 1:
        binary()
        ternary()
        rectangular()
    elif argv[1] == "odd":
        ternary()
        rectangular()
    else:
        binary(int(argv[1]), int(argv[2]))
~~~
