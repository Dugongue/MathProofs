# AnnouncedArithmeticStatementsRecombinationIndex

**Status: index of written proofs, not independently audited. Results marked "from" an announced statement depend on statements announced without proof.**

In December 2026 L. Alpöge and a coauthor announced proofs of 41 statements: abc over number fields, effective Roth, Ridout and subspace theorems, effective Mordell and Shafarevich, Vojta and Bombieri–Lang, effective Zilber–Pink, ERH, Artin holomorphy, the Dedekind conjecture, and corollaries (Skolem, positivity, Serre uniformity, torsion, Fueter–Pólya, Erdős–Szemerédi and others). Only the Lean statements are public (alpo.ge/statements_only.tar.gz); the full proofs are not yet public.

This index collects 16 packages that combine the announced statements barely used in earlier packages with each other and with the classical literature. Earlier packages applied abc, Mordell, Vojta and Bombieri–Lang to Hilbert's tenth problem; these do not depend on that work.

## Packages

### Analytic number theory (ERH, Artin holomorphy, Dedekind, class groups)

| Package | Main result |
|---|---|
| [CyclicReductionDensitiesUniformLowerBound](../CyclicReductionDensitiesUniformLowerBound/) | From ERH and Serre uniformity: every non-CM E/Q with Q(E[2]) ≠ Q has cyclic reduction at a set of primes of density ≥ 2^-163. Unconditional core: δ_E ≥ 0.24/log L_E. |
| [CyclicReductionInArithmeticProgressionsUniformDichotomy](../CyclicReductionInArithmeticProgressionsUniformDichotomy/) | For primes p ≡ a mod n the cyclic-reduction density is either 0 (then essentially every such p gives non-cyclic reduction) or ≥ c(n), independent of E and a. |
| [EllipticCurvesOfFixedConductorUnderAnnouncedClassGroupBounds](../EllipticCurvesOfFixedConductorUnderAnnouncedClassGroupBounds/) | Brumer–Silverman: ≤ C_ε q^ε curves of conductor q (known implication); integral points ≤ C_ε \|Δ\|^ε; with the announced Szpiro inequality, rank E(Q) = o(log N). |
| [BrauerCompositumProblemAndAnnouncedAnalyticStatements](../BrauerCompositumProblemAndAnnouncedAnalyticStatements/) | The compositum clause of the announced Dedekind statement is Brauer's problem; announced Artin holomorphy implies both Dedekind clauses (so Dedekind is redundant); Brauer's problem proved unconditionally for M-group closures. |

### Recurrences, exponential equations, dynamics (Skolem, positivity, subspace, Ridout)

| Package | Main result |
|---|---|
| [EffectiveMahlerFractionalPartsAndIdealWaring](../EffectiveMahlerFractionalPartsAndIdealWaring/) | From abc: ‖(p/q)^N‖ ≥ p^(−N/(n+1)) / (1.5 rad(pq) tower(3,12n+90)) for every N; the ideal Waring formula holds outside an explicit (infeasible) window of k. |
| [LinearDynamicalSystemsModelCheckingUnderAnnouncedPositivity](../LinearDynamicalSystemsModelCheckingUnderAnnouncedPositivity/) | MSO model checking with semialgebraic predicates decidable for diagonalisable real-algebraic linear dynamical systems; with algebraic predicates for all systems. |
| [PerfectPowersInCubicRecurrencesUnderAnnouncedSubspace](../PerfectPowersInCubicRecurrencesUnderAnnouncedSubspace/) | Effective Corvaja–Zannier for simple recurrences with a positive dominant root; Pethő's finiteness of perfect powers in cubic recurrences becomes computable. |
| [EffectivePrimeFactorsAndDigitsOfConvergentsToAlgebraicNumbers](../EffectivePrimeFactorsAndDigitsOfConvergentsToAlgebraicNumbers/) | Denominators q_k of convergents to an algebraic number: largest prime factor ≫ log q_k explicitly (Bugeaud–Nguyen Question A, rate part); number of nonzero digits in any base → ∞ effectively. |

### Moduli, uniformity, Shimura varieties (Serre uniformity, Zilber–Pink, heights, BMY, Shafarevich)

| Package | Main result |
|---|---|
| [UniformIsogenyPrimesAndGalbraithProblemUnderAnnouncedSerreUniformity](../UniformIsogenyPrimesAndGalbraithProblemUnderAnnouncedSerreUniformity/) | Non-CM isogeny primes over degree-d fields ≤ c·d^4; X_0^+(p)(Q) consists of the cusp and CM points for every p > 16c (large-p case of Galbraith's problem). |
| [UniformAndreOortCountsInModularProductsAndSchottkyLocus](../UniformAndreOortCountsInModularProductsAndSchottkyLocus/) | From effective Zilber–Pink: isolated CM points on a degree-e subvariety of C^n are bounded independently of field and height; uniform Habegger–Pila on curves; genus-4 Schottky locus. |
| [ArakelovSlopesOfAnnouncedHeightAndParshinInequalities](../ArakelovSlopesOfAnnouncedHeightAndParshinInequalities/) | The sharpness clause of the announced height statement proved unconditionally (Frey-curve powers); the announced slopes g/2, 2g−2, 4g+2 satisfy Noether's identity. |
| [ShapeOfTheAnnouncedShafarevichBoundsForHypersurfaces](../ShapeOfTheAnnouncedShafarevichBoundsForHypersurfaces/) | Unconditional sharpness of the announced Shafarevich bound for hypersurfaces; consistency with Erdős–Stewart–Tijdeman. |

### Combinatorics and polynomials (Erdős–Szemerédi, Fueter–Pólya, four-term equation)

| Package | Main result |
|---|---|
| [SumProductExpandersInBoundedDegreeNumberFields](../SumProductExpandersInBoundedDegreeNumberFields/) | \|A+AA\|, \|A(A±A)\|, \|(A±A)(A±A)\|, \|A+A/A\| ≥ \|A\|^(2−2ε) in number fields of bounded degree; unconditional lower bound showing the announced threshold is consistent with recent real counterexamples. |
| [PolynomialPackingFunctionsOnPlanarLatticeSectors](../PolynomialPackingFunctionsOnPlanarLatticeSectors/) | Unconditional: no quadratic packing polynomial on Z², a half-plane, non-convex algebraic sectors, or convex sectors with algebraic irrational rays. |
| [InjectiveDiagonalBinaryFormsOverNumberFields](../InjectiveDiagonalBinaryFormsOverNumberFields/) | From the four-term statement: x^n + c y^n is injective on F² for all large n coprime to w_F iff c ∉ E_F (E_Q = {±1, ±2, ±1/2}). |
| [QuadraticInjectionsOfLatticeSectorsIntoTheIntegers](../QuadraticInjectionsOfLatticeSectorsIntoTheIntegers/) | Unconditional: no quadratic bijection from Z², a half-plane or any planar sector onto Z. |

## Dependency web (announced statement → packages)

- ExtendedRiemannHypothesis + SerreUniformityQuestion: both cyclic-reduction packages.
- ClassGroupsAndFields (+ SzpiroConjecture): elliptic curves of fixed conductor.
- ArtinHolomorphy, DedekindConjecture: Brauer compositum.
- AbcInequalityRationals, EffectiveSubspace: effective Mahler and ideal Waring.
- SkolemProblem (positivity, zero set): linear dynamical systems; perfect powers in recurrences.
- EffectiveRidout, EffectiveSubspace: convergents to algebraic numbers.
- SerreUniformityQuestion (LargeImageAbove): isogeny primes and Galbraith.
- ZilberPinkConjecture (EffectiveBound): uniform André–Oort.
- HeightConjecture, BogomolovMiyaokaYau: Arakelov slopes. EffectiveShafarevich: hypersurface bounds.
- ErdosSzemeredi: sum-product expanders. FueterPolyaConjecture, PolynomialValues: packing and injection packages. FourTermEquation: diagonal binary forms.

## Redundancies and consistency checks found

- The announced Dedekind statement follows from announced Artin holomorphy.
- The StrongUniformity clause of the Serre-uniformity statement is redundant.
- The sharpness clause of the height statement and the shape of the Shafarevich bound hold unconditionally.
- The announced Erdős–Szemerédi threshold is consistent with the 2026 real-number counterexamples.

## Open directions

- Mestre's rank ≪ log N/log log N is not reached (the announced ERH does not cover L(E,s)).
- Uniform Manin–Mumford via the mixed Zilber–Pink bound (the intersection is typical, not unlikely).
- Prime-power isogeny degrees (the announcement controls only mod-p images).
- Sharpness of BMY slopes for g ≥ 2; \|A(A+1)\| in number fields; polynomial bijections Q^k → Q for k ≥ 3.
- MSO theory of (N, <, 2^N, 3^N, 5^N): needs a transcendence statement not in the announcement.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. Classical inputs are credited in each package: Serre, Murty, Campagna–Stevenhagen, Brumer–Silverman, Helfgott–Venkatesh, Bhargava–Shankar–Taniguchi–Thorne–Tsimerman–Zhao, Sato, Mahler, Kubina–Wunderlich, Karimov–Kelmendi–Nieuwveld–Ouaknine–Worrell, Corvaja–Zannier, Pethő, Bugeaud–Nguyen, Galbraith, Habegger–Pila, Parshin, Bernasconi–Martin–Patakfalvi, Erdős–Stewart–Tijdeman, Bloom–Sawin–Schildkraut–Zhelezov, Brandt–Gjaldbæk, and others.
