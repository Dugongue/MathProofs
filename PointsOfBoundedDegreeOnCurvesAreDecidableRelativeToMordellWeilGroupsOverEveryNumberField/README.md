# Points of bounded degree on curves are decidable relative to Mordell–Weil groups over every number field

**Status: written proof, not independently audited. The results are relative to a Mordell–Weil oracle. They are unconditional decision procedures only where the Mordell–Weil group is known.**

## Summary

Let C be a nice curve over a number field K. Consider three questions:
- does C have a closed point of degree exactly e?
- does it have infinitely many?
- does it have infinitely many of degree ≤ d? Equivalently, are the points of degree ≤ d Zariski dense, i.e. does "accumulation" in bounded degree occur?

The confirmed effective Faltings theorem with cosets (Alpöge et al., statements 20/21) says that the K-points of a subvariety V of an abelian variety, off the positive-dimensional cosets contained in V, have explicitly bounded height. Combine this with Abel–Jacobi, the Brauer obstruction for linear systems, Hilbert irreducibility, and the fact that coset unions in a finitely generated abelian group form a Presburger-decidable Boolean algebra. The result: all three questions are computable from generators of the Mordell–Weil group of the Jacobian, together with a K-rational effective divisor in each degree, when one exists. For curves with a K-point, only the Mordell–Weil group is needed.

## Main theorems

Let MW_C be an oracle that returns generators of J(K) for J = Jac(C). Let EFF_C be an oracle that, for each e, returns an effective K-rational divisor of degree e on C or reports that none exists.

**Theorem 1.** Uniformly in C and d, the following are computable from MW_C ⊕ EFF_C:
- PT_e(C): C has a closed point of degree e;
- INF_e(C): C has infinitely many closed points of degree e;
- INF_{≤d}(C): C has infinitely many closed points of degree ≤ d.

More precisely, C^{(e)}(K) has an explicit description as a finite set together with finitely many families. Each family is a linear system ℙ^r (r ≥ 1) or a coset y + B(K) of an abelian subvariety B ⊆ J.

**Theorem 2.** If C(K) ≠ ∅, then EFF_C is trivial, and the three problems are ≤_T MW_C. This holds uniformly over pointed curves.

**Theorem 3 (lower bound).** For elliptic curves E, rank E(K) > 0 ⇔ INF_{≤1}(E) ⇔ INF_1(E). So positive rank many-one reduces to bounded-degree infinitude. Bounded-degree points on curves therefore lie between the genus-one hub g_K (TheGenusOneLayerIsOneTuringDegreePerNumberFieldAndGrowsWithTheField) and Mordell–Weil computation for Jacobians.

**Corollary 4 (unconditional cases).**
- If J(K) is finite, for instance when a 2-descent shows Selmer rank 0, then all three problems are decidable for C.
- If gon_K(C) > 2d, then INF_{≤d}(C) is false (Frey). The finitely many points of degree ≤ d are computable once MW_C is available, and computable outright when J(K) is finite.
- If J(K) has rank 1 with a known generator, all three are decidable.

## What changed

- **OddDegreePointsOnCurvesOfOddGenusAreThePeriodOfThePicardTorsorAndBoundedDegreePointsAreComputableBelowHalfTheGonality (9a62de8):** that package proved finiteness and computability of degree-≤d points when gon > 2d. This package removes the gonality hypothesis. For every d, existence and infinitude of points of degree e and ≤ d are computable from the Mordell–Weil group.
- **AlgebraicPointsOfBoundedDegreeAreUndecidableForEveryDegreeBound (559d32b):** bounded-degree points are undecidable on varieties in general. On curves they sit inside the Mordell–Weil layer. So the undecidability needs dimension ≥ 2.
- **Accumulation:** on curves, density of degree-≤d points equals INF_{≤d}, so it is at the Mordell–Weil level and not Σ⁰₁-hard unless rank computation is.

## Open questions

1. Is MW_C ≤_T {INF_{≤d}(C) : d} for Jacobians of dimension ≥ 2? That is, do bounded-degree infinitude questions compute Mordell–Weil ranks of Jacobians?
2. Can EFF_C be removed? This is the index/period question for Pic^e; compare the period results of 9a62de8.
3. Surfaces: are points of degree ≤ d on surfaces with a fixed fibration over a curve similarly reducible?

## Credits

L. Alpöge et al. (Dec 2026, confirmed; statements 20/21, 31, 32); M. Bhargava, A. Burungale (arXiv 2612.08971); G. Faltings; G. Frey; D. Abramovich, J. Harris; S. Lichtenbaum (Brauer obstruction for linear systems); M. Presburger; J.-P. Serre (Hilbert irreducibility).

Files: [Proof.md](Proof.md).
