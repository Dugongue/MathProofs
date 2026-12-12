# Norm-one quaternion groups and four-dimensional rotation groups have undecidable existential theory over every number field

**Status: written proof, not independently audited.**

## Summary

Two earlier packages proved Σ⁰₁-completeness for D^× and PD^× (AnisotropicRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField) and for SO(q)(K) with dim q = 3 or ≥ 5 (RotationGroupsOfEveryQuadraticFormOfDimensionThreeOrAtLeastFiveHaveUndecidableExistentialTheoryOverEveryNumberField). Both left SL_1(D)(K) and anisotropic SO(q) of dimension 4 open, because no group-word test of orthogonality was known among norm-one elements. The natural test needs the norm of the axis to be a square.

This package supplies the missing test. Points of the plane ℙ(V_0) are tori of SL_1(D), so two points are equal exactly when their representatives commute. Two points [v], [p] are orthogonal iff, for some noncentral g ∈ T_v and h ∈ T_p, the elements gh and gh^{-1} are conjugate in SL_1(D).
- *Soundness:* trace. tr(gh) − tr(gh^{-1}) = −2bd·B(v, p).
- *Completeness:* gh and gh^{-1} are always conjugate in D^× by v. A norm-one conjugator exists iff q(v) is a norm from K(gh). Choosing h amounts to finding a K-point on a Châtelet surface. That surface has a visible K-point on a smooth fibre, so by Colliot-Thélène–Sansuc–Swinnerton-Dyer it is unirational and has K-points in every needed position.

Hilbert's segment arithmetic then interprets K. With (★) (ℤ Diophantine in every number field: Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale 2612.08971), the existential theories are Σ⁰₁-complete.

## Main theorems

1. **Theorem 3.1.** For every number field K and every quaternion division algebra D over K, the existential theory with constants of SL_1(D)(K) is Σ⁰₁-complete. The reduction from H10(K) is many-one and uniform in (K, D).
2. **Corollary 3.2.** The same holds for PSL_1(D)(K), which is the spinor kernel Ω(q) ⊂ SO(q)(K) of every anisotropic ternary form q.
3. **Theorem 4.1.** For dim q = 4:
   - SO(q)(K) is Σ⁰₁-complete whenever disc q is a square, whether q is anisotropic or isotropic. It contains SL_1(B)(K) as a centraliser defined by equations.
   - O(q)(K) is Σ⁰₁-complete for every anisotropic q.
4. **Corollary 4.2.** O(q)(K) is Σ⁰₁-complete for every anisotropic q of every dimension ≥ 3. Examples: SO(4)(ℚ), and SL_1 of every definite rational quaternion algebra.

| Group over a number field K | Existential theory with constants |
|---|---|
| SL_1(D), D quaternion division | Σ⁰₁-complete (new) |
| PSL_1(D) = spinor kernel of anisotropic ternary SO(q) | Σ⁰₁-complete (new) |
| SO(q), dim 4, square discriminant | Σ⁰₁-complete (new) |
| O(q), anisotropic, dim ≥ 3 | Σ⁰₁-complete (dim 4 new) |
| SO(q), anisotropic dim 4, non-square discriminant | OPEN |
| DP (equations only) of SL_1(D), D^×, anisotropic SO(q) | OPEN |
| SL_1(D), deg D ≥ 3; anisotropic unitary groups | OPEN |

## What changed versus earlier packages

- AnisotropicRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField, open question 2 (SL_1(D)): answered.
- RotationGroupsOfEveryQuadraticFormOfDimensionThreeOrAtLeastFiveHaveUndecidableExistentialTheoryOverEveryNumberField:
  - Remark 2.2 and open item 1 (SL_1(D), anisotropic dimension 4) are answered for SL_1(D), for square discriminant, and for O(q).
  - Its claim "this route is killed in general" concerned the centraliser-and-inverter test. That test is replaced here by a trace-detected conjugacy test.
- UnitDilationLawOverEveryNumberField, "anisotropic G(K): open": SL_1(D) is now settled for the existential theory.
- The constructions are those of Hilbert's segment arithmetic in the anisotropic plane, as in the first package above.

## Open questions

1. Anisotropic SO(q) of dimension 4 with non-square discriminant: is the spinor kernel R_{L/K}SL_1(B′)(K)/±1 existentially definable in SO(q)(K)?
2. DP without inequations: the noncentrality conditions and the affine condition are the only inequations used.
3. Norm-one groups of division algebras of degree ≥ 3, and anisotropic unitary groups.

## Credits

L. Alpöge et al. (Dec 2026, confirmed); M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971); J.-L. Colliot-Thélène, J.-J. Sansuc and P. Swinnerton-Dyer (Châtelet surfaces, 1987); A. Borel; Knus–Merkurjev–Rost–Tignol; J. Voight; E. Artin and D. Hilbert (coordinatisation).
