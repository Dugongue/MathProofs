# Linear and triangular differentiable germ problems are decidable in every dimension

Status: **written proof, not independently audited.**

Question. Hilbert's tenth problem for germs at 0 ∈ Rⁿ of C^k functions, 0 ≤ k < ∞: given a polynomial system P(x, y) = 0
over Z, is there a C^k map F near 0 with P(x, F(x)) ≡ 0? For n ≥ 3 this is undecidable for every fixed k
(`RealFunctionRingsDimensionDichotomy`, Theorem 8). For n = 2 it is open; `DifferentiableGermProblemsInThePlane`
brackets it between a decidable necessary condition A_k and a decidable sufficient condition N_k, and shows that both
gaps are strict. One of the separating examples, y·((x₂ − x₁²)² + x₁^{2k+4}) = x₁^{3k+5}, is linear in the unknown.

Answer here. The whole class of systems that are **linear in the unknowns**, and more generally **triangular** systems
(a block of unknowns with finitely many solutions over generic points, followed by unknowns that enter linearly with
coefficients depending on the first block), is decidable for C^k germs, for every n and every finite k. The general
plane problem stays open; what remains is genuinely nonlinear positive-dimensional fibres.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | **Linear systems.** For every n ≥ 1 and 0 ≤ k < ∞, C^k germ solvability at 0 ∈ Rⁿ of systems A(x)y = b(x) (A, b with integer polynomial entries) is decidable | PROVED, from the Fefferman–Luli solution of the generalised Whitney / Brenner–Hochster–Kollár problem (used as cited) plus a first-order description of Glaeser refinements |
| Thm 2 | **Triangular systems.** Unknowns (u, v); equations Q(x, u) = 0 whose solution set has finite u-fibres over a dense subset of a neighbourhood of 0, and A(x, u)v = b(x, u). C^k germ solvability is decidable for every n and k | PROVED (rigid-sheet argument + Thm 1 with semialgebraic coefficients) |
| Cor 3 | Every system that separates A_k from C^k or C^k from N_k in the plane package is decided by Thm 1 or Thm 2; in particular the gap between A_k and N_k is closed on the triangular class | PROVED |
| Cor 4 | Any undecidability proof for C^k germs (in the plane, or a sharper one for n ≥ 3) must use unknowns that are neither rigid nor linear: nonlinear equations with positive-dimensional generic fibres | PROVED (contrapositive of Thm 2) |
| — | C^k germs at 0 ∈ R², general systems | OPEN |

## Idea

For a linear system the set of k-jets at x compatible with the equation at the single point x is an affine subspace,
a translate of a module over the jet ring. Fefferman and Luli showed that a C^k section of such a bundle exists if and
only if the iterated Glaeser refinement, which stabilises after a bounded number of steps, has no empty fibre. With
polynomial data every refinement step is a first-order formula over the reals, so Tarski–Seidenberg decides the germ
question. For triangular systems, the rigid block has only finitely many candidate continuous solutions near 0 (one sheet
per top-dimensional cell, cells connected in small balls by local conic structure); each is semialgebraic, its C^k-ness
is first-order, and the remaining linear block has semialgebraic coefficients, which the Fefferman–Luli criterion allows.

## Open questions

1. C^k germs at 0 ∈ R² for nonlinear systems with positive-dimensional generic fibres, starting with one equation in two
   unknowns such as y₁² + y₂² = f(x) (sums of two squares of C^k germs).
2. Bundles of non-affine fibres: is there a Glaeser-type refinement, stabilising after finitely many steps, for bundles of
   jets of a nonlinear equation (fibres are real algebraic sets of jets, not affine spaces)? A positive answer in the
   plane would settle question 1.
3. Uniformity in k: the procedure is explicit once the finiteness constant k# of the Fefferman–Luli theorem is an explicit
   function of (k, n, number of unknowns); we did not check the published bounds for this.

## Credits

- C. Fefferman and G. K. Luli, *The Brenner–Hochster–Kollár and Whitney problems for vector-valued functions and jets*,
  Rev. Mat. Iberoam. 30 (2014), arXiv:1209.2449 (Glaeser refinement, Stabilization Lemma 5.1, Theorem 2; used as stated
  there). Their companion paper arXiv:1902.03691 treats the same systems with semialgebraic coefficients.
- C. Fefferman, *Whitney's extension problem for C^m*, Ann. of Math. 164 (2006); E. Bierstone, P. Milman and W. Pawłucki,
  Invent. Math. 151 (2003); G. Glaeser (1958): the refinement technique.
- C. Fefferman and J. Kollár, *Continuous solutions of linear equations* (k = 0 case).
- J. Bochnak, M. Coste, M.-F. Roy, *Real Algebraic Geometry* (Hardt triviality, local conic structure); Tarski–Seidenberg.
- Builds on the repository packages `DifferentiableGermProblemsInThePlane`, `AnalyticNashSingularCurvesAndRigidGerms`,
  `RealFunctionRingsDimensionDichotomy`.

Theorem 1 is essentially contained in the Fefferman–Luli work (they describe the refinement as computable by linear
algebra and a lim sup); no priority is claimed for it. The germ formulation, the first-order bookkeeping, the triangular
class and its consequences for Hilbert's tenth problem over germ rings are what this package adds.

Files: [Proof.md](Proof.md).
