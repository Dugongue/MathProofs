# One fixed partial matrix and one fixed partial tensor are universal over number rings

Status: informal, not independently audited. Proofs in `Proof.md`.
- Over ℤ, ℤ[t]: PROVED (DPRM only).
- Over every ring of integers O_K: PROVED modulo Koymans–Pagano (arXiv 2412.01768).
- Over ℚ and ℤ[1/m]: PROVED modulo Bhargava–Burungale (arXiv 2611.16130).
- Over O_{K,S}: CONDITIONAL on abc over K, via Bhargava–Burungale (arXiv 2612.08971). abc over K is among Alpöge's announced statements (5/6), treated as proved in this repository.

## Summary

FixedObjectUniversalityForDecisionProblems (Thm 4.3) gives one fixed partial integer matrix M(e, n) whose integer rank-3 completability is exactly n ∈ W_e. TensorRankTwoCompletionIsUndecidable (Cor 3) gives one fixed partial 3-tensor with a single Σ⁰₁-complete parameter. Here both are put in the strong two-parameter form and transported to rings. For every ring R in the list above:

**Theorem.** There are one fixed partial matrix M_R(e, n) and one fixed partial 3-tensor T_R(e, n), with integer entries, all fixed except two entries equal to e and n, such that:
- M_R(e, n) has a completion of rank ≤ 3 over R iff n ∈ W_e;
- T_R(e, n) has a completion of rank ≤ 2 over R iff n ∈ W_e.

Consequently, for the one fixed matrix over R, "the set of completable n is finite / cofinite / decidable / Turing-complete" has the exact complexities Σ⁰₂ / Σ⁰₃ / Σ⁰₃ / Σ⁰₄ of the base package (Cor 2.2).

## Thresholds per ring (integer entries)

| ring | matrices: first universal rank | 3-tensors: first universal rank | source of the rank-2 matrix cell |
|---|---|---|---|
| ℤ, ℤ[t], ℤ[t^{±1}] | 3 | 2 | decidable (RankTwoIntegerMatrixCompletionIsDecidable; IntegerEntryCompletionCollapsesAlongRetractions) |
| imaginary quadratic O_K | 3 | 2 | decidable (ExponentEquationsInVirtuallySpecialGroupsAndBianchiCompletion) |
| ℤ[1/p], real quadratic O_K | 3 or 2 | 2 | OPEN |
| ℤ_(p) | 2 | 2 | universal (UnitCosetsAndRankTwoCompletion) |
| ℚ, every number field (under abc_K) | 2 | 2 | universal (rank 2 over fields) |
| F_q[t], F_q[t^{±1}] | none | none | everything decidable; linear markings are p-periodic |

The tensor column is uniformly 2 in characteristic 0: the third mode copies unknowns across sides, so the units of R play no role. In the matrix column the units decide between 2 and 3.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Lemma: for a domain R, rank-≤ r completion of a pattern containing an r × r identity block is the one-term bilinear system over R | PROVED |
| 2 | Fixed universal M_R and T_R over ℤ and ℤ[t] | PROVED |
| 3 | The same over every O_K | PROVED modulo Koymans–Pagano |
| 4 | The same over ℚ and ℤ[1/m] | PROVED modulo Bhargava–Burungale 2611.16130 |
| 5 | The same over O_{K,S} | CONDITIONAL on abc over K (Bhargava–Burungale 2612.08971) |
| 6 | Over F_q[t] no fixed integer-entry pattern is universal | PROVED (IntegerEntryCompletionCollapsesAlongRetractions) |

## Prior art

Shitov (arXiv 1611.01559, Thm 7) proves rank-3 completion ≡ polynomial systems over any commutative ring. That gives undecidability over each ring with undecidable integer-coefficient H10, but not the fixed pattern. Corollary 4 of TensorRankTwoCompletionIsUndecidable gives undecidability of tensor completion over infinite finitely generated domains. In characteristic 0 this is consistent with the theorem here. In characteristic p it needs the correction recorded in IntegerEntryCompletionCollapsesAlongRetractions. What is new: one fixed pattern with two linear markings, uniformly in the ring, and the per-ring threshold table.

## Open questions

1. The ℤ[1/p] and real quadratic matrix rank-2 cell (unchanged).
2. A single pattern that works for all O_K simultaneously. The Koymans–Pagano definitions of ℤ depend on K.

## Credits

Y. Shitov; P. Koymans and C. Pagano; M. Bhargava and A. Burungale; Y. Matiyasevich; J. Denef and L. Lipshitz (nonvanishing trick); L. Alpöge (announced statements).
