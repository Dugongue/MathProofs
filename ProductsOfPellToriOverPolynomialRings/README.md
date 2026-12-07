# Products of Pell tori over polynomial rings

Status: **written proof, not independently audited.**

Context. Hilbert's tenth problem over C[z] (coefficients in Z[z]) is undecidable (Denef 1978). Over a single twisted torus a² − d(z)b² = 1 the polynomial points form a computable finite union of cosets, so the problem is decidable in generic fibre dimension ≤ 1 (package PolynomialPointsOnTwistedTori). The question left open there: what happens for products of two tori linked only by jet conditions at bad points? Answer: such products already contain integer points on affine plane curves, and products of r tori contain r-variable Diophantine equations over Z.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | For P ∈ Z[n_1, …, n_r], the system a_i² − (z² − 1)b_i² = 1 (i ≤ r), (z − 1)h = P(b_1, …, b_r) has a C[z]-solution iff P has an integer zero. Generic fibre: (Pell torus)^r, linked by one jet condition at the ramified point z = 1. | PROVED (core fact b_n(1) = n is Denef's) |
| Cor 2 | H10 over C[z] is undecidable already for products of 11 copies of one Pell torus with a single jet link. | PROVED (cites Sun's 11 unknowns over Z) |
| Cor 3 | Deciding products of two tori is at least as hard as deciding integer points on affine plane curves. | PROVED |
| Prop 4 | Conversely, products of two tori reduce to two-sided exponential-polynomial conditions in the torus exponents (linear, multiplicative and polynomial). | PROVED (sketch-level detail) |
| Prop 5 | Decidable sub-cases: links only through valuations/leading coefficients; links through effectively solvable curves. | PROVED |
| — | Decidability of the two-tori case | OPEN (equivalent in strength to at least the plane-curve problem) |

## Main idea

On a single torus every local integrality condition is a condition on one local parameter, and such conditions are finite unions of balls, which translate into cosets of exponents. With two tori, one condition at a ramified point sees two parameters at once; the jets there are polynomials in the exponents (b_n(1) = n), so a single integrality condition can impose any polynomial relation P(n_1, n_2) = 0.

## Open questions

1. Is there a fibre-dimension-2 system over C[z] whose solvability is equivalent to a known undecidable problem? (By Corollary 3 this would at least require deciding plane curves to be impossible in the corresponding generality.)
2. Is fibre dimension r undecidable for some r < 11? Integrality bounds the valuations at bad points, so a norm-one torus contributes at most as many free integer exponents as its unit rank at infinity, which is at most its dimension; the remaining resource is the exponential terms γ^n from jets at split points (exponential Diophantine conditions in few variables).
3. Rings between C[z] and O(C): what survives of Theorem 1 when the torus points are entire (the exponent becomes a winding number and evaluation is lost).

## Credits

Denef (Pell equation over polynomial rings and the evaluation b(1) = n); Davis, Putnam, Robinson and Matiyasevich (DPRM); Sun (eleven unknowns over Z); Siegel and Baker (integer points on curves).

See [Proof.md](Proof.md).
