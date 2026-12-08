# The Manin programme under abc (index)

**Status: index of twelve packages. Every result is conditional on the form of abc named in its row, and on further hypotheses named separately (BSD, Sha finiteness, Bombieri–Lang, GRH, a Diophantine definition of Z in Q). No result here is unconditional unless marked "uncond.". The status of any claimed proof of abc is not discussed; abc is used only as a hypothesis. Informal, not independently audited.**

> **Corrections (2026-12-08).** (1) "2 ≤ d(Z) ≤ 8": the upper bound came from Matiyasevich's nine-unknown theorem, which is over the nonnegative integers. The justified bound is d(Z) ≤ ν(Z) − 1 ≤ 10 (Sun's eleven unknowns over Z), so 2 ≤ d(Z) ≤ 10 under effective abc. (2) "m\*(H) ∈ [3, 107]" is out of date; the bound is 99 (`dee84cd`, same conditional input). (3) §4 lists "BLIN₂ ∈ NP (its Pell branch)" as open under abc. The Pell branch is in NP unconditionally (`c7a092c`, Result 3; Lagarias). What abc alone does not reach is the branch of Thue forms of unbounded degree. The cubic branch needs only effective abc over Q, and BLIN₂ is NP-complete under polynomial Thue height bounds. (4) "Conjecture D" in §5 is refuted in its Z-form under BL(X₈) and replaced by D\*. (5) §4 calls G1 "equivalently uniform effective finiteness of Sha[2^∞]". Only one direction holds: G1 is Turing-equivalent to computing Mordell–Weil ranks (`afb184d`), which also follows from the rank part of BSD. Euclidean three-term relations reduce to G1 (≤_T), and equivalence is not established (`174198e`). (6) The cuboid-face heuristic of `16a61e1` is about 1/16, not 1/32 (`0d4c0fd`). Details: ManinLawsAndAbcCorrectionsLedger, CubicThueAndTwoLeftUnknownSystemsUnderMinimalHypotheses.

The question for this round: assume abc is proved, and push the results of the programme (above all the ten laws indexed in LawsOfTheManinProgramme, `7787540`) as far as they go. What becomes decidable, what drops in complexity, which laws become sharp, and what stays open even under abc, and why.

## 1. Forms of abc used

| Name | Statement | Arithmetic level (from `19ca9cf`) |
|---|---|---|
| abc_Q (ineffective) | max(\|a\|,\|b\|,\|c\|) ≪_ε rad(abc)^{1+ε} | Π⁰₃ |
| effective abc_Q | the same with a computable C(ε) | Π⁰₂ (with the algorithm) |
| explicit abc | a concrete constant, e.g. Baker's 2004 form c < 1.2 N^{1+ε(N)} | Π⁰₁ |
| uniform abc_K (Vojta's form) | heights over number fields with a discriminant term, uniform in the degree | Π⁰₃ |
| effective modified Szpiro | max(\|c₄\|³, c₆²) ≪_ε N^{6+ε}, computable constant (⟺ effective abc_Q, Oesterlé) | Π⁰₂ |
| Mason–Stothers | abc over function fields (a theorem), used as the comparison world | — |

## 2. Packages

| Package | Commit | Main statement | abc form | Status |
|---|---|---|---|---|
| AbcCoreLawForDiophantineDecision | `ad51da3` | The special-core law (`46e6077`) with abc in place of Lang–Vojta. An orbifold Elkies lemma bounds the values of hyperbolic log-orbifold morphisms on integral points. Decidability holds on the abc-reducible class (towers of hyperbolic curve fibrations). abc-inert: log-special curves (so genus one), Campana-special varieties, and gcd-inert varieties (π₁ = 1, constant units, q = 0), which include every smooth surface in A³ transversal at infinity. Row-by-row boundary on the 16-row table | effective abc_Q; uniform abc_K for Q̄-fibrations | main theorems proved; some rows sketch or open |
| ManinDecidabilityMapUnderEffectiveAbc | `7c6bb1b` | Verdicts on 15 open questions. Decided: curves over Z, D₂(Z) (so ν(Z) ≥ 3), D₂(Q) ≡_tt G1, QS(4) ≡_tt Γ ⊕ Δ (Σ closed), curve closing loci of genus ≥ 2. Untouched: Γ, Δ, H₃, congruent numbers, three cubes, concurrence rows ≡ H10(Q), r* ∈ [3, 6], m*(H) ∈ [3, 107], ν(Z) ≥ 4. Analytic rings unaffected | effective abc_Q (+ named extra inputs per row) | proved except BLIN₃ (sketch) and band (open) |
| ThreeTermPowerRelationsUnderAbc | `cffdd89` | Explicit uniform Fermat–Catalan bound over every signature χ < 1 with variable exponents. Pillai with coefficients is bounded for (p, q) ≠ (2, 2). Signature trichotomy: hyperbolic decidable; Euclidean ≤_T G1; spherical unconditional. The length-three wall moves to "χ ≥ 1 or a common factor", and all four escape routes are realised | explicit abc / effective abc_Q | proved (finiteness classical; constants, trichotomy and crossing new) |
| EffectiveABCPutsHyperbolicThreeTermFamiliesInNP | `ec1326f` (fix `04bfb2a`) | Compression inequality for a x^p + b y^q = c. Perfect-power differences go from c.e. to NP; n! + A = y^m (contains Brocard) is in P; Mordell curves NEXP → NP; ELLCOND EXP → NP; SUNIT ∈ NP; THUE_d ∈ NP, which closes BLIN₂'s cubic Thue branch | effective abc_Q; uniform effective abc_K; effective modified Szpiro | Thms 1–5, 7, 8 proved; Thm 6 sketch |
| DividingLinesOfComplexityUnderABC | `db91ea4` | Lacunarity law: hyperbolic three-term families are in NP, and in P when the witness set is lacunary. abc gives no coNP and no drop below NP for any polynomial family of the repository. Six lines no form of abc crosses: Pell (2,2), four or more terms, Mordell–Weil, surfaces, imposed boxes, Σ⁰₁-completeness. The Belyi line is crossed for decidability only | effective abc_Q; immovability uncond. | proved / observation / estimate |
| ExplicitABCCertificateBounds | `4f97ed0` | Baker's explicit form gives concrete certificate bounds: Mordell curves log\|x\| ≤ 48 log\|k\| + 7.2·10¹², and n! + A = y^m ⇒ n ≤ max(6000, 5 log\|A\| + 2), so Brocard's equation has n ∈ {4, 5, 7} given the published search. 6/5 barrier at signature (2,3) | explicit abc (Baker 2004) | proved; Brocard completion cites a published search |
| ABCLogicalStrengthAndDecisionBarrier | `19ca9cf` | Arithmetic levels of every form of abc. Effective abc ⟺ the exception bound m(ε) is computable. **Soundness barrier: no true form of abc makes decidable any problem provably ≥ H10(Z).** Finite-fold barrier: under effective abc, a finite-fold representation of a non-computable set has its undecidability on fibres of dimension ≥ 2 | all forms, per statement | proved; degree of m open |
| UniformABCCurvesNumberFieldsAndTowers | `c7e14e1` | Under uniform effective abc_K, rational points on curves of genus ≥ 2 and integral points on all affine curves are computable uniformly in K; Rat_curves(K) ≡_T Rat_genus1(K). Slack law: abc decides exactly where −χ = 2g − 2 + #D > 0. Discriminant-free uniform abc over quadratic fields is false (uncond.); no form reaches Q^(2), Q^ab, Q^tr or large fields; 2 ≤ d(Z) ≤ 8 | uniform effective abc_K; Sha finiteness named separately | proved from cited results; tower Q_∞ open |
| MasonStothersWorldFunctionFieldComparison | `b578bdc` | Frobenius-depth abc in characteristic p (uncond., sharp). abc holds and H10 is undecidable in k[t], F_q[t], R(t), F_q(t), C(t₁,t₂), K(t). Q̄[t] is a computable counterexample to "effective abc + height bounds ⇒ decidable". Over C(t), Sha ≅ Br(S) is infinite when p_g > 0. Predictions for Z and Q | Mason–Stothers (theorem); predictions conditional on abc_Q | function-field statements uncond.; predictions heuristic or partly proved |
| PerfectCuboidFacesAndGeneralizedHumbertCurvesUnderABC | `16a61e1` | Perfect cuboids with a given face = non-trivial points of a genus-5 Humbert curve; J ~_Q five explicit elliptic curves, one of them the Euler-brick curve. Pythagorean pencils are generalized Humbert curves of genus 1 + 2ⁿ⁻³(n − 4). Uncond.: a face is decided if one quotient has L(E,1) ≠ 0. Every face is decidable under effective abc. The face problem lies in the hard-kernel stratum of QS(4) Σ. Global cuboid existence needs BL for one surface | effective abc_Q | geometry and criterion uncond.; decision conditional |
| ClosingAlgebraUnderABCAndTheBuchiTestOfConjectureD | `81d2d2f` | Curve closing loci are decidable up to a genus-one oracle, and every curve-type Diophantine problem over Z is decidable. Uncond.: diagonal and Pythagorean calculi force no ring atom (sign invariance). BL for the Büchi surface X₈ gives diagonal systems over Q ≡ H10(Q), so Conjecture D of `33720e7` read literally plus BL ⇒ H10(Q) decidable, and its Z-form is false under BL. Conjecture D* (interpretation form) is proposed | effective abc_Q; explicit abc_K; BL for X₈ (no abc) | as labelled; sign invariance uncond. |
| SzpiroFreyAndTheAnnouncedArithmeticStatementsUnderABC | `b358e25` | Dependency table: which announced or conditional inputs follow from which form of abc. Earlier packages sorted into those resting on abc alone (curve and elliptic inputs) and those that still need Lang–Vojta or BL in dimension ≥ 2. abc + BSD makes Mordell–Weil polynomial (basis heights ≤ N^C). Δ is untouched (log Calabi–Yau). Function-field model barrier against abc ⇒ Sha-finiteness | abc_Q, effective abc_Q, uniform abc_K, effective modified Szpiro; BSD named | literature implications, conditional theorem, model barrier |

## 3. The abc-world dividing lines

All four lines of work drew the same boundary from different directions.

1. **Dimension one versus two (decidability).** Under effective abc_Q (uniform effective abc_K over number fields), every problem whose instances are curves is decidable: integral points outright, rational points up to genus one. Undecidability over Z or O_K therefore needs fibres of dimension ≥ 2 (`7c6bb1b`, `c7e14e1`, `81d2d2f`, `ad51da3`). ν(Z) ≥ 3 and 2 ≤ d(Z) ≤ 8.
2. **The slack line −χ > 0.** abc decides exactly where 2g − 2 + #D > 0, i.e. hyperbolic curves and hyperbolic orbifold fibrations. It stops at elliptic curves, G_m and the Pell torus (`c7e14e1`, `cffdd89`, `ad51da3`). In three-term language the length-three wall moves to signature χ ≥ 1.
3. **Inert versus reducible (special-core law under abc).** Varieties reached by towers of hyperbolic curve fibrations are decidable. Genus-one curves, Campana-special varieties (log Calabi–Yau, A¹/G_m-fibred) and gcd-inert surfaces are abc-inert (`ad51da3`). Bombieri–Lang for surfaces is not reached: abc controls the points on each given curve, but not how many curves there are (`81d2d2f`, `b358e25`).
4. **Complexity: down to NP, never below, never coNP.** Hyperbolic three-term families drop to NP, and to P when the witness set is lacunary (Brocard). Mordell curves fall from NEXP to NP and ELLCOND from EXP to NP. There is no drop below NP for polynomial families, no coNP certificate, and no NP-hardness from abc (`ec1326f`, `db91ea4`, `4f97ed0`).
5. **Effective versus ineffective.** Only effective forms give algorithms. Ineffective abc gives finiteness, and Turing reductions only to the optimal-constant sequence m(ε); effective abc ⟺ m computable (`19ca9cf`, `ad51da3`).
6. **Curve-level versus higher-dimensional announced inputs.** Of the packages conditional on the December 2026 announced statements, those using only curve-level or elliptic inputs now rest on abc alone. Those using Lang–Vojta or Bombieri–Lang in dimension ≥ 2 do not (`b358e25`).

Law by law (index `7787540`):
- **Read-out ignition** `2eb5f05` and **length-three** `8d55ded`: the three-term cancellative key is exactly the abc equation. abc neutralises it at hyperbolic signatures, and the wall moves to χ ≥ 1 (Pell, Euclidean, spherical).
- **Channels** `0eeaddc`: slack-zero channels (Pell, elliptic) and quadratic-form channels survive.
- **Boolean gadget** `5671756`: hyperbolic families box themselves, so the diagnostic degenerates.
- **Archimedean compactness** `0732197`: abc is the arithmetic twin of the compact-locus clause. It gives NP, not less.
- **Certificate length** `1949efd`: abc is exactly the effective-height route and gives no coNP.
- **Lattice transfer and infinite compactness** `930e733`, `aa8f85e`: level drops are only where the witness structure is curve-like (`19ca9cf`).
- **Closing algebra** `33720e7`: curve closing loci are decided. Conjecture D must become an interpretation statement (`81d2d2f`).
- **Special core** `46e6077`: Lang–Vojta is replaced by abc on the reducible class, and the inert residue is identified (`ad51da3`).

## 4. What abc provably cannot reach, and what it is not known to reach

**Proved barriers.**
- *Soundness barrier* (`19ca9cf`): no true form of abc can make decidable a problem that is provably Σ⁰₁-hard (≥ H10(Z)). In particular H10(Z), and every repository row shown ≡ H10(Z), stays undecidable under every form of abc.
- *Method barriers* (`ad51da3`, `c7e14e1`, `cffdd89`, `db91ea4`): every argument that applies abc to values of rational functions or to hyperbolic orbifold maps is blind to genus-one curves (Riemann–Hurwitz), to Campana-special varieties (no general-type orbifold base), to gcd-inert surfaces, to signature (2,2) Pell families, to relations with four or more terms, and to imposed boxes.
- *Field barriers* (`c7e14e1`): discriminant-free uniform abc over quadratic fields is false. No form of abc reaches Q^(2), Q^ab, Q^tr or large fields.
- *Function-field models* (`b578bdc`, `b358e25`): abc holds while H10 is undecidable (k[t], F_q[t], C(t₁,t₂), …) and while Sha is infinite (C(t), p_g > 0). An argument from the abc inequality alone therefore cannot give decidability of H10-type problems or finiteness of Sha. These are model barriers, not independence theorems.

**Not reached by any known consequence of abc (open under abc).**
- The genus-one oracle G1, equivalently uniform effective finiteness of Sha[2^∞]: it carries the QS(4) core Γ, Euclidean three-term relations, congruent numbers and the rational side of D₂(Q). Under abc + BSD it becomes explicit (`b358e25`).
- Log Calabi–Yau cores: the QS(4) core Δ, sums of three cubes, H₃.
- Bombieri–Lang for surfaces: the Büchi surface, the perfect-cuboid surface, and so ν(Z) ≥ 4 and Conjecture D's test.
- H10(Q), H10(O_K), H10(Q^ab); the concurrence wall (≡ H10(Q)).
- BLIN₂ ∈ NP (its Pell branch), any coNP or sub-NP drop, any NP-hardness.
- Ranks, Sha, weak BSD beyond analytic rank 1, and ERH (abc gives only the Siegel-zero piece for imaginary quadratic characters).

## 5. Most extreme consequences, and the strongest residue

- **Decidability.** Under effective abc_Q, every Σ⁰₁-complete Diophantine family over Z must have infinitely many instances with an abc-inert component of dimension ≥ 2, and its unbounded solution sets on reducible pieces lie on A¹/Pell curves. Curves and two-unknown equations become decidable, and QS(4) collapses to Γ ⊕ Δ (`ad51da3`, `7c6bb1b`). Over number fields the same holds uniformly in K (`c7e14e1`).
- **Complexity.** {A : n! + A = y^m solvable} is in P, and Baker's explicit form settles Brocard's equation given the published search. Perfect-power differences go from c.e. to NP, Mordell curves from NEXP to NP, and ELLCOND from EXP to NP (`ec1326f`, `4f97ed0`).
- **Geometry.** Perfect cuboids with a given face are decidable, and they sit in the hardest stratum of the QS(4) curve core (`16a61e1`). The closing-algebra law's frontier conjecture is false in its literal form under Bombieri–Lang for one surface (`81d2d2f`).
- **Strongest residue.** The genus-one oracle, i.e. Sha. Every lane found it as the first thing abc cannot touch. The function-field model, where abc holds and Sha is infinite, says why.

## 6. Credits

Masser, Oesterlé (abc); Szpiro; Elkies; Belyi; Vojta; van Frankenhuijsen; Baker (explicit abc); Granville, Stark, Langevin, Bombieri, Moret-Bailly, Darmon; Mason and Stothers; Büchi; Campana; Matiyasevich, Davis, Putnam and Robinson. Full credits are in each package. All packages are informal and unaudited; earlier repository packages are cited by commit.
