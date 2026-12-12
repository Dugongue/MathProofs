# Hilbert's tenth problem over every number field: round-seven consequences index

This index continues the [round-six index](../H10EveryNumberFieldConsequencesRoundSixIndex/) and the earlier ones. It lists twelve further packages, among them a ranked list of the open problems.

All of them rest on (★): ℤ is Diophantine in every number field. This follows from Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (2612.08971).

Status: written proofs, not independently audited.

Unknown counts over ℚ are 27 unconditionally. A count of 22 needs the premises of the external 3k+8 selector.

## Atlas updates
These are read together with the round-five and round-six updates.

**The genus-one layer.** Over every K, the following are Turing-equivalent and form a single c.e. degree g_K:
- ranks and Mordell–Weil groups of elliptic curves;
- genus-one points and points on curves;
- HTP_2;
- BLIN_3;
- surfaces of general type.

The degree satisfies g_ℚ ≤ g_K ≤ g_L ≤ RANK_AV(ℚ) for K ⊆ L. It is computable except on the curves whose Ш is infinite at every prime. So hardness of this layer requires constructing such curves. None of the 41 statements bounds Ш.

**Odd-degree points and zero-cycles.**
- g_K and abelian-variety ranks over every K reduce to H10(ℚ_(p)) for every p.
- So deciding odd-degree points over ℚ would compute Mordell–Weil groups over every number field.
- Z1 ≡_tt ⊕_ℓ H10(K_(ℓ)), and Z1 is at least as hard as g_K.

**The Springer principle** holds for intersections of r quadrics iff r ≤ 2. It fails for smooth intersections of three or more quadrics over every K.

**Odd-degree points on curves.** For p odd or genus odd, a curve has a point of degree prime to p iff p does not divide the period of Pic¹. Points of degree < gonality/2 are computable (effective Faltings, confirmed).

**Point counting on smooth projective rational varieties.** Over every K the following are Σ⁰₁- or Π⁰₁-hard, some of them complete:
- the growth exponent;
- whether the leading constant is positive;
- whether the full count equals the count off the exceptional divisor;
- whether the geometric exceptional set has K-points.

Over ℚ this holds in dimension 59. On this class density, weak approximation and the Hilbert property all hold, so counting is decoupled from them.

**Infinitude of points on projective hypersurfaces** is many-one equivalent to the affine problem.

**Density and weak approximation** are birational invariants. For fibrations they reduce to the set of soluble fibres. That set is decidable for quadric, Severi–Brauer, Châtelet and torus-torsor fibres.

**BLIN_2 on the unit-orbit branch** is decidable for every class group when the target groups are torsion-free (ERH, confirmed).

**SU(D,τ) and U(D,τ)** are Σ⁰₁-complete when deg D is even and D has a τ-stable maximal subfield with Galois fixed field.

**Infinite fields.** ℤ is Diophantine in an algebraic field L iff ℚ is iff some number field is.

## Packages

| Area | Package | Headline |
|---|---|---|
| Genus one | [TheGenusOneLayerIsOneTuringDegreePerNumberFieldAndGrowsWithTheField](../TheGenusOneLayerIsOneTuringDegreePerNumberFieldAndGrowsWithTheField/) | There is one degree g_K per field, monotone in K. In particular d(ℚ) = 1 ⇒ d(K) = 1. |
| Genus one | [TheGenusOneLayerIsDecidableOverANumberFieldUnlessInfinitelyManyCurvesHaveInfiniteShaAtEveryPrime](../TheGenusOneLayerIsDecidableOverANumberFieldUnlessInfinitelyManyCurvesHaveInfiniteShaAtEveryPrime/) | One uniform algorithm works outside the set of curves with Ш infinite at every prime. Hardness requires infinitely many such curves. |
| Genus one | [ClassGroupTorsionBoundsMakeEllipticRanksLittleOOfTheLogDiscriminantOverEveryNumberFieldButNoConfirmedStatementBoundsSha](../ClassGroupTorsionBoundsMakeEllipticRanksLittleOOfTheLogDiscriminantOverEveryNumberFieldButNoConfirmedStatementBoundsSha/) | Rank ≤ η log N(Δ) + O(log|D_K|). None of the 41 statements touches Ш, L-functions or BSD. |
| Odd degree | [OddDegreePointsOverTheRationalsComputeMordellWeilRanksOfAbelianVarietiesOverEveryNumberField](../OddDegreePointsOverTheRationalsComputeMordellWeilRanksOfAbelianVarietiesOverEveryNumberField/) | First lower bound for H10(ℚ_(p)): abelian-variety ranks over every K reduce to it. All proposed Springer candidates are ruled out. |
| Odd degree | [SpringerPrincipleFailsForSmoothCompleteIntersectionsOfThreeOrMoreQuadricsOverEveryNumberField](../SpringerPrincipleFailsForSmoothCompleteIntersectionsOfThreeOrMoreQuadricsOverEveryNumberField/) | A smooth intersection of r ≥ 3 quadrics with a degree-3 point and no K_v-point. Springer holds iff r ≤ 2. |
| Odd degree | [OddDegreePointsOnCurvesOfOddGenusAreThePeriodOfThePicardTorsorAndBoundedDegreePointsAreComputableBelowHalfTheGonality](../OddDegreePointsOnCurvesOfOddGenusAreThePeriodOfThePicardTorsorAndBoundedDegreePointsAreComputableBelowHalfTheGonality/) | Period criterion for odd-degree points. Low-degree points are computable. Odd genus ≥ 5 is at least as hard as elliptic ranks. |
| Counting | [RationalPointCountsOnSmoothProjectiveRationalVarietiesHaveUndecidableGrowthExponentsOverEveryNumberField](../RationalPointCountsOnSmoothProjectiveRationalVarietiesHaveUndecidableGrowthExponentsOverEveryNumberField/) | Blowing up the Hilbert's tenth encoding gives undecidable growth exponents, leading constants and exceptional-set behaviour on smooth projective rational varieties. |
| Points | [InfinitelyManyRationalPointsOnProjectiveHypersurfacesIsEquivalentToTheAffineProblemOverEveryNumberField](../InfinitelyManyRationalPointsOnProjectiveHypersurfacesIsEquivalentToTheAffineProblemOverEveryNumberField/) | Infinitude, finiteness and exact counts on projective hypersurfaces are ≡_m the affine problems. |
| Density (partial) | [DensityHardnessViaFibrationsReducesToSolubleFibreSetsAndIsBlockedOverRationalBasesWithRationallyConnectedFibres](../DensityHardnessViaFibrationsReducesToSolubleFibreSetsAndIsBlockedOverRationalBasesWithRationallyConnectedFibres/) | The fibration route to density hardness reduces to soluble-fibre sets. It is blocked for rationally connected fibres over rational bases, conditional on the standard conjectures. |
| Manin 7.2 (partial) | [TwoLeftUnknownBilinearSystemsAreDecidableOverEveryRingOfSIntegersWhenTheUnitOrbitTargetsAreTorsionFree](../TwoLeftUnknownBilinearSystemsAreDecidableOverEveryRingOfSIntegersWhenTheUnitOrbitTargetsAreTorsionFree/) | The unit-orbit branch is decidable for every class group when the target groups are torsion-free. |
| Groups (partial) | [UnitaryGroupsOfEvenDegreeDivisionAlgebrasWithAStableGaloisMaximalSubfieldHaveUndecidableExistentialTheoryOverEveryNumberField](../UnitaryGroupsOfEvenDegreeDivisionAlgebrasWithAStableGaloisMaximalSubfieldHaveUndecidableExistentialTheoryOverEveryNumberField/) | SU(D,τ) for even degree with a stable Galois maximal subfield, including all cyclic unitary algebras. |
| Synthesis | [H10EveryNumberFieldOpenProblemsAfterSevenRounds](../H10EveryNumberFieldOpenProblemsAfterSevenRounds/) | 15 open items ranked, each with its barrier and the input that removes it. Its X(K) rows predate the counting and density packages above. |

## Main barriers after seven rounds
- **Ш.** Hardness or decidability of the whole genus-one layer g_K, of dimension n_K+1, and of odd-degree points beyond the reduction above needs control of Ш, which none of the confirmed statements gives.
- **Density, weak approximation and the Hilbert property for X(K).** No reduction escapes the witnesses lying in a proper closed subset. The fibration route is blocked under standard conjectures.
- **Infinite algebraic fields.** We need a tower-uniform existential definition of O_F in F.
- **Groups.** Sol lattices, full Bianchi groups, odd-degree SL_1(D), and general SU(D,τ).
- **Counts.** Below 27 over ℚ; an absolute N.

## Credits
Alpöge et al.; Bhargava–Burungale; Poonen; Colliot-Thélène; Harpaz–Wittenberg; Lenstra; Kato; Gross–Zagier–Kolyvagin; Zhang; Mazur–Rubin–Shlapentokh; Prasad–Rapinchuk; Bayer-Fluckiger–Lee–Parimala; Sansuc; Borovoi; Brumer; Clark; D. Ganz, Hexagon papers.
