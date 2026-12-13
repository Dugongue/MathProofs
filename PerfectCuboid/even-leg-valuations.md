# The three even legs and the diagonal $p^4q^3$

**Theorem.** No primitive perfect cuboid has body diagonal $D=p^4q^3$ with distinct primes $p,q$.

The argument uses the even leg of each triangle whose hypotenuse is $D$, whether that leg is an edge or a face diagonal. We give the resulting exclusion first for a larger class of angular exponents.

## A 2-adic exclusion

Write $D=p^a q^b$ with distinct primes and consider the reduced denominators of the edges divided by $D$. Suppose these are

$$
D,\qquad p^a q^d,\qquad p^c q^b,
\qquad 0<c<a,\quad 0<d<b.
$$

**Lemma.** This is impossible whenever $v_2(a)\ge v_2(c)+2$ and $v_2(d)=v_2(b)+1$.

**Proof.** The first denominator gives a primitive Pythagorean triangle, so $p,q\equiv1\bmod4$. Take Gaussian primes $\pi,\rho$ above them and put

$$
X_j+iY_j=\pi^{2j},\qquad U_j+iV_j=\rho^{2j}.
$$

The real parts are odd and the imaginary parts even. For each positive $j$,

$$
v_2(Y_j)=v_2(Y_1)+v_2(j),\qquad v_2(V_j)=v_2(V_1)+v_2(j).
$$

Indeed at odd $j$ the imaginary part divided by the base imaginary part is odd by the binomial expansion. Each doubling increases the valuation by one by the double-angle formula.

For a denominator $p^i q^j$, Gaussian unique factorization shows the even leg is $p^{a-i}q^{b-j}|Y_iU_j\pm X_i V_j|$, since either conjugate may occur and the odd leg is the real part of the reduced product. Its valuation is therefore the smaller of $v_2(Y_i),v_2(V_j)$, with a tie giving a strictly larger valuation.

Put $h=v_2(Y_c)$ and $k=v_2(V_b)$. The three valuations are the minima of the following pairs, with the same rule for ties.

$$
(h+e,k),\qquad(h+e,k+1),\qquad(h,k),\qquad
e=v_2(a)-v_2(c)\ge2.
$$

The three even legs form a Pythagorean triple. There are exactly two even edges, and the even leg corresponding to the remaining odd edge is the face diagonal across those two edges. Thus the smallest valuation must occur exactly twice and the third valuation must exceed it by at least two. To see this, divide out the common power of two and use squares modulo $4$ and $8$.

If $h<k$, only the third pair has minimum $h$. If $h=k$, only the first yields $k$ after accounting for the tie in the third pair. If $h>k$, the valuations are $k,k+1,k$. All three cases are impossible. $\square$

## Assembly

In a primitive perfect cuboid, at least one edge is prime to each prime dividing $D$, and reduction of the sum of edge squares shows there cannot be just one such edge. Thus both prime powers occur in full in at least two denominators. At least one denominator is full and three are impossible by the two primitive representations up to order and signs.

For $D=p^4q^3$, a pure prime-power denominator is excluded by [one full denominator](one-full-denominator.md) or [two full denominators](two-full-denominators.md). With two full denominators, a third still containing a full exponent is excluded by the [common prime power theorem](common-prime-phase.md), as the normalized exponent is at most $4$.

The residual patterns are

$$
(D,D,p^c q^d)\quad\text{and}\quad (D,p^4 q^d,p^c q^3),
\quad 1\le c\le3,\quad 1\le d\le2.
$$

If $c\le2$, the half-exponent cases in [cubic diagonals](cubic-diagonals.md) apply to both patterns with primes interchanged. Assume $c=3$.

* **One full denominator, $d=2$.** The lemma above applies directly.
* **One full denominator, $d=1$.** The [two-prime divisibility estimates](two-prime-gaps.md) give $p^2<\sqrt2\,q^2$ and $q^4<\sqrt2\,p^{7/2}$. Hence $\sqrt p<2\sqrt2$, forcing $p=5$. Then $q^4<\sqrt2\cdot5^{7/2}<5^4$, impossible.
* **Two full denominators, $d=1$.** The direct tests at $q$ give $q^4<\sqrt2\,p^4$ for equal parities of the full edges and $q^4<p^4$ for opposite parities, using a single coordinate in the latter test. Thus $p^2>q^2/2^{1/4}$ in the first case and $p>q$ in the second. These meet the two parity bounds of the two-full argument in [cubic diagonals](cubic-diagonals.md) with primes interchanged.
* **Two full denominators, $d=2$.** The [order argument](unequal-orders.md) excludes equal parities, since $\delta_p=2$ and $\delta_q=1$. For opposite parities it gives $q^2<\sqrt2\,p^2$ and $p^2\mid U_3V_3$. Write $\rho=x+iy$. Factoring $U_3+iV_3=(\rho^3)^2$ shows that $p^2$ divides a coordinate or a signed sum of the coordinates of $\rho^3$. Each choice factors as a linear factor times one of $x^2-3y^2,3x^2-y^2,q+4xy,q-4xy$. The factors within each choice are coprime at $p$ since $p\ge5$ and $\gcd(x,y)=1$, as in the cubic divisibility argument. Thus $p^2\le3q<3\cdot2^{1/4}p$, impossible for $p\ge5$.

This proves the theorem. $\square$

For earlier work on body diagonals see [Korec](https://www.dml.cz/handle/10338.dmlcz/132903). This informal exclusion does not settle the general perfect cuboid problem.
