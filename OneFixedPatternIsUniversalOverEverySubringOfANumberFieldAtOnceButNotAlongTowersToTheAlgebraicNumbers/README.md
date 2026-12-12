# One fixed pattern is universal over every subring of a number field at once, but not along towers to the algebraic numbers

**Status: written proof, not independently audited.** Theorems 1–2 are PROVED (unaudited) from the subring-uniform definition of ℤ (HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField, Corollary 2.2). That definition rests on Bhargava–Burungale (arXiv 2612.08971) and abc over number fields (Alpöge et al., Dec 2026, confirmed). Theorem 3 is PROVED (unaudited) from quantifier elimination for algebraically closed and real closed fields.

## Summary

FixedObjectUniversalityForDecisionProblems (Theorems A, B, D) built one fixed bilinear pattern over ℤ, and one fixed partial integer matrix of rank-3 type, whose answer sets are exactly the c.e. sets W_e. Its open question 3 asked about other base rings. This package settles the number-field part and marks where uniformity stops.

**Theorem 1 (one pattern for all subrings of K).** For every number field K and every r ≥ 1 there is a pattern Γ*_{K,r}, with coefficients in {0, ±1} and at most three terms per equation, such that for **every** unital subring R ⊆ K:

  Γ*_{K,r} with right sides (e, n) is solvable in R^r for the standard pairing ⟺ n ∈ W_e.

This covers O_K, every O_{K,S} with S finite or infinite, non-noetherian subrings, and K itself. The same holds for every unimodular pairing over R.

**Theorem 2 (one partial matrix for all subrings of K).** For every K there is one partial matrix M_K(e, n), with fixed entries in {−1, 0, 1, 2} and two entries equal to e and n, such that for every subring R ⊆ K: M_K(e, n) has a completion with entries in R and rank ≤ 3 ⟺ n ∈ W_e. For the one fixed matrix and every R at once, "R_e finite" is Σ⁰₂-complete, "cofinite" and "decidable" are Σ⁰₃-complete, and "Turing-complete" is Σ⁰₄-complete.

**Theorem 3 (no uniformity along towers).** Let φ be any fixed positive-existential formula with integer coefficients and two numeral ports, for instance any fixed pattern of Theorems 1–2. Put A_R(φ) = {(e, n) : R ⊨ φ(e, n)} and U = {(e, n) : n ∈ W_e}.
- (a) If L is algebraically closed of characteristic 0, or real closed, then A_L(φ) ≠ U, and in fact A_L(φ) differs from U in infinitely many rows e.
- (b) For every increasing chain of rings R_1 ⊆ R_2 ⊆ ⋯ whose union is ℚ̄ or ℚ̄ ∩ ℝ, the indices i with A_{R_i}(φ) = U form a finite interval.
- (c) No fixed pattern has answer set U over every number field, or over every real number field, or along any directed family of number fields with union ℚ̄ or ℚ̄ ∩ ℝ.

So **exact fixed-object universality is uniform over all subrings of one number field, and never over a tower to the algebraic numbers**.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Theorem B of the base package over every subring of K, one pattern per K | PROVED (unaudited) |
| 2 | Theorem D (rank-3 completion, fixed partial matrix) over every subring of K, one matrix per K | PROVED (unaudited) |
| 3 | Exact universality fails along every tower to ℚ̄ or ℚ̄ ∩ ℝ; it holds on a finite interval only | PROVED (unaudited) |
| Q1 | One pattern exactly universal over all number fields of degree ≤ d (d ≥ 2) | OPEN (equivalent in spirit to UniformDiophantineIntegersAcrossNumberFields, open question 1) |
| Q2 | One pattern whose answer set over every number field K is Σ⁰₁-complete, though not equal to U | OPEN; Theorem 3 does not exclude it |
| Q3 | Rings of integers of all number fields: is there one pattern exactly universal over every O_K? The union ℤ̄ has decidable H10 (Rumely), but we do not prove the tameness used in Theorem 3 for ℤ̄ | OPEN |

## Base rings: where this sits

| Ring | Linear markings, fixed pattern | Source |
|---|---|---|
| ℤ | universal | FixedObjectUniversalityForDecisionProblems |
| every subring of a number field K (one pattern per K) | universal | Theorems 1–2 |
| ℤ[t_1, …, t_m], ℤ[G], integer coefficients | same as ℤ: universal | retraction principle, IntegerEntryCompletionCollapsesAlongRetractions |
| rings of characteristic p | never: answer sets periodic mod p | IntegerEntryCompletionCollapsesAlongRetractions, Result 7 |
| tower unions ℚ̄, ℚ̄ ∩ ℝ | never: answer sets tame | Theorem 3 |

## What changed versus earlier packages

- **FixedObjectUniversalityForDecisionProblems**: open question 3 (base rings) is answered for all subrings of all number fields. The pattern depends on the field and not on the ring.
- **HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField**: its one-reduction-per-field theorem becomes a one-object-per-field theorem, with exact answer sets and the index-set table.
- **UniformDiophantineIntegersAcrossNumberFields**, Theorem 2.1: no definition of ℤ is uniform along large towers. Theorem 3 is the analogue for exact answer sets of fixed patterns, with the interval form (b).

## Prior art

The construction is the frame compiler of the base package run over R, plus the subring-uniform polynomial F_K. Theorem 3 uses only Chevalley–Tarski. We found no earlier statement of either.

## Credits

M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971). L. Alpöge et al. (Dec 2026, confirmed), statements 5/6. Y. Shitov (arXiv 1611.01559; rank-3 completion). P. Koymans and C. Pagano. R. Rumely (algebraic integers). Davis, Putnam, Robinson, Matiyasevich; J. P. Jones. C. Chevalley; A. Tarski. Repository packages named above.
