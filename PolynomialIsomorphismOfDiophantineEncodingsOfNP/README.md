# PolynomialIsomorphismOfDiophantineEncodingsOfNP

**Status: written proof, not independently audited.**

The polynomial-time analogue of the Myhill collapse for Diophantine problems, with NP = D (Yu, hexagon 2612.00279) in place of the DPRM theorem and the Berman–Hartmanis conjecture in place of Myhill's theorem. Which Diophantine encodings of NP-complete problems are p-isomorphic to SAT, and what blocks it?

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Every NP set is literally the set of positive values of a fixed integer polynomial (read through the bijective numeral w ↦ val(1w)), with polynomial-height witnesses | PROVED (MRDP + Lagrange + NP = D) |
| 2 | "Every NP-complete Diophantine value set is p-isomorphic to SAT" is equivalent to the Berman–Hartmanis conjecture; an unconditional proof would give P ≠ NP | PROVED |
| 3 | Bounded systems and single equations (height bound in unary, binary coefficients) are first-order isomorphic to SAT | PROVED (folklore-level, via Agrawal) |
| 4 | A suitable fixed polynomial with binary parameter is first-order isomorphic to SAT | PROVED (via Agrawal) |
| 5 | Positive-definite quadratic polynomials in 4 unknowns with an integer zero: in NP, NP-complete, and p-isomorphic to SAT, with padding supplied by unimodular changes of variables | PROVED (from Manders–Adleman and Gauss) |
| 6 | Fixed shape with unary coefficients: sparse; NP-complete iff P = NP; never p-isomorphic to SAT | PROVED (from Mahaney) |
| 7 | Length-determined bijections preserve the census; a complete set and its one-bit padding are first-order isomorphic but never length-determined isomorphic | PROVED |
| 8 | Is the definite 4-unknown problem complete under first-order reductions? | OPEN |

## Known versus new

Known and cited: Berman–Hartmanis padding theorem; Agrawal's AC⁰ isomorphism theorem (and Agrawal–Allender–Rudich, Agrawal–Allender–Impagliazzo–Pitassi–Rudich); first-order completeness of SAT (Dahlhaus, Immerman); Mahaney and Berman on sparse and tally sets; Manders–Adleman NP-completeness of αx² + βy = γ over N; Gauss's three-triangular-number theorem; Kurtz–Mahaney–Royer (random oracle). Not found in the literature: the exact equivalence in item 2, the definite four-unknown encoding, and the unimodular padding. Each is short given the cited inputs; item 5's encoding may be folklore.

The main conceptual point: at the c.e. level a fixed-shape encoding with unary coefficients is still computably isomorphic to the halting set; at the NP level it leaves the complete degree unless P = NP. The coefficient alphabet decides completeness itself, not only the isomorphism type.

## Weakest step

Items 3 and 4 rest on Agrawal's isomorphism theorem, cited and not re-proved. Item 5 uses the Manders–Adleman reduction as a black box (deterministic, as recorded by Lagarias).

## Open questions

- First-order completeness of the definite 4-unknown problem, or of any fixed shape of degree 2 (the known reductions use Chinese remaindering over many primes).
- Is the definite problem with 2 or 3 unknowns NP-hard over Z? Over N two unknowns suffice (Manders–Adleman), but nonnegativity costs unknowns over Z.
- A natural one-parameter family (fixed polynomial, fibres of a given geometric type) that is NP-complete; by item 1 such families exist with high-dimensional fibres.

## Credits

L. Berman, J. Hartmanis; M. Agrawal; E. Allender; S. Rudich; R. Impagliazzo; T. Pitassi; E. Dahlhaus; N. Immerman; S. Mahaney; K. Manders, L. Adleman; J. C. Lagarias; C. F. Gauss; J.-L. Lagrange; H. Putnam; Y. Matiyasevich, J. Robinson, M. Davis; S. Kurtz, S. Mahaney, J. Royer; N. T. Sardari (related conditional results); Yu (NP = D).

Files: Proof.md.
