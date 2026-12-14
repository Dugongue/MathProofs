"""Finite consistency tests. Run with standard Python 3 and assertions enabled."""
from fractions import Fraction as F
from itertools import combinations, product


def marker_tests():
    cases = 0
    for t in range(2, 22, 2):
        L = 3*t - 3
        s = L + 2
        walks = {0}
        for _ in range(L):
            walks = {(v+d) % s for v in walks for d in (-1, 1)}
        assert walks == set(range(1, s))
        assert L % 2 == 1 and s == 3*t-1
    # Explicit colorings after every single-edge deletion, including cross edges.
    for t in (2, 4, 6):
        lens = [5+2*i for i in range(t)]
        V = [(i, a) for i, n in enumerate(lens) for a in range(n)]
        edges = [(x, y) for x, y in combinations(V, 2)
                 if x[0] != y[0] or (y[1]-x[1]) in (1, lens[x[0]]-1)]
        assert len({sum((i, 0) in e for e in edges) for i in range(t)}) == t
        for x, y in edges:
            c = {}
            i, a = x
            j, b = y
            for k, n in enumerate(lens):
                if k not in (i, j):
                    for p in range(n):
                        c[k, p] = (k, 2 if p == 0 else p % 2)
            if i == j:
                start = b if b == a+1 else a
                for p in range(lens[i]):
                    c[i, (start+p) % lens[i]] = (i, p % 2)
            else:
                for k, v in (x, y):
                    c[k, v] = (-1, 0)
                    for p in range(1, lens[k]):
                        c[k, (v+p) % lens[k]] = (k, p % 2)
            assert len(set(c.values())) == 3*t-1
            assert [e for e in edges if c[e[0]] == c[e[1]]] == [(x, y)]
            cases += 1
    print("Cycle walk tests passed for 10 lengths and", cases, "edge deletions.")


def det(x, y, z):
    return (y[0]-x[0])*(z[1]-x[1]) - (y[1]-x[1])*(z[0]-x[0])


def draw(n, edges):
    points, vertices, triples = [], [], set()
    for i in range(n):
        # A new vertex on a parabola avoids finitely many old secants.
        t = 0
        while (t, t*t) in points or any(not det(a, b, (t, t*t))
                                        for a, b in combinations(points, 2)):
            t += 1
        vertices.append(len(points))
        points.append((t, t*t))
        for j in range(i):
            if (j, i) not in edges:
                continue
            u, v = vertices[j], vertices[i]
            t = 2
            while True:
                z = tuple((1-t)*a+t*b for a, b in zip(points[u], points[v]))
                if z not in points and all(det(points[a], points[b], z)
                        for a, b in combinations(range(len(points)), 2)
                        if (a, b) != (u, v)):
                    break
                t += 1
            triples.add((u, v, len(points)))
            points.append(z)
    assert triples == {r for r in combinations(range(len(points)), 3)
                       if not det(*(points[k] for k in r))}


def metric_tests():
    # Eighth powers at rational points determine the exact fourth coefficient.
    nodes = [F(k, 8) for k in range(9)]
    weights = []
    for s in nodes:
        p = [F(1)]
        for t in nodes:
            if s == t:
                continue
            row = [F(0)] * (len(p)+1)
            for i, c in enumerate(p):
                row[i] -= c*t/(s-t)
                row[i+1] += c/(s-t)
            p = row
        weights.append(p[4])
    for a, b, digit in product([F(1, 2**i) for i in range(8)],
                                [F(1, 2**i) for i in range(8)], range(3)):
        eps = F(1, 1024)
        coef = sum(w*((1+t*t)**4+eps*(a+b*t**8+digit*min(a,b)*t**4))
                   for t, w in zip(nodes, weights))
        assert (coef-6)/eps == digit*min(a,b)
    for d in (F(1,2), F(1,32), F(1,256)):
        def f(x):
            return x+d*(1-abs(x))
        grid = [F(i,16) for i in range(-16,17)]
        assert max(abs(abs(f(x)-f(y))-abs(x-y)) for x, y in product(grid, repeat=2)) == d
        assert f(0)-(f(1)+f(-1))/2 == d
    print("192 rational mixed-coefficient tests and 3 sharp interval examples passed.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Please enable Python assertions")
    marker_tests()
    pairs = list(combinations(range(5), 2))
    for bits in product(range(2), repeat=len(pairs)):
        draw(5, {e for e, bit in zip(pairs, bits) if bit})
    print("Exact drawings verified for all 1024 simple labelled graphs on 5 vertices.")
    metric_tests()
