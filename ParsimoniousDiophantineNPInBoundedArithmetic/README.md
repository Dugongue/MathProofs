# ParsimoniousDiophantineNPInBoundedArithmetic

**Status: written proof, not independently audited.**

The package ParsimoniousDiophantineRepresentationsOfNP (unaudited; repaired once) gives polynomial-height Diophantine representations whose box witnesses are in polynomial-time bijection with accepting computations, so D₁ = UP and box counts are #P. Here: an independent re-derivation of its uniqueness gadgets, removal of its one analytic input, and the question of which bounded-arithmetic theory proves it.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | The uniqueness gadgets (Pell index, Padé multiplier, prime product M, order-preserving labels, inclusion) re-derived; no error found | CHECKED |
| 2 | Taking the Padé parameter U + 5 instead of U + 1 makes the approximant strictly decreasing on the relevant odd numbers, from the source's own error estimate; the Gauss–Legendre monotonicity lemma is no longer needed | PROVED (given the source's Lemma 4) |
| 3 | Witness maps: inverse in AC⁰; forward map polynomial-time, and uniform TC⁰ except one gcd certificate | PROVED |
| 4 | S¹₂ proves the bijection form of D₁ = UP and #P = box counts | CONDITIONAL on S¹₂-provable soundness of the plain NP = D construction (stated, unaudited, in BoundedArithmeticNPEqualsD) |
| 5 | VTC⁰ proves the same | CONDITIONAL as in 4, plus a TC⁰ canonical choice of the Padé multiplier |
| 6 | If S¹₂ proves that two polynomial-height representations are complementary, the set is in P (T¹₂: PLS); examples: factoring, four squares | KNOWN pattern (Buss; Buss–Krajíček) |
| 7 | An unconditional independence result one level above "multiplication as a relation" | OPEN |

## Known versus new

Known and cited: Buss's and Buss–Krajíček's witnessing theorems; Hesse–Allender–Barrington (division and iterated multiplication in uniform TC⁰); Jeřábek (iterated multiplication in VTC⁰); Kummer; Berarducci–Intrigila (Lagrange in weak arithmetic); Rabin–Shallit and Pollack–Treviño (randomized four squares). Not found in the literature: item 2 and the provability analysis of items 3–5, which concern a construction from December 2026 (Yu, hexagon 2612.00279, and its short proof in this repository).

## Weakest step

Item 2 uses the exact form of the source's Padé error estimate, quoted and not re-derived. Items 4 and 5 are conditional on the formalisation of the plain construction, which is stated in this repository but not audited.

## Open questions

- A gcd-free canonical choice of the Padé multiplier, which would put the whole witness map in TC⁰ and make item 5 depend only on the plain construction.
- Independence of the parsimonious statement (or of MRDP) from the true universal theory of AC⁰ with polynomially many product checks, or of AC⁰[p] with multiplication as a relation.
- Integer unknowns: a single-fold polynomial-height definition of N inside Z is still missing.

## Credits

S. Buss; J. Krajíček; W. Hesse, E. Allender, D. A. M. Barrington; E. Jeřábek; E. Kummer; A. Berarducci, B. Intrigila; M. O. Rabin, J. O. Shallit; P. Pollack, E. Treviño; Yu (NP = D); Gauss and Legendre (quadrature, no longer needed).

Files: Proof.md.
