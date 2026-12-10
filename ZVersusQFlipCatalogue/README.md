# When integers are decidable and rationals are not: a vetted catalogue

Status: informal, not independently audited. Proofs of the new items are in `Proof.md`. Every external theorem cited with a number was opened. Results cited by name only are marked "not opened".

## Why a mathematician outside logic should care

The usual intuition is that ℚ is tamer than ℤ: the reals are decidable (Tarski), the integers are not (Matiyasevich), and the rationals lie in between. Yet rank-two matrix completion, equations in SL₂, and line reachability for 2 × 2 matrices are all algorithmically solvable over ℤ and unsolvable over ℚ. This catalogue checks every such "flip" we could find against an opened source. The genuine flips come from two concrete facts. First, ℤ has only the units ±1, so nothing can be stretched, while ℚ can stretch by any nonzero factor and thereby rebuilds multiplication. Second, a box contains finitely many integers but infinitely many rationals. The second effect disappears as soon as size is measured by height instead of absolute value. Several examples that circulate informally are wrong or misattributed, and the verdicts below say which.

## New results in this package

All four are elementary. Theorem A also follows from Bhargava–Burungale Cor. 1.2(5) (projective varieties). Theorem B and Lemma C are plausibly folklore, but we found no written source for either. The value of the package is the vetting.

**Theorem A (boxes do not simplify ℚ).** For every fixed rational β > 0, deciding whether a polynomial with integer coefficients has a rational zero in the box [−β, β]ⁿ is many-one equivalent to H10(ℚ), and hence undecidable (Bhargava–Burungale). The reduction uses the surjection (A, B) ↦ A/(β²/2 − B²) from the box onto ℚ, whose pole is at an irrational point. Over ℤ the boxed problem is a finite search. The companion package AdelicCompactnessLawForBoundedEquations proves a stronger statement: every subring of ℚ other than ℤ has an undecidable boxed problem, and the flip disappears for adelic or height boxes. That package also treats height-bounded piecewise-affine reachability. The two-line proof here, for ℚ, is an alternative.

**Theorem B (one-dimensional integer piecewise-affine maps).** Reachability for piecewise-affine maps ℤ → ℤ with finitely many interval pieces (unbounded allowed) is decidable. With residue-class pieces it is undecidable (Conway). In ℤ² with polyhedral pieces it is undecidable (Minsky). Over ℚ ∩ [0,1) it is a well-known open problem.

**Lemma C (rank-one groups).** For Aff, the Borel subgroup B, GL₂ and, in characteristic ≠ 2, B ∩ SL₂ and SL₂ over an infinite field K, the field is e-interpretable with two constants by conjunctions of equations: torus conjugation dilates the unipotent coordinate, and every element is a difference of two dilation factors. So DP(G(ℚ)) ≡ H10(ℚ) is undecidable, while DP(G(ℤ)) is decidable (virtually abelian or virtually free). The general law for linear algebraic groups and intermediate rings is the companion package UnitDilationLaw. Lemma C is here so that the table rows are self-contained. It is not covered by the higher-rank results (Bunina–Myasnikov–Plotkin, Voronetsky arXiv 2504.14364, Myasnikov–Sohrabi), all of which need rank ≥ 2 or n ≥ 3.

**Proposition D (reverse flips).** Because ℤ is Diophantine in ℚ, no reverse flip ("ℚ decidable, ℤ undecidable") survives for full Diophantine problems. The surviving reverse flips all live in fragments too small to absorb the degree-4 Bhargava–Burungale definition: linear programming versus integer linear programming, ax² + by = c, and similar.

## Verdicts on four circulating examples

| # | claim | verdict | reason (sources opened) |
|---|---|---|---|
| 1 | Piecewise-affine maps on [0,1]^d, rational data: reachability undecidable over ℚ for d = 1 or 2, trivial over ℤ in a box | **half wrong** | d = 2 undecidable (Koiran–Cosnard–Garzon Thm 3.1, as quoted in arXiv 2301.09752). d = 1 is **open**, even with two intervals, and decidable for injective two-interval maps (arXiv 2301.09752, Thm 1.1). The ℤ side is decidable only because of the box: ℤ² without a box is undecidable. Mechanism: compactness (M2) only. |
| 2 | Polynomial systems with \|x_i\| ≤ B: decidable over ℤ, no simplification over ℚ | **correct, with the wrong justification** | The map y ↦ 2y/(1+y²) sends ℚ *into* the box, which gives only the easy direction. Theorem A gives the needed map *from* the box *onto* ℚ. Mechanisms: M2 + M4 (an irrational pole). Under bounded **height** the ℚ side is finite (Northcott), so the flip vanishes. |
| 3 | (ℝ, +, <, ℤ) decidable, (ℝ, +, <, ℚ) undecidable | **false** | Both decidable. (ℝ, <, +, ℤ): Skolem, Weispfenning, Miller (stated in Hieronymi arXiv 1505.08055). (ℝ, <, +, ℚ) is a dense pair of models of DOAG, whose theory is complete by van den Dries (Fund. Math. 1998, as stated in Hieronymi–Nell arXiv 1511.00130 §5) and recursively axiomatised, hence decidable. With multiplication both are undecidable. |
| 4 | Linear loop termination with rescaling or fractional parts: decidable over ℤ, undecidable over ℚ, citing arXiv 2611.06562 | **misattributed; the claim as stated is unsupported** | arXiv 2611.06562 is "Mortality Is Undecidable for 2 × 2 Integer Matrices" and says nothing about loops. Linear loop termination is decidable over ℝ, ℚ and ℤ (Tiwari; Braverman; not opened). With fractional parts it is example 1. Mortality itself is the same problem over ℤ and ℚ (clear denominators, its App. F). The flip that the paper does contain is row F5 below. |

## The vetted catalogue of genuine flips (ℤ decidable, ℚ undecidable)

Mechanisms: **M1** units and scales (dilations), **M2** compactness (finite boxes), **M3** denominators and valuations, **M4** density of ℚ in ℝ.

| | problem | over ℤ | intermediate rings | over ℚ | mech. | source |
|---|---|---|---|---|---|---|
| F1 | rank ≤ 2 completion of a partial matrix | D, NP-complete | ℤ_(p), p ≥ 11: U | U | M1 | public packages RankTwoIntegerMatrixCompletionIsDecidable (and ManinAIFrontiers/completion), RankTwoRationalMatrixCompletionIsUndecidable, RankTwoCompletionAndTheUnitsOfTheRing |
| F2 | single-commutator systems [x_i, y_j] = c in the Heisenberg group H₃ | D | — | U | M1 | RankTwoRationalMatrixCompletionIsUndecidable (update), OneCommutatorSystemsAndFibres |
| F3 | partial cross-Gram data of the hyperbolic plane | D | — | U | M1 | CorrectionsToRankTwoIntegerMatrixCompletionIsDecidable, RankTwoRationalMatrixCompletionIsUndecidable |
| F4 | systems of equations with constants in Aff, B, B ∩ SL₂, SL₂, GL₂ | D (virtually abelian / virtually free) | ℤ_(p): U (UnitDilationLaw); ℤ[1/p]: **open** (contains BS(1,p), whose DP is open) | U | M1 | Lemma C; Dahmani–Guirardel, Diekert–Elder arXiv 1701.03297; KLM arXiv 1903.10068 v3; Gray–Levine arXiv 2607.24189 |
| F5 | reachability of a rational line in P¹(ℚ) under a finitely generated matrix semigroup | D for generators in SL₂(ℤ) | U already for integer generators of determinant ±p, i.e. in PGL₂(ℤ[1/p]) | U | M1 + M3 | Potapov–Semukhin arXiv 1510.03227 Thm 14; arXiv 2611.06562 Thm 3.2 (preprint, unaudited) |
| F6 | polynomial systems in a box | D (finite; NP-hard) | — | U | M2 + M4 | Theorem A |
| F7 | piecewise-affine reachability in a box, d = 2 | D (finite) | — | U | M2 | Koiran–Cosnard–Garzon, as quoted in arXiv 2301.09752 |

F5 is the only case found where denominators (M3) make the rational side harder. The p-adic valuation is the machine's memory, and the determinant p is invertible only after p is inverted, so M1 and M3 are two faces of one fact.

## Non-flips (vetted controls)

| problem | ℤ | ℚ | source |
|---|---|---|---|
| 2 × 2 mortality | U (preprint) | U, the same problem | arXiv 2611.06562, Thm 1.1 and App. F |
| first-order theory with + and < plus a predicate for ℤ or for ℚ | D | D | example 3 |
| linear loop termination; orbit problem | D | D | Braverman / Tiwari (not opened); Kannan–Lipton (as quoted in arXiv 2301.09752) |
| one quadratic equation | D (Siegel; not opened) | D (Hasse–Minkowski) | classical |
| systems of quadratic equations; rank ≥ 3 completion; 3-tensor rank-2 completion | U | U | MRDP; Bhargava–Burungale; TensorRankTwoCompletionIsUndecidable |
| DP of GL_n, SL_n, n ≥ 3; Chevalley groups of rank ≥ 2 | U | U | Myasnikov–Sohrabi; Bunina–Myasnikov–Plotkin; Voronetsky arXiv 2504.14364 (all need rank ≥ 2) |
| rational-subset membership in GL₂ | D (virtually free) | f.g. G with GL₂(ℤ) < G < GL₂(ℚ): either GL₂(ℤ) × ℤ^k or containing a BS(1,q)-extension; **open** in the second case | Diekert–Potapov–Semukhin arXiv 1910.02302, abstract |

## Reverse flips (ℚ easier): the control group

| problem | ℤ | ℚ | status after Bhargava–Burungale |
|---|---|---|---|
| H10 | U | was open | collapsed: U |
| Mazur's conjecture on the topology of rational points | — | — | refuted (BB, remark after Cor. 1.2) |
| linear programming | NP-complete | P | survives (fragment) |
| ax² + by = c | NP-complete (Manders–Adleman; not opened) | P | survives (fragment) |
| residue-class (Collatz-type) maps | U (Conway; not opened) | no counterpart | survives: M3 making ℤ harder |

## Open cells

1. The ℤ[1/p] band in F4: DP of BS(1,p), of Aff(ℤ[1/p]) and of SL₂(ℤ[1/p]). The torus only supplies multiplication by S-units, and differences of two S-units do not cover ℤ[1/p].
2. One-dimensional rational piecewise-affine reachability. Is there a ℤ/ℚ flip in dimension one, or is the ℚ side decidable too?
3. Genus-one curves. Integral points are effectively computable (Baker–Coates; not opened), while no algorithm is known for rational points. A genuine flip would follow if rational points on genus-one curves were shown undecidable as a family. Expected answer: decidable under finiteness of Sha, so probably not a flip.
4. Anisotropic groups, such as norm-one units of a quaternion division algebra over ℚ. They have no unipotents, so M1 does not apply. Is DP(G(ℚ)) decidable? (Raised in UnitDilationLaw.)
5. F5 with determinants ±2, or with a single extra generator (questions posed in arXiv 2611.06562, §H).

## Credits

Bhargava–Burungale (arXiv 2611.16130); Quartz–Shevchenko–De Sterck–Liu (arXiv 2611.06562); Potapov–Semukhin; Diekert–Potapov–Semukhin; Ghahremani–Kelmendi–Ouaknine; Koiran–Cosnard–Garzon; Bournez–Kurganskyy–Potapov; Hieronymi; Hieronymi–Nell; van den Dries; Kharlampovich–López–Myasnikov; Gray–Levine; Dahmani–Guirardel; Diekert–Elder; Voronetsky; Bunina–Myasnikov–Plotkin; Myasnikov–Sohrabi; Conway; Minsky; Manders–Adleman. Repository packages cited by name.
