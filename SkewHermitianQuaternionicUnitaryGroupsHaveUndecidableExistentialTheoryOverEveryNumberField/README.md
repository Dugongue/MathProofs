# Skew-hermitian quaternionic unitary groups have undecidable existential theory over every number field

**Status: written proof, not independently audited.**

## Summary

This package settles the last classical anisotropic type-D row of the atlas: special unitary groups SU(h) of skew-hermitian forms over a quaternion algebra Q with its canonical involution. These are the K-forms of SO_{2n} that do not come from quadratic forms.

- **Rank 2.** A = End_Q(V) has degree 4 with an orthogonal involution σ. The Clifford algebra C(A, σ) is a quaternion algebra over the discriminant algebra Z, and SU(h)(K) = Γ(A, σ)(K)/K^×.
  - Z a field: the Clifford-group argument already used for 4-dimensional quadratic forms with non-square discriminant applies unchanged. It needs only that Γ ⊆ C^×, that spinor norms lie in K^×, and that SL_1(C)(Z) ⊆ Γ. So H10(Z) reduces.
  - Z split: C = C_+ × C_−, and at least one factor is a division algebra because the K-rank is ≤ 1. The centraliser of two constants from the other factor is exactly SL_1(C_+)(K), and the quaternion sandwich lemma applies.
- **Rank n ≥ 3.** Centralise t = −1 on a rank-2 subform, then finitely many constants on the complement. This leaves SU(h_2)(K) × A_0 with A_0 abelian (±1, or a norm-one torus when the complement has rank 1). All three rank-2 arguments are checked to survive an abelian direct factor. In the isotropic split-Clifford case, squares are replaced by commutators with diag(2, 1/2).
- **Rank 1.** The group is a norm-one torus, so its existential theory is decidable (companion torus package).

## Main theorems

1. **Theorem 1.2 (rank 2).** H10(F) ≤_m ∃Th(SU(h)(K)), with F = Z = K(√disc h) if that is a field and F = K otherwise. The same holds for every group between Spin-image × 1 and SU(h)(K) × (abelian).
2. **Theorem 2.1 (rank ≥ 3).** ∃Th(SU(h)(K)) is Σ⁰₁-complete.
3. **Corollary 3.1 (classification).** For every number field K, every quaternion algebra Q and every skew-hermitian h over (Q, γ) of rank n: decidable for n = 1, Σ⁰₁-complete for n ≥ 2.
4. **Corollary 3.2.** For every central simple algebra of degree 4 with orthogonal involution (split, M_2(Q), or division), ∃Th(O⁺(A, σ)(K)) is Σ⁰₁-complete.

| Type-D group over K (any number field) | ∃Th with constants |
|---|---|
| SO(q), dim q ≥ 3 (incl. dim 4) | Σ⁰₁-complete (earlier) |
| SU(h), h skew-hermitian over quaternion Q, rank 1 | decidable (torus) |
| SU(h), rank ≥ 2 | **Σ⁰₁-complete (new)** |
| O⁺(A, σ), deg A = 4, A division | **Σ⁰₁-complete (new)** |

When Z is a field, the interpreted field is Z = K(√disc), not K. As for rotation groups, (★) is needed for Z even when K = ℚ: for an imaginary quadratic Z, Bhargava–Burungale's totally real case does not apply.

## What changed versus earlier packages

- AnisotropicUnitaryGroupsAndNormOneGroupsOfEvenDegreeDivisionAlgebrasHaveUndecidableExistentialTheoryOverEveryNumberField, §4 table row "Quaternionic skew-hermitian (type D): not treated": settled, Σ⁰₁-complete for rank ≥ 2 and decidable for rank 1.
- RotationGroupsOfEveryQuadraticFormOfDimensionAtLeastThreeHaveUndecidableExistentialTheoryOverEveryNumberField: its Clifford-group method is isolated as depending only on (C quaternion over Z, Γ ⊆ C^×, spinor norm in K^×, Spin = R_{Z/K}SL_1(C)), and extended to direct products with abelian groups.

## Open questions

1. The full unitary group U(h)(K) for rank ≥ 2, and the Spin and adjoint isogeny types in general rank.
2. DP (equations only) for the anisotropic cases.
3. Inner type A with odd degree (SL_1(D), D^×, deg D odd) and SU(D, τ). These have no semisimple-rank-one K-subgroup and are still open.

## Credits

Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (arXiv 2612.08971) for (★); Knus–Merkurjev–Rost–Tignol (Clifford algebras and groups of algebras with involution); Scharlau (diagonalisation of ε-hermitian forms); Colliot-Thélène–Sansuc–Swinnerton-Dyer through the norm-one conjugacy test of the companion packages.
