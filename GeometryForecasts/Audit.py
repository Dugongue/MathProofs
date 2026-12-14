"""Independent finite checks for the complex decision problem. Standard library.
Run with python -B Audit.py, with the archived BorderChecks.py in this directory.
All field computations are exact. Rank modulo a prime is a lower bound over Q.
"""
from itertools import combinations, product, combinations_with_replacement as cwr
from collections import defaultdict, Counter
from math import comb
from pathlib import Path
from hashlib import sha256
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError("Enable Python assertions.")
here = Path(__file__).resolve().parent
assert sha256((here / "BorderChecks.py").read_bytes()).hexdigest() == (
    "84bd1d824d7fdda3c2b37b8331072f208fa39115153d0f69bfdc6abfac1a6264")
import BorderChecks as original


def subsets(items):
    items = list(items)
    for i in range(len(items)+1):
        yield from map(frozenset, combinations(items, i))


def rank_mod(rows, p=1000003):
    """Sparse exact rank by elimination. Keys are arbitrary comparable objects."""
    table = {}
    for row in rows:
        v = {i: x % p for i, x in row.items() if x % p}
        while v:
            i = max(v)
            x = v[i]
            if i not in table:
                y = pow(x, -1, p)
                table[i] = {j: y*a % p for j, a in v.items()}
                break
            for j, a in table[i].items():
                z = (v.get(j, 0) - x*a) % p
                if z:
                    v[j] = z
                else:
                    v.pop(j, None)
    return len(table)


def independent_graph(m, graph):
    # Build the forbidden pairs globally. A dummy has slot zero.
    parts = [tuple(range(4*i+1, 4*i+5)) for i in range(2*m)]
    parts.append((8*m+1, 8*m+2))
    bad = set()
    for part in parts:
        bad.update(combinations(part, 2))
    for offset, selector in zip((0, m), parts[-1]):
        for x, y in graph:
            for color in (1, 2, 3):
                bad.add((parts[offset+x][color], parts[offset+y][color]))
        for i in range(m):
            bad.add((parts[offset+i][0], selector))
    return parts, set(combinations(range(1, 8*m+3), 2)) - bad


def graph_tests():
    count = no = 0
    for m in range(1, 6):
        for graph in subsets(combinations(range(m), 2)):
            parts, edges = independent_graph(m, graph)
            rawparts, rawedges = original.compatible_graph(m, graph)
            assert [tuple(g) for g in rawparts] == parts and rawedges == edges
            assert len(edges) == 32*m*m-2*m-6*len(graph)
            # Test as a graph coloring via partitions into independent sets.
            verts = frozenset(range(m))
            stable = {s for s in subsets(verts) if not any(
                      e in graph for e in combinations(sorted(s), 2))}
            colorable = any(verts-a-b in stable for a in stable for b in stable)
            # Look for any active assignment extending the selector alone.
            for b in (0, 1):
                options = [[x for x in part if (x, parts[-1][b]) in edges]
                           for part in parts[b*m:b*m+m]]
                found = any(all(e in edges for e in combinations(c, 2))
                            for c in product(*options))
                assert found == colorable
            count += 1
            no += not colorable
    print("Labelled graphs through order 5:", count, "yes", count-no, "no", no)


def square(s):
    return {ij: 1 for ij in product((0, *s), repeat=2)}


def check_slice(M, parts, edges):
    k = len(parts)
    for (i, j), value in M.items():
        assert M.get((j, i), 0) == value
        if 0 < i < j:
            assert (i, j) in edges
    sums = []
    q = {v: M.get((0, v), 0) for g in parts for v in g}
    for i, x in q.items():
        assert M.get((i, i), 0) == x
    e = M.get((0, 0), 0)
    for i, j in edges:
        w = M.get((i, j), 0)
        q[i] -= w
        q[j] -= w
        e -= w
    sums = [sum(q[i] for i in g) for g in parts]
    assert len(set(sums)) == 1 and 2*k*e == (k+1)*sum(sums)


def full_tangent(s, n):
    # Derivative in the FULL nonsymmetric Segre chart, without imposing
    # any defining equations by hand. Test independence modulo W below.
    for i in range(1, n):
        yield {(i, j): 1 for j in (0, *s)}
        yield {(j, i): 1 for j in (0, *s)}


def four_vertex(deleted):
    graph = set(combinations(range(4), 2))
    if deleted:
        graph.remove((0, 1))
    parts, edges = independent_graph(4, graph)
    k = len(parts)
    n = 1+sum(map(len, parts))
    W = list(original.forms(4, graph))
    r = len(W)
    for M in W:
        check_slice(M, parts, edges)
    assert rank_mod(W) == r == len(edges)+n-k
    # Enumerate EVERY support with at most one vertex in each part.
    # Non-cliques violate a linear zero entry. Evaluate (1) on the rest
    # using raw edges rather than a factored expression in cardinality.
    points = []
    counts = Counter()
    attempted = 0
    for choices in product(*[(0,)+p for p in parts]):
        attempted += 1
        s = tuple(filter(bool, choices))
        if any(e not in edges for e in combinations(s, 2)):
            continue
        counts[len(s)] += 1
        q = {i: 1 for i in s}
        c = 1
        for i, j in combinations(s, 2):
            c -= 1
            q[i] -= 1
            q[j] -= 1
        residual = 2*k*c-(k+1)*sum(q.values())
        assert residual == (len(s)-2)*(len(s)-k)
        if residual == 0 and len({sum(q.get(i, 0) for i in p) for p in parts}) == 1:
            points.append(s)
    assert attempted == 3*5**8
    assert {s for s in points if len(s)==2} == edges
    assert {len(s) for s in points} == ({2, k} if deleted else {2})
    for s in points:
        check_slice(square(s), parts, edges)
    assert rank_mod(square(s) for s in points) == (r if deleted else len(edges))
    # In no instance check all collision sites. Sample full cliques on yes.
    tests = points if not deleted else [s for s in points if len(s)==k][:10]
    for s in tests:
        assert rank_mod(W + list(full_tangent(s, n))) == r+2*(n-1)
    print("K4"+("-edge" if deleted else ""), "N", n, "r", r,
          "assignments", attempted, "cliques by size", sorted(counts.items()),
          "rank-one points", len(points), "full tangent tests", len(tests))
    if not deleted:
        # Compressed triangular certificate. The coefficient of the original
        # support is tested above on every clique. See audit for the proof.
        d = (k+1)//2
        assert max(counts) <= 2*(d-1)
        assert all((i-2)*(i-k) for i in counts if i != 2)
        print("Degree", d, "raw monomials", comb(r+d-1, d),
              "support classes", sum(counts.values()), "survivors", counts[2])


def h(slices, n, d):
    """Raw Macaulay matrix of all 2 x 2 minors of a matrix of linear forms."""
    r = len(slices)
    variables = range(r)
    M = defaultdict(list)
    for t, matrix in enumerate(slices):
        for ij, v in matrix.items():
            M[ij].append((t, v))
    def rows():
        for a, b in combinations(range(n), 2):
            for i, j in combinations(range(n), 2):
                q = defaultdict(int)
                for x, y, sign in ((i,j,1),(j,i,-1)):
                    for u, s in M[a,x]:
                        for v, t in M[b,y]:
                            q[tuple(sorted((u, v)))] += sign*s*t
                q = {i:x for i,x in q.items() if x}
                if q:
                    for mon in cwr(variables, d-2):
                        yield {tuple(sorted(m+mon)):x for m, x in q.items()}
    return comb(r+d-1, d)-rank_mod(sorted(rows(), key=len))


def small_sections():
    # These toy multipartite sections directly test the polynomial proof.
    # All parts are singletons. There is one q coordinate across all parts.
    count = 0
    for k in (3, 5):
        pairs = list(combinations(range(1, k+1), 2))
        for edges in subsets(pairs):
            W = [square(e) for e in sorted(edges)]
            W.append({(0,0): k+1} | {ij: 2 for i in range(1, k+1)
                                     for ij in [(0,i), (i,0), (i,i)]})
            assert h(W, k+1, (k+1)//2) == len(edges)+int(len(edges)==len(pairs))
            count += 1
    print("Raw degree 2 and 3 matrix tests, singleton parts:", count)
    # A limit of rescaled secants can give a tangent line meeting Segre
    # at only one point. This must NOT pass as a two-term obstruction.
    pencil = [{(0,0):1}, {(0,1):1, (1,0):1}]
    for d in range(2, 10):
        assert h(pencil, 2, d) == 2
    print("Double-point negative control passed in degrees 2 through 9.")
    # Full published selector construction at m=1. Many more rank-one
    # points than the slice dimension, so h can exceed r.
    W = list(original.forms(1, set()))
    value = h(W, 11, 2)
    assert value >= len(W)
    print("One-vertex selector example, h(2) mod 1000003:", value, "r:", len(W))


def constants():
    # Bounds valid even at N=1. Test the exact normalized coefficients.
    a = F(1,1000)
    b = F(1,100000)
    assert b < F(1,2) and 4*b <= a
    assert 1-3*a >= F(1,2)
    assert 2*(2*a)+2*a <= 6*a
    assert 12*a < F(1,2) and 14*a < F(1,2)
    assert 12*a*2 + 14*a + 4*b <= 40*a
    assert 4*40*a < 1 and 1-26*a > F(1,2)
    assert 2*(6*a+7*a) < 1
    print("Numerical slack checks passed.")


if __name__ == "__main__":
    graph_tests()
    small_sections()
    four_vertex(False)
    four_vertex(True)
    constants()
