# Finite checks for the signed sums

Save each block under the name shown and run with Python 3.10 or later with assertions enabled. The separate concentration calculation appears in [the mean estimate](Prior_ImprovedMean.md).

## Character and sieve identities

first.py

~~~python
"""Exact finite checks for First.md. No exceptional zero is assumed or tested."""

from fractions import Fraction
from itertools import product
from math import gcd, lcm, prod


def factors(n):
    return [p for p in range(2, n+1)
            if n % p == 0 and all(p % k for k in range(2, p))]


def phi(n):
    return sum(gcd(i, n) == 1 for i in range(n))


def mobius(n):
    f = factors(n)
    return 0 if any(n % (p*p) == 0 for p in f) else (-1)**len(f)


def ramanujan(q, v):
    t = q//gcd(q, v)
    return mobius(t) * phi(q)//phi(t)


def character(r, a):
    if gcd(r, a) > 1:
        return 0
    if r == 4:
        return 1 if a % 4 == 1 else -1
    if r == 8:
        return 1 if a % 8 in (1, 7) else -1
    if r in (12, 20):
        return character(4, a) * character(r//4, a)
    if r == 15:
        return character(3, a) * character(5, a)
    return 1 if pow(a, (r-1)//2, r) == 1 else -1


def gauss():
    checks = 0
    for r in (3, 4, 5, 7, 8, 12, 15, 20):
        for q in range(r, 121, r):
            residues = [(v, character(r, v)) for v in range(q) if gcd(q, v) == 1]
            c = [ramanujan(q, v) for v in range(q)]
            # Sum over reduced frequencies of squared Gauss magnitudes.
            energy = sum(a*b*c[(u-v) % q] for u, a in residues for v, b in residues)
            s = q//r
            allowed = gcd(r, s) == 1 and mobius(s) != 0
            assert energy == (phi(q)*r if allowed else 0)
            if allowed:
                terms = [(a, t) for a in range(1, s+1) if s % a == 0
                         for t in range(1, s//a+1) if s % (a*t) == 0]
                assert len(terms) == 3**len(factors(s))
                assert all(phi(q) <= a*t*phi(q//(a*t)) for a, t in terms)
            checks += 1
    return checks


def parity():
    count = 0
    for r in (3, 4, 5, 7, 8, 12, 15, 20):
        primes = [q for q in range(r+1, 60) if factors(q) == [q]]
        for p in primes:
            for length in (1, 2, 3):
                for qs in product(primes[:7], repeat=length):
                    m = prod(qs)
                    assert character(r, m) == prod(character(r, q) for q in qs)
                    h = character(r, m)*character(r, p)
                    if (p+m) % r == 0:
                        assert h == character(r, -1)
                    if (-1)**length == h:
                        assert any(character(r, q) == 1 for q in (p, *qs))
                    count += 1
    return count


def sieve_weights():
    checks = 0
    for ps in ((3, 5, 7, 11), (5, 11, 13, 17)):
        all_d = [prod(p**b for p, b in zip(ps, bs)) for bs in product((0, 1), repeat=len(ps))]
        f = {d: prod((Fraction(1, p-1) for p in ps if d % p == 0),
                     start=Fraction(1)) for d in all_d}
        g = {d: prod((Fraction(1, p-2) for p in ps if d % p == 0),
                     start=Fraction(1)) for d in all_d}
        for cutoff in (1, 6, 12, 27, 55, 125):
            ds = [d for d in all_d if d <= cutoff]
            J = sum(g[d] for d in ds)
            w = {d: mobius(d)*sum(g[k] for k in ds if k % d == 0)/(J*f[d]) for d in ds}
            assert w[1] == 1
            for s in all_d:
                b = sum(w[d]*w[e]*f[lcm(d, e)] for d, e in product(ds, repeat=2)
                        if lcm(d, e) % s == 0)
                assert abs(b) <= 1/J and (s != 1 or b == 1/J)
                checks += 1
    return checks


if __name__ == "__main__":
    print("Gauss energies", gauss())
    print("Character products", parity())
    print("Sieve coefficients", sieve_weights())
~~~

## Switched composite count

switched.py

~~~python
"""Integer and rational bounds for the composite-pair criterion."""

from fractions import Fraction as Q


def log_bounds(x):
    """Outward rounding of 2 atanh((x-1)/(x+1))."""
    a, b = x.numerator - x.denominator, x.numerator + x.denominator
    assert 0 <= a < b
    scale = 10**15
    low = scale*a//b
    high = -(-scale*a//b)
    left = right = 0
    for i in range(60):
        left += 2*low//(2*i+1)
        right += -(-2*high//(2*i+1))
        low = low*a*a//(b*b)
        high = -(-high*a*a//(b*b))
    right += -(-2*high*b*b//(121*(b*b-a*a)))
    return Q(left, scale), Q(right, scale)


def check():
    a, b, t = Q(19, 200), Q(7, 20), Q(3, 20)
    level = Q(499, 1000)
    h = level/a-1
    n = 8192
    dv, dr = (h-3)/n, (1-2*b-a)/n
    du, ds = (level/t-3)/n, (1-3*t)/n
    k = j = extra = triple = Q(0)
    for i in range(n):
        v = 2+i*dv
        k += log_bounds(v+dv-1)[1]*log_bounds((1+v)*(h-v)/h)[1]/v
        r = a+i*dr
        j += log_bounds((1-b-r)/b)[1]/(r*(1-r))
        u = 2+i*du
        extra += log_bounds(u+du-1)[1]/u
        s = t+i*ds
        triple += log_bounds((1-t-s-ds)/t)[0]/(3*(s+ds)*(1-s))
    v_lower = (log_bounds(h*(level-b)/b)[0]-k*dv)/(2*level)
    j_upper = j*dr
    c_upper = 2*(1+extra*du)/level
    mass = log_bounds((1-t)/t)[0]+triple*ds+Q(256, 24*6)*(1-4*t)**3
    margin = v_lower-(c_upper-Q(135, 100))*j_upper/2
    assert margin > Q(1, 2500)
    assert mass > Q(271, 100)
    print("Margin lower bound in millionths", margin*10**6//1)
    print("Composite mass lower bound in millionths", mass*10**6//1)


if __name__ == "__main__":
    check()
~~~

## Two additional signed margins

margins.py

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


bound(Q(92,1000), Q(1,3), Q(4999,10000), Q(4999,10000), Q(183,1000))
bound(Q(85,1000), Q(387,1000), Q(499,1000), Q(499,1000), Q(3,1000))
~~~
