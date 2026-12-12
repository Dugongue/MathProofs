# Wikipedia's list of unsolved problems with the 41 statements of Alpöge et al. as theorems: round-three index

This index continues [WikipediaUnsolvedListUnderAlpogeIndex](../WikipediaUnsolvedListUnderAlpogeIndex/). It covers five new packages and lists every entry of Wikipedia's "List of unsolved problems in mathematics" examined in this round. As before, the 41 statements announced by Alpöge et al. (Dec 2026) are used as theorems, and so are the results derived from them, including the undecidability of Hilbert's tenth problem over every number field (Bhargava–Burungale, arXiv 2611.16130, 2612.08971).

**Status:** written proofs, not independently audited; uses the 41 statements of Alpöge et al. (Dec 2026) as theorems. An entry that is literally one of the 41 statements is not repackaged.

## Packages of this round

| Package | Headline | Score | sha |
|---|---|---|---|
| [BuchiProblemIsSolvedAndAdditionWithSquaresIsUndecidableOverEverySubringOfEveryNumberField](../BuchiProblemIsSolvedAndAdditionWithSquaresIsUndecidableOverEverySubringOfEveryNumberField/) | Büchi's problem holds with M = ack(23, 9) + 8. Addition with a squares predicate is positive-existentially undecidable over every subring of every number field. | 5 | d0b1a72 |
| [BuchiProblemHoldsAndDiagonalQuadraticSystemsAreUndecidableOverEveryNumberField](../BuchiProblemHoldsAndDiagonalQuadraticSystemsAreUndecidableOverEveryNumberField/) | Overlaps the previous package, which was written independently. It adds the reduction to pure diagonal systems Σ a_ij y_j² = e_i over every number field and over ℤ. | 4 | 6b86c9e |
| [BrowkinBrzezinskiNConjectureHoldsForFourIntegers](../BrowkinBrzezinskiNConjectureHoldsForFourIntegers/) | The n conjecture for n = 4 with the sharp exponent 3 = 2n − 5. | 6 | 6bed35a |
| [UnitSquareRationalDistancePointsAvoidItsSideLinesAndSymmetryAxesAndAreFewOnEveryLine](../UnitSquareRationalDistancePointsAvoidItsSideLinesAndSymmetryAxesAndAreFewOnEveryLine/) | No rational-distance point lies on a side line, mid-line or diagonal, and every line has uniformly few. An infinite family must lie over a plane curve of degree ≥ 2. | 4.5 | 19837fe |
| [MagicSquaresOfSquaresAreUniformlyFewOrLieOnACurveOverAPlaneCurveOfDegreeTwo](../MagicSquaresOfSquaresAreUniformlyFewOrLieOnACurveOverAPlaneCurveOfDegreeTwo/) | 3×3 magic squares of distinct squares are uniformly few or form a rational or positive-rank elliptic family. No family lies over a line in Lucas' parameters. | 4.5 | fd7ddbf |

## Entries examined this round

| Entry | Before | Now | Package / basis | sha |
|---|---|---|---|---|
| Büchi's problem | open (conditional package a2ae318) | **SOLVED as worded**: yes, M = ack(23, 9) + 8 | UniformBombieriLang + Vojta (2000) | d0b1a72, 6b86c9e |
| For which number fields does Hilbert's tenth problem hold? | open | **SOLVED as worded**: for none, either over K or over O_K | Bhargava–Burungale + the 41 statements (fields); Koymans–Pagano arXiv 2412.01768, Alpöge–Bhargava–Ho–Shnidman arXiv 2501.18774 (rings of integers); our H10 packages, index 9b45fba | — |
| Manin conjecture (as worded on the list) | open | **SETTLED as worded: false** (classical: Fermat cubic surface; Batyrev–Tschinkel 1996). The repaired statement is mapped elsewhere | RepairedManinStatementKnownAndOpenRegions | f695228 |
| Mazur's conjectures (topology section) | open | **SETTLED as worded: false** (ℤ Diophantine in ℚ; Colliot-Thélène–Skorobogatov–Swinnerton-Dyer) | Mazur packages | b1ed014, 5d67415, 805a496, d91d81c |
| n conjecture | open | SOLVED for n = 4 (sharp exponent 3); n ≥ 5 open, with the exact obstruction | BrowkinBrzezinski… | 6bed35a |
| Unit square rational-distance problem | PARTIAL (round 2) | PARTIAL: no point on the 8 symmetry/side lines; any infinite family lies over a curve of degree ≥ 2 | UnitSquare… | 19837fe |
| Magic square of squares (3×3) | open | PARTIAL: uniformly few or a nonlinear family; existence open | MagicSquares… | fd7ddbf |
| Goldbach, Lemoine | open | PARTIAL, classical (Goldbach exceptions ≤ N^{1/2+ε} from GRH) | ERH | — |
| Linnik's theorem problems | open | PARTIAL, classical: L ≤ 2 | ERH | — |
| Legendre, Brocard's conjecture | PARTIAL | unchanged; below log³ N exceptions needs pair-correlation input | — | — |
| Lang–Trotter | open | upper bounds only | ERH + Artin holomorphy | — |
| Perfect cuboid | PARTIAL | unchanged; Stoll–Testa Question 7.5 is the gap | — | — |
| Beal, Brocard's problem, Goormaghtigh, Erdős–Mollin–Walsh, LPS k ≥ 7 | explicit finite checks | unchanged; every bound passes through a tower constant, so no check is feasible | — | — |
| LPS k = 5, 6, 8; Taxicab(5, 2, n); Erdős–Moser; Erdős–Straus; three cubes | open | not reached | — | — |
| Wieferich family, Wall–Sun–Sun, Lehmer and Carmichael totient, Catalan–Dickson, Agoh–Giuga, Agrawal, Feit–Thompson | open | not reached (existence or divisibility questions) | — | — |
| Real quadratic h = 1, Kummer–Vandiver, Siegel regular-prime density, Erdős–Turán | open | not reached (statement 34's torsion bound is vacuous at ℓ = p) | — | — |
| Section conjecture, congruent number problem | open | not reached (nothing on Galois sections, Ш or elliptic L-functions) | — | — |
| Algebra, group theory, model theory, dynamics, set theory, topology (other entries) | open | not reached. The sweep found no further entry touched by the 41 statements or by H10 over number fields. Th(ℂ(t)), ℤ_p((t)), Tarski's exponential problem and Hilbert 9/12 are unchanged from round 1 | — | — |

## Running count of entries settled as worded (rounds 2–3)

- Round 2 (9): idoneal numbers (65), Artin's primitive-root conjecture, Siegel zeros, Lindelöf hypothesis, density hypothesis, Pillai, Hall (ε-form), Fermat–Catalan, Skolem problem.
- Round 3 (4): Büchi's problem; Hilbert's tenth problem over number fields; Manin conjecture as worded (false); Mazur's conjectures (false).
- **Total: 13.** In addition, 7 entries are literally among the 41 statements: Bombieri–Lang, Vojta, abc, Szpiro, Zilber–Pink, the Extended Riemann Hypothesis, and uniform boundedness. Several round-2 and round-3 items are settled only as classical consequences (Artin, Siegel zeros, Lindelöf, density, Manin) or are index corrections rather than new mathematics (H10 over number fields, Manin, Mazur).

## Open questions

- Feasible constants: every Diophantine finite check still passes through a tower.
- Curves of genus ≤ 1 over plane curves of degree ≥ 2 on three surfaces: the cuboid surface (Stoll–Testa Q7.5), the unit-square surface, and the magic-square surface.
- The n conjecture for n ≥ 5; LPS k = 5, 6, 8.

## Credits

Alpöge et al. (Dec 2026, 41 statements); Bhargava–Burungale (arXiv 2611.16130, 2612.08971); Koymans–Pagano (arXiv 2412.01768); Alpöge–Bhargava–Ho–Shnidman (arXiv 2501.18774); Vojta; Browkin–Brzeziński; Stoll–Testa; Auel–Singer (arXiv 2609.09351); Bruin–Thomas–Várilly-Alvarado (arXiv 1912.08908); Batyrev–Tschinkel; Colliot-Thélène–Skorobogatov–Swinnerton-Dyer; Hardy–Littlewood; Lamzouri–Li–Soundararajan.

Notes: [Proof.md](Proof.md).
