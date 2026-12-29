# Two short windows in the dyadic expansion

Use the [comparison conventions](Duality.md) with $S=X_{2^k}$ and $D=2^{kn}$. We show that under a sufficient rank hypothesis just **two boundary intervals** in a signed binary expansion can certify the full rate. The intervals can be selected separately and the test permits cancellations between them.

## 1. Arithmetic localization

Write an image from a witness as
$$
 M=\sum_j 2^j B_j,\qquad B_j\text{ integral},\qquad
 \|B_j\|_\infty\le Q .
$$
The local dyadic maps have $O(n)$ binary places at fixed height exponent. Distribute the signed binary expansions, grouping terms by the sum of their places, to get this representation. There are polynomially many place tuples per original copy, since the number of legs is fixed. Thus one can take
$Q=J\,{\rm poly}(n)\|T\|_1^n$,
and any interval sum is a rational image from at most $J\,{\rm poly}(n)$ copies. A factor $2^j$ can be inserted at one leg.

Write $p=cn$ for the original precision. Choose any integer $w$ with $2^w>8(Q+1)$, and $w\le a,b\le p$. Set
$$
 W=\sum_{-a\le j<b}2^jB_j,\qquad
 U=\sum_{-a\le j<-a+w}2^jB_j,\qquad
 V=\sum_{b-w\le j<b}2^jB_j.
$$
For modulus $d$ let $[x]_d$ denote the representative of $x$ of smallest absolute value, breaking ties arbitrarily. Let $\operatorname{nint}$ denote nearest integer. Use both entrywise.

**Lemma.** The exact identity
$$
 X_D=W+R+H,\qquad
 R=[-U]_{2^{-a+w}},\qquad H=-2^b\operatorname{nint}(2^{-b}V)
$$
holds. Moreover $\|R\|_\infty\le(Q+1)2^{-a}$ and $H$ is divisible by $2^b$.

**Proof.** Initially let $R$ be the omitted low tail plus the small error, and $H$ the high tail plus the divisible error. They have the asserted size and divisibility. Reducing modulo $2^{-a+w}$ kills the target, $H$ and $W-U$, and the low bound selects a unique representative. The equation $H+V=X_D-R-(W-V)$ has right side of absolute value at most $1+(Q+1)2^{-a}+Q2^{b-w}<2^{b-1}$. This proves the high formula. $\square$

## 2. Exact consequences

Take arbitrarily small copy exponents $\epsilon>0$ and witnesses with $J\le2^{\epsilon n}$ along unbounded lengths. Assume fixed precision and height along each sequence. Choose windows as above with
$$
 \min(a-\log_2(Q+1), b)\ge 6kn.
$$
For example the precision may be chosen after bounding the exponential rate of $Q$ by $\epsilon+\log_2\|T\|_1+o(1)$, independently of the height constant. The middle sum has dyadic maps with exponential heights after absorbing powers of two. It is a valid image at precision $6k$.

Each of the following hypotheses suffices for $X_{2^k}\lesssim T$.

1. $R+H$ has geometric border partition rank $2^{o(n)}$, with no restriction on how its summands pair the legs. Indeed $W=X_D-(R+H)$ has border partition rank at most one more, so apply the [geometric theorem](Geometry.md).
2. Each of the two window arrays has $2^{o(n)}$ distinct rows or columns on a balanced cut. The cut and choice of side may differ. Entrywise rounding preserves equalities of rows or columns, so each correction has low rank on its chosen cut, implying the first condition.
3. For each window matrix separately, on some balanced cut let $r$ be its rank and $s$ the number of distinct entry values. Suppose $\binom{r+s-1}{s-1}=2^{o(n)}$ for each. On those $s$ values its correction is given by a polynomial of degree at most $s-1$. Expanding entrywise powers of a sum of $r$ rank-one matrices gives at most the stated number of rank-one terms, again implying the first condition.

These statements also apply with a different signed integral expansion whenever the same size, dyadic height and copy bounds hold. A particularly simple sufficient condition is a vacant window on each side, which forces $W=X_D$. The theorem places no rank restriction on the omitted exterior digits or on digits strictly inside the middle interval away from the two windows.

In particular if $\rho>0$ and a sequence costs rate strictly below $\rho$, the minimum over all admissible pairs of windows of the geometric border partition rank of $R+H$ must grow at least exponentially, provided such pairs exist. A subexponential subsequence would contradict the proof. Existence of favorable windows remains open.
