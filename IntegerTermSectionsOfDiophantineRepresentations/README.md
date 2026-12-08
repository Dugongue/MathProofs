# IntegerTermSectionsOfDiophantineRepresentations

**Status: written proof, not independently audited. Negative result for a proposed route to P vs NP; the main question (lower bounds for NP) is untouched.**

Since NP = D, every NP set has a Diophantine representation U(x, y) with polynomial-height witnesses. This note asks whether witness-finding, viewed as a *section* y = t(x) of the family U(x, ·) = 0 by integer terms, gives a ladder of lower bounds that the geometry of the fibres could climb. The bottom of the ladder collapses.

## Results

| # | Statement | Status |
|---|---|---|
| L1 | A section by cases in any term language L makes S quantifier-free L-definable, for every representation and every witness bound | PROVED (one line) |
| L3–L4 | Terms in +, −, ·, ≤, bit length ℓ and smash # are piecewise polynomial with poly(n) pieces on each input-length band; open formulas have poly(n) runs per band | PROVED |
| A | A set alternating superpolynomially often within one input length has no {+, −, ·, ℓ, #}-section in ANY Diophantine representation | PROVED |
| A1 | The even numbers have no such section, although parity is in AC⁰ | PROVED |
| A2 | Every NP-complete degree contains a set with no such section | PROVED |
| B | A section using also floor division puts S in uniform TC⁰; with multiplication and any bit access there is no term rung between AC⁰ and TC⁰ | PROVED from Hesse–Allender–Barrington and Chandra–Stockmeyer–Vishkin |
| B3 | A FTC⁰ section of the universal NP representation would give FP ⊆ FTC⁰; ruling it out is an explicit TC⁰ lower bound for an NP search problem | PROVED reduction; lower bound OPEN |
| C | Every Diophantine set has a representation by a system whose nonempty fibres are all non-special (product with a genus ≥ 2 curve with an integral point), with the same witness complexity | PROVED (corrected: holds for systems; the summed single equation U² + G² has a different complex fibre) |

## Verdict on the programme

- The lowest rung is unconditional but is decided by parity, not by NP-hardness, and does not see the fibres.
- Multiplication plus bit access is already the TC⁰ frontier (open; even NEXP ⊄ TC⁰ is open).
- "NP-hard fibres must be special" is false as stated. A version would need a representation-invariant notion of essential fibre.
- Effective Mordell / Bombieri–Lang type statements constrain points on general-type fibres. By C such fibres can be attached to any NP set for free, so they cannot detect NP-hardness on their own.

## Known versus new

Lemma 2 and the parity phenomenon are classical (Shepherdson 1964, open induction). Lemmas 3–4 extend it to bit length and smash and are very likely folklore. Proposition B is assembled from known TC⁰ arithmetic. Proposition C is elementary. The contribution is the verdict: the integer-term section lens gives no leverage below TC⁰ and none from fibre geometry without a new invariant.

## Weakest step

Lemma 3, the induction step for ℓ: the count of switching points uses that each P(x) ∓ 2^j has at most deg P real roots and that only poly(n) values of j occur on a band. Written once.

## Open questions

1. Is there a representation-invariant "essential fibre" of a Diophantine representation (for example the Zariski closure of the witness set modulo factors with constant sections) whose geometry is constrained by NP-hardness?
2. Does the universal NP representation have an FTC⁰ section? (A no answer is a TC⁰ lower bound for NP search; a yes answer gives FP ⊆ FTC⁰.)
3. Is there a natural term language containing multiplication strictly below TC⁰, for example with multiplication restricted to bounded-degree polynomials in the input?

## Credits

J. C. Shepherdson; A. K. Chandra, L. Stockmeyer and U. Vishkin; W. Hesse, E. Allender and D. A. M. Barrington; M. Furst, J. Saxe and M. Sipser; M. Ajtai; A. Razborov; R. Smolensky; R. Williams; F. Campana; G. Faltings; L. Adleman and K. Manders; J. Yu (NP = D). Effective Mordell and Vojta / Bombieri–Lang statements as announced by L. Alpöge (December 2026; full proofs not yet public).
