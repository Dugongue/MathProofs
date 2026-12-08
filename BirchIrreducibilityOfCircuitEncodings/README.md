# Birch-type hypotheses force irreducibility: the circle method on encoded circuits

Status: **written proof, not independently audited.** Informal mathematics only.

Question: can the Hardy–Littlewood circle method (main term = singular series × singular integral) estimate the number of accepted inputs of a circuit after the circuit is encoded as a polynomial system over Z counted in a box? This package fixes exactly what the known circle-method theorems can say about such encodings.

## Results

| # | Statement | Status |
|---|---|---|
| 0 | Birch 1962, Browning–Heath-Brown 2017, Rydin Myerson 2018, Schmidt 1985, Cook–Magyar 2014: hypotheses and the shape of the asymptotic; every one forces N > D (variables exceed total degree) | KNOWN (restated) |
| 1 | If the top forms satisfy N − dim V* ≥ R + 2 (much weaker than Birch's condition), the complex variety {F = 0} is nonempty, irreducible, of dimension N − R and generically reduced | PROVED |
| 2 | Hence any encoding whose input bits are polynomial functions taking finitely many complex values on the solution variety (x² = x in the ideal, and every re-encoding with the same complex variety) violates the Birch-type hypothesis for every circuit with ≥ 2 accepted inputs | PROVED |
| 3 | Finitely many integer zeros + any applicable circle-method asymptotic ⟹ 𝔖𝔍 = 0; with a nonsingular integer zero, 𝔖 > 0 and so 𝔍 = 0 (the real place carries the vanishing) | PROVED (elementary) |
| 4 | Fixed box: for Σ y_i(y_i − 1) = 0 on any box [a,b]^N whose integer points are exactly {0,1}^N (all 2^N are zeros), the scale-1 main term divided by 2^N tends to 0 or ∞, never to 1 | PROVED |
| 5 | Table of the four ways Booleanness can be imposed (equations / fixed box / height / residue classes) and what each does to the main term | PROVED except the height row (OPEN) and the residue row (standard, not written out) |
| – | Count at a single height scale B₀ for encodings with infinitely many integer zeros: is there a coefficient-effective error term strong enough? | OPEN (not found in the literature) |

## Known versus new

KNOWN: the circle-method theorems in row 0; Serre's normality criterion; Serre's multiplicity inequality and the associativity formula; Gnedenko's local limit theorem; the Gauss-sum evaluation of local densities of diagonal quadratics. Not found in the literature: the use of Theorem 1 as an obstruction for Diophantine encodings of circuits, Corollary 2, and Proposition 4 for arbitrary boxes. Theorem 1 itself is a routine piece of commutative algebra and may well be known in some form; we did not find it stated. We found no previous work applying the circle method to circuit satisfiability or acceptance-probability estimation.

## Weakest step

Step 3 of Theorem 1 (the multiplicity-one argument at the generic point of the variety at infinity), and in Proposition 4 the claim that the singular series stays between 1 and 3 (in particular the 2-adic factor, which is asserted from the standard Gauss-sum evaluation and not written out).

## Verdict

For the Diophantine (B → ∞) form of the programme "estimate #SAT of an encoded circuit by the circle-method main term", the main term is either 0 for every circuit or carries the full count inside one local factor, and the hypotheses of the circle method are incompatible with Booleanness that the complex variety can see. The programme fails at the main-term step, before rank or regularity is used. This is a negative result about one route; it says nothing about NEXP or NQP versus TC⁰, which remain open.

## Open questions

1. Is there any count-preserving encoding of a circuit with infinitely many integer zeros for which the main term at the height scale B₀ is provably within ±2^n/10 of the box count?
2. Does Theorem 1 extend to the Schmidt-rank (h-invariant) hypotheses with explicit constants, through a quantitative comparison of h with codim V*?

## Credits

B. J. Birch; T. D. Browning and D. R. Heath-Brown; S. L. Rydin Myerson; W. M. Schmidt; B. Cook and Á. Magyar; J.-P. Serre (normality and multiplicity); B. V. Gnedenko (local limit theorem). The parsimonious encodings are from ParsimoniousDiophantineRepresentationsOfNP in this repository.
