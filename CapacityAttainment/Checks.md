# Finite checks for the constructions

Each block runs separately with standard Python 3.11 or later. Leave assertions enabled.

## Attaining lengths and schedules

The first check factors the pairwise comparison of the three-use code into two tests, one on each of the two independently chosen labels. It also checks the matrix identities for dimensions three and four, 255 generator sets over 40 lengths, the two-channel schedule $(2t,3t)$ and the digit expansion for the short construction.

~~~python
from itertools import product, combinations
from fractions import Fraction
for z in range(-100,101):
    f = (119*Fraction(8,7)**z + 135*Fraction(8,9)**z)/254
    assert (f == 1 if z == 0 else f >= Fraction(128,127))
    if abs(z)==1:
        assert f == Fraction(128,127)

V = [x for x in range(1,128) if x.bit_count() % 2 == 0]
def dot(x,y):
    return (x & y).bit_count() % 2

# Input alphabet has 63^2 + 8*63 symbols.
# The codes for three uses take one letter from the first part,
# followed by two from the second part.
X = [(0,x,y) for x in V for y in V] + [(1,c,x) for c in range(8) for x in V]
def distinct(a,b):
    i,x,y = a
    j,u,v = b
    if i != j:
        return False
    if not i:
        return bool(dot(x,u) or dot(y,v))
    return x != u or (y != v and dot(y,v) == 0)

def encode(i,j):
    return ((0,i[1],j[1]), (1,*i), (1,*j))

assert len(X) == len(set(X)) == 4473
H = [(c,x) for c in range(8) for x in V]
# A distinct pair of messages differs in some half. Either its H
# letters distinguish, or its G letters distinguish in the first use.
for a,b in combinations(H,2):
    assert distinct((1,*a),(1,*b)) or dot(a[1],b[1])
assert len({encode(i,j) for i,j in product(H,repeat=2)}) == 254016
assert 7**3 < 504 < 9**3

# Check the two graph certificates and their diagonal product.
for d in (3,4):
    Vd = [x for x in range(1,2**(2*d+1)) if x.bit_count()%2 == 0]
    N = len(Vd)
    assert N == 4**d-1
    A = {x:sum(dot(x,y)<<i for i,y in enumerate(Vd)) for x in Vd}
    full = 2**(2*d+1)-1
    for x in Vd:
        assert A[x].bit_count() == 4**d//2
        for y in Vd:
            assert (A[x]&A[y]).bit_count() == (1+(x==y))*4**d//4
            assert dot(full^x,full^y) == 1-dot(x,y)

# Direct finite comparison of the weighted pattern rule with
# independent enumeration of additive closures.
checks = 0
for mask in range(1,256):
    D = [j+1 for j in range(8) if mask >> j & 1]
    balances = [-1]+[k-1 for k in D]
    possible = {0}
    closure = {0}
    for n in range(1,41):
        possible = {v+b for v in possible for b in balances}
        if any(n-k in closure for k in D):
            closure.add(n)
        assert (0 in possible) == (n in closure)
        checks += 1

# A length counted in both ways for each multichannel schedule.
# The vectors for (2,3) are e1,e2 and e3,e4,-sum(ei).
for n,m in product(range(16),repeat=2):
    ok = any((i,n-i,j,h) == (m-j-h,)*4
             for i in range(n+1) for j in range(m+1) for h in range(m-j+1))
    assert ok == (3*n==2*m)
for k in range(2,4097):
    n,weights = k,[]
    while n:
        digit = 1 if n%2 else 2
        weights.append(digit*(1<<len(weights)))
        n = (n-digit)//2
    assert sum(weights)==k
print("4473 letters, 254016 messages,",checks,"pattern tests")
~~~

## Rational values

The second check enumerates the orthonormal bases of dimensions seven and eight, verifies the second moment counts, and exercises the cumulative rounding argument on 6,912 inputs.

~~~python
"""Independent arithmetic checks for the local basis construction. Standard Python only."""

from fractions import Fraction
from itertools import combinations
from random import Random


def check_local(q):
    one = (1 << q) - 1
    V = [x for x in range(1, one) if x.bit_count() % 2]
    orth = {x: {y for y in V if (x & y).bit_count() % 2 == 0} for x in V}
    adj = {x: orth[x] - {one ^ x} for x in V}

    def bases(chosen, candidates):
        if len(chosen) == q:
            yield chosen
            return
        while candidates:
            x = candidates.pop()
            yield from bases((*chosen, x), candidates & adj[x])

    count = 0
    visits = {x: 0 for x in V}
    pair_count = {(x, y): 0 for x, y in combinations(V, 2)}
    for B in bases((), set(V)):
        count += 1
        for x in B:
            visits[x] += 1
        for xy in combinations(sorted(B), 2):
            pair_count[xy] += 1
    n = len(V)
    d = {7: 32, 8: 63}[q]
    assert all(v * n == count * q for v in visits.values())
    for (x, y), v in pair_count.items():
        assert v * d * n == (count * q * (q - 1) if y in adj[x] else 0)
    for x in V:
        assert len(adj[x]) == d
        for y in V:
            if q == 7:
                assert len(orth[x] & orth[y]) == 16 + 16 * int(x == y)
            else:
                assert len(orth[x] & orth[y]) == 32 * (1 + int(x == y) - int(x ^ y == one))
                assert ((one ^ y) in orth[x]) == (y not in orth[x])
    lower = Fraction(q, n) * (1 - Fraction((q - 1) * {7: 4, 8: 7}[q], d))
    assert lower >= Fraction(1, 72)
    assert 72**2 * q * n * 4 <= 4608**2
    print(q, 'dimensions', n, 'vectors', count, 'unordered orthonormal bases', lower, 'moment lower bound')


def check_chain(p, T):
    b = (p - 1) % 6
    a = (p - 1 - 7 * b) // 6
    assert a >= 0 and 1 <= a + b
    # Here T represents the integer pt, so all rounding checks use integers.
    assert T >= 4608 * p
    end = a + b
    cumulative = rounded = 0
    previous_right = None
    for i in range(end):
        q = 7 if i < a else 8
        n = 63 if q == 7 else 128
        s = int(i > 0) + int(i + 1 < end)
        cumulative += 2 * q - s
        L = (T * cumulative + p) // (2 * p)
        error = L * (2 * p) - T * cumulative
        assert -p < error <= p
        v = 16 if q == 7 else 30
        low = (n - q) * (T // (v * p)) + (q - s) * (T // (2 * p))
        high = (n - q) * ((T + v * p - 1) // (v * p)) + (q - s) * ((T + 2 * p - 1) // (2 * p))
        assert low <= L - rounded <= high
        temp = 0
        if i:
            left = T + last_error
            assert left + previous_right == 2 * T
            temp += left
        if i + 1 < end:
            previous_right = T - error
            temp += previous_right
        assert (L - rounded) * 2 * p + temp == q * 2 * T
        rounded = L
        last_error = error
    assert cumulative == 2 * p and rounded == T and last_error == 0


if __name__ == '__main__':
    for q in (7, 8):
        check_local(q)
    tests = 0
    for p in range(31, 121):
        for u in range(p):
            check_chain(p, 4608 * p + u)
            tests += 1
    rng = Random(728)
    for p in (4608, 4609, 4610, 4611, 4612, 4613, 4614, 10007, 12347):
        for T in (4608 * p, min(4608 * p + 1, p**2), p**2, *(rng.randint(4608 * p, p**2) for _ in range(10))):
            check_chain(p, T)
            tests += 1
    print(tests, 'chains checked')
~~~
