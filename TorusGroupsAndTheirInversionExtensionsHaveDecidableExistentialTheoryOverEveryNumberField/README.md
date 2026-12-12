# Torus groups and their inversion extensions have decidable existential theory over every number field

**Status: written proof, not independently audited.**

## Summary

The decidable side of the group rows in the number-field atlas. For every number field K and every K-torus T, the existential theory with constants (equations and inequations) of the group T(K) is decidable. The same holds for every group containing T(K) with index 2 in which the other coset acts by inversion, such as O(q)(K) for binary q and the full unitary group of a rank-one skew-hermitian quaternionic form.

The proof uses two facts. T(K) is a finite group times a free abelian group, and d-th roots in T(K) are computable. An existential sentence is then a linear system over ℤ with constants in T(K): Smith normal form settles the equations, and Neumann's covering lemma removes every inequation that involves a free coordinate.

## Main theorems

1. **Theorem 2.1.** ∃Th(T(K)) is decidable for every K-torus T, uniformly in (K, T).
2. **Theorem 3.1.** ∃Th(G) is decidable for G ⊇ T(K) of index 2 with the other coset acting by inversion.
3. **Corollary 4.1 (dimension threshold).** Over every K, ∃Th(SO(q)(K)) is decidable for dim q ≤ 2 and Σ⁰₁-complete for dim q ≥ 3, i.e. exactly when SO(q) is non-commutative.

| Group over K | ∃Th with constants |
|---|---|
| K^×, L^×, norm-one tori, U(1), SO(2), O(2) | decidable |
| SU(⟨p⟩), U(⟨p⟩) (rank-one skew-hermitian over a quaternion algebra) | decidable |
| SO(q), dim q ≥ 3 | Σ⁰₁-complete (earlier) |

## What changed versus earlier packages

- AnisotropicUnitaryGroupsAndNormOneGroupsOfEvenDegreeDivisionAlgebrasHaveUndecidableExistentialTheoryOverEveryNumberField, §4 table: the rank-one quaternionic skew-hermitian groups are now settled (decidable). The higher-rank row is settled in SkewHermitianQuaternionicUnitaryGroupsHaveUndecidableExistentialTheoryOverEveryNumberField.
- RotationGroupsOfEveryQuadraticFormOfDimensionAtLeastThreeHaveUndecidableExistentialTheoryOverEveryNumberField: its dimension bound 3 is shown to be sharp.

## Open questions

1. Twisted linear systems over the ℤ[F]-module T(K) for a finite group F of torus automorphisms other than ±1 (normalisers of maximal tori in anisotropic groups, e.g. N(T) in SL_1(D) for deg D odd).
2. The same for S-unit points T(O_{K,S}). These are finitely generated, so the proof goes through verbatim, but it is not written out here.

## Credits

B. H. Neumann (covering lemma); A. Borel (density of rational points). The undecidable side cites Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (arXiv 2612.08971) through the companion packages.
