# Announced abc × the Manin / decidability project: index and dependency web

Status: written proof, not independently audited; conditional results depend on statements announced without proof.

On 7 December 2026 L. Alpöge and a coauthor released Lean statements, every one ending in `sorry`, of abc over Q and
over number fields with explicit constants, effective Mordell / Siegel / Roth / subspace, Lang–Vojta,
Zilber–Pink, ERH and more. This package indexes every package in this repository that combines those statements with
the project on Hilbert's tenth problem over function rings, product systems and fields. It also records three things:
- which results genuinely depend on abc, and which on other announced statements;
- one reduction that moves a whole block of results onto abc alone;
- the walls where abc stops.

Full text: [Proof.md](Proof.md).

## Results of this package

| # | Statement | Status |
|---|---|---|
| Thm 1 | Rational points on genus ≥ 2 curves over Q are computable conditional on AbcInequalityRationals alone, and over every number field, uniformly, conditional on AbcInequalityFields alone. Hence the decidability content of the announced EffectiveMordell `Plane` / `PlaneGenus`, MordellPlaneCurves and EffectiveMordellSharp `Siegel` follows from the announced abc. Explicit choice: ε = 1/(n+1) with n = ⌈D/(2g−2)⌉ for a Belyi map of degree D | KNOWN-IMPLICATION (Elkies; Surroca), checked against the exact Lean constants |
| Cor 1.1 | Conditional on AbcInequalityRationals alone: D_2(Z) and D_2(N) are decidable, so 3 ≤ ν(Z) ≤ 11 and 3 ≤ ν(N) ≤ 9; and D_2(Q) ≡_T RANK(Q). Over K and O_{K,S} the same holds, uniformly, conditional on AbcInequalityFields | CONDITIONAL (abc only); the ≥_T direction is unconditional |
| Thm 2 | Eight results stated conditional on `Plane` or `Siegel` become conditional on abc alone, plus the other hypotheses they list: two unknowns; counts on curve fibres; K[z] with curve fibres; Pell tori of fibre dimension 2; two Pell tori with a jet link; the BLIN_3 curve oracle; orbifold-GT surfaces with no `Plane`; BLIN_3 reduction | PROVED (reduction), from the packages' statement tables |
| Web | Tiers: abc → known consequences (effective Mordell, Siegel, Roth, orbifold Mordell, Erdős–Woods, powerful values, Pasten–Vidaux input) → announced statements not derivable from abc (Lang–Vojta, subspace dim ≥ 3, Skolem, four-term, Zilber–Pink, torsion, ERH, uniform counts) → external (RANK, Bhargava–Burungale, Mazur–Rubin). Each package is classified | survey |
| Walls | Wall 1: ranks (D_2(K) ≡_T RANK(K) exactly); Wall 2: Campana-special / log Calabi–Yau (all H_3 strata, sums of three cubes, powerful type (2,2); ν(Z) ≥ 4 iff log-special A³ surfaces decidable); Wall 3: Q^ab (infinite rank, no Northcott, discriminant term unavoidable); Wall 4: degree ≥ 3 fields without a rank-stable Weil restriction; Wall 5: finite-fold definitions (Inf(Q), Inf(O_K) levels) | KNOWN / cited from the indexed packages; Wall 2's "abc reaches varieties only through orbifold curves" is a statement about available mechanisms |
| Table | Consequences for each object of the Manin project (Proof.md §6) | survey |

Known versus new:
- **Known.** Theorem 1 is classical: Elkies 1991; Surroca 2004 and 2007.
- **New.** The exact-constant bookkeeping, the observation that over Q, Z and N abc over Q alone suffices, and the
  propagation in Theorem 2.

**Weakest step.** In Theorem 2: the check that each listed package uses the announced curve statement only through
computability of points, which was done from statement tables and proof outlines. In Theorem 1: the effective
height-comparison constants on the curve.

## Index of crossover packages

Classes:
- **A**: abc essential, abc alone suffices (after Theorem 2);
- **B**: abc + Bhargava–Burungale;
- **C**: abc + a Lang–Vojta statement;
- **D**: unconditional result about the abc mechanism;
- **E**: no abc input.

| Package | Commit | Headline | Class |
|---|---|---|---|
| TwoUnknownEquationsAndMordellWeilRanks | b9311ad | RANK(K) ≤_T D_2(K) unconditional; D_2(K) ≡_T RANK(K); D_2(Z), D_2(N) decidable | A (+RANK over fields) |
| SolutionCountLadderOnCurveFibres | b0f553c | finite-fold Π₁-complete on curve families (uncond.); counts computable | A |
| PolynomialRingsOverNumberFieldsCurveFibres | 68dc63d | H10 over K[z], curve fibres ≡_T RANK(K) | A (+RANK) |
| PellToriFibreDimensionTwoDecidable | de481f1 | fibre-dimension-2 Pell-torus systems decidable | A |
| EffectiveOrbifoldMordellAndNonSpecialSurfaces | 7a1145e | effective orbifold Mordell; non-special affine surfaces decidable; undecided ones Campana-special | A |
| PowerfulPolynomialValuesDecidabilityBoundary | f317831 | m-full values: all root types decided except Euclidean (2,2) | A |
| SuccessorCoprimalityAndSquaresUnderAnnouncedBounds | 7ac8a58 | explicit Erdős–Woods window (abc); Büchi over Q (Vojta) | A / E |
| BilinearThreeLeftUnknownsUnderAnnouncedHeights | f707483 | CURVE ≤_T RANK(Q); LOGRAT κ̄ = 2 ≤_T CURVE; H_3 untouched | A / C |
| SpecialStrataOfThreeProductAndBilinearSystems | 66bfeca | BLIN_3 ≤_T LOGRAT_special ⊕ RANK; H_3 strata log CY | C |
| PellFamiliesOverPolynomialRingsEffectiveUnlikelyIntersections | 8e0dbba | Masser–Zannier case (a) computable (ZP + Torsion); Prop 5 (abc) | E / A |
| HilbertTenthQuadraticFieldsUnderAnnouncedAbc | 17147ed | Z Diophantine in every quadratic field | B |
| MultiquadraticFieldsHilbertTenthUnderAnnouncedAbc | a87f7a9 | Z Diophantine in every multiquadratic field | B |
| UniformDefinitionsOfIntegersAndInfiniteAlgebraicFields | 48a13d8 | no uniform Diophantine definition of Z; Q^ab out of reach | D |
| PointsOffSpecialSubvarietiesDecidable | 57ba08d | points off special subvarieties decidable (Lang–Vojta heights) | E |
| ThreeUnknownEquationsDecidableOutsideDegreeThree | 82660e2 | three unknowns decidable iff degree ≠ 3 (smooth closure) | E |
| BuchiProblemUniformOverNumberFields | a2ae318 | Büchi bound uniform over number fields of bounded degree | E |
| AnnouncedSkolemAndPositivityStatementsConsistency | 54975ad | announced Skolem / positivity bounds consistent; 7 = ⌈2π⌉ | E |
| FixedBaseExponentialEquationsAndPellToriDecidability | 328d7eb | linear-exponent fixed-base equations = cosets; quadratic exponents undecidable | E |
| DivisibilityBetweenRecurrenceTermsUnderAnnouncedSubspace | 0e5ab03 | divisibility of recurrence terms: finite parts computable; residue uniform Skolem mod u_m | E |
| VariableExponentFourTermEquationsUnderAnnouncedBound | a0e6b46 | four-term equations with variable exponent decidable | E |
| BinaryPolynomialValueSetsAndTheLewPoonenQuestion | ef34304 | Lew–Poonen question negative in all degrees | E |
| EffectiveMordellLangForFinitelyGeneratedGroups | 8471e1a | Γ ∩ X computable in abelian varieties | E |
| ProductPellArtinHypothesisUnderAnnouncedERH | 1451013 | Artin-type (H) from ERH; non-Lucas product × Pell decidable | E |
| ProductPellArtinHypothesisFromAnnouncedERH | e55999c, 89bc781 | same, with exact density; independent derivation | E |
| PellFamiliesWithJetConditions | 6f6f649 | Masser–Zannier case (c) with jets decidable unconditionally | E |
| AnnouncedZilberPinkForTori | 823bc41 | Lean Zilber–Pink datum on tori verified; explicit count | E |
| UniformityStatementsFunctionFieldsAndInfiniteExtensions | fdf4cc5 | uniform Mordell over function fields; torsion over K·Q^CM gives no H10 consequence | E |
| AnnouncedHeightLowerBoundsTorsionAndRanks | 968f0d5 | HeightGap ⇒ uniform torsion; no announced statement computes ranks | E |

Later packages of the continuing abc-centred series are listed under "Addenda" when present.

## Open questions

1. Does abc over Q alone, rather than abc over K, give any of the class-B field results?
2. Is the class of surfaces decided by abc alone recursively recognisable from equations?
3. Is there an abc-only route, with no Lang–Vojta, to any κ̄ = 2 stratum of the project?

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (AbcInequalityRationals,
AbcInequalityFields, AbcInequalityRelative, EffectiveMordell, EffectiveMordellSharp, MordellPlaneCurves and the
other files named in the index). N. Elkies; A. Surroca; G. V. Belyi; A. Baker; J. Coates; E. Bombieri;
M. van Frankenhuysen; A. Smeets; F. Campana; M. Langevin; A. Granville; H. Pasten and X. Vidaux; M. Bhargava and
A. Burungale; B. Mazur and K. Rubin; Z.-W. Sun; Yu. Matiyasevich. Underlying project packages:
HilbertTenthFunctionRingsAndProductSystemsIndex and the packages it lists.
