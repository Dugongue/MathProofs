# Special-core law for Diophantine decision

**Status: informal, not independently audited.** The main theorem is **conditional** on announced effective Lang–Vojta-type statements (statements published without proofs; labelled throughout as "announced"). The unconditional parts are marked. Every instance is an earlier package of this repository, cited by name and commit.

## 0. The law in one paragraph

Ask whether a finite-type variety X over Z (or over O_{K,S}, or over K) has an integral (resp. rational) point. The answer splits along the Kodaira axis. Under announced effective log Lang–Vojta, the points of X off a computable exceptional set Exc(X) have computably bounded height. Recursing into Exc(X) reduces every instance, computably, to point-existence questions on **log-special** varieties: those not of log general type, i.e. rational, A¹- or G_m-fibred, abelian-type, log Calabi–Yau. So **every undecidable or open residue of a Diophantine problem family lives on its special core**. In particular:

- hereditarily log general type families are decidable (and of bounded ambiguity);
- curves never carry undecidability of integral points;
- a universal (Σ⁰₁-complete) family must, for infinitely many parameters, contain log-special components of dimension ≥ 2.

There are two regimes. **Unconditionally**, the open problems sit on the opposite side: on general type, where Siegel and Faltings are ineffective. **Conditionally**, openness migrates entirely to the special side. The three hard cores of QS(4) show both regimes at once.

The law is the arithmetic counterpart of the companion ClosingAlgebraLawForRealisationSpaces. There, universality comes from rational cells (special) glued over arbitrary closing loci. Here, the general-type part of a closing locus contributes only finite, computable data.

## 1. Inputs and definitions

- For X of finite type over O = O_{K,S}, fix a log-smooth compactification (X̄, D) of a resolution. X is of *log general type* if K_X̄ + D is big. It is *log-special* (in Campana's sense, used here in the weak form "not of log general type, and no dominant map to a positive-dimensional log general type orbifold base") otherwise.
- *Exceptional set* Exc(X): the Zariski closure of the union of all positive-dimensional subvarieties of X_K̄ that are not of log general type.
- **(LV_eff), announced:** for X of log general type, Exc(X) is a proper closed subset, computable from X, and the points of X(O) ∖ Exc(X) have height bounded by a computable H(X). This is the form used in IntegralPointsInManyUnknownsUnderAnnouncedLangVojta (`176b977`), named there LogarithmicHeights.Special, with the exceptional set made computable through boundedness of log general type families. For rational points on projective X, the analogous input is ProjectiveHeights.Special (`d8add96`).
- **Special-core oracle** SPC(𝒳): the oracle answering "Z(O) ≠ ∅?" for the log-special varieties Z produced from members of a family 𝒳 by the recursion below.

## 2. Theorem B (special-core reduction), conditional on (LV_eff)

**Theorem B.** For every computable family 𝒳 of finite-type O-schemes, the problem X(O) ≠ ∅ (X ∈ 𝒳) is Turing reducible to SPC(𝒳), by a reduction that is uniform in 𝒳.

*Proof.* Recursion on dimension. Decompose X into irreducible components (computable). For a component Y:
1. If Y is a point, the question is decidable.
2. If Y is log-special, query the oracle.
3. If Y is of log general type, (LV_eff) gives a computable proper closed Exc(Y) and a height bound H(Y). Search the finitely many points of height ≤ H(Y). If none is found, recurse on Exc(Y), whose components have smaller dimension.

Every branch reduces dimension, so the recursion terminates. Whether a component is of log general type is decided by computing log plurigenera on a computable resolution; within the recursion the dimension stays bounded, which is the same boundedness used in `176b977`. The answer is the disjunction over the leaves. ∎

**Corollary B1 (hereditary log general type).** If every positive-dimensional subvariety of every member of 𝒳 is of log general type, then SPC(𝒳) is trivial and the problem is decidable. With the announced uniform counts it moreover lies in UP_{≤c} (ConstantAmbiguityBarrierForHyperbolicDiophantineProblems `7f713f9`).

**Corollary B2 (curves never carry undecidability of integral points).** Log-special affine curves over O are of genus 0 with at most two points at infinity. Their integral points are those of A¹ or of a norm-one torus (Pell or unit equations), and they are decidable unconditionally. All other affine curves are of log general type, and (LV_eff) restricted to curves is effective Siegel. So integral-point existence on curves is decidable under (LV_eff). Every Σ⁰₁-complete family over Z therefore has, for infinitely many parameter values, a log-special component of dimension ≥ 2 in the recursion. This recovers FixedDiophantineFamiliesAndLogSpecialLoci (`2c59123`) and PointsOffSpecialSubvarietiesDecidable (`57ba08d`).

**Corollary B3 (rational points).** For rational points the log-special curves include genus-one curves, so the reduction lands in RANK ⊕ (special dim ≥ 2). This is the shape of TwoUnknownEquationsAndMordellWeilRanks (`b9311ad`: D_2(K) ≡_T RANK(K) under announced effective Mordell) and of BilinearThreeLeftUnknownsUnderAnnouncedHeights (`f707483`: BLIN_3 ≤_T LOGRAT_{special} ⊕ RANK).

## 3. The two regimes (unconditional content)

**Proposition R (unconditional).** Without (LV_eff), general type gives no decidability: RAT^{(k)} ≤_m RAT_GT^{(k+1)}. Rational-point existence in dimension k embeds into rational-point existence on general-type varieties of dimension k + 1 (RationalPointsOnGeneralTypeVarietiesDimensionShift `d8add96`, unconditional half). So, as things stand unconditionally, general type is as hard as everything one dimension down, and the law is *exactly* as strong as its input.

**Regime picture (the QS(4) cores):**

| Core | Geometry | Unconditional status | Under announced abc / effective Mordell | Law's reading |
|---|---|---|---|---|
| Σ: integer points on curves of genus 2–5 | log general type | decidable on Runge strata and all hyperelliptic / genus-2 strata (QS4SigmaCoreDecidabilityByMethod `a7e7f06`); hard kernel = canonical genus-5 stratum (`26959ff`) | decidable for all g ≥ 2 (QS4SigmaCoreAbcEffectiveMordellSiegel `e27b48c`) | GT: open only through ineffectivity, closed by the conditional input |
| Γ: genus-one quartic with congruence | special (genus 1, abelian torsor) | decidable for analytic rank ≤ 1 (`4a4fa31`) and 2-Selmer rank 0 (`a81acad`); minimal input one Sha bound (`673fef7`) | **unchanged**: abc does not decide it | special: stays open, governed by Sha / Mordell–Weil |
| Δ: integral points on log quartic del Pezzo | special (log Calabi–Yau, K + H_∞ ∼ 0) | Q-rational subfamilies decidable (`f05dea0`); integral Brauer–Manin picture (`b35f180`) | **unchanged** | special: stays open, governed by integral Brauer–Manin |

The genus census of `f05dea0` (every pencil on a smooth dP4 has genus ≤ 1, so Σ never arises inside Δ) is the unconditional geometric statement that **the special surface core produces only special curve cores**. The recursion of Theorem B never leaves the special class once it enters it.

## 4. Instance table

| # | Prior result (package, commit) | How it is the special case |
|---|---|---|
| 1 | PointsOffSpecialSubvarietiesDecidable `57ba08d` | Theorem B for families all of whose dim ≥ 2 subvarieties are (log) general type: B1 for integral points, B3 (mod RANK) for rational points. |
| 2 | EffectiveOrbifoldMordellAndNonSpecialSurfaces `7a1145e` | Theorem B for surfaces with the orbifold (Campana) refinement. "Undecided affine surfaces are Campana-special" is the statement that the leaves are special. |
| 3 | ThreeUnknownEquationsDecidableOutsideDegreeThree `82660e2` | A³ minus a smooth boundary of degree d is log GT iff d ≥ 4, so it is decidable. d = 3 is log Calabi–Yau, the special core, and open. |
| 4 | SpecialStrataOfThreeProductAndBilinearSystems `66bfeca` | Every H_3 surface stratum is log CY, hence special, hence a leaf of the recursion: "untouched" is the law's prediction. |
| 5 | IntegralPointsInManyUnknownsUnderAnnouncedLangVojta `176b977` | ν(Z) > n ⟺ log-special point problems in A^n are decidable is Theorem B read as an equivalence in fixed dimension. |
| 6 | FixedDiophantineFamiliesAndLogSpecialLoci `2c59123` | Corollary B2: hardness needs a dim ≥ 2 non-log-GT component (A¹-fibred, G_m-fibred or log CY). |
| 7 | ConstantAmbiguityBarrierForHyperbolicDiophantineProblems `7f713f9` | Corollary B1 at the complexity level: hereditarily GT gives UP_{≤c}. |
| 8 | WhereHonestDefinitionsOfIntegersInTheRationalsCanLive `ac6cea9` | A Diophantine definition of Z in Q needs a special witness surface (rational, K3, Enriques, bielliptic, elliptic): Theorem B applied to the defining family. |
| 9 | EssentialFibresUnderLangVojta `bffff41`, CurveLikeDiophantineSetsAreInP `a7a8b9c` | The components of the closure of the integral points are weakly special (the leaves). A closure of dimension ≤ 1 gives P (B2 at the complexity level). |
| 10 | EtaleDescentBarrierForGenusOneAndLogCalabiYauStrata `88fc2c8` | Specialness is invariant under étale descent, so no cover moves a special leaf into general type. This explains why descent decides nothing new on the H_3 and BLIN_3 special residue. |
| 11 | ProductSystemsBandUnderUniformBombieriLang `a4bb319` | Generic H_n shapes are GT iff n+1 ≤ k ≤ 2n−2. The untouched shapes k ∈ {2n−1, 2n} are exactly the special ones. |
| 12 | OrbifoldFibrationsOfThreeProductSurfaces `867c055` (unconditional) | Where a GT orbifold fibration exists, Baker already decides. abc adds nothing to H_3 because its surfaces are special: the input acts only on GT. |
| 13 | QS(4) cores `a7e7f06`, `e27b48c`, `4a4fa31`, `a81acad`, `b35f180`, `f05dea0` | §3: abc closes the GT core Σ and leaves the special cores Γ, Δ untouched. |
| 14 | RationalDistanceProblemsAndCuboidsModuloRanks `441f39b`, `52b5b67`, `c6a77f7` | r ≥ 3 centres gives log GT, so integral points are computable. r = 2 is log CY (special) and is where the classical open problems sit. |
| 15 | TwoUnknownEquationsAndMordellWeilRanks `b9311ad`, BilinearThreeLeftUnknownsUnderAnnouncedHeights `f707483` | Corollary B3: the residue is RANK plus special surfaces. |
| 16 | RationalPointsOnGeneralTypeVarietiesDimensionShift `d8add96` | Proposition R (the unconditional lift) and the conditional dimension shift: both halves of the two-regime picture. |

That is 16 rows from four separate runs (announced-statement crossovers, Vojta/Bombieri–Lang loop, essential fibre, QS(4) cores).

## 5. Predicted new cases

**P1 (proved: the joint law, curve closing loci).** Take a universal realisation calculus in the sense of ClosingAlgebraLawForRealisationSpaces (for instance projective incidence configurations at point-degree ≤ 4), whose programs have realisation spaces U × V(F) with U a rational cell. Restrict to programs whose closing locus V(F) is a geometrically irreducible curve C over Q. Then realisability over Q:
- (a) is **decidable unconditionally** when C has geometric genus 0. C(Q) ≠ ∅ iff a smooth Q-point of the normalisation exists, or one of finitely many computable singular points is rational. The normalisation is a conic, decided by Legendre / Hasse–Minkowski.
- (b) is ≤_T effective Mordell–Weil for the Jacobian when the genus is 1, and the minimal extra input is a Sha bound of the kind isolated in `673fef7`;
- (c) is **decidable under announced effective Mordell** when the genus is ≥ 2.

*Proof.* X(Q) ≠ ∅ ⟺ C(Q) ≠ ∅, because U(Q) ≠ ∅ (rational cell over an infinite field). Then apply the classical genus-by-genus facts and Theorem B for curves. ∎

So inside a universal calculus, undecidability over Q is carried by closing loci of dimension ≥ 2 (or of genus one, modulo Sha). This is a refinement of the concurrence wall that neither law states alone.

**P2 (conditional prediction for QS(v)).** QS(v) (common integer zeros of quadratic systems in v unknowns) is undecidable for v ≥ v*, with v* ≥ 5 (`1d0b112`). The law predicts that for every v, the components that carry the undecidability of QS(v) are log-special of dimension ≥ 2. Concretely: the QS(v) instances whose components are all hereditarily log GT form a decidable subfamily under (LV_eff), for every v. This follows from Theorem B. The non-vacuous claim, open, is the converse: *the first undecidable QS(v*) is witnessed by log Calabi–Yau or A¹/G_m-fibred components*, as Δ already is for v = 4.

**P3 (where the leaves first suffice).** Let ν(Z) be the least number of unknowns for which H10 over Z is undecidable. Then ν(Z) ≤ 11 (Z.-W. Sun). Under (LV_eff), Corollary B2 gives ν(Z) ≥ 3, because two unknowns means curves. `176b977` / `82660e2` give ν(Z) > n ⟺ log-special point problems in A^n are decidable, so ν(Z) ≥ 4 ⟺ integral points on log-special surfaces in A³ (the three-cubes surface among them) are decidable. *Conjecture (law-predicted):* the undecidability of H10 over Z is already carried by log-special leaves of dimension 2 (log Calabi–Yau or A¹/G_m-fibred surfaces), i.e. ν(Z) = 3 under (LV_eff). Evidence: every undecidable or open residue in the table is a special surface; no row needs a special leaf of dimension ≥ 3. Counter-evidence: no Σ⁰₁-complete family of surfaces is known.

## 6. Negative results: candidate laws that are false

| Candidate law | Refuted by |
|---|---|
| "Log general type ⇒ decidable" (unconditionally) | Proposition R (`d8add96`): general type is as hard as all of dimension one lower. The Σ core is still open unconditionally on the canonical genus-5 stratum (`26959ff`). |
| "Special ⇒ undecidable or open" | Quadrics: Hasse–Minkowski, and the quadric dichotomies `4374276`, `32973d9`. Pell tori of fibre dimension 2 are decidable (`de481f1`). Rational distance from ≤ 3 centres is dense and decided by a ternary form (`441f39b`). Binomial systems are decidable (`9038dd0`). Specialness is necessary for hardness, not sufficient. |
| "The Kodaira class determines the complexity" | QuadricFibresDefiniteVersusIndefinite `4aa429d`: geometrically identical special quadric fibres are NP-complete (definite) or NP ∩ coNP (indefinite). The real place, not the Kodaira class, carries the complexity. Specialness is a *decidability* invariant only. |
| "Descent or covers can move a special leaf into general type" | `88fc2c8`: specialness is invariant under étale covers. |

## 7. Open questions

1. Make Theorem B unconditional on any natural class beyond curves of genus ≤ 1 and the Baker-decidable orbifold fibrations of `867c055`.
2. The special core of the perfect-cuboid and three-cubes problems: both are special surfaces. Is either a universal leaf?
3. Combine with the closing-algebra law: is every Σ⁰₁-complete family over Z birationally a rational cell glued over a log Calabi–Yau closing locus?
4. ν(Z) (P3).

## 8. Credits and prior art

Lang, Vojta (conjectures on integral and rational points); Campana (special varieties and orbifold bases); Siegel, Baker, Baker–Coates, Runge (curves); Faltings; Hasse–Minkowski, Legendre; Kolyvagin, Rubin, Gross–Zagier (analytic rank ≤ 1); Colliot-Thélène–Xu (integral Brauer–Manin); Hacon–McKernan–Xu (boundedness of log general type); Matiyasevich and Davis–Putnam–Robinson. The announced statements used as conditional inputs are cited as "announced, statements only". No proofs of them were public when the instance packages were written, and nothing here is labelled proved on their basis. All instance packages are earlier informal, unaudited packages of this repository.
