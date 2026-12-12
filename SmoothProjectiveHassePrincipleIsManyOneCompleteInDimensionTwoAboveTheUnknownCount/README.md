# The smooth projective Hasse principle is many-one complete in dimension two above the unknown count

**Status: written proof, not independently audited.**

## Summary

Let n_K be the least number of unknowns for which H10(K) is many-one Σ⁰₁-complete. It is finite for every number field K by the theorem that ℤ is Diophantine in K (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971). For ℚ: n_ℚ ≤ 27 unconditionally, and ≤ 22 under the premises of the external 3k+8 selector.

The earlier single-variety reduction to smooth projective geometrically integral (SPGI) varieties had dimension n_K + 3. This package removes one dimension. It keeps a single output variety, a many-one reduction, and everywhere local solubility.

## Main theorem

**Theorem.** For every number field K there is a computable map f ↦ Y_f, from nonconstant f ∈ K[x_1, …, x_n] to SPGI K-varieties of dimension n + 2, such that:
- Y_f(K) ≠ ∅ ⇔ f has a zero in K^n;
- Y_f(K_v) ≠ ∅ for every place v.

**Corollary.** For every K and every d ≥ n_K + 2, the following are many-one Σ⁰₁-complete for SPGI K-varieties of dimension d:
- having a K-point;
- satisfying the Hasse principle;
- containing a K-rational curve.

The everywhere locally soluble pointless ones form a Π⁰₁-complete set. For ℚ: every d ≥ 29 unconditionally, and every d ≥ 24 under the selector premises.

## Key idea

The affine encoding is f(x) = G(u, y) on 𝔸^n × C, where C: y² = 1 + p u^5 is a genus-2 curve whose rational points are computed by effective Mordell (Alpöge statement 16). The function G vanishes simply at every rational point of C, and its only pole has **prime order ℓ > deg f**. Because ℓ is coprime to every degree that can occur, the fibre product has exactly one place above infinity. That single fact gives two things:
- geometric integrality for every f, whatever its Stein factorisation;
- a rational point of the normalisation at infinity, which yields smooth local points at every place.

## What changed

- **SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField (4a24236):** the bound n_K + 3 is lowered to n_K + 2 for points, the Hasse principle and rational curves. Its open question 3 is answered.
- **RationalCurvesHasseFailuresAndOtherDecisionProblemsOnVarietiesOverEveryNumberField (badbd85):** every statement there that is quantified over dimensions d ≥ n_K + 3 now holds for d ≥ n_K + 2. This includes "every c.e. obstruction misses infinitely many pointless everywhere-locally-soluble SPGI varieties".

## Open questions

1. Dimension n_K + 1. This would need a Poonen-type family with one-dimensional fibres.
2. Brauer–Manin sufficiency in dimension n_K + 2. Dimension n_K + 3 is done in BrauerManinSufficiencyForTheHassePrincipleIsManyOneCompleteOverEveryNumberField.
3. Smooth hypersurfaces and complete intersections (Poonen's question (iii)).

## Credits

L. Alpöge et al. (confirmed statements 14–16); M. Bhargava and A. Burungale; B. Poonen (JEMS 2009); J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer; J. Igusa and A. Schinzel (Lüroth for polynomials). Files: [Proof.md](Proof.md).
