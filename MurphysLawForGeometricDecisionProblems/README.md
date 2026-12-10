# Murphy's law for geometric decision problems

Status: informal, not independently audited. Proofs in `Proof.md`. This is an organising law. Its upper bounds are effective descriptive set theory, and most of its lower bounds are earlier results. The new lower bounds are in the companion package MurphysLawForTheTopologyOfRationalPoints. See "Honest assessment" below.

## Statement

A geometric decision problem asks whether a witness exists: a rational point, a chain of rational curves, a ring map, an entire function, a limit point of rational points. The law has two halves.

**Level (Theorem 1).** The level in the arithmetical or analytical hierarchy is fixed by the topological type of the witness class, or of the test set:

| Witness class / test set | Level |
|---|---|
| open condition, or discrete countable witnesses | Σ⁰₁ |
| effectively compact class, or finitely many total witnesses | Π⁰₁ |
| finitely many possibly partial witnesses | Π⁰₂ |
| effectively σ-compact class, or a c.e. family of total witnesses | Σ⁰₂ |
| closure of a c.e. set meets a compact test set | Π⁰₂ |
| closure meets a σ-compact closed test set | Σ⁰₃ |
| all computable points | Σ⁰₃ |
| all points of a Polish space (not σ-compact) | Σ¹₁ |

Tame witness domains collapse: algebraic witnesses over ℂ, ℝ, ℚ_p are decidable, and over ℂ(t) or ℂ[t] they reduce to \bar ℚ(t), hence Σ⁰₁ (Theorem 2, proved).

**Realisation (Theorem 3 with the companion package).** Suppose a problem on geometric objects can encode (a) polynomial systems through a pattern interface and (b) a ring with a Diophantine model of ℕ (ℤ, every O_K, ℚ, totally real fields). Then one fixed object realises every c.e. set as an answer set, and every index-set question has its classical exact complexity. With closure tests, one fixed variety realises every level of the table: Σ⁰₁, Π⁰₂, Σ⁰₃ and Σ¹₁ are each attained on the same variety Y\*.

**No-go (Corollary 1.1).** A Σ¹₁-hard problem cannot have witnesses guaranteed in any effectively σ-compact class, in a c.e. family of total witnesses, or among computable points. A Σ⁰₃-hard problem cannot have them in a σ-compact class.

## Which earlier results sit where

| Earlier result | Cell |
|---|---|
| Sandwich theorem (H10 undecidable for rings between ℚ[z₁,z₂] and C(ℂ²); Hexagon 00860 and extension) | ℚ[z₁,z₂], ℂ[z₁,z₂]: Σ⁰₁ (Theorem 2); O(ℂ²), C(ℂ²): ≤ Σ¹₁ (W4); one-variable C⁰/C^∞/C^ω decidable: tame cell |
| Every projective scheme is a scheme of lines (Hexagon 00619) | the universality gadget for realisation on varying objects (Murphy's law in Vakil's sense); not a fixed-object statement |
| Map-extension cutoff, one fixed pair realises every c.e. set (Hexagon 00484) | Σ⁰₁, fixed object |
| R-equivalence undecidable on one fixed variety (Hexagon 00539) | Σ⁰₁, fixed object |
| Isomorphism of affine schemes, isomorphism to one fixed variety c.e.-complete (Hexagon 00860) | Σ⁰₁, fixed object |
| H10 over ℂ(t), curve layer ≡ Picard numbers (package HilbertTenthForCurvesOverCtAndPicardNumbers) | tame-countable: Σ⁰₁ by Theorem 2 |
| Σ¹₁-complete H10 over O(ℂ²) with e^{2πiz_j}, Witt vectors, shift rings (Hexagon 00734) | Σ¹₁ cell; Corollary 4.2: the witnesses must have unbounded growth and be non-computable |
| Mazur's conjecture fails (packages MazurConjectureFailsForSmoothProjectiveVarieties and companions) | Σ⁰₃ cell (finiteness of components), companion package |
| Fixed-object universality (FixedObjectUniversalityForDecisionProblems) | Σ⁰₁ realisation; Theorem 3 is its polynomial-interface form |
| Entire-function witness ladder (PolynomialTimeWitnessRungsForEntireFunctionHilbertTenth and cited packages) | Π⁰₁, Σ⁰₂, Π⁰₂, Σ⁰₃, Σ¹₁ rows, each explained by its witness class |

**New corollaries**:
1. The Σ⁰₂, Π⁰₂ and Σ⁰₃ cells are attained by *rational points on one fixed variety*, not only by function spaces (companion package).
2. Corollary 4.2: Σ¹₁-hardness for entire functions *requires* infinite-order, non-computable witnesses. This is forced by Theorem 1, not an artefact of the proof.
3. Theorem 2: H10 over ℂ(t₁..t_r) and over ℂ[t₁..t_r] is Σ⁰₁, so the open decidability question for ℂ(t) is a question inside Σ⁰₁.

## Honest assessment

- Theorem 1 is folklore effective descriptive set theory, written out for this setting. Theorem 2 is the standard Lefschetz-principle argument. Theorem 3, for polynomial interfaces, is immediate from DPRM plus the model. It is *weaker* in spirit than FixedObjectUniversalityForDecisionProblems, whose point is that bilinear interfaces suffice.
- The law therefore **largely collapses to its antecedents plus classical tools**. Its value is the single table, in which every earlier undecidability result about one fixed geometric object occupies the cell predicted by the topology of its witnesses, together with the no-go corollaries. The genuinely new lower bounds are in MurphysLawForTheTopologyOfRationalPoints.
- The target "realise every c.e. degree" is met in the stronger form of index sets (Theorem 3): every set of c.e. sets is realised with its exact complexity.

## Open questions

1. A *positive* natural Π⁰₁-complete problem with witnesses in a compact geometric domain. Compact algebraic domains are tame, so it must use non-algebraic structure, for example exponentials restricted to a compact set (decidable modulo Schanuel by Macintyre–Wilkie).
2. Is H10 over O(ℂ²), without exponentials, Σ⁰₁, Σ¹₁-complete, or strictly between?
3. Can the rational points of a Noether–Lefschetz or Hodge locus of one fixed family over ℚ be undecidable?
4. Fixed-pattern realisation over infinite f.g. rings without a known Diophantine model of ℕ.

## Credits

Davis–Putnam–Robinson–Matiyasevich; Koymans–Pagano (arXiv 2412.01768); Bhargava–Burungale (arXiv 2611.16130, 2612.08971); Kleene; Tarski–Seidenberg; Ax–Kochen–Ershov; Cattani–Deligne–Kaplan; Vakil (Murphy's law); Mnëv; Poonen (arXiv 0712.1782); Hexagon papers 00484, 00539, 00619, 00734, 00860; packages FixedObjectUniversalityForDecisionProblems, MurphysLawForTheTopologyOfRationalPoints, PolynomialTimeWitnessRungsForEntireFunctionHilbertTenth, HilbertTenthForCurvesOverCtAndPicardNumbers.
