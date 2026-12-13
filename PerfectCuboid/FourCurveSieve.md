# A four-curve descent sieve for perfect cuboid faces

**Scope.** For 813 of the 1,593 primitive Pythagorean faces of hypotenuse at most 10,000, every rational third edge is excluded. The height bound is on the reduced face only. Multiplying a face by any positive integer leaves the conclusion unchanged. The other 780 faces are undecided by this calculation.

This is a mathematical proof with a reproducible finite calculation in Python, without formal verification. The method applies to arbitrarily large input faces. It does not settle the existence of a perfect cuboid.

## The four curves

Let $0<a<b<d$ be coprime positive integers with $a^2+b^2=d^2$. The question is whether a rational $c>0$ makes all three numbers

$$
c^2+a^2,\quad c^2+b^2,\quad c^2+d^2
$$

squares in $\mathbb Q$. This is equivalent to a perfect cuboid with a face similar to $(a,b,d)$, by clearing denominators.

**Exclusion theorem.** Check that none of $ab,ad,bd$ is a square. For each of

$$
(A,B)=(a,b),\ (a,d),\ (b,d),\ (a^2,b^2)
$$

form

$$
E_{A,B}\colon y^2=x(x+A^2)(x+B^2).
$$

If the binary matrix below has nullity two for any one pair, the face has no completion. In particular this excludes every third edge over $\mathbb Q$ for the face $(140,171,221)$, for which only the fourth matrix has nullity two.

**Proof.** On the first three curves a completion gives $x=c^2$. The fourth uses

$$
x=a^2b^2(1+d^2/c^2),\qquad
x+a^4=a^2d^2(1+b^2/c^2),\qquad
x+b^4=b^2d^2(1+a^2/c^2).
$$

In each case all three linear factors are nonzero rational squares. Full two-descent therefore puts the associated point in $2E_{A,B}(\mathbb Q)$. For the descent formula see [Poonen, section 10](https://math.mit.edu/~poonen/f01/weakmw.pdf#page=8).

The point is nontorsion. Indeed, $(AB,AB(A+B))$ doubles to $(0,0)$, by the duplication formula

$$
x(2P)=\frac{(x(P)^2-A^2B^2)^2}{4y(P)^2}.
$$

Full rational two-torsion and a point of order four imply by Mazur's torsion theorem that the torsion subgroup has type $(2,4)$ or $(2,8)$. Thus a torsion point in $2E(\mathbb Q)$ with $y\ne 0$ would have order four and double to $(0,0)$, the only nonzero two-torsion point in the doubled subgroup. Its positive abscissa would be $AB$. For each of the first three pairs this contradicts the checked nonsquare condition. For the last, $x>a^2b^2=AB$.

It remains to certify rank zero. The matrix provides this certificate by the following lemma.

## A binary matrix with few columns

Write $D=B^2-A^2$. The columns encode the two square classes $u=[x]$ and $v=[x+A^2]$, with multiplication written as vector addition over $\mathbb F_2$. The third class $[x+B^2]$ equals $uv$. The two column blocks have bases

- for $u$, the sign $-1$ and primes dividing $AB$,
- for $v$, the sign $-1$ and primes dividing $AD$.

Primes occur once per applicable block. The factors $A,B,D$ are pairwise coprime. The matrix imposes the following homogeneous conditions on these classes.

1. The real signs of $u,v$ agree.
2. At each odd $p\mid A$ require $u=v$ locally. At each odd $p\mid B$ require $v=1$ locally. Local classes at odd primes consist of the valuation parity and the quadratic character of the unit part.
3. At an odd $p\mid D$ require the valuation of $u$ to be even. If $p\equiv1\pmod4$, require its unit part to be a square. If $p\equiv3\pmod4$, require

$$
\operatorname{ord}_p(v)\equiv \operatorname{ord}_p(D)\,\chi_p(u)\pmod2,
$$

where $\chi_p$ is zero for a square unit part and one otherwise.

4. At $2$, the pair of local classes must lie in the binary span described below.

**Lemma.** If $M$ is this matrix, then

$$
\operatorname{rank}E_{A,B}(\mathbb Q)\le \dim_{\mathbb F_2}\ker M-2.
$$

**Proof.** Full two-descent injects $E(\mathbb Q)/2E(\mathbb Q)$ into pairs of square classes as above. Its dimension is the rank plus two by Mordell–Weil and full rational two-torsion. The identity maps to the trivial pair. At a root of the cubic the zero factor is replaced by the product of the other two. This is also the local limiting class, since the other two nonzero factors have locally constant classes and the product is square. Nearby non-root points exist over each completion by smoothness, using $y$ as the local parameter. Thus the local verifications may use non-root points throughout.

At a negative valuation of $x$, all three factors have the same valuation, necessarily even. At an integral $x$, odd valuation of a factor requires a collision of its root with another modulo the prime. This proves the column supports. The real condition follows from the ordering $-B^2<-A^2<0$.

At odd $p\mid A$, if $x$ is a unit or nonintegral then $(x+A^2)/x$ is a square. Otherwise $x+B^2$ is a square unit. Both give $u=v$. Interchanging $A,B$ gives the condition for $p\mid B$.

At odd $p\mid D$, put $s=x+A^2$. If $\operatorname{ord}_p(s)\le 0$, then $s+D$ and $s$ have the same class, so $u=1$ locally and the valuation of $s$ is even. Otherwise $x$ has class $[-1]$. When $-1$ is nonsquare, the valuation of $s$ cannot be less than that of $D$, as this would make $s+D$ and $s$ have the same class. If the valuation of $s$ is strictly larger, the square product forces it to have the parity of $\operatorname{ord}_p(D)$. Equality gives that parity immediately.

## The local calculation at two

Use valuation parity and the odd part modulo $8$, encoding $1,3,5,7$ by the two-bit values $0,1,2,3$. Put $e_i\in\{0,-A^2,-B^2\}$ and $h=\max_{i\ne j}\operatorname{ord}_2(e_i-e_j)$. Keep the trivial pair. In the following list keep the first two classes whenever the three classes multiply to one.

- For negative valuations test $x=2^k u_0$ with $k=-2,-1$ and $u_0\in\{1,3,5,7\}$. For $k\le-3$ all three classes agree and hence are trivial.
- For integral $x$ choose a closest root $e_i$, meaning $k=\operatorname{ord}_2(x-e_i)$ is maximal. Test $x=e_i+2^k u_0$ for each root, $0\le k\le h+4$, and the same four odd parts. Discard any representative with a difference divisible by $2^{k+1}$.

Indeed changing the odd part by any multiple of $8$ preserves all three classes, since the valuations of the differences are at most $k$. For $k\ge h+3$ the other two factors already have the classes of their root differences. The final two values $h+3,h+4$ cover both parities. Thus the list covers the local image. The code imposes every linear form on the six local bits that vanishes on the list. This proves the lemma and hence the exclusion theorem.

## Finite calculation

Save the appendix as `face_sieve.py` and run it with Python 3.10 or later and no dependencies. The optional numeric argument changes the hypotenuse bound. The code generates each primitive Pythagorean triple exactly once by Euclid's parametrization with coprime, opposite-parity parameters $m>n>0$ and $m^2+n^2\le 10000$. It checks the three nonsquare conditions explicitly and computes all four rank upper bounds by binary elimination.

| First rank upper bound equal to zero | Faces |
|---|---:|
| $(a,b)$ | 374 |
| $(a,d)$ | 236 |
| $(b,d)$ | 158 |
| $(a^2,b^2)$ | 45 |
| None | 780 |

For example, $(44,117,125)$ gives upper bounds $(1,0,1,1)$. The third edge $240$ gives an Euler brick on that face, while the second curve excludes a perfect cuboid at **every** third-edge length. The face $(140,171,221)$ gives $(1,1,1,0)$. Positive upper bounds here do not assert positive rank.

The fixed-face viewpoint and rank-zero test are related to [Ganz, Proposition 3.18](https://hexagonmath.org/pdf/2612.00860v1#page=34) and the decomposition of diagonal genus-five curves in [Stoll](https://arxiv.org/abs/1711.00500). The argument above supplies the four maps, exclusion proof and finite rank calculation directly. No claim of priority is made.

## Reproduction code

```python
"""Exact rank bounds for the four positive elliptic curves of a cuboid face."""
from collections import Counter
from functools import lru_cache
from math import gcd, isqrt
from sys import argv


def primes(n):
    if n <= 0:
        raise ValueError(n)
    p = 2
    while p * p <= n:
        if n % p == 0:
            yield p
            while n % p == 0:
                n //= p
        p = 3 if p == 2 else p + 2
    if n > 1:
        yield n


def unit(n, p):
    if not n:
        raise ValueError(n)
    k = 0
    while n % p == 0:
        n //= p
        k += 1
    return k, n


def cls(n, p):
    k, u = unit(n, p)
    if p == 2:
        return k % 2 + {1: 0, 3: 2, 5: 4, 7: 6}[u % 8]
    return k % 2 + 2 * (pow(u, (p-1)//2, p) == p-1)


def image2(a, b):
    roots = (0, -a*a, -b*b)
    h = max(unit(i-j, 2)[0] for i in roots for j in roots if i != j)
    yield 0
    for k in (-2, -1):
        for u in (1, 3, 5, 7):
            v, w, z = (cls(u-(e << -k), 2) ^ (-k % 2) for e in roots)
            if v ^ w ^ z == 0:
                yield v + 8*w
    for root in roots:
        for k in range(h+5):
            for u in (1, 3, 5, 7):
                dif = [root+(u << k)-e for e in roots]
                if any(t % (2 << k) == 0 for t in dif):
                    continue
                v, w, z = (cls(t, 2) for t in dif)
                if v ^ w ^ z == 0:
                    yield v + 8*w


def dual(vectors, bits):
    vecs = set(vectors)
    for mask in range(1, 1 << bits):
        if all((v & mask).bit_count() % 2 == 0 for v in vecs):
            yield mask


def f2rank(rows):
    basis = {}
    for x in rows:
        while x:
            i = x.bit_length()-1
            if i not in basis:
                basis[i] = x
                break
            x ^= basis[i]
    return len(basis)


def matrix(a, b):
    if not (0 < a < b and gcd(a, b) == 1):
        raise ValueError((a, b))
    diff = b*b-a*a
    left = [-1] + list(primes(a*b))
    right = [-1] + list(primes(a)) + list(primes(diff))
    cols = [(x, 1) for x in left] + [(1, y) for y in right]
    rows = [1 | (1 << len(left))]
    for p in sorted((set(left) | set(right) | {2}) - {-1}):
        bits = 3 if p == 2 else 2
        values = [cls(x, p) + (cls(y, p) << bits) for x, y in cols]
        if p == 2:
            tests = dual(image2(a, b), 6)
        elif a % p == 0:
            tests = (5, 10)
        elif b % p == 0:
            tests = (4, 8)
        else:
            d = unit(diff, p)[0]
            tests = (1, 2 if p % 4 == 1 else 4 | (2 * (d % 2)))
        for test in tests:
            rows.append(sum(((v & test).bit_count() % 2) << i
                            for i, v in enumerate(values)))
    return cols, rows


@lru_cache(maxsize=50000)
def upper(a, b):
    cols, rows = matrix(a, b)
    r = len(cols) - f2rank(rows) - 2
    if r < 0:
        raise ArithmeticError((a, b))
    return r


def bounds(a, b, d):
    if not (0 < a < b < d and gcd(a, b) == 1 and a*a+b*b == d*d):
        raise ValueError((a, b, d))
    pairs = [(a, b), (a, d), (b, d)]
    if any(isqrt(i*j)**2 == i*j for i, j in pairs):
        raise ArithmeticError((a, b, d))
    return tuple(upper(i, j) for i, j in pairs + [(a*a, b*b)])


def faces(limit):
    for m in range(2, isqrt(limit)+1):
        for n in range(1+(m % 2), m, 2):
            d = m*m+n*n
            if d > limit:
                break
            if gcd(m, n) == 1:
                a, b = sorted((m*m-n*n, 2*m*n))
                yield a, b, d


def run(limit):
    counts = Counter()
    for face in faces(limit):
        rs = bounds(*face)
        counts[rs.index(0) if 0 in rs else 4] += 1
    print('hypotenuse at most', limit)
    print('faces', sum(counts.values()))
    print('first zero in order ab, ad, bd, squared legs', [counts[i] for i in range(4)])
    print('excluded', sum(counts[i] for i in range(4)), 'undecided', counts[4])


if __name__ == '__main__':
    run(int(argv[1]) if len(argv) > 1 else 10000)
```
