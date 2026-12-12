# Symmetric, skew and semidefinite low-rank completion share the rectangular thresholds

Status: informal, not independently audited. Proofs in `Proof.md`. The reductions are elementary. Decidability cells rest on RankTwoIntegerMatrixCompletionIsDecidable and RankLawForIntegralBilinearForms (both modulo Diekert–Elder, arXiv 1701.03297). Universality cells rest on FixedObjectUniversalityForDecisionProblems (Thm 4.3) and RankTwoRationalMatrixCompletionIsUndecidable (GenericGadgets addendum, with Bhargava–Burungale, arXiv 2611.16130).

## Summary

A partial **symmetric** (or skew-symmetric, or positive semidefinite) matrix asks for a completion of rank ≤ r that keeps the symmetry. One reduction, *bipartite symmetrisation*, puts a rectangular partial matrix C into the off-diagonal blocks and leaves both diagonal blocks blank. It shows that symmetric, Gram and PSD completion of rank ≤ r, and skew completion of rank ≤ 2r, are at least as hard as rectangular completion of rank ≤ r (resp. 2r). The reduction keeps the pattern fixed, so the fixed-pattern universality transfers. Over ℤ:

| rank bound | rectangular | symmetric | PSD / Gram in ℤ^r | skew |
|---|---|---|---|---|
| 1 | decidable | **decidable** (all patterns) | **decidable** | (rank 0 only) |
| 2 | decidable | bipartite patterns decidable; **general patterns OPEN** | Gram in ℤ²: decidable (RankLaw 1.2); PSD general: OPEN | **decidable** (= det systems, RankLaw 1.2) |
| 3 | universal, one fixed pattern | **universal, one fixed pattern** | **universal, one fixed pattern** | (odd: same as 2) |
| 4 | universal | universal | universal | **universal, one fixed pattern** |

Over ℚ, rank 2 is universal in all four columns, with one fixed pattern. So rank 2 separates ℤ from ℚ for skew matrices exactly as for rectangular ones. Over ℝ, symmetric and PSD completion of rank ≤ 2 (diagonal blank) is ∃ℝ-complete.

**Diagonal versus blank diagonal.** If every diagonal entry of a partial PSD matrix over ℤ is prescribed, completion is decidable for every rank: by Cauchy–Schwarz all entries are bounded. So universality of PSD completion lives entirely in blank diagonal entries.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Bipartite symmetrisation: Sym(C) has a symmetric (resp. PSD, resp. Gram VVᵀ with V of width r) completion of rank ≤ r over a PID or field R ⟺ C has a completion of rank ≤ r over R (PSD for R ⊆ ℝ) | PROVED |
| 2 | Skew symmetrisation: Skew(C) has a skew completion of rank ≤ 2r ⟺ C has a completion of rank ≤ 2r | PROVED |
| 3 | Over ℤ: symmetric, PSD and Gram completion of rank ≤ 3, and skew completion of rank ≤ 4, have one fixed pattern with two marked entries e, n completable iff n ∈ W_e; the index-set complexities of FixedObjectUniversality Cor 2.2 hold for it | PROVED |
| 4 | Over ℤ: symmetric and PSD rank-1 completion is decidable for all patterns | PROVED |
| 5 | Over ℤ: skew rank-2 completion is decidable for all patterns | PROVED modulo RankLaw Thm 1.2 |
| 6 | Over ℚ: symmetric, PSD and skew rank-2 completion each have one universal fixed pattern | PROVED (modulo GenericGadgets and Bhargava–Burungale as cited) |
| 7 | Over ℝ: symmetric and PSD rank-≤ 2 completion is ∃ℝ-complete | PROVED (modulo GenericGadgets) |
| 8 | PSD completion over ℤ with all diagonal entries prescribed is decidable for every rank | PROVED |
| 9 | Symmetric rank-2 integer completion with arbitrary patterns (diagonal entries allowed) | OPEN; reduces to equations in SL_2(ℤ) twisted by elements of GL_2(ℚ) (Remark in Proof §5) |

## Prior art

Eisenberg-Nagy, Laurent and Varvitsiotis (arXiv 1203.6602) prove NP-hardness of PSD completion of rank ≤ k with all-ones diagonal over ℝ, for k ≥ 2. Rank-constrained PSD completion with blank diagonal is not treated there. We found no statement of the ∃ℝ-completeness in Result 7, or of the integer and rational cells, but did not search exhaustively. The symmetrisation [[PPᵀ, PQᵀ], [QPᵀ, QQᵀ]] is the standard Gram lift used in matrix-completion texts. The contribution here is to record the exact thresholds that follow from it, and the fixed-pattern transfer.

## Open questions

1. Result 9: symmetric (or PSD) rank-2 integer completion when diagonal entries may be prescribed. The integral binary form S of the completion is then a variable, and for |det S| ≠ 1 the problem involves both u and Gu for a non-unimodular G.
2. Euclidean distance completion in ℚ^d with prescribed squared distances. In ℤ^d it is decidable for connected patterns, by the same boundedness.

## Credits

Diekert–Elder; Shitov (arXiv 1611.01559); Bhargava–Burungale; Eisenberg-Nagy, Laurent, Varvitsiotis.
