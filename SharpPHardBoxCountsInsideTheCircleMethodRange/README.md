# #P-hard box counts inside the circle-method range

Status: **written proof, not independently audited.** Informal mathematics only; nothing here is formalised.

The circle method gives smooth asymptotics for zeros of nonsingular forms in many variables, counted in dilated boxes. Does this smoothness prevent #P-hardness of box counts? No. The nonsingular five-variable quadric x² + uz − vt, squarely inside Birch's range, has #P-complete box counts. The asymptotics concern dilates of one fixed box, a one-integer family of inputs; the hard inputs vary the shape and position of the box.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | Counting integer zeros of the nonsingular form x² + uz − vt in boxes (binary endpoints, degenerate sides allowed) is #P-complete under parsimonious reductions | PROVED |
| Thm 2 | Same for the nonsingular quaternary form xy − zw, #P-hard under Las Vegas Turing reductions | PROVED |
| Seed | "Box counts of forms in the Birch range are smooth, hence not #P-hard" | KILLED |
| 3.1 | Exact complexity of N(PΩ) for dilates of a fixed box | OPEN |
| 3.2 | Relative approximation is in BPP^NP for every #P function (Stockmeyer), so it gives no distinction | KNOWN |
| 3.3 | Boxes with all sides long | OPEN |
| 3.4 | Fixed ternary forms (e.g. x² + y² − z²) in thin boxes ("angle knapsack" over Gaussian primes) | OPEN |

## Known versus new

- KNOWN: Birch (1962); Heath-Brown (1996) for quadrics; Stockmeyer (1983); NP-completeness of the Manders–Adleman problem (1978).
- Not found in the literature: #P-hardness of box counting for a fixed nonsingular quadratic form. It follows from the companion package PointCountsOfTwoUnknownQuadraticsAndTodasTheorem.

## Weakest step

Theorem 2 depends on the Las Vegas prime-sampling step (Baker–Harman–Pintz) of the companion package. Theorem 1 depends on the window lemma there.

## Open questions

See items 3.1, 3.3 and 3.4 in the table. The sharpest is 3.3: does #P-hardness survive when every side of the box is long compared with a fixed power of its distance from the origin?

## Credits

B. J. Birch; D. R. Heath-Brown; L. Stockmeyer; K. Manders and L. Adleman; R. Baker, G. Harman and J. Pintz.

See [Proof.md](Proof.md).
