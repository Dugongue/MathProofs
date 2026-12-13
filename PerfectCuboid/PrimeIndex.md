# Reducing signed squares to prime indices

**Theorem.** Suppose a primitive perfect cuboid has space diagonal $D=p^a q$ with distinct primes. If the odd part of $a$ is less than $2039$, it must contain the square of a prime at least $7$.

Thus this excludes every squarefree odd part below $2039$, even after multiplication by arbitrary powers of $2$ and by powers of $3,5$ that keep the odd part below the bound. The primes $p,q$ have no size restriction. This is a written proof with a short exact computation.

We use the [common prime power discriminant](common-prime-phase.md) and [small-index descent](small-index-descent.md). They reduce the problem to denominators $D,D,p^c q$ with $0<c<a$, and to an odd index $n=a/g>1$ where $g=\gcd(a,c)$. Choose a Gaussian prime $\pi$ above $p$, and put $z=u+iv$ equal to an associate of $\pi^g$ with $u$ odd. Then $v$ is even, $\gcd(u,v)=1$ and $p\equiv1\bmod4$. Write

$$
L_j=\frac{\operatorname{Im}(z^{4j})}{\operatorname{Im}(z^4)}.
$$

The discriminant gives one of two alternatives.

* For opposite parities of the full edges, $L_n$ is a square up to sign.
* For equal parities, some odd $j<n$ has $L_j$ a negative square.

All quotients are nonzero, since $z/\bar z$ is not a root of unity. We show that if $j<2039$ is odd and $L_j$ a square up to sign, then $j$ is a square. Since $L_j\equiv j\bmod8$, this rules out the second alternative. In the first, $n>1$ is a square dividing the odd part of $a$. If its only possible prime divisors are $3,5$, the small-index descent excludes it. This proves the theorem subject to the assertion about $L_j$.

## Removing square factors of the index

Suppose $j$ is not a square. Let $R$ be the largest prime occurring to an odd exponent in $j$. We claim that **$L_R$ must be a square up to sign**.

Put $Z=z^4$. All primes $\ell$ dividing $L_R$ are odd and different from $p$, since $Z,\bar Z$ are relatively prime and $L_R$ is their difference-of-powers quotient. If $\ell\ne R$, then modulo a prime over $\ell$ we have $Z/\bar Z\ne1$, since at equality the geometric sum is $R$ times a unit. Consequently $Z/\bar Z$ has order $R$ there. This order divides $\ell-1$ or $\ell+1$ according as $\ell\equiv1$ or $3\bmod4$, using Frobenius conjugation in the second case. In particular $\ell>R$, as $\ell+1$ is even.

For each such divisor $\ell$ of $L_R$, including $\ell=R$ if applicable, we have

$$
v_\ell(L_j)=v_\ell(L_R)+v_\ell(j/R).
$$

Indeed $Z^R,\bar Z^R$ are congruent units at a Gaussian prime over $\ell$. Raising congruent units to a power prime to $\ell$ leaves the difference valuation unchanged by the geometric sum. Raising to the $\ell$th power adds exactly one by binomial expansion, since $\ell$ is odd and unramified. This proves the formula by iteration. Now $v_\ell(j/R)$ is even in every case by the choice of $R$, proving the claim.

## Four coprime factors

Let $R$ be an odd prime and assume $L_R$ is a square up to sign. We must have $R\equiv\sigma\bmod8$, where $\sigma=1$ or $-1$ is its sign. Put $x+iy=z^R$. The four integers

$$
A=x/u,\qquad B=y/v,\qquad
C=(x+y)/(u+\sigma v),\qquad
H=(x-y)/(u-\sigma v)
$$

have product $L_R$. Divisibility for the last two follows by substituting $u=\mp\sigma v$ in the respective numerators, or raising the two diagonal directions to the power $R$. Each quotient is odd. Their numerators are pairwise coprime since $x,y$ are coprime and of opposite parity. Hence each quotient is a square up to sign. As $x\equiv u$ and $y\equiv v\bmod4$ by expansion, $A,C,H$ are $1\bmod4$ and are positive squares. Thus $\sigma B$ is also a square.

If $\sigma=-1$ then $p\equiv1\bmod8$. Indeed modulo $p$, set $t=v/u$, so $t^2=-1$. The identity $(1+it)^2=2(1+it)$ in the algebra with $i^2=-1$ shows that $C$ reduces to $(2u)^{R-1}(1+t)/(1-t)=(2u)^{R-1}t$. Hence $t$ is a square of order four, forcing $8\mid p-1$.

## Exact finite check

For an auxiliary odd prime $\ell\ne p$, if $uv(u^2-v^2)=0\bmod\ell$, then $Z=z^4$ is real modulo $\ell$. The geometric sum gives $L_R\equiv R(\operatorname{Re} Z)^{R-1}\bmod\ell$, requiring $\sigma R$ to be a square there. Otherwise normalize $u$ to one, which changes all four quotients by a square factor. The slope $t=v/u$ avoids $0,1,-1$ and $1+t^2=0$. With $(x,y)$ now the coordinates of $(1+it)^R$, the four square tests become

$$
x,\qquad \sigma ty,\qquad (x+y)(1+\sigma t),\qquad (x-y)(1-\sigma t)
$$

being squares, allowing zero. Multiplying by a denominator instead of dividing preserves square class.

The code below finds a contradiction for all 135 primes $R\equiv1\bmod8$ below $4177$ and all 78 primes $R\equiv7\bmod8$ below $2039$. A single failed test at a prime that could equal $p$ is allowed. A second failure at a different prime is conclusive. The largest auxiliary primes needed are $283$ and $43$ respectively. In particular no nonsquare odd index $j<2039$ works, as claimed. More generally the argument excludes $L_j$ being a signed square whenever the largest prime with odd exponent in $j$ is in either tested class and range, or is $3,5\bmod8$, regardless of the size of $j$.

This calculation does not resolve the unrestricted problem.

```python
from math import isqrt

def primes(limit):
    return [p for p in range(3, limit+1, 2)
            if all(p % i for i in range(3, isqrt(p)+1, 2))]

def gaussian_power(t, n, l):
    x, y = 1, 0
    a, b = 1, t
    while n:
        if n & 1:
            x, y = (x*a-y*b) % l, (x*b+y*a) % l
        a, b = (a*a-b*b) % l, (2*a*b) % l
        n //= 2
    return x, y

def passes(n, sign, l):
    sq = {a*a % l for a in range(l)}
    if sign*n % l in sq:
        return True
    for t in range(2, l-1):
        if not (1+t*t) % l:
            continue
        x, y = gaussian_power(t, n, l)
        if (x in sq and sign*t*y % l in sq
            and (x+y)*(1+sign*t) % l in sq
            and (x-y)*(1-sign*t) % l in sq):
            return True
    return False

for sign, limit in [(1, 4176), (-1, 2038)]:
    counts = {}
    for n in primes(limit):
        if (n-sign) % 8:
            continue
        exception = None
        for l in primes(401):
            if not passes(n, sign, l):
                if (l % 8 == 1 or (sign == 1 and l % 4 == 1)) and exception is None:
                    exception = l
                    continue
                counts[l] = counts.get(l, 0) + 1
                break
        else:
            raise ValueError(n)
    print(sign, sum(counts.values()), max(counts))
```
