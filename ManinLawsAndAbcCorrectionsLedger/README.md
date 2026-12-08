# Corrections ledger for the laws and abc packages of the Manin programme

**Status: a list of corrections, each with its proof or source. Every correction is either proved here in a few lines, or follows from a cited package or published result. The corrected statements keep the hypotheses of the originals: they are conditional exactly where the originals were. Informal, not independently audited.**

Two series of packages written on 2026-12-08, the ten laws (index LawsOfTheManinProgramme, `7787540`) and the abc packages (index ManinProgrammeUnderABC, `78b188b`), found several of their own earlier statements to be wrong. Checking the two series against each other and against the repository found more. This ledger records each correction, the packages it affects, and whether a correction note was added to the affected package's README. Each note is placed right under the status line and is dated 2026-12-08.

## A. Corrections propagated from the two series

| # | Wrong statement | Where | Correct statement | Source | Note added |
|---|---|---|---|---|---|
| A1 | **Conjecture D (atom dichotomy):** a gluing-closed polynomial calculus over Q either pp-defines + and × on its designated coordinates and is ≡ H10(Q), or is decidable | ClosingAlgebraLawForRealisationSpaces `33720e7` §4; LawsOfTheManinProgramme `7787540`, top conjecture 1 | Diagonal quadratic systems force none of +, ×, 1 (sign invariance, unconditional), yet they are ≡ H10 under Bombieri–Lang for the single Büchi surface X₈. So the Z-form is false under BL(X₈), and over Q Conjecture D + BL(X₈) ⇒ H10(Q) decidable. Replaced by D\* (dichotomy by existential interpretation with derived coordinates) | ClosingAlgebraUnderABCAndTheBuchiTestOfConjectureD `81d2d2f`, Prop. 3 and Thm 4 | yes, both packages |
| A2 | **Tensor strictness:** I_{R⊗S} ⊋ I_R ∨ I_S in general, example Q ⊗ F₂ = 0 | DiophantineLatticeOfFinitelyPresentedRings `a15279c`, Thm 1.2(4) and result 1 | Equality always: I_{R⊗S} = I_R ∨ I_S. In the example Z[1/2] ⊗ F₂ = 0 already lies in the join | DiophantineLatticeTransferLaws `930e733`, Law II | yes |
| A3 | **"Every bounding device gives NP-complete or easier"** (box, idempotence, finite residue data, stalks, tropicalisation, genericity, bounded degree, few unknowns) | stated as a candidate summary only; no package states it as a theorem | False, with 11 counterexamples. NP arises only from witness length, polyhedral vertices, succinct certificates or effective heights | CompactnessIsCertificateLength `1949efd` | none needed (the law index already lists it as refuted) |
| A4 | **Level-two pattern** stated without restriction | — | Already correctly restricted to finitely generated data in LengthThreeClosingRelationLaw `8d55ded` and in `7787540`. Constructed PAC fields refute the unrestricted form (`96aad9b`, `c121a09`). New consequence, recorded in HypothesisLatticeOfTheManinProgramme: with effective abc it forces ν(Z) = 3 and d(Z) = 2 | `8d55ded` §3 | yes, a remark in `7787540` |
| A5 | **Uniform abc over number fields without the discriminant term** | no package of the repository uses this form | False already over quadratic fields. The repository proof in UniformABCCurvesNumberFieldsAndTowers `c7e14e1` (C2, witness y² = x⁶ + 1) has prior art: Masser (2002), ArithmeticKodairaSpencerSzpiroAbc (result 5), UniformDefinitionsOfIntegersAndInfiniteAlgebraicFields (Prop. 2.2(a)) | as listed | yes (credit added to `c7e14e1`) |

We checked every package in the repository that mentions uniform abc over number fields (fourteen packages, including the announced-statement crossovers `a6fca3b`, `7a1145e`, `86643e0`, `f03ccab`, `a2ae318`). Each uses Vojta's form with a root-discriminant term, or a weaker all-degree form with a larger discriminant coefficient. None needs a change.

## B. New corrections found by cross-checking

| # | Wrong statement | Where | Correct statement | Proof | Note added |
|---|---|---|---|---|---|
| N1 | **2 ≤ d(Z) ≤ 8** (least fibre dimension of an undecidable family over Z), the 8 taken from Matiyasevich's nine unknowns | `c7e14e1` §4; `78b188b` §3; root entry of `c7e14e1` | **1 ≤ d(Z) ≤ 10 unconditionally, 2 ≤ d(Z) ≤ 10 under effective abc.** Whether d(Z) ≤ 8 is open | The nine-unknown theorem is over N. Restoring nonnegativity over Z (four squares, three triangular numbers) adds dimension, and no dimension-free way to impose nonnegativity over Z is known. Sun's eleven unknowns over Z give d(Z) ≤ ν(Z) − 1 ≤ 10 | yes, `c7e14e1`, `78b188b` and the root entry |
| N2 | **m\*(H) ≤ 107** (first undecidable number of product constraints) | ManinDecidabilityMapUnderEffectiveAbc `7c6bb1b`, row 8 and §6; `78b188b` | m\*(H) ≤ 99, conditional on the same preprint universal system | ProductThresholdSignSavings `dee84cd`, ProductSystemsExactRankReduction `8282c17` | yes, `7c6bb1b`, `78b188b` |
| N3 | **"BLIN_2 ∈ NP iff the Pell-in-residue-class branch has short certificates; abc is vacuous there; open"** | EffectiveABCPutsHyperbolicThreeTermFamiliesInNP `ec1326f`, row 6′ and Thm 6; DividingLinesOfComplexityUnderABC `db91ea4`, rows THUE_d and BLIN_2 overall, line 1; `78b188b` §4 | The Pell branch is in NP **unconditionally**: TwoLeftUnknownBilinearSystemsAreNPComplete `c7a092c`, Result 3, and directly Lagarias, since a = a₀ + Qs, b = b₀ + Qt turns the branch into one binary quadratic Diophantine equation | CubicThueAndTwoLeftUnknownSystemsUnderMinimalHypotheses, Prop. 4 | yes, all three |
| N4 | **"Under effective abc, BLIN_2 ∈ NP on 7 of 8 branches"** | `ec1326f`, `db91ea4` | The count silently uses the announced plane-curve bound for the branch of Thue forms of degree ≥ 4. There the degree is in the input, and `ec1326f` Thm 6 is for fixed degree only. Correct: the cubic branch is in NP under effective abc over Q (via the Hall bound); BLIN_2 is NP-complete under PolyThue (polynomial Thue bounds with the form in the input), which no standard form of abc is known to give | CubicThueAndTwoLeftUnknownSystemsUnderMinimalHypotheses, Thms 1, 3 | yes, both |
| N5 | **r\* ∈ [3, 6]** quoted without its hypothesis | `7c6bb1b` row 7, `78b188b` | Unconditionally 3 ≤ r\* ≤ 12 (BLIN_2 decidable; BLIN_12 undecidable from Sun's eleven unknowns). r\* ≤ 6 rests on the Sun–Xie system | `cc5ba3f`, `8d55ded` table | yes (in the `7c6bb1b` note) |
| N6 | Apparent clash: **D₂(Q) ≡_tt G1** (`7c6bb1b`) vs **D₂(Q) ≡_T RANK(Q)** (AnnouncedAbcCrossoverIndexAndDependencyWeb `a6fca3b`) | — | Both are right, because G1 ≡_T RANK (rational points on genus-one curves versus Mordell–Weil ranks) | HypothesisLatticeOfTheManinProgramme, Prop. 2 | none needed |

## C. Proofs of the two short corrections

**A2 (tensor = join).** Let B be finitely presented with a map B → R ⊗ S. R ⊗ S is the directed colimit of R₀ ⊗ S₀ over finitely generated subrings, and each finitely generated ring is a directed colimit of finitely presented rings. The finitely many relations of B hold at a finite stage, so B → A₁ ⊗ A₂ with A₁ → R and A₂ → S, A₁, A₂ finitely presented. Hence B ∈ I_R ∨ I_S. The other inclusion is in `a15279c`. ∎

**N1 (d(Z) ≤ 10).** If H10 over Z is undecidable for equations in ν unknowns, the family {P(a, x) = 0} has fibres of dimension ≤ ν − 1. With ν = 11 (Sun), d(Z) ≤ 10. The bound 8 would follow from a nine-unknown theorem over Z, which is not known. ∎

## D. What did not need correcting

- The soundness barrier (`19ca9cf`) and the slack law (`c7e14e1`) are consistent with every law.
- The special-core law (`46e6077`, conditional on announced Lang–Vojta) and the abc core law (`ad51da3`) agree wherever both apply. abc reaches the curve and hyperbolic-fibration part. Lang–Vojta is needed beyond it, for instance for smooth surfaces in A³ of degree ≥ 4 (`82660e2`).
- The "two keys" picture of the laws and the "dimension one versus two" line of the abc series are the same statement seen from two sides. A full table is in HypothesisLatticeOfTheManinProgramme.

## Credits

Corrections draw on the cited repository packages (informal, unaudited) and on Matiyasevich and Jones (nine unknowns over N), Z.-W. Sun (eleven unknowns over Z), Lagarias (binary quadratic equations in NP), Buchmann–Thiel–Williams, Masser (abc with discriminants), Büchi and Vojta (Büchi's problem and its Bombieri–Lang reduction).
