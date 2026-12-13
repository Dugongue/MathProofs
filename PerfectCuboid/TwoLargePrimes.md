# Excluding two large primes on a cuboid edge

**Theorem.** Let $m$ be any positive integer, with no restriction on its prime factors. For odd primes $m^2<q<r$, no primitive perfect cuboid has a normalized edge $N=mqr$.

Here the normalization of an edge $a$ is $a/\gcd(a,2)$. In conjunction with [the prime bound](PrimePowerEdges.md), the theorem gives a finite procedure for every fixed $m$ to determine all pairs of distinct odd primes $q<r$ coprime to $m$ that can occur. It suffices to test

$$
q\le m^2,\qquad r<\sqrt{2}\,m q.
$$

For each pair in this range, compute all possible partners by the factorization below and test the Pythagorean relation and primitivity directly. Even the other two edges are then determined by a finite list. The proof of the theorem itself uses no computation.

## Factor pairs

Suppose such an edge exists. Let $b,c$ be the other edges and $d$ the opposite face diagonal. For $i=b,c,d$, put $h_i=\sqrt{a^2+i^2}$, $g=\gcd(a,2)$ and $\epsilon_b=\epsilon_c=1$, $\epsilon_d=-1$. As in [the factor-pair argument](PrimePowerEdges.md), the two integers $(h_i\pm i)/g$ have product $N^2$. Let $R_i>1$ be the larger factor divided by $N$, so that

$$
2i/a=f(R_i),\qquad f(z)=z-1/z,\qquad \sum_i\epsilon_i f(R_i)^2=0.
$$

The three ratios are distinct, $R_d$ is largest, and $R_d$ is less than $\sqrt2$ times the second largest because $f(z)/f(y)>z/y$ for $z>y>1$. Also $f(z)^2-f(y)^2>z^2-y^2-1$ in this range.

Say $s\in\{q,r\}$ splits in row $i$ when it divides both factors. This is equivalent to $s\mid i$ and happens in at most one row for each $s$ by primitivity. If $s$ splits, write the other rows' factors as $s^2u_x,v_x$ and $s^2u_y,v_y$. Then

$$
s^2\mid \epsilon_x u_x^2+\epsilon_y u_y^2.
$$

Indeed reducing the Pythagorean relation on the factor differences modulo $s^2$ first gives the congruence for the $v$ values. Use $u_xv_x=u_yv_y=(N/s)^2$ prime to $s$ to obtain it for the $u$ values. For a split at an edge this gives $s^2\mid u_x\pm u_y$ for some sign since $s$ is odd and neither $u$ is divisible by $s$. Also $u_x\ne u_y$ since the corresponding partners are distinct.

Put $L=m^2$. Each row has one of the following forms with a positive divisor $U$ of $L$ depending on the row.

| Placement of $q,r$ | Ratio |
|---|---|
| Neither splits, both squares in the same factor | $Uqr/m$ |
| Neither splits, squares in opposite factors | $Ur/(mq)$ or its reciprocal |
| Only $q$ splits | $Ur/m$ |
| Only $r$ splits | $Uq/m$ |
| Both split | $U/m$ |

The orientations in the first, third and fourth lines use $q,r>m^2$. In the second line we orient the indicated fraction by the factor containing $r^2$. In particular the second line gives $R_i\le mr/q$, and its factors containing $r^2$ and $q^2$ are respectively $Ur^2$ and $(L/U)q^2$.

## Elimination of the first line

In the first line every ratio is at least $qr/m>mr$, larger than any ratio in the other lines. If all three rows have that form, expanding the relation for $f$ gives

$$
A(qr)^2+B/(qr)^2=2L,\qquad
A=\sum_i\epsilon_i U_i^2,\qquad
B=\sum_i\epsilon_i (L/U_i)^2.
$$

Since $|B|\le 2L^2$ and $(qr)^2>2L+2$ as well as $(qr)^2>L^2$, the equality forces $0<A<1$, impossible.

If exactly two rows have this form, their squared ratios differ by at least $3(qr/m)^2$ since their coefficients are distinct positive integers. This is greater than $(mr)^2+1$, excluding the third partner.

If just one row has this form it belongs to $d$. Suppose first that the two other rows contain separate splits, one at $q$ and one at $r$. At the split of $r$, the other two $u$ values are $q^2U$ and $qV$ for divisors $U,V$ of $L$. Thus $r^2\mid qU\pm V$, impossible since the nonzero absolute value is at most $L(q+1)<r^2$.

Otherwise at least one other row is in the second line. The difference between the squared ratio of $d$ and that of the larger edge partner is at least

$$
(qr/m)^2-(mr)^2=(q^2-L^2)r^2/L>2r^2.
$$

This exceeds $(mr/q)^2+1$, a contradiction.

## At most one row with splits

If no split occurs then all three rows use the second line. The expansion now gives

$$
A(r/q)^2+B(q/r)^2=2L
$$

with the same definitions, because $f(z)^2=f(1/z)^2$. Hence $q^2\mid A$ and $r^2\mid B$. Both are at least $-L^2$ and therefore nonnegative. A nonzero term would give at least $q^2>2L$.

If only one row contains splits, choose a prime $s$ split there. In the other two rows $u_x,u_y$ are divisors of $L$. A split at an edge is impossible since $0<|u_x\pm u_y|\le2L<s^2$. At $d$, the split requires $s^2\mid u_x^2+u_y^2$. The sum is below $2s^2$ and hence equals $s^2$. Both divisors cannot be proper since then the sum is at most $L^2/2$. If one is $L$, the other divides both and must divide $s$, so it is 1. But $L^2+1$ is not a square.

## Two rows with splits

There is one split at each prime in different rows. The remaining row uses the second line. If $r$ splits at an edge the $u$ values at $r$ in the other rows are $qU$ and $W$ for divisors of $L$. Again $r^2\mid qU\pm W$ is impossible by size.

Thus $r$ splits at $d$, and $q$ at an edge. Denote their ratios respectively by $Uq/m,Vr/m$ and orient the third ratio as $Wr/(mq)$ up to inversion. Write $W'=L/W$. Reading off the two congruences gives

$$
q^2\mid Ur\pm W',\qquad
r^2\mid (Vq)^2+W^2.
$$

Let $e=\gcd(U,W')$ and $h=\gcd(V,W)$. Because all coefficients divide $L$, the two least common multiples divide $L$, giving $U/e\le W$ and $V/h\le W'$. We may cancel the gcds since $q,r>L$. Thus

$$
q^2\le (U/e)r+W'/e\le Wr+W',
\qquad r^2\mid ((V/h)q)^2+(W/h)^2.
$$

If $r\le W'q$ the first inequality gives $q^2\le Lq+L<q^2$. Hence $r>W'q$. Now both terms squared in the divisibility are strictly below $r$, so their squares sum to exactly $r^2$. Put $w=W/h$. The resulting Pythagorean identity gives $q^2\mid(r-w)(r+w)$. Since $q$ is odd and $q\nmid w$, this requires $r+w\ge q^2$. Yet

$$
r+w<(V/h)q+2w\le W'q+2W.
$$

For $W=1$ the right side is $Lq+2<q^2$. For $W\ge2$ it is at most $Lq/2+2L<q^2$ because then $q>L\ge4$. This final contradiction proves the theorem.
