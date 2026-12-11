# The rectangularity obstruction across decidability, counting and geometry

**Status:** informal, not independently audited. Full proofs in `Proof.md`. Theorems 1–3 are proved (elementary). Theorem 4 assembles cited dichotomy theorems (Bulatov; Dyer–Richerby) and is proved modulo them. The geometric row (§ "Placement") is a placement, not a theorem.

## Question

Three laws of the same programme came out of three different directions:

- the **full-gate law** (FullGateLawForExistentialUniversality): pp-interpreting a biadditive map of infinite order on finitely generated groups makes a structure *programmable* (one fixed pp-formula realises every c.e. set);
- the **feasible ladder** (CancellationAbsorptionOrderLadderForFeasibleProblems): counting is tractable only under *cancellation* (a Mal'tsev polymorphism, rectangular pp-relations);
- the **linear-shadow law** (LinearShadowLawForGeometricDecisionProblems): geometric decision problems whose witnesses have a finitely generated or finite-dimensional linear shadow (torsors under abelian varieties, Néron–Severi, Selmer, H¹ of linear groups) are rigid, while non-linearisable arithmetic witnesses are universal.

Is there one property that sits under all three?

## Answer: rectangularity (heaps)

Call a structure M **rectangular** if every pp-definable relation R ⊆ X × Y (X, Y powers of the domain) is rectangular: (a, c), (a, d), (b, c) ∈ R ⇒ (b, d) ∈ R. A Mal'tsev polymorphism m (m(x, y, y) = x = m(y, y, x)) forces rectangularity. The model is a **heap** — a set with x·y⁻¹·z, i.e. a torsor under a group (Prüfer, Baer) — and the solution sets of linear problems are exactly torsors.

| # | Statement | Status |
|---|---|---|
| 1 | **Rectangular structures are never programmable.** If M is rectangular, any two sections of a pp-formula φ(x̄; ȳ) are equal or disjoint. Hence no pp-formula realises two c.e. sets that meet without being equal (for example {0} and {0, 1}); M is not programmable and not pp-fixed-instance universal. This holds for *every* rectangular structure, whatever the degree of its pp-theory (ℤ[1/p : p ∈ S] with constant 1 is rectangular and has Σ⁰₁-complete pp-theory). | proved |
| 2 | **Any nonzero product breaks rectangularity.** If M pp-defines the graph of a binary map f and a point 0 with f(0, y) = 0 for all y and, for every x, some y with f(x, y) = 0, and some value f(a, b) ≠ 0, then the pp-relation R(x, z) :⇔ ∃y f(x, y) = z is not rectangular. In particular no full integral gate (even a torsion-valued one), no ring with nonzero multiplication and no non-abelian group (take f = the commutator, 0 = 1) admits a Mal'tsev polymorphism. | proved |
| 3 | **Two independent necessary conditions.** Programmable ⇒ (not rectangular) and (IP). Neither implies the other and neither suffices: (ℤ, +, <) is not rectangular and NIP; ℤ[1/p : p ∈ S] is rectangular and stable; (ℤ, +, \|) is not rectangular and IP, yet decidable (Lipshitz). Torsion-valued full interfaces are not rectangular and decidable. | proved |
| 4 | **The same property is the counting line.** For finite structures, a non-rectangular pp-definable binary relation makes #CSP #P-complete; rectangularity plus strong balance gives FP (Bulatov; Dyer–Richerby). So *one* combinatorial property is the counting line for finite templates and an absolute obstruction to programmability for infinite ones. | proved modulo cited dichotomies |

## The law

**Rectangularity law.** *Witness sets that form heaps (torsors) are tame on every axis: their counting problems are in FP under balance, no fixed formula over them is programmable, and in arithmetic geometry their decision problems are controlled by a linear shadow. Universality needs an interaction that destroys the heap; a nonzero product always does (Theorem 2), an infinite-order product on finitely generated groups always suffices (full-gate law), and the gap between the two is occupied by torsion products and by Lipshitz-type divisibility.*

## Recovery table

| Earlier law | Reading |
|---|---|
| ExistentialTrichotomyForThresholdProblems (1161ce6), Theorem 2 "section test" for affine structures | Theorem 1 extends it from module-interpretable structures to all structures with a Mal'tsev polymorphism (coset structures of non-abelian groups, conservative Mal'tsev structures), and from decidable to arbitrary pp-theories |
| FullGateLawForExistentialUniversality, Theorem T (programmable ⇒ IP) | Theorem 3 adds the second, independent necessary condition (non-rectangularity) |
| CancellationAbsorptionOrderLadderForFeasibleProblems, rung C; CliffordLaw (e9857e1): counting / decision split on groups versus Clifford non-groups | Theorem 4: the counting rung is rectangularity; the same property, infinite, forbids programmability |
| ExistentialTrichotomy, level A (affine) | level A ⊂ rectangular; Theorem 1 holds there even when the pp-theory is undecidable (see UniversalityLadderAndTheIndependenceProperty, Theorem 2) |
| InterfaceDegreeLaw (b732726): degree ≤ 1 decidable | degree ≤ 1 interfaces are rectangular, so never programmable (Theorem 1) — decidability needs in addition computable invariants |
| CentralBilinearReadOut (7b4cf4f): f.g. torsion-free nilpotent groups decidable iff abelian | abelian ⇔ rectangular (Theorem 2 for the commutator map) |
| LinearShadowLawForGeometricDecisionProblems; TwistUniversalityAndTheLocalGlobalGap | placement: torsors under abelian varieties and linear groups are heaps; the universal twist families are twists of a variety with no heap structure on its points |

## Consequences outside the programme

| Consequence | Field | Status |
|---|---|---|
| Stabiliser (Clifford) quantum states: their amplitude supports are affine subspaces of F₂ⁿ (heaps), which is the rectangular rung; the classical simulability of Clifford circuits (Gottesman–Knill) and the #P-hardness of amplitudes once a cubic phase (T gate) is added are the finite counting shadow of Theorems 2 and 4 | quantum computation | known results, placed; no new theorem claimed |
| Group theory: for any group G, the structure (G; cosets of subgroups of Gᵏ as relations) is never programmable, even when its pp-theory is undecidable (word and coset problems imported from G); programmability of equations over G needs the multiplication graph, which is non-rectangular exactly when G is non-abelian | combinatorial group theory | proved (Theorems 1 and 2) |

## Not-a-renaming test

Partly passed. Theorem 1 is a short generalisation of a known section argument (rectangularity of pp-relations under a Mal'tsev polymorphism is standard in CSP theory). What no source package states is that the counting line of the feasible ladder and the obstruction to programmability are the *same* property, that it is independent of IP (Theorem 3), and that it applies to structures with undecidable pp-theory. The geometric row is a placement. Verdict: a correct common frame with one modest theorem; not a deep new law.

## Prior art

H. Prüfer and R. Baer (heaps, torsors); A. Mal'tsev (Mal'tsev terms and permutable congruences); A. Bulatov, V. Dalmau (Mal'tsev CSPs); A. Bulatov, and M. Dyer and D. Richerby (counting CSP dichotomy; rectangularity and balance); D. Gottesman, E. Knill (stabiliser simulation); L. Lipshitz (existential (ℤ, +, |)); S. Shelah (IP). Cited by name; no theorem numbers claimed beyond those quoted in the companion packages.

## Open questions

1. Is there a non-rectangular, IP structure with *only torsion-valued* interactions that is programmable? (Torsion-valued full interfaces are decidable; the question is for structures that are not full interfaces.)
2. Rectangularity is a pp-notion; is there an ∃-analogue (with negated atoms) that still forbids existential fixed-instance universality?
3. In the geometric setting, is "the witness set carries a definable heap" equivalent to the existence of a linear shadow in the sense of the linear-shadow law?

## Credits

Companion packages FullGateLawForExistentialUniversality, CancellationAbsorptionOrderLadderForFeasibleProblems, LinearShadowLawForGeometricDecisionProblems, TwistUniversalityAndTheLocalGlobalGap, UniversalityLadderAndTheIndependenceProperty; earlier packages named in the recovery table; the Hexagon papers of D. Ganz for the bilinear master theorem.
