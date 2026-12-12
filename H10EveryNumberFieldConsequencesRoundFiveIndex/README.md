# Hilbert's tenth problem over every number field: round-five consequences index

This index continues the [round-four index](../H10EveryNumberFieldConsequencesRoundFourIndex/) and the earlier indices. It lists twelve further packages, including a decidability atlas and a consistency audit. All of them rest on (★): ℤ is Diophantine in every number field. This follows from Alpöge et al. (Dec 2026, confirmed) together with Bhargava–Burungale (2612.08971).

Status: written proofs, not independently audited.

**Counting convention.** Over ℚ the unconditional count is 27. Figures built on 22 need the premises of the external 3k+8 selector. The ℚ dimensions below use 27.

## Updates to the atlas
[H10EveryNumberFieldDecidabilityAtlas](../H10EveryNumberFieldDecidabilityAtlas/) was written before the rest of this round finished. This round changes the following rows:
- **Brauer–Manin sufficiency** (smooth projective): many-one Σ⁰₁-complete from dimension **n_K+2** (ℚ: 29). Previously n_K+3.
- **SO(q)(K), existential theory:** Σ⁰₁-complete for **every** nondegenerate q with dim q ≥ 3. Previously dim 4 with non-square discriminant was open.
- **SL_1(D), D^× with deg D even; U(h) and SU(h) for anisotropic hermitian forms of dimension ≥ 2; quaternionic unitary groups:** Σ⁰₁-complete.
- **D(W(K)) for totally imaginary K:** decidable. D(W(K)) is undecidable exactly when K has a real place.
- **Closed points of prime degree** (and any degree set S in which some degree has no proper multiple in S): Σ⁰₁-complete. Square, composite and ≥ 2: decidable.
- **Points of degree prime to p, and the index:** equivalent to H10 over the large Sylow field K_(p). Defining ℤ there is impossible.
- **"X contains a K-unirational k-fold":** Σ⁰₁-complete. **"X(K) infinite" and polynomial growth of points of bounded height:** Σ⁰₁-hard.
- **Unknown count for ℤ in K:** linear in the degree, under the two uniformity hypotheses. Previously quadratic.

## Packages

| Area | Package | Headline |
|---|---|---|
| Geometry | [BrauerManinSufficiencyIsManyOneCompleteInDimensionTwoAboveTheUnknownCount](../BrauerManinSufficiencyIsManyOneCompleteInDimensionTwoAboveTheUnknownCount/) | Brauer–Manin sufficiency is many-one Σ⁰₁-complete for smooth projective d-folds, d ≥ n_K+2. Hasse failures with nonempty Brauer–Manin set form a Π⁰₁-complete set. |
| Geometry (negative) | [GenusZeroFibrationsCannotReplacePoonensChateletBundleOverAnyNumberField](../GenusZeroFibrationsCannotReplacePoonensChateletBundleOverAnyNumberField/) | Dimension n_K+1 cannot be reached with genus-0 fibres. Genus-1 fibres would need control of Ш and of rank. |
| Geometry | [ContainingAUnirationalSurfaceAndHavingInfinitelyManyRationalPointsAreUndecidableForSmoothProjectiveVarietiesOverEveryNumberField](../ContainingAUnirationalSurfaceAndHavingInfinitelyManyRationalPointsAreUndecidableForSmoothProjectiveVarietiesOverEveryNumberField/) | Containing a unirational k-fold is Σ⁰₁-complete. Infinitude of X(K) is Σ⁰₁-hard, and so is point-count growth. Zariski density and weak approximation cannot be reached by this reduction. |
| Groups | [RotationGroupsOfEveryQuadraticFormOfDimensionAtLeastThreeHaveUndecidableExistentialTheoryOverEveryNumberField](../RotationGroupsOfEveryQuadraticFormOfDimensionAtLeastThreeHaveUndecidableExistentialTheoryOverEveryNumberField/) | SO(q)(K) is Σ⁰₁-complete for every q with dim q ≥ 3. The dimension-4 non-square case runs through H10(K(√disc q)). |
| Groups | [AnisotropicUnitaryGroupsAndNormOneGroupsOfEvenDegreeDivisionAlgebrasHaveUndecidableExistentialTheoryOverEveryNumberField](../AnisotropicUnitaryGroupsAndNormOneGroupsOfEvenDegreeDivisionAlgebrasHaveUndecidableExistentialTheoryOverEveryNumberField/) | A quaternion sandwich lemma gives SL_1(D) and D^× for even deg D, anisotropic U(h) and SU(h), and type C. |
| Rings | [WittRingsOfTotallyImaginaryNumberFieldsHaveDecidableDiophantineProblem](../WittRingsOfTotallyImaginaryNumberFieldsHaveDecidableDiophantineProblem/) | D(W(K)) is decidable for totally imaginary K. Hilbert reciprocity acts as a linear constraint, and Chebotarev and a pumping lemma finish the argument. |
| Points | [PointsOfPrimeDegreeAreUndecidableAndDivisibilityCofinalDegreeSetsAreDecidable](../PointsOfPrimeDegreeAreUndecidableAndDivisibilityCofinalDegreeSetsAreDecidable/) | Degree-set dichotomy. Prime degree is Σ⁰₁-complete; divisibility-cofinal sets are decidable. Odd degree is open. |
| Points | [PointsOfDegreePrimeToPAreHilbertTenthOverALargeSylowFieldAndDetermineTheIndex](../PointsOfDegreePrimeToPAreHilbertTenthOverALargeSylowFieldAndDetermineTheIndex/) | Points of degree prime to p are H10(K_(p)), and the index is the join of these over p. K_(p) has no local-global principle (Ш examples). |
| Manin 7.2 (partial) | [TheUnitOrbitBranchOfTwoLeftUnknownBilinearSystemsHasAKummerObstructionBeyondTheNormClassTest](../TheUnitOrbitBranchOfTwoLeftUnknownBilinearSystemsHasAKummerObstructionBeyondTheNormClassTest/) | A new sufficient Kummer test. The earlier norm-class test is incomplete (abstract instance over ℚ(√−5)). For class number 2 the branch is equivalent to an Artin question. |
| Counts | [LinearlyManyIntegralityTestsSufficeInEveryNumberFieldSoUnknownCountsAreLinearInTheDegree](../LinearlyManyIntegralityTestsSufficeInEveryNumberFieldSoUnknownCountsAreLinearInTheDegree/) | τ(F) ≤ 2n − 1. Unknown counts are linear in the degree, and HTP_{Cd}(K) is complete under the uniformity hypotheses. |
| Audit | [ConsistencyAuditOfTheNumberFieldHilbertTenthPackagesAndTheUnconditionalRationalCounts](../ConsistencyAuditOfTheNumberFieldHilbertTenthPackagesAndTheUnconditionalRationalCounts/) | No problem is labelled both decidable and hard. Four 22-based counts are corrected to unconditional values (ν(ℚ) ≤ 27, BLIN complete for r ≥ 28, d(ℚ) ≤ 26). |
| Atlas | [H10EveryNumberFieldDecidabilityAtlas](../H10EveryNumberFieldDecidabilityAtlas/) | A 69-row table of every problem from rounds 1–4, with its status over every number field. Use it together with the updates above. |

## Still open
- Smooth hypersurfaces and complete intersections; dimension n_K+1.
- Zariski density, weak approximation, the index, and odd-degree points (that is, H10 over Sylow fields).
- Whether "Manin's asymptotic holds" is undecidable.
- Sol lattices; full Bianchi groups.
- SL_1(D) for odd degree; SU(D,τ); skew-hermitian type D; equations without inequations.
- Full first-order theory of W(K).
- ℤ Diophantine in an infinite algebraic field.
- The unit-orbit branch (Artin-type).
- Whether τ is bounded; an absolute N; a count below 27.

## Credits
Alpöge et al.; Bhargava–Burungale; Poonen; Colliot-Thélène–Sansuc–Swinnerton-Dyer; Fehm; Mazur–Rubin; Hilbert, Chebotarev; Selmer, Lind–Reichardt, Clark; Brox and the ℤℚ Diophantine Project; D. Ganz, Hexagon papers.
