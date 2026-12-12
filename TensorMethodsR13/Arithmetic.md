# An undecidable one-rank gap despite two small rational certificates

For a simple graph $H$ define $\rho_D(H)=\min_{x\in D^{V(H)}}\operatorname{rank}(A_H+\operatorname{diag}x)$, with rank over the fraction field of the domain $D$.

**Theorem.** It is undecidable whether $\rho_{\mathbb Z}(H)=r$ under all the following simultaneous promises.

* $H$ has maximum degree five and girth at least eight.
* Every diagonal over every field has rank at least $r$.
* Three diagonal vectors are supplied. One has entries in $\frac14\mathbb Z$ and rank $r$, another in $\frac19\mathbb Z$ and rank $r$, and the third in $\mathbb Z$ and rank $r+1$. All entries have absolute value at most six.

Thus the integer optimum is either $r$ or $r+1$. Both possibilities admit exact minimum-rank completions over the reals, the rationals and every ring of $p$-adic integers. For every positive modulus the larger minors can simultaneously be made zero. Even supplying the two rational points that certify all these local claims does not decide the integer optimum.

## A selector over integers and local rings

Take any integer polynomial system, compiled to gates $z=-(x+y)$ and $z=-xy$ with pins zero and one as in the [arithmetic graph construction](../TensorMethodsR10/Arithmetic.md). Replace each constant one in the circuit by the wire $s$. Impose

$$
s^2=s,\qquad xy=0,\qquad s+2x+3y=1
$$

using fresh $s,x,y$. When $s=1$, the original computation is active and $x=y=0$ suffices. If $s=0$, all original wires can be zero, but $xy=0,\ 2x+3y=1$ is impossible in integers. These are all integer cases. By [DPRM](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ITP.2019.33), feasibility is undecidable.

Two explicit solutions to the modified system over the rationals have $s=0$ and respectively $(x,y)=(1/2,0),(0,1/3)$. Form multiples by repeated addition and use zero to restore signs. All their wire values are of absolute value at most one, with denominators dividing two and three respectively. The all-zero evaluation is integral and violates only the final target. To implement this literally, impose $s^2=s$ by computing $s-s^2$ and pinning zero. Compute $z=s+2x+3y$ but test $z=1$ by a single prescribed pairing below.

## Cost of the failed test

Use the rank-five Gram construction with three anchor groups. In place of pinning $z$ to one, use a fresh vector $e_4$ fixed by its anchor entries. Prescribe its pairing with $W_z=(0,0,0,z,1)$ to equal one. At the all-zero evaluation this pair has value zero. Write $i,j$ for its two nonanchor indices. Add

$$
(e_i+e_j)(e_i+e_j)^\top
$$

to the evaluated Gram matrix, where the basis here indexes the partial matrix. This fixes the required entry and changes just two free diagonal entries in addition. The resulting rank is exactly six. Eliminating the first five anchor pivots leaves the displayed nonzero rank-one correction. The same asymmetric paths complete every missing off-diagonal pair with two pivots each, leaving a gap of one.

## Bounding the coordinates after degree reduction

In all three evaluations each Gram vector has entries of absolute value at most one. Its squared length is at most five and every pair value $c$ has absolute value at most five. A path realizing $c$ uses center diagonal $1+c$ and zero leaves, adding offsets $1-c$ and $-1-c$ at its endpoints. All individual contributions and the corrected Gram diagonals are bounded by six. Products have denominators dividing four, nine and one respectively.

Apply the [two-cycle construction](../TensorMethodsR12/Arithmetic.md) with at least $2(\deg v+1)$ copies per original vertex, rounded up to a power of two at least eight. Set every check diagonal to zero. Give each offset its own copy at the endpoint, and the base diagonal another copy. This is possible because every offset uses a separate incident path. Thus a possibly large sum becomes a collection of bounded entries with the same aggregate. The exact rank shift is identical in all three evaluations. The earlier field lower bound and the equality criterion for integer diagonals prove the promises and reduction.

## Local tests

For any odd prime use the first rational diagonal in $\mathbb Z_p$. For 2 use the second. Rational vanishing of larger minors persists in the corresponding rings. The field lower bound guarantees rank $r$ upon reduction modulo the prime. Combine reductions at prime powers by the Chinese remainder theorem for any modulus. Another consequence is that a computable bound on the smallest successful integer witness in the yes cases cannot exist, even though an integer witness one rank above optimum is always supplied in those cases.

The checker verifies the selector for every modulus 2 through 1024. It checks the two successful rational evaluations and the failing integral one in the Gram construction for $xy=0,\ 2x+3y=1$, including their diagonal contributions and the exact rank gap. The local arithmetic is elementary. The proposed application is the simultaneous bounded-certificate and rank-gap promise for sparse graphs. A targeted search did not establish priority.
