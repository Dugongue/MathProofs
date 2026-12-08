# The announced abc statements and the Manin / decidability project: dependency web, reductions, walls

Written proof, not independently audited; conditional results depend on statements announced without proof.
"Conditional on X" means: CONDITIONAL on the announced Lean statement X (L. Alpöge and coauthor, December 2026;
statement released without proof). Package names refer to packages in this repository.

## 1. The abc inputs, read exactly

**AbcInequalityRationals.lean, `Statement`.** For every n ∈ N and all a, b, c ∈ N with a, b > 0, gcd(a, b) = 1 and
a + b = c:

  c ≤ tower(3, 12n + 90) · rad(abc)^{1 + 1/(n+1)},   tower(0, x) = x, tower(h+1, x) = 2^{tower(h, x)}.

So abc over Q holds for every ε = 1/(n+1) with the explicit constant T_n = tower(3, 12n + 90); log T_n =
tower(2, 12n + 90) · log 2.

**AbcInequalityFields.lean, `Statement`** is the conjunction of three clauses. The one used below is
`SharpInequalityAllDegrees`: for all d, n, every number field F of degree d and every x ∈ F ∖ {0, 1},

  h(x) ≤ (1 + 1/(n+1)) · ( N(x) + log|disc F| / d ) + C(d, n),
  C(d, n) = 2^{2^{2^{(d+3)!^{80(d+1)} (n+2)^{d+1}}}},

where h is the absolute logarithmic Weil height and N(x) = (1/d) Σ log N𝔭 over the finite primes 𝔭 at which x or
x − 1 is not a unit (this includes the poles of x). The constant is explicit and depends only on (d, n); the
discriminant term is additive. The other clauses (`SharpInequalityFixedDegree`, `InequalityFixedDegree`) are
variants with other constants; AbcInequalityRelative.lean is a relative version over a base field k with constants
depending on [F : k] and the discriminant of k, plus constant-slope all-degree forms. SzpiroConjecture*.lean are
Szpiro-type inequalities; Szpiro follows from abc (Oesterlé), so they are not used separately here.

Nothing in these files mentions ranks, Selmer groups, Sha, or heights of generators.

## 2. Theorem 1 (the curve inputs reduce to abc)

**Theorem 1.**
(a) Conditional on AbcInequalityRationals alone, there is an algorithm that, given a geometrically irreducible
smooth projective curve C over Q of genus g ≥ 2 (by equations), outputs the finite set C(Q).
(b) Conditional on AbcInequalityFields (`SharpInequalityAllDegrees`) alone, the same holds over every number field
K, uniformly in (K, C).
(c) Consequently, the decidability content of the announced curve statements EffectiveMordell.lean (`Plane`,
`PlaneGenus`), MordellPlaneCurves.lean and EffectiveMordellSharp.lean (`AllDegrees.Siegel`) follows from the
announced abc: effective computation of K-points on curves of genus ≥ 2, and effective S-integral points on affine
curves with 2g + n > 2 (n = number of points at infinity), uniformly in K, S and the curve.

Status: KNOWN-IMPLICATION. (a), (b): Elkies ("ABC implies Mordell", 1991), effective once the abc constant is
explicit. (c), integral points: Surroca ("Siegel's theorem and the abc conjecture", 2004; converse in J. Number
Theory 2007); here it is even simpler, because genus ≥ 2 integral points are among the rational points and genus
0 / 1 integral points are effective unconditionally (Baker, Coates, Baker–Coates). What is added here is only the
bookkeeping against the exact Lean constants (the choice of n below), and the propagation in Section 3.

*Proof (outline, following Elkies).* Compute a Belyi map f: C → P¹ defined over the field of definition of C
(Belyi's construction is algorithmic), unramified outside {0, 1, ∞}, of degree D. Let R = f⁻¹{0, 1, ∞} (over Q̄).
Riemann–Hurwitz gives 2g − 2 = −2D + Σ_{Q ∈ R}(e_Q − 1) = D − |R|, so |R| = D + 2 − 2g.

Fix a regular model of (C, f) over O_K and let B be the finite, computable set of primes of bad behaviour
(bad reduction, primes where distinct points of R meet, denominators of f). For P ∈ C(K) ∖ R put x = f(P). If
𝔭 ∉ B and x or x − 1 is not a 𝔭-unit, then P meets some Q ∈ R modulo 𝔭 with local intersection number
i_𝔭(P, Q) ≥ 1, so log N𝔭 ≤ i_𝔭(P, Q) log N𝔭. Summing,

  N(x) ≤ Σ_{Q ∈ R} N_Q(P) + c_B ≤ Σ_{Q ∈ R} h_Q(P) + c_0,

where N_Q is the counting function of the degree-1 divisor Q (summed over Galois orbits) and h_Q its Weil height
(the proximity term is bounded below). Each Q has degree 1 and f*(point) has degree D, so by the effective
comparison of heights for divisors of equal degree (the difference is a degree-0 divisor, whose height is
O(√h) by the Néron–Tate comparison on the Jacobian),

  h_Q(P) = h(x)/D + O(√h(x) + 1), effectively.

Hence N(x) ≤ (|R|/D) h(x) + c_1 √h(x) + c_2. Choose

  n = ⌈D / (2g − 2)⌉,  ε = 1/(n+1).

Then n + 1 > D/(2g − 2) ≥ (D + 2 − 2g)/(2g − 2), i.e. ε < (2g − 2)/|R|, so
δ := 1 − (1 + ε)|R|/D > 0. The announced inequality over K of degree d gives

  h(x) ≤ (1 + ε)( (|R|/D) h(x) + c_1 √h(x) + c_2 + log|disc K|/d ) + C(d, n),

so δ h(x) ≤ c_3 √h(x) + c_4 with c_4 = C(d, n) + O(log|disc K|) + O(1). This bounds h(x) explicitly; since f is
finite, h(P) is bounded, and C(K) is found by enumerating points of bounded height. Over Q one uses
AbcInequalityRationals instead (write x = ±a/c with a + b = c coprime after sign changes; h(x) = log max(|a|, |c|)
≤ log c + O(1)), and the constant is log T_n. ∎

*Size of the bound over Q.* h(f(P)) ≪ (tower(2, 12n + 90)·log 2 + c_4)/δ + (c_3/δ)², with n = ⌈D/(2g−2)⌉: a
doubly exponential function of D/(g − 1), times curve-dependent effective constants.

**Weakest step.** The effective constants c_1, c_3 in the height comparison on C (standard, explicit in
principle, not written out here) and the algorithmic Belyi map. Neither affects decidability.

**Corollary 1.1 (two unknowns).** Conditional on AbcInequalityRationals alone:
- D_2(Q) ≡_T RANK(Q) (with the unconditional reduction RANK(Q) ≤_T D_2(Q) of TwoUnknownEquationsAndMordellWeilRanks);
- D_2(Z) and D_2(N) are decidable; hence ν(Z) ≥ 3 and ν(N) ≥ 3, so 3 ≤ ν(Z) ≤ 11 and 3 ≤ ν(N) ≤ 9 (upper bounds:
  Sun; Matiyasevich).
Conditional on AbcInequalityFields alone: D_2(K) ≡_T RANK(K) and D_2(O_{K,S}) decidable, uniformly in (K, S).

*Proof.* The proofs in TwoUnknownEquationsAndMordellWeilRanks use the announced curve statements only for genus ≥ 2
components (rational points) and for effective Siegel. For Z: a component of genus ≥ 2 defined over Q has its
integral points among its rational points (Theorem 1(a)); a component not defined over Q has finitely many
rational points, in the intersection with a conjugate; genus 0 and 1 integral points are decided unconditionally
(Baker–Coates; Poulakis–Voskos and Alvanos–Bilu–Poulakis for genus 0 with ≤ 2 points at infinity). N is handled
as in that package. ∎

So the lower bound ν(Z) ≥ 3, i.e. decidability of two-unknown equations over Z, rests on abc over Q alone, with
the explicit announced tower constant. Over Q, the rational version is exactly as hard as computing ranks.

## 3. Theorem 2 (propagation: packages whose curve hypothesis reduces to abc)

The following results were stated conditional on `Plane`, `PlaneGenus` or `Siegel`. In each, the announced curve
statement is used only for computability of points on curves of genus ≥ 2, or for effective Siegel. By Theorem 1
each becomes conditional on the announced abc alone, plus whatever other hypothesis is listed.

| Package | Result | Old hypothesis | New hypothesis |
|---|---|---|---|
| TwoUnknownEquationsAndMordellWeilRanks | D_2(K) ≡_T RANK(K); D_2(O_S), D_2(Z), D_2(N) decidable; 3 ≤ ν(Z), ν(N) | Plane, Siegel | AbcInequalityFields (over Q, Z, N: AbcInequalityRationals) |
| SolutionCountLadderOnCurveFibres | exact counts on curve families computable over Z and O_K; r* ≥ 2 | Plane | AbcInequalityRationals over Z; AbcInequalityFields over O_K |
| PolynomialRingsOverNumberFieldsCurveFibres | PR_1(K) ≡_T RANK(K) (H10 over K[z], curve fibres) | Plane, PlaneGenus | AbcInequalityFields (plus the cited unconditional function-field inputs) |
| PellToriFibreDimensionTwoDecidable | fibre-dimension-2 Pell-torus systems decidable | Siegel | AbcInequalityFields |
| PellFamiliesOverPolynomialRingsEffectiveUnlikelyIntersections | Prop 5: two Pell tori with one jet link decidable | Plane | AbcInequalityFields |
| BilinearThreeLeftUnknownsUnderAnnouncedHeights | CURVE ≤_T RANK(Q) for the BLIN_3 curve oracle | Plane | AbcInequalityRationals |
| EffectiveOrbifoldMordellAndNonSpecialSurfaces | Thm 3: affine surfaces with a fibration over a curve whose Campana orbifold base is of general type are decidable, with no rank oracle | AbcInequalityFields + Plane | AbcInequalityFields alone |
| SpecialStrataOfThreeProductAndBilinearSystems | BLIN_3 ≤_T LOGRAT_special ⊕ RANK | abc + Plane + LogarithmicHeights.Special | AbcInequalityFields + LogarithmicHeights.Special |

Status: PROVED as a reduction (Theorem 1 substituted into each proof).

Weakest step: the check that each package uses the curve statement only through computability. This was done from
the statement tables and proof outlines, not line by line. If any package used the specific explicit shape of the
`Plane` bound (for example a uniform height bound in terms of the height of a plane model), that use would need
the announced statement itself. None of the headline results listed needs more than computability.

## 4. The dependency web

**Tier 0: abc as announced.** AbcInequalityRationals; AbcInequalityFields; AbcInequalityRelative; Szpiro*
(⇐ abc).

**Tier 1: known consequences of abc.** These are KNOWN-IMPLICATIONS with the explicit constant, so the announced
statements on the right are redundant for decidability:
- effective Mordell: Elkies; decidability content of `Plane`, `PlaneGenus`, MordellPlaneCurves;
- effective Siegel: Surroca; decidability content of `AllDegrees.Siegel`;
- effective Roth over number fields: Bombieri 1994, van Frankenhuysen; the r = 2 part of EffectiveSubspace /
  EffectiveRoth;
- effective orbifold Mordell: Smeets for the qualitative form, made explicit in EffectiveOrbifoldMordellAndNonSpecialSurfaces;
- Erdős–Woods for 3-term exceptions: Langevin; explicit in SuccessorCoprimalityAndSquaresUnderAnnouncedBounds;
- powerful and squarefree values: Granville; PowerfulPolynomialValuesDecidabilityBoundary;
- the Pasten–Vidaux input for Diophantine definitions of Z: HilbertTenthQuadraticFieldsUnderAnnouncedAbc,
  MultiquadraticFieldsHilbertTenthUnderAnnouncedAbc.

**Tier 2: announced statements NOT derivable from abc by any known argument.** Results that use them are
conditional on them, not on abc:
- BombieriLangHeights (`ProjectiveHeights.Special`, `LogarithmicHeights.Special`), BombieriLangConjecture,
  UniformBombieriLang, VojtaConjecture: Lang–Vojta for varieties of dimension ≥ 2, Büchi;
- EffectiveSubspace in dimension ≥ 3, SkolemProblem, SkolemPositivity, FourTermEquation (an n-term abc,
  not a consequence of abc), EffectiveFaltingsCosets, PolynomialValues (`FewValues`);
- ZilberPinkConjecture, ZilberPinkHeights, TorsionConjecture, LangSilvermanConjecture (HeightGap),
  UniformMordellCount*, ExtendedRiemannHypothesis.

**Tier 3: external hypotheses and walls.**
- RANK, the computability of Mordell–Weil ranks;
- Bhargava–Burungale (BB, assumed);
- Mazur–Rubin (finite 2-primary Sha, for some field families).

**Classification of the 28 packages of rounds 1 and 2:**
- **(A) abc essential, abc alone suffices (with Theorem 2):**
  - EffectiveOrbifoldMordellAndNonSpecialSurfaces;
  - PowerfulPolynomialValuesDecidabilityBoundary;
  - SuccessorCoprimalityAndSquaresUnderAnnouncedBounds (the Erdős–Woods part);
  - TwoUnknownEquationsAndMordellWeilRanks (+ RANK over fields);
  - SolutionCountLadderOnCurveFibres;
  - PolynomialRingsOverNumberFieldsCurveFibres (+ RANK);
  - PellToriFibreDimensionTwoDecidable;
  - the CURVE part of BilinearThreeLeftUnknownsUnderAnnouncedHeights (+ RANK);
  - Prop 5 of PellFamiliesOverPolynomialRingsEffectiveUnlikelyIntersections.
- **(B) abc + BB:**
  - HilbertTenthQuadraticFieldsUnderAnnouncedAbc;
  - MultiquadraticFieldsHilbertTenthUnderAnnouncedAbc.
- **(C) abc + a Tier-2 statement:**
  - SpecialStrataOfThreeProductAndBilinearSystems (LogarithmicHeights.Special);
  - BilinearThreeLeftUnknownsUnderAnnouncedHeights, the LOGRAT part.
- **(D) unconditional results about the abc mechanism:**
  - UniformDefinitionsOfIntegersAndInfiniteAlgebraicFields (no uniform Diophantine definition of Z; Q^ab
    obstruction).
- **(E) no abc input:**
  - Tier-2 Lang–Vojta: PointsOffSpecialSubvarietiesDecidable, ThreeUnknownEquationsDecidableOutsideDegreeThree,
    BuchiProblemUniformOverNumberFields, the Büchi part of SuccessorCoprimalityAndSquaresUnderAnnouncedBounds;
  - exponential / recurrence: AnnouncedSkolemAndPositivityStatementsConsistency,
    FixedBaseExponentialEquationsAndPellToriDecidability, DivisibilityBetweenRecurrenceTermsUnderAnnouncedSubspace,
    VariableExponentFourTermEquationsUnderAnnouncedBound, BinaryPolynomialValueSetsAndTheLewPoonenQuestion,
    EffectiveMordellLangForFinitelyGeneratedGroups;
  - ERH: ProductPellArtinHypothesisUnderAnnouncedERH, ProductPellArtinHypothesisFromAnnouncedERH;
  - Zilber–Pink / torsion / heights: PellFamiliesOverPolynomialRingsEffectiveUnlikelyIntersections (case (a)),
    PellFamiliesWithJetConditions, AnnouncedZilberPinkForTori, UniformityStatementsFunctionFieldsAndInfiniteExtensions,
    AnnouncedHeightLowerBoundsTorsionAndRanks.

## 5. The walls (where abc stops), with the exact obstruction

**Wall 1. Ranks (genus one).** Every abc-route over Q or K ends ≤_T RANK, and RANK(K) ≤_T D_2(K) holds unconditionally.
So under abc, D_2(K) ≡_T RANK(K) exactly (Corollary 1.1). No announced file bounds a regulator from above, and every
announced point statement is a lower bound or a count (AnnouncedHeightLowerBoundsTorsionAndRanks). Rational points
on genus-one fibres, BLIN_3's curve oracle, and PR_1(K) all sit exactly here.

**Wall 2. Campana-special and log Calabi–Yau.** Every known abc argument reaches a variety only through a map to a
hyperbolic orbifold curve (P¹ minus three points after Belyi; orbifold bases of general type). This is a statement
about the available mechanism, not a proved limitation. For surfaces:
- a surface whose Campana core is a curve of general type is decided by abc alone (Theorem 2, row 7);
- a surface of (log) general type needs Lang–Vojta (Tier 2);
- a special surface is reached by nothing announced.
Every H_3 surface stratum (log CY, SpecialStrataOfThreeProductAndBilinearSystems) is special, and so are:
- x³ + y³ + z³ = k (ThreeUnknownEquationsDecidableOutsideDegreeThree);
- the Euclidean type (2, 2) of powerful values (PowerfulPolynomialValuesDecidabilityBoundary);
- κ̄ = 0 log K3 and log Enriques surfaces.
Consequence for thresholds: under abc, ν(Z) ≥ 3, and ν(Z) ≥ 4 holds iff integral points on log-special surfaces in
A³ are decidable, a class containing sums of three cubes.

**Wall 3. Infinite algebraic fields.** Over Q^ab every elliptic curve over Q has infinite rank and Northcott fails. The
announced uniform abc carries an additive root-discriminant term that is provably unavoidable
(MultiquadraticFieldsHilbertTenthUnderAnnouncedAbc, UniformDefinitionsOfIntegersAndInfiniteAlgebraicFields), so the
Pasten–Vidaux mechanism cannot reach Q^ab. The torsion statement lives over K·Q^CM, whose theory is decidable, so it
gives nothing there either.

**Wall 4. Number fields of degree ≥ 3 without a rank-stable Weil-restricted abelian variety.** abc_K plus BB needs one
positive-rank, rank-stable Weil-restricted abelian variety over Q. That is a rank statement (wall 1 again).

**Wall 5. Finite-fold definitions.** The exact levels of Inf(Q) and Inf(O_K) need a finite-fold Diophantine definition
of Z. The abc + BB definitions are infinitely-fold. OPEN.

**Wall 6. Non-abc frontiers, listed for completeness:**
- uniform Skolem modulo u_m (divisibility of recurrence terms);
- multi-parameter Zilber–Pink recursion;
- Masser–Zannier case (b) with higher jets (additive extensions);
- entire functions O(C) (transcendental).

## 6. Consequences for the Manin / decidability project

| Project object | Status before the announcement | Status now | What it rests on |
|---|---|---|---|
| Two unknowns over Z, N (ν(Z), ν(N) ≥ 3) | open | decidable; 3 ≤ ν(Z) ≤ 11, 3 ≤ ν(N) ≤ 9 | AbcInequalityRationals alone (Cor. 1.1) |
| Two unknowns over Q, K | open | ≡_T RANK | abc alone; unconditional ≥_T |
| ν(Z) ≥ 4 | open | ⟺ log-special A³ surfaces decidable | wall 2 |
| C[z], K[z] generic fibre dimension ≤ 1 | conditional on function-field Mordell | over K: ≡_T RANK(K) | abc + RANK |
| Pell tori over k[z], fibre dimension 2 | conjecture | decidable | abc alone (was Siegel) |
| Masser–Zannier Pell families | finite (MZ) | case (a) computable; case (c) with jets decidable unconditionally; case (b), one value condition | ZP + Torsion; none; ZP; no abc |
| Product × Pell | Lucas branches decided; non-Lucas needs (H) | non-Lucas decidable | ERH, no abc |
| H_3 three-product systems | OPEN | OPEN: every surface stratum log CY | wall 2 |
| BLIN_3 | residual curve case open | ≤_T LOGRAT_special ⊕ RANK | abc + LogarithmicHeights.Special |
| Powerful values F(t) = x²y³, m-full | open | all root types decided except Euclidean (2, 2) | abc alone; (2,2) OPEN |
| Affine surfaces, orbifold-GT fibration | open | decidable, no rank oracle | abc alone |
| Solution-count ladder, curve fibres | Π₃ in general | finite-fold Π₁; counts computable | unconditional; counts on abc alone |
| Inf(Q), Inf(O_K) exact levels | open | open | wall 5 |
| H10 over quadratic, multiquadratic fields | open | Z Diophantine, 1-complete | abc_K + BB |
| H10 over cubic / S_n / Q^ab | open | open | walls 3, 4 |
| Erdős–Woods, (N, S, ⊥) | level 0^(ω) | level unchanged; explicit EW window | AbcInequalityRationals at n = 1 |
| Thresholds 99 / 107 / 214, 3 ≤ m* ≤ 99, 11 unknowns | project counts (unaudited) | consistent; no conflict | all completeness constructions use log-special fibres of dimension ≥ 2 |
| Entire functions, mapping degree sets, continuous sections | — | untouched | transcendental / topological |

## 7. Reverse direction: what the project says about the announcement

1. The announced curve statements add nothing to the announced abc for decidability (Theorem 1). They may still
   carry sharper explicit bounds, which were not compared.
2. The root-discriminant term in AbcInequalityFields cannot be removed in any form that is uniform over all number
   fields of all degrees and still makes Pasten–Vidaux work over Q^ab: the Q^ab failure is independent of the
   constant.
3. No announced abc consequence contradicts a project completeness result. A computable height bound on all
   finite-fold equations would contradict Π₃-completeness, but abc-derived bounds stop at curves and at orbifold-GT
   fibrations, whose fibres are curves.
4. The announced Skolem cut 7 = ⌈2π⌉ and the exclusion of the Ouaknine–Worrell hard shape are consistent. This is
   independent of abc.

## 8. Open questions (abc-centred)

1. Does AbcInequalityRationals alone (not abc over K) suffice for any of the field results in (B)? The Pasten–Vidaux
   argument applies abc to elements of K; it is not clear that rational inputs suffice even for quadratic K.
2. Under abc: is the class of surfaces decided by abc alone (Campana core a general-type orbifold curve) recursively
   recognisable from equations? If so, the abc-decidable surface class is decidable as a class.
3. Is there an abc-only route (no Lang–Vojta) to any κ̄ = 2 surface stratum of the project, for example through a
   finite étale cover with a general-type orbifold fibration?

## 9. Update: the abc-centred series (ten further packages)

Each item keeps the status given in its own package. "Conditional" means conditional on the named announced
statement (released without proof). Nothing in this section is re-proved here.

### 9.1 Classification (classes A–E of Section 4)

**A. abc essential, abc alone suffices.**
- **PowerfulPellCoordinatesInProductSystems** (AbcInequalityRationals; Thm 3 uses AbcInequalityFields).
  - Pell solutions with a powerful coordinate are bounded by 32 d⁷ tower(3, 126)⁸; qualitatively KNOWN-IMPLICATION
    (Ribenboim–Walsh).
  - In the family "Pell conic + monomial coordinate", abc is essential exactly when the exponents are ≥ 2 with
    gcd 1. That needs 5 products.
- **ConsecutiveAndThreeTermPowerfulNumbersUnderAnnouncedAbc** (AbcInequalityRationals).
  - Erdős–Mollin–Walsh triples are bounded.
  - x − y = k with fullness types (m₁, m₂) has finitely many solutions unless (2, 2).
  - Hyperbolic fullness types in a + b = c are uniformly bounded by tower(3, 582)^1764.
- **VariableExponentFermatAndPillaiEquationsUnderAnnouncedAbc** (AbcInequalityRationals; number fields via
  AbcInequalityFields).
  - Pillai's equation is bounded in all four unknowns.
  - Fermat–Catalan has an explicit bound.
  - Beal's conjecture is equivalent to the absence of a primitive solution with z^r ≤ 2^(144·2^(2^222)): a finite
    check, conditional on the announced inequality.
  - Signature spectra are ≡_T the Euclidean cells.
- **ThreeTermExponentialEquationsAndRadicalDefectUnderAnnouncedAbc** (AbcInequalityRationals / Fields).
  - Monomial three-term equations with radical defect < 1 have bounded, Presburger solution sets, which are inert in
    systems.
  - The exact abc-blind residue is four patterns: active exponent 1, two squares, spherical, Euclidean.
- **NPCertificatesForAbcDecidableEquations** (abc over Q, or degree-uniform abc over fields). The following have
  polynomial-size solutions and so lie in NP:
  - S-unit equations;
  - Thue–Mahler equations with the form and the primes in the input;
  - superelliptic integral points;
  - Mordell curves;
  - Weierstrass curves (Hall–Lang exponent 577);
  - the triangle class.

  Fixed-|S| S-unit equations over Q are in P. In Pell type no polynomial height bound exists (KNOWN, Lagarias).
- **IntegerPolynomialRingsCurveFibresUnderAnnouncedAbc** (AbcInequalityRationals / Fields).
  - H10 over Z[z] with curve fibres is decidable with no rank oracle.
  - H10 over O_{K,S}[z] with curve fibres is decidable uniformly.
  - 2 ≤ μ(Z[z]) ≤ 11.
  - Unconditionally, PR_1(Z[z]) ≤_T "rational points on genus ≥ 2 curves over Q".
- **PowerfulValuesOfQuadraticsAndPellSeeds**, Thm 4(a) (AbcInequalityFields): one-unknown m-full systems are
  decided except exactly the powerful values of one quadratic.

**B. abc + Bhargava–Burungale (+ Mazur–Rubin).**
- **PrimeDegreeFieldsAndTheReachOfRankStability**: Z is Diophantine in every prime-degree field and in composita
  whose prime steps intersect in Q.
  - Quadratic steps reach exactly the multiquadratic fields (PROVED).
  - Reach forces every Galois subfield to be abelian of squarefree exponent (PROVED).
  - Unreachable by the method: cyclic ℓ^n (n ≥ 2), non-biquadratic quartic, S_3-sextic, composite S_n / A_n.

**D. Unconditional results about the abc mechanism.**
- **OrbifoldFibrationsOfThreeProductSurfaces.**
  - Every fibration of an H_3 surface with general-type orbifold base has multiplicities ≤ 2, inf = gcd, and at most
    two double fibres, and is decided by Baker's method.
  - Product × Pell (all parameters) and generic full pencils have no such fibration.
  - So the set of H_3 surface strata decided by abc but not unconditionally is EMPTY.
- **PowerfulValuesOfQuadraticsAndPellSeeds** (main part).
  - A quadratic is powerful somewhere iff a good Pell seed exists.
  - The exact obstruction is of Ankeny–Artin–Chowla type.
  - There is a decidable Richaud–Degert criterion.
  - Local–global is OPEN.
- **FiniteFoldDefinitionsOfIntegersUnderAnnouncedAbc.** The witness components of any finite-fold definition of
  an infinite set of S-integers satisfy:
  - dimension ≥ 2 and dense K-points;
  - no curve with infinitely many K-points;
  - pencil-integral, with fibres of genus ≥ 1.

  These conditions are unconditional. Under abc, no witness fibration has a general-type orbifold base. Also:
  - the abc-based definition of Z in Q (Kozachinskiy, Pasten and Vidaux; also needs finite 2-primary Sha and Dickson)
    is infinitely-fold, for four reasons abc cannot affect;
  - a finite-fold definition ⇔ finite-fold DPRM ⇔ a finite-fold elliptic index graph.

### 9.2 Walls, sharpened

- **Wall 1 (ranks).**
  - Integral coefficients remove the wall in two places, both on abc over Q alone: D_2(Z) versus D_2(Q) ≡_T RANK(Q),
    and PR_1(Z[z]) versus PR_1(Q[z]) ≡_T RANK(Q).
  - The Euclidean cells of variable-exponent generalised Fermat reduce to genus-one twists with j = 0 and j = 1728;
    they contain Sylvester's cube-sum problem.
  - On the field side, everything beyond prime-degree composita needs a rank-stability statement that is not of
    cyclic prime-degree type. No announced statement concerns ranks.
- **Wall 2 (Campana-special).**
  - For H_3 surfaces the wall is exact. Non-special H_3 surfaces are already decided unconditionally (Baker); no H_3
    surface has log general type. So abc adds nothing, and the special ones remain OPEN.
  - The abc-blind residue of exponential three-term equations is the four patterns of 9.1.
  - The Euclidean cell of powerful values of a quadratic is reduced to Pell seeds with an exact obstruction.
  - The first product count at which abc is essential is 5 within the Pell-plus-monomial family; whether 4 occurs is
    OPEN.
- **Wall 3 / Wall 4 (fields).**
  - Wall 4 is now located exactly: prime-degree fields and their admissible composita are reached.
  - The unreachable list is explicit (9.1 B).
  - Q^ab is unchanged.
- **Wall 5 (finite-fold).**
  - The geometry of witnesses is pinned down (9.1 D).
  - The single missing piece for Inf(Q) Π₂-completeness is a finite-fold squaring graph {(nP, n²P)} on a rank-1
    elliptic curve.
  - Inf(Q) and Inf(O_K) stay OPEN.
- **Exponential side.** abc moves neither bound on ν_exp. The open cell above fibre dimension 2 is the
  active-exponent-1 pattern or a four-term equation, and abc is blind to both.
- **Complexity.** Every abc-decidable fragment with a single hyperbolic abc identity is in NP (coNP for
  non-solvability). Pell-type fragments are decidable but have exponentially long minimal solutions. NP-hardness is
  OPEN.

### 9.3 Additions to the consequence table (Section 6)

| Project object | Status now | Rests on |
|---|---|---|
| H_3 surface strata | non-special ones decided unconditionally; special ones OPEN; abc adds nothing | unconditional (Baker) |
| Product × Pell with a powerful Pell coordinate | decidable, explicit bound polynomial in d | AbcInequalityRationals |
| Powerful values of one quadratic (the (2,2) cell) | reduced to Pell seeds; local–global OPEN | unconditional reduction |
| Consecutive powerful numbers, fullness types in a + b = c | explicit finite outside Euclidean / spherical types | AbcInequalityRationals |
| Pillai, Fermat–Catalan, Beal | explicit bounds; Beal ⇔ finite check | AbcInequalityRationals |
| H10 over Z[z], O_{K,S}[z], curve fibres | decidable, no rank oracle; 2 ≤ μ(Z[z]) ≤ 11 | abc alone |
| H10 over prime-degree fields and their composita | Z Diophantine, 1-complete | abc_K + BB + Mazur–Rubin |
| Finite-fold definitions of Z | witness geometry forced; reduced to a squaring graph | unconditional + abc |
| Complexity of the abc-decidable fragments | NP / coNP / #P; fixed-S S-unit in P | abc |

### 9.4 Reverse direction

None of the ten packages finds a conflict with an announced statement or with a project completeness result. Every
known infinite family of powerful / Fermat-type solutions lies at Σ 1/m_i ≥ 1, where the announced inequality is
vacuous. The density of integral points on product × Pell agrees with the absence of a general-type orbifold
fibration.

### 9.5 Open directions not yet worked

- **First-order theories.** abc and definability: (N, +, powerful numbers), (Z, +, k-th powers), (N, +, rad); exact
  levels.
- **Hall, Szpiro and Frey curves against the genus-one wall.** Anything short of ranks: generator heights in
  families, rank-stable families; consequences for genus-one strata of BLIN_3 and H_3.
- **The Campana-special wall in dimensions 2 and 3.** Orbifold base changes; log K3 and log Enriques surfaces with
  orbifold structures.
- **abc and Manin-type counting.** Squarefree and powerful counts; density of solvable fibres; degree sets and
  product thresholds.
- **Recognising the abc-decidable surface class from equations.**
- **abc-only access to κ̄ = 2 strata through finite étale covers.**
- **abc over Q versus over number fields.** Includes the relative slope-one and slope-two forms for towers of fields.
- **The Euclidean cells.** Sylvester cube sums and quartic twists a x² + b y⁴ = c z⁴: decide them in families, or
  prove them RANK-complete.
- **Four-term substitutes for abc.** Variable-exponent equations such as x^p + y^q + z^r = w^s.
- **The active-exponent-1 pattern.** Divisibility with S-unit cofactors.
- **Local–global for powerful values of quadratics.** Includes a number-field seed theorem.
- **Projective Euclidean fullness types:** (2,2,2,2), (3,3,3), (2,4,4), (2,3,6).
- **Product systems.**
  - Is there an H_4 instance where abc is essential?
  - Three- and four-dimensional H_3 strata.
  - Campana conditions on the product × Pell surface.
- **NP-hardness inside the abc-NP class.** S-unit equations with |S| in the input.
- **Explicit elementary bounds on the Belyi route.**
- **Field method.**
  - Unconditional cyclic-cubic rank stability.
  - The gap between the necessary Galois-subfield condition and the prime-step criterion.
  - Non-prime-degree stability.
- **Curve-sparse pencil-integral varieties.** Their existence is needed by any finite-fold definition of Z.
- **The finite-fold squaring graph on a rank-1 elliptic curve.**
- **Function rings.**
  - The Euclidean powerful cell over k[z] versus Z.
  - Fibre dimension 2 over Z[z] and O_K[z] under abc.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. N. Elkies (ABC implies
Mordell); A. Surroca (Siegel's theorem and the abc conjecture); G. V. Belyi; A. Baker, J. Coates; D. Poulakis,
E. Voskos, P. Alvanos, Yu. Bilu; E. Bombieri; M. van Frankenhuysen; A. Smeets; F. Campana; M. Langevin; A. Granville;
J. Oesterlé, L. Szpiro; H. Pasten, X. Vidaux; M. Bhargava, A. Burungale; B. Mazur, K. Rubin; Z.-W. Sun;
Yu. Matiyasevich. Further cited in Section 9: P. Ribenboim and G. Walsh; P. Erdős, R. Mollin and H. Walsh; S. S. Pillai; N. C. Ankeny, E. Artin and S. Chowla; C. Richaud and G. Degert; J. Lagarias; A. Kozachinskiy; J. J. Sylvester; A. Pethő; T. N. Shorey and C. L. Stewart; R. C. Mason and W. W. Stothers.
