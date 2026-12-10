# The Heisenberg fragment law: where the three mechanisms act

Status: informal, not independently audited. Theorems A and B are proved here in full, modulo cited theorems that were opened (DPRM; Lipshitz–Bel'tyukov and Martínez-Ranero, arXiv 2611.05687, Thm 1.1 and Cor 1.2). Theorem C collects round-1 results.

**Question.** Is there one group-theoretic statement that says when a bilinear or commutator decision problem becomes universal? Round 1 found three sources of universality: a second term, a third coordinate, and infinitely many units.

**Answer in one line.** Universality is the ability to express the Heisenberg cocycle w′ = w + xy with both factors x, y reusable and the value readable. Every problem of the round is a fragment of the equations over a Heisenberg group H_3(R) (or H_{2n+1}(R)). There are exactly two maximal restricted fragments, and they are incomparable:

- the **pinned fragment** CV: bilinear atoms in two reusable unknowns, values only constants. This is rank-2 matrix completion over R.
- the **single-use fragment** SU: values readable and combined linearly, but every commutator has an argument that is a constant or an unknown used nowhere else. This is Lipshitz's divisibility structure (R, +, |).

Over ℤ both are decidable and their union is universal. The three mechanisms are the ways to synthesise the missing half. A second term *is* the missing half of CV. A third coordinate supplies it to CV only. Units supply it to CV over fields and local rings, and to SU over S-integer rings, but the two fragments respond to units in **opposite regimes**.

## Setting

H_3(R) = upper unitriangular 3×3 matrices over a commutative ring R, written (α, β, γ), with a = (1,0,0), b = (0,1,0), z = (0,0,1) and [x, y] = z^{ω(x̄, ȳ)}, where ω((α,β),(α′,β′)) = αβ′ − βα′. An *atom* is a commutator equation [s, t] = v. Here s, t are unknowns or constants, and v is a central constant or an unknown (the *value*). Central-linear atoms r_1r_2 = r_3 between values are also allowed where stated. An atom is *bilinear* if both arguments are unknowns that occur in other atoms. An unknown is *single-use* if it occurs in exactly one atom.

| fragment | bilinear atoms | values readable (unknown values, shared) |
|---|---|---|
| LIN | no | no |
| CV (pinned) | yes | no |
| SU (single-use) | no; a commutator with an unknown partner needs a single-use partner | yes, with central-linear atoms |
| CV* (shared values) | yes | yes; no product equations at all |
| DP | all equations | all equations |

## Results

| | statement | status |
|---|---|---|
| Prop 1.1 | (ℤ, +, ×) and H_3(ℤ) are mutually positive-primitively interpretable with parameters. So "pp-interprets H_3(ℤ)" and "pp-interprets the ring" are the same condition, and a group form of the law has content only through fragments | proved |
| **Thm A** | CV* in H_3(ℤ) has one fixed system with two exponent parameters whose answer sets are exactly the c.e. sets. CV* in H_3(R) is undecidable for every infinite finitely generated domain R. Each atom contains one commutator, and there are no product equations | proved (DPRM; J. Robinson's identity; Koymans–Pagano for general R) |
| **Thm B** | SU(H_3(R)) is computably equivalent to the positive-existential theory of (R, 0, 1, +, \|). Hence it is **decidable for R = ℤ** (Lipshitz–Bel'tyukov), **decidable for R = ℚ and R = ℤ_(p)** (elementary; valuations), and **undecidable for every ring of S-integers O_{K,S} with infinitely many units**, e.g. ℤ[1/p] and ℤ[(1+√5)/2] (Martínez-Ranero, arXiv 2611.05687, Thm 1.1, Cor 1.2). For R = ℤ the same holds for H_{2n+1}(ℤ) for every n, and for every integral bilinear form of any rank | proved modulo the cited theorems (opened) |
| Thm C | CV(H_3(R)) is one-family rank-2 determinant systems over R and contains rank-2 completion over R. It is decidable for R = ℤ and undecidable for ℚ and ℤ_(p). CV(H_5(ℤ)) is universal | round-1 results (OneCommutatorSystemsInClassTwoGroups Prop 6, Thm 3; RankTwoCompletionAndTheUnitsOfTheRing; public rational package) |
| **Thm D** | The fragment table below. Its consequences: (1) the third coordinate is ineffective in SU (decidable over ℤ in every rank); (2) units are fragment-dependent: ℚ and ℤ_(p) make CV universal and leave SU decidable, while ℤ[1/p] makes SU undecidable and CV is open; (3) no single ring invariant (finite / infinite / ample units, Borel subgroup virtually abelian or not) governs both fragments | proved from A–C |

**Fragment table** (U = universal / undecidable, D = decidable):

| R | LIN | CV (= rank-2 completion) | SU (= (R,+,\|)) | CV*, DP |
|---|---|---|---|---|
| ℤ | D | D | D | U, fixed system |
| ℚ | D | U | D | U |
| ℤ[1/p], real quadratic O_K | D | **open** | **U** | U |
| ℤ_(p), every p | D | U (unit cosets; companion package UnitCosetsAndRankTwoCompletion) | D | U |
| H_{2n+1}(ℤ), n ≥ 2 | D | U (symplectic rank ≥ 4) | D | U |

## Corrections to a natural candidate law (solvable minimal kinds)

1. "Two terms = H_5-type (symplectic rank 4)" is a mis-attribution. CV(H_5) is universal because its commutator form has rank 4 ≥ 3. That is the *third coordinate*. The group form of the *second term* is the Heisenberg group law itself: product plus linear readout. Theorem A isolates it: only the possibility of an unknown commutator value separates the decidable CV(H_3) from the universal CV*(H_3).
2. "R^× ⋉ R with R^× infinite is a minimal universal kind" cannot be established by interpreting that group alone. For R = ℤ[1/p] the group is, up to finite index, BS(1, p), whose Diophantine problem is open: the published decidability claim was withdrawn, and arXiv 1903.10068v3 proves only quadratic equations decidable. What *is* universal is the unit action **together with full readable addition**: SU over ℤ[1/p] (Martínez-Ranero), and exponent equations over BS(1, q) (Ganardi–Lohrey–Zetzsche, arXiv 2002.03837, Thm 5.1, via Büchi–Senger's x·q^y).
3. "Universal iff the Borel subgroup is not virtually abelian" is specific to the pinned fragment. It fails for SU in both directions of strength. Over ℚ the Borel subgroup of SL_2(ℚ) has an infinite torus, yet SU is decidable. Over ℤ, the vector divisibility structure (ℤ^r, ℤ; +, y ∈ content(u)) has automorphism group GL_r(ℤ), whose Borel subgroup is not virtually abelian for r ≥ 3 (the same Borel subgroup as rank-r completion), and it is decidable. The unipotent radical acts only through reusable partners.

## The unified statement (as best supported)

A fragment of the positive-existential theory of a class-two group with cyclic commutator subgroup (equivalently, of a scalar bilinear interface over R) is universal iff it can synthesise the full Heisenberg pattern: a bilinear atom in two reusable unknowns whose value is readable. In every settled cell this holds iff one of the following is true:
- (M1) values are readable and bilinear atoms are present (CV*, DP);
- (M2) CV with a form of rank ≥ 3 (the frame defines the unipotent radical U_3 and gives the readout);
- (M3-CV) CV over a ring whose units are ample enough for the unit gates or unit cosets (fields, local rings);
- (M3-SU) SU over a ring with infinitely many units that is not a field (S-integers, by heights and uniform unit-equation bounds).

Directions: "synthesis ⇒ universal" is proved in every case. "No synthesis ⇒ decidable" is proved for ℤ (both fragments), ℚ (SU) and the imaginary quadratic cells, and is open at CV over ℤ[1/p] and real quadratic O_K.

## Prior art

| item | source |
|---|---|
| pos-ex theory of (ℤ, +, \|) decidable | Lipshitz (1978), Bel'tyukov (1976), as stated in arXiv 2611.05687 §1 |
| multiplication pos-ex definable in (O_{K,S}, +, \|) iff O_{K,S}^× infinite; then undecidable | Martínez-Ranero, arXiv 2611.05687, Thm 1.1, Cor 1.2 (ℤ[1/m]: Cerda-Romero–Martínez-Ranero; imaginary quadratic S-integers: Hormazábal–Martínez-Ranero, arXiv 2510.15758) |
| DP of H_3(ℤ) and of non-virtually-abelian nilpotent groups undecidable | Duchin–Liang–Shapiro arXiv 1401.2471; Garreta–Miasnikov–Ovchinnikov, Bull. Math. Sci. 10 (2020) |
| first-order theory of a f.g. solvable group decidable iff virtually abelian | Ershov, Romanovskii, Noskov (classical; the existential analogue is what is studied here) |
| CV + product equations universal in H_3 | OneCommutatorSystemsInClassTwoGroups Thm 4 (Theorem A removes the product equations) |
| quadratic equations in BS(1,k) decidable; general DP of BS(1,k) open | Kharlampovich–López–Miasnikov arXiv 1903.10068v3, Thm 1 and abstract |
| exponent equations in BS(1,q) undecidable | Ganardi–Lohrey–Zetzsche arXiv 2002.03837, Thm 5.1 |
| addition from multiplication and successor | J. Robinson, J. Symbolic Logic 14 (1949) |

## Open

1. CV over ℤ[1/p] and over real quadratic O_K (rank-2 completion): the one cell where M3-CV and M3-SU disagree in what they would predict.
2. SU over function-field rings and non-noetherian rings (not treated).
3. Class-two groups with γ_2 of rank ≥ 2: a single-use partner then meets several coordinates of γ_2 and is effectively reused. This is why Roman'kov's single equation is undecidable. The fragment notion has to count partner uses per coordinate.

## Credits
Lipshitz; Bel'tyukov; Martínez-Ranero; Cerda-Romero; Hormazábal; Evertse–Schlickewei–Schmidt (via Martínez-Ranero); Kharlampovich, López, Miasnikov; Ganardi, Lohrey, Zetzsche; Büchi, Senger; Duchin, Liang, Shapiro; Garreta, Miasnikov, Ovchinnikov; J. Robinson; Koymans–Pagano; Bhargava–Burungale; DPRM.
