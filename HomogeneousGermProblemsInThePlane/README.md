# Weighted homogeneous germ problems: reduction to the link, and decidability in the plane

Status: **written proof, not independently audited.**

Hilbert's tenth problem for rings of germs at 0 ∈ Rⁿ of C^k functions (0 ≤ k < ∞) is known to be undecidable for n ≥ 3, by a homogeneous cone construction in `RealFunctionRingsDimensionDichotomy` (Theorem 8). The plane case n = 2 is open; systems with generically finite fibres were settled in `AnalyticNashSingularCurvesAndRigidGerms`. This folder settles the plane case for the class that contains the n ≥ 3 construction: systems homogeneous for a weighted scaling with positive weights.

## Results

| # | Statement | Status |
|---|---|---|
| A | **Link reduction (any n).** Let the solution set V be invariant under (x, y) ↦ (λ^{a}x, λ^{b}y) with positive integer weights, and let b_j > k·a_i for all i, j (automatic for k = 0). Then a C^k germ solution at 0 exists iff a C^k solution exists on the weighted unit sphere Σ_w = {Σ x_i^{2L/a_i} = 1}. The direction "germ ⇒ sphere" holds for all weights. | PROVED |
| B | **Plane.** For weighted homogeneous systems in two variables (weights as in A), C⁰ and C^k germ solvability at 0 is decidable. Σ_w is a compact nonsingular real algebraic curve, where H10 is decidable. Admissible weights are found by linear programming. | PROVED (for k ≥ 1, relies on the nonsingular-curve theorem of `RealFunctionRingsDimensionDichotomy`) |
| C | **Dichotomy inside the homogeneous class.** The n ≥ 3 undecidable family is weighted homogeneous with admissible weights. So for these systems, germ solvability is decidable for n ≤ 2 and undecidable for n ≥ 3; in each case it is H10 on the (n − 1)-dimensional weighted sphere. | PROVED |
| D | Any undecidable family of plane C⁰ germ problems must get its undecidability from systems that are not weighted homogeneous. The cone construction does not transfer to the plane. | PROVED (from B) |
| E | The weight condition matters for k ≥ 1: y² = x₁² + x₂² is solvable by smooth functions on the circle but has no C¹ germ solution at 0. | PROVED |
| — | Plane germs for general (non-homogeneous) systems with positive-dimensional fibres | OPEN |

## Idea

A positively weighted scaling is an exact radial trivialisation of the system over the punctured neighbourhood, compatible with the projection to the base. Positive weights force every rescaled solution to converge to 0 at the origin. So a germ solution is the same as a solution on one weighted sphere, extended by homogeneity. Derivatives of order ≤ k are then homogeneous of positive weight, so they tend to 0 at the origin.

In the plane the sphere is a curve, and H10 on real algebraic curves is decidable. In dimension 3 the sphere is a surface, where H10 is undecidable. This is exactly what the n ≥ 3 construction uses.

## Open questions

1. Plane germs (C⁰ or C^k) for general systems. The missing ingredient is a radial triviality lemma: triviality, in r, of the family of maps V ∩ π⁻¹(S_r) → S_r over small circles S_r, together with control of limits at the origin. This is a second-isotopy-lemma-type statement for maps with a one-dimensional target.
2. Homogeneous systems with small weights (some b_j ≤ k·a_i) for k ≥ 1, and systems with some unknowns of weight 0.
3. Is there an undecidable plane germ family at all? Corollary D says it would have to be non-homogeneous. §4 of Proof.md explains why disc-and-loop encodings fail in the plane.

## Files

- `Proof.md`: definitions, Theorems A and B, Corollaries C and D, Proposition E, the remaining obstacle, inputs and weakest steps.

## Credits

- The undecidable germ construction for n ≥ 3, the curve decidability theorems and the rigid-germ theorem are from the companion folders `RealFunctionRingsDimensionDichotomy` and `AnalyticNashSingularCurvesAndRigidGerms` of this repository.
- Classical inputs: Tarski–Seidenberg; Hardt triviality and local conic structure (J. Bochnak, M. Coste, M.-F. Roy, *Real Algebraic Geometry*); Fourier–Motzkin elimination.
- Background on Hilbert's tenth problem for function rings: T. Pheidas and K. Zahidi (survey); T. Pheidas and X. Vidaux, arXiv:1711.09412.
