# Concurrence-point kernel and the sixth slice

Status: informal, not independently audited.

## Question

Point–line configurations with every point on at most 2 lines are realisable exactly when they form a partial linear space (no two points on two common lines). With every point on 3 lines they are as hard as the existential theory of the field (DesarguesForcingAndTheConcurrenceWallAtThree). What happens just above the wall, when only τ points lie on 3 or more lines? And does any other bounded width parameter tame the problem?

## Results

Realisations are faithful: declared incidences hold exactly, and points and lines are distinct. K is any infinite field. τ is the number of points on ≥ 3 declared lines.

| | Statement | Status |
|---|---|---|
| Lemma 1.1, Thm 1.2 | **Polynomial kernel, uniform in K.** Two safe deletion rules reduce any configuration in linear time to a reduced one with ≤ C(τ,2) lines and ≤ τ + C(C(τ,2),2) points (≤ 3τ/2 lines when every point is on ≤ 3 lines). The reduction is the same for every field. | proved |
| Cor 1.3 | Realisability parameterised by τ is uniformly FPT ⟺ uniformly XP ⟺ Th_∃⁰(K) is decidable. Over ℚ every slice is linear-time but no computable bound exists. | proved (converse uses the degree-3 universality of the source) |
| Thm 2.4 | **Sharp slices.** If τ ≤ 5: realisable ⟺ partial linear space, over every infinite field. If τ = 6 and char K ≠ 2: the same. In characteristic 2, τ = 6 has exactly one obstruction pattern: a complete quadrilateral with its three diagonals declared and a point on two of them. The largest k for which τ ≤ k makes realisability purely combinatorial is **5 in characteristic 2 and 6 otherwise**. | proved |
| E6 | An explicit τ = 6 configuration (7 points, 7 lines) that is realisable exactly when char K ≠ 2. | proved |
| Thm 3.1 | **Width does not help over ℚ.** For an absolute constant c₀, realisability over ℚ with every point on exactly 3 lines (lines ≤ 8 points) and incidence graph of pathwidth ≤ c₀ is Σ⁰₁-complete. | proved modulo the source's Theorems A/B (unaudited) |

**How it works.** A line with at most one point of degree ≥ 3 is free, or free in a pencil. Delete it with its degree-≤ 2 points, then re-insert it generically. In the reduced configuration every line is the join of two concurrence points. Every other point is a meet of two such joins. So the only possible forced coincidences are undeclared collinearities among the concurrence points, or concurrencies of three joins with disjoint ends. With ≤ 6 concurrence points the first never happens. The second needs a perfect matching of six points, and a free point kills it, unless the six points form a complete quadrilateral. Its diagonals are concurrent exactly in characteristic 2 (determinant 2).

For width, a fixed Diophantine polynomial for the halting set, the fixed Diophantine definition of ℤ in ℚ, and a binary chain for the input integer give systems of bounded pathwidth. The Desargues-forcing construction is a bounded local substitution, so it keeps the width bounded.

## Corollaries

| Result used | What follows |
|---|---|
| TriplePointSlicewiseRealisability (slices in τ decidable; char-dependence claimed to start at τ = 7) | **Correction:** it starts at τ = 6 (E6). Exact threshold k₀ = 5 / 6 by characteristic, decided in linear time without tables. |
| Degree-3 universality (source Thm B) | Uniform FPT in τ characterises decidability of Th_∃⁰(K) for every infinite K, not only ℚ. |
| "No finite hardness kernel" for τ (same package, Thm B(iii)) | A finite hardness kernel does exist for pathwidth: bounded-width instances stay Σ⁰₁-complete over ℚ. |

**New corollary.** At point-degree 3 over ℚ, undecidability survives every bound on the *shape* of the incidence graph (pathwidth ≤ c₀) but no bound on the *number* of concurrence points. τ is the resource that carries the arithmetic, and graph width is not.

## Prior art

- TriplePointSlicewiseRealisability: slicewise decidability in τ, FPT over ℝ and ℂ, non-uniformity over ℚ, Fano at 7, Möbius–Kantor at 8, the peelable stratum. This package sharpens it (linear-time polynomial kernel, exact threshold) and corrects its narrative at τ = 6.
- ConcurrenceTwoStratumFieldFreeAndFeasible: degree ≤ 2 in the matroid model, used for generic T-configurations.
- DesarguesForcingAndTheConcurrenceWallAtThree, BoundedDegreeConcurrenceUniversality: the universality used in Cor 1.3 and Thm 3.1.
- Fano and Möbius–Kantor configurations: classical (Grünbaum, *Configurations of Points and Lines*).
- Sun's 11-unknown bound for H10(ℤ) is the analogue of a finite hardness kernel.

## Open

1. Over ℝ: is realisability at point-degree 3 with bounded pathwidth (or treewidth) still ∃ℝ-hard, or in NP?
2. τ = 7: are there configurations realisable over ℂ but not over ℚ (the question of TriplePointSlicewiseRealisability)? Fano shows that τ = 7 already separates characteristics.
3. Is the kernel size O(τ⁴) points optimal? Is there a kernel with O(τ²) points without a degree bound?
4. The strict (matroid) model above degree 2: is realisability with every point on ≤ 3 nontrivial lines universal? Desargues forcing is unavailable there, because every forced collinearity must be declared.

## Credits

G. Fano; A. F. Möbius and S. Kantor; B. Grünbaum (configurations); Y. Matiyasevich, J. Robinson, M. Davis, H. Putnam (MRDP); M. Bhargava and A. Burungale (ℤ Diophantine in ℚ, arXiv 2611.16130); Z.-W. Sun (11 unknowns). Builds on DesarguesForcingAndTheConcurrenceWallAtThree, BoundedDegreeConcurrenceUniversality, TriplePointSlicewiseRealisability, ConcurrenceTwoStratumFieldFreeAndFeasible, LineSchemeRecognitionDichotomy.
