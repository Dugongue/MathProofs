# Four equations decide the odd squarefree three-prime edge case

Let $p<q<r$ be odd primes and assume $r<pq$. The other ordering $r>pq$ is excluded by the [two-prime cofactor theorem](TwoPrimeCofactors.md).

**Theorem.** There exists a primitive perfect cuboid with edge $a=pqr$ if and only if at least one row of the table below is an equality. The last column specifies the ratios used to reconstruct the partners in the order (face diagonal, edge, edge).

| Left | Right | Ratios |
|---|---|---|
| $(p^4+1)(q^4+r^4)$ | $(q^2r^2+p^2)^2$ | $E,F,G$ |
| $(r^4+1)(p^4+q^4)$ | $r^2(p^2q^2+1)^2$ | $D,E,F$ |
| $(p^4+1)(q^4+r^4)$ | $p^2q^2(r^2+1)^2$ | $H,F,G$ |
| $(p^4+1)(q^4+r^4)$ | $p^2r^2(q^2+1)^2$ | $I,F,G$ |

In particular an edge $pqr$ of this form cannot share its largest prime factor with either of the other two edges. The four equations have no height bound in this result. This written proof gives exact constructions and exclusions in the specified case, leaving the existence question open.

## Ratios and reconstruction

For $z>1$ write $f(z)=z-z^{-1}$. By the [factor-pair description](PrimePowerEdges.md), the other edges $b,c$ and the opposite face diagonal $d$ are each of the form $a f(z)/2$ where $z$ is the larger factor of a pair of product $a^2$, divided by $a$. Conversely each such length has integral hypotenuse $a(z+1/z)/2$ with $a$. The two halves are integral because both factors are odd. It suffices that three distinct ratios $Z,X,Y$ satisfy

$$
f(Z)^2=f(X)^2+f(Y)^2.
$$

A prime of $a$ divides a partner exactly when its exponent in the ratio is zero. Call this a split at the partner. For primitivity each prime may split in at most one row, since a prime dividing two of $b,c,d$ divides all three. This condition also suffices for primitivity. The full list of ratios is

| $A$ | $B$ | $C$ | $D$ | $E$ | $F$ | $G$ |
|---|---|---|---|---|---|---|
| $pqr$ | $qr$ | $pr$ | $pq$ | $qr/p$ | $pr/q$ | $pq/r$ |

| $H$ | $I$ | $J$ | $K$ | $L$ | $M$ |
|---|---|---|---|---|---|
| $r$ | $q$ | $p$ | $r/p$ | $r/q$ | $q/p$ |

These are the 13 choices of signs from $\{-1,0,1\}^3$ giving a value greater than 1. For each triple in the theorem the split condition holds, and expanding the equation for $f$ and clearing denominators gives the indicated equality. This proves sufficiency.

We prove necessity by elimination. Throughout, $Z$ is the largest ratio and belongs to $d$. For $z>x>1$ we have

$$
\frac{f(z)}{f(x)}>\frac{z}{x},\qquad
f(z)^2-f(x)^2>z^2-x^2-1.
$$

Thus $Z$ is less than $\sqrt2$ times the second largest ratio, excluding $A$. When $s$ splits, write $s^2u,v$ for the two factors in either other row, taking the one containing $s^2$ first. Thus $u$ is determined by the ratio and the prime. The following rule from [Prime powers on an edge](PrimePowerEdges.md) will be used repeatedly.

* At a split in $d$, $s^2$ divides the sum of the two $u^2$.
* At a split in an edge partner, $s^2$ divides the difference of the two $u^2$. Hence $s^2$ divides the sum or difference of the two $u$, since $s$ is odd and neither $u$ is divisible by $s$.

## The largest prime cannot split at an edge partner

Suppose $r$ does. In the remaining rows, $u$ belongs to

$$
1,\ p,\ q,\ p^2,\ pq,\ q^2,\ p^2q,\ pq^2.
$$

Here $p^2q^2$ was excluded with $A$. These eight values correspond to $G,L,K,F,H,E,C,B$ respectively, so the two values of $u$ are distinct. Their sum and difference are even. Thus the larger one is greater than $r^2$, forcing $p^2q$ or $pq^2$. The smaller must be 1. Indeed if both are larger than 1, dividing by their gcd leaves two terms whose sum is at most $q^2+p$ (for $p^2q$ paired with $q^2$, the sum is $p^2+q$). This is smaller than $r^2$, and the gcd is prime to $r$.

Consequently the other rows have ratios at least $pr$ and exactly $G<p$, respectively. The split row has ratio at most $pq$. This is impossible since $(pr)^2-(pq)^2-1>p^2$. Hence $D,I,J,M$ can occur only at $d$.

## Removing the large products

If $B$ occurs, it is largest and requires $C$ as the second largest, since all other available edge ratios are at most $E$. But

$$
B^2-C^2-E^2=r^2(q^2-p^2-q^2/p^2)>1
$$

using $q\ge p+2$. If $C$ occurs without $B$, then $E$ must also occur since all remaining ratios are at most $r$. However

$$
|C^2-E^2|=r^2|p^4-q^2|/p^2>r^2+1.
$$

Indeed $|p^2-q|\ge 2$. These inequalities contradict the required relation for $f$.

The remaining edge ratios are among $E,F,G,H,K,L$. The following checks exhaust the possible diagonal ratios.

## Diagonal ratio $D$

The prime $r$ splits here. The $u$ values of $E,F,G,H,K,L$ at $r$ are $q^2,p^2,1,pq,q,p$. Neither $E$ nor $F$ can pair with $H$, since this would require $r^2\mid p^2+q^2$, whereas $p^2+q^2$ is even and strictly below $2r^2$.

If $E$ occurs then $r<p^2$ by $E<D$. We have $D^2-E^2=(p^4-r^2)q^2/p^2>q^2+1$. Hence the other ratio must exceed $q$, leaving only $F$. If $E$ is absent, $H$ can pair only with $G$ by the split rule, and $D^2-H^2>p^2+1>G^2+1$. Without $E,H$, the ratios $G,K,L$ are below $q$ and $F<p^2$. As $D^2-p^4>q^2+1$ and $D^2>2q^2+1$, no pair remains. Thus only $D,E,F$ survives.

## Diagonal ratio $E$

No $K$ or $L$ can occur. Indeed $L<K$, and the gaps $E^2-H^2,E^2-F^2,E^2-G^2$ divided by $K^2$ are respectively

$$
q^2-p^2,\qquad q^2(1-p^4/q^4),\qquad q^2(1-p^4/r^4),
$$

all greater than 2. A pair consisting of $K,L$ is even smaller.

If $H,F$ occur then the equality for $f$ becomes

$$
(q^4-p^4)(r^2+1)=p^2q^2(r^2-1).
$$

This forces $p^2q^2\mid r^2+1$, impossible since $r<pq$. If $H,G$ occur, the split at $H$ for $p$ gives $p^2\mid q^4-1$, hence $p^2\mid q^2\pm1$. Since $H>G$, we need $q^2<2p^2$ by the ratio bound. The only possible equality is $q^2+1=2p^2$. But then $E^2-H^2=r^2(1-1/p^2)>p^2+1>G^2+1$. Thus only $E,F,G$ survives.

## Diagonal ratios $F,G,K,L$

* At $F$, only $G,K,L$ are smaller available ratios. The pair $G,K$ gives $q^2\mid p^4-1$ by the split at $K$, so $q^2\mid p^2\pm1$, impossible. The pair $G,L$ fails because $F= pL$, $G=p/L$ and $f(F)^2-f(G)^2=(p^2-p^{-2})(L^2-L^{-2})>f(L)^2$. For $K,L$ to occur we would need $q<p^2$, but then $F^2-K^2=(p^4-q^2)L^2/p^2>2L^2$.
* At $G$ only $K,L$ remain. The split of $q$ at $K$ requires $q^2\mid p^4-p^2$, impossible.
* At $K$ the prime $q$ splits. The candidates $F,G,L$ have $u=1,p^2,p$ respectively. If $F$ occurs then $q>p^2$ by $K>F$, making both $1+p^4$ and $1+p^2$ too small. The pair $G,L$ gives $q^2\mid p^2+1$, impossible.
* At $L$ only $G$ could be smaller.

## Diagonal ratios $H,I,J,M$

* At $H$, $p,q$ split, leaving just $F,G$.
* At $I$, $p,r$ split, leaving $F,G,K$. The pair $G,K$ gives $r^2\mid1+q^2$. For $F,K$ the required equation becomes

$$
(p^4+q^2)(r^4+q^2)=(pr)^2(q^2+1)^2.
$$

Reducing modulo $q^2$ yields $q^2\mid (pr)^2-1$, so $q^2\mid pr\pm1$. But $F<I$ requires $pr<q^2$, and both are odd. Thus only $I,F,G$ survives.

* At $J$, $q,r$ split, leaving only $G,L$, which would require $r^2\mid1+p^2$.
* At $M$, $r$ splits and $E,H,K$ are too large. The pair $G,L$ is excluded as at $J$. If $F$ occurs then $pr<q^2/p$ forces $q>p^2$. The sums $1+p^4$ and $1+p^2$ are then smaller than $r^2$, excluding either pair involving $F$.

All possibilities have now been accounted for.
