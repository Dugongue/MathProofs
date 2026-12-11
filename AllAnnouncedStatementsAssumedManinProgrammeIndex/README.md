# All 41 announced statements assumed true × the Manin programme: index, complexity map and frontier

**Status: informal, not independently audited.**

**Label.** Given the 41 announced statements (Alpöge, Dec 2026; proofs not public). Each package names the statements it uses. Results with no announced input are labelled unconditional. The derivations are proved.

## Question

Earlier crossovers (AnnouncedAbcCrossoverIndexAndDependencyWeb, EffectiveMordellAndTheManinProjectIndex, AnnouncedArithmeticStatementsRecombinationIndex, DischargedCatalogueCrossoverIndexAndTierMap, RiemannHypothesesAndTheManinProjectIndex) drew mostly qualitative consequences: decidable, Σ-level, NP membership.

The Lean files fix explicit constants. There are two kinds:
- tower-type: abc, Szpiro, Roth, Ridout, Subspace, Mordell, Vojta, Skolem;
- Ackermann-type with a fixed row: Shafarevich, Faltings, Bombieri–Lang, Zilber–Pink, torsion, Lang–Silverman, uniform Mordell.

Assuming all 41 statements, where in the elementary / Grzegorczyk hierarchy does each decision procedure of the programme sit? What is the exact frontier of the programme? What stays open?

## Packages of this round

Ranked by honest score (10 = famous problem settled; 7–8 = a standing question many would cite; 5–6 = a named specialist question).

| Rank | Package | Uses | Main theorem | Score |
|---|---|---|---|---|
| 1 | [LinearHeightUnitEquationsAndTheSubspaceComplexityMap](../LinearHeightUnitEquationsAndTheSubspaceComplexityMap/) | 11, 13, 40 | Non-degenerate S-unit solutions of a₁x₁ + ⋯ + a_mx_m = 0 have height linear in all arithmetic data: fixed-m unit equations are in NP, fixed (m, s) in P, uniformly 2-EXPTIME. Goel's Hexagon 2612.00955 constants become explicit. Full Section VI complexity map | 6 |
| 2 | [MazurFinitenessOnVarietiesOfGeneralType](../MazurFinitenessOnVarietiesOfGeneralType/) | none / 26 | Mazur finiteness is Σ⁰₃-complete already on varieties of general type, unconditionally. Given 26, the dimension shift MF^(n) ≤_m MF_GT^(n+1) ≤_m MF^(≤n) holds, in E^19. Σ⁰₃ does not drop under any of the 41 | 6 |
| 3 | [RationalPointsConcentrateOnArithmeticallySpecialVarieties](../RationalPointsConcentrateOnArithmeticallySpecialVarieties/) | 24 | Every component of the Zariski closure of X(F), and of integral points, is arithmetically special (arithmetic orbifold base not of general type). The 41 statements stop exactly at a-special pairs | 5.5 |
| 4 | [ShafarevichSetsOfCurvesCountsAndListingComplexity](../ShafarevichSetsOfCurvesCountsAndListingComplexity/) | 18, 34 | #Sh_ℚ(g, S) ≤ 128^M e^{2MA} N_S^{2MA}, A = ack(28, g+6): polynomial in N_S, E^28 in g. Lower bound (4g+2)^{\|S\|}/(42(g−1)), unconditional. Hyperelliptic part ≤ C_ε N_S^ε | 5 |
| 5 | [TamagawaProductsOfEllipticCurvesUnderAnnouncedSzpiro](../TamagawaProductsOfEllipticCurvesUnderAnnouncedSzpiro/) | 8 | log c(E) ≤ (log 6 + o(1)) log N/log log N. Infinitely often ≥ (log 2 − o(1)) log N/log log N, unconditionally. The announced Tamagawa conjunct is redundant | 5 |
| 6 | [SkolemAndSimplePositivityTowerHeightsAndHardness](../SkolemAndSimplePositivityTowerHeightsAndHardness/) | 40 | Skolem in 7-EXPTIME and simple positivity in 8-EXPTIME. Simple Skolem is NP-hard and simple positivity coNP-hard, unconditionally. Two corrections to SkolemProblemAtEveryFixedOrderInCoRP | 5 |
| 7 | [FourTermDiagonalEquationsAndBinaryInjectivityInNP](../FourTermDiagonalEquationsAndBinaryInjectivityInNP/) | 35, 36 | Variable-exponent four-term diagonal equations are in NP over ℚ and over each fixed-degree field; the field-uniform problem is in E^13. Injectivity of x^n + c y^n on ℚ² is in coNP. For c = 3 only n = 5 is left | 5 |
| 8 | [OrbitModelCheckingDataComplexityElementaryCombinedNonElementary](../OrbitModelCheckingDataComplexityElementaryCombinedNonElementary/) | 40 | MSO model checking of rational linear orbits: 8-EXPTIME for each fixed formula. Combined complexity is non-elementary unconditionally (Meyer), already for the 1×1 identity | 4 |
| 9 | [UniformMordellCountClausesVacuityAndHierarchyPlacement](../UniformMordellCountClausesVacuityAndHierarchyPlacement/) | 17–23 | The strong Caporaso–Harris–Mazur clause of 23 is vacuous in degree ≤ ack(18, g+4) − g − 5. 22 is redundant (implied by 23) and not primitive recursive. Grzegorczyk table of the curve constants | 3 |
| 10 | [AnnouncedERHAndTheRandomisedStepsOfRecentPackages](../AnnouncedERHAndTheRandomisedStepsOfRecentPackages/) | 1 | Global special-linear tensor isomorphism over number fields holds given ERH, with deterministic place selection. Ledger of which randomised steps ERH removes | 3 |

## The complexity map

Convention:
- E^k is the k-th Grzegorczyk class, and E^3 = ELEMENTARY.
- A tower of FIXED height in the parameters is elementary.
- ack(m, ·) with a fixed row m ≥ 3 lies in E^m \ E^{m−1}.
- A constant given only as "computable" carries no class.
- A decision procedure of the form "search to height B, then check" lies in the class of B (Proof.md §1).

**Map A: the constants of the 41 statements** (read from the Lean files; curve rows cross-checked with package 9, Section VI rows with package 1).

| Statements | Shape of the constant | Class |
|---|---|---|
| 1–3 ERH, Dedekind, Artin | no constant | — |
| 4–8 abc (ℚ, fields, relative), Szpiro | towers of height ≤ 3 in (n, d, t) | E^3 |
| 11–13 Roth, Ridout, Subspace | fixed-height exponentials in poly(n, d, t, r) | E^3 |
| 14–16 effective Mordell, sharp plane / superelliptic / Siegel | (15δd)^{O(d)}, δ^{2^{420}}(…) | E^3 |
| 24 Vojta | fixed towers (height 3, 5). The exceptional set Z depends on the parameters | E^3 for heights |
| 33 Serre uniformity | absolute constants 2^{2^{2^{20}}}d⁴, 2^{2^{161}} | E^3 |
| 34 class groups and fields | towers of height 5, 6 | E^3 |
| 36, 37 | absolute thresholds (tower(6, 421); termsConst) | constant |
| 39 Erdős–Szemerédi | tower(9, 10⁹h⁴(n+1)² + d) | E^3 |
| 40 Skolem, simple positivity | tower_7, tower_8 (package 6) | E^3 |
| 32 uniform torsion | (ack(6, g+9)·d)^{ack(6, g+9)} | E^6 |
| 23 uniform Mordell count / model | ack(11, ·) / ack(18, ·) | E^11 / E^18 |
| 35 four-term equation | ack(13, ·) | E^13 |
| 20, 21, 25 Faltings, cosets, Bombieri–Lang | ack(17, ·), ack(18, ·) | E^17–E^18 |
| 17, 26, 27 sharp Mordell, Ψ-form, BL heights | ack(19, ·), ack(21, ·) | E^19–E^21 |
| 28 uniform Bombieri–Lang | ack(23, σ + 1) | E^23 |
| 29, 30 Zilber–Pink, heights | ack(22), ack(26), twelve-fold iterates of ack(20, ·) | E^26 |
| 9, 18 height conjecture, Shafarevich | ack(28, ·) | E^28 |
| 31 Lang–Silverman | (2d)^{ack(32, g)} | E^32 |
| 22 uniform Mordell (weak form) | jump^[16](b ↦ ack(4b+21, b+5)) | not primitive recursive. Redundant: implied by 23 |
| 10, 19, 27 (hyperbolic clause), 38, 41 | "computable" or ∃C | no class |

**Theorem M (the hierarchy ceiling).** Given the 41 statements, every decision procedure of this round, and of every earlier package that uses only explicit clauses, lies in E^32. The only bound outside primitive recursion (22) is superseded. Procedures that use only Sections IV–VI and 33, 34, 39, 40 are ELEMENTARY.
- Status: proved for the procedures listed (Proof.md §1). It is a statement about the derivable procedures, not a lower bound.

**Map B: decision problems of the programme** (best derivable upper bound, with known lower bound).

| Problem | Upper bound given the 41 | Lower bound | Source |
|---|---|---|---|
| m-term S-unit equations over ℚ, primes in the input | NP (fixed m); P (fixed m, s); 2-EXPTIME uniformly | NP-hardness for unbounded m open | package 1 |
| Thue, Thue–Mahler, superelliptic, Mordell curves | NP (earlier NPCertificatesForAbcDecidableEquations); elementary | — | earlier + package 1 |
| Variable-exponent four-term / generalised Fermat over ℚ | NP; field-uniform E^13 | open | package 7 |
| Injectivity of x^n + c y^n on ℚ² | coNP | open | package 7 |
| Skolem (order in the input), simple positivity | 7-EXPTIME, 8-EXPTIME | NP-hard, coNP-hard | package 6 |
| MSO model checking of linear orbits | 8-EXPTIME per fixed formula | combined complexity non-elementary (Meyer) | package 8 |
| Listing Shafarevich sets Sh_ℚ(g, S) | 2^{O_g(n)}, E^28 in g | 2^{Ω(n/log n)} output size | package 4 |
| Rational points on genus ≥ 2 curves (two-unknown H10 over ℚ, plane curves) | NP for fixed degree (RationalPointsOnHigherGenusCurvesInNP), E^3 | NP-hard in the family | earlier |
| Mazur finiteness | Σ⁰₃-complete, unchanged | Σ⁰₃-hard on general type, unconditional | package 2 |
| Hilbert's Nullstellensatz over ℂ (concurrence wall over ℂ) | AM ⊆ Π₂^p | NP-hard | package 10 + HilbertNullstellensatzInAMUnderAnnouncedERH |
| Global special-linear tensor isomorphism over number fields | reduction with deterministic place selection, randomised only inside (H_fin) | — | package 10 |

**Answer to "primitive recursive but not elementary, now elementary?"** In Section VI this class is empty (package 1). Baker-route problems were already elementary. Subspace-route problems jump from not-known-computable straight to elementary.

On the curve and higher-dimension side, fixing the genus or dimension makes every derivable procedure elementary. Non-elementary dependence enters only through g, through the dimension, or through the field degree inside an Ackermann row. Examples:
- Shafarevich sets: E^28 in g.
- Field-uniform four-term equations: E^13 in d.
- Lang–Silverman: E^32 in g.

**Answer to "is anything natural still non-elementary?"** Yes, for a logical reason: MSO model checking of orbits in combined complexity (package 8). No arithmetic problem of the programme is proved non-elementary. The candidates are only non-elementary by the best known derivable procedure: uniform-in-g curve problems and field-uniform four-term equations.

## The strongest unified statement

**Frontier theorem (synthesis).** Assume the 41 statements. For the Diophantine problems of the programme there are three cases.

1. **Decidable with an explicit class.** The solution set is governed by one of:
   - hyperbolic or (log) general-type geometry: curves of genus ≥ 2, integral points on log-general-type pairs, varieties whose model fibrations have an arithmetic orbifold base of general type;
   - linear relations in finitely generated multiplicative groups: S-units, Subspace, Skolem;
   - Frobenius certificates: ERH.

   Here the problem is decidable, ELEMENTARY for fixed genus or dimension, and in E^32 uniformly.

2. **Out of reach.** Every component of the Zariski closure of the solution set that carries unbounded solutions is arithmetically special (packages 3 and 2). The open and undecidable residue of the programme lies on such components:
   - genus-0 and genus-1 curves;
   - Pell tori with free parameters;
   - log-Calabi–Yau surfaces (three cubes, Markoff type, product × Pell with constants);
   - rationally connected varieties.

   On these the 41 statements say nothing, except that the integers of a Diophantine definition over ℚ must live on components of dimension ≥ 2 (unconditional, package 3).

3. **Unchanged.** No arithmetical tier moves. Mazur finiteness stays Σ⁰₃-complete even on general type (package 2). H10(ℚ) stays undecidable (ℤ is Diophantine in ℚ). Rank, Sha and BSD-type inputs are untouched, so two-unknown problems over ℚ stay Turing-equivalent to rank.

Status: (1) is proved as the union of the cited packages and the earlier ones. (2) is proved for the non-density half (package 3, given 24). The word "exactly" in "the frontier is exactly the a-special boundary" is a conjecture with evidence. It would need every a-special family with dense points to be undecidable or open, and that is not proved. In dimension ≥ 3, "a-special" may differ from Campana's "special" (package 3).

## What remains open

- **Special varieties.** Decidability on log-CY surfaces (the residue of ν(ℤ) ∈ [3, 11] and of the H_3 strata). Mazur on a-special varieties. a-special = special in dimension ≥ 3.
- **Ranks.** Mordell–Weil ranks and Sha. Nothing among the 41 computes them. Two-unknown H10 over ℚ, and curves over Q^(d) of gonality > d.
- **Schanuel and transcendence.** Positivity of non-simple order-6 recurrences (a Lagrange-constant question). Full theories with exponentials.
- **Lower bounds.** NP-hardness of fixed-m unit equations with m in the input; of variable-exponent four-term equations; Skolem in PSPACE? A provably non-elementary arithmetic problem of the programme.
- **Uniformity.** Elementary-in-g bounds for Shafarevich sets in genus ≥ 3; elementary-in-d four-term bounds; N(g, d) polynomial?
- **Analytic.** An arithmetic decision problem that genuinely needs Artin holomorphy (none found); HN in characteristic p in AM; derandomising factoring.
- **Small exponents.** n = 5 for x^n + 3y^n; N = 5, 6, 8 in the four-term equation.

## Our work crossed

Manin 7.2 and bilinear solvability (D. Ganz, Hexagon 2612.00484). The decidability-frontier paper with thresholds H_n and BLIN_r (D. Ganz, Hexagon 2612.00860). The Σ¹₁ compiler (D. Ganz, Hexagon 2612.00734). Multiple reachability for diagonalisable maps (D. Goel, Hexagon 2612.00955). The repository's Mazur Σ⁰₃, tier, sharp-threshold, Desargues-wall, tensor-isomorphism and GRH-ledger packages, as cited in each row.

## Credits

L. Alpöge and coauthor, announced statements, December 2026 (all 41 Lean statements). D. Ganz and D. Goel (Hexagon papers above). A. Grzegorczyk, W. Ackermann, R. Péter (subrecursive hierarchy). A. R. Meyer (non-elementary MSO). F. Campana (special varieties). P. Vojta, E. Bombieri, S. Lang. B. Mazur. Classical authors as cited in the packages.

Proofs and bookkeeping: [Proof.md](Proof.md).
