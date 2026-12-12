# Rational transversal lines: decidable in P³, genus one in P⁴, universal in a fixed P^N

Status: PROVED (unaudited), except where a row of the table says otherwise. Informal proofs in `Proof.md`.

## Summary

Rank-two matrix completion is a question about **lines**. A partial r × n matrix has a completion of rank ≤ 2 over a field K exactly when some K-line ℓ ⊂ P^{r−1} meets, for every column j, the linear space Λ_j spanned by the column's prescribed vector and the coordinate points of its missing entries, and meets it outside the coordinate part. These are Schubert-cell conditions. So rank-two completion is the problem of finding a **K-rational transversal line** to a family of linear spaces in special position. The number of rows becomes the dimension of the ambient projective space.

Reading the known universality of rank-two completion through this dictionary gives an undecidable rational Schubert problem. Reading the few-unknown programme through it gives a dimension threshold for the same problem:

- In P³ (four rows) the problem is decidable over every number field. More generally it is decidable over every computable field in which one can decide whether a one-variable polynomial has a root.
- In P⁴ (five rows) it reduces to rational points on plane curves. With the effective Mordell theorem of Alpöge et al. (statements 14–15) only the genus-one layer remains. So the P⁴ problem is decidable over K whenever the genus-one point problem over K is.
- In one fixed P^{N−1} it is Σ⁰₁-complete over ℚ and over every number field. Over ℝ it is ∃ℝ-complete (without a fixed N).

This parallels the few-unknown table for quadratic systems (Top-20 item 12): QS(3) decidable, QS(4) reaches genus one. Here P³ is decidable and P⁴ reaches genus one.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Dictionary.** For every field K, a partial r × n matrix has a completion of rank ≤ 2 over K iff there is a K-line ℓ ⊂ P^{r−1} with c_j ∈ P(ℓ) + D_j for every column j. Here c_j is the column's prescribed vector padded with zeros, D_j is the span of the coordinate vectors of its unspecified rows, and P(ℓ) is the 2-plane of ℓ. Each condition is a Schubert cell: ℓ meets Λ_j = P(⟨c_j, D_j⟩) but not only inside P(D_j) | PROVED |
| 2 | **Undecidable rational Schubert problem.** For every field K with at least 8 elements, the transversal-line problem for such 0/1 configurations (c_j ∈ {0,1}^r) is polynomial-time equivalent to solving integer polynomial systems over K. It is therefore Σ⁰₁-complete over ℚ, every number field, every F_q(t) and every global function field, ℚ(t) and ℝ(t). It is ∃ℝ-complete over ℝ. Over ℂ(t) it is equivalent to the open H10(ℂ(t)) | PROVED (Thm 1 + RankTwoCompletionAndTheUnitsOfTheRing, Thm 2 / Cor 4) |
| 3 | **Fixed ambient space.** Over ℚ and over each number field K there is N = N(K) such that the problem in P^{N−1} is Σ⁰₁-complete, with one fixed configuration whose prescribed vectors depend on two integer entries | PROVED (Thm 1 + the fixed pattern of RankTwoRationalMatrixCompletionIsUndecidable / Bhargava–Burungale) |
| 4 | **Row reduction.** For every computable field K, the problem with r rows is many-one reducible to deciding whether a computable constructible subset of A^{r−3} over K (a positive Boolean combination of equations and inequations in r − 3 unknowns) has a K-point | PROVED |
| 5 | **P³ is decidable.** With r ≤ 4 (lines in P³, or P¹, P²) the problem is decidable over every computable field with a decision procedure for roots of one-variable polynomials: every number field, every finite field, F_q(t), ℚ(t), real algebraic numbers | PROVED |
| 6 | **P³, general flags.** For arbitrary K-rational Schubert conditions in P³ (meet a given point, line or plane; meet a line but not only at a given point; …) existence of a K-line is decidable over every number field: the solution set is a constructible subset of a linear section of the Klein quadric | PROVED (uses Hasse–Minkowski) |
| 7 | **P⁴ reaches only genus one.** With r = 5, the problem reduces to K-points on (open subsets of) plane curves. Over every number field it is Turing reducible to GO(K), the problem of deciding whether a genus-one curve minus a finite set has a K-point. Genus 0 is decided by Hasse–Minkowski, and genus ≥ 2 by Alpöge statements 14–15 (effective Mordell for plane curves) | PROVED, using Alpöge 14–15 |
| 8 | Hence the P⁴ problem is decidable over K whenever GO(K) is, in particular if Ш(E/K) is finite for every elliptic curve E/K (Manin's descent algorithm) | CONDITIONAL on finiteness of Ш |
| 9 | Least ambient dimension with an undecidable problem over ℚ: 5 ≤ r*(ℚ) ≤ N(ℚ) unconditionally, and r*(ℚ) ≥ 6 if GO(ℚ) is decidable | PROVED (bounds) |
| — | Is the P⁴ problem GO-hard, or decidable unconditionally? | OPEN (see Proof.md §6: the dual elliptic quintic) |

## Which Top-20 items this combines

- **Item 16** (rank-2 completion ≡ H10(K)): read as a statement about lines, it becomes an undecidable rational Schubert problem (results 1–3).
- **Item 6** (every projective scheme is a scheme of lines): there, lines lying on a hypersurface; here, lines meeting linear spaces. Both K-line problems are universal. The linear version needs no hypersurface, only Schubert cells of Gr(2, r) with one 0/1 vector per flag.
- **Item 12** (few unknowns: QS(3) decidable, QS(4) reaches genus one): the same shape appears with rows (ambient dimension) in place of unknowns (results 4–9).
- **Alpöge statements 14–15** remove the genus ≥ 2 part of the P⁴ case.

## How this sits against Mnëv universality

Thin Schubert cells of Gr(2, n) (all flags coordinate) are realisation spaces of rank-2 matroids. They are products of open subsets of affine spaces and carry no arithmetic. Mnëv's universality starts at Gr(3, n). Result 2 shows that for the K-point problem, Gr(2, n) already becomes universal once each flag may contain one extra 0/1 vector. This is Diophantine universality (existence of K-points), not Murphy's law for singularities, which we do not claim.

## Prior art

We searched arXiv and the web (2026-12-11) for undecidability of rational solutions of Schubert problems and of rational points on linear sections of Gr(2, n), and found nothing. The equivalence of rank-two completion with polynomial systems is ours (RankTwoRationalMatrixCompletionIsUndecidable; RankTwoCompletionAndTheUnitsOfTheRing). The dictionary of result 1 is elementary. The new content is the Schubert reading and the ambient-dimension threshold (results 4–9). Shitov (arXiv 1611.01559) treats rank three and above.

## Self-score

5.5. The dictionary is elementary. The threshold is a clean new specialist statement. Nothing famous is settled.

## Open questions

1. Is the P⁴ problem (five rows) GO(ℚ)-hard, or decidable unconditionally? For five independent column conditions the solution curve is a codimension-5 linear section of Gr(2,5), an elliptic quintic C. Its dual quintic C′ ⊂ P(Ω) always has the five given K-points. If [C] is a fixed multiple of [C′] prime to 5, then C always has a K-point, and the question becomes the positivity of a Mordell–Weil rank.
2. Compute N(ℚ). The fixed pattern of the generic-gadget construction gives an explicit, large value.
3. Is the transversal problem for arbitrary (non-0/1) Schubert flags in P⁴ equivalent to rational points on all genus-one normal quintics?
4. Rows versus unknowns: is there c with POLY_n(K) (n unknowns) ≤ the problem in P^{n+c}? Result 4 gives the converse with c = 3.

## Credits

M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971); L. Alpöge et al. (the 41 statements, Dec 2026; statements 14–15); Y. Shitov (arXiv 1611.01559); N. Mnëv; H. Hasse and H. Minkowski; Yu. I. Manin (descent and finiteness of Ш); T. Fisher (Pfaffian models of genus-one quintics, for open question 1); J. Pheidas, C. Videla, A. Shlapentokh, K. Eisenträger, J. Denef (function fields, as cited for result 2).
