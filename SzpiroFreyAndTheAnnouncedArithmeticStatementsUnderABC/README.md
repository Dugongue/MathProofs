# Szpiro, Frey curves and the announced arithmetic statements under abc

**Status: conditional on the form of abc named in each row (abc over Q, effective abc over Q, uniform abc over number fields with discriminant term, effective modified Szpiro); Theorem 3 additionally assumes the Birch–Swinnerton-Dyer conjecture for the curve in question. The barrier statements of §5 are proved facts about function fields, used as a model; they are not independence theorems. Informal, not independently audited.**

In December 2026 a list of arithmetic statements (effective Mordell, sharp Mordell, Vojta, Bombieri–Lang, Szpiro, Shafarevich-type bounds, ERH, …) was announced without proofs, and a series of earlier packages of this repository drew consequences from them, labelled conditional. This package asks: **if abc itself is a theorem, which of those inputs become theorems, which packages therefore rest on abc alone, and what stays out of reach?**

## Results

| # | Statement | Hypothesis | Status |
|---|---|---|---|
| 1 | Dependency table: effective Mordell and effective Siegel over K, Vojta's inequality for curves (bounded-degree algebraic points), Szpiro and modified Szpiro, Hall (weak), Lang's height lower bound, polynomial bounds for elliptic curves of given conductor, absence of Siegel zeros for imaginary quadratic fields, infinitely many non-Wieferich primes, Erdős–Woods | the abc form named per row | literature implications, collected and matched to the repository |
| 2 | Of the announced-statement packages, those using only curve-level or elliptic-curve inputs now rest on abc alone; those using Lang–Vojta or Bombieri–Lang in dimension ≥ 2 do not | as in row 1 | classification |
| 3 | abc + BSD(E): E(Q) has a basis of canonical height ≤ N^C (C absolute), and #Sha(E) ≪_ε N^{3/4+ε} in rank 0 (≤ N^C in general); so Mordell–Weil and the genus-one core Γ become explicitly computable with polynomial height bounds | effective modified Szpiro (⇔ abc) + BSD | proved conditionally |
| 4 | The special cores stay untouched: Γ needs Sha information; Δ (log Calabi–Yau) admits no fibration with general-type orbifold base, so the abc-based orbifold Mordell never applies | — | proved (Δ part); Γ part is the barrier of row 5 |
| 5 | Function-field barrier: over C(t) abc is a theorem (Mason–Stothers) while Sha of elliptic curves attached to elliptic K3 surfaces is infinite; over F_p(t) ranks are unbounded. So no argument using only the abc inequality and the shared formalism can give Sha-finiteness or rank bounds | — | proved facts used as a model barrier |
| 6 | ERH and weak BSD: abc yields only the absence of Siegel zeros for imaginary quadratic characters (Granville–Stark); the twisted-Chebotarev route to ERH and every weak-BSD route remain where they were | uniform abc over number fields | status statement |

## 1. The forms of abc used

- **abc_Q:** for each ε > 0, max(|a|, |b|, |c|) ≪_ε rad(abc)^{1+ε} for coprime a + b = c.
- **effective abc_Q:** the same with a computable constant C(ε).
- **abc_K (uniform, Vojta's form):** for a number field K of degree d and (a : b : c) ∈ P¹(K) with a + b = c, h(a : b : c) ≤ (1 + ε)(N_S^{(1)} + log|D_K|/d) + C(ε, d), with N^{(1)} the truncated counting function at the primes where a, b, c are not coprime units. Masser (2002) shows the coefficient of the discriminant term cannot be 1 in the discriminant-only form; every use below puts ε on the whole right-hand side, which Masser's examples do not contradict (as recorded in VojtaBoundedDegreeClausesOnCurvesAndUniformity `37c77f5`).
- **(modified) Szpiro:** for E/Q with conductor N, |Δ_min| ≪_ε N^{6+ε}; modified: max(|c₄|³, c₆²) ≪_ε N^{6+ε}. Oesterlé: modified Szpiro ⟺ abc_Q. Szpiro alone gives abc with exponent 6/5 in place of 1.

## 2. Theorem 1: the dependency table

| Input used in the programme | Implied by | Reference |
|---|---|---|
| Effective Mordell over K (computable height bound for K-points on curves of genus ≥ 2) | effective abc_K | Elkies 1991 (Belyi map + abc on its values) |
| Effective Siegel over K (integral points on affine curves) | effective abc_K for genus ≥ 2; unconditional Baker, Baker–Coates for genus ≤ 1 | Elkies; Surroca; Baker–Coates |
| Vojta's inequality for curves, algebraic points of bounded degree, with discriminant term | abc_K uniform over number fields (Vojta's "more general abc") | Vojta 1998; van Frankenhuijsen 2002 |
| Szpiro over Q and over K | abc_Q, abc_K | Oesterlé; the slope identity in AnnouncedVojtaAbcSzpiroRothRedundancies `f03ccab` |
| Hall's conjecture, weak form |x³ − y²| ≫_ε |x|^{1/2−ε} (x³ ≠ y²) | abc_Q | classical; clause reading in SharpMordellClausesAbcHallAndOptimality `986c49a` |
| Integral points on y² = x³ + k bounded polynomially: |x| ≪_ε |k|^{2+ε} for coprime x, y and |k|^{4+ε} in general | abc_Q | derivation below |
| Lang's lower bound ĥ(P) ≫ log|Δ_min| for non-torsion P, and #(integral points on quasi-minimal models) ≪ C^{1+rank} | Szpiro (⇐ abc_Q) | Hindry–Silverman 1988 |
| Elliptic curves of conductor N have minimal models with O(log N)-bit coefficients | effective modified Szpiro (⇐ effective abc_Q) | used in ExistenceOfEllipticCurvesWithGivenConductorIsInNP `225d2b6` |
| No Siegel zero for L(s, χ_D), D < 0; effective h(D) ≫ |D|^{1/2}/log|D| | uniform abc_K over imaginary quadratic fields | Granville–Stark 2000 |
| Infinitely many non-Wieferich primes (base 2) | abc_Q | Silverman 1988 |
| Erdős–Woods (k-tuples determined by radicals) | abc_Q | Langevin |
| Fermat–Catalan finiteness; Pillai with all exponents unknown | abc_Q (effective for bounds) | Darmon–Granville; VariableExponentFermatAndPillaiEquationsUnderAnnouncedAbc `86643e0` |

*Derivation of the Mordell-curve row.* Let y² = x³ + k with |x|³ ≥ |k| (otherwise |x| < |k|^{1/3}). Put g = gcd(x³, y²); g | k. The triple x³/g − y²/g = −k/g is coprime with radical at most |x||y||k| and with |y| ≤ 2|x|^{3/2}. Its largest term is ≥ |x|³/g ≥ |x|³/|k|. abc gives |x|³/|k| ≪_ε (2|x|^{5/2}|k|)^{1+ε}, so |x|^{1/2−3ε} ≪ |k|^{2+ε}, i.e. |x| ≪_ε |k|^{4+ε}. If gcd(x, y) = 1 then g = 1 and the same computation gives |x| ≪_ε |k|^{2+ε}. ∎

## 3. Theorem 2: which announced-statement packages now rest on abc alone

**Rest on abc alone (curve-level or elliptic inputs only).** The eight packages already moved onto abc in AnnouncedAbcCrossoverIndexAndDependencyWeb (`a6fca3b`, republished `5446b10`), including the two-unknown and integer-polynomial-ring results; the curve-core closure QS4SigmaCoreAbcEffectiveMordellSiegel (`e27b48c`); the Hall, Szpiro and genus-0 clauses of SharpMordellClausesAbcHallAndOptimality (`986c49a`); the conductor results of `225d2b6`; the Szpiro-from-abc readings of `f03ccab`; the bounded-degree curve clauses of `37c77f5` (via Vojta 1998, under the Masser caveat of §1); effective orbifold Mordell and its corollaries (EffectiveOrbifoldMordellAndNonSpecialSurfaces `7a1145e`, which already uses explicit abc over number fields); the two curve-level packages of this round (PerfectCuboidFacesAndGeneralizedHumbertCurvesUnderABC `16a61e1`, ClosingAlgebraUnderABCAndTheBuchiTestOfConjectureD `81d2d2f`).

**Do not rest on abc (need Lang–Vojta / Bombieri–Lang in dimension ≥ 2).** IntegralPointsInManyUnknownsUnderAnnouncedLangVojta (`176b977`) and GenericHyperbolicEquationsUnderAnnouncedHeights (`fca1cf8`); CampanaPointsOnPlaneOrbifoldsInSixProductSystems (`881b40f`) and TruncatedVojtaOnLogCalabiYauProductStrata (`077893c`) in their surface parts; LangExceptionalSetOfGeneralTypeHypersurfaces (`3eac17b`) and BoundedDegreePointsAndDensityDegreeSetsOfHypersurfaces (`3db2d4e`); UniformBombieriLangCountSpectraBeyondCurves (`291abe1`) and ProductSystemsBandUnderUniformBombieriLang (`a4bb319`); the conditional half of RationalPointsOnGeneralTypeVarietiesDimensionShift (`d8add96`); the special-core law's Theorem B (`46e6077`) beyond curves; RationalDistanceProblemsAndCuboidsModuloRanks (`441f39b`) for its surface reduction; BuchiProblemUniformOverNumberFields (`a2ae318`).

*Reason (the dividing line).* Every known route from abc to points on a variety X goes through a map from X, or from a curve on X, to P¹ ∖ {0, 1, ∞} whose fibres are controlled one curve at a time (Belyi, Elkies, Vojta 1998, orbifold bases). Such routes reach varieties fibred over curves with general-type orbifold base, symmetric products of curves (through bounded-degree points), and nothing that requires controlling the set of curves on a surface of general type.

## 4. Theorem 3: abc + BSD gives polynomial Mordell–Weil

**Theorem 3.** Assume effective modified Szpiro over Q (equivalent to effective abc_Q) and the BSD conjecture (rank and leading-term formula) for an elliptic curve E/Q of conductor N. Then (i) #Sha(E/Q) ≪_ε N^{3/4+ε} if r = 0, and #Sha(E/Q) ≤ N^{C} in general; (ii) E(Q) has a basis whose canonical heights are ≤ N^C for an absolute computable C; (iii) consequently Mordell–Weil generators, and the genus-one core Γ for torsors of E, are computable with height bounds polynomial in N.

*Proof.* BSD gives L^{(r)}(E, 1)/r! = Ω · Reg · #Sha · ∏c_p / #E(Q)_tors². Modularity makes L(E, s) entire with the functional equation, and the convexity bound (with Cauchy's estimate on a circle of radius 1/log N) gives |L^{(r)}(E, 1)/r!| ≪_ε N^{1/4+ε}. The real period satisfies −log Ω ≤ (1/12) log max(|c₄|³, c₆²) + O(log log N) (comparison of the period lattice with the Faltings height), so modified Szpiro gives Ω ≫_ε N^{−1/2−ε}. With c_p ≥ 1 and #E(Q)_tors ≤ 16 (Mazur): Reg · #Sha ≪_ε N^{3/4+ε}. For r = 0, Reg = 1, which gives (i); for r ≥ 1 the lower bound Reg ≥ ∏λ_i / γ_r^r ≥ (c log N)^r / r^r ≥ N^{−O(1)} obtained below gives the general case. For (ii): Szpiro gives the Hindry–Silverman lower bound ĥ(P) ≥ c log N (c absolute, Szpiro ratio bounded) for every non-torsion P. By Minkowski's second theorem for the quadratic form ĥ on E(Q)/tors ≅ Z^r, the successive minima satisfy ∏ λ_i ≤ γ_r^r Reg with Hermite's γ_r ≤ r; since each λ_i ≥ c log N, λ_r ≤ r^r Reg (c log N)^{1−r} (when c log N ≥ 1; small N is a finite check). The rank satisfies r ≪ log N / log log N (2-descent: dim Sel₂ is bounded linearly in the number of primes dividing 2N), so r^r ≤ N^{O(1)}. A reduced basis has ĥ(b_i) ≤ r² λ_i. So the basis heights are ≤ N^{C}. (iii) Naive and canonical heights differ by O(h(j) + 1) = O(log N) under Szpiro, so the basis is found by a search with explicit bound; BSD also gives #Sha, which bounds the 2-primary part needed to decide Γ by descent (GammaCoreTorsorDescentAndMinimalShaInput `673fef7`). ∎

BSD alone already makes Mordell–Weil computable (Manin's conditional algorithm); the contribution of abc is the polynomial size of the bounds. The shape of (i) is that of Goldfeld–Szpiro (who obtain N^{1/2+ε} with a Lindelöf-type bound in place of convexity).

## 5. What abc does not reach

**Proposition 4 (Δ untouched).** Let V be the integral-point surface of the log quartic del Pezzo core Δ (log Calabi–Yau: K + H_∞ ∼ 0, IntegralBrauerManinForLogQuarticDelPezzo `b35f180`). V admits no fibration onto a curve with general-type orbifold base. Hence the abc-based effective orbifold Mordell (`7a1145e`) never applies to Δ, and no abc form known to us decides it.

*Proof.* A log Calabi–Yau pair has log Kodaira dimension 0, and pairs of log Kodaira dimension 0 are special in Campana's sense; a special variety admits no dominant map to an orbifold base of general type (Campana). ∎

**Proposition 5 (function-field barrier).** (i) Over C(t), abc holds (Mason–Stothers), as do effective Mordell (Manin, Grauert) and Szpiro-type bounds (Szpiro's theorem for function fields). (ii) For a non-isotrivial elliptic curve E over C(t) whose minimal elliptic surface S is a K3 surface, Sha(E/C(t)) ≅ Br(S) contains (Q/Z)^{22−ρ(S)}, which is infinite since ρ(S) ≤ 20. (iii) Over F_p(t), ranks of elliptic curves are unbounded (Shafarevich–Tate, Ulmer), while the abc inequality holds for triples that are not p-th powers.

*Consequence.* Any proof that abc implies finiteness of Sha, or a bound on ranks, must use something that is false for C(t) or F_p(t), such as finiteness of residue fields together with archimedean places. In particular the genus-one core Γ, which by `673fef7` needs exactly one Sha bound, is not expected to fall to abc. This is a model barrier, not a theorem of logic.

*Proof of (ii).* For an elliptic surface S → P¹ with a section, Grothendieck's description gives Sha(E/C(t)) ≅ Br(S), and for a complex surface Br(S) ⊇ (Q/Z)^{b₂ − ρ} (up to finite groups); b₂(K3) = 22 and ρ ≤ h^{1,1} = 20. ∎

**Proposition 6 (ERH, weak BSD, the arithmetic-Kodaira–Spencer line).**
- abc over imaginary quadratic fields removes Siegel zeros for the real characters χ_D, D < 0 (Granville–Stark), which is the exceptional-zero term in the twisted-Chebotarev formulation of ERH (TwistedStepanovBoundsEquivalentToERH `0c3dc0c`). Nothing else of ERH follows.
- Weak BSD (WeakBSDKnownConsequences `828e1ee`): the obstruction there is a rank-r regulator needing points and Sha; Theorem 3 needs BSD as an input, and abc contributes only bounds. No route reaches analytic rank ≥ 2.
- The arithmetic Kodaira–Spencer axiom is numerically equivalent to abc (ArithmeticKodairaSpencerSzpiroAbc `02300a0`). Under abc its numerical content is a theorem; the existence of the underlying object (a Frobenius or derivation structure on Spec Z) is not implied, and the obstructions of `15f4db4` and `ae37d79` stand. Parshin-type arithmetic Bogomolov–Miyaoka–Yau inequalities imply Szpiro and hence abc (slopes in ArakelovSlopesOfAnnouncedHeightAndParshinInequalities `5916368`); the converse is not known.

## 6. Frey curves

The Frey curve y² = x(x − a^p)(x + b^p) of a hypothetical Fermat solution has conductor dividing 2 rad(abc) and minimal discriminant of size (abc)^{2p}/2⁸, so its Szpiro ratio grows linearly in p. Szpiro (⇐ abc) therefore excludes Fermat solutions for large p, and its effective form gives an explicit p₀ (Frey; Serre; now superseded by Wiles). The same computation for generalized Fermat Frey curves gives Darmon–Granville style finiteness. In the language of the programme, Frey curves are the canonical witnesses that the Szpiro ratio is the right invariant: they convert a three-term relation into a curve whose arithmetic size is controlled by abc. This is the elliptic counterpart of the length-three closing relation (LengthThreeClosingRelationLaw `8d55ded`): a three-term cancellative relation is exactly where abc applies, and a curve is exactly where its consequences stop.

## 7. Open questions

1. Is there any rank-or-Sha statement over Q implied by abc that fails over C(t)? (Such a statement would break the barrier of Proposition 5.)
2. Under abc alone, is Γ decidable on a positive proportion of inputs beyond analytic rank ≤ 1? (Bhargava–Shankar-type averages are unconditional; abc's height bounds have not been combined with them.)
3. Which of the "do not rest on abc" packages of §3 can be moved onto abc by a fibration into curves with general-type orbifold base?

## 8. Credits and prior art

Masser and Oesterlé (abc); Szpiro; Oesterlé (modified Szpiro ⟺ abc); Elkies (ABC implies Mordell); Belyi; Surroca; Vojta (A more general abc conjecture, 1998); van Frankenhuijsen (abc implies Vojta's height inequality for curves, 2002); Masser (2002, discriminant term); Hall; Hindry–Silverman (1988); Silverman (Wieferich primes, 1988); Langevin (Erdős–Woods); Granville–Stark (abc and Siegel zeros, 2000); Goldfeld–Szpiro (bounds for Sha); Manin (conditional Mordell–Weil algorithm); Mazur (torsion); Minkowski, Hermite, Mahler (lattice reduction); Baker, Baker–Coates; Darmon–Granville; Frey, Serre, Ribet, Wiles; Mason, Stothers; Grothendieck (Brauer groups and Sha over function fields); Shafarevich–Tate and Ulmer (unbounded ranks over F_p(t)); Campana (special varieties). The announced statements are cited as announced, statements only. Earlier repository packages are cited by commit and are informal and unaudited.
