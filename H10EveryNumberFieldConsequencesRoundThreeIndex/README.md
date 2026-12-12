# Hilbert's tenth problem over every number field: round-three consequences index

This index continues [H10EveryNumberFieldConsequencesIndex](../H10EveryNumberFieldConsequencesIndex/) and [H10EveryNumberFieldConsequencesRoundTwoIndex](../H10EveryNumberFieldConsequencesRoundTwoIndex/). It lists twelve further packages. Their common input is (★): ℤ is Diophantine in every number field. This follows from Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (2612.08971).

Status: written proofs, not independently audited.

## Correction to both earlier indices
Both earlier indices list "HTP_22(ℚ) is Σ⁰₁-complete" as unconditional. That is wrong. The count of 22 (from HilbertTenthOverQUnderAbcWithTwentyTwoUnknowns) also uses the 3k+8 selector from an external construction, and that selector carries premises of its own that are not discharged.

- The unconditional count over ℚ is **27** (HTP_27(ℚ)).
- Any result quoting 22 for ℚ is conditional on those premises. This includes the independent-equation count of OneEquationIndependentOverEverySubringOfANumberField and the dimension 25 below.
- The unconditional value of that dimension is 30.

## Packages

| Area | Package | Headline |
|---|---|---|
| Geometry | [SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField](../SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField/) | Over every K, one computable smooth projective geometrically integral variety Y_f of dimension n+3 is attached to each f, with local points everywhere. Y_f has a K-point iff f has a zero in K. So K-points, the Hasse principle and K-rational curves are many-one Σ⁰₁-complete in every dimension ≥ n_K+3. For ℚ this is 30 unconditionally, or 25 with the premises above. Effective Mordell (Alpöge et al.) removes Poonen's finite union over twists. |
| Geometry | [DiophantineWitnessVarietiesForTheIntegersAreNotUnirationalAndSurfaceCounterexamplesToMazurAreConfined](../DiophantineWitnessVarietiesForTheIntegersAreNotUnirationalAndSurfaceCounterexamplesToMazurAreConfined/) | Witness varieties for a Diophantine definition of an infinite set of integers are never unirational. A surface counterexample to Mazur's conjecture must be of one of four listed types. |
| Geometry | [RationalCurvesHasseFailuresAndOtherDecisionProblemsOnVarietiesOverEveryNumberField](../RationalCurvesHasseFailuresAndOtherDecisionProblemsOnVarietiesOverEveryNumberField/) | Deciding whether a rational curve passes through a given point is Σ⁰₁-complete. Every c.e. obstruction misses infinitely many Hasse failures. Placements: zero-cycles of degree 1 is Σ⁰₁, weak approximation Π⁰₂. |
| Algebras | [FiniteDimensionalAlgebrasOverEveryNumberFieldHaveUndecidableEquationsExactlyWhenTheProductIsNonzero](../FiniteDimensionalAlgebrasOverEveryNumberFieldHaveUndecidableEquationsExactlyWhenTheProductIsNonzero/) | For every finite-dimensional algebra over K (associative, Lie, Jordan, octonion), equations with constants are decidable iff the product is zero, and Σ⁰₁-complete otherwise. |
| Groups | [RotationGroupsOfEveryQuadraticFormOfDimensionThreeOrAtLeastFiveHaveUndecidableExistentialTheoryOverEveryNumberField](../RotationGroupsOfEveryQuadraticFormOfDimensionThreeOrAtLeastFiveHaveUndecidableExistentialTheoryOverEveryNumberField/) | The existential theory of SO(q)(K) is Σ⁰₁-complete for dim q = 3 or dim q ≥ 5. Equations over B_n(R) (n ≥ 3) and over Chevalley groups of rank ≥ 2 are Σ⁰₁-hard; the Chevalley part rests on Bunina–Miasnikov–Plotkin. |
| Algebras | [GroupAlgebrasEnvelopingAlgebrasAndWeylAlgebrasOverEveryNumberFieldHaveUndecidableEquations](../GroupAlgebrasEnvelopingAlgebrasAndWeylAlgebrasOverEveryNumberFieldHaveUndecidableEquations/) | Equations are Σ⁰₁-hard in K[G] for every group G (torsion included), in U(g), in Hopf algebras and in Weyl algebras. A_1(K) is Σ⁰₁-complete with integer coefficients. |
| Counts | [QuadraticallyManyPredicateTestsSufficeForIntegralityInEveryNumberField](../QuadraticallyManyPredicateTestsSufficeForIntegralityInEveryNumberField/) | n² Pheidas tests suffice instead of binom(2n,n). Under two uniformity hypotheses, HTP_{Cd²}(K) is complete for every K of degree d. |
| Manin 7.2 | [TwoLeftUnknownBilinearSystemsOverEveryRingOfSIntegersAreDecidableOffTheUnitOrbitBranch](../TwoLeftUnknownBilinearSystemsOverEveryRingOfSIntegersAreDecidableOffTheUnitOrbitBranch/) | BLIN_2 over every O_{K,S} is decidable except on the branch with n₂ = 2 and an infinite unit orbit. |
| Uniformity (conditional) | [ComputableDefinitionsOfTheIntegersAcrossNumberFieldsAreEquivalentToComputablePheidasPredicatesAlongOneTower](../ComputableDefinitionsOfTheIntegersAcrossNumberFieldsAreEquivalentToComputablePheidasPredicatesAlongOneTower/) | Replaces the overstated title of TheBhargavaBurungaleConstructionIsUniformlyComputableInTheNumberField. K ↦ φ_K is computable iff Pheidas predicates are computable along one cofinal tower. Unconditionally the choice is ∅″. |
| Infinite fields | [DiophantineSetsOverRingsOfIntegersOfTotallyRealAlgebraicFieldsAreEnumerableFromTheRootSet](../DiophantineSetsOverRingsOfIntegersOfTotallyRealAlgebraicFieldsAreEnumerableFromTheRootSet/) | For totally real L of infinite degree with ℤ Diophantine over O_L (Mazur–Rubin–Shlapentokh), X is Diophantine iff X ≤_e Root(L). |
| Infinite fields | [RingsOfIntegersOfTotallyRealAlgebraicFieldsAttainTheExistentialTopInEveryDegreeAboveZeroJump](../RingsOfIntegersOfTotallyRealAlgebraicFieldsAttainTheExistentialTopInEveryDegreeAboveZeroJump/) | For every D ≥_T ∅′ there is a totally real L_D with Root ≡_T D and HTP(O_{L_D}) ≡_m D′. |
| Logic | [OneEquationIndependentOverEveryRankStableTotallyRealRingOfIntegers](../OneEquationIndependentOverEveryRankStableTotallyRealRingOfIntegers/) | One Davis-independent equation works over O_L for every rank-stable totally real L simultaneously. |

## Still open
- Hypersurfaces and complete intersections (Poonen's question iii). Brauer–Manin sufficiency for smooth varieties. Dimension n_K+2.
- A surface counterexample to Mazur's conjecture. The Hindry–Silverman union form for K3 and elliptic surfaces.
- SL_1(D) and anisotropic SO(q) with dim q = 4. Equations without inequations in D^×. SL_2(O_K), Sol lattices, U_n for n ≥ 4. D(W(K)) for totally imaginary K.
- An absolute N for all K. Unconditional computability of K ↦ φ_K. BLIN_2 on the infinite unit-orbit branch.
- Field versions over infinite algebraic fields (H10(K_S) ≡ Root(K_S)′; ℤ Diophantine in some infinite algebraic field). Degrees strictly between 0 and 0′.
- Fewer than 27 unknowns over ℚ unconditionally. Short-witness definitions of ℤ.

## Credits
Alpöge et al.; Bhargava–Burungale; Poonen; Mazur–Rubin–Shlapentokh; Garreta–Miasnikov–Ovchinnikov; Bunina–Miasnikov–Plotkin; Kharlampovich–Myasnikov; Formanek; Razmyslov; Amitsur; Pheidas; Brox and the ℤℚ Diophantine Project; D. Ganz, Hexagon papers.
