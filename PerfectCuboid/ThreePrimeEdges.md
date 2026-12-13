# Three distinct primes on a cuboid edge

Let $a$ be an edge of a primitive perfect cuboid and write $N=a/\gcd(a,2)$.

**Theorem.** Suppose $N=pqr$ with primes $p<q<r$.

* There is no such edge when $q\ge 2p^2$ or $r\ge pq$. This part has an elementary proof.
* There is no such edge when $p\le31$. This part also uses a reproducible finite computation.

In particular this excludes all edges $4qr$ for distinct odd primes $q,r$. The remaining squarefree three-prime case has $p\ge37$, $q<2p^2$ and $r<pq$. The normalized edge in that case is odd, and $a$ itself must be odd since an even edge adjacent to an odd edge is divisible by 4. In a primitive cuboid there is an odd edge, and a sum of two odd squares is never a square modulo 4.

## Sizes of partners

We use [the three factor pairs](PrimePowerEdges.md) of $N^2$ for the other edges $b,c$ and the face diagonal $d$ with $d^2=b^2+c^2$. For a partner $i=b,c,d$, let $R_i$ be the larger member of its pair divided by $N$. Then

$$
R_i>1,\qquad 2i/a=F(R_i),\qquad F(x)=x-1/x.
$$

The three ratios are distinct. The largest is $R_d$, and it cannot be at least $\sqrt2$ times the second largest, since $F(x)/F(y)>x/y$ for $x>y>1$.

Each ratio is a product of $p,q,r$ with exponents in $\{-1,0,1\}$. A prime $s$ has exponent zero in a row precisely when it splits, meaning it divides both factors of the pair. This occurs in at most one row. For the two rows other than a split row, write their factors as $s^2u_i,v_i$ with $u_iv_i=(N/s)^2$. Recall from [the factor proof](PrimePowerEdges.md) that

$$
s^2\mid \epsilon_x u_x^2+\epsilon_y u_y^2
$$

for those two rows, with $\epsilon_b=\epsilon_c=1$ and $\epsilon_d=-1$. If $s$ is odd and splits at an edge partner then $s^3<2(N/s)^2$ by [the split estimate](PrimeSupport.md).

The [two-prime cofactor theorem](TwoPrimeCofactors.md) excludes $r\ge pq$, since $r=pq$ is impossible. Suppose now that $q\ge2p^2$ and put $t=r/q\in(1,p)$. The prime $r$ cannot split at an edge partner since $r^3>q^3\ge2p^2q^2$.

In a row where neither $q$ nor $r$ splits, equal signs on $q,r$ would give one of $qr/p,qr,pqr$. These three values have successive ratio $p$. Every other ratio is at most $pr$, and $(qr/p)/(pr)=q/p^2\ge2$. Thus even one such value would put the largest ratio at least twice the second largest. It follows that **every row in which neither large prime splits has ratio in**

$$
\{pt,\ t,\ p/t\}.
$$

In such a row the factor containing $r^2$ has remaining part in $\{1,p,p^2\}$, and likewise for the factor containing $q^2$. Indeed the two large primes are on opposite sides.

## No large prime splits at an edge partner

If neither large prime splits at all, all three displayed ratios occur. But

$$
F(pt)^2-F(p/t)^2=(p^2-p^{-2})(t^2-t^{-2})>F(t)^2,
$$

contrary to $d^2=b^2+c^2$.

If exactly one large prime $s$ splits at $d$, the other two rows have $u_i\in\{1,p,p^2\}$ for this prime. Hence $0<u_b^2+u_c^2\le2p^4<s^2$, contradicting divisibility.

If both split at $d$, then $R_d=p$. The other two ratios must be $t$ and $p/t$. For $x,y>1$, $F(xy)=yF(x)+F(y)/x$ and also $F(xy)=xF(y)+F(x)/y$. More directly, $F(xy)-F(x)-F(y)=(x-1)(y-1)(1-1/(xy))>0$. Taking $x=t$ and $y=p/t$ contradicts the triangle inequality.

## The prime $q$ splits at an edge partner

Call this partner $w$ and the other edge partner $x$. If $r$ does not split, then $R_w\ge r/p>pt\ge R_d$, impossible. So $r$ splits at $d$. We have

$$
R_d\in\{q/p,q,pq\},\qquad R_w\in\{r/p,r,pr\},\qquad R_x\le pt.
$$

Since $R_d>R_w$, only three cases remain.

1. $R_d=q$ and $R_w=r/p$. For the prime $q$, the row $d$ has $u_d=r$, and $u_x\in\{1,p,p^2\}$. Thus $q^2\mid r^2-u_x^2$. The odd prime $q$ cannot divide both $r-u_x$ and $r+u_x$. This is impossible since $0<r-u_x<r+u_x\le r+p^2<pq+p^2<q^2$.
2. $R_d=pq$ and $R_w=r/p$. Both $R_w<q$ and $R_x\le pt<p^2<q$, contradicting the largest-ratio bound.
3. $R_d=pq$ and $R_w=r$. Then $p$ splits at $w$, so $R_x$ is $p/t$ or $pt$. If $R_x=p/t$, the rows $d,x$ have $u_d=p^2 r$, $u_x=p^2$ at the prime $q$. Therefore $q^2\mid r^2-1$, impossible since $1<r<pq<q^2-1$. If $R_x=pt$, the rows $w,x$ have $u_w=pq$, $u_x=p^2$ at the prime $r$. Thus $r^2\mid q^2+p^2$, impossible since $r^2-q^2>2q>p^2$.

This proves the unbounded part of the theorem.

## Finite computation

For $p\le31$ it remains to test $p<q<2p^2$ and $q<r<pq$. The standard-library Python program in the appendix (save as check_three_primes.py) enumerates exactly these triples. For each $N$ there are 27 divisors of $N^2$ and 13 below $N$. For each such divisor $D$ form $(N^2/D-D)^2$. Three entries must satisfy an additive relation, since they are the squares of the partner lengths with the same scaling.

For each possible largest entry, the program scans the earlier entries from both ends. A sum too small eliminates the lower endpoint, and a sum too large eliminates the upper endpoint. A largest entry greater than twice its predecessor is skipped. All operations use exact integers. The computation tested 1,809,930 triples and found no additive relation. The counts by smallest prime are

| $p$ | 2 | 3 | 5 | 7 | 11 | 13 | 17 | 19 | 23 | 29 | 31 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Triples | 4 | 27 | 264 | 1,127 | 8,651 | 17,111 | 56,010 | 91,978 | 216,024 | 608,837 | 809,897 |

## Python appendix for check_three_primes.py

```python
"""Exhaust all residual three-prime normalized edges for smallest prime <= 31."""

from bisect import bisect_left
from math import isqrt


def primes_below(limit):
    sieve = bytearray([1]) * limit
    sieve[0:2] = b"\x00\x00"
    for i in range(2, isqrt(limit - 1) + 1):
        if sieve[i]:
            sieve[i * i :: i] = bytes(1 + (limit - 1 - i * i) // i)
    return [n for n in range(2, limit) if sieve[n]]


def partners(p, q, r):
    # Each pair has smaller factor D < N and larger factor N^2 / D.
    n = p * q * r
    squared = n * n
    return sorted(
        (squared // d - d) ** 2
        for b in (1, p, p * p)
        for c in (1, q, q * q)
        for e in (1, r, r * r)
        if (d := b * c * e) < n
    )


def test(p, q, r):
    squares = partners(p, q, r)
    if len(squares) != 13 or len(set(squares)) != 13:
        raise ArithmeticError("Unexpected factor-pair count")
    for i in range(2, 13):
        if squares[i] > 2 * squares[i - 1]:
            continue
        left, right = 0, i - 1
        while left < right:
            diff = squares[left] + squares[right] - squares[i]
            if diff == 0:
                raise ArithmeticError((p, q, r, left, right, i))
            if diff < 0:
                left += 1
            else:
                right -= 1


def main():
    primes = primes_below(2 * 31**3)
    total = 0
    for i, p in enumerate(primes):
        if p > 31:
            break
        count = 0
        for j in range(i + 1, bisect_left(primes, 2 * p * p)):
            q = primes[j]
            for r in primes[j + 1 : bisect_left(primes, p * q)]:
                test(p, q, r)
                count += 1
        print(p, count, flush=True)
        total += count
    print("Total", total)


if __name__ == "__main__":
    main()
```
