"""Finite consistency tests. Run with Python 3.10 or later and assertions enabled."""
from itertools import combinations, permutations, product
from math import comb
from functools import lru_cache

if not __debug__:
    raise RuntimeError("Enable assertions")

def subs(s):
    return [a for a in range(8) if not a & ~s]

def check(rows):
    answers = {}
    for s in range(8):
        ans = 0
        for i in range(3):
            if s >> i & 1:
                ans |= rows[i]
        answers[s] = ans
    mu = max(min(t.bit_count() for t in subs(s) if answers[t] == answers[s])
             for s in range(8))
    private = max(s.bit_count() for s in range(8) if all(
        answers[s] != answers[s ^ (1 << i)] for i in range(3) if s >> i & 1))
    assert mu == private
    @lru_cache(None)
    def steps(a):
        return max([0] + [1 + steps(a | r) for r in rows if r & ~a])
    tau = steps(0)
    def witness(xs, ys, induced):
        return all(bool((rows[x] >> ys[j]) & 1) == (i == j)
                   for i, x in enumerate(xs)
                   for j in range(0 if induced else i, len(ys)))
    for induced, bound in [(True, mu), (False, tau)]:
        assert bound == max(n for n in range(4)
            if any(witness(xs, ys, induced) for xs in permutations(range(3), n)
                   for ys in permutations(range(3), n)))
    for p in range(8):
        good = all(bool(s & p) == bool(t & p) for s in range(8)
                   for t in range(8) if answers[s] == answers[t])
        cert = all(rows[i] & ~answers[7 ^ p] for i in range(3) if p >> i & 1)
        assert good == cert

for rows in product(range(8), repeat=3):
    check(rows)
print("All 512 binary relations on 3 by 3 and 4096 rule predicates passed.")

# Vandermonde change of coordinates. Test all complement pairs modulo 101.
prime = 101
def reduce_rows(a):
    a = [list(row) for row in a]
    k = 0
    for j in range(len(a[0])):
        ix = next((i for i in range(k, len(a)) if a[i][j] % prime), None)
        if ix is None:
            continue
        a[ix], a[k] = a[k], a[ix]
        fac = pow(a[k][j], -1, prime)
        a[k] = [z * fac % prime for z in a[k]]
        for i in range(len(a)):
            if i != k:
                a[i] = [(u - a[i][j] * v) % prime for u, v in zip(a[i], a[k])]
        k += 1
        if k == len(a):
            break
    return a, k

for r in range(1, 5):
    cols = range(1, 2*r+1)
    graphs = {}
    for s in combinations(cols, r):
        a, k = reduce_rows([[pow(x, i, prime) for i in range(2*r)] for x in s])
        assert k == r and all(row[:r] == [int(i == j) for j in range(r)]
                              for i, row in enumerate(a))
        graphs[s] = [row[r:] for row in a]
    assert len(graphs) == comb(2*r, r)
    for s, a in graphs.items():
        for t in graphs:
            b = graphs[tuple(j for j in cols if j not in t)]
            diff = [[u-v for u, v in zip(row, other)] for row, other in zip(a,b)]
            assert (reduce_rows(diff)[1] == r) == (s == t)
print("Complementary graph matrices attain 2, 6, 20, 70 over the field of 101 elements.")

for q in (2, 3, 5, 7, 11):
    for t in range(q):
        # Nonzero rank-one directions in the projective slice pencil
        # consist of a I + J_t with zero determinant. I is invertible.
        assert sum(a*(a+t) % q == 0 for a in range(q)) == 1 + int(bool(t))
    if q > 2:
        # gamma(x)=2x eliminates y=x+1 when intersecting the two tests.
        for x, y in product(range(q), repeat=2):
            assert ((y-x) % q in (0, 1) and (2*y-2*x) % q in (0, 1)) == (x == y)
print("Slice pencils passed in five characteristics and the shift example in four.")

# Compare the shared-circuit flow certificate with all independently expanded outputs.
# Node 3 reuses node 2 twice and node 4 can choose either 2 or 3.
v = {2, 5}
w = {x+y for x in v for y in v}
expected = {x+y for x in v | w for y in v | w}
actual = set()
for to_three in range(3):
    to_two = (2-to_three) + 2*to_three
    for to_five in range(to_two+1):
        actual.add(2*(to_two-to_five) + 5*to_five)
assert actual == expected
print("Shared-circuit occurrence flow agrees with independent expansion.")
