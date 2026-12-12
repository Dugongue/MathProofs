# Brauer–Manin sufficiency for the Hasse principle is many-one complete over every number field

**Status: written proof, not independently audited.**

## Summary

ℤ is Diophantine in every number field K (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971). This package builds one smooth projective geometrically integral ("nice") variety X_f for each polynomial f. The variety X_f has a K-point exactly when f has a K-zero, and it **always** has a nonempty Brauer–Manin set, indeed a nonempty descent set.

The construction hides a copy of Poonen's 2010 insufficiency threefold inside the H10 encoding:
- A genus-2 curve gadget, whose rational points are computed by effective Mordell (Alpöge statement 16), maps into the base.
- All of its K-points go to the Hasse-failing Châtelet fibre.
- Every Brauer class of X_f restricts to that threefold, and the Brauer group of the threefold is that of the curve.

So no knowledge of Br X_f is needed.

## Main theorems

Let n_K be the least number of unknowns for which H10(K) is many-one Σ⁰₁-complete. For ℚ, n_ℚ ≤ 27 unconditionally, and n_ℚ ≤ 22 under the premises of the external 3k+8 selector.

**Theorem A.** For every number field K there is a computable map f ↦ X_f, from nonzero f ∈ K[x_1, …, x_n] to nice K-varieties of dimension n + 3, such that:
- X_f(K) ≠ ∅ ⇔ f has a zero in K^n;
- X_f(A_K)^{Br} ⊇ X_f(A_K)^{et,Br} ≠ ∅, and hence X_f(A_K)^{desc} ≠ ∅ (Demarche, Skorobogatov). Both contain the adelic points of one fibre isomorphic to Poonen's Hasse-failing Châtelet surface.

**Theorem B.** For every number field K and every dimension d ≥ n_K + 3 (for ℚ: d ≥ 30, or d ≥ 25 under the selector premises):
- (a) "the Brauer–Manin obstruction is the only obstruction to the Hasse principle for X" is **many-one Σ⁰₁-complete** for nice d-folds;
- (b) the nice d-folds that violate the Hasse principle without a Brauer–Manin obstruction form a **Π⁰₁-complete**, non-c.e. set;
- (c) the same hardness holds for the étale Brauer–Manin and the descent obstructions.

Membership in (a) uses compactness of X(A_K), Azumaya representability of Brauer classes (Gabber, de Jong), and decidability of the theories of the completions.

**Corollary.** No algorithm decides, for nice varieties of dimension n_K + 3 over K, whether the Brauer–Manin obstruction (or the descent obstruction) explains the absence of rational points. Over every number field there is a non-c.e. family of descent-insufficient Hasse failures in each such dimension.

## What changed

- **HassePrincipleAndBrauerManinSufficiencyAreUndecidableOverEveryNumberField (aa0b386)** showed that Brauer–Manin sufficiency is Σ⁰₁-hard for singular joins. Here the statement is for nice varieties, it is Σ⁰₁-complete, and the reduction is many-one.
- **SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField (4a24236)** listed "Brauer–Manin sufficiency for SPGI" as open. The OR with Poonen's 3-fold was blocked there by a missing section. That item is now closed by building the Poonen curve into the base.
- **New lemma (§1 of the proofs):** the base change ρ in Poonen's Proposition 6.2 can be taken étale above the branch locus of the degeneracy curve. This is computable.

## Open questions

1. Dimension n_K + 2 for this statement.
2. Σ⁰₁ membership of étale-Brauer and descent sufficiency.
3. Smooth complete intersections and hypersurfaces, which have no maps to curves of genus ≥ 1 in dimension ≥ 3.

## Credits

L. Alpöge et al. (confirmed statements 14–16: effective Mordell); M. Bhargava and A. Burungale (2611.16130, 2612.08971); B. Poonen (JEMS 2009, Annals 2010); J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer (Châtelet surfaces); C. Demarche and A. Skorobogatov (descent equals étale Brauer–Manin); O. Gabber and A. J. de Jong (Azumaya representability). Files: [Proof.md](Proof.md).
