# Proof: promotion of the results formerly stated "using Alpöge et al.'s announced theorems", and what remains conditional

Status: written proof, not independently audited. Every promotion is the same argument: a hypothesis H of package P is literally, or as an implied special case, one of the confirmed statements of Alpöge et al. The work lies in checking that implication for each H. Where it fails, the package stays conditional.

## 0. The rule

The 41 statements of Alpöge et al. (Dec 2026) are confirmed. A hypothesis H is **discharged** if it is one of the statements, or follows from them by an argument written here or in the package. It is **not discharged** if it is strictly stronger in some parameter: a numerical constant, a dependence on the degree, or a different object.

### 0.1 Hypotheses discharged

| Hypothesis used in the repository | Discharged by | Check |
|---|---|---|
| abc over ℚ, ineffective | 4 | 4 is effective with exponent 1 + 1/(n+1) for all n |
| effective abc over ℚ (computable constant) | 4 | the constant 2^{2^{2^{12n+90}}} is explicit |
| abc over a number field K | 5 | for each K |
| uniform effective abc over number fields, Vojta form with the term log|D_K|/[K:ℚ] | 5–6 | C(d, n) explicit; this is the form of UniformABCCurvesNumberFieldsAndTowers |
| uniform abc with constant polynomial in the degree (PolyThue route) | 6 (slope-1 uniform form, factor (1 + log d)^{2^{2^{13}(t+2)}}) | polylogarithmic in d for fixed t |
| effective Mordell for plane curves; PolyThue | 14–15 | polynomial in the degree δ for fixed field degree; see Lemma 1.1 of TwoLeftUnknownBilinearSystemsAreNPCompleteAndTheCurveLayerIsDecidableOverEveryNumberField |
| effective Hall bound for Mordell curves | 4, via EffectiveABCPutsHyperbolicThreeTermFamiliesInNP, Thm 4 | |
| effective Roth, Ridout, Subspace with height bounds | 11, 12, 13 | |
| Vojta's main conjecture (normal crossings), Bombieri–Lang, Lang–Vojta for integral points | 24, 25, 27, 28 | as stated there |
| uniform Mordell count, uniform torsion, Serre uniformity, Lang–Silverman | 23, 32, 33, 31 | |
| ERH for Dedekind zeta functions; GRH for Artin L-functions | 1 (+3) | |
| Skolem decidability and explicit thresholds; positivity | 40, 41 | |
| Zilber–Pink with counts and heights | 29, 30 | |
| ℤ Diophantine in every number field (★) | 5 with Bhargava–Burungale 2612.08971, Cor. 1.4 | |

### 0.2 Hypotheses NOT discharged (the packages stay conditional on them)

| Hypothesis | Why not |
|---|---|
| Baker's explicit abc, c < (6/5) N (log N)^ω/ω! and its numerical corollaries (c < 1.2 N², Brocard = {4, 5, 7} given the search) | statement 4 has a triple-tower constant, not Baker's |
| discriminant-free uniform abc over quadratic fields | false (UniformABCCurvesNumberFieldsAndTowers, C2) |
| finiteness of Ш, weak BSD, parity, rank computability | none of the 41 is about Ш or ranks |
| effective polynomial Lang–Stark bound (THUE₄ via elliptic curves) | not among the statements; THUE₄ is now in NP by 14–15 anyway |
| the coregularity conjecture, Heath-Brown's conjecture (three cubes), the level-two conjecture | not among the statements |
| rank stability of an elliptic curve in a field extension | not among the statements; proved only for specific fields |
| the retained arithmetic premises of the ℤℚ Diophantine Project constructions (chart, trace-height, formal comparison, prime-pattern, recurrence and pole-realization inputs) and their pending independent reviews | external premises, not abc |

## 1. The ledger

Each row lists the package, the statements it used, and its status now. "Theorem" means unconditional in our convention. When a package mixes unconditional and conditional parts, only the conditional parts are listed.

### 1.1 The 41-statement crossover (first run)

| Package | Used | Now |
|---|---|---|
| LinearHeightUnitEquationsAndTheSubspaceComplexityMap | 11, 13 | theorem: linear-height S-unit bound; m-term S-unit equations over ℚ in NP for fixed m, in P for fixed (m, s) |
| SkolemAndSimplePositivityTowerHeightsAndHardness | 40 | theorem: Skolem in 7-EXPTIME, simple positivity in 8-EXPTIME |
| OrbitModelCheckingDataComplexityElementaryCombinedNonElementary | 40 | theorem: fixed-formula MSO orbit model checking in 8-EXPTIME |
| ShafarevichSetsOfCurvesCountsAndListingComplexity | 18, 34 | theorem: #Sh_ℚ(g, S) polynomial in N_S; N_S^ε for hyperelliptic |
| TamagawaProductsOfEllipticCurvesUnderAnnouncedSzpiro | 8 | theorem: log c(E) ≤ (log 6 + o(1)) log N/log log N |
| UniformMordellCountClausesVacuityAndHierarchyPlacement | 23 | theorem (comparison between clauses) |
| MazurFinitenessOnVarietiesOfGeneralType | 26 | Theorems B, C are theorems: MF^(n) ≤_m MF_GT^(n+1) ≤_m MF^(≤n) |
| RationalPointsConcentrateOnArithmeticallySpecialVarieties | 24 | theorem: non-density off arithmetically special loci |
| FourTermDiagonalEquationsAndBinaryInjectivityInNP | 35, 36 | theorem: four-term diagonal equations in NP; injectivity in coNP |
| AnnouncedERHAndTheRandomisedStepsOfRecentPackages | 1 | theorem: deterministic place selection, etc. |
| AllAnnouncedStatementsAssumedManinProgrammeIndex | all | the index; Theorem M (every derivable procedure lies in E^32) is a theorem |

### 1.2 The jointly-assumed rounds 1–2

| Package | Used | Now |
|---|---|---|
| UniformCyclicIsogenyDegreesOverFieldsOfBoundedDegree | 33 + 23 | theorem |
| TwoUnknownEquationsAlongTheSubringAxis | 16 | theorem: D_2(ℤ[1/S]) decidable for finite S |
| BoundedDegreeHeckeOrbitsAndSpecialClosuresInModularProducts | 33 + 23 (+1, +29) | theorem |
| LowDegreePointsCountedByFieldDiscriminant | 23 + 34 (+18) | theorem |
| FixedOrderSkolemIsInPolynomialTimeUnderAnnouncedSubspace | 13 | theorem: fixed-order Skolem in P |
| PrimePowerLevelGaloisImagesAndAtkinLehnerQuotientsUniformly | 33 + 23 | theorem |
| ExponentialUnitSystemsAreNPCompleteOverEveryRingOfSIntegers | 13 | theorem |
| RestrictedMultiplicationLadderOverSIntegers | 13, 16 | theorem; top rung strengthened in Theorem 2.2 below |
| SparseExponentialIdentitiesAreDeterministicUnderAnnouncedSubspace | 13 | theorem |
| PointCountingMeasuresOnTheHyperbolicPartOfTheGrothendieckRing | 25 (+28, 32) | theorem |
| LocalGlobalKernelOfTheGrothendieckRingFromHyperbolicTwists | 18 + 25 | theorem (listability part) |
| LogicalComplexityOfTheAnnouncedDiophantineStatements | none (classification) | unchanged; the conjunction is now true, so its Π⁰₁ core is a true Π⁰₁ sentence |
| TorsionOverFieldsOfBoundedLocalDegreeAndIsotropicReduction | 33 + 23 | theorem |
| DivisionHullPointsOverTheCMCompositumUniformly | 32 + 23 (or 28) | theorem |
| GaloisSmallPointsOfBoundedDegreeOnHyperbolicSubvarieties | 31 + 23 (or 28) | theorem |
| UniformAdelicGaloisIndexOverFieldsOfBoundedDegree | 33 (+20) | theorem: uniform adelic index over degree-≤ d fields, computable |
| UniformTorsionOverAbelianClosuresOfBoundedDegreeFields | 33 (+20) | theorem |
| EffectiveProgramBForGaloisImagesUnderAnnouncedStatements | 33 + 14, 20, 23 | theorem |
| UnitEquationsOverNumberFieldsInTheInputAreInNPAndCoNP | 1 + 13 | theorem |
| FixedFieldSUnitAndThueMahlerEquationsWithPrimesInTheInputAreDeterministic | 13 (+1) | theorem |
| ThreeTermExponentialUnitSystemsAreNPCompleteWhenSixIsAUnit | 13 | theorem (NP membership) |
| BrodyHyperbolicityIsSigmaTwoAndTheRemainingAnnouncedClauses | classification | unchanged |
| NonImplicationBarriersForTheAnnouncedConjunction | classification | unchanged; the barrier becomes "no non-implication from a true conjunction" |

### 1.3 Records (ℤℚ Diophantine Project comparison)

| Package / row | Used | Now |
|---|---|---|
| HilbertTenthOverQUnderAbcWithTwentyTwoUnknowns, Cor. 4.1 / 5.1: HTP_22(ℚ) Σ⁰₁-complete; BLIN_r(ℚ) for r ≥ 23 | ordinary abc over ℚ, plus the retained premises of the 3k + 8 selector | abc discharged by 4. Corresponds to the external undecidability row "ordinary abc: 36". The external "Alpöge-conditional" column, which inherits 36 there, is the one now promoted: 36 → 22 |
| same, Cor. 7.1: 22 (real cyclotomic cubics), 54 (ℚ(i)), 101 / 114 (rank-stable K) | abc over K | discharged by 5; rank premises as stated there |
| AlpogeInputsImplyTheOddMassHypotheses: WM 16, OM 20/18, LT6 14, genus-7 95 rows | abc over ℚ(√2), effective Mordell | discharged by 5 and 14. All of these rows are dominated by 11 / 43 / 33 |
| External rows 11 (unrestricted), 43–44 (quartic), 33 (sextic): literal definitions of ℤ in ℚ | Alpöge column of the external table | abc and Vojta inputs discharged (4, 24). The external pending reviews and retained premises remain |
| External number-field rows 9 (ℚ in K), 7k + 2, 54, 15d + 39, 48 / 15d + 33 | abc over K, six-point height | abc over K discharged by 5. Each row keeps its rank-stability premise |

### 1.4 Under abc (the two abc runs)

| Package | abc form | Now |
|---|---|---|
| AbcCoreLawForDiophantineDecision | effective abc over ℚ | theorem |
| ManinDecidabilityMapUnderEffectiveAbc | effective abc over ℚ | theorem; verdicts using G1 still relative to the genus-one oracle |
| ThreeTermPowerRelationsUnderAbc | abc over ℚ (explicit uniform Fermat–Catalan with C(1/83)) | theorem, with C(1/83) from statement 4 |
| EffectiveABCPutsHyperbolicThreeTermFamiliesInNP | effective abc over ℚ; uniform abc over sextic fields (Thm 6) | theorem |
| DividingLinesOfComplexityUnderABC | effective abc | theorem |
| ExplicitABCCertificateBounds | **Baker's explicit abc** | **stays conditional** (§0.2) |
| ABCLogicalStrengthAndDecisionBarrier | levels of abc | classification; the "explicit abc is Π⁰₁" level now applies to a true sentence of that shape (statement 4) |
| UniformABCCurvesNumberFieldsAndTowers | uniform effective abc (Vojta form); + Ш finite | Theorems A, B, D and E (integral points) are theorems; A′ and the rational half of E keep Ш |
| MasonStothersWorldFunctionFieldComparison | predictions only | unchanged |
| PerfectCuboidFacesAndGeneralizedHumbertCurvesUnderABC | effective abc | theorem: every face problem is decidable |
| ClosingAlgebraUnderABCAndTheBuchiTestOfConjectureD | effective abc; BL(X_8) | abc parts are theorems; BL(X_8/ℚ) ⇐ 25, so the Büchi chain holds |
| SzpiroFreyAndTheAnnouncedArithmeticStatementsUnderABC | abc forms; abc + BSD | abc-only parts are theorems; BSD parts stay conditional |
| GenusOneLayerTuringEquivalencesAndHypothesisLadder | Ш / BSD ladder | unchanged (§0.2) |
| EuclideanSignaturesAndTheCMGenusOneLayer, PerfectCuboidFaceQuotientsTwistPairsAndTorsion | unconditional or rank-based | unchanged |
| InfMultiplicityInertnessOfAffineHypersurfaces, CircleMethodWindowForInertHypersurfaces | unconditional | unchanged |
| CoregularityOfLogCalabiYauDiophantineCores | effective abc + Lang–Vojta + coregularity | abc and log Lang–Vojta (24/25) discharged; **coregularity stays** |
| PellResidueClassesHaveShortCertificates, Cor. 4 | H1 (uniform effective abc, degree ≤ 6) + H2 (effective Mordell) | theorem: BLIN_2 NP-complete |
| IneffectiveABCDecidesSquarefreeValues | ineffective abc over ℚ | theorem: SQFV_prim in P |
| RadicalDeficiencyAndPowerfulTriplesUnderABC | effective abc (law, CPOW3, FC); Baker (the exp(1.4·10⁹) bound) | effective parts are theorems; the Baker numerics stay |
| CubicThueAndTwoLeftUnknownSystemsUnderMinimalHypotheses | Hall_eff; PolyThue | theorem (Thm 1, Thm 3); Remark 5 (Lang–Stark) is superseded |
| HypothesisLatticeOfTheManinProgramme | lattice | effective-abc nodes are satisfied; Ш, BSD and level-two nodes are not |

## 2. New consequences of combining the promotions with (★)

**Theorem 2.1 (ℚ).** HTP_22(ℚ) is Σ⁰₁-complete, and BLIN_r(ℚ) is Σ⁰₁-complete for r ≥ 23. Both keep the retained premises of the 3k + 8 selector of the ℤℚ Diophantine Project.

*Proof.* HilbertTenthOverQUnderAbcWithTwentyTwoUnknowns, Corollaries 4.1–4.2, assume ordinary abc over ℚ, which is statement 4. ∎

**Theorem 2.2 (the restricted-multiplication ladder over every ring of S-integers).** Let K be a number field and S a finite set of places. Then:

1. the positive-existential theory of (O_{K,S}; +, O_{K,S}^×, multiplication restricted to units) is decidable;
2. ELE(O_{K,S}) unit-equation systems are NP-complete at bounded length;
3. the positive-existential theory of (O_{K,S}; +, ·) is Σ⁰₁-complete. For every set S of places, finite or infinite, it is Σ⁰₁-hard by one reduction that does not depend on S.

*Proof.* (1) and (2) are RestrictedMultiplicationLadderOverSIntegers and ExponentialUnitSystemsAreNPCompleteOverEveryRingOfSIntegers, whose hypothesis is statement 13. (3) is Corollary 3.2 of HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField. O_{K,S} is a c.e. subring of K, so its H10 is c.e., and the reduction there is uniform in the subring. ∎

So, for every number field and every finite S, adding multiplication by non-units is exactly the step from decidable to Σ⁰₁-complete. Before (★), the top rung for K ≠ ℚ rested on the ring-of-integers results and Shlapentokh-type transfers, separately for each S. Now it is one reduction for all S.

**Theorem 2.3 (uniform Galois data versus undecidability).** For every d there is a computable B(d) bounding the adelic index of every non-CM elliptic curve over every number field of degree ≤ d (UniformAdelicGaloisIndexOverFieldsOfBoundedDegree, from 33 + 20). For every such field K, H10(K) is nevertheless Σ⁰₁-complete. So the solvability of polynomial equations over K is not controlled by any Galois-image data of bounded complexity on elliptic curves over K.

*Proof.* The first part is the cited package with its hypotheses discharged. The second part is (★) together with Corollary 3.2 of HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField. ∎

(Theorem 2.3 is a juxtaposition. It records that the two strongest uniformity statements now available, one about Galois images and one about undecidability, point in opposite directions and do not interact.)

## 3. Open

1. Baker's explicit abc remains open, so the explicit numerical bounds of ExplicitABCCertificateBounds, including Brocard = {4, 5, 7} conditional on the search, remain conditional.
2. The genus-one layer (Ш, ranks) is untouched by the 41 statements. It is now the only hypothesis left in the curve layer over every number field.
3. Rank stability over a general K is not among the statements. It is the obstruction to K-independent unknown counts for H10(K).

## References

L. Alpöge et al., the 41 statements (Dec 2026, confirmed). M. Bhargava, A. Burungale, arXiv 2612.08971. A. Baker (explicit abc). J. Brox et al., ℤℚ Diophantine Project tables. The repository packages named in the tables.
