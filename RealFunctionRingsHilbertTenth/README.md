# Hilbert's tenth problem for rings of real functions of two or more variables

**Status.** Informal written proof, checked once by hand, not independently audited. It rests on classical approximation theorems (Whitney, Efroymson) and on the existence of finitely presented groups with unsolvable word problem. Priority is not established: only a light literature search was made, and it found no earlier statement.

**Update.** Two statements below have been overtaken by later folders of this repository. (1) The case n = 1, listed as open, is decidable for all five rings: see `RealFunctionRingsOneVariable`. So n ≥ 2 is sharp. (2) The complex analogue is no longer limited to n ≥ 4: `HilbertTenthEntireTwoVariables` gives undecidability for entire functions on Cⁿ for n ≥ 2, by a different mechanism (cup products on a smooth affine surface, not the word problem). The remark that the word-problem route does not transfer to the complex case stands.

## Results

| Statement | Status |
|---|---|
| **Theorem 1.** Let n ≥ 2 and let R be one of C(Rⁿ), C^k(Rⁿ) (1 ≤ k < ∞), C^∞(Rⁿ), C^ω(Rⁿ) or the Nash functions on Rⁿ. No algorithm decides whether a finite system of polynomial equations with coefficients in Z[x₁, …, xₙ] has a solution in R. The language is {0, 1, +, ·, x₁, …, xₙ}, with no further predicates. | Proved (informal) |
| **Theorem 2.** A single computable family Σ_w (11 unknowns, 6 equations, indexed by group words w) is solvable in R iff w = 1, for all these rings R at once. | Proved (informal) |
| n = 1 | Open; the method only produces instances decided by a path-component test |
| Polynomial ring R[x₁, …, xₙ] | Not given by the method; already undecidable (Denef 1978) |
| Entire functions of two variables by the same route | Does not transfer (targets must be Oka; algebraic homogeneous ones have virtually abelian π₁) |

For comparison, the complex result in the folder `EntireFunctionsHilbertTenth` of this repository gives undecidability for entire functions on Cⁿ only for n ≥ 4.

## Method

The system says three things:
- g(F)·H² = 1: the map F = (F₁, …, F₅) takes values in the open set {g > 0};
- F − P_w = (x₁² + x₂² − 1)·Q: F agrees on the unit circle with a polynomial loop P_w;
- nothing else.

The polynomial g is fixed: one component of {g > 0} is squeezed between two regular neighbourhoods of the presentation complex of a finitely presented group with unsolvable word problem. The loop P_w is a computable trigonometric-polynomial approximation of the edge path of the word w.

Since the plane is contractible, a solution exists only if the loop is null-homotopic, that is, only if w = 1. Conversely, if w = 1, a continuous solution exists. Whitney's (or Efroymson's) approximation theorem turns it into a real-analytic (or Nash) one. The divisibility by x₁² + x₂² − 1 holds by construction, and H = g(F)^{−1/2}. No ideal theory, coherence result or Oka principle is needed. The point is that in the real case the target may be an arbitrary open semialgebraic set, so the fundamental group becomes available as a source of undecidability.

## What it rests on

- Novikov–Boone: finitely presented groups with unsolvable word problem.
- Whitney's analytic approximation theorem (1934) for C^ω. Efroymson's approximation theorem for Nash functions (Bochnak–Coste–Roy, *Real Algebraic Geometry*, §8.8), together with the agreement of semialgebraic and continuous homotopy classes.
- Weierstrass approximation, and Fejér means for the computable loops.

## Relation to earlier work

The full first-order theory of rings of continuous functions has been studied (Cherlin; Tressl and others), usually without coordinate constants. Undecidability for analytic solutions of differential equations is due to Denef and Lipshitz; their language contains derivatives. For holomorphic functions see Pheidas–Vidaux (arXiv 1711.09412) and the folder `EntireFunctionsHilbertTenth`. For polynomial rings see Denef (1978). No source stating Theorem 1 was found, but the search was light.

## Open questions

- One variable: H10 with the constant x for C(R), C^∞(R) and C^ω(R).
- Entire functions on C² and C³: is there an affine Oka manifold whose fundamental group has unsolvable word problem?
- Upper bounds: is solvability in C^ω(R²) for such systems recursively enumerable?

## Files

- [Proof.md](Proof.md): statements, the fixed data, the system, the proof, the n = 1 no-go, routes set aside, prior-art notes and weakest steps.
