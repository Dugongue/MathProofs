# Rank-three segment representations at degree eight

Status: informal, not independently audited. Hardness inherits the constructions of DesarguesForcingAndTheConcurrenceWallAtThree and BoundedDegreeConcurrenceUniversality, which are themselves unaudited.

## Question

A *segment representation* of a hypergraph places each vertex at a point of the plane and draws each hyperedge as a straight segment that contains exactly the points of its own vertices; segments may cross (Dobler–Kobourov–Mondal–Nöllenburg, arXiv 2411.13985; ∃ℝ compendium entry CG34). For hyperedges of size 3, how small can the vertex degree be while the problem stays ∃ℝ-hard? Dobler–Kobourov–Mondal–Nöllenburg prove ∃ℝ-hardness for rank 3 with maximum degree 6 when segments may overlap (their Theorem 3, using non-linear hypergraphs) and with maximum degree 16 for strict representations (their Theorem 5; 12 in their first version).

## Answer

| | Statement | Status |
|---|---|---|
| Lemma 1.1–1.2 | Segments can be shrunk to convex hulls of their vertices. For **linear** hypergraphs every segment representation is then automatically strict, so strict and non-strict representability coincide. | proved |
| Lemma 2.1–2.3 | **Betweenness lemmas.** Two collinear segments sharing a vertex meet only there, end to end. Three hyperedges that pairwise share three distinct vertices are never collinear. At most two hyperedges through a vertex share a line. | proved |
| Prop 3.1 | **Desargues forcing survives for segments** over every ordered field: the gadget's nine 3-vertex segments force its three targets to be collinear. | proved |
| Prop 3.2 | Pappus forcing survives for segments (this is Theorem 1 of arXiv 2411.13985; the degenerate cases are written out). | proved |
| Thm 5.1 | For the concurrence-wall scheme T_F: segment representable ⟺ strictly segment representable ⟺ line representable ⟺ F has a zero, over every ordered field. | proved, modulo the source constructions |
| Cor 5.2 | **Segment representability of linear 3-uniform hypergraphs of maximum degree 8 is ∃ℝ-complete** (strict and non-strict alike). With rational coordinates it is Σ⁰₁-complete. | proved, modulo the source constructions |
| Rem 5.3 | Degree 7 | modulo MinimalCollinearityForcingGadgets Thm 3.2 |

This lowers the strict degree bound of Dobler–Kobourov–Mondal–Nöllenburg from 16 to 8, for linear hypergraphs, where strictness is automatic.

**How it works.** The source's soundness proof uses "distinct declared lines" in three places: the triangle PQR is genuine, O is off the sides, and the four rays at a relay centre are distinct. With segments, two hyperedges may lie on a common line. But in a linear hypergraph two collinear segments through a shared vertex must leave it in opposite directions, and three hyperedges that pairwise share three distinct vertices cannot be collinear, because the middle vertex would lie on the third segment. These two facts replace every use of distinct lines.

## Relation to the Desargues Δ = 3 theorem

Theorem A of DesarguesForcingAndTheConcurrenceWallAtThree treats full lines. Its Corollary 2 says the segment version "stays open". Theorem 5.1 closes it for the same instances: on T_F, segments and full lines give the same answer.

## Prior art (and a correction to the source)

- Dobler, Kobourov, Mondal, Nöllenburg, *Representing hypergraphs by point-line incidences*, arXiv 2411.13985 (v1 November 2024; DMTCS 28:3, 2026), opened. They already prove: rank-3 **line** representation is ∃ℝ-hard (Theorem 2, unbounded degree), max-degree-3 line representation is ∃ℝ-hard (Corollary 1, unbounded rank), rank-3 segment representation is ∃ℝ-hard (Theorems 3 and 5). They use the Pappus configuration as a collinearity-forcing gadget (Definition 1, Theorem 1, Lemma 1). So the bounded-rank question in compendium entry CG34 (arXiv 2407.18006v1, opened) was answered in 2024, and the source package's "new corollary" on rank-3 full lines over ℝ, and its statement that such forcing gadgets are not recorded, are superseded. What the source adds over them: rank 3 **and** degree ≤ 8 at once, and every infinite field.
- Mnëv; Shor (stretchability); Kim–de Mesmay–Miltzow (matroid realisability, compendium CG3).

## Open

1. The dual side for segments: vertex degree 3 with hyperedges of bounded size.
2. Crossing-free line representations (open in arXiv 2411.13985).
3. The least degree for rank-3 linear segment representations; and rank 3 with degree 3 (geometric 3-configurations, Pisanski's question).

## Credits

A. Dobler, S. Kobourov, D. Mondal, M. Nöllenburg (and W. Lenhart, T. Mchedlidze, A. Symvonis for the EuroCG version); M. Schaefer, J. Cardinal, T. Miltzow (compendium); G. Desargues; Pappus of Alexandria; N. Mnëv; P. Shor; M. Bhargava and A. Burungale.
