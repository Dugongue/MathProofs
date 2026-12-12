# Hilbert's tenth problem over every number field: round-eight consequences index

This index follows the [round-seven index](../H10EveryNumberFieldConsequencesRoundSevenIndex/) and the earlier ones. It lists twelve further packages.

All of them rest on (★): ℤ is Diophantine in every number field. This follows from Alpöge et al. (Dec 2026, confirmed) together with Bhargava–Burungale (2612.08971).

Status: written proofs, not independently audited.

Unknown counts over ℚ: 27 unconditionally. The count 22 holds only under the premises of the external 3k+8 selector.

## Atlas updates
Read these together with the updates in the round-five to round-seven indices.

- **BLIN_2(O_{K,S}), S finite:** decidable for every number field K, using ERH (confirmed). BLIN_1 and BLIN_2 are decidable over every such ring, so at least 3 left unknowns are needed for undecidability. NP membership is open.
- **Simultaneous discrete logarithms modulo varying primes with Frobenius conditions:** decidable under ERH, via Ax–Kochen–Ershov at each ℓ.
- **Dimension n_K+1 through genus-one fibres:** this route needs a fibration whose Mordell–Weil groups jump on a non-thin set, plus an everywhere locally soluble fibre at infinity. It does not need infinite Ш. This corrects the round-seven barrier statement. Such a fibration would make K-points on (n_K+1)-folds Σ⁰₁-complete.
- **Genus-one points:**
  - For period prime to [L:K], genus-one points over K are many-one equivalent to genus-one points over L.
  - Two-unknown equations, points on curves and two-unknown systems are many-one equivalent. Together they form the disjunctive closure of genus-one points.
- **Points of bounded degree on curves:** decidable relative to Mordell–Weil generators of the Jacobian. This removes the gonality hypothesis.
- **Density and the Hilbert property on surfaces:** both reduce to point existence, Mordell–Weil data, and five residual classes. These are degree-1 del Pezzo surfaces, conic bundles with ≥ 8 degenerate fibres, degenerate conic bundles over genus one, K3 surfaces, and properly elliptic surfaces.
- **Existential definitions of ℤ:** these need a non-thin witness component that is neither of log general type nor abelian (Lang–Vojta, confirmed).
- **SU(A,τ) to U(A,τ), second kind, v₂(ind A) = v₂(deg A) ≥ 1:** Σ⁰₁-complete. This covers every even-degree division algebra.
- **Sol lattices:** decidable when the equations have at most one variable outside the fibre.
- **Groups with a nilpotent subgroup that is not virtually abelian** (class N_max, solvable word problem): equations are Σ⁰₁-complete. Sol lattices, Bianchi groups and D^× are exactly the residual case.
- **Semilocal rings at odd-type primes:** one 8-unknown formula defines them in every algebraic field.

## Packages

| Area | Package | Headline |
|---|---|---|
| Manin 7.2 | [TwoLeftUnknownBilinearSystemsAreDecidableOverEveryRingOfSIntegersOfEveryNumberField](../TwoLeftUnknownBilinearSystemsAreDecidableOverEveryRingOfSIntegersOfEveryNumberField/) | BLIN_2(O_{K,S}) is decidable for every K and every finite S (ERH, confirmed). |
| Arithmetic | [SimultaneousDiscreteLogarithmsModuloVaryingPrimesAreDecidableOverEveryNumberField](../SimultaneousDiscreteLogarithmsModuloVaryingPrimesAreDecidableOverEveryNumberField/) | Discrete logarithms modulo unknown primes with Frobenius conditions are decidable, with no torsion hypothesis. |
| Infinite fields (partial) | [SemilocalRingsAtOddTypePrimesAreDiophantineByOneFormulaInEveryAlgebraicField](../SemilocalRingsAtOddTypePrimesAreDiophantineByOneFormulaInEveryAlgebraicField/) | One parameter-free formula with 8 unknowns works in every algebraic field. Three barriers to defining ℤ are recorded. |
| Genus one | [GenusOnePoonenFibrationsNeedMordellWeilJumpsOnANonThinSetAndANonzeroShaFibreAtInfinityButNotInfiniteSha](../GenusOnePoonenFibrationsNeedMordellWeilJumpsOnANonThinSetAndANonzeroShaFibreAtInfinityButNotInfiniteSha/) | The exact requirements for the n_K+1 route, with a conditional Σ⁰₁-completeness result. |
| Genus one | [GenusOnePointProblemsOfPeriodPrimeToTheDegreeAreManyOneInvariantUnderFiniteExtensionsOfNumberFields](../GenusOnePointProblemsOfPeriodPrimeToTheDegreeAreManyOneInvariantUnderFiniteExtensionsOfNumberFields/) | Many-one base-change invariance for period prime to the degree. Two coprime extensions decide every genus-one curve. |
| Genus one | [TwoUnknownEquationsAreTheDisjunctiveClosureOfGenusOnePointProblemsUnderManyOneReductionOverEveryNumberField](../TwoUnknownEquationsAreTheDisjunctiveClosureOfGenusOnePointProblemsUnderManyOneReductionOverEveryNumberField/) | D_2 is many-one equivalent to points on curves, and both are the disjunctive closure of genus-one points. |
| Curves | [PointsOfBoundedDegreeOnCurvesAreDecidableRelativeToMordellWeilGroupsOverEveryNumberField](../PointsOfBoundedDegreeOnCurvesAreDecidableRelativeToMordellWeilGroupsOverEveryNumberField/) | Points of degree e or ≤ d on curves are computable from Mordell–Weil generators (effective Faltings with cosets). |
| Density | [ZariskiDensityAndTheHilbertPropertyOnSurfacesOverEveryNumberFieldReduceToFiveResidualClasses](../ZariskiDensityAndTheHilbertPropertyOnSurfacesOverEveryNumberFieldReduceToFiveResidualClasses/) | Density and the Hilbert property on surfaces reduce to five residual classes. |
| Definitions (partial) | [FiniteFoldDefinitionsOfTheIntegersInEveryNumberFieldAvoidLogGeneralTypeAndAreBoundedFoldOnSurfaceWitnesses](../FiniteFoldDefinitionsOfTheIntegersInEveryNumberFieldAvoidLogGeneralTypeAndAreBoundedFoldOnSurfaceWitnesses/) | Witness components of definitions of ℤ are not of log general type and not abelian. Finite-fold definitions are bounded-fold on surfaces. |
| Groups | [UnitaryGroupsOfEveryEvenDegreeDivisionAlgebraWithInvolutionOfTheSecondKindHaveUndecidableExistentialTheoryOverEveryNumberField](../UnitaryGroupsOfEveryEvenDegreeDivisionAlgebraWithInvolutionOfTheSecondKindHaveUndecidableExistentialTheoryOverEveryNumberField/) | Even-degree SU(D,τ) is Σ⁰₁-complete, via the Prasad–Rapinchuk local-global principle. |
| Groups (partial) | [SolLatticeEquationsWithOneVariableOutsideTheFibreAreDecidableOverEveryNumberField](../SolLatticeEquationsWithOneVariableOutsideTheFibreAreDecidableOverEveryNumberField/) | Sol lattice equations with one variable outside the fibre are decidable (Baker–Wüstholz, Yu). |
| Groups | [GroupsWithANonVirtuallyAbelianNilpotentSubgroupHaveUndecidableEquationsAndSolLatticesAndBianchiGroupsAreTheResidualCase](../GroupsWithANonVirtuallyAbelianNilpotentSubgroupHaveUndecidableEquationsAndSolLatticesAndBianchiGroupsAreTheResidualCase/) | Equations are Σ⁰₁-complete for N_max groups with a nilpotent subgroup that is not virtually abelian. This is largely a promotion of Garreta–Miasnikov–Ovchinnikov. |

## Still open
- The genus-one degree g_K itself; a fibration with non-thin Mordell–Weil jumps (giving n_K+1); the reverse transfer g_L ≤_T g_K.
- Hardness of density, weak approximation and the Hilbert property for X(K); Π⁰₂-completeness of "X(K) is infinite"; Manin's asymptotic with the exceptional set removed.
- Odd-degree SL_1(D), D^× and SU(D,τ); algebras with v₂(ind A) < v₂(deg A); Sol lattices with two or more variables outside the fibre; SL_2(O_K); Th(W(K)); equations without inequations.
- ℤ Diophantine in an infinite algebraic field.
- NP membership of BLIN_2.
- Counts below 27; an absolute N; whether τ is bounded.

## Credits
Alpöge et al.; Bhargava–Burungale; Koymans–Pagano; Alpöge–Bhargava–Ho–Shnidman; Prasad–Rapinchuk; Garreta–Miasnikov–Ovchinnikov; Baker–Wüstholz; K. Yu; Ax–Kochen–Ershov; Lenstra; Poonen; Colliot-Thélène; Lipshitz; Shlapentokh; D. Ganz, Hexagon papers.
