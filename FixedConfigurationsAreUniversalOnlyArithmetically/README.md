# Fixed configurations are universal only arithmetically

Status: informal, not independently audited. Theorem F1 inherits the completeness of the degree-4 construction (BoundedDegreeConcurrenceUniversality, unaudited) through ConcurrenceWallForMatroidsAndArrangements.

## Question

Two kinds of universality meet at the concurrence wall.
- **Fixed-object universality:** one fixed object, with a few numbers marked, has answer sets that run through all c.e. sets (FixedObjectUniversalityForDecisionProblems, FixedMatroidUniversality).
- **Mnëv–Vakil universality:** realisation spaces take every shape and every singularity *as the object varies* (MurphysLawAtPointDegreeThree, ConcurrenceWallForMatroidsAndArrangements).

Can the two be combined into **one fixed** configuration of point-degree 3 whose realisation spaces are universal?

## Answer

For arithmetic, yes. For geometry, no, and the reason is elementary.

| | Statement | Status |
|---|---|---|
| Thm F1 | **One fixed degree-3 universal matroid.** There is one simple rank-3 matroid M*, with every element on exactly 3 lines of ≤ 7 points and with two marked pencils of four lines (concurrent in every realisation, at a point that is not an element), such that for all e, n ∈ ℕ: M* has a **rational** realisation with pencil cross-ratios e + 2 and −(n + 2) iff n ∈ W_e. | proved, completeness inherited |
| Cor F1.1 | **Spectra at degree 3.** For every infinite field K and every m, the sets {marked cross-ratios of realisations over K} of such matroids, intersected with (K ∖ {0, 1, −1})^m, are exactly the Diophantine subsets of (K ∖ {0, 1, −1})^m. | proved |
| Cor F1.2 | **Rice for one fixed degree-3 matroid.** For R_e = {n : realisable with (e + 2, −(n + 2))}: "R_e = ∅" is Π⁰₁-complete, "finite" Σ⁰₂-complete, "cofinite" Σ⁰₃-complete, "Turing-complete" Σ⁰₄-complete, and every nontrivial property of R_e is undecidable. | proved |
| Thm F2 | **No fixed-object Mnëv–Vakil.** For every fixed line-scheme or matroid C with finitely many marked cross-ratios μ, there is D = D(C) such that every point of every fibre μ⁻¹(v), over every field, has embedding codimension ≤ D. So all but a bounded set of embedding codimensions are missing, and Murphy's law fails for the fibres of any fixed object. Over ℝ the fibres have finitely many homeomorphism types (Hardt), and over ℂ finitely many topological types. | proved (Hardt and Thom–Mather–Verdier cited by name) |
| Cor F2.1 | **The trichotomy for a fixed object.** Geometric invariants of its fibres (singularities, topology) are bounded. Its answer set is tame over tame fields (constructible over algebraically closed fields, semialgebraic over ℝ). It is universal over ℚ (Theorem F1). Fixed-object universality is therefore a purely arithmetic phenomenon. (No characterisation of the fields admitting it is claimed.) | proved |

**How it works.**
- *F1.* The masked value program of the degree-4 construction already uses free offsets (a_i, τ_j). These play exactly the role of the "salts" of FixedMatroidUniversality: for *every* solution, generic offsets avoid every degeneracy, so the combinatorial type does not depend on the solution.
  - The two parameters enter as ports read as they are, used only through Neg, which is admissible when the parameter avoids 0, 1 and −1.
  - The strict (matroid) form and the degree-3 bound come from ConcurrenceWallForMatroidsAndArrangements, whose genericity lemmas hold over every value point.
- *F2.* A fixed configuration has a realisation scheme inside a fixed ambient (P²)^a × (P²*)^b of dimension D. Every fibre is a locally closed subscheme of a fibre of that ambient, so its tangent spaces have dimension ≤ D. Embedding codimension is invariant under smooth morphisms. So, for example, the fat point Spec k[t₁, …, t_{D+1}]/(t)² is never a singularity type of a fibre.

## Known results recovered

| Prior | Here |
|---|---|
| FixedMatroidUniversality (one fixed strict matroid, unbounded degree; spectra = Diophantine sets in char 0) | degree exactly 3, lines ≤ 7, every infinite field |
| FixedObjectUniversalityForDecisionProblems, Correction-5.5 (weak configurations) | strict matroid at the minimal degree |
| Sturmfels; Mnëv; Lee–Vakil (varying objects) | Thm F2 shows the variation is necessary for geometry |
| Hardt triviality; Chevalley; Tarski–Seidenberg | the tame halves of Cor F2.1 |

**New corollary.** No single configuration, however large and however many cross-ratios are marked, realises all singularity types in its fibres. Yet a single configuration of point-degree 3 realises every c.e. set as rational answer sets. So the geometric universality of realisation spaces needs an unbounded family. The arithmetic universality does not.

## Prior art

- Fixed-object universality: universal Diophantine equations (Matiyasevich; Jones), FixedObjectUniversalityForDecisionProblems, FixedMatroidUniversality.
- Finiteness of topological types in algebraic and semialgebraic families: R. Hardt (1980), R. Thom, J. Mather, J.-L. Verdier, all cited by name. Its use as an obstruction to a fixed-object Murphy law seems not to be recorded, but it is immediate once the question is posed.

## Open questions

1. A fixed *bounded-complexity* family: is there one configuration C* together with a computable operation C* ↦ C*_k (k-fold iterate of a fixed gadget) such that the fibres of C*_k realise all singularity types of embedding codimension ≤ k?
2. Order types: a fixed oriented configuration over ℚ with marked cross-ratios universal for c.e. sets (oriented form of F1).
3. Uniform bounds: the least number of elements of a fixed degree-3 universal matroid.

## Credits

M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich; J. P. Jones; M. Bhargava and A. Burungale; B. Sturmfels; N. Mnëv; S. H. Lee and R. Vakil; R. Hardt; R. Thom; J. Mather; J.-L. Verdier; C. Chevalley; A. Tarski; A. Seidenberg. Our packages: FixedObjectUniversalityForDecisionProblems, FixedMatroidUniversality, BoundedDegreeConcurrenceUniversality, DesarguesForcingAndTheConcurrenceWallAtThree, ConcurrenceWallForMatroidsAndArrangements.
