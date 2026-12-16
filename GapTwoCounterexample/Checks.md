# Arithmetic checks

Save each Python block under its indicated name and run it with Python 3.10 or later, with assertions enabled. The finite examples illustrate the identities and do not give a threshold for the asymptotic estimates.

## Finite local factorizations and packing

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

## Sieve polynomials and character products

rare_class.py

~~~python
"""Exact arithmetic checks for RareClass.md. Python 3.9+, assertions enabled."""
from fractions import Fraction as F
from itertools import combinations, product
from math import comb, gcd, prod


def subsets(ps):
    return [frozenset(t) for k in range(len(ps)+1) for t in combinations(ps,k)]


def polynomial_check():
    # Check the coefficient extraction operator on a basis and positivity on
    # examples with signed monomial coefficients, including l=3 where f_l=1/2.
    ps = (3,5,7,11,13)
    sets = subsets(ps)
    f = {p:F(1,p-1) for p in ps}
    mu = {Y:prod(f[p] if p in Y else 1-f[p] for p in ps) for Y in sets}
    assert sum(mu.values()) == 1
    evaluations = {}
    for s in sets:
        evaluations[s] = {
            Y:mu[Y]*prod((int(p in Y)-f[p])/(1-f[p]) for p in s)
            for Y in sets
        }
        for d in sets:
            coeff = sum(evaluations[s][Y] for Y in sets if d<=Y)
            assert coeff == (prod(f[p] for p in d) if s<=d else 0)
    for i in range(20):
        c = {d: ((i+1)*prod(d))%17-8 for d in sets}
        W = {Y:sum(c[d] for d in sets if d<=Y)**2 for Y in sets}
        norm = sum(mu[Y]*W[Y] for Y in sets)
        for s in sets:
            assert abs(sum(evaluations[s][Y]*W[Y] for Y in sets))<=norm
    print("monomial identities",len(sets)**2,"contraction checks",20*len(sets))


def block_check():
    tests = 0
    for ranks in product(range(10), repeat=3):
        u, d = [], []
        for i,b in enumerate(ranks):
            degree = 2+2*i
            u.append(sum((-1)**a*comb(b,a) for a in range(degree+1)))
            d.append(comb(b,degree+1))
        U = prod(u)
        E = sum(d[i]*prod(u[:i]+u[i+1:]) for i in range(3))
        assert 0 <= U-int(not any(ranks)) <= E
        tests += 1
    print("block sandwich checks",tests)


def real_characters(limit):
    for two in ([1],[0,1,0,-1],[0,1,0,-1,0,-1,0,1],[0,1,0,1,0,-1,0,-1]):
        t = len(two)
        for odd in range(1,limit//t+1,2):
            ps = [p for p in range(3,odd+1,2)
                  if odd%p == 0 and all(p%a for a in range(2,p))]
            r = t*odd
            if prod(ps) != odd or r<=3:
                continue
            chi = []
            for a in range(r):
                v = two[a%t]
                for p in ps:
                    x = pow(a,(p-1)//2,p)
                    v *= -1 if x==p-1 else x
                chi.append(v)
            yield chi, t, ps


def adverse_check():
    total = hot = 0
    for chi,t,ps in real_characters(180):
        r = len(chi)
        for n in range(0,2*r,2):
            pairs = [chi[v]*chi[(n-v)%r] for v in range(r)]
            h = F(sum(pairs), sum(map(abs,pairs)))
            predicted = F(chi[-1])
            for p in ps:
                if n%p:
                    predicted *= F(-1,p-2)
            if n%t:
                predicted *= -1 if n%(t//2)==0 else 0
            assert h == predicted
            total += 1
            if h != -1:
                assert h >= F(-1,3)
                continue
            hot += 1
            for v in range(r):
                if chi[v] != 1:
                    continue
                eligible = not (3 in ps and n%3 and (n-v)%3==0)
                assert eligible == (gcd(n-v,r)==1)
                if eligible:
                    assert chi[(n-v)%r] == -1
    print("local averages",total,"adverse classes",hot)


if __name__ == "__main__":
    polynomial_check()
    block_check()
    adverse_check()
~~~

## Local densities and interval areas

adverse_intervals.py

~~~python
"""Local normalization and pair-count checks for AdverseIntervals.md."""
from fractions import Fraction as F
from math import gcd, lcm, prod


def arithmetic(r):
    odd = [p for p in range(3,r+1,2) if r%p==0 and all(p%k for k in range(2,p))]
    l = lcm(2,r)
    phi = sum(gcd(x,r)==1 for x in range(r))
    for a in range(0,l,2):
        M = sum(gcd(u,r)==gcd(a-u,r)==1 for u in range(r))
        density = F(2,l)
        for p in odd:
            density *= 1-F(1,(p-1)**2)
            if a%p == 0:
                density *= F(p-1,p-2)
        assert density == F(M,phi**2)
    return l//2


def area(x,h,t):
    # The lower level sets for integer p,q >= t give a discrete trapezoid.
    pairs = sum(x<p+q<=x+h for p in range(t,x+h+1) for q in range(t,x+h+1))
    widths = sum(max(0,x+h-p-max(x-p,t-1)) for p in range(t,x+h+1))
    assert pairs == widths == h*(x-2*t+1)+h*(h+1)//2


if __name__ == "__main__":
    print("Normalized residue classes",sum(arithmetic(r) for r in range(2,181)))
    tests = [(x,h,t) for x in range(10,100,5) for h in (1,x//3,x) for t in (1,3,4)]
    for args in tests:
        area(*args)
    print("Discrete area checks",len(tests))
~~~
