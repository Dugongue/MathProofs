# Sums of two squares of differentiable germs in the plane

Status: **written proof, not independently audited.**

Question. Hilbert's tenth problem for germs at 0 ∈ R² of C^k functions: given a polynomial equation P(x, y) = 0 over
Z, is there a C^k germ y = g(x) with P(x, g(x)) ≡ 0? Systems linear in the unknowns, and triangular systems, are
decidable (`LinearAndTriangularDifferentiableGermProblems`); the residual difficulty is nonlinear equations with
positive-dimensional fibres. The first test case proposed there is y₁² + y₂² = f(x): sums of two squares of C^k germs.

Answer here. That test case is decided, for every k ∈ {0, 1, …, ∞, ω} at once: y₁² + y₂² = f is solvable iff f ≥ 0 near
0. The reason is a classical fact about two-variable analytic germs, for which a complete proof is included. The same
holds for every quadratic equation in two unknowns whose quadratic part is non-degenerate at 0. For binary forms of
higher degree the answer can depend on k: y₁⁴ + y₂⁴ = (x₁² + x₂²)² has a continuous solution but no C^1 solution.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | f ∈ R{x₁, x₂}, f ≥ 0 near 0 ⇒ f = A² + B² with A, B convergent power series | PROVED (classical; self-contained proof via unique factorisation, conjugation and real arcs of conjugation-invariant branches) |
| Thm 2 | y₁² + y₂² = f(x), f ∈ Z[x₁, x₂]: C^k-solvable iff f ≥ 0 near 0, for every k including ∞ and ω; decidable (Tarski–Seidenberg) | PROVED |
| Cor 2.1 | Sums of n ≥ 2 squares: same criterion | PROVED |
| Cor 2.2 | Σ a_ij(x) y_i y_j + b(x)·y = c(x) with non-degenerate quadratic part at 0: indefinite ⇒ always analytically solvable; definite ⇒ solvable iff the completed-square germ is ≥ 0; independent of k; decidable | PROVED |
| Prop 3.1 | Binary form N(y) = f(x): decided when f(0) ≠ 0, always solvable when N has a simple real linear factor, and for definite N the C^0 case is decided by sign | PROVED |
| Prop 3.2 | Definite N of degree 2m, k ≥ 1: necessary first-order jet condition (f has order ≥ 2m and f_{2m} = N∘A for a linear A) | PROVED |
| Prop 3.3 | y₁⁴ + y₂⁴ = (x₁² + x₂²)² is C^0- but not C^1-solvable (Waring rank of (x₁² + x₂²)² exceeds 2) | PROVED |
| — | One equation in two unknowns in general; definite binary forms of degree ≥ 4 for k ≥ 1; quadratic equations with degenerate leading form | OPEN |

## Idea

Factor the non-negative germ f in the unique factorisation domain R{x₁, x₂}. A real prime either splits over C as h·h̄
(then it is |h|² = (Re h)² + (Im h)²) or stays prime over C; in the latter case the conjugation-invariant complex branch
contains a real arc on which the prime has non-zero gradient, so it changes sign and must occur to an even power in f.
Hence f = H·H̄ for a complex analytic germ H, i.e. f = A² + B². This makes the C^k question collapse to the sign of f.

## Open questions

1. Definite binary forms N of degree 2m ≥ 4, k ≥ 1: decide N(y) = f(x). For k = ∞ or ω and f_{2m} = N∘A with A
   invertible this is a right-equivalence question for a finitely determined germ (reducible to jets); the singular-A case
   and finite k are open.
2. Binary forms with repeated real linear factors, e.g. y₁²(y₁² + y₂²) = f(x).
3. Quadratic equations whose quadratic part degenerates at 0, e.g. y₁² + x₁²y₂² = f(x) or x₁y₁² + y₂² = f(x): these mix
   the sum-of-squares structure with divisibility conditions.
4. A Glaeser-type refinement for bundles of jets of a nonlinear equation in two unknowns (would settle the general case).

## Credits

- M. D. Choi, Z. D. Dai, T. Y. Lam, B. Reznick, *The Pythagoras number of some affine algebras and local algebras*,
  J. Reine Angew. Math. 336 (1982): positive semidefinite formal power series in two variables are sums of two squares
  (used as cited; Theorem 1 is a convergent-series form of this classical fact, and no priority is claimed for it).
- J. M. Ruiz, *The basic theory of power series* (1993), and J. F. Fernando, J. M. Ruiz, papers on Pythagoras numbers of
  analytic germs (e.g. the bound 2 ≤ p(O(X)) ≤ 2·mult(X) for surface germs, arXiv:2401.12565 and earlier work).
- J.-M. Bony, F. Broglia, F. Colombini, L. Pernazza, *Nonnegative functions as squares or sums of squares*,
  J. Funct. Anal. 232 (2006): the corresponding questions for C^k functions that are not analytic (background).
- A. Tarski, A. Seidenberg (decision procedure for real closed fields).
- Builds on the repository packages `LinearAndTriangularDifferentiableGermProblems` and
  `DifferentiableGermProblemsInThePlane`.

What this package adds is the translation into the germ Hilbert-tenth setting: the sum-of-two-squares test case and the
non-degenerate quadratic class are decided uniformly in k, and the first k-dependence for one nonlinear equation in two
unknowns is exhibited.

Files: [Proof.md](Proof.md).
