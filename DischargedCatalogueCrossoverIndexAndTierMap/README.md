# Discharged-catalogue crossover: index and updated tier map

**Status: written proof, not independently audited; uses statements announced without public proof and conditional literature discharged by them.**

The package ConditionalLiteratureDischargedByAnnouncedStatements lists 286 theorems that become proved given the statements announced by L. Alpöge and coauthor (December 2026, alpo.ge/statements_only.tar.gz; full proofs not yet public). This index collects the packages that cross those theorems with this repository's work on Hilbert's tenth problem, decidability and complexity. It then records which entries of the repository's tier tables change status. Status labels: PROVED / KNOWN / KNOWN-IMPLICATION / CONDITIONAL / OPEN / KILLED. "Conditional" always means conditional on the announced statements or on catalogue entries discharged by them.

## 1. Packages of this crossover

| Package | Result |
|---|---|
| [TwoLeftUnknownBilinearSystemsAreNPComplete](../TwoLeftUnknownBilinearSystemsAreNPComplete/) | BLIN_2 is in NP, hence NP-complete under deterministic reductions (cond. EffectiveMordell); cubic Thue branch via the Hessian syzygy; Pell branch with congruences and primitivity in NP unconditionally. Corrected: the NP-membership row for product systems covers H_n for n ≤ 2 and the free stratum of H_3 only |
| [ExistenceOfEllipticCurvesWithGivenConductorIsInNP](../ExistenceOfEllipticCurvesWithGivenConductorIsInNP/) | "Is there an elliptic curve over Q of conductor N?" is in NP (cond. Szpiro over Q); the discriminant version via EffectiveMordell; counting in #P with N^ε bound |
| [NormEquationsInImaginaryQuadraticOrdersAreNPHard](../NormEquationsInImaginaryQuadraticOrdersAreNPHard/) | x² + 4^k y² = a is NP-complete under Las Vegas reductions (cond. ERH), via subset sums in the cyclic class group of Z[2^k i]; fixed order in P^FACT |
| [ExtendingRationalDiophantineTuplesDecisionThreshold](../ExtendingRationalDiophantineTuplesDecisionThreshold/) | extending k rationals to a rational D(q)-tuple: k ≤ 2 Hasse–Minkowski; k = 3, q = 1 equivalent to rank positivity on explicit curve families (unconditional); k ≥ 4 decidable and in NP (cond. EffectiveMordell) |
| [PolynomialFactorialEquationsInPolynomialTime](../PolynomialFactorialEquationsInPolynomialTime/) | P(x) = M·n! and n! + A = y^m have explicit bounds and are in P for fixed degree (cond. abc over Q) |
| [SquarefreeValuesOfPolynomialsDecisionProblem](../SquarefreeValuesOfPolynomialsDecisionProblem/) | squarefree values of squarefree polynomials: local conditions plus one content test (cond. abc via Granville and Poonen); one variable decidable, NP ∩ coNP; with a repeated factor, undecidable in 11 unknowns unconditionally |
| [PseudoExponentiationTheoryIsTrueArithmeticUnderAnnouncedZilberPink](../PseudoExponentiationTheoryIsTrueArithmeticUnderAnnouncedZilberPink/) | the full theory of Zilber's pseudo-exponential field is Turing equivalent to true arithmetic (announced CIT plus Kirby–Zilber); its existential theory is Σ₁-hard and in Σ₂ |
| [IsogenyOrbitPredicatesOnTheComplexFieldDecidableUnderAnnouncedZilberPink](../IsogenyOrbitPredicatesOnTheComplexFieldDecidableUnderAnnouncedZilberPink/) | Th(C, +, ·, Isog_a) is decidable for algebraic a (a case left open by Scanlon), cond. on the announced Zilber–Pink heights |
| [RationalDistanceProblemsAndCuboidsModuloRanks](../RationalDistanceProblemsAndCuboidsModuloRanks/) | points at rational distance from r given points: non-empty implies dense for r ≤ 3; for every r ≥ 4 distinct centres the surface is of general type (proved) and the problem is decided relative to Mordell–Weil ranks (cond.); integral version decided outright for every r ≥ 3 (log general type proved; decision cond.); the unit-square and perfect-cuboid problems become one finite search plus finitely many Mordell–Weil questions |

Earlier crossovers of the raw announced statements are indexed in [AnnouncedAbcCrossoverIndexAndDependencyWeb](../AnnouncedAbcCrossoverIndexAndDependencyWeb/), [EffectiveMordellAndTheManinProjectIndex](../EffectiveMordellAndTheManinProjectIndex/), [VojtaBombieriLangManinIndex](../VojtaBombieriLangManinIndex/) and [AnnouncedArithmeticStatementsRecombinationIndex](../AnnouncedArithmeticStatementsRecombinationIndex/).

## 2. Strongest statements

1. BLIN_2 is NP-complete under deterministic many-one reductions (cond. EffectiveMordell).
2. Integral points at integral distance from three or more distinct points are computable and not Zariski dense (cond. logarithmic height inequality). Corvaja–Turchet–Zannier record this as predicted by Vojta's conjecture and not known. Log general type for r ≥ 3, and general type for r ≥ 4 without any general-position hypothesis, are proved unconditionally.
3. Th(C, +, ·, Isog_a) is decidable for algebraic a (cond. Zilber–Pink heights).
4. Th(B_exp) ≡_T 0^(ω) (cond. CIT).

## 3. Tier map: what changes

The tables are those of the repository packages TiersOfUndecidability, FineGrainedUndecidabilityICollapseTheorem, FineGrainedUndecidabilityIIGenuinePartitions, LogicalFormOfDecidabilityQuestions, SolutionCountLevelsUnderSingleFoldRepresentations, HilbertTenthOverFieldsLaws and UndecidabilityThresholdsOfFragmentFamilies. Each changed entry has a one-line justification; the full arguments are in the packages cited.

| Entry | Before | After | Why |
|---|---|---|---|
| Myhill collapse of the Σ₁-complete stock (Z, O_K, Q, Z[S⁻¹], C[z], H_n, …) | collapse; Q rows conditional on BB, H_n on Sun | unchanged | no catalogue entry touches the upper-bound side of these reductions |
| Fragment dichotomy over Z, two unknowns (all degrees) | decidable for degree ≤ 3 and special classes | decidable for all degrees (CONDITIONAL, effective Siegel); every two-unknown fragment is decidable, so the dichotomy holds in the two-unknown column | catalogue III.47; TwoUnknownEquationsAndMordellWeilRanks |
| Fragment dichotomy, three unknowns | OPEN | still OPEN; decidable on log-general-type strata (CONDITIONAL); the residue is log-special surfaces (sums of three cubes, Markoff type, product × Pell with constants) | ThreeUnknownEquationsDecidableOutsideDegreeThree |
| Threshold ν(Z) (least undecidable number of unknowns) | 2 ≤ ν ≤ 11 | 3 ≤ ν ≤ 11 (CONDITIONAL lower bound); raising it to 4 is equivalent to deciding integral points on log-special surfaces in A³ | as above |
| Least undecidable number of products m* in H_n | 3 ≤ m* ≤ 99 | unchanged | the catalogue only gives decidability, and H_3's open strata are log-special |
| "Plane-curve integer points decidable" (a Σ₃ sentence in the logical-form table) | OPEN | TRUE (CONDITIONAL) | effective Siegel |
| RH as a Π₁ sentence in the logical-form table | OPEN | TRUE (CONDITIONAL): the Davis–Matiyasevich–Robinson polynomial for RH is an explicit no-instance of H10(Z) | ExtendedRiemannHypothesis at F = Q |
| Counting ladder over Z ("exactly k" d.c.e., Inf Π₂, finite-fold Π₃) | needs finite-fold / single-fold representations | unchanged in general; collapses (decidable, or decidable relative to RANK over Q) on curve fibres, on general-type surface families and on log-general-type integral families | SolutionCountLadderOnCurveFibres; PointsOffSpecialSubvarietiesDecidable; RationalDistanceProblemsAndCuboidsModuloRanks |
| Exact density thresholds for natural families | not recorded | rational distance: dense for r ≤ 3 when non-empty, never dense for r ≥ 4 (CONDITIONAL); integral distance: log Calabi–Yau at r = 2, log general type from r = 3 (PROVED), not dense from r = 3 (CONDITIONAL) | RationalDistanceProblemsAndCuboidsModuloRanks |
| Two unknowns over Q, curves over K[z] | ≡_T RANK conditionally | unchanged: no catalogue entry computes Mordell–Weil ranks; Sha and BSD are outside the announcement | catalogue near-miss list |
| H10 over number fields as fields | Q under BB; quadratic, multiquadratic, prime-degree fields cond. abc_K + BB | unchanged by this round | MultiquadraticFieldsHilbertTenthUnderAnnouncedAbc, PrimeDegreeFieldsAndTheReachOfRankStability |
| H10 over Q^ab and Q^tr(i) | Q^ab OPEN | unchanged: uniform torsion over K·Q^CM concerns a field whose H10 is already decidable | UniformityStatementsFunctionFieldsAndInfiniteExtensions |
| Existential theory of (C, exp) | not in the tables | undecidable (KNOWN: Q is existentially definable as ratios of kernel elements; Laczkovich 2003); for B_exp: Σ₁-hard, in Σ₂, full theory ≡_T 0^(ω) (CONDITIONAL, CIT) | PseudoExponentiationTheoryIsTrueArithmeticUnderAnnouncedZilberPink |
| Expansions of C by isogeny orbits | not in the tables | decidable for algebraic parameters (CONDITIONAL) | IsogenyOrbitPredicatesOnTheComplexFieldDecidableUnderAnnouncedZilberPink |
| Complexity rows (BLIN_2, H₂, binary quadratic and norm equations) | NP-hard under Las Vegas reductions; membership partly open | BLIN_2 NP-complete (deterministic, CONDITIONAL); imaginary quadratic norm equations NP-complete under Las Vegas reductions (CONDITIONAL, ERH); derandomisation still OPEN | K1 packages |
| Function rings (O(C), C^k, germs) | levels between Σ₁ and Σ¹₁ OPEN | unchanged | no catalogue entry concerns them |
| Galois sources, PAC and pseudo-finite rows | as recorded | unchanged | catalogue statements concern number fields of bounded degree |

## 4. What the catalogue cannot change (structural reason)

Every decision procedure obtained here comes from one of three mechanisms: an explicit height bound (effective Mordell, Siegel, abc, logarithmic heights), a uniform count (uniform Mordell, uniform Bombieri–Lang), or an analytic bound (ERH, ℓ-torsion). All three act only on hyperbolic or general-type geometry, or on Frobenius-type certificates. Undecidability needs special geometry: log-special subvarieties of dimension ≥ 2, genus-one curves, Pell tori. So no catalogue entry can lower an undecidability threshold, and none does. What moves is the decidable side, and the counting ladder, which collapses wherever the geometry is hyperbolic. This is a restatement of Result 8 of PointsOffSpecialSubvarietiesDecidable, extended to the catalogue.

## 5. Open questions after this round

1. Rank oracles: is RANK(Q) reducible to the rational-distance problem, as it is to two-unknown equations?
2. Integral points on log-special surfaces in A³ (ν(Z) ≥ 4).
3. Derandomisation of the Las Vegas NP-hardness reductions for binary quadratic and norm equations.
4. Whether the existential theory of B_exp is Σ₁.
5. The counting ladder over Z in general (finite-fold and single-fold representations; not in the catalogue).

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz; full proofs not yet public. The authors of the conditional theorems are credited in the catalogue package and in each package listed. P. Corvaja, A. Turchet, U. Zannier; M. Laczkovich; J. Kirby and B. Zilber; T. Scanlon; M. Davis, Y. Matiyasevich, J. Robinson.
