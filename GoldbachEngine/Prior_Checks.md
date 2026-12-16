# Finite checks

Save each block under its indicated filename and run with Python 3.10 or later with assertions enabled. The [concentration enclosure](Prior_Concentration.md) and [earlier checks](Prior_EarlierChecks.md) are provided separately. The single missing sum example uses modified finite parameters as described in [the common-set proof](Prior_Shared.md). The missing sum is for substitute sets only.

## Lower margins for the signed sieve

signed.py

~~~python
"""Rational enclosures for the two signed sieve inequalities."""
from fractions import Fraction as Q

Z = 10**12
N = 4096


def ceildiv(p, q):
    assert p >= 0 and q > 0
    return (p+q-1)//q


def log_upper(x):
    # Bound log x by expanding 2 atanh((x-1)/(x+1)).
    a, b = x.numerator-x.denominator, x.numerator+x.denominator
    assert 0 <= a < b
    z, accum = ceildiv(Z*a, b), 0
    for i in range(28):
        accum += ceildiv(2*z, 2*i+1)
        z = ceildiv(z*a*a, b*b)
    return Q(accum+ceildiv(2*z*b*b, 57*(b*b-a*a)), Z)


def log_lower(x):
    v = (x-1)/(x+1)
    assert 0 <= v < 1
    return sum(2*v**(2*i+1)/(2*i+1) for i in range(20))


def bound(a, b, theta, sigma, margin):
    s = theta/a
    r = s-1
    assert 4 < s < 6 and 1 < (theta-b)/a < 3 and b >= Q(1, 3)
    assert 1-2*b > a and r < 5
    dv, du = (r-3)/N, (1-2*b-a)/N
    K = J = 0
    for i in range(N):
        v = 2+i*dv
        K += log_upper(v+dv-1)/v*log_upper((1+v)*(r-v)/r)
        u = a+i*du
        J += log_upper((1-b-u)/b)/(u*(1-u))
    K *= dv
    J *= du
    V = (log_lower(r*(theta-b)/b)-K)/(2*theta)
    print("Level pair", theta, sigma, "lower margin in millionths",
          (V-J/(2*sigma))*10**6//1)
    assert V-J/(2*sigma) > margin


bound(Q(9, 100), Q(1, 3), Q(48, 100), Q(48, 100), Q(32, 1000))
bound(Q(19, 200), Q(7, 20), Q(499, 1000), Q(3, 8), Q(15, 1000))
~~~

## One missing sum in a finite interval

shared.py

~~~python
"""One finite example. Uses a wider window and global damping for small X.

The existence tests are exact integer bit operations. Sampling uses floats.
The experiment does not estimate constants in the asymptotic theorem.
"""

from math import exp, isqrt, log, prod, sqrt
from random import Random

X = 1 << 20
L = log(X)
T = L ** (1/3)
E = X // 8   # replaces X exp(-T/4), which exceeds X/2 here
Q = sqrt(X)*exp(-0.9*T)
z = exp(L**(1/8))
rng = Random(90523)

prime = bytearray([1]) * (X+1)
prime[:2] = bytes(2)
for q in range(2, isqrt(X)+1):
    if prime[q]:
        prime[q*q::q] = bytes(1+(X-q*q)//q)
small = [q for q in range(2, int(z)+1) if prime[q]]
V = prod(1-1/q for q in small)
R = [r for r in range(2, isqrt(X)+1) if prime[r]
     and sqrt(X)*exp(-3*T/4) <= r <= sqrt(X)*exp(-T/2)]
D = sum(1/r for r in R)
W = {}
for r in R:
    for s in range((E+r-1)//r, (X-E)//r+1):
        if prime[s]:
            m = r*s
            assert s > r > Q and m not in W and not prime[m]
            W[m] = log(s)/(D*log(m))


def marginal(u):
    m = X-u
    if any(u % q == 0 for q in small) or prime[m] or 2*u == X:
        return 0.0
    return (1+W.get(m, 0.0))/(V*log(u))


pairs = [(u, marginal(u), marginal(X-u)) for u in range(E, X//2)]
scale = min(1.0, 0.97/max(a+b for _, a, b in pairs))
labels = []
for u, a, b in pairs:
    assert 0 <= scale*(a+b) <= 1
    t = rng.random()
    if t < scale*a:
        labels.append(u)
    elif t < scale*(a+b):
        labels.append(X-u)
A = set(labels)
assert len(A) == len(labels)
assert all(X-u not in A and not prime[X-u] for u in A)
assert all(u % q for u in A for q in small)


def bits(values):
    data = bytearray(1+X//8)
    for v in values:
        data[v//8] |= 1 << (v % 8)
    return int.from_bytes(data, 'little')


def missing_even(other):
    # Bit n in covered is present exactly when some u+v equals n.
    covered = 0
    for u in labels:
        covered |= other << u
    mask = (((1 << (X+2))-1)//3) << (X//2)
    return mask & ~covered


print("X", X, "labels", len(A), "products", len(W), "scale", round(scale, 6))
for n in range(X-4, X+5, 2):
    print(n, "mixed", sum(prime[n-u] for u in A), "self", sum(n-u in A for u in A))
mixed = missing_even(bits(q for q in range(2, X+1) if prime[q]))
own = missing_even(bits(labels))
print("Missing even sums in [X/2,3X/2]", mixed.bit_count(), own.bit_count())
assert mixed == own == 1 << X
~~~

## Sieve shells and divisibility

sharper.py

~~~python
"""Exact finite checks for the shell inequalities and the support restrictions."""

from itertools import combinations, product
from math import comb, prod


def shells():
    checked = 0
    for s in range(1, 5):
        for counts in product(range(16), repeat=3):
            upper = []
            gap = []
            for j, count in enumerate(counts):
                k = 2 * (s + j)
                upper.append(sum((-1)**i * comb(count, i) for i in range(k + 1)))
                gap.append(comb(count, k + 1))
            hi = prod(upper)
            lo = hi - sum(g * prod(upper[:j] + upper[j+1:])
                          for j, g in enumerate(gap))
            assert lo <= int(sum(counts) == 0) <= hi
            checked += 1
    return checked


def support():
    n = 2**18
    least = list(range(n + 1))
    for i in range(2, n + 1):
        if least[i] == i:
            for multiple in range(i*i, n + 1, i):
                if least[multiple] == multiple:
                    least[multiple] = i
    omega = [0] * (n + 1)
    for i in range(2, n + 1):
        omega[i] = omega[i // least[i]] + 1
    # Toy cutoff 5, medium window (7,49]. Enumerate all eligible labels.
    medium = [r for r in range(8, 50) if least[r] == r and n % r]
    pairs = [r*t for r, t in combinations(medium, 2)]
    counts = {}
    for p in range(n//4, 3*n//4 + 1):
        if least[p] <= 5 or omega[n-p] % 2:
            continue
        divisors = [r for r in medium if p % r == 0]
        d = sum(p % a == 0 for a in pairs)
        assert d == comb(len(divisors), 2)
        if d:
            assert 3 <= omega[p] and 5**omega[p] < n
            assert omega[n-p] >= 2 and least[n-p] < n-p
            assert prod(divisors) > 7**2
            counts[omega[p]] = counts.get(omega[p], 0) + 1
    assert counts
    return dict(sorted(counts.items()))


if __name__ == "__main__":
    print("Shell patterns checked", shells())
    print("Eligible labels by first factor count", support())
~~~
