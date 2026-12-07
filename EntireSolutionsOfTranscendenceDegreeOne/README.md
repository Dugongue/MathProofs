# Entire solutions of transcendence degree one

**Status: written proof, not independently audited.** One cited input (a big Picard theorem for families of curves) is used without proof.

Setting: Hilbert's tenth problem for the ring O(C) of entire functions of one variable, language {0, 1, +, ·, z}, coefficients in Q̄[z]. Its decidability is open. Earlier work showed that entire solutions with finite generic fibre are polynomials. This package classifies entire solutions whose coordinates have transcendence degree one over C(z), which settles every system whose generic fibre is a curve, except for twisted tori (Pell-type equations).

## Results

| Statement | Status |
|---|---|
| **Theorem 1.** Let s be an entire solution with trdeg_{C(z)} C(z)(s) = 1, and let Z be the Zariski closure of its graph. Then the normalised generic fibre of Z is a rational curve with one or two places at infinity (A^1, a split torus G_m, or a twisted norm-one torus). Hyperbolic types (2g − 2 + r > 0) never occur. | Proved, given the cited family big Picard theorem |
| **Theorem 2.** If Z is of line type (A^1), then the system has a polynomial solution on Z. Existence of an entire section of Z is decided by a constructible jet criterion. | Proved |
| **Theorem 3.** If Z is of split torus type, entire sections are t = R·e^h (R rational, divisor in a finite bad set); existence is decided by a jet criterion, and solutions can be taken in O(C) ∩ C(z)[e^{±p}], p a polynomial. Such components can separate O(C) from C[z] (example in Proof.md). | Proved |
| **Theorem 4.** All entire solutions of a² − (z² − 1)b² = 1 are a = ε cosh Φ, b = ε sinh Φ / sinh τ, with z = cosh τ, Φ = nτ + sinh τ · k(cosh τ), ε = ±1, n ∈ Z, k entire. Polynomial solutions are exactly k = 0. b(1) = ε(n + k(1)) takes every complex value. | Proved |
| **Proposition 5.** The solution group is {±1} × Z × (O(C), +); the winding number n survives and its parity is Diophantine, but Denef's evaluation b(1) = n, the step that puts the integer into the ring, is lost. | Proved |
| **Theorem 6 (transfer).** For systems whose generic fibre has dimension ≤ 1 and no torus-type component: solvable in O(C) ⇔ solvable in C[z] ⇔ solvable in Q̄[z]. | Proved, given the cited input |
| **Corollary 7.** H10 over O(C) restricted to such curve-fibre systems reduces to H10 over Q̄[z] on hyperbolic curve fibres plus the twisted-torus section problem. | Proved, given the cited input |

Consequence: an undecidability proof for O(C) has to use generic fibres of dimension ≥ 2, or twisted tori (Pell-type equations, where the obvious route is blocked by Theorem 4), or already prove undecidability for polynomial points on hyperbolic curves over Q̄(z).

The analogue fails for real-analytic or smooth functions of (x, y) = (Re z, Im z): the Picard system (a non-polynomial function omitting 0 and 1; its generic fibre P^1 minus three points is hyperbolic) has real-analytic solutions such as u = 2 + z + |z|²|z − 1|². The theorem is specific to holomorphy.

## Method

Pass from the solution to the Zariski closure of its graph (a surface) and normalise. Hyperbolic generic fibre: a finite étale cover makes the fibres compact of genus ≥ 2; after a finite base change the solution lifts to a holomorphic section of that family, which is algebraic by the big Picard theorem for families, contradicting Zariski density. Line type: the fibre coordinate along the solution is a rational function plus an entire function; Hermite interpolation by a polynomial to high order at the finitely many bad points gives a polynomial solution. Split torus: same with e^h. Pell: the double cover w² = z² − 1 is C^*, and units on C^* are u^n e^H.

## Open questions

- Twisted tori in general (a² − d b² = 1, d square-free): the global invariants are a winding group and signs at ramification points; is the section problem decidable? A finite-group reduction is sketched in our notes but not written as a proof.
- Decidability of polynomial points on hyperbolic curves over Q̄(z) (effective function-field Siegel and Mordell; known in many sub-cases).
- Entire solutions of transcendence degree ≥ 2 (generic fibres of dimension ≥ 2). Is the set of polynomial solutions of the Pell equation Diophantine in O(C)? If so, Denef's argument would come within reach.
- Same questions for real-analytic or smooth functions of one complex variable.

## Credits and references

- J. Denef, The Diophantine problem for polynomial rings and fields of rational functions, Trans. AMS 242 (1978): Pell route for C[z].
- Y. Imayoshi, Generalizations of de Franchis theorem, Duke Math. J. 50 (1983); J. Noguchi, Hyperbolic fibre spaces and Mordell's conjecture over function fields, Publ. RIMS 21 (1985): big Picard for families (cited input).
- H. Pasten, arXiv 2406.12791 (undecidability for entire functions of bounded order); N. Garcia-Fritz and H. Pasten, arXiv 2308.05714; T. Pheidas and Zelaya, arXiv 2004.00612 (exponential polynomials); T. Pheidas and X. Vidaux, arXiv 1711.09412. These treat growth-restricted rings or added predicates; none states the classification above. A light search found no prior statement of Theorems 1–6 in this form; the Picard-type ingredient for genus ≥ 2 is classical.
