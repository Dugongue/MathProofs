# Rotation groups of every quadratic form of dimension at least three have undecidable existential theory over every number field

**Status: written proof, not independently audited.**

## Summary

The last open rotation-group case was SO(q)(K) for q of dimension 4 with non-square discriminant δ. There Spin(q) = R_{L/K} SL_1(B′) with L = K(√δ) and B′ = C_0(q), and no factor of Spin is defined over K, so no subgroup of SO(q)(K) of the earlier kinds was available.

This package does not look for such a subgroup. It runs the quaternion plane geometry directly over L inside SO(q)(K) = Γ⁺(K)/K^×, where the Clifford group Γ⁺(K) consists of elements of B′ whose reduced norm lies in K^×:
- a point of the L-plane ℙ(B′_0) is an element x of SO(q)(K) whose square is noncentral; equality of points is commuting;
- orthogonality is the norm-one conjugacy test of the SL_1 package, now read modulo K^×. Soundness: a conjugacy modulo K^× forces λ = ±Nrd(h), and the sign − is excluded because it would make g or h pure, i.e. g² or h² central;
- completeness takes all witnesses from SL_1(B′)(L) = Spin(q)(K), where the Châtelet-surface argument applies over the number field L.

Hilbert's segment arithmetic then interprets L, and (★) for the number field L (not only for K) gives Σ⁰₁-hardness. The isotropic non-square case is handled by unipotents of SL_2(L) ⊂ Γ⁺(K).

## Main theorems

1. **Theorem 1.5.** For every number field K and every anisotropic 4-dimensional q over K with non-square discriminant, H10(K(√disc q)) ≤_m ∃Th(SO(q)(K)); the existential theory with constants of SO(q)(K) is Σ⁰₁-complete.
2. **Theorem 2.3.** The same for isotropic 4-dimensional q with non-square discriminant (U = squares of the centraliser of a unipotent, squaring via the Weyl element m = e_12(s)e_21(−1/s)e_12(s) detected by m² = 1 ≠ m).
3. **Corollary 3.1 (complete classification for rotation groups).** For every number field K and every nondegenerate quadratic form q over K of dimension ≥ 3, the existential theory with constants of SO(q)(K) is Σ⁰₁-complete.

Examples: SO(x² + y² + z² + 3w²)(ℚ) (interpreted field ℚ(√3)); SO(x² + y² + z² − 7w²)(ℚ) (anisotropic, interpreted field ℚ(√−7), so (★) is needed even over ℚ).

| SO(q)(K), K any number field | Existential theory with constants |
|---|---|
| dim 3, dim ≥ 5 | Σ⁰₁-complete (earlier) |
| dim 4, square discriminant | Σ⁰₁-complete (earlier) |
| dim 4, non-square discriminant, anisotropic | **Σ⁰₁-complete (new)** |
| dim 4, non-square discriminant, isotropic | **Σ⁰₁-complete (new)** |
| DP (no inequations), anisotropic | OPEN |

## What changed versus earlier packages

- NormOneQuaternionGroupsAndFourDimensionalRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField, open item 1 (SO(q), anisotropic dim 4, non-square discriminant): answered. Its suggested route (definability of the spinor kernel) is not needed and remains unsettled.
- RotationGroupsOfEveryQuadraticFormOfDimensionThreeOrAtLeastFiveHaveUndecidableExistentialTheoryOverEveryNumberField: the dimension restriction in its title is removed (dimension 4 now included in all cases).

## Open questions

1. DP (equations only) for anisotropic SO(q), SL_1(D), D^×: the inequations "x² noncentral" and "x ≠ X∞" are still used.
2. Existential definability of the spinor kernel Ω(q) in SO(q)(K) for non-square discriminant.

## Credits

(★): Alpöge et al. (Dec 2026, confirmed) with Bhargava–Burungale (arXiv 2611.16130, 2612.08971). Châtelet-surface unirationality: Colliot-Thélène, Sansuc, Swinnerton-Dyer. Clifford groups and Spin of 4-dimensional forms: Knus, Merkurjev, Rost, Tignol. Segment arithmetic: Hilbert, Artin.
