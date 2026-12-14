"""Finite tests for graph-encoded tensor catalysts. Use Python 3.10+ without -O."""
from itertools import combinations
from math import isqrt

if not __debug__:
    raise SystemExit("Run with assertions enabled.")


def spaces(n):
    """Build all subspaces by separating the last coordinate."""
    result = [frozenset({0})]
    for i in range(n):
        expanded = []
        for h in result:
            for x in range(1 << i):
                coset = frozenset(x ^ y for y in h)
                if min(coset) == x:
                    expanded.append(h.union((1 << i) | z for z in coset))
        result += expanded
    assert len(result) == len(set(result))
    assert len(result) == [1, 2, 5, 16, 67, 374][n]
    return result


def edgesets(edges):
    for mask in range(1, 1 << len(edges)):
        yield [e for i, e in enumerate(edges) if mask >> i & 1]


def test_marks(n):
    groups = sorted(spaces(n), key=len, reverse=True)
    mult = {}
    for h in groups:
        mult[h] = (1 if len(h) == 1 << n else 0) - sum(
            v for k, v in mult.items() if h < k)
    coeff = {h: len(h)*v for h,v in mult.items()}
    pos_size = sum((1 << n)//len(h)*v for h,v in coeff.items() if v > 0)
    if n == 2:
        assert pos_size == 12  # twice the six-dimensional relation
    for h in groups:
        # count the cosets fixed by every element of h
        diff = 0
        for k, v in coeff.items():
            fixed = 0
            for x in range(1 << n):
                orbit = {x ^ y for y in k}
                if min(orbit) == x and all((x ^ z) in orbit for z in h):
                    fixed += 1
            diff += v*fixed
        assert diff == ((1 << n) if len(h) == 1 << n else 0)
    return pos_size


def components(s, edges):
    parts = []
    while s:
        p = s & -s
        while True:
            old = p
            for e in edges:
                if e & s == e and e & p:
                    p |= e
            if p == old:
                break
        parts.append(p)
        s ^= p
    return parts


def span_of_components(parts):
    h = {0}
    for p in parts:
        h |= {x ^ p for x in h}
    return frozenset(h)


def test_subspaces(n, graphs):
    edges = [e for e in range(1 << n) if e.bit_count() >= 2
             and (not graphs or e.bit_count() == 2)]
    tests = [(h, {e for e in edges if len({x & e for x in h}) == (1 << e.bit_count())})
             for h in spaces(n)]
    cases = 0
    for es in edgesets(edges):
        tau = min(mask.bit_count() for mask in range(1 << n)
                  if all(mask & e for e in es))
        allowed = [h for h,bad in tests if bad.isdisjoint(es)]
        optimum = max(map(len, allowed))
        assert optimum == (1 << (n-tau))
        assert all((1 << n)//len(h) % (1 << tau) == 0 for h in allowed)
        if graphs:
            calculated = set()
            for s in range(1 << n):
                parts = components(s, es)
                if len(parts) == n-tau:
                    calculated.add(span_of_components(parts))
            assert calculated == {h for h in allowed if len(h) == optimum}
        cases += 1
    return cases


def independent(n, es):
    return [s for s in range(1 << n) if all(s & e != e for e in es)]


def test_count(n, es):
    corona = es + [(1 << j) | (1 << (j+n)) for j in range(n)]
    brute = sum(len(components(s, corona)) == n for s in range(1 << (2*n)))
    assert brute == sum(2**s.bit_count() for s in independent(n, es))
    # At n <= 2 form the actual graph with b extra leaves at every vertex.
    if n <= 2:
        b = 2*n+1
        expanded = es + [(1 << j) | (1 << (n+j*b+k))
                         for j in range(n) for k in range(b)]
        value = sum(2**s.bit_count() for s in independent(n*(b+1), expanded))
        for j in reversed(range(n+1)):
            value, digit = divmod(value, 3**b)
            assert digit == 2**j*sum(s.bit_count() == j for s in independent(n, es))
        assert value == 0


def labels(size):
    primes = []
    for p in range(17, 100000, 8):
        if any(p % j == 0 for j in range(2, isqrt(p)+1)):
            continue
        if all(pow(p,(q-1)//2,q)==1 for q in primes):
            assert all(pow(q,(p-1)//2,p)==1 for q in primes)
            primes.append(p)
            if len(primes) == size:
                return primes
    raise AssertionError("Insufficient labels")


print("Signed relation dimensions", [test_marks(n) for n in range(2,5)])
print("Hypergraphs", sum(test_subspaces(n,False) for n in range(2,5)))
print("Graphs", sum(test_subspaces(n,True) for n in range(2,6)))
cases = 0
for n in range(1,5):
    edges = [(1 << a) | (1 << b) for a,b in combinations(range(n),2)]
    for es in [[], *edgesets(edges)]:
        test_count(n,es)
        cases += 1
print("Corona identities", cases)
print("Compatible primes", labels(7))

# Direct exhaustive lifts to the bipartite input for small graphs.
for n in range(2,4):
    edges = [(1 << i) | (1 << j) for i,j in combinations(range(n),2)]
    for es in edgesets(edges):
        new = [(1 << (n + k*(n+1) + j)) | (1 << i)
               for k,e in enumerate(es) for j in range(n+1)
               for i in range(n) if e & (1 << i)]
        total = len(independent(n+(n+1)*len(es), new))
        assert total % (1 << (n+1)) == len(independent(n, es))
print("Bipartite lifts passed.")
