# The hypothesis lattice of the Manin programme

**Status: Propositions 1–3 are proved here from classical results (descent, Cassels, modularity). Proposition 4 is conditional on the level-two conjecture of LengthThreeClosingRelationLaw and, where stated, on effective abc over Q. The tables collect results of earlier packages under the hypotheses those packages name. Informal, not independently audited.**

The open problems of the Manin programme are now stated under many different hypotheses: abc in four forms, Birch–Swinnerton-Dyer, finiteness of Sha, GRH, Bombieri–Lang, Lang–Vojta, and some announced statements. This package does three things. It checks that the results of the two series written on 2026-12-08 (the ten laws, index `7787540`, and the abc packages, index `78b188b`) are consistent with each other (§4). For each open row it records which hypotheses settle it, and the minimal known set (§2). It also proves four combination results that the earlier packages did not state (§1).

## Hypotheses

| Symbol | Statement |
|---|---|
| abc | abc over Q, ineffective |
| abc_eff | abc over Q with a computable constant C(ε) |
| abc_expl | an explicit form, e.g. Baker's c < 1.2 N^{1+ε(N)} |
| abc_K | uniform effective abc over number fields, Vojta's form with discriminant term |
| Hall_eff | integral points on Y² = X³ + k have log abs(X) ≤ A log abs(k) + B, A, B computable (⇐ abc_eff) |
| BSD_r | rank part of Birch–Swinnerton-Dyer over Q: rank E(Q) = ord_{s=1} L(E, s) |
| Sha_p | for every E/Q there is a prime p with Sha(E/Q)[p^∞] finite (⇐ Sha finite ⇐ full BSD) |
| GRH | the generalised Riemann hypothesis for Dedekind and Hecke L-functions |
| BL(Y) | Bombieri–Lang for the surface Y: Y(Q) not Zariski dense |
| LV_eff | effective log Lang–Vojta for integral points |
| PolyThue | solutions of F(x, y) = m have log size ≤ poly(deg F, h(F), log abs(m)) |
| L2 | level-two conjecture over finitely generated data (Conjecture 4 of `8d55ded`) |
| ZDQ | Z is Diophantine in Q (announced; outside the lattice, used only to name contrapositives) |

## 1. Combination results

**Proposition 1 (each of Sha_p and BSD_r makes ranks computable).** (a) Under Sha_p, the rank of E(Q) is computable uniformly in E. (b) Under BSD_r, the same holds.

*Proof.* (a) Classical. Search for points, giving lower bounds. In parallel, for every prime p, run p^k-descents, k = 1, 2, …. Finiteness of Sha[p^∞] means the images of the higher Selmer groups Sel^{p^{k+j}} → Sel^{p^k} shrink to the Kummer image of E(Q), so at some finite stage the upper bound equals the lower bound. (b) L(E, s) is computable to any precision (modularity). A non-zero value L^{(k)}(E, 1) ≠ 0 can be certified numerically, so k ≥ r_an is certifiable. Run in parallel: the search for independent points (independence certified by a non-zero regulator) gives r ≥ ℓ, and the certifications give r_an ≤ u. Under BSD_r, r = r_an, so ℓ ≤ r ≤ u. Since L^{(r)}(E, 1) ≠ 0, eventually u = r, and eventually ℓ = r. Stop when ℓ = u. ∎

**Proposition 2 (G1 ≡_T RANK).** Let G1 be the problem "C(Q) ≠ ∅?" for genus-one curves C/Q, and RANK the function E ↦ rank E(Q). Then G1 ≡_T RANK, uniformly.

*Proof.* RANK ≤_T G1: Sel²(E) is computable, and each element is a 2-covering D → E with D of genus one. D(Q) ≠ ∅ exactly when the element lies in the image of E(Q)/2E(Q), so G1 computes that image. Its dimension is r + dim E(Q)[2], and the torsion is computable. G1 ≤_T RANK: given C, compute its Jacobian E and test local solubility. If C is everywhere locally soluble, its period n equals its index, so C carries a rational divisor of degree n and becomes an n-covering C → E. Its class η ∈ Sel^n(E) is computable. Knowing r, find r independent points by search and saturate (computable index bounds), which gives E(Q). Then C(Q) ≠ ∅ exactly when η ∈ δ(E(Q)/nE(Q)), a finite explicit check in the étale-algebra model of H¹(Q, E[n]). ∎

So the two earlier statements D₂(Q) ≡_tt G1 (ManinDecidabilityMapUnderEffectiveAbc, `7c6bb1b`) and D₂(Q) ≡_T RANK(Q) (AnnouncedAbcCrossoverIndexAndDependencyWeb, `a6fca3b`) agree.

**Proposition 3 (the curve layer over Q is closed by two hypotheses).** Under abc_eff together with either Sha_p or BSD_r, the following are decidable:
- rational points on all curves over Q (D₂(Q), every closing locus of dimension ≤ 1);
- the QS(4) genus-one core Γ;
- Euclidean three-term power relations;
- congruent numbers;
- the face problem of the perfect cuboid.

QS(4) then reduces to its log Calabi–Yau core Δ alone.

*Proof.* Propositions 1 and 2 decide G1. Then apply Theorem 1 of ClosingAlgebraUnderABCAndTheBuchiTestOfConjectureD (`81d2d2f`), Theorem A(3) of UniformABCCurvesNumberFieldsAndTowers (`c7e14e1`), and QS(4) ≡_tt Γ ⊕ Δ (`7c6bb1b`). ∎

Neither hypothesis alone suffices, as far as is known. abc_eff does not touch genus one (slack zero, `c7e14e1`). Sha_p or BSD_r does not touch genus ≥ 2: they decide G1, but effective Mordell is not known to follow from them. Over a number field K the same holds with abc_K and Sha_p over K. BSD_r over K additionally needs analytic continuation of L(E/K, s).

**Proposition 4 (the level-two conjecture is an arithmetic conjecture).** Assume L2.
- (a) With nothing else: r\* = 3 (BLIN_3 undecidable) and ν(Z) ≤ 3. If moreover some H_n is undecidable (known for n ≥ 99, conditional on a preprint universal system), then m\*(H) = 3 (H_3 undecidable).
- (b) With abc_eff: ν(Z) = 3 and d(Z) = 2. So H10 over Z is undecidable for single equations in three unknowns, and undecidable families of surfaces exist.
- (c) With abc_eff, Sha_p or BSD_r, and the sketch BLIN_3 ≤_T LOGRAT_sp ⊕ G1 of `7c6bb1b` (Prop. 6): integral-point existence on the log-special pieces (κ̄ ∈ {0, 1}) of the BLIN_3 log pairs is undecidable.

*Proof.* The threshold families "left unknowns r of BLIN_r", "product constraints n of H_n" and "unknowns of H10(Z)" are among the families listed in `8d55ded` §3. BLIN_12 and H10(Z) are undecidable (Sun; Matiyasevich), and H_99 is undecidable conditionally, so in those cases the family is not decidable as a whole. L2 then says level 3 is not fully decidable. BLIN_2 and H_2 are decidable unconditionally (`cc5ba3f`, `2cb24ec`), so r\* = m\*(H) = 3. For unknowns, L2 gives ν(Z) ≤ 3, and abc_eff gives ν(Z) ≥ 3 (two-unknown equations are curves). A three-unknown equation defines a surface, so d(Z) ≤ 2, and abc_eff gives d(Z) ≥ 2. For (c), BLIN_3 is undecidable by (a), G1 is decidable by Propositions 1 and 2, so LOGRAT_sp is undecidable. ∎

Consequences. L2 plus abc_eff implies the boldest arithmetic conjecture of the law series, ν(Z) = 3 (`7787540`, conjecture 6), with abc in place of announced Lang–Vojta. With the curve-layer hypotheses it also locates the undecidability on log-special surfaces, as the special-core law predicts. Conversely, a proof that three-unknown equations over Z are decidable, or that H_3 or BLIN_3 is decidable, would refute L2 for finitely generated data. L2 is therefore the most falsifiable conjecture of the programme: it fails as soon as any of these rows is shown decidable.

## 2. Hypothesis → rows (minimal known sufficient sets)

"Minimal" means that no proper subset is known to suffice. ∅ means unconditional.

| Row | Status without hypotheses | Minimal known sufficient set(s) | Source |
|---|---|---|---|
| G1, RANK, congruent numbers, QS(4) Γ, Euclidean three-term | partial: analytic rank ≤ 1 (Gross–Zagier, Kolyvagin); 2-Selmer rank 0 | {Sha_p} or {BSD_r} | Props 1–2; `673fef7`, `cffdd89` |
| Two-unknown equations over Z, integral points on all curves over Z | open | {abc_eff} | `7c6bb1b`, `81d2d2f` |
| Rational points on curves of genus ≥ 2 over Q (computing them) | finite (Faltings), not computable | {abc_eff} | Elkies |
| D₂(Q), all curves over Q, closing loci of dim ≤ 1 | open | {abc_eff, Sha_p} or {abc_eff, BSD_r} | Prop. 3 |
| Curves over all number fields, uniformly | open | {abc_K} (+ Sha_p over K for genus one) | `c7e14e1` |
| QS(4) Σ, hyperbolic three-term relations, Pillai with coefficients | finite (Darmon–Granville), not computable | {abc_eff}; uniform finiteness over signatures: {abc} | `cffdd89`, `7c6bb1b` |
| Perfect cuboid with a given face | decided when a quotient has L(E, 1) ≠ 0 | {abc_eff} | `16a61e1` |
| Global perfect cuboid (decide existence) | open | BL(cuboid surface) with computable exceptional curves, plus abc_eff | `16a61e1` |
| Diagonal quadratic systems ≡ H10 (Büchi) | open | {BL(X₈)} (no abc) | `81d2d2f` |
| Literal Conjecture D false | — | Z-form: {BL(X₈)}; Q-form: {BL(X₈), ZDQ} | `81d2d2f` |
| QS(4) Δ, sums of three cubes, H_3, log-special core of BLIN_3 | open | **none in the lattice** (abc-inert, log Calabi–Yau) | `ad51da3`, `7c6bb1b` |
| ν(Z) ≥ 4 (three-unknown equations decidable) | open | **none** (LV_eff decides smooth transversal degree ≥ 4, not cubic surfaces) | `82660e2`, `ad51da3` |
| d(Z) = 2, ν(Z) = 3, r\* = 3, m\*(H) = 3 | open | {L2, abc_eff} (r\*: {L2}; m\*(H): {L2} plus the conditional undecidability of H_99) | Prop. 4 |
| H10(Q), concurrence wall | open | **none** decides it; undecidable from ZDQ | soundness barrier `19ca9cf` |
| Mordell curves in NP | NEXP | {Hall_eff} ⇐ abc_eff | `ec1326f` Thm 4 |
| ELLCOND in NP | EXP | {effective modified Szpiro} ⟺ abc_eff | `ec1326f` |
| Perfect-power differences in NP | c.e. | {abc_eff} | `ec1326f` |
| n! + A = y^m in P; Brocard settled | open | {abc_eff}; Brocard: {abc_expl} + published search | `ec1326f`, `4f97ed0` |
| Cubic Thue in NP, cubic branch of BLIN_2 | open | {Hall_eff} | CubicThueAndTwoLeftUnknownSystemsUnderMinimalHypotheses |
| Thue of fixed degree d in NP | open | {abc_K on fields of degree ≤ d(d−1)(d−2)} | `ec1326f` Thm 6 |
| BLIN_2 NP-complete | NP-hard; NP on 6 of 8 branches | {PolyThue} | CubicThue… Thm 3 |
| Pell branch of BLIN_2 in NP | — | ∅ | Lagarias; `c7a092c` |
| coNP certificates or drops below NP for polynomial Diophantine families; NP-hardness of Mordell curves, Thue, S-units | open | **none** | `db91ea4`. Outside Diophantine families, ineffective abc puts squarefree values of polynomials in NP ∩ coNP (`d59fd09`) |
| No Siegel zeros (imaginary quadratic) | open | {GRH} or {abc_K with field-independent constant} | Granville–Stark |
| Nullstellensatz in AM | PSPACE | {GRH} | Koiran |

**Read by hypothesis.**
- **abc alone (ineffective):** finiteness statements only; decisions only relative to the optimal-constant function m(ε) (`19ca9cf`).
- **abc_eff:** the whole curve layer over Z and the hyperbolic part over Q; every complexity drop of the abc series; ν(Z) ≥ 3, d(Z) ≥ 2.
- **Sha_p or BSD_r:** the genus-one layer (G1 ≡ RANK), and nothing else in the table.
- **abc_eff + (Sha_p or BSD_r):** all curves over Q. This is the largest gain of any pair.
- **GRH:** no decidability row; Siegel zeros, AM for the Nullstellensatz, and (in announced form) Las Vegas hardness reductions.
- **BL:** the Büchi equivalence and the refutation of literal Conjecture D; non-density for the cuboid surface. No decision procedure without an effective exceptional set.
- **LV_eff:** log general type surfaces, for instance three-unknown equations of degree ≥ 4 transversal at infinity.
- **All of them together** leave untouched: Δ, sums of three cubes, H_3, the log-special core of BLIN_3, ν(Z) ≥ 4, H10(Q), Conjecture D\* and the Pythagorean calculus, every coNP or sub-NP drop, and every NP-hardness question. These are exactly the log Calabi–Yau / special rows and the lower-bound rows.

## 3. The soundness barrier for combinations

Each hypothesis in the lattice is an arithmetic statement, and so is any finite conjunction of them. By the argument of `19ca9cf` (Theorem 3.1), no true conjunction makes decidable a row that is provably Σ⁰₁-hard; a false one makes the conditional vacuous. Every decidability gain in §2 is on a row not known to be Σ⁰₁-hard. The rows that L2 predicts to be undecidable (BLIN_3, H_3, three-unknown H10(Z)) are exactly rows on which no hypothesis of the lattice gives a decision procedure. So L2 is consistent with the whole lattice: no conjunction of lattice hypotheses is known to contradict it.

## 4. Consistency of the law series and the abc series

| # | Statements compared | Verdict |
|---|---|---|
| 1 | ν(Z) = 3 under announced LV (laws, conj. 6) / ν(Z) ≥ 3 under abc_eff and ν(Z) ≥ 4 untouched (`7c6bb1b`) / L2 | consistent; L2 + abc_eff ⇒ ν(Z) = 3 (Prop. 4) |
| 2 | 2 ≤ d(Z) ≤ 8 (`c7e14e1`) / ν(Z) ≤ 11 | the 8 was unjustified; d(Z) ≤ ν(Z) − 1 ≤ 10. Corrected |
| 3 | "undecidable ⇒ infinitely many members with abc-core of dim ≥ 2" (`ad51da3`) / "fibre dim ≥ 2" (`c7e14e1`, Thm E) / "finite-fold undecidability on fibres of dim ≥ 2" (`19ca9cf`) | consistent; the first is the strongest (core after hyperbolic fibrations); the other two follow from it over Z |
| 4 | special-core law, curves never carry undecidability (`46e6077`, announced LV) / Cor. 1′ of `81d2d2f` (abc_eff) | same conclusion, weaker hypothesis |
| 5 | "special ⇒ hard" refuted (`46e6077`) / "inert = special" (`ad51da3`) | consistent: inert means out of reach of abc, not hard |
| 6 | three-unknown degree ≥ 4 decidable under LV (`82660e2`) / every smooth transversal surface in A³ gcd-inert (`ad51da3`) | consistent: LV reaches what abc cannot |
| 7 | abc gives NP, never below or coNP (`db91ea4`) / n! + A = y^m ∈ P, Pillai with given bases ∈ P | consistent: the P results are for non-polynomial (factorial, exponential) families |
| 8 | abc = effective-height route only (`db91ea4`) / CompactnessIsCertificateLength (`1949efd`) | consistent |
| 9 | Pell branch of BLIN_2 open under abc (`ec1326f`, `db91ea4`) / in NP unconditionally (`c7a092c`) | **inconsistent**; resolved for `c7a092c` (Lagarias). Corrected |
| 10 | BLIN_2 in NP on 7/8 branches under abc (`ec1326f`) / branch (vi) needs a bound polynomial in the degree | **hypothesis mislabelled**; corrected to Hall_eff for the cubic branch, PolyThue for the rest |
| 11 | m\*(H) ≤ 107 (`7c6bb1b`) / ≤ 99 (`dee84cd`) | stale bound; corrected |
| 12 | r\* ≤ 6 (`7c6bb1b`) / BLIN_r undecidable for r ≥ 12 (`8d55ded` table) | consistent once labelled: ≤ 12 unconditional, ≤ 6 from Sun–Xie |
| 13 | D₂(Q) ≡_tt G1 (`7c6bb1b`) / D₂(Q) ≡_T RANK (`a6fca3b`) | consistent (Prop. 2) |
| 14 | Conjecture D (`33720e7`) / Büchi test (`81d2d2f`) | **Conjecture D refuted** in Z-form under BL(X₈); D\* replaces it |
| 15 | tensor strict (`a15279c`) / tensor = join (`930e733`) | **a15279c wrong**; corrected |
| 16 | 0-or-0′ for finite-type commutative data (`0eeaddc`) / countable products Π⁰₂-complete (`930e733`) / ineffective abc ≤_T m(ε) (`19ca9cf`) | consistent: products are not of finite type, and m(ε) concerns a hypothesis, not a problem |
| 17 | compact witness ⇒ Π⁰₁ (`aa8f85e`) / products of finite prime fields Π⁰₁-complete (`930e733`) | consistent (same fact) |
| 18 | slack law, abc stops at genus one and G_m (`c7e14e1`) / length-three law, the three-term key (`8d55ded`) / Euclidean ≤_T G1 (`cffdd89`) | consistent: abc moves the length-three wall to signature χ ≥ 1, i.e. slack ≤ 0. "Euclidean ≡ G1" as written in summaries is not established, only ≤ (`174198e`) |
| 19 | "global cuboid needs BL" (`16a61e1`) | consistent as a necessary input; a decision procedure needs an effective exceptional set as well |
| 20 | QS(4) ≡_tt Γ ⊕ Δ (`7c6bb1b`) / QS(4) Σ closed (`16a61e1`) / Γ needs one Sha bound (`673fef7`) | consistent; with Prop. 3, QS(4) reduces to Δ |
| 21 | level-two conjecture (`8d55ded`) / PAC fragment jumps (`96aad9b`, `c121a09`) | consistent: the conjecture is stated for finitely generated data |
| 22 | discriminant term forced (`c7e14e1`, C2) / earlier repository proofs | consistent; credit added |

No abc result contradicts a law. Three statements of the abc series were wrong (rows 2, 9/10, 11) and one statement of an earlier package was wrong (row 15). One law-series conjecture was refuted conditionally (row 14).

## Open questions

1. Is G1 decidable under Sha_p for p = 2 only, uniformly over all E (i.e. without dovetailing over p)? Is it decidable under the parity conjecture alone?
2. Does any pair of lattice hypotheses decide one of Δ, sums of three cubes or H_3? Under L2 none can be decidable by a method that also works for BLIN_3.
3. Is there a finitely generated threshold family with a fully decidable level 3? A single example refutes L2 and with it the arithmetic consequences of Proposition 4.
4. Does PolyThue follow from some consistent form of uniform abc over number fields?

## Credits

Cassels (descent, the pairing, period = index for locally trivial torsors, with Lichtenbaum); Manin (Sha finite ⇒ computable ranks); Gross–Zagier, Kolyvagin; Tunnell (congruent numbers); Elkies (ABC implies Mordell); Darmon–Granville; Büchi, Vojta (Büchi's problem); Granville–Stark (abc and Siegel zeros); Koiran (Nullstellensatz in AM under GRH); Lagarias; Matiyasevich, Davis–Putnam–Robinson, Z.-W. Sun. Repository packages cited by commit are informal and unaudited.
