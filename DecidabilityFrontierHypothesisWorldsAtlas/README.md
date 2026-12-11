# DecidabilityFrontierHypothesisWorldsAtlas

**Status: written proof, not independently audited.**

A *hypoworld* (hypothesis world) is an open hypothesis H together with everything already proved, closed under every implication we hold; pairing two hypotheses tests them for contradictions and joint consequences. This package runs that method on the undecided decidability questions of the Manin/Ganz programme (Hexagon 2612.00484, 2612.00734, 2612.00860): the three hard cores of QS(4), the product threshold m\*, Hilbert's tenth problem over ℤ in few unknowns, H10 over ℂ(t) with the constant t, H10 over imaginary quadratic fields and the concurrence wall there, Th(ℝ, exp), the graph of j, and the theory of (ℂ, CM points of A_g). It records the single-world closures, the pair worlds that are contradictory or produce joint consequences, two equivalence classes of open problems, and what was killed. The strongest new item is in the companion package ThreeFourFiveProductsComputeMordellWeilGroups (deciding three-product systems computes Mordell–Weil groups of full-2-torsion curves, so non-computable ranks force m\* = 3); this atlas places it among the other worlds.

## Worlds used

Single: QS(4) and its cores Γ, Σ, Δ decidable; H_3, H_5 decidable (product systems); U_3 (one equation, three unknowns over ℤ) decidable; RANK (ranks over ℚ computable); HT(ℂ(t); t) decidable; RHO (Picard numbers of elliptic surfaces over ℚ̄ computable); H10(K) decidable for imaginary quadratic K; WSC (weak Schanuel) ⇔ Th(ℝ, exp) decidable; the j-graph ∃⁺-theory in Σ⁰₁; Th(ℂ, CM_{A_g}) decidable. Pairs: listed in the table.

## Results

| # | Statement | Type | Status | Score |
|---|---|---|---|---|
| 1 | HT(ℂ(t); t) ≡_m HT(ℚ̄(t); t), and both are Σ⁰₁ | — (lemma) | PROVED (folklore specialization) | 3 |
| 2 | HT(ℂ(t); t) decidable ⇒ Picard numbers of all elliptic surfaces over ℚ̄ computable; so ¬RHO ⇒ HT(ℂ(t); t) undecidable | D / B | PROVED (from HilbertTenthForCurvesOverCtAndPicardNumbers) | 4.5 |
| 3 | For every imaginary quadratic K, four open problems are many-one equivalent: H10(K); faithful realisability over K of point–line configurations with every point on exactly 3 lines; rank-3 partial matrix completion over K; the upstairs CM-torsion theory ∃⁺Th(ℂ, ℚΛ) of a power of a CM elliptic curve with CM field K | C | PROVED modulo the cited reductions (the exact-degree-3 completeness is unaudited) | 4.5 |
| 4 | Each of the four in #3 being decidable is incompatible with "ℤ (equivalently ℚ) is Diophantine over K" | B | PROVED (immediate) | 3 |
| 5 | Unconditionally (in the WSC and the ¬WSC world): Th(ℝ, exp) is never many-one complete for Σ⁰₁ or Π⁰₁, and it is c.e. ⇔ co-c.e. ⇔ decidable ⇔ WSC | A | PROVED (elementary, plus e09a24c / Macintyre–Wilkie) | 3 |
| 6 | QS(4) decidable ⇒ RANK; H_5 or U_3 decidable ⇒ RANK; ¬RANK₂ ⇒ m\* = 3; ¬RANK ⇒ m\* ≤ 5 and k\* ≤ 3 | B / D | PROVED (companion package) | 5 |
| 7 | Γ decidable ⇔ RANK | C | PRIOR ART (Hexagon 2612.00860); re-derived by the congruence route | — |
| 8 | Pair QS(4) ∧ ¬RANK: contradictory; pair Δ ∧ ¬RANK: no contradiction found (Δ is off the rank axis) | B / — | PROVED / OPEN | 4 |
| 9 | j-graph: ∃⁺Th(ℂ, graph j) ∈ Σ⁰₁ ⇔ it is Σ⁰₁-complete; neither world contradicts any other world here | — | trivial / OPEN | — |
| 10 | Th(ℂ, CM points of A_g): only the ∃⁺ part is placed (conditional on announced effective André–Oort); the full first-order theory | — | OPEN | — |

Killed (with reason): "QS(4) core 1 decidable ⇒ core 2 undecidable" and every other pair contradiction among Γ, Σ, Δ (all three are decidable in the world of finite Ш + explicit abc + integral Brauer–Manin, so no pair is contradictory); "H10(K) decidable for one imaginary quadratic K ⇒ for all" (no reduction between different K is known); "Th(ℝ, exp) ≡_T 0′ is excluded" (not provable: in the ¬WSC world it may hold); "the j-graph is Σ⁰₁ under Schanuel" (the needed atypical-witness certification is a Zilber–Pink-type statement with transcendental constants; no proof found); trilinear Manin and Stage(RCF) were not attempted.

## Open questions

1. Is HT(ℂ(t); t) Σ⁰₁-complete, or of intermediate c.e. degree? Is it ≤_T RHO?
2. Is H10(K) decidable for some imaginary quadratic K? Does any problem in the class #3 reduce to another K?
3. In the ¬RANK world, is k\* = 2?
4. Does any of Σ, Δ carry rank information (a reduction RANK ≤_T Δ would make Δ ∧ ¬RANK contradictory)?

## Credits

D. Ganz, Hexagon 2612.00484, 2612.00734, 2612.00860. Packages cited: ThreeFourFiveProductsComputeMordellWeilGroups, HilbertTenthForCurvesOverCtAndPicardNumbers, UnconditionalGenusOneDecidabilityOverCt, BoundedDegreeConcurrenceUniversality, FieldClassificationOfTheConcurrenceWallAtThree, ConcurrenceWallForMatroidsAndArrangements, UpstairsSpecialSetsAreH10OfTheTrapField, TheTrapFieldLawFinalDichotomy, RealExponentialDecidabilityIsZeroRecognition, QuadraticSystemsInFourUnknownsThreeHardCores, GammaCoreCongruenceFilterIsEffective. Classical: A. Macintyre and A. Wilkie (Th(ℝ, exp) under Schanuel), Th. Schneider, J. Denef (H10 over rings of integers), M. Bhargava and A. Burungale (ℤ Diophantine in ℚ), B. Sturmfels, T. Scanlon (arXiv 2508.17485).

Proofs: [Proof.md](Proof.md).
