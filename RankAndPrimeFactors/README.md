# Integral additivity beyond one term and individual Goldbach tests

## Tensor rank

Write $R$ for integral rank, $r$ for rational third flattening rank and $\delta=R-r$. Direct sums use disjoint coordinates in every mode.

* [Small total excess](SmallExcess.md) proves $R(\bigoplus T_i)\ge\sum r_i+\min(3,\sum\delta_i)$. In particular any list with total excess at most three has additive rank. The pair $(1,2)$ needs no hypothesis about arithmetic obstructions over fields.
* [Two blocks of gap two](TwoGaps.md) have additive integral rank if at least one retains its gap over the rationals. The case where both gaps decrease over the rationals remains open here.
* [Large gaps](Rectangles.md) gives an independent way to mix arbitrarily many large gaps with arbitrarily many one-term arithmetic gaps. If contraction by each nonzero first-mode functional has matrix rank at least $b$ in first dimension $a$, a block attaining integral rank $a+b-1$ can be used in the large-gap list. A more general version allows a specified subspace. Scaled field multiplication gives examples of gap $s-1$ above the **largest** flattening for arbitrarily large $s$.
* For example, take a scaled multiplication block with $d=s=3$ and $m$ copies of a [search tensor](Construction.md) with third flattening rank $r$ whose program outputs the first even integer without a prime pair, if one exists. The total rank is exactly $5+mr$ if Goldbach fails and $5+m(r+1)$ if Goldbach holds. This follows from the large-gap theorem. Distinguishing these values remains an arithmetic problem.

None of these theorems establishes additivity for every tensor. The [earlier one-term theorem](Exact.md), [component argument](Components.md) and [weighted dimension estimate](Weighted.md) are included for the large-gap proof.

## Goldbach

For even $n\ge4$, $R_n$ counts ordered prime pairs, $B_n$ is the Hardy–Littlewood prediction and $C_n$ is the [original phase](Criterion.md). Its nonpositivity implies a prime pair. **An isolated counterexample remains possible in these arguments.**

1. [Forced small factors](ForcedFactors.md) gives a lower bound on the composite contribution at every sufficiently large even target. In particular, $C_n\le0$ forces $R_n>0.01813 B_n/\log\log n$. The [earlier upper estimate](Hybrid.md) gives the reverse sufficient test $R_n\ge0.174 B_n$ for strict negativity. The two inequalities leave a range in which the sign is undetermined.
2. [Modified projections and derivatives](Filters.md) change the test. At the **same complex evaluation point**, a new projection cancels semiprimes. A regularized version is sufficient at every target, and $R_n\ge0.00364 B_n$ guarantees its negativity for all sufficiently large targets. Higher derivatives give still smaller sufficient thresholds. An explicit stopping order makes the derivative sign equivalent to the existence of a prime pair, without proving that sign.
3. [Local asymptotics](LocalSign.md) bounds exceptions by $O(H/(\log X)^A)$ in every interval of length $H\ge X^{8/33+\varepsilon}$ in $(X/2,X]$ for fixed positive $\varepsilon,A$. [Mean signs](MeanSign.md) gives at least $H/100$ strongly negative phases in every interval of length $H\ge X^{2/15+\varepsilon}$ in $[X,2X]$. Both are asymptotic. No numerical threshold is asserted.

These are written proofs. The earlier coefficient lemma in the one-term theorem has a Lean verification. The new proofs have not been formalized in Lean. The [finite checks](Checks.md) and the integer enclosures in the sieve notes test particular identities, examples and constants.
