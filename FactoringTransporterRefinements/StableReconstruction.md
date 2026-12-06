# Sublogarithmic transporter ranks and certified finite-precision factoring

**Theorem.** Let $L=\lceil\log_2(N+1)\rceil$. Integer factoring has a deterministic nonadaptive polynomial-time reduction to determinant-one counts of a single free $\mathbb Z/N$-module, querying only ranks up to $O(L/\log(L+1))$. All queries use the original modulus. The reduction still works with certified relative error at most $1/(256 N^2(L+1)^3)$ in each count. If unrestricted general-linear counts are supplied, the sufficient precision improves to $1/(256 N(L+1)^3)$.

The [earlier reduction](../TransporterCountingFallout/FactoringCounts.md) rounded each inverse power sum separately after multiplication by $N^j$. Here round only the elementary symmetric coefficients, whose common denominator divides $N$ for general-linear counts and $N^2$ for determinant-one counts.

## Reduction and tail control

Trial-divide $N$ up to $P=\lceil8L^2\rceil$ and remove all such factors with multiplicity, leaving $N_0$. If it is one, return the known factorization. Each cyclic-module count at $N$ is the product of the corresponding counts over its primary factors. Divide out the exact contribution of the trial factors, preserving relative errors and leaving a count at $N_0$ without an extra oracle modulus.

Let $\beta=1$ in the general-linear case and $\beta=2$ in the determinant-one case. The successive count ratios after removal of the factor $N_0^{j^2-(j-1)^2}$ give
$$
 U_j=\prod_{p\mid N_0}(1-p^{-j}).
$$
In determinant-one ranks use only $j=2ak\ge2$, so both queried ranks are positive. Put $x_p=p^{-\beta}$ and $S_a=\sum_p x_p^a$. As in the original reduction,
$$
 S_a=\sum_{k\ge1}\frac{\mu(k)}k(-\log U_{\beta ak}).
$$
All $p\mid N_0$ exceed $P$ and there are at most $r=\lfloor L/B\rfloor$ of them, for $B=\lfloor\log_2P\rfloor$. Use this many moments and query ranks through
$$
 M=\left\lceil(\beta L+6\log_2(L+1)+16)/B\right\rceil .
$$
The tail from $\beta ak>M$ is bounded by $4L\,2^{-BM}$, since each $-\log U_j\le2L\,2^{-Bj}$. It is less than $1/(128 N^\beta(L+1)^2)$.

If a positive count has the asserted relative error, its logarithm changes by at most twice that error. Hence log ratios change by at most four times that error. Summing at most $M$ terms preserves a moment error bound $\delta=1/(8N^\beta(L+1)^2)$ after also taking sufficiently precise certified logarithms of the reported positive rationals. The arithmetic precision and all count encodings are polynomial-bit; even using a rounded integer, the claimed accuracy is interpreted as a certified bound on the supplied value. The displayed bounds absorb the Möbius tail and evaluation errors. There are $O(L/\log(L+1))$ ranks and queries. Rank one in the general-linear case uses the known rank-zero count one.

## Stable reconstruction

Let $E(t)=\prod_{p\mid N_0}(1+x_p t)$ and use truncated series through degree $r$. Newton's identities in generating form say
$$
 E(t)=\exp\left(\sum_{a=1}^r(-1)^{a-1} S_a t^a/a\right)\bmod t^{r+1}.
$$
Using the approximated moments gives a rational truncated polynomial $\widetilde E$. Let $D$ be the error in the exponent. In the sum-of-absolute-coefficients norm, $\|D\|_1\le r\delta$. Truncated multiplication is submultiplicative, and $\|E\|_1=\prod_p(1+x_p)\le\exp(L/P)<2$. Therefore
$$
 \|\widetilde E-E\|_1\le 2(\exp(r\delta)-1)\le4r\delta.
$$
Each elementary symmetric coefficient has denominator dividing $N_0^\beta$: any individual term has distinct prime factors in the denominator. Thus round the scaled coefficients $N_0^\beta\widetilde E$ to their unique exact integers. The negative roots of the reconstructed polynomial are the integers $-p^\beta$. Deterministic real root isolation and conclusive integer-root tests recover all of them and then the multiplicities in $N_0$ by division. [Sagraloff and Mehlhorn, certified polynomial root isolation](https://arxiv.org/abs/1308.4088)

For an arbitrary finite commutative ring of known order $N$, the same rounding applies to reciprocal residue field sizes including repetitions, since their product divides $N$. Without trial stripping, use $B=1$ and precision $2^{-O(L)}$, bounding $\|E\|_1$ by $N$. The same argument recovers the full residue field multiset with ranks $O(L)$. The improvement applies to the original unit-order equivalence, whose nearby probabilistic precedent is Hofmann's Proposition 6.1. [Hofmann](https://arxiv.org/pdf/2506.00266#page=10)
