# Hilbert's tenth problem over every number field: round-two consequences index

This index continues [H10EveryNumberFieldConsequencesIndex](../H10EveryNumberFieldConsequencesIndex/). It lists twelve further packages that build on two inputs:

- (★): ℤ is Diophantine in every number field. This follows from Alpöge et al. (Dec 2026, confirmed) together with Bhargava–Burungale (2612.08971).
- The thirteen round-one packages.

Status: written proofs, not independently audited.

**Correction (see [H10EveryNumberFieldConsequencesRoundThreeIndex](../H10EveryNumberFieldConsequencesRoundThreeIndex/)).** The 22-unknown count for ℚ uses the external 3k+8 selector, whose premises are not implied by the confirmed statements. Unconditionally, HTP_27(ℚ) is Σ⁰₁-complete; any count below derived from 22 (and the other quadratic-field counts built with the same selector) is conditional on those premises.

## Packages

| Area | Package | Headline |
|---|---|---|
| Logic | [DiophantineSetsOverSubringsOfNumberFieldsAreEnumerableFromTheRing](../DiophantineSetsOverSubringsOfNumberFieldsAreEnumerableFromTheRing/) | Matiyasevich's theorem over every subring R of a number field: a set X ⊆ ℕ is Diophantine over R iff X ≤_e R. HTP(O_{F,S}) is computably isomorphic to the enumeration jump of S, uniformly in S. The H10 degrees of these subrings are exactly the degrees ≥ 0′. |
| Logic | [OneEquationIndependentOverEverySubringOfANumberField](../OneEquationIndependentOverEverySubringOfANumberField/) | For each number field F, one integer polynomial has no zero over any subring of F, yet T cannot prove this for any c.e. subring. Unknown counts: ℚ 27 unconditionally (22 with the external 3k+8 selector premises), ℚ(i) 54 with the same caveat. |
| Complexity | [NPEqualsDOverNumberFieldsIsOneQuestionAboutShortDefinitionsOfTheIntegers](../NPEqualsDOverNumberFieldsIsOneQuestionAboutShortDefinitionsOfTheIntegers/) | NP = D over F or O_{F,S} holds iff ℤ has a Diophantine definition with short witnesses there. NP = D over any number field implies NP = D over ℚ. |
| Fields | [NumberFieldCoresCharacteriseDiophantineIntegersInCharacteristicZeroFields](../NumberFieldCoresCharacteriseDiophantineIntegersInCharacteristicZeroFields/) | ℤ is Diophantine in L iff L has a Diophantine subset of a number field that meets ℕ in positive density. Large fields have no such subset. |
| Fields | [NonBigGaloisAlgebraicFieldsRealiseTheFirstOrderTopInEveryTuringDegree](../NonBigGaloisAlgebraicFieldsRealiseTheFirstOrderTopInEveryTuringDegree/) | Every Turing degree d is deg Root(L) for an algebraic field L with Th(L) of degree d^(ω). This settles the first-order "top" question; the existential version is open. |
| Fields (conditional) | [TwoEllipticSurfaceConjecturesMakeIntegersDiophantineInEveryUnirationalFunctionFieldOverANumberField](../TwoEllipticSurfaceConjecturesMakeIntegersDiophantineInEveryUnirationalFunctionFieldOverANumberField/) | Assume the two Garcia-Fritz–Pasten conjectures. Then ℤ is Diophantine in every field between F and F(z₁,…,zₙ), for every number field F. |
| Geometry | [HassePrincipleAndBrauerManinSufficiencyAreUndecidableOverEveryNumberField](../HassePrincipleAndBrauerManinSufficiencyAreUndecidableOverEveryNumberField/) | Over every number field K, the Hasse principle for projective geometrically integral varieties is Σ⁰₁-complete. "Brauer–Manin is the only obstruction" is Σ⁰₁-hard. |
| Groups | [TriangularGroupsOverEverySubringOfANumberFieldHaveUndecidableEquationsAndCongruenceBianchiGroupsDoNot](../TriangularGroupsOverEverySubringOfANumberFieldHaveUndecidableEquationsAndCongruenceBianchiGroupsDoNot/) | Equations over B₃(R) and U₃(R) are Σ⁰₁-hard for every subring R. Congruence Bianchi groups Γ(m), m ≥ 5, have decidable existential theory. |
| Groups | [AnisotropicRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField](../AnisotropicRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField/) | The existential theory with constants of D^× and of anisotropic SO(q)(K) is Σ⁰₁-complete, SO(3)(ℚ) included. |
| Uniformity (conditional) | [TheBhargavaBurungaleConstructionIsUniformlyComputableInTheNumberField](../TheBhargavaBurungaleConstructionIsUniformlyComputableInTheNumberField/) | **Despite the title, this is conditional.** K ↦ (definition of ℤ in K) is computable iff the Pheidas predicate of the unpublished [BB26-Th] is computable across fields. Every other step is computable. Unconditionally, choosing the definition stays at ∅″. |
| Manin 7.2 | [TwoLeftUnknownBilinearSystemsAreDecidableOverEveryPrincipalRingOfSIntegers](../TwoLeftUnknownBilinearSystemsAreDecidableOverEveryPrincipalRingOfSIntegers/) | BLIN_2 is decidable over every principal O_{K,S}. |
| Counts (partial) | [UnknownCountsForTheIntegersAcrossNumberFieldsReduceToOneIntegralityPredicate](../UnknownCountsForTheIntegersAcrossNumberFieldsReduceToOneIntegralityPredicate/) | A single N for all K reduces to a bounded-size Diophantine superset of O_F with no negative odd valuations. The 2612.08971 route as written is exponential in d. |

## Ruled out in this round
- A single formula sound along a tower of number fields, using Bhargava–Burungale's soundness argument. Its height constants depend on K, and its rank-one module grows up the tower.
- A single N, or one formula for every K of degree d, via 2612.08971 as written.
- Beating 15d+39 by that route.

## Still open
- An infinite algebraic field in which ℤ is Diophantine, or one with undecidable H10 and computable Root. Also whether H10(K_S) ≡ Root(K_S)′.
- ℤ Diophantine in ℚ(t) without the two conjectures. Parameter-free H10(𝔽_q(t)).
- Whether the [BB26-Th] predicate is a single integer formula. A yes would make K ↦ definition of ℤ computable.
- A single N for all K. The genus-one layer. The class-twisted branch of BLIN_2(O_K). Whether d(ℚ) = 2.
- The Hasse principle for smooth varieties, and in a fixed dimension. A surface counterexample to Mazur's conjecture. The Hindry–Silverman union form.
- SL₂(O_K), Sol lattices, B_n for n ≥ 4, anisotropic groups of higher rank. The SU(D,τ) upstairs degree.
- Short-witness definitions of ℤ in ℚ or in any number field.
- Rank and Selmer rows. Zywina rank stability is not among the confirmed statements.

## Credits
Alpöge et al.; Bhargava–Burungale; Koymans–Pagano; Poonen; Pheidas; Videla; Mazur–Rubin–Shlapentokh; Garcia-Fritz–Pasten; Fehm; Dahmani; Matiyasevich; Shlapentokh; D. Ganz, Hexagon papers.
