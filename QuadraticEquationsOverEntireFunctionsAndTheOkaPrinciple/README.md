# Quadratic equations over entire functions and the Oka principle

Status: written proof, not independently audited.

Hilbert's tenth problem over the ring O(C) of entire functions (with the constant z) is open. This package shows that it is **generically decidable on single quadratic equations**: a random quadratic equation in m ≥ 2 unknowns with polynomial coefficients is solvable in entire functions with probability → 1, and a polynomial-time test certifies this. The proof uses Forstnerič's Oka principle for stratified fibre bundles. Over C[z] the same equations generically have no solutions of bounded degree, so random instances separate the two rings.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | Entire roots of F(z, X) are polynomials of degree ≤ deg_z F; H10(O(C)) with one unknown is decidable (in PSPACE, in AM from the announced ExtendedRiemannHypothesis) and generically NO when some e_i ≥ 1 | PROVED |
| 1.2 | Linear systems: solvable over O(C) iff over Q[z] (faithful flatness); polynomial time | PROVED |
| 2.1 | A quadratic equation whose homogenised matrix has rank ≥ 2 at every z_0 ∈ C, and whose generic fibre is connected, has an entire solution | PROVED from KNOWN (Forstnerič 2010; Grauert) |
| 3.1 | Random quadratic equation, m ≥ 2, height box: the hypotheses of 2.1 hold with probability 1 − O(1/H). This gives a polynomial-time generic-case algorithm (never errs, answers YES on a density-1 set), valid also for C^ω(C), C^∞(C), C(C, C) | PROVED from 2.1 |
| 3.2 | A random one-row scalar B-system Σ a_ij(z)u_iv_j = c(z) with IJ ≥ 2 is solvable in O(C) with probability 1 − O(1/H); with I = J = 1 it is unsolvable with probability 1 − O(1/H) | PROVED |
| 4.1 | cosh(√Δ), sinh(√Δ)/√Δ solve x² − Δy² = 1; x² − Δy² = κ has entire solutions for every squarefree Δ (direct proof via the Weierstrass theorem on open Riemann surfaces); x² − (z³+1)y² = z has entire but no polynomial solutions | PROVED |
| 4.2 | Generic solvability over C[z] of random binary quadratics, unbounded degree | OPEN (reduced to a cyclic-subgroup membership on a hyperelliptic Jacobian) |
| 5 | Degree ≥ 3 in two unknowns: generically NO over O(C) | CONJECTURE (hyperbolic fibres; needs a Noguchi-type extension theorem) |
| 5 | Degree ≥ 3 in ≥ 3 unknowns; systems of ≥ 2 quadrics | OPEN (Oka property of general affine hypersurfaces and complete intersections unknown) |

## Known versus new

Known: Forstnerič's stratified Oka principle; Grauert's theorem that complex homogeneous manifolds are Oka; the Weierstrass theorem on open Riemann surfaces; that Pell-type equations have many more entire than polynomial solutions (cosh/sinh); undecidability results for subrings of O(C) of bounded growth (Pasten; Garcia-Fritz–Pasten; Chompitaki–Garcia-Fritz–Pasten–Pheidas–Vidaux). Not found in the literature: the use of the Oka principle to solve Diophantine equations over O(C), Theorem 2.1, the generic-case decidability of Theorem 3.1, and Corollary 3.2.

## Weakest step

The application of Forstnerič's Theorem 1.4 (definitions checked against the paper as quoted, not re-proved) and the local holomorphic normal form of the quadric family over the open stratum (standard, written in outline).

## Open questions

1. Is H10(O(C)) generically decidable on all shapes? The next cases are single equations of degree 3 and pairs of quadrics.
2. Prove the degree-≥ 3, two-unknown conjecture: are entire solutions then polynomial, with a degree bound uniform on a Zariski-open set?
3. The generic density of solvability over C[z] for binary quadratics with unbounded degree.
4. Necessity: is the rank condition (G1) also necessary for solvability over O(C), up to a decidable list of exceptions?

## Credits

F. Forstnerič; H. Grauert; H. Florack; J. Denef; H. Pasten; N. Garcia-Fritz; D. Chompitaki, T. Pheidas, X. Vidaux; J. Noguchi; R. Kannan, A. Bachem.
