# Witness degree, fibre dimension and honest Diophantine definitions over C[z]

**Status: written proof, not independently audited.**

## Question

Over C[z], Hilbert's tenth problem is decidable in generic fibre dimension ≤ 1 (conditionally) and undecidable in fibre dimension 11 (products of Pell tori). With a unary bound on witness degree it becomes Hilbert's Nullstellensatz problem (companion package `DegreeBoundedHilbertTenthOverPolynomialRings`). Does complexity theory see the fibre-dimension boundary? How large must witness degrees be? Does NP = D hold over C[z] with polynomial-degree witnesses?

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | Generic fibre dimension 0: every continuous solution is polynomial, of degree ≤ ∏ deg F_i. So H10 over every ring between C[z] and C(C,C) (O(C), C^ω, C^∞ included) is the same problem there, decidable unconditionally, NP-hard, in EXPSPACE | PROVED |
| Thm 2 | Pell-torus products Π_P: least witness degree = least sup-norm of an integer zero of P. Bounded-degree solvability on this class is NP-complete (in P for fixed fibre dimension) | PROVED |
| Prop 3 | Bounded-degree solvability is NP-hard and in AM (from the announced ERH) in every fixed fibre dimension: it does not see the decidability boundary | PROVED |
| Thm 4 | A decidable class is H10-decidable iff its least witness degree is computably bounded; in fibre dimension 11 it is not (Sun's 11 unknowns) | PROVED |
| Prop 5.1 | Honestly Diophantine sets over C[z] (integer inputs, polynomial-degree witnesses, no false witnesses of any degree) lie in PSPACE, in CH, and in AM from the announced ExtendedRiemannHypothesis.Statement | PROVED from announced statement (AM part) |
| Prop 5.2 | Denef's definition of Z in C[z] needs witness degree exactly abs(a): not honest | PROVED |
| Thm 5.3 | Given Yu's NP = D over Z: NP = D over C[z] (integer inputs) iff Z is honestly Diophantine in C[z] | PROVED given Yu |
| Prop 5.4 | Counting allows honest definitions (degree ≥ c log abs(a) suffices), so it cannot settle the question | PROVED |
| — | Is Z honestly Diophantine in C[z]? | OPEN |

## Known versus new

KNOWN and cited: Denef's description of polynomial Pell solutions and undecidability of H10 over polynomial rings (1978); Sun's 11-unknown undecidability over Z; Koiran's AM theorem; refined Bezout inequality; the honest-Diophantine framework and NP = D over F_q[t] of `ShortSolutionsPolynomialRings`; Yu's NP = D (hexagon 2612.00279). The core of Theorem 1 (a continuous single-valued branch of an algebraic function on C is a polynomial) is classical. Not found in the literature: Theorem 1 as stated (fibre-dimension-0 collapse of the function-ring chain with an explicit degree bound), the exact unary witness law and NP-completeness for Pell-torus encodings, the characterisation of the fibre-dimension boundary by witness growth, and the equivalence of Theorem 5.3.

## Weakest step

Theorem 1 uses that a continuous section of a finite covering over C ∖ B picks out one irreducible component of degree 1; this rests on choosing B so that the horizontal part is smooth, unramified and has pairwise disjoint components over C ∖ B, which is standard but was checked only by hand. Theorem 5.3 inherits the informal soundness-over-Z claim of Yu's NP = D (the Lean formalisation of NP = D does not cover it).

## Open questions

1. Is Z honestly Diophantine in C[z]? Is composition, or degree comparison, Diophantine over C[z]?
2. Is fibre-dimension-0 H10 over C[z] in PSPACE?
3. An integer encoding over C[z] with witness degree sublinear in the value.

## Credits

J. Denef; Z.-W. Sun; P. Koiran; W. Fulton (refined Bezout); J. Yu; M. Davis, H. Putnam, J. Robinson, Yu. Matiyasevich. Builds on the repository packages ProductsOfPellToriOverPolynomialRings, PolynomialPointsOnTwistedTori, ContinuousComplexFunctionsOneVariable, ShortSolutionsPolynomialRings and DegreeBoundedHilbertTenthOverPolynomialRings.

See [Proof.md](Proof.md).
