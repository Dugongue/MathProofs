# A one-sided three-port gate is universal

Status: informal, not independently audited. Theorem 4.1 is proved (DPRM, J. Robinson's identity). The decidability of the subfamilies uses UntwistedSplitInterfacesAreDecidable (same release), modulo Diekert–Elder.

**Question.** After the 2-edge path turned out universal through a 2 × 2 block with one readable direction on each side (TwoEdgePathIsUniversal, same release), the natural corrected conjecture was: universal ⟺ readable carrier functionals on both sides; families with readability on one side only should be decidable. Is that right?

**Answer.** No. Take rows u ∈ ℤ², columns v = (y, y′) ∈ ℤ⁴ and the three observations

  F_1 = u·y,  F_2 = u·y′,  F_3 = u·(y + y′).

All three forms share one left view, so no row carrier is readable. But the column carrier D = (Y, W, 1 − Y, 1) gives a single-equation product gate F_1((x, 1), D) = xY + W. Its input Y is read by F_2 against the row (1, z), and its output W is read by F_3 against the row (x′, 1). Every coefficient is 1, a mirror gate exists, and one fixed instance realises every c.e. set. Each pair of the three observations is decidable.

**Why it matters outside logic.** Integer rank-two factorisation completion (prescribed entries of M = RC with R, C integral of inner dimension 2) is decidable. It becomes universal as soon as the column factors are required to come in triples (y, y′, y + y′). So a single linear relation among factor columns, with no extra rank and no extra terms, turns a tame lattice problem into one that encodes every Diophantine equation.

## Results

| # | Statement | Status |
|---|---|---|
| 2.1 | 𝔉 = {u·y, u·y′, u·(y+y′)} is U-split (no readable row functional, so not two-sided), has π_V = 3 (one column carrier with two readers reading independent coordinates), and every two-element subfamily is split and untwisted, hence decidable. | proved (decidability via the companion package) |
| 4.1 | 𝔉 has one fixed universal instance (two right sides vary as e, n). Over every integral domain R, POLY(R) reduces to 𝔉. | proved |
| 4.2 | Sum observations create universality; matrix form with column triples (y, y′, y+y′); π = 3 ⇒ universal holds here although 𝔉 has no diagonal minor with π = 3. | proved |
| §5 | "One-sided ⇒ decidable" is false; it can hold only for exactly one readable direction (smallest open case u·(v_1,v_2), u·(v_3,v_2)). Both known universal gadgets (single-equation gate with two readable directions; 2 × 2 dual-basis block with one on each side) have total readable dimension 2, and the general decidable side (no readout) has 0. | proved / conjecture stated |

## Corrected law (conjecture)

For an untwisted one-term family of integral forms (constants allowed): **universal ⟺ some gate form has total readable carrier dimension ≥ 2** (row side plus column side). Proved: dimension 0 ⇒ decidable, for every such family (UntwistedSplitInterfacesAreDecidable). Dimension ≥ 2 ⇒ universal: on one side for single forms of rank ≥ 3, diagonal minors and 𝔉; split over both sides for diagonal families and the dual-pairing criterion. Open: total readable dimension exactly 1, and twisted families.

## Prior art and credits

J. Robinson (addition from multiplication in domains); DPRM; the gate/reader calculus of PortNumberOfBilinearInterfaces; the slot bookkeeping of SupportGraphDichotomyForDiagonalInterfaces Thm 2; the 2 × 2 block of TwoEdgePathIsUniversal (same release). The universality of two-term rank-two systems (RankTwoIntegerMatrixCompletionIsDecidable Thm B) is close: F_3 = u·y + u·y′ is a two-term sum with a shared row, but here it is a single observation of a one-term interface. We found no earlier statement of the column-triple completion result.

## Open

1. Two readable directions on one side ⇒ universal, in general. The compile here uses readers aligned with the gate's input and output coordinates and both gate orientations; general readers read an arbitrary basis of the carrier's dual.
2. Exactly one readable direction on one side: u·(v_1, v_2), u·(v_3, v_2) on ℤ² × ℤ³.
3. Which linear relations among factor columns (beyond c_k = c_i + c_j) keep rank-two factorisation completion decidable? By the companion package: exactly those whose observation planes stay split (independent under all pins), if untwisted.
