# The first digit beyond the Ax–Katz bound is ⊕P-complete for cubics

Status: **written proof, not independently audited.** Informal mathematics only; nothing here is formalised.

Ax–Katz forces the number of zeros of a degree-d polynomial over F₂ in n variables to be divisible by 2^{⌈n/d⌉−1}. All digits below that bound are 0 for every polynomial. This package determines the complexity of the first free digit.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | For d ≥ 2, n = dk: Z(f)/2^{k−1} ≡ (number of perfect matchings of the d-uniform hypergraph of degree-d monomials of f) mod 2 | PROVED (elementary; presumably the q = 2 case of Hou's 2015 coefficient criterion, made explicit) |
| Cor 2 | d = 2: the digit is a Pfaffian over F₂, computable in polynomial time | PROVED / KNOWN in substance (Dickson) |
| Thm 3 | d = 3, 3 \| n: the digit is ⊕P-complete, and equivalent to parity of perfect matchings in 3-uniform hypergraphs. Also for every d divisible by 3 | PROVED (uses cited parsimonious reductions) |
| Prop 4 | For all d, n the digit is in ⊕P | PROVED |
| — | d ≥ 4 not divisible by 3; the first p-adic digit for odd p | not checked |

## Reading

Point counts over F₂ have exactly ⌈n/d⌉ − 1 forced zero digits, and the next one is already as hard as ⊕SAT for cubics (Pfaffian-easy for quadratics). Over Z in a box nothing is forced: the parity of the number of natural points of x² + βz = ν is ⊕P-complete (companion package PointCountsOfTwoUnknownQuadraticsAndTodasTheorem).

## Known versus new

- KNOWN: Ax (1964), Katz (1971); elementary proofs (Ward, Wilson); Hou (2015), a coefficient criterion for meeting Ax's bound; #P-completeness of counting zeros of cubics over F₂ (Ehrenfeucht–Karpinski 1990); Pfaffians count perfect matchings mod 2; parsimonious reductions 3SAT → positive 1-in-3-SAT (Hunt–Marathe–Radhakrishnan–Stearns 1998) → 3-dimensional matching (Bosboom–Demaine–Kimball).
- Not found in the literature: the identification of the Ax–Katz digit for cubics with ⊕ perfect matchings in 3-uniform hypergraphs as a complexity statement, and its ⊕P-completeness. Hou notes that his criterion is not explicit in general and gives no complexity results.

## Weakest step

The hardness rests on two cited parsimonious reductions. The statement and parsimony argument of the second were read; the first was taken from its citation. The exact match with Hou's criterion was not checked line by line.

## Open questions

1. Degrees d ≥ 4 not divisible by 3 (parity of perfect matchings in 4-uniform hypergraphs).
2. Odd characteristic: the first p-adic digit beyond Ax–Katz over F_p.
3. Systems (Katz's bound for several polynomials): which first free digits are tractable?

## Credits

J. Ax; N. Katz; K. Ward; R. M. Wilson; X.-D. Hou; A. Ehrenfeucht and M. Karpinski; H. Hunt, M. Marathe, V. Radhakrishnan and R. Stearns; J. Bosboom, E. Demaine and R. Kimball; M. Garey and D. Johnson; C. Papadimitriou and S. Zachos; L. Valiant and V. Vazirani; S. Toda; L. E. Dickson.

See [Proof.md](Proof.md).
