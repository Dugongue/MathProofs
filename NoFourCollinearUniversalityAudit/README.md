# What three-point-line universality does and does not settle

Status: informal, not independently audited.

## Question

DesarguesForcingAndTheConcurrenceWallAtThree proves, for every infinite field K, that faithful realisability of point–line configurations with every declared line of exactly 3 points (Theorem A), or dually with every point on exactly 3 lines (Theorem B), is equivalent to Th_∃⁰(K). Has the following statement been proved: such configurations, "meaning no 4 points are ever collinear", are ∃K-complete, and this "instantly breaks dozens of open problems in discrete geometry where 'no 4 points collinear' was previously assumed to make the problem easier"? We audit that claim problem by problem.

## Verdict

**The claim is false as stated.**
1. Theorem A is about *declared* lines. Its hard instances force four or more points onto undeclared lines, so they have **no** realisation without 4 collinear points (Prop 1.1). The true no-four-collinear question is an *exact* (matroid) realisability problem (Prop 1.2), and no result cited here settles it.
2. The duality step is correct, but it is the source's own Theorem B. Over ℝ, the same duality step and both rank-3 and degree-3 hardness for full lines appeared in 2024 (Dobler–Kobourov–Mondal–Nöllenburg, arXiv 2411.13985).
3. We found no open problem where "no 4 collinear" was believed to make realisability easier. For oriented data the opposite has been known since Mnëv (1988) and Shor (1991): uniform order types are already ∃ℝ-complete. The extremal problems (orchard, no-four-in-line, general-position subsets, Erdős–Szekeres, ordinary lines) cannot be moved by any completeness theorem (Remark 5.1).
4. What does change: one compendium open question (collinearity logic with collinear groups of fixed size: yes, size 3, Prop 3.1), and the bounded-rank-*and*-degree cells for hypergraph representations (rank 3, degree ≤ 8, over every infinite field; segments in the companion package RankThreeSegmentRepresentationsAtDegreeEight).
5. If the exact version is proved, the first half of the claim ("configurations with no 4 collinear points are ∃K-complete") becomes true. A companion package, ExactRealisabilityOfTriplePointArrangements, proposes a direct construction (pencils through three direction points, unbounded point degree). It would not come from dualising Theorem B, and the catalogue below shows that it would still move no extremal problem. Its last column records what an exact version would change.

## Results

| | Statement | Status |
|---|---|---|
| Prop 1.1 | The instances that make Theorem A hard have no faithful realisation without four collinear points. | proved |
| Prop 1.2 | Faithful realisability without four collinear points ⟺ some linear 3-uniform extension of the declared lines is exactly realisable (a rank-3 matroid with only 3-point lines). | proved |
| Prop 2.1 | Order types with no four collinear: ∃ℝ-complete since Mnëv/Shor (contains the uniform case). | proved (from cited theorems) |
| Prop 3.1 | **Collinearity logic with all collinear groups of size 3** (positive COL atoms pairwise sharing ≤ 1 point) ≡ Th_∃⁰(K) over every infinite field; ∃ℝ-complete over ℝ, Σ⁰₁-complete over ℚ. Answers the fixed-group-size question of compendium entry L9 (size 3; the compendium guessed 6 or 7). Over ℝ it is implicit in arXiv 2411.13985, Thm 2. | proved, modulo the source's Thm A |
| Prop 4.1 | For no-four-collinear sets, the visibility graph is equivalent to the collinear triples with their middle points. Recognition is an exact-with-betweenness problem, untouched by Theorem A. | proved (reduction); complexity open |
| Rem 5.1 | No extremal problem changes status. | remark |
| Rem 6.1 | The duality step is Theorem B of the source, and over ℝ it is Corollary 1 of arXiv 2411.13985. | remark |

## The catalogue

"Faithful" = Theorem A (declared lines exact, other collinearities free). "Exact" = the open exactness question (all collinear triples declared).

| Problem (hypothesis form) | Status before | Effect of Theorem A (faithful) | Effect of an exact version, if proved |
|---|---|---|---|
| Order type realisability, uniform or with no 4 collinear | ∃ℝ-complete (Mnëv; Shor; compendium CG1) | none | none |
| Pseudoline stretchability, simple or with only double/triple points | ∃ℝ-complete (Mnëv; Shor; compendium CG9) | none | none |
| Rank-3 matroid realisability | ∃ℝ-complete (Kim–de Mesmay–Miltzow; CG3); over ℚ: Sturmfels | none | would give the restriction to 3-point lines |
| Intersection lattices of arrangements with no 4 concurrent lines | open as a complexity question (as far as we found) | none (faithful ≠ lattice) | dual statement |
| Linear hypergraph line representation, rank 3 (CG34 for lines) | ∃ℝ-hard, unbounded degree: arXiv 2411.13985 Thm 2 (2024) | adds degree ≤ 8 and every infinite field | — |
| Max-degree-3 line representation / point-line incidence (Levi) graph recognition with point side of degree 3 | ∃ℝ-hard, unbounded line size: arXiv 2411.13985 Cor 1 | adds lines ≤ 8 (≤ 7 per MinimalCollinearityForcingGadgets) and every field | — |
| Segment representation, bounded rank (CG34 open question) | answered: rank 3, degree 6 non-strict, 16 strict (arXiv 2411.13985 Thms 3, 5) | via RankThreeSegmentRepresentationsAtDegreeEight: linear rank 3, degree 8, strict = non-strict | — |
| Geometric 3-configurations (n₃), bipartite cubic Levi graphs (CG-Open15, Pisanski) | open | none (unbalanced degrees) | none directly |
| Collinearity logic, fixed collinear-group size (L9) | open in compendium v1 | **answered, size 3** (Prop 3.1) | — |
| Collinearity logic, universality (L9) | open | algebraic Murphy's law for faithful spaces (MurphysLawAtPointDegreeThree); semialgebraic open | — |
| Point visibility graphs of no-4-collinear sets (CG35 restricted) | general case ∃ℝ-complete (Cardinal–Hoffmann) | none | needs exact plus betweenness (Prop 4.1) |
| Sylvester–Gallai-type configurations (every pair on a 3-point line) | classified over ℝ (Sylvester–Gallai) and ℂ (Kelly) | none | none |
| Orchard problem (most 3-point lines) | solved for large n (Green–Tao) | none | none |
| No-four-in-line in the n × n grid | open, extremal | none | none |
| General-position subsets of no-4-collinear sets (Füredi; Balogh–Solymosi); algorithmic selection (Froese–Kanj–Nichterlein–Niedermeier) | extremal bounds; NP-hard with explicit coordinates | none | none |
| Erdős–Szekeres, Heilbronn (general-position hypotheses) | extremal | none | none |
| Ordinary lines / Kelly–Moser / Csima–Sawyer / Melchior and Hirzebruch inequalities with only triple points | extremal / inequalities | none | none |
| Point-line cover with ≤ 3 points per line | NP-hard, coordinates given | none | none |
| Unit distances, Szemerédi–Trotter, k-rich lines | extremal | none | none |

Problems that change status: **one compendium question (L9, group size), plus the bounded rank-and-degree cells of hypergraph representability.** None of the extremal problems changes status.

## Corrections to earlier packages

- DesarguesForcingAndTheConcurrenceWallAtThree, "New corollary" and Corollary 2: rank-3 full-line realisability over ℝ, and the CG34 bounded-rank question, were settled by Dobler–Kobourov–Mondal–Nöllenburg (arXiv 2411.13985, v1 21 November 2024). Its "not recorded" remark on forcing gadgets is superseded: they use the Pappus configuration as a forcing gadget with generic completion (their Definition 1, Theorem 1, Lemma 1). Theorem A's genuine additions are bounded degree together with rank 3, and uniformity over all infinite fields.
- MinimalCollinearityForcingGadgets: its Pappus gadget is Definition 1 of the same paper. The optimality statements (Theorem 2.4) are not affected.

## Prior art

Mnëv (universality); Shor (stretchability, 1991); Sturmfels (matroids over ℚ); Richter-Gebert (universality for polytopes); Goodman–Pollack–Sturmfels (coordinate size); Kim–de Mesmay–Miltzow (matroids); Schaefer, Cardinal, Miltzow (compendium, arXiv 2407.18006v1, opened: CG1, CG3, CG9, CG34, CG35, CG-Open15, L9); Dobler–Kobourov–Mondal–Nöllenburg (arXiv 2411.13985, opened); Cardinal–Hoffmann (visibility graphs); Grünbaum, Pisanski, Bokowski (configurations); Green–Tao (orchard); Füredi, Balogh–Solymosi (general position); Kelly (Sylvester–Gallai over ℂ). Works not opened are cited by name only.

## Open

1. **Exactness**: is exact realisability of rank-3 matroids with only 3-point lines ∃ℝ-complete, or Th_∃⁰(K)-complete over every infinite field? This is the real no-four-collinear statement.
2. Visibility graphs of no-four-collinear point sets.
3. Geometric 3-configurations (bidegree (3,3)).
4. Semialgebraic universality for collinearity logic with groups of size 3.

## Credits

N. Mnëv; P. Shor; B. Sturmfels; J. Richter-Gebert; J. E. Goodman, R. Pollack; J. Kim, A. de Mesmay, T. Miltzow; M. Schaefer, J. Cardinal; A. Dobler, S. Kobourov, D. Mondal, M. Nöllenburg; U. Hoffmann; B. Grünbaum; T. Pisanski; J. Bokowski; B. Green, T. Tao; Z. Füredi; J. Balogh, J. Solymosi; L. M. Kelly.
