# Finite checks

Run each block separately with Python 3.10 or later with assertions enabled. These exact tests do not establish any asymptotic claim. The [lower sieve](ForcedFactors.md) and [upper sieve](Hybrid.md) contain separate integer enclosures.

## Multiplication and phase tests

Check the interpolation identity on 3,289 basis products and the modified signs at 2,047 even targets.

~~~python
"""Exact tests for interpolation tensors and the modified sign tests."""
from math import comb, factorial
from fractions import Fraction as F


def product_terms(d, s):
    n = d+s-2
    terms = []
    for j in range(n+1):
        poly = [(-1)**(n-j)*comb(n,j)]
        for k in range(n+1):
            if k != j:
                poly = [a-k*b for a,b in zip([0]+poly, poly+[0])]
        for k in range(n,d-1,-1):
            poly[k-d] += 2*poly[k]
        terms.append((j, poly[:d]))
    for a in range(d):
        for b in range(s):
            want = [0]*d
            want[(a+b)%d] = factorial(n)*(2 if a+b >= d else 1)
            assert [sum(j**(a+b)*v[k] for j,v in terms) for k in range(d)] == want
    return d*s


def signs(limit):
    omega = [0]*(limit+1)
    for p in range(2,limit+1):
        if omega[p]:
            continue
        t = p
        while t <= limit:
            for a in range(t,limit+1,t):
                omega[a] += 1
            t *= p
    primes = [p for p in range(2,limit+1) if omega[p] == 1]
    for n in range(4,limit+1,2):
        D = 16*(n.bit_length()-1).bit_length()
        A = [0]*n.bit_length()
        for p in primes:
            if p > n-2:
                break
            A[omega[n-p]-1] += 1
        re, im = F(1), F(0)
        H = Hp = mass = 0
        for j,c in enumerate(A):
            if j == 1:
                assert D*im == re and (D+F(1,D))*im-re == F(1,D**3)
            H += c*(D*im-re)
            Hp += c*((D+F(1,D))*im-re)
            mass += F(c,D**j)
            re, im = (D*re-im)/D**2, (re+D*im)/D**2
        assert Hp > 0 or A[0] > 0
        assert H <= Hp
        k = 2
        while (D-1)**k < 2*n:
            k += 2
        correction = sum(F(A[j]*comb(j-1,k-1),D**j) for j in range(k,len(A)))
        g = -A[0]+correction+mass/(4*n)
        assert 0 < g+A[0] <= F(3,4)
        assert (g < 0) == (A[0] > 0)
    return limit//2-1


if __name__ == "__main__":
    print("Basis products",sum(product_terms(d,s) for d in range(2,13)
                               for s in range(2,d+1)))
    print("Even targets",signs(4096))
~~~

## Switching and prescribed divisors

Check the elementary counting argument with auxiliary cutoffs through 2,048.

~~~python
"""Check the finite counting step on auxiliary cutoffs with nontrivial d."""
from math import gcd


def check(M):
    factors = [[] for _ in range(M+1)]
    primes = []
    for r in range(2, M+1):
        if factors[r]:
            continue
        primes.append(r)
        q = r
        while q <= M:
            for i in range(q, M+1, q):
                factors[i].append(r)
            q *= r
    tests = switches = prescribed = same = 0
    for n in range(64, M+1, 2):
        for y in (3, 4, 5, 7):
            if y**3 > n:
                continue
            seen = {}
            for d in range(1, y):
                if gcd(n,d)>1:
                    continue
                tests += 1
                for p in primes:
                    if p >= n:
                        break
                    if (n-p)%d:
                        continue
                    m = (n-p)//d
                    f = factors[m]
                    fset = set(f)
                    rough = all(r >= y or n%r == 0 for r in f)
                    if not rough:
                        continue
                    target = len(f) in (1,2) and min(f) >= y
                    if target:
                        assert d == product(q for q in factors[n-p] if q < y)
                        assert p not in seen
                        seen[p] = d
                        if d > 1:
                            prescribed += 1
                    if n%p == 0 or m == 1 or len(f) > len(fset):
                        continue
                    small = sum(y <= q and q**3 <= n for q in fset)
                    u,v,w = sorted(f) if len(f)==3 else (0,0,0)
                    switch = y <= u and u**3 <= n < v**3 and v<w
                    switches += switch
                    assert 2-small-switch <= 2*target
                    same += 2-small-switch == 2*target
    print(tests, switches, prescribed, same)


def product(values):
    result=1
    for v in values:
        result *= v
    return result


if __name__ == "__main__":
    check(2048)
~~~

## Local moments and sieve identities

Check both local moment identities at the odd primes through 10,000 and 35 sieve examples.

~~~python
"""Exact checks of the variance and sieve identities in MeanSign.md."""
from fractions import Fraction as F
from math import gcd, lcm, prod, isqrt


def primes(limit):
    return [p for p in range(2,limit+1)
            if all(p % j for j in range(2,isqrt(p)+1))]


def moments():
    ps = primes(10000)[1:]
    for p in ps:
        c = 1-F(1,(p-1)**2)
        a = F(p-1,p-2)
        assert c * (1+(a-1)/p) == 1
        assert c*c * (1+(a*a-1)/p) == 1 + F(1,(p-1)**3)
    return len(ps)


def sieve(n, Z):
    ps = primes(Z)
    indices = [d for d in range(1,Z+1) if all(d%(p*p) for p in ps)]
    nu = {p: 1 if n%p == 0 else 2 for p in ps}
    def density(d):
        return prod((F(nu[p],p) for p in ps if d%p == 0),start=F(1))
    b = {d: prod((F(nu[p],p-nu[p]) for p in ps if d%p == 0),start=F(1))
         for d in indices}
    G = sum(b.values())
    theta = {}
    for d in reversed(indices):
        rhs = (-1)**sum(d%p==0 for p in ps)*b[d]/G
        theta[d] = (rhs-sum(theta[e]*density(e) for e in theta if e%d == 0))/density(d)
        assert abs(theta[d]) <= b[d]/density(d)
    assert theta[1] == 1
    assert sum(theta[d]*theta[e]*density(lcm(d,e))
               for d in indices for e in indices) == 1/G
    weighted = F(0)
    for m in range(1,n):
        v = m*(n-m)
        t = sum(theta[d] for d in indices if v%d == 0)**2
        if gcd(v,prod(ps)) == 1:
            assert t == 1
        weighted += t
    error_budget = sum(abs(theta[d]*theta[e])*density(lcm(d,e))*lcm(d,e)
                       for d in indices for e in indices)
    assert abs(weighted-n/G) <= error_budget


if __name__ == "__main__":
    print("Odd-prime moment pairs", moments())
    tests = [(n,Z) for n in (10,32,44,90,210,512,1002) for Z in (2,4,8,16,24)]
    for n,Z in tests:
        sieve(n,Z)
    print("Sieve examples",len(tests))
~~~
