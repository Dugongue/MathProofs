# Finite checks

Save each Python block under its indicated name and run it with Python 3.10 or later, with assertions enabled. See also the integer computations at the ends of [the bilinear estimates](Prior_Bilinear.md) and [the prescribed divisor proof](Prior_ForcedFactors.md). Finite illustrations do not give an asymptotic threshold.

## Projection identities and admissible measures

overlap.py

~~~python
"""Exact checks of the progressions and admissible Fourier measures."""
from math import gcd, prod, log
from fractions import Fraction as Q


def divisors(q):
    return [s for s in range(1, q+1) if q % s == 0]


def energies(weights, bound):
    # Divide the frequencies by their reduced denominators via subtraction.
    tables, primitive = {}, {}
    for d in range(1, bound+1):
        row = [0] * d
        for key, val in weights.items():
            row[key % d] += val
        tables[d] = row
        primitive[d] = d * sum(x*x for x in row) - sum(
            primitive[s] for s in divisors(d) if s < d)
        assert primitive[d] >= 0
    return tables, primitive


def check(n, limit=84):
    spf = list(range(n+1))
    for r in range(2, n+1):
        if spf[r] == r:
            for i in range(r*r, n+1, r):
                if spf[i] == i:
                    spf[i] = r
    counts = [dict() for _ in range(5)]
    for p in range(n//4, 3*n//4+1):
        m = n-p
        if spf[p] != p or spf[m] < 5:
            continue
        j = 0
        while m > 1:
            j += 1
            m //= spf[m]
        assert 1 <= j <= 4
        counts[j][p] = 1
    checked = 0
    for weights in counts[1:]:
        tables, primitive = energies(weights, limit)
        for d in range(1, limit+1):
            for s in divisors(d):
                ss = sum((d*tables[d][b]-s*tables[s][b % s])**2
                         for b in range(d))
                assert ss == d*sum(primitive[q] for q in divisors(d) if s % q)
                checked += 1
    for d in range(1, limit+1):
        allowed = [b for b in range(d) if gcd(b*(n-b), d) == 1]
        factors = [p for p in divisors(d) if p > 1 and spf[p] == p]
        v = {p: 1 if n % p == 0 else 2 for p in factors}
        assert len(allowed) == d*prod(Q(p-v[p], p) for p in factors)
        for s in divisors(d):
            freq = [sum(b % s == c for b in allowed) for c in range(s)]
            assert len(set(t for t in freq if t)) == 1
        _, primitive = energies(dict.fromkeys(allowed, 1), d)
        predicted = (prod(Q(v[p], p-v[p]) for p in factors)
                     if prod(factors) == d else 0)
        assert primitive[d] == len(allowed)**2*predicted
    return checked


if __name__ == "__main__":
    numbers = (720, 840, 1152, 1260, 1540, 1936, 2048, 2500, 3072, 4096)
    print("Projection tests", sum(check(n) for n in numbers))
    print("Primitive measure tests", 84*len(numbers))
    # Numerical illustration only. J uses a midpoint sum.
    N = 100000
    J = sum(log(3-4*t)/(t*(1-t)) for t in
            (1/4+(i+.5)/(4*N) for i in range(N)))/(12*N)
    print("J", J, "limiting share", 1/(1+log(3)+J))
~~~

## Cubic phases and sieve identities

cubic.py

~~~python
"""Finite checks for Cubic.md. No asymptotic threshold is used or inferred."""

from fractions import Fraction as Q
from itertools import product
from math import gcd, lcm, prod


def sieve_check(n, x, y, level):
    primes = [p for p in range(2, x) if all(p % k for k in range(2, p))]
    bad = {p: {0, n % p} if p < y else {0} for p in primes}
    factors = {1: ()}
    for p in primes:
        factors.update({d * p: v + (p,) for d, v in factors.items()})
    rho = {d: prod((Q(len(bad[p]), p) for p in v), start=Q(1))
           for d, v in factors.items()}
    ds = [d for d in factors if d <= level]
    h = {d: prod((rho[p] / (1 - rho[p]) for p in factors[d]), start=Q(1))
         for d in ds}
    total = sum(h.values())
    lam = {d: (-1)**len(factors[d]) * sum(h[k] for k in ds if k % d == 0)
           / (rho[d] * total) for d in ds}
    assert lam[1] == 1
    assert all(abs(lam[d]) <= d for d in ds)
    for k in ds:
        assert (sum(lam[d] * rho[d] for d in ds if d % k == 0)
                == (-1)**len(factors[k]) * h[k] / total)
    assert sum(lam[d] * lam[e] * rho[lcm(d, e)]
               for d in ds for e in ds) == 1 / total
    assert prod((1 - rho[p] for p in primes), start=Q(1)) == (
        prod((Q(p - 1, p) for p in primes), start=Q(1))
        * prod((Q(p - 2, p - 1) for p in primes if p < y and n % p),
               start=Q(1)))
    for m in range(1, n + 1):
        f = prod(p for p in primes if m % p in bad[p])
        assert sum(lam[d] for d in ds if f % d == 0)**2 >= int(f == 1)
    qs = [p for p in primes if p >= y and gcd(p, n) == 1]
    weights = {p: Q(p - 1, p * (p - 2)) for p in qs}
    norm = prod((1 + w for w in weights.values()), start=Q(1))
    probabilities = [weights[p] / (1 + weights[p]) for p in qs]
    dist = {}
    for eps in product([0, 1], repeat=len(qs)):
        mass = prod((weights[p] for p, v in zip(qs, eps) if v), start=Q(1)) / norm
        assert mass == prod((u if v else 1-u for u, v in zip(probabilities, eps)),
                            start=Q(1))
        dist[sum(eps)] = dist.get(sum(eps), Q(0)) + mass
    var = sum(u*(1-u) for u in probabilities)
    fourth = sum(a*b*(s-t)**4 for s, a in dist.items() for t, b in dist.items())
    assert fourth <= 2*var + 12*var**2


def phase_checks():
    for choices in product([1, 2], [2, 3], [3, 4]):
        assert any(abs(a-b) in (1, 2) for a, b in product(choices, repeat=2))
    # Exact arithmetic with z^2 + z + 1 = 0.
    roots = ((1, 0), (0, 1), (-1, -1))
    counts = [0, 0, 0]
    for k in range(3):
        permitted = [j for j in (1, 2) if (k+j) % 3 != 1]
        for j in permitted:
            counts[(k+j) % 3] += 2 // len(permitted)
    assert counts == [3, 0, 3]
    limit = 4096
    omega = [0] * (limit + 1)
    primes = []
    for p in range(2, limit + 1):
        if not omega[p]:
            primes.append(p)
            power = p
            while power <= limit:
                for m in range(power, limit + 1, power):
                    omega[m] += 1
                power *= p
    checks = 0
    for n in range(4, limit + 1, 2):
        for y in (2, 3, 5, 7, 11):
            a, b, size, selected = 0, 0, 0, 0
            for p in primes:
                if p > n-2:
                    break
                m = n-p
                if any(m % q == 0 for q in (2, 3, 5, 7) if q < y):
                    continue
                index = omega[m] % 3
                u, v = roots[index]
                a += u
                b += v
                size += 1
                selected += index == 1
            assert 3*selected == size - a + 2*b
            assert a*a - a*b + b*b <= size*size
            checks += 1
    return checks


if __name__ == "__main__":
    cases = list(product(range(30, 78, 2), (8, 14), (2, 3, 5, 7), (3, 10, 20)))
    for args in cases:
        sieve_check(*args)
    print("Sieve and probability checks", len(cases))
    print("Cubic projections", phase_checks())
~~~

## Prime labels and a random sample

model.py

~~~python
"""Finite comparison for the parity model. Python 3.10+, assertions enabled."""

from collections import Counter
from math import exp, isqrt, log, prod
from random import Random


def compare(n=2**20, delta=0.025):
    assert n % 4 == 0 and 0 < delta < 0.05
    L = log(n)
    a = 0.25 - delta
    end = a + 0.75 * delta
    limit = 3*n//4
    spf = list(range(limit+1))
    for r in range(2, isqrt(limit)+1):
        if spf[r] == r:
            for m in range(r*r, limit+1, r):
                if spf[m] == m:
                    spf[m] = r

    def factors(m):
        while m > 1:
            yield spf[m]
            m //= spf[m]

    def g(t):
        return t*t + (1-t)**2

    z = exp(L**(1/8))
    y = exp(a*L)
    V = prod(1-1/p for p in range(2, int(z)+1) if spf[p] == p)
    assert 2/(V*log(n/4)) < 1
    draw = Random(1747).random
    counts = [Counter(), Counter()]
    scores = [0., 0.]
    for p in range(n//4, limit+1):
        m = n-p
        fs = tuple(factors(m))
        j = len(fs)
        keep = spf[p] > z and j % 2 == 0 and draw() < 2/(V*log(p))
        if fs[0] < y:
            continue
        assert j <= 4
        value = sum((log(q)/log(m))**2 for q in fs)
        t = log(fs[0])/L
        cap = (1 if j == 1 else g(t) if j == 2 and t <= end else g(end))
        assert value <= cap+1e-12
        for i, selected in enumerate((spf[p] == p, keep)):
            if selected:
                counts[i][j] += 1
                scores[i] += value

    assert counts[1][1] == counts[1][3] == 0
    print("target", n, "delta", delta, "z", round(z, 4), "y", round(y, 4))
    for i, name in enumerate(("prime", "model")):
        c = counts[i]
        S = sum(c.values())
        C = sum(v for j, v in c.items() if j % 3 == 1)
        assert C == c[1]+c[4] and S
        print(name, [c[j] for j in range(1, 5)], "mean J", round(scores[i]/S, 6))


if __name__ == "__main__":
    compare()
~~~

## Earlier local estimates and packing

local_checks.py

~~~python
"""Finite checks of the partition by Omega and the disjoint selection step."""
from collections import Counter, defaultdict
from math import gcd


def sieve(N):
    factors = [[] for _ in range(N+1)]
    primes = []
    for p in range(2, N+1):
        if factors[p]:
            continue
        primes.append(p)
        v = p
        while v <= N:
            for j in range(v, N+1, v):
                factors[j].append(p)
            v *= p
    return primes, factors


def candidates(n, y, primes, factors):
    assert y**5 > n
    for p in primes:
        if 4*p < n:
            continue
        if 4*p > 3*n:
            break
        F = factors[n-p]
        if F[0] >= y:
            yield p, F


def classes(n, limit):
    for d in range(1, limit+1):
        for b in range(d):
            if gcd(b*(n-b), d) == 1:
                yield d,b


def partitions(primes, factors):
    checked = 0
    total = Counter()
    for n in range(512, 8193, 32):
        y = 2
        while y**5 <= n:
            y += 1
        rows = defaultdict(Counter)
        for p,F in candidates(n,y,primes,factors):
            total[len(F)] += 1
            for d in range(1,13):
                row = rows[d,p%d]
                row['R'] += len(F) == 1
                row['C'] += len(F)%3 == 1
                row['U'] += len(F) == 4
        for key in classes(n,12):
            row = rows[key]
            assert row['R'] == row['C']-row['U']
            checked += 1
    print(checked, sorted(total.items()))


def packing(n, y, primes, factors):
    # Exclude ordinary prime pairs to test only the two- and three-factor case.
    pool = defaultdict(list)
    for p,F in candidates(n, y, primes, factors):
        if len(F) not in (2,3) or len(set(F+[p])) != len(F)+1:
            continue
        for d in range(1,8):
            pool[d,p%d,int(2*p>n)].append(F+[p])
    used = set()
    counts = Counter()
    for d,b in classes(n,7):
        for side in (0,1):
            for _ in range(2):
                edge = next(e for e in pool[d,b,side] if used.isdisjoint(e))
                u,p = edge[:-1],edge[-1]
                assert p%d == b and all(q>=y for q in u)
                assert p+u[0]*u[1]*(u[2] if len(u)==3 else 1)==n
                assert all(len(factors[q]) == 1 for q in edge)
                counts[len(u)] += 1
                used.update(edge)
    assert len(used) == sum((r+1)*counts[r] for r in counts)
    print(n,y,sorted(counts.items()),len(used))


if __name__ == '__main__':
    primes, factors = sieve(1200000)
    partitions(primes, factors)
    packing(1200000,17,primes,factors)
~~~
