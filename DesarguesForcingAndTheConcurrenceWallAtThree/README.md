# Desargues forcing and the concurrence wall at three

> **Corrections 2026-12-10:** see [CORRECTIONS.md](CORRECTIONS.md). The main theorem stands; one step is repaired. **Prior art (§4 there):** over ℝ, rank-3 full-line realisability, its point-degree-3 dual and a collinearity-forcing gadget (Pappus) were already in Dobler–Kobourov–Mondal–Nöllenburg, arXiv 2411.13985 (2024). The novelty claims below are withdrawn as marked; what remains new is rank 3 and point-degree ≤ 8 simultaneously, uniformly over every infinite field.

Status: informal, not independently audited.

## Question

Points and lines in the plane are given with prescribed incidences, and the realisation must be faithful: a point lies on a declared line exactly when the incidence is declared, distinct points stay distinct, and distinct lines stay distinct. Realisability with every point on at most 2 lines is decidable in linear time over every infinite field. With every point on at most 4 lines it is as hard as the existential theory of the field (BoundedDegreeConcurrenceUniversality). Degree 3 was open: that package's §6 says it needs "genuinely two-dimensional gadgets".

## Answer

Degree 3 is already universal. The wall is exactly at 3.

| | Statement | Status |
|---|---|---|
| Lemma 1.1–1.2 | **Desargues forcing.** Seven new points and nine declared 3-point lines force three declared points X, Y, Z to be collinear without declaring their line. Over any distinct collinear X, Y, Z the gadget can be completed generically, in every characteristic. | proved |
| Cor 1.3 | **Virtual lines.** Chained gadgets put any number of declared points on one undeclared line. | proved |
| Thm A | For every infinite field K, faithful realisability of schemes with **every declared line of exactly 3 points** and every point on ≤ 8 lines is equivalent to Th_∃⁰(K), the parameter-free existential theory of K. The reductions are polynomial-time and do not depend on K. | proved, using the degree-4 construction as input |
| Thm B | **Concurrence wall at three.** Dually, schemes with **every point on exactly 3 lines** (lines ≤ 8 points) are equivalent to Th_∃⁰(K). With Δ ≤ 2 linear, the least hard point-degree is d* = 3 for every infinite K whose existential theory is not linear-time. | proved |
| Cor 1 | Over ℚ: Σ⁰₁-complete (Bhargava–Burungale). Over any domain R: same as over Frac R. | proved |
| Cor 2 | Over ℝ: ∃ℝ-complete. This includes rank-3 linear-hypergraph realisability by full lines. | proved |
| Cor 4 | For every consistent c.e. T ⊇ ZFC there is an explicit point-degree-3 scheme that is non-realisable over ℚ iff Con(T). | proved |

**How it works.** Faithfulness constrains only *declared* lines. Two triangles in perspective from O are given by nine declared lines. By Desargues' theorem the meets X, Y, Z of corresponding sides are collinear. Faithfulness alone rules out every degenerate position: distinct declared lines sharing a point force genuine triangles, and O stays off every side. In vectors, p′ = p + a·o, q′ = q + b·o, r′ = r + c·o, and

  c(bp − aq) + a(cq − br) + b(ar − cp) = 0.

Undeclared lines may share pairs of points, so chained gadgets give "virtual lines" carrying any number of points. Every 4- and 5-point line of the degree-4 construction becomes virtual. Its 3-point rays stay declared. The relay soundness survives, because the rays are distinct declared lines. Dualising turns "lines of 3 points" into "points on 3 lines".

## Corollaries

| Result used | What follows |
|---|---|
| Concurrence wall, Hexagon 00860 + EXT: Δ ≤ 2 linear, Δ ≤ 4 universal, degree 3 open | **d* = 3 exactly**, over every infinite field |
| Relative wall, every field (Th_∃⁰ tables at Δ ≤ 4) | the same tables at Δ ≤ 3 (inherited, unaudited) |
| Gödelian configurations (Δ ≥ 3, Con(T)) | explicit witnesses with every point on exactly 3 lines |
| ∃ℝ compendium CG34, open bounded-rank question | answered for realisations by full lines (rank 3, degree ≤ 8) |

**Corollary.** Rank-3 linear-hypergraph realisability by full lines is universal over every infinite field. Over ℚ it is undecidable, and over ℝ it is ∃ℝ-complete. *(Corrected: over ℝ with unbounded degree this is Dobler–Kobourov–Mondal–Nöllenburg, arXiv 2411.13985, Thm 2. New here: point-degree ≤ 8 (≤ 7 with MinimalCollinearityForcingGadgets) at the same time, and every infinite field.)*

## Prior art

- Mnëv universality and von Staudt constructions need lines with many points and points on many lines.
- The ∃ℝ compendium of Schaefer–Cardinal–Miltzow (arXiv 2407.18006, opened) lists:
  - linear-hypergraph realisability as ∃ℝ-complete (Dobler et al., by name), with bounded rank, and even rank 3, as open, in the segment version;
  - geometric 3-configurations (Pisanski) as open.
- Desargues' theorem itself is classical. *(Corrected: the original text said a forcing gadget for undeclared collinearity was not recorded. It is: Dobler–Kobourov–Mondal–Nöllenburg, arXiv 2411.13985, use a Pappus gadget with generic completion (Def. 1, Thm 1, Lemma 1), and prove rank-3 full-line ∃ℝ-hardness (Thm 2), the point-degree-3 dual with unbounded line size (Cor. 1) and segment versions (Thms 3, 5). The Desargues variant is ours.)*
- Input construction: BoundedDegreeConcurrenceUniversality (degree 4). Linear-time Δ ≤ 2: LineSchemeRecognitionDichotomy.

## Open

1. **Bidegree (3, 3)**, i.e. geometric 3-configurations. The gadget trades line size for point degree; its dual trades back. No balanced version is known. *(Update: everything without a connected (n₃) component is a polynomial identity test (coRP) and Murphy's law fails at (3,3); see BidegreeThreeConfigurationsHaveOneClosingEquation. Connected (n₃) remains open.)*
2. **The segment version over ℝ**, where a vertex may lie on the extension of a segment. *(Update: on this package's instances segment and line drawability coincide, so strict segment representation is ∃ℝ-complete at degree 8; see RankThreeSegmentRepresentationsAtDegreeEight.)*
3. **The least line size at point-degree 3.** We prove ≤ 8.

## Credits

G. Desargues; K. G. C. von Staudt; N. Mnëv; M. Bhargava and A. Burungale (ℤ Diophantine in ℚ); M. Schaefer, J. Cardinal, T. Miltzow (compendium); A. Dobler, S. Kobourov, W. Lenhart, T. Mchedlidze, M. Nöllenburg, A. Symvonis (the bounded-rank question); T. Pisanski (3-configurations).
