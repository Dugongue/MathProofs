# Rational matrix completion of rank two is undecidable

Status: informal, not independently audited. Proved in full in `Proof.md`. The only external inputs are the undecidability of H10 over the fields quoted (for ℚ: Bhargava–Burungale, arXiv 2611.16130).

## Main theorem

**Theorem A.** Let K be a field of characteristic ≠ 2. Deciding whether a partial matrix has a completion over K of rank ≤ 2 is equivalent to deciding whether polynomial systems with integer coefficients have solutions in K. The equivalence is a many-one reduction in one direction and a disjunctive truth-table reduction with at most 4^N queries in the other.

**Corollary B.** Rank-≤ 2 completion over ℚ is undecidable, already for partial matrices with integer entries.

**Addendum (`GenericGadgets.md`).** Generic auxiliary points remove the case split. For every infinite field K of characteristic ≠ 2, COMPL_2(K) and POLY(K) are **polynomial-time many-one equivalent**. Consequences:
- rank-2 completion over ℝ is **∃ℝ-complete** (Shitov's theorem gives this for rank 3);
- over ℚ there is **one fixed pattern** P(α, β), with two varying entries, such that P(e+1, n+1) has a rational rank-≤ 2 completion iff n ∈ W_e. The corresponding questions about this one pattern have index-set complexity Σ⁰₂ (finite), Σ⁰₃ (cofinite) and Σ⁰₄ (Turing-complete).

Together with RankTwoIntegerMatrixCompletionIsDecidable (sha 8f376ca) this gives:

| rank bound | over ℤ | over ℚ |
|---|---|---|
| 1 | decidable | decidable |
| 2 | **decidable** | **undecidable (new)** |
| ≥ 3 | undecidable (Shitov 1611.01559) | undecidable (Shitov + Bhargava–Burungale) |

Rank two is exactly where integer and rational low-rank completion separate.

## Why a mathematician outside logic should care

Low-rank completion is a basic problem in numerical linear algebra, algebraic statistics and rigidity theory. Shitov's theorem covers rank three only, and no complexity classification of rank-two completion over a general field was found in the literature. Theorem A shows that rank two is already as hard as solving polynomial equations over any field of characteristic ≠ 2. Over ℚ it is undecidable, over ℝ it is equivalent to the existential theory of the reals (up to the disjunctive reduction), and over ℂ(t) it is equivalent to the open H10(ℂ(t)). Integer rank two remains decidable.

## Method

A rank-2 completion is a configuration of vectors u_i, w_j ∈ K² with prescribed determinants. Up to scaling these are points on ℙ¹(K). Scales exist iff, around every cycle of the bipartite graph of nonzero entries, the alternating product of determinants equals the alternating product of the prescribed values (Lemma 1.2: cycle criterion). Zero entries tie points together, and PGL_2(K) normalises a frame ∞, 0, 1. A 4-cycle through ∞ prescribes a dilation y − c = r(x − c). An 8-cycle through ∞ on both sides prescribes v = y(1 − x). Midpoints give addition and the reflection about 1/2 gives multiplication. A finite case split handles the degenerate positions (x = y, x = 0, x = 1, x = 1/2, …).

## Corollary table

| Prior result | How it appears here |
|---|---|
| Shitov, arXiv 1611.01559, Thm 7 (rank-3 completion ≡ polynomial systems, any commutative ring) | Theorem A is the rank-2 analogue over fields of characteristic ≠ 2 |
| Bhargava–Burungale 2611.16130; 2612.08971 (totally real) | rank-2 completion undecidable over ℚ and over totally real number fields |
| Denef (ℚ(t), ℝ(t)); Pheidas (F_q(t), q odd) | rank-2 completion undecidable over these function fields |
| Tarski | decidable over ℝ and ℂ; over ℝ, equivalent to the existential theory of the reals up to the disjunctive reduction |
| RankTwoIntegerMatrixCompletionIsDecidable 8f376ca (ℤ, rank 2 decidable via SL_2(ℤ)) | **new contrast:** the same question over ℚ is undecidable |
| CommutatorInterfaceForGroupEquations 9160b12; 8f376ca Cor 3.2 (single-commutator systems in H_3(ℤ) decidable) | **new:** single-commutator systems [x_i, y_j] = z^{c_ij} in H_3(ℚ) are undecidable |
| Lattice cross-Gram data (8f376ca Cor 3.1, decidable over ℤ²) | **new:** undecidable over ℚ² for the alternating form and for the hyperbolic plane |

## Open questions

1. ~~One fixed rational pattern~~ and 2. ~~∃ℝ-completeness~~: both answered yes in `GenericGadgets.md`.
3. Characteristic 2. Over ℤ[1/p] and over rings of integers O_K ≠ ℤ, the scales form an infinite unit group but not a field, so neither argument applies directly.

## Credits

Shitov (arXiv 1611.01559); Bhargava–Burungale (arXiv 2611.16130, 2612.08971); Denef; Pheidas; von Staudt (algebra of throws, the ancestor of the dilation gadgets); Diekert–Elder (arXiv 1701.03297) for the integer contrast.
