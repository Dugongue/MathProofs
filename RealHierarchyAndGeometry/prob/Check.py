"""Finite exact checks of the recurrence and transience examples. Python 3."""
from itertools import combinations
from math import gcd


def subsets(items):
    items = tuple(items)
    for r in range(1, len(items) + 1):
        yield from map(frozenset, combinations(items, r))


def binary_rank(columns):
    pivots = {}
    for v in columns:
        while v:
            k = v.bit_length()
            if k not in pivots:
                pivots[k] = v
                break
            v ^= pivots[k]
    return len(pivots)


def order_betti(faces):
    # Simplicial homology of chains of nonempty faces.
    chains = [(s,) for s in faces]
    result = []
    previous_rank = 0
    while chains:
        row = {s: i for i, s in enumerate(chains)}
        following = [c + (s,) for c in chains for s in faces if c[-1] < s]
        rank = binary_rank(
            sum(1 << row[c[:i] + c[i + 1:]] for i in range(len(c)))
            for c in following
        )
        result.append(len(chains) - previous_rank - rank)
        previous_rank = rank
        chains = following
    return result


def cross(a, b):
    return tuple(a[i-2]*b[i-1] - a[i-1]*b[i-2] for i in range(3))


def dot(a, b):
    return sum(x*y for x, y in zip(a, b))


def direction(v):
    h = gcd(*v)
    if not h:
        return None
    if next(x for x in v if x) < 0:
        h = -h
    return tuple(x//h for x in v)


def circuits(vectors):
    # Positive affine circuits through zero of rank at most two.
    for a, b in combinations(vectors, 2):
        if direction(a) == direction(b) and dot(a, b) < 0:
            yield frozenset((a, b))
    for a, b, c in combinations(vectors, 3):
        n = cross(a, b)
        if not dot(n, c) and dot(n, cross(b, c)) > 0 and dot(n, cross(c, a)) > 0:
            yield frozenset((a, b, c))


def planes(s):
    return {n for a, b in combinations(s, 2) if (n := direction(cross(a, b)))}


def support_model(vectors):
    # A support is exactly realizable iff it is a union of supports of
    # extreme points of the centered law polytope. Retain ranks <= 2.
    minimal = set(circuits(vectors))
    return {s for s in subsets(vectors)
            if len(planes(s)) <= 1
            and frozenset().union(*(u for u in minimal if u <= s)) == s}


def graph_model(vectors):
    lines = {direction(v) for v in vectors if any(
        direction(w) == direction(v) and dot(w, v) < 0 for w in vectors)}
    # Plane interior test: both sides of every line through a listed
    # direction in that plane must occur.
    active = set()
    for n in planes(vectors):
        inside = [v for v in vectors if dot(v, n) == 0]
        if all(min(dot(cross(v, w), n) for w in inside) < 0 <
               max(dot(cross(v, w), n) for w in inside) for v in inside):
            active.add(n)
    faces = {frozenset([(0, u)]) for u in lines}
    faces.update(frozenset([(1, n)]) for n in active)
    faces.update(frozenset([(0, u), (1, n)]) for u in lines for n in active
                 if dot(u, n) == 0)
    return faces


def padded(v):
    return v + [0] * (10 - len(v))


def reflection_example():
    # The probability tetrahedron is the join of translation and reflection
    # edges. Cut each edge at its midpoint and retain transient face interiors.
    edges = (("a", "m"), ("m", "b"))
    other = (("c", "n"), ("n", "d"))
    faces = {f for e in edges for h in other for f in subsets(e + h)
             if f.intersection("cd") or (not f.intersection("cnd")
                                         and f.intersection("ab"))}
    assert order_betti(faces)[:2] == [1, 1]
    assert sum(order_betti(faces)[2:]) == 0


def rotate(v, power):
    for _ in range(power % 8):
        v = (-v[3], *v[:3])
    return v


def multiply(a, b):
    x, h = a
    y, k = b
    return tuple(i+j for i, j in zip(x, rotate(y, h))), (h+k) % 8


def test_gadgets():
    zero = (0, 0, 0, 0)
    identity = (zero, 0)
    p, q = (zero, 1), ((1, 0, 0, 0), 7)
    for g in (p, q):
        x = identity
        for i in range(8):
            x = multiply(x, g)
            assert (x == identity) == (i == 7)
    z = multiply(q, p)
    for i in range(4):
        assert z == (tuple(int(j == i) for j in range(4)), 0)
        z = multiply(multiply(p, z), (zero, 7))
    distances = set()
    for i, j in combinations(range(80), 2):
        d = 2**j - 2**i
        assert d not in distances and (d & -d) == 2**i
        distances.add(d)


if __name__ == "__main__":
    xs = ((1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1),
          (0, 0, -1), (-1, -1, 0), (0, -1, -1), (1, 1, 1))
    count = 0
    for s in subsets(xs):
        left = order_betti(support_model(s))
        right = order_betti(graph_model(s))
        assert padded(left) == padded(right), (s, left, right)
        count += 1
    reflection_example()
    test_gadgets()
    print(count, "abelian step sets, reflection loop and group checks passed")
