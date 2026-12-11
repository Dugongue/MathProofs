# Cup-product gates on 3-manifolds: triple products are universal, cross products are not

Status: informal, not independently audited. Lemmas 1 and 2 and Theorems A, C and D are proved in `Proof.md`. Theorem A is proved modulo the fixed-pattern theorem for rank-3 integer completion (FixedObjectUniversalityForDecisionProblems, Theorem D) and, for non-decomposable forms, modulo the rank law (RankLawForIntegralBilinearForms). Theorem B restates a decidability result of OneCommutatorSystemsAndFibres in cohomological language (proved there modulo Diekert–Elder). Theorem C is the special case of GMO Theorem 1.1 (arXiv 1805.02573) with Koymans–Pagano. It is new only as a statement about cohomology rings.

## Why this package

FullGateLawForExistentialUniversality predicts that a one-term problem becomes universal exactly when a third unknown supplies the missing output addition (move 2). The cup product of a closed oriented 3-manifold M is the natural test. Its triple product μ_M(a, b, c) = ⟨a ∪ b ∪ c, [M]⟩ is an alternating trilinear form on H¹(M; ℤ) ≅ ℤ^{b_1}. By Sullivan's theorem every alternating trilinear form on a free abelian group of finite rank arises this way. No source package treats 3-manifold cup products. The earlier topological corollaries concern intersection forms of 4-manifolds and surfaces and the extension problem.

## Results

**Lemma 1 (cross products are onto).** Every v ∈ ℤ³ is a cross product p × q with p, q ∈ ℤ³.

**Lemma 2 (contractions of 3-forms).** Let ω be a nonzero alternating trilinear form on a vector space over an infinite field. If every contraction ω(z, ·, ·) has rank ≤ 2, then ω is decomposable, ω = α ∧ β ∧ γ. Equivalently, a non-decomposable 3-form has a contraction of rank ≥ 4.

**Theorem A (triple-product realisation on 3-manifolds).** Let M be a closed oriented 3-manifold. The *one-term triple-product problem* of M asks: given finitely many prescriptions μ_M(x_i, x_j, x_k) = c_{ijk} (unknown classes x_i ∈ H¹(M; ℤ), possibly also fixed classes as constants), is there a solution?
1. If μ_M = 0 the problem is trivial (solvable iff every c is 0).
2. If μ_M ≠ 0 and decomposable (always the case when b_1 ≤ 3, e.g. M = T³), there is one fixed table, without constants, with two entries e and n, that is realisable iff n ∈ W_e.
3. If μ_M is not decomposable, the same holds with one fixed class z ∈ H¹(M; ℤ) used as a constant.

So the problem is universal, with one fixed table, iff μ_M ≠ 0. In particular, for T³: one fixed list of prescribed values det(x_i, x_j, x_k) of 3 × 3 determinants of unknown integer vectors realises every c.e. set.

**Theorem B (cross products are decidable; restatement).** On the n-torus, the one-term problem for H¹ × H¹ → H² asks: given prescriptions x_i ∪ y_j = c_{ij} ∈ H²(T^n; ℤ) = Λ²ℤ^n, is there a solution? It is decidable for every n. It is literally the commutator-value problem of the free class-two nilpotent group N_{n,2}, shown decidable in OneCommutatorSystemsAndFibres 2.1 (modulo Diekert–Elder). For n = 3 it is "prescribed cross products x_i × y_j = c_{ij} in ℤ³". If instead the values ⟨x_i ∪ y_j, σ⟩ against one fixed class σ ∈ H_2(T^n) are prescribed, the alternating form has rank 2 or ≥ 4. Rank 2 is decidable and rank ≥ 4 is universal (RankLawForIntegralBilinearForms). On T³ every σ gives rank ≤ 2, so this problem is always decidable.

**Theorem C (full cohomology ring).** Let X be a finite CW complex. The Diophantine problem of the reduced integral cohomology ring (H̃*(X; ℤ); +, ∪, constants) is decidable iff the cup product of any two positive-degree rational classes is 0. Otherwise one fixed system realises every c.e. set. Corollaries:
- a closed orientable n-manifold (n ≥ 1) has decidable cohomology-ring problem iff it is a rational homology sphere;
- T^n: decidable iff n ≤ 1;
- a compact connected Lie group: decidable iff its rank is ≤ 1 (S¹, SU(2), SO(3) and the trivial group).

**Theorem D (one space, five problems).** For M = T³:

| problem | gate? | answer |
|---|---|---|
| Diophantine problem of H̃*(T³; ℤ) | full gate (all additions present) | universal (Thm C) |
| one-term H¹ × H² → H³ pairings | rank 3: third coordinate | universal (rank law) |
| one-term triple products H¹ × H¹ × H¹ → H³ | third mode supplies output addition | **universal (Thm A, new)** |
| one-term cup products H¹ × H¹ → H² (cross products) | each equation confines x, y to one plane | decidable (Thm B) |
| one-term values ⟨x ∪ y, σ⟩, σ fixed | alternating rank 2 | decidable (Thm B) |

The triple product is the composite of a decidable one-term problem (cross product) and a universal one (dot product). It is universal because Lemma 1 makes the decomposable classes x × y fill all of H²(T³). This is the gate law's move 2 in its simplest form.

## Consequences table

| consequence | status |
|---|---|
| For one fixed 3 × 3-determinant table, "the set of n with a realisation is finite / cofinite / decidable" is Σ⁰₂- / Σ⁰₃- / Σ⁰₃-complete in e | proved (Thm A with FixedObjectUniversality Thm B) |
| Every alternating trilinear form μ ≠ 0 on ℤ^b has a universal one-term problem with constants | proved (the proof of Thm A uses only the form, not the manifold) |
| 3-manifolds: one-term triple products universal iff μ_M ≠ 0; full cohomology ring universal iff b_1 ≥ 1 | proved |
| The degree-two shadow (cross products) never ignites on tori, in any dimension | proved modulo Diekert–Elder (source) |

## Recovery and prior art

| item | source |
|---|---|
| rank-3 integer completion undecidable; fixed {0, 1} pattern | Shitov (as cited in FixedObjectUniversalityForDecisionProblems); fixed pattern there, Theorem D |
| rank law for one-term integral forms | RankLawForIntegralBilinearForms |
| CV-systems decidable in N_{n,2} | OneCommutatorSystemsInClassTwoGroups Thm 5; OneCommutatorSystemsAndFibres 2.1 |
| f.g. rings: A² finite iff decidable | Garreta–Miasnikov–Ovchinnikov, arXiv 1805.02573, Theorem 1.1 (opened); Koymans–Pagano |
| every alternating trilinear form is a 3-manifold triple cup product form | Sullivan, Topology 14 (1975) |
| H*(T^n) = exterior algebra; rational cohomology of compact Lie groups is an exterior algebra on rank-many odd generators | classical (Hopf) |
| linear spaces of rank-2 skew forms | classical. Lemma 2 is proved directly here and does not use the classification |

## Open questions

1. Prescribed *Massey* triple products ⟨x, y, z⟩ (defined when x ∪ y = y ∪ z = 0): is this partial, indeterminate operation a gate?
2. Four-manifolds: one-term prescribed ⟨x ∪ y ∪ z ∪ w, [M]⟩ for degree-1 classes. This is the 4-form analogue of Lemma 2: is every non-decomposable 4-form reducible to a contraction of rank ≥ 3?
3. Theorem A without constants for non-decomposable μ_M.
4. The complexity shadow: for fixed T³ and bounded classes, is the triple-product problem NP-complete, as the box law for bilinear maps predicts?

## Credits

D. Sullivan; H. Hopf; Y. Shitov; Garreta, Miasnikov, Ovchinnikov; Koymans, Pagano; Diekert, Elder; F. Manin (Conjecture 7.2). Source packages are named in the tables.
