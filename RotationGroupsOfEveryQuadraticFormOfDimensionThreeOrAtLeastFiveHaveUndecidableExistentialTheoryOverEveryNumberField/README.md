# Rotation groups of every quadratic form of dimension three or at least five have undecidable existential theory over every number field

**Status: written proof, not independently audited.**

## Summary

AnisotropicRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField treated anisotropic ternary forms. It interpreted the projective plane through commuting half-turns, and listed "anisotropic groups of higher rank" as open. This package settles every anisotropic form of dimension at least 5.

Take a ternary subspace W and its complement U. For dim U ≥ 3, finitely many rotations of U span End(U), so their centraliser in SO(q) is SO(W) times a finite group. For dim U = 2, the centraliser of one rotation of U is SO(W) × (norm-one torus). In both cases the plane interpretation survives modulo a finite central 2-group. Together with the dilation law for isotropic forms, this gives Σ⁰₁-complete existential theory of SO(q)(K) for every nondegenerate q of dimension 3 or ≥ 5 over every number field K. The input is (★): ℤ is Diophantine in every number field (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale 2612.08971).

The same block-centraliser device extends the triangular-group result from B_3 to every B_n, n ≥ 3, over every subring of every number field. Combined with Bunina–Miasnikov–Plotkin, it covers Chevalley groups of rank ≥ 2 over every subring.

## Main theorems

1. **Theorem 2.1.** For every number field K and every nondegenerate q with dim q = 3 or dim q ≥ 5, ∃Th(SO(q)(K)) with constants is Σ⁰₁-complete. For anisotropic q the same holds for O(q)(K). Examples: the rational rotation groups SO(n)(ℚ) and O(n)(ℚ) for n = 3 and all n ≥ 5.
2. **Lemma 1.1.** If S = SO(q_W)(K) with q_W anisotropic ternary, the existential theory of A × S is Σ⁰₁-hard for every abelian A with finite 2-torsion.
3. **Theorem 3.1.** DP(B_n(R)) is Σ⁰₁-hard for every n ≥ 3 and every subring R of every number field, and Σ⁰₁-complete for computable R. The method is the centraliser of diag(1, 1, 1, −1, …, −1) followed by the B_3 commutator interpretation.
4. **Corollary 3.2.** DP(G_π(Φ, R)) is Σ⁰₁-hard for every Chevalley group of rank ≥ 2 and every subring R of every number field. This includes O_{K,S} with S infinite.

| group over K (number field) | status |
|---|---|
| SO(q), dim q = 3 or ≥ 5, any q | existential theory Σ⁰₁-complete |
| O(q), q anisotropic, dim 3 or ≥ 5 | existential theory Σ⁰₁-complete |
| SO(q), q anisotropic of dim 4; SL_1(D) | OPEN (norm-one obstruction) |
| B_n(R), n ≥ 3, R any subring | DP Σ⁰₁-hard |
| Chevalley rank ≥ 2 over any subring | DP Σ⁰₁-hard |
| SL_2(O_K) (Bianchi, torsion), Aff(O_K) with infinite units, U_n(R) n ≥ 4 | OPEN here |

## What changed versus earlier packages

- **AnisotropicRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField §4.3** listed "anisotropic SO(q), dim q ≥ 4" as open. Dimensions ≥ 5 are now closed. Dimension 4 is reduced to the SL_1(D) obstruction.
- **TriangularGroupsOverEverySubringOfANumberFieldHaveUndecidableEquationsAndCongruenceBianchiGroupsDoNot** covered B_3. All B_n, n ≥ 3, are now covered.
- **UnitDilationLawOverEveryNumberField** covered the isotropic forms. Here they are combined with the anisotropic forms into one statement by dimension.

## Open questions

1. SL_1(D)(K): find a word test for orthogonality of the axes of norm-one quaternions that is valid in every square class.
2. Anisotropic SO(q) with dim q = 4.
3. DP (equations only) of anisotropic SO(q).
4. Full Bianchi groups, Sol lattices, U_n(R) for n ≥ 4.

## Credits

L. Alpöge et al. (Dec 2026, confirmed); M. Bhargava and A. Burungale (2611.16130, 2612.08971); E. Bunina, A. Miasnikov, E. Plotkin (Chevalley groups); F. Dahmani; E. Artin and D. Hilbert (coordinatisation); W. Burnside; A. Borel; P. Koymans and C. Pagano.
