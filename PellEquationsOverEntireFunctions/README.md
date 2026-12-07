# Pell equations over entire functions

Status: **written proof, not independently audited.**

We classify all entire solutions of the functional Pell equation a^2 − d(z) b^2 = 1 for every square-free polynomial d of degree m ≥ 1, and use the classification to settle the "twisted torus" case of Hilbert's tenth problem over the ring O(C) of entire functions for systems whose generic fibre has dimension at most one. Proofs are in [Proof.md](Proof.md).

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | Solutions ↔ norm-one units on X = {w^2 = d}. Group: G_d ≅ {±1} × (O, +) × Z^{m−1}, every solution is ± u_1^{n_1}⋯u_{m−1}^{n_{m−1}} e^{w k(z)} with unique (±, n, k). The integers n_i are winding numbers of a + wb along the lifted loops between consecutive roots of d. Polynomial solutions: {±1} × (Z or 0), embedded in Z^{m−1}; only ±1 for m odd. | proved |
| Thm 2 | a(r_i) = ±1 at each root r_i of d; a(r_i)a(r_{i+1}) = (−1)^{n_i}; the sign vector gives G_d/G_d^2 ≅ {±1}^m, and every sign vector occurs. | proved |
| Lemma 3 | Jet freedom: finitely many jets (compatible with the equation and the signs) are realised in every class. | proved |
| Thm 5 | Twisted-torus components (generic fibre a norm-one torus) of any system: existence of an entire section is a constructible jet condition at finitely many points, hence decidable. Covers non-square-free d as well. | proved (uses the companion transcendence-degree-one classification) |
| Cor 6 | For systems with generic fibre of dimension ≤ 1, H10 over O(C) is Turing-reducible to H10 over Q̄[z] restricted to hyperbolic curve components. | proved, same input |
| Prop 7 | For each fixed N the N-th powers (class ≡ 0 mod N, trivial signs) are Diophantine; addition of winding vectors is Diophantine. | proved |
| Thm 8 | Evaluation blindness: no condition on finitely many jets sees more than the winding vector mod 2; for d = z^2 − 1, b(1) takes every complex value in every class. | proved |
| Thm 9 | Divisibility blindness: for any f and any target class, some g in that class has b_f dividing b_g. | proved |
| Prop 10 | If the polynomial Pell solutions of d = z^2 − 1 are Diophantine in O(C), then Z is Diophantine there and H10 over O(C) (coefficients Z[z]) is undecidable. | proved (conditional reduction) |

Verdict on the questions: the entire Pell solutions are fully classified (an integer lattice of rank m − 1 times a divisible part); the twisted-torus gap in fibre dimension ≤ 1 is closed (decidable); winding numbers survive as Diophantine invariants only modulo fixed N and additively — the two standard ways of turning them into integers (evaluation and divisibility) provably fail.

## Open questions

1. Is the identity component {±1} × exp(wO) of G_d existentially definable in O(C)? (It would make the winding lattice Z^{m−1} a Diophantine quotient.)
2. Is any relation tying the winding numbers multiplicatively (e.g. n_g = n_f^2) Diophantine in O(C)? A positive answer for d = z^2 − 1 together with question 1 is the natural route to undecidability.
3. Are the polynomial Pell solutions Diophantine in O(C)? (Prop 10: a yes implies undecidability.)
4. Decidability of Q̄[z]-points on hyperbolic curves over Q̄(z) (the only remaining piece in fibre dimension ≤ 1).

## Credits

Denef (1978) introduced the polynomial Pell equation a^2 − (z^2 − 1)b^2 = 1 for Hilbert's tenth problem over polynomial rings. The entire-function setting follows Pheidas–Vidaux (arXiv:1711.09412), Garcia-Fritz–Pasten (arXiv:2004.00612, arXiv:2308.05714) and Pasten (arXiv:2406.12791), who treat exponential polynomials, lacunary functions and functions of bounded order. Classical inputs: Abel and Chebyshev (polynomial Pell equations), Weierstrass and Mittag-Leffler (interpolation), Picard, Tsen, Matiyasevich; the big Picard theorem for families of curves (Imayoshi 1983, Noguchi 1985) enters through the companion classification. A light literature search found no prior statement of the classification for general d; its ingredients are classical.
