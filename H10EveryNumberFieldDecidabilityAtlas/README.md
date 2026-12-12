# Decidability atlas: Hilbert's tenth problem and its relatives over every number field

**Status: synthesis of written proofs, not independently audited.** Each entry points to the package that proves it.

## Summary

ℤ is Diophantine in every number field K (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971). Fifty-two packages have worked out the consequences. This atlas places every decision problem they study in one table, 69 rows in seven areas: fields and rings, logic and effectivity, counts, varieties, groups, algebras, and the Manin bilinear programme with its complexity rows. Each row gives the status over every number field (decidable, Σ⁰₁-complete, Π⁰₁, Π⁰₂, Σ⁰₃, conditional or open), the package that settles it, and what is left. The table is in Proof.md.

**Headline picture.**

- **Hard.** These are many-one Σ⁰₁-complete over every K:
  - H10 over K and over every subring of K;
  - every finitely generated field of characteristic 0;
  - points of bounded algebraic degree;
  - one smooth projective geometrically integral variety in dimension ≥ n_K + 2 (K-points, Hasse principle, rational curves);
  - Brauer–Manin sufficiency in dimension ≥ n_K + 3;
  - Manin 7.2;
  - equations in every finite-dimensional algebra with nonzero product;
  - the existential theories of the anisotropic orthogonal and quaternion groups, apart from one dimension-4 case;
  - triangular and unitriangular groups.
- **Decidable.** These are decidable over every K:
  - BLIN_r for r ≤ 2;
  - the curve layer in genus ≠ 1;
  - congruence Bianchi groups;
  - Br(K);
  - algebras with zero product;
  - classes of fields with a real or p-adic member, and totally real classes.
- **Higher levels.**
  - The prenex fragments realise Σ⁰_n exactly.
  - Soundness of a candidate definition of ℤ is Π⁰₁-complete, and being a definition of ℤ is Π⁰₂-complete.
  - Pointless everywhere-locally-soluble varieties form a Π⁰₁-complete set.
- **Open.**
  - ℤ Diophantine in an infinite algebraic field;
  - smooth hypersurfaces;
  - dimension ≤ n_K + 1;
  - hardness of the index and of weak approximation;
  - full Bianchi groups and Sol lattices;
  - SO(4) with non-square discriminant;
  - W(K) for totally imaginary K;
  - the SU(D,τ) upstairs degree;
  - the BLIN₂ unit-orbit branch;
  - a computable choice K ↦ φ_K;
  - an absolute unknown count.

**Consistency.** The table was checked for inconsistencies between packages. No problem is labelled both decidable and hard. Four count tables, one computability claim and one citation needed correction. All of these are recorded, with proofs of the unconditional replacements, in ConsistencyAuditOfTheNumberFieldHilbertTenthPackagesAndTheUnconditionalRationalCounts. The values over ℚ are now ν ≤ 27, BLIN_r complete for r ≥ 28, and d(ℚ) ≤ 26. Results that use 22 carry the premises of the 3k+8 selector. Counts for quadratic fields carry their retained external inputs.

**Counts.** τ(F) ≤ 2n − 1 (LinearlyManyIntegralityTestsSufficeInEveryNumberFieldSoUnknownCountsAreLinearInTheDegree), so the number of unknowns defining ℤ in K is linear in the degree.

## Package key (short sha → package)

| sha | package |
|---|---|
| 01f125f | [UniformDiophantineIntegersAcrossNumberFields](../UniformDiophantineIntegersAcrossNumberFields/) |
| 0450084 | [PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy](../PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy/) |
| 09e8c19 | [UnknownCountsForTheIntegersAcrossNumberFieldsReduceToOneIntegralityPredicate](../UnknownCountsForTheIntegersAcrossNumberFieldsReduceToOneIntegralityPredicate/) |
| 0f7a24d | [SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount](../SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount/) |
| 119495f | [HilbertTenthOverFamiliesOfNumberFieldsHasTheEnumerationDegreeOfTheSubfieldClosure](../HilbertTenthOverFamiliesOfNumberFieldsHasTheEnumerationDegreeOfTheSubfieldClosure/) |
| 149b3cf | [ConfirmedAlpogeTheoremsPromotionLedgerAndTheHypothesesThatRemain](../ConfirmedAlpogeTheoremsPromotionLedgerAndTheHypothesesThatRemain/) |
| 159ecaa | [OneEquationIndependentOverEveryRankStableTotallyRealRingOfIntegers](../OneEquationIndependentOverEveryRankStableTotallyRealRingOfIntegers/) |
| 1ad1935 | [RationalPointsOnGeometricallyIntegralProjectiveHypersurfacesAreManyOneCompleteOverEveryNumberField](../RationalPointsOnGeometricallyIntegralProjectiveHypersurfacesAreManyOneCompleteOverEveryNumberField/) |
| 216b1eb | [RingsOfIntegersOfTotallyRealAlgebraicFieldsAttainTheExistentialTopInEveryDegreeAboveZeroJump](../RingsOfIntegersOfTotallyRealAlgebraicFieldsAttainTheExistentialTopInEveryDegreeAboveZeroJump/) |
| 22427d0 | [BrauerManinSufficiencyForTheHassePrincipleIsManyOneCompleteOverEveryNumberField](../BrauerManinSufficiencyForTheHassePrincipleIsManyOneCompleteOverEveryNumberField/) |
| 2794ef0 | [TwoLeftUnknownBilinearSystemsAreDecidableOverEveryPrincipalRingOfSIntegers](../TwoLeftUnknownBilinearSystemsAreDecidableOverEveryPrincipalRingOfSIntegers/) |
| 2a8aa25 | [NonBigGaloisAlgebraicFieldsRealiseTheFirstOrderTopInEveryTuringDegree](../NonBigGaloisAlgebraicFieldsRealiseTheFirstOrderTopInEveryTuringDegree/) |
| 2b76b5c | [TrapFieldLawIsUnconditionalForEveryUniformization](../TrapFieldLawIsUnconditionalForEveryUniformization/) |
| 2ceebe6 | [SolLatticesAndFullBianchiGroupsReduceToExponentialModuleAndTwistedHyperbolicEquations](../SolLatticesAndFullBianchiGroupsReduceToExponentialModuleAndTwistedHyperbolicEquations/) |
| 30d7094 | [RotationGroupsOfEveryQuadraticFormOfDimensionThreeOrAtLeastFiveHaveUndecidableExistentialTheoryOverEveryNumberField](../RotationGroupsOfEveryQuadraticFormOfDimensionThreeOrAtLeastFiveHaveUndecidableExistentialTheoryOverEveryNumberField/) |
| 3f03d9f | [ManinConjectureHoldsOverEveryRingOfSIntegers](../ManinConjectureHoldsOverEveryRingOfSIntegers/) |
| 4a24236 | [SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField](../SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField/) |
| 4b1166f | [GroupAlgebrasEnvelopingAlgebrasAndWeylAlgebrasOverEveryNumberFieldHaveUndecidableEquations](../GroupAlgebrasEnvelopingAlgebrasAndWeylAlgebrasOverEveryNumberFieldHaveUndecidableEquations/) |
| 4c3e31b | [RingsOfIntegersOfTotallyRealAlgebraicFieldsRealiseEveryHilbertTenthDegreeAboveZeroJump](../RingsOfIntegersOfTotallyRealAlgebraicFieldsRealiseEveryHilbertTenthDegreeAboveZeroJump/) |
| 4f875ce | [ManinConjectureHoldsOverEveryNumberField](../ManinConjectureHoldsOverEveryNumberField/) |
| 511fcbe | [UnitDilationLawOverEveryNumberField](../UnitDilationLawOverEveryNumberField/) |
| 559d32b | [AlgebraicPointsOfBoundedDegreeAreUndecidableForEveryDegreeBound](../AlgebraicPointsOfBoundedDegreeAreUndecidableForEveryDegreeBound/) |
| 56ef67a | [ComputableDefinitionsOfTheIntegersAcrossNumberFieldsAreEquivalentToComputablePheidasPredicatesAlongOneTower](../ComputableDefinitionsOfTheIntegersAcrossNumberFieldsAreEquivalentToComputablePheidasPredicatesAlongOneTower/) |
| 5703f27 | [IntegralityTestsAreSoundExactlyWhenLocallySoundAndQuadraticFieldsNeedExactlyTwo](../IntegralityTestsAreSoundExactlyWhenLocallySoundAndQuadraticFieldsNeedExactlyTwo/) |
| 5c05fa0 | [DiophantineSetsOverRingsOfIntegersOfTotallyRealAlgebraicFieldsAreEnumerableFromTheRootSet](../DiophantineSetsOverRingsOfIntegersOfTotallyRealAlgebraicFieldsAreEnumerableFromTheRootSet/) |
| 5e33728 | [OneEquationIndependentOverEverySubringOfANumberField](../OneEquationIndependentOverEverySubringOfANumberField/) |
| 7ef10a8 | [NumberFieldResidueFieldsForceUndecidableHilbertTenth](../NumberFieldResidueFieldsForceUndecidableHilbertTenth/) |
| 7fb66de | [HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField](../HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField/) |
| 805a496 | [MazurTopologyConjectureFailsAtEveryPlaceOfEveryNumberField](../MazurTopologyConjectureFailsAtEveryPlaceOfEveryNumberField/) |
| 83fccbc | [TwoLeftUnknownBilinearSystemsOverAFixedRingOfSIntegersHavePolynomialWitnessesOffTheUnitOrbitBranch](../TwoLeftUnknownBilinearSystemsOverAFixedRingOfSIntegersHavePolynomialWitnessesOffTheUnitOrbitBranch/) |
| 88d1c33 | [QuadraticallyManyPredicateTestsSufficeForIntegralityInEveryNumberField](../QuadraticallyManyPredicateTestsSufficeForIntegralityInEveryNumberField/) |
| 8f89de3 | [FiniteDimensionalAlgebrasOverEveryNumberFieldHaveUndecidableEquationsExactlyWhenTheProductIsNonzero](../FiniteDimensionalAlgebrasOverEveryNumberFieldHaveUndecidableEquationsExactlyWhenTheProductIsNonzero/) |
| 9134864 | [ConsistencyAuditOfTheNumberFieldHilbertTenthPackagesAndTheUnconditionalRationalCounts](../ConsistencyAuditOfTheNumberFieldHilbertTenthPackagesAndTheUnconditionalRationalCounts/) |
| 93d54a5 | [NumberFieldCoresCharacteriseDiophantineIntegersInCharacteristicZeroFields](../NumberFieldCoresCharacteriseDiophantineIntegersInCharacteristicZeroFields/) |
| 94924f1 | [FewLeftUnknownsOverEveryNumberField](../FewLeftUnknownsOverEveryNumberField/) |
| 952653d | [NPEqualsDOverNumberFieldsIsOneQuestionAboutShortDefinitionsOfTheIntegers](../NPEqualsDOverNumberFieldsIsOneQuestionAboutShortDefinitionsOfTheIntegers/) |
| 9693d3e | [DiophantineSetsOverSubringsOfNumberFieldsAreEnumerableFromTheRing](../DiophantineSetsOverSubringsOfNumberFieldsAreEnumerableFromTheRing/) |
| 9e1877b | [TriangularGroupsOverEverySubringOfANumberFieldHaveUndecidableEquationsAndCongruenceBianchiGroupsDoNot](../TriangularGroupsOverEverySubringOfANumberFieldHaveUndecidableEquationsAndCongruenceBianchiGroupsDoNot/) |
| 9ebee44 | [AbelianImagesAndDiophantineIntegersOverEveryNumberField](../AbelianImagesAndDiophantineIntegersOverEveryNumberField/) |
| aa0b386 | [HassePrincipleAndBrauerManinSufficiencyAreUndecidableOverEveryNumberField](../HassePrincipleAndBrauerManinSufficiencyAreUndecidableOverEveryNumberField/) |
| ab87ca2 | [TheBhargavaBurungaleConstructionIsUniformlyComputableInTheNumberField](../TheBhargavaBurungaleConstructionIsUniformlyComputableInTheNumberField/) |
| badbd85 | [RationalCurvesHasseFailuresAndOtherDecisionProblemsOnVarietiesOverEveryNumberField](../RationalCurvesHasseFailuresAndOtherDecisionProblemsOnVarietiesOverEveryNumberField/) |
| bcee79d | [AnisotropicRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField](../AnisotropicRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField/) |
| c5cb91b | [BombieriLangUnionFormHoldsForEverySurfaceExceptK3AndEnriquesSurfacesWithoutGenusOnePencils](../BombieriLangUnionFormHoldsForEverySurfaceExceptK3AndEnriquesSurfacesWithoutGenusOnePencils/) |
| c800d2f | [CMRingsOverStableTotallyRealTowersHaveDiophantineIntegersAndRootSetsOfEveryDegree](../CMRingsOverStableTotallyRealTowersHaveDiophantineIntegersAndRootSetsOfEveryDegree/) |
| c912b5c | [TwoEllipticSurfaceConjecturesMakeIntegersDiophantineInEveryUnirationalFunctionFieldOverANumberField](../TwoEllipticSurfaceConjecturesMakeIntegersDiophantineInEveryUnirationalFunctionFieldOverANumberField/) |
| db1d49b | [TwoLeftUnknownBilinearSystemsAreNPCompleteAndTheCurveLayerIsDecidableOverEveryNumberField](../TwoLeftUnknownBilinearSystemsAreNPCompleteAndTheCurveLayerIsDecidableOverEveryNumberField/) |
| dd75177 | [NormOneQuaternionGroupsAndFourDimensionalRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField](../NormOneQuaternionGroupsAndFourDimensionalRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField/) |
| de6068c | [DiophantineWitnessVarietiesForTheIntegersAreNotUnirationalAndSurfaceCounterexamplesToMazurAreConfined](../DiophantineWitnessVarietiesForTheIntegersAreNotUnirationalAndSurfaceCounterexamplesToMazurAreConfined/) |
| e14cbcc | [LinearlyManyIntegralityTestsSufficeInEveryNumberFieldSoUnknownCountsAreLinearInTheDegree](../LinearlyManyIntegralityTestsSufficeInEveryNumberFieldSoUnknownCountsAreLinearInTheDegree/) |
| e4c5be3 | [TwoLeftUnknownBilinearSystemsOverEveryRingOfSIntegersAreDecidableOffTheUnitOrbitBranch](../TwoLeftUnknownBilinearSystemsOverEveryRingOfSIntegersAreDecidableOffTheUnitOrbitBranch/) |
| f169b75 | [UnitriangularGroupsOverEverySubringOfANumberFieldHaveDiophantineProblemEquivalentToTheRing](../UnitriangularGroupsOverEverySubringOfANumberFieldHaveDiophantineProblemEquivalentToTheRing/) |

The fifth-round packages on geometry, groups and infinite fields are indexed in H10EveryNumberFieldConsequencesRoundFiveIndex. For the rows they settle, that index takes precedence over this table.

## What changed versus earlier packages

This package supersedes nothing. It is the single reference table for the four earlier indices: H10EveryNumberFieldConsequencesIndex, …RoundTwoIndex, …RoundThreeIndex and …RoundFourIndex. Where those indices quote a count that uses 22 without a label, the atlas value applies.

## Open questions

These are the rows marked OPEN in Proof.md. Section 9 of Proof.md lists the rows under study in the fifth round.

## Credits

Alpöge et al.; Bhargava–Burungale; Koymans–Pagano; Alpöge–Bhargava–Ho–Shnidman; Poonen; Denef; Mazur; Shlapentokh; Mazur–Rubin; Mazur–Rubin–Shlapentokh; Colliot-Thélène–Sansuc–Swinnerton-Dyer; Hindry–Silverman; Garcia-Fritz–Pasten; Fried–Haran–Völklein; Rumely; Dahmani; Garreta–Miasnikov–Ovchinnikov; Bunina–Miasnikov–Plotkin; Z.-W. Sun; Brox and the ℤℚ Diophantine Project; D. Ganz, Hexagon papers (decidability-frontier framework, 2612.00484).
