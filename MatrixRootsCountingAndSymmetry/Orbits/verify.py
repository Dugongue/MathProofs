"""Exact arithmetic verification for A052281 and its stabilizer refinement. Run with Python 3.10+ without -O."""

from itertools import permutations, product, combinations
from functools import cache
from collections import Counter
from math import gcd

def vec(b, c, d, e, f, g):
    """Return the ten upper triangular entries in row-major order."""
    return (0, b, c, d, c + d - e - f, e, f, b + d - e - g, g, b + c - f - g)
basis = tuple((vec(*(int(i == j) for i in range(6))) for j in range(6)))

def restrict(R, H):
    """Intersect the defining zero faces with a subface, dropping full faces."""
    return tuple(sorted({h & R for h in H if h & R != R}))

def clip(R, H, i, j):
    """Intersect a closed cone with coordinate i >= coordinate j."""
    P = {u for u in R if u[i] > u[j]}
    N = {u for u in R if u[i] < u[j]}
    if not N:
        return (R, H)
    if not P:
        r = R - N
        return (r, restrict(r, H))
    parents = {u: (u,) for u in R - N}
    for u, v in product(P, N):
        C = R
        for h in H:
            if u in h and v in h:
                C = C & h
        if len(C) > 2:
            continue
        w = tuple(((v[j] - v[i]) * a + (u[i] - u[j]) * b for a, b in zip(u, v)))
        d = gcd(*w)
        parents[tuple((x // d for x in w))] = (u, v)
    r = frozenset(parents)
    F = [frozenset((w for w, a in parents.items() if all((z in h for z in a)))) for h in H]
    return (r, restrict(r, F + [r - P]))

def faces(R, H):
    """Enumerate every face via intersections of defining zero faces."""
    seen = {R}
    queue = [R]
    for f in queue:
        for h in H:
            if h & f not in seen:
                queue.append(h & f)
                seen.add(h & f)
    return queue

def mat(i, j):
    """Index of the symmetric entry (i,j) in the compressed array."""
    i, j = sorted((i, j))
    return (0, 4, 7, 9)[i] + j - i
ids = range(4)
standard = [mat(i, j) for i in ids for j in ids]
orders = list(permutations(ids))
tests = [[(x, mat(i, j)) for x, (i, j) in zip(standard, product(p, q)) if x != mat(i, j)] for p, q in product(orders, repeat=2)]
counts = Counter()

def split(R, H):
    """Partition the relative interior and report canonical pieces and stabilizer orders."""
    stabilizer = 0
    for test in tests:
        for i, j in test:
            P = any((v[i] > v[j] for v in R))
            N = any((v[i] < v[j] for v in R))
            if P and N:
                a, h = clip(R, H, i, j)
                b, k = clip(R, H, j, i)
                yield from split(a, h)
                yield from split(b, k)
                yield from split(a & b, restrict(a & b, h))
                return
            if P:
                return
            if N:
                break
        else:
            stabilizer += 1
    yield (R, H, stabilizer)

def triang(R, H):
    """Partition a relative interior into open simplicial cones."""
    if not R:
        yield ()
        return
    v = min(R, key=lambda x: (sum(x[:4]), x))
    for face in faces(R, H):
        if v in face:
            continue
        if any((v in h and face <= h for h in H)):
            continue
        for t in triang(face, restrict(face, H)):
            yield ((v,) + t)
R = frozenset(basis)
H = [R - {v} for v in R]
for i, j in [(4, 0), (7, 0), (9, 0), (2, 1), (3, 2)]:
    R, H = clip(R, H, i, j)
print(len(R), len(faces(R, H)), flush=True)
simp = []
for r in faces(R, H):
    for c, h, st in split(r, restrict(r, H)):
        counts[len(c)] += 1
        simp.extend(((t, st) for t in triang(c, h)))
print(counts, len(simp), Counter((len(s) for s, st in simp)), sorted(set((sum(v[:4]) for s, st in simp for v in s))), flush=True)

@cache
def det(M):
    if not M:
        return 1
    return sum(((-1) ** i * a * det(tuple((r[:i] + r[i + 1:] for r in M[1:]))) for i, a in enumerate(M[0]) if a))

def degree(v):
    return sum(v[:4])

def fundamental(s):
    """Degrees of lattice points with ray coefficients in (0,1]."""
    k = len(s)
    M = [tuple((v[i] for v in s)) for i in (1, 2, 3, 5, 6, 8)]
    D = gcd(*(det(A) for A in combinations(M, k)))
    assert D > 0
    points = [(0,) * k]
    d = 1
    while d < D:
        p = next((i for i in range(2, D + 1) if D // d % i == 0))
        new = []
        for u in points:
            for a in product(range(p), repeat=k):
                y = tuple((x + d * z for x, z in zip(u, a)))
                if all((sum((x * z for x, z in zip(row, y))) % (d * p) == 0 for row in M)):
                    new.append(y)
        d *= p
        points = new
    for u in points:
        t = sum(((z or D) * degree(v) for z, v in zip(u, s)))
        assert t % D == 0
        yield (t // D)

def den(s):
    return Counter([4] + [degree(v) for v in s])
target = Counter([1, 3, 3, 4, 4, 6, 9])
common = target.copy()
for s, st in simp:
    common |= den(s)

def clear(poly, extra):
    """Multiply a coefficient vector by the specified binomial factors."""
    for h in extra.elements():
        poly = [x - y for x, y in zip(poly + [0] * h, [0] * h + poly)]
    return poly
total = [0] * (1 + sum(common.elements()))
stats = Counter()
refined = {}
for s, st in simp:
    assert st > 0 and 576 % st == 0
    row = refined.setdefault(st, [0] * len(total))
    pts = list(fundamental(s))
    stats[len(pts)] += 1
    f = [0] * (max(pts) + 1)
    for j in pts:
        f[j] += 1
    for j, x in enumerate(clear(f, common - den(s))):
        total[j] += x
        row[j] += x
print(common, stats, total)
P = [1, 0, 2, 1, 8, 9, 23, 23, 43, 42, 60, 59, 70, 65, 76, 59, 64, 48, 45, 28, 33, 15, 17, 9, 6, 3, 1]
check = clear(P, common - target)
assert total == check + [0] * (len(total) - len(check))
print('Verified A052281.')
weighted = [sum((c[j] * (576 // h) for h, c in refined.items())) for j in range(len(total))]

def reduce_poly(c):
    """Cancel available binomial factors by exact coefficient division."""
    deno = common.copy()
    c = c.copy()
    for h in sorted(common.elements(), reverse=True):
        q = c.copy()
        for j in range(h, len(q)):
            q[j] += q[j - h]
        if not any(q[-h:]):
            deno[h] -= 1
            c = q[:-h]
    while c and c[-1] == 0:
        c.pop()
    return (list(deno.elements()), c)
for h, c in sorted(refined.items()):
    print(h, reduce_poly(c))
print('Labelled', reduce_poly(weighted))
Q = [1,24,113,622,2183,6518,13735,23522,36480,50307,62952,74017,80849,84607,
     86473,82583,72583,65640,52613,38832,31038,22545,14922,12225,7746,5655,3144,1191]
assert sorted(refined) == [1,2,3,4,6,8,24,32,36,576]
assert reduce_poly(refined[36]) == ([4,9], [0]*9+[1])
assert reduce_poly(weighted) == ([3,3,4,4,6,9,2], Q)
print("Verified stabilizer refinement and labelled count.")
