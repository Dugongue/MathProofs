# Differentiable germ problems in the plane: a regularity threshold and decidable jet conditions

Status: **written proof, not independently audited.**

Question. Hilbert's tenth problem for germs at 0 ∈ R² of C^k functions, 1 ≤ k < ∞: given P(x₁, x₂, y) = 0 over Z, is there a C^k map F near 0 with P(x, F(x)) ≡ 0? Known before: C⁰ germs in the plane are decidable (`ContinuousGermProblemsInThePlane`); weighted homogeneous systems with large weights (`HomogeneousGermProblemsInThePlane`) and systems with finite generic fibres (`AnalyticNashSingularCurvesAndRigidGerms`) are decidable for every finite k; C^∞, C^ω, Nash and formal germ solvability coincide and are decidable in every dimension (`RealFunctionRingsDimensionDichotomy`, Theorem 7); C^k germs at 0 ∈ Rⁿ are undecidable for n ≥ 3 (same folder, Theorem 8).

Answer. The general finite-k plane problem stays **open**. This package proves a regularity threshold in every dimension, and in the plane brackets C^k solvability between a decidable necessary condition and a decidable sufficient condition, each strictly separated from it.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | **Threshold (any n).** For every system P there is K_P < ∞ such that a C^k germ solution with k ≥ K_P implies a real-analytic (indeed Nash) germ solution with the same value at 0. More precisely, a C^{β(c)−1} solution yields an analytic one with the same (c−1)-jet, β the strong approximation function of P | PROVED (strong Artin approximation and Artin's analytic approximation, used as cited) |
| Cor 2 | Sol(C^∞) = ⋂_k Sol(C^k) for germs at 0 ∈ Rⁿ, every n. The regularity order ord(P) = sup{k : C^k-solvable} is either ∞ or smaller than K_P; ord(P) = ∞ is decidable | PROVED |
| Prop 3 | The chain is strict already for n = 1: y³ = x₁^{3k+1} is C^k- but not C^{k+1}-solvable | PROVED |
| Thm 4 | **Asymptotic condition A_k (plane, decidable, necessary).** A_k: there are a polynomial map T of degree ≤ k and a continuous germ solution F with F − T = o(\|x\|^k). C^k-solvable ⇒ A_k, and A_k is decidable | PROVED (from the triviality argument of `ContinuousGermProblemsInThePlane`, run with the coefficients of T as parameters) |
| Prop 5 | A_k is strictly between C^k and C⁰: y² = x₁² + x₂² is C⁰-solvable without A₁; y·((x₂ − x₁²)² + x₁^{2k+4}) = x₁^{3k+5} satisfies A_k but has no C^k solution | PROVED |
| Thm 6 | **Nondegenerate rescaling N_k (plane, decidable, sufficient).** If for some T of degree ≤ k the rescaled system r^{−e_σ}P_σ(rθ, T(rθ) + r^k w) is polynomial, vanishes at r = 0, w = 0, and has w-Jacobian of full row rank there for every θ, then a C^k germ solution exists, which is C^{k,1} and analytic off 0. Whether some T qualifies is decidable | PROVED |
| — | C^k germs at 0 ∈ R², 1 ≤ k < ∞, general systems | OPEN |

## Idea

A C^k germ is its Taylor polynomial T plus a remainder that is o(|x|^k) with matching derivative decay. Plugging T into P gives an approximate solution modulo m^{k+1}. Strong approximation turns approximate formal solutions of high enough order into true ones, which yields the threshold. In the plane, keeping only the C⁰ part of the remainder condition gives a C⁰ germ problem with real parameters, which the existing radius-and-tube triviality argument decides. Keeping the derivative part needs control of derivatives along the rescaled family. This is available when the rescaled limit system is nondegenerate (implicit function theorem on the boundary circle of the polar blow-up), and is missing in general.

## Open questions

1. C^k germs at 0 ∈ R², 1 ≤ k < ∞, general systems. The missing step is a C^k version of the definable triviality lemma: a trivialisation of the rescaled family r ↦ {(θ, w) : P(rθ, T(rθ) + r^k w) = 0} that preserves C^k sections with derivative bounds uniform as r → 0.
2. Semialgebraic witnesses: if a C^k germ solution exists in the plane, does a semialgebraic one exist? That would make solvability semi-decidable.
3. Is the threshold K_P bounded by a computable function of P (for systems over Z)? A computable bound would make ord(P) ≥ k decidable for k ≥ that bound, but would not settle a fixed k.
4. Is ord(P) computable in the plane? This is equivalent to the main question, uniformly in k.

## Credits

- M. Artin, On the solutions of analytic equations, Invent. Math. 5 (1968); Algebraic approximation of structures over complete local rings, Publ. Math. IHÉS 36 (1969).
- G. Pfister and D. Popescu (1975), strong approximation for complete local rings; G. Rond, *Artin approximation*, J. Singularities 17 (2018), arXiv:1506.04717 (statement of strong Artin approximation used as cited).
- M. Coste, *An Introduction to O-minimal Geometry* (definable triviality of families of functions); J. Bochnak, M. Coste, M.-F. Roy, *Real Algebraic Geometry*; A. Tarski and A. Seidenberg.
- Builds on the repository packages `RealFunctionRingsDimensionDichotomy`, `ContinuousGermProblemsInThePlane`, `HomogeneousGermProblemsInThePlane`, `AnalyticNashSingularCurvesAndRigidGerms`.

Theorem 1 is a direct consequence of strong approximation; no priority is claimed for it. A web search found no treatment of Hilbert's tenth problem for C^k germs in the plane.

Files: [Proof.md](Proof.md).
