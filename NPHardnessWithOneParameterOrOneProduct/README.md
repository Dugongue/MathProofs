# NP-hardness with one parameter, or with one product

Status: **written proof, not independently audited.** Details in [Proof.md](Proof.md).

Two "how little is enough" questions about Diophantine NP-hardness. (1) Fixed-shape families with a single parameter x: earlier hardness examples used two or three parameters. (2) Product systems H_n (a linear system over Z plus n constraints l·l' = l''): H_2 is decidable, H_n undecidable for large n; where does polynomial-time solvability break?

| # | Statement | Status |
|---|---|---|
| 1.2 | Injective polynomial decoding (Cantor pairing composed with g(a) = 2a² + a) turns every k-parameter family into a one-parameter family of the same complexity | PROVED (elementary) |
| 2.1 | The value set of an explicit integer-valued polynomial in 6 variables is NP-complete (deterministic) | PROVED (Manders–Adleman, Gauss, Dietmann) |
| 2.2 | The value set of P_3(b, v, w) = π(g(b), g((bv + 2)w)), degree 12, 3 variables, is in NP and NP-hard under Las Vegas reductions | PROVED (Gallagher; unconditional) |
| 2.3 | Value sets of univariate polynomials are in P | PROVED |
| 2.4 | One-parameter NP-hard families exist with fibre dimension 2 and essential total space of dimension 3; dimension ≤ 1 forces P; dimension 2 is the only open case | PROVED / OPEN |
| 3.1 | H_0 ∈ P; H_1 ∈ NP and NP-hard under Las Vegas reductions; bounded H_1 NP-complete; H_4 NP-hard deterministically | PROVED |
| – | H_2 ∈ NP; value sets of two-variable polynomials | OPEN |

Known versus new: Cantor pairing and Putnam-style value-set tricks, Manders–Adleman, Gauss, Dietmann and Gallagher are classical; the dimension-1 result is from the earlier package CurveLikeDiophantineSetsAreInP. The explicit small NP-complete value sets and the NP-completeness of one-product systems were not found in the literature; Theorem 2.1 is close to folklore once Manders–Adleman and the pairing trick are combined.

Weakest step: the degenerate subcases of the case analysis showing H_1 ∈ NP (Theorem 3.1(b)).

Open questions:
1. A two-variable polynomial with NP-hard value set (equivalently, an NP-hard set carried by a two-dimensional essential total space)?
2. Is H_2 in NP (it contains Pell equations, whose solutions can be exponentially long)?
3. Deterministic NP-hardness of H_1, H_2, H_3.

Credits: G. Cantor; K. Manders and L. Adleman; C. F. Gauss; R. Dietmann; R. Kannan and A. Bachem; P. X. Gallagher; C. L. Siegel; J. C. Lagarias.
