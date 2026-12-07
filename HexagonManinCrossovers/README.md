# Hexagon × Manin crossovers

Crossover theorems combining works deposited on [Hexagon](https://hexagonmath.org) with the fixed-bilinear undecidability theorem ([BilinearDiophantineUndecidability](../BilinearDiophantineUndecidability)), its compiler and its back ends ([ManinThresholdCompanions](../ManinThresholdCompanions)). Full statements and proofs: [Proof.md](Proof.md).

**Status: informal written proofs, not independently audited.** Most Hexagon works used here are AI-written, and their authors state that no human has checked them. Any result marked CONDITIONAL depends on such a work at the step named.

## Proved (classical inputs; Hexagon only in side clauses)
- **Field form (I §1).** Over a number field K, HTP over each residue field of the adjoint centre of B reduces to the raw bilinear problem RAW_K(B), and RAW_K(B) reduces to HTP(K). So "fixed-B undecidability over Q for every B" is equivalent to "HTP is undecidable over every number field". Rational-target extension problems have the same dichotomy as integral ones.
- **Left unknowns over fields (I §3).** BLIN_r(K) is decidable for r ≤ 2, and HTP_{r−1}(K) ≤ BLIN_r(K) ≤ HTP_r(K).
- **Noetherian GK ≤ 1 (II §1).** A finitely generated, infinite, one-sided Noetherian F_q-algebra of Gelfand–Kirillov dimension ≤ 1 has Σ⁰₁-complete bilinear problem BL. So any Noetherian ring with decidable BL has GK ≥ 2. For the rank-two truncated algebras of Hexagon 2612.00214, BL is decidable iff the algebra is finite.
- **Truncated free products (II §2).** F_q⟨x_1,…,x_r⟩/(x_i^{n_i}), r ≥ 2, has undecidable Diophantine and bilinear problems. Mare's algebra is exactly K⟨x,y⟩/(xⁿ, y²).
- **Brace products (II §3).** The P = ∅ brace on Z³ (Hexagon 2612.00298) has Σ⁰₁-complete BL.
- **Five-element monoid (III.A).** For the 2×2 rectangular band with identity adjoined (classifying space ≃ S²), functor extension is c.e.-complete in dimension 4 and decidable in dimension ≤ 3.
- **Kochen–Specker orthogonality (III.B, from Hexagon 2612.00181).** Deciding whether a graph has an orthogonal representation in R³ with pairwise non-parallel vectors is ∃R-complete. The same holds for the faithful version and for C4-free bipartite graphs. Over Q, and equivalently on cubic grids, it is equivalent to HTP(Q). The parallel-allowed version (∃R compendium CG-Open16) remains open.
- **Three 4-cells (III.C).** On nonsingular nets with b₂ ≥ 19, rational retraction onto S² is decidable (Heath-Brown 2017).
- **Rank logic (IV X1).** Finite-homotopy extension problems are finite-template CSPs whose core has a weak near-unanimity polymorphism iff the target is an H-space. They are never definable in FPC, and not definable in FPR outside the H-space case.
- **Over C and R (IV X3).** For every nonzero integral B, RAW_C(B) is polynomial-time equivalent to Hilbert's Nullstellensatz. RAW_R(B) is ∃R-complete iff some factor of the centre has a real place. Bounded-pathwidth two-term ±1 systems are NP-hard over C.

## Conditional on unverified Hexagon works
- Totally real fields (Ryan, 2612.00096): homogeneous bilinear problems and rational lines on smooth hypersurfaces are Σ⁰₁-complete.
- Over Q (Jaswal 2611.01058; Sun–Xie 2612.00568): BLIN_r(Q) is undecidable for r ≥ 109.
- General monoid cutoff (2611.01042); three-cell asymptotic count (2611.01222); "EXT ∈ FPR ⟺ H-space" (2612.00515, 2612.00447, 2612.00516); RAW_C(B) ∈ AM (2611.01018, or GRH).

## Open
- Integer bilinear systems with 3 ≤ r ≤ 5 left unknowns.
- The least order of a monoid with undecidable extension (at most 5).
- Integral three-cell retraction.
- Whether every affine GK1 algebra has undecidable BL (Question 4.2).
- RAW_R(B) for totally imaginary centres.

## Credit
Hexagon works used, with their stated authorship:
- 2612.00096 (J. Ryan)
- 2611.01058 (M. Jaswal)
- 2612.00568 (Z.-W. Sun, J. Xie)
- 2612.00214, 2612.00515, 2612.00447, 2612.00516 (Wu, Peng)
- 2612.00298 (A. Caranti, prompts)
- 2612.00181 (Hsu)
- 2611.01042 and 2611.01426 (Alderliefste)
- 2611.01222 (Molla)
- 2611.01018 (sponsor F. Alderliefste)

Each work's exact authorship line is quoted in Proof.md.
