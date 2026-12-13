# A sieve for the four three-prime equations

**Theorem.** No primitive perfect cuboid has a normalized edge $N=a/\gcd(a,2)=pqr$ with primes $p<q<r$ and $p\le100{,}000$.

This combines written reductions with an exact finite computation. There is no externally imposed upper bound on $q,r$. The conclusion for $p=2$ already follows from [Three distinct primes on a cuboid edge](ThreePrimeEdges.md). For odd $p$ we use the row numbers of [Four equations](FourEquations.md) and the bound $r<pq$. An even edge is divisible by $4$, since its square plus the odd edge squared is an odd square. Thus odd $N$ forces $a=N$. Run the appendix (save as check_four_equations.py) with Python 3.10 or later. It uses only the standard library.

## Row 1

Here $E=qr/p$ and $F=pr/q$ are the largest two ratios, so $q^2/p^2<\sqrt2$. For each $p<q$ with $q^4<2p^4$ we test for a positive square root $u=r^2$ of

$$
(q^4-p^4-1)u^2+2p^2q^2u-(q^4-p^4)-p^4q^4=0.
$$

This is obtained by expanding the first row.

## Row 2

The largest ratios are $D=pq$ and $E=qr/p$. Hence $p^2/\sqrt2<r<p^2$. Put $f(z)=z-1/z$. Since $r$ is an integer,

$$
f(D)^2-f(E)^2
=\frac{q^2}{p^2}(p^4-r^2)\left(1-\frac1{q^4r^2}\right)>q^2,
$$

using $p^4-r^2\ge 2p^2-1$. But this difference equals $f(pr/q)^2<p^6/q^2$. Thus $q^2<p^3$.

Write $K=p^4+q^4$, $T=p^2q^2+1$. We need

$$
K(u^2+1)-T^2u=0,\qquad u=r^2.
$$

For any auxiliary prime $\ell<p$, we may divide by $u$ modulo $\ell$. Thus $T^2$ must occur in the list $K(w+1/w)$ for nonzero squares $w$ modulo $\ell$. No invertibility of $K$ is assumed. The program precomputes a bit for each candidate $q$ at each residue of $p^2$, and intersects these lists using integer bitwise operations. For $p\le53$ it bypasses the modular filters. The final test uses the exact quadratic displayed above.

### A further unbounded restriction for Row 2

There is an alternative to scanning $q$. Each $p$ admits a candidate list from the divisors of $(p^8+1)^2$, with at most one pair $q,r$ for each qualifying divisor.

Indeed $h=K/u$ is integral by the equation, and $T^2=h(u^2+1)$. Reducing $T^2-p^4K=2T-1-p^8$ modulo $h$ and squaring gives $h\mid(p^8+1)^2$. The odd prime factors of $h$ are $1$ modulo 16 by the order of $p$ modulo each such prime. Also $h>2$ because $u<p^4<q^4$, and $h$ is twice an odd integer since $p,q,r$ are odd. Hence $h\ge34$.

Substituting $q^4=hu-p^4$ gives

$$
hu^2-hp^4u+p^8=2p^2q^2+1-h.
$$

The right side is positive since $h<2q^2$, and less than $2p^4\sqrt{h}$ since $q^4<hu<hp^4$. Let $\alpha,\beta$ be the roots of the polynomial on the left, ordered $\alpha>\beta$. As $u>p^4/2$, we have $u>\alpha$, so

$$
0<u-\alpha<\frac{2p^4\sqrt h}{h(\alpha-\beta)}
=\frac{2}{\sqrt{h-4}}<1.
$$

Thus $r^2=\lfloor\alpha\rfloor+1$, where $\alpha=p^4(1+\sqrt{1-4/h})/2$, and $q^4=hr^2-p^4$. This restriction is independent of the computation.

## Rows 3 and 4

Let $(t,s)=(q,r)$ in Row 3 and $(r,q)$ in Row 4. Then

$$
(p^4+1)(s^4+t^4)=p^2t^2(s^2+1)^2.
$$

Consequently $p\mid s^4+t^4$ and $t^2\mid p^4+1$. The residue $s/t$ modulo $p$ has order 8, so $p\equiv1\pmod8$. Every odd prime divisor of $p^4+1$ is likewise $1$ modulo 8. There is at most one prime $t>p$ with $t^2\mid p^4+1$, since $(p+1)^4>p^4+1$.

Strip 2 and trial divide $p^4+1$ by primes $1$ modulo 8 in ascending order. Test each exponent before removing the prime. Once the cube of the next prime exceeds the residual integer, at most two prime factors remain with multiplicity, so a repeated factor is detected by a square test. All primes needed for trial division are at most $\lfloor p^{3/2}\rfloor$, since $p^4+1<p^{9/2}$ for $p\ge3$.

If such a $t$ exists, set $d=(p^4+1)/t^2$. The test for $u=s^2$ is

$$
(d-p^2)u^2-2p^2u+dt^4-p^2=0.
$$

Here $d<p^2$ by $t>p$.

## Reproduction

Every quadratic test checks the discriminant, exact divisibility in the quadratic formula and squareness of the positive integral roots. The program reports an exception even for a candidate final root that is composite, provided it passes the stated ordering bounds.

| Quantity | Count |
|---|---:|
| Odd primes $p$ through 100,000 | 9,591 |
| Row 1 pairs | 7,755,276 |
| Row 2 pairs before modular filters | 7,277,190,583 |
| Row 2 pairs after modular filters | 1,147 |
| Rows 3 and 4 primes $p$ congruent to 1 modulo 8 | 2,384 |
| Qualifying squared prime factors $t^2$ | 0 |

No candidate passed. The search is over prime factors of a single edge, so it excludes the stated family regardless of the sizes of the other edges.

## Python appendix for check_four_equations.py

```python
"""Exact four-equation sieve for odd squarefree three-prime cuboid edges."""

from bisect import bisect_right
from math import isqrt


def primes_through(n):
    flags = bytearray([1]) * (n + 1)
    flags[:2] = bytes(2)
    for i in range(2, isqrt(n) + 1):
        if flags[i]:
            flags[i * i :: i] = bytes(1 + (n - i * i) // i)
    return [i for i in range(2, n + 1) if flags[i]]


def square_roots_of_quadratic(a, b, c):
    """All positive integers r satisfying a*r^4+b*r^2+c=0 for a != 0."""
    disc = b*b - 4*a*c
    if disc < 0:
        return
    t = isqrt(disc)
    if t*t != disc:
        return
    for v in (-b+t, -b-t):
        u, rem = divmod(v, 2*a)
        if not rem and u > 0 and isqrt(u)**2 == u:
            yield isqrt(u)


def masks(primes, moduli):
    """Bit i indicates possible q = primes[i] in row 2 modulo ell."""
    result = []
    for ell in moduli:
        squares = {x*x % ell for x in range(1, ell)}
        traces = {(x + pow(x, -1, ell)) % ell for x in squares}
        residues = bytes(q*q % ell for q in reversed(primes))
        table = {}
        for u in squares:
            char = bytearray(b"0" * 256)
            for v in squares:
                if any(((u*v + 1)**2 - (u*u + v*v)*w) % ell == 0 for w in traces):
                    char[v] = ord("1")
            table[u] = int(residues.translate(bytes(char)), 2)
        result.append((ell, table))
    return result


def large_squared_factor(p, small):
    """Detect every prime t > p with t^2 dividing p^4+1."""
    z = p**4 + 1
    while z % 2 == 0:
        z //= 2
    for t in small:
        if t**3 > z:
            break
        if z % t == 0:
            z //= t
            if t > p and z % t == 0:
                return t
            while z % t == 0:
                z //= t
    t = isqrt(z)
    if t > p and t*t == z:
        return t
    return None


def check(limit):
    if limit < 32:
        raise ValueError("Use a limit of at least 32")
    primes = primes_through(isqrt(limit**3))
    moduli = (11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53)
    filters = masks(primes, moduli)
    small = [t for t in primes if t % 8 == 1 and t**3 <= limit**4+1]
    stats = [0] * 6
    for idx in range(1, bisect_right(primes, limit)):
        p = primes[idx]
        p2, p4 = p*p, p**4
        stats[0] += 1

        # Row 1
        for q in primes[idx+1:bisect_right(primes, isqrt(isqrt(2*p4)))]:
            stats[1] += 1
            diff = q**4 - p4
            for r in square_roots_of_quadratic(diff-1, 2*p2*q*q, -diff-p4*q**4):
                if q < r < p*q:
                    raise ArithmeticError((1, p, q, r))

        # Row 2
        end = bisect_right(primes, isqrt(p**3))
        stats[2] += end - idx - 1
        candidates = (1 << end) - (1 << (idx+1))
        if p > max(moduli):
            for ell, table in filters:
                candidates &= table[p2 % ell]
        while candidates:
            i = candidates.bit_length() - 1
            candidates ^= 1 << i
            q = primes[i]
            stats[3] += 1
            k = p4 + q**4
            for r in square_roots_of_quadratic(k, -(p2*q*q+1)**2, k):
                if q < r < p*q:
                    raise ArithmeticError((2, p, q, r))

        # Rows 3 and 4
        if p % 8 == 1:
            stats[4] += 1
            t = large_squared_factor(p, small)
            if t is not None:
                stats[5] += 1
                d = (p4+1) // (t*t)
                for s in square_roots_of_quadratic(d-p2, -2*p2, d*t**4-p2):
                    if p < s and s != t and max(t,s) < p*min(t,s):
                        raise ArithmeticError((3 if t < s else 4, p, s, t))
    print("Smallest primes, first row pairs, second row pairs before and after filters,",
          "possible split primes p, squared factors")
    print(*stats)


if __name__ == "__main__":
    check(100_000)
```
