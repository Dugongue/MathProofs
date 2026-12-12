# Hilbert's tenth problem over every number field: round-six consequences index

This index continues the [round-five index](../H10EveryNumberFieldConsequencesRoundFiveIndex/) and the earlier ones. It lists twelve further packages.

All of them rest on (★): ℤ is Diophantine in every number field. This follows from Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (2612.08971).

Status: written proofs, not independently audited.

Unknown counts: over ℚ the unconditional count is 27. The figure 22 requires the premises of the external 3k+8 selector.

## Updates to the atlas
These rows change the [H10EveryNumberFieldDecidabilityAtlas](../H10EveryNumberFieldDecidabilityAtlas/), read together with the round-five updates.
- **Soluble fibres of a fibration with all fibres everywhere locally soluble.**
  - Any c.e. set can be realised as the set of soluble fibres, over every K.
  - "Every fibre satisfies the Hasse principle" is Π⁰₂-complete.
  - "Finitely many Hasse failures" is Σ⁰₃-complete.
- **Properties of the soluble-fibre set.**
  - Infinitude, Zariski density, non-thinness, density at one place, and weak approximation are Π⁰₂-complete.
  - Weak weak approximation and positive upper density are Σ⁰₃-complete.
  - A prescribed asymptotic is Π⁰₃-complete.
- **Properties of X(K) itself.**
  - Upper bounds: density, weak approximation and the Hilbert property are in Π⁰₂; weak weak approximation is in Σ⁰₃; Manin's asymptotic is in Π⁰₃ for fixed U and in Σ⁰₄ in general.
  - Hardness is open for all of these.
  - Weak approximation on curves is decidable.
- **Odd-degree points and the index.** Over every K these reduce to H10(ℚ_(2)), and to H10(ℚ_(p)) for points of degree prime to p. Sylow fields are computable and have decidable Root.
  - Torsors, Severi–Brauer varieties and pairs of quadrics satisfy a Springer principle; five quadrics do not.
  - Zero-cycles of degree 1 lie between ⊕_p H10(K_(p)) and ⊕_p H10(ℚ_(p)).
- **Varieties of general type.** The problem reduces computably to lower dimension (effective Bombieri–Lang, confirmed). Surfaces of general type are Turing-equivalent to the genus-one layer. Hard smooth hypersurfaces, if any, are Fano or Calabi–Yau.
- **BLIN_2(O_{K,S}).** Decidable when |Cl| ≤ 2. The unit-orbit branch is open only for |Cl| ≥ 3.
- **Groups.**
  - Skew-hermitian SU(h) of rank ≥ 2, and O⁺(A,σ) of degree 4: Σ⁰₁-complete.
  - Tori and their inversion extensions: decidable. So SO(q) is decidable iff dim q ≤ 2.
- **W(K), K totally imaginary.** The full existential theory, with inequations, is decidable.

## Packages

| Area | Package | Headline |
|---|---|---|
| Geometry | [EveryEnumerableSetIsTheSetOfSolubleFibresOfAnEverywhereLocallySolubleFibrationOverEveryNumberField](../EveryEnumerableSetIsTheSetOfSolubleFibresOfAnEverywhereLocallySolubleFibrationOverEveryNumberField/) | Every c.e. S ⊆ K^k is the soluble-fibre set of a nice X → ℙ^k with all fibres everywhere locally soluble. Hasse-principle statements are complete at levels Π⁰₂ and Σ⁰₃. |
| Geometry | [WeakApproximationAndDensityOfSolubleFibresAreCompleteAtLevelsTwoAndThreeOverEveryNumberField](../WeakApproximationAndDensityOfSolubleFibresAreCompleteAtLevelsTwoAndThreeOverEveryNumberField/) | Density and weak approximation of soluble fibres are Π⁰₂-complete. Weak weak approximation and upper density are Σ⁰₃-complete. Asymptotics are Π⁰₃-complete. |
| Geometry | [WeakApproximationIsDecidableOnCurvesAndDensityHardnessNeedsFibrewiseDenseWitnesses](../WeakApproximationIsDecidableOnCurvesAndDensityHardnessNeedsFibrewiseDenseWitnesses/) | Weak approximation on curves is decidable. The package gives upper bounds for X(K), and shows density is Π⁰₂-complete under hypothesis (FD). |
| Geometry | [RationalPointsOnVarietiesOfGeneralTypeReduceToLowerDimensionOverEveryNumberField](../RationalPointsOnVarietiesOfGeneralTypeReduceToLowerDimensionOverEveryNumberField/) | Effective Bombieri–Lang (confirmed) reduces general type to lower dimension. Points on hereditarily general-type varieties are computable. |
| Geometry | [RationalPointsOnSurfacesOfGeneralTypeAreTuringEquivalentToTheGenusOneLayerOverEveryNumberField](../RationalPointsOnSurfacesOfGeneralTypeAreTuringEquivalentToTheGenusOneLayerOverEveryNumberField/) | Surfaces of general type are Turing-equivalent to the genus-one layer, and so are smooth surfaces in ℙ³ of degree ≥ 5. |
| Points | [SylowFieldsAreComputableWithDecidableRootSetsAndTheirHilbertTenthIsABirationalProblemThatDescendsToTheRationals](../SylowFieldsAreComputableWithDecidableRootSetsAndTheirHilbertTenthIsABirationalProblemThatDescendsToTheRationals/) | K_(p) is computable with decidable Root. H10_K(K_(p)) ≤_m H10(ℚ_(p)), so odd-degree points over every K reduce to H10(ℚ_(2)). |
| Points | [TorsorsSeveriBrauerVarietiesAndPairsOfQuadricsSatisfyASpringerPrincipleOverSylowFieldsButIntersectionsOfFiveQuadricsDoNot](../TorsorsSeveriBrauerVarietiesAndPairsOfQuadricsSatisfyASpringerPrincipleOverSylowFieldsButIntersectionsOfFiveQuadricsDoNot/) | Springer-type transfer. A hard class with this property would make odd-degree points complete; no such class has been found. |
| Points | [ZeroCyclesOfDegreeOneLieAboveEverySylowFieldProblemAndChernNumbersPrimeToPForcePoints](../ZeroCyclesOfDegreeOneLieAboveEverySylowFieldProblemAndChernNumbersPrimeToPForcePoints/) | Z1 ≥_m H10(K_(p)) for every p. The index divides the Chern numbers. On the known hard families, Z1 coincides with the odd-degree problem. |
| Manin 7.2 | [TwoLeftUnknownBilinearSystemsAreDecidableOverEveryRingOfSIntegersOfClassNumberAtMostTwo](../TwoLeftUnknownBilinearSystemsAreDecidableOverEveryRingOfSIntegersOfClassNumberAtMostTwo/) | The unit-orbit branch is decided for class number 2, via Lenstra's Artin theorem plus ERH (confirmed). The ℓ-adic exponent bound cites standard Kummer facts. |
| Groups | [SkewHermitianQuaternionicUnitaryGroupsHaveUndecidableExistentialTheoryOverEveryNumberField](../SkewHermitianQuaternionicUnitaryGroupsHaveUndecidableExistentialTheoryOverEveryNumberField/) | SU(h) for skew-hermitian h of rank ≥ 2 is Σ⁰₁-complete; rank 1 is decidable. |
| Groups | [TorusGroupsAndTheirInversionExtensionsHaveDecidableExistentialTheoryOverEveryNumberField](../TorusGroupsAndTheirInversionExtensionsHaveDecidableExistentialTheoryOverEveryNumberField/) | ∃Th(T(K)) is decidable for every torus, and also for O(2). |
| Rings | [WittRingsOfTotallyImaginaryNumberFieldsHaveDecidableExistentialTheoryWithInequations](../WittRingsOfTotallyImaginaryNumberFieldsHaveDecidableExistentialTheoryWithInequations/) | The full existential theory of W(K) is decidable for K totally imaginary, and only for those K. |

## Still open
- **Rational points X(K):** hardness for density, weak approximation, weak weak approximation and the Hilbert property; hypothesis (FD); Π⁰₂-completeness of "X(K) is infinite"; Manin's asymptotic on any natural class.
- **Points of restricted degree:** H10(ℚ_(p)), which covers odd-degree points over ℚ; zero-cycles of degree 1; the Springer principle for three or four quadrics.
- **Dimension and integers:** dimension n_K+1, which needs Ш or Selmer control; ℤ Diophantine in an infinite algebraic field; whether τ is bounded.
- **Bilinear systems:** BLIN_2 for |Cl| ≥ 3.
- **Groups:**
  - Sol lattices;
  - full Bianchi groups;
  - SL_1(D) of odd degree;
  - SU(D,τ);
  - Th(W(K)).

## Credits
Alpöge et al.; Bhargava–Burungale; Poonen; Colliot-Thélène; Loughran–Smeets; Lenstra; Brumer; Clark; Springer; Prasad–Rapinchuk; Dahmani; Fehm; D. Ganz, Hexagon papers.
