# Corrections (2026-12-10)

Three independent re-readings of this package found one real error and one wording error. The main theorems stand after the repairs below. The Desargues forcing itself (Lemma 1.1, Lemma 1.2, Corollary 1.3) is correct; it has since been kernel-checked in Lean (package DesarguesForcingKernelChecked), and the genericity of Lemma 1.2 is now proved in every characteristic without the hand table.

## 1. Theorem A, size paragraph: completeness fails in characteristic 2 as written (repaired)

The doubling step computes (τ′ + 2μ) − τ′ as Add(R, T) with R = τ′ + 2μ and T = −τ′. In characteristic 2, T = −R = R identically, so the gadget is forced into its forbidden value and the output 2μ = 0 would have to sit on a port. Completeness of the construction therefore fails over every field of characteristic 2, and the reduction is not uniform in K as claimed.

Two further steps of the "polynomial-time" claim are exponential in general: the normal form taken from BoundedDegreeConcurrenceUniversality (Cor. 2), and the expansion of f(a − b).

**Repair.** First flatten the input sentence: introduce one fresh variable per subterm, so that the system consists only of equations x = y + z, x = y·z and x = 1. All coefficients are then in {0, ±1}, the degree is at most 2, no doubling is needed, and the size is linear in the sentence. With this preprocessing Theorem A holds uniformly, in every characteristic, with polynomial-time reductions.

## 2. Theorem B, last sentence (wording)

"For every K whose Th_∃⁰(K) is not decidable in linear time" should read "not in P", to match polynomial-time reductions. Since Th_∃⁰(K) is NP-hard for every field (x² = x encodes SAT), the wall d* = 3 holds for every infinite K assuming P ≠ NP, and unconditionally wherever Th_∃⁰(K) is undecidable.

## 3. Improvements found in the same re-reading

- Line size improves from 8 to 7: build the multiplication lines from the triples {A,U,P}, {B,U,Q}, {B,P,Q}. See MinimalCollinearityForcingGadgets.
- A Pappus gadget (6 new points, 8 lines) also forces collinearity and is optimal outside characteristic 2. See MinimalCollinearityForcingGadgets.
- Field-by-field status of the degree-3 problem: FieldClassificationOfTheConcurrenceWallAtThree.

## 4. Prior art: novelty claims withdrawn (2026-12-10)

Dobler, Kobourov, Mondal and Nöllenburg, *Representing hypergraphs by point-line incidences*, arXiv 2411.13985 (v1 November 2024; DMTCS 2026), already proves over ℝ:

- rank-3 linear-hypergraph realisability by full lines is ∃ℝ-hard (Thm 2), with unbounded point degree;
- the dual, with every point of degree 3 and unbounded line size (Cor. 1);
- rank-3 segment versions (Thms 3 and 5);
- using a Pappus gadget that forces collinearity on an undeclared line, with generic completion (Def. 1, Thm 1, Lemma 1).

Withdrawn, therefore: the README's "new corollary" claim (that no antecedent gives rank-3 full-line universality), the claim to answer compendium entry CG34 for full lines, and the remark that a forcing gadget for undeclared collinearity is not recorded.

What stays new: rank 3 and point-degree ≤ 8 (≤ 7 after §3) **simultaneously**; the statements over every infinite field with K-independent reductions (Σ⁰₁-completeness over ℚ, Theorem B's wall d* = 3 for every field); and the Desargues form of the gadget.

Related results from the same day:
- Theorems A and B constrain only declared lines; their hard instances have no realisation without four collinear points (NoFourCollinearUniversalityAudit). The genuine "no four collinear" statement, exact realisability of partial Steiner triple systems, is ≡ Th_∃⁰(K) by two independent constructions: ExactUniversalityOfTriplePointArrangements and ExactRealisabilityOfThreePointLineConfigurations.
- Segment version: RankThreeSegmentRepresentationsAtDegreeEight.
- Bidegree (3,3): BidegreeThreeConfigurationsHaveOneClosingEquation.

The completeness of the inherited degree-4 construction (BoundedDegreeConcurrenceUniversality) remains unaudited; see that package's own correction note.
