# Erdős #101: no cubic-curve structure, and Euler-type upper bounds

Status: informal, not independently audited.

## Question

Erdős Problem #101 (open; erdosproblems.com/101; Problem 71 on Green's list) asks: if P is a set of n points in ℝ² with no five on a line, is the number t₄(P) of lines containing exactly four points of P o(n²)? Known: t₄ ≤ n(n−1)/12 trivially, and t₄ ≥ n^{2−c/√log n} for some sets (Solymosi–Stojaković, arXiv 1107.0327, Theorem 1). The paste's description of the status is correct.

For the orchard problem (3-point lines, no four collinear), Green and Tao proved that near-extremal sets lie mostly on a cubic curve. Here we show that nothing like this can happen for #101 in characteristic 0. We also record the upper bounds that the Euler and Hirzebruch inequalities give.

## Results

| | Statement | Status |
|---|---|---|
| Thm 1 | **Bounded-degree curves.** If P ⊂ ℂ² (in particular ℝ²) has no five collinear points and lies on an algebraic curve of degree ≤ D, then t₄(P) = O_D(n^{11/6}). The same holds for t_k with no k+1 collinear, for every k ≥ 4. | proved modulo Raz–Sharir–de Zeeuw, arXiv 1504.05012, Theorem 6.1 |
| Cor 2 | **Counterexamples are far from every curve.** If t₄(P) ≥ cn² and no five points are collinear, then every algebraic curve of degree ≤ D misses at least 3cn − O_D(n^{5/6}) points of P. | proved modulo the same |
| Thm 3 | **Real Euler bound.** For P ⊂ ℝ², n ≥ 5, with no five collinear: t₄ ≤ (n(n−1)/2 − 3)/7 ≈ n²/14, improving the trivial n²/12. In general, with no k+1 collinear, (C(k,2) + k − 3) t_k ≤ C(n,2) − 3. | proved (from Melchior's equation, Green–Tao arXiv 1208.4714, eq. (3.5)) |
| Thm 4 | **Complex bound.** For P ⊂ ℂ², n ≥ 6, with no five collinear: t₄ ≤ n(n−3)/12. | proved modulo the Hirzebruch inequality (as stated in arXiv 1407.2966, Theorem 3.4) |
| Rem 5 | **Characteristic matters.** Over F_q, Thm 1 and Cor 2 fail: the single quartic curve y = x⁴ carries n²/24 + O(n) four-point lines (FourRichLinesOverFiniteFields). Thm 3 fails in characteristics 2 and 3, where t₄ = n(n−1)/12 is attained. | proved (companion package) |
| Rem 6 | **Duality.** Each statement dualises verbatim. For example, n lines in ℝP² with no five concurrent and cn² quadruple points cannot all belong to the dual family of a curve of bounded degree (lines tangent to its non-linear components, or lines through the boundedly many points dual to its line components). | proved (formal) |

So a counterexample to #101 must lack exactly the structure that solves the orchard problem: it cannot concentrate on any bounded-degree curve, cubics included. The Solymosi–Stojaković near-counterexamples, which are projections of high-dimensional grids, are consistent with this.

## Relation to projective duality and the Δ = 3 theorem

- Duality is an exact translation here (Rem 6). It produces no new information on #101 by itself, because the problem is self-dual up to the swap of "points on a line" and "lines through a point".
- **The Δ = 3 / Th_∃-completeness theorems do not bear on the count.** They decide faithful realisability of declared patterns, where undeclared lines may carry many points. Padding gives Th_∃⁰(K)-hardness for patterns of declared 4-point lines: add a private fourth point to each declared 3-point line of the Δ = 3 construction, placed generically on that line, which keeps faithfulness. But the hard instances contain "virtual lines" with many points, so they violate "no five collinear". Whether realisability of 4-uniform linear hypergraphs under the global rule "no five collinear" is ∃ℝ-complete is a question about exact realisability; we leave it to the parallel exact-realisability study.
- The extremal pattern for #101, S(2, 4, n), is excluded over ℝ and ℂ by Sylvester–Gallai and Kelly, and realised over F_{4^m} and F_{3^m}. Thm 3 is the quantitative real form of that exclusion: it says at least t₄ + 3 pairs must be ordinary.

## Prior art

- Problem and status: erdosproblems.com/101; Solymosi–Stojaković (arXiv 1107.0327) for the lower bound and earlier history.
- Thm 1 is a direct application of the Elekes–Szabó theory of collinear triples on curves, in the form of Raz–Sharir–de Zeeuw, arXiv 1504.05012, Theorem 6.1. We found no statement of its consequence for #101 in the sources we checked. Solymosi–Stojaković remark that the key to the problem "would be to understand the group structure behind point sets with many collinear triples".
- Thm 3 is a two-line consequence of Melchior's inequality and is probably folklore; we did not find it stated.
- Thm 4 uses Hirzebruch's inequality (for complex arrangements, via the logarithmic Miyaoka–Yau–Sakai inequality).

## Open questions

1. Can 1/14 in Thm 3 be lowered? An arrangement attaining it would need t₃ = 0, t₂ = t₄ + 3 and all faces triangles: a simplicial arrangement with only double and quadruple points. Are there infinitely many?
2. Strengthen Cor 2 from "bounded-degree curves" to "curves of degree n^{o(1)}" using polynomial partitioning. That would show that a counterexample is not near any low-complexity variety.
3. Over ℂ, close the gap between n(n−3)/12 and the best construction.

## Credits

P. Erdős; J. Solymosi and M. Stojaković; G. Elekes and E. Szabó; O. E. Raz, M. Sharir and F. de Zeeuw; B. Green and T. Tao; E. Melchior; F. Hirzebruch; L. M. Kelly; T. Bauer, S. Di Rocco, B. Harbourne, J. Huizenga, A. Lundman, P. Pokora, T. Szemberg (statement of the Hirzebruch inequality used).
