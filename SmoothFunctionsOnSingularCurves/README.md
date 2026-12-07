# SmoothFunctionsOnSingularCurves

**Status: written proof, not independently audited.**

## Question

Let X ⊂ R^N be a real algebraic curve with arbitrary singular points: cusps, tacnodes, tangent branches, space-curve singularities. Let C^k(X) be the ring of restrictions to X of C^k functions.

At a point where branches are tangent, being a C^k restriction for finite k is not a jet condition. It needs divided differences across branches (folders `DifferentiableFunctionsOnPlaneCurveSingularities`, `DifferentiableFunctionsOnSpaceCurves`).

This folder asks two questions:
- What happens at k = ∞? Does Hilbert's tenth problem (H10) over C^∞(X) need a criterion that is uniform in k?
- How do the C^∞ and C^ω (real-analytic) problems compare?

## Results

| Statement | Status |
|---|---|
| **Flat extension.** On any one-dimensional semialgebraic germ (X, a) ⊂ R^N, a function whose pull-back to every half-branch is C^∞ and flat at a is the restriction of a C^∞ function flat at a. No condition on tangency or multiplicity. This gives a full proof of a step that was only sketched in `RealFunctionRingsDimensionDichotomy` (Lemma 3.5). | Proved |
| **C^∞(X) = ∩_k C^k(X)** for every real algebraic curve X ⊂ R^N. The C^∞ criterion at a singular point is a pure jet condition: smooth on each branch, plus finitely many linear conditions on the joint jets modulo the conductor. Divided differences are not needed. | Proved |
| Example on y(y − x²)(y + x²) = 0: the values (0, 0, x³) are C¹ but neither C² nor C^∞, while (0, 0, e^{−1/x²}) are C^∞ | Proved |
| **H10: C^∞ against C^k.** A system is C^∞-solvable on X iff it is C^k-solvable for every k, iff it is C^k-solvable for one k ≥ k₀(P, X); a valid threshold k₀ is computable. H10(C^∞(X)) is decidable for every real algebraic curve in R^N. | Proved, relying on the component and Greenberg-approximation framework of `RealFunctionRingsDimensionDichotomy` Theorem 4 |
| **Germs.** At every point of every real algebraic curve, solvability in C^∞, C^ω and Nash germs (and in formal branch series with compatible jets) coincide. | Proved (Artin approximation) |
| **Global gap.** On X = R, the system yz = 0, yu = −x − 1 + v², zu′ = x − 1 + v′² is C^∞-solvable but not C^ω-solvable. The gap between smooth and analytic comes from gluing by flat functions along arcs, not from the singularities. | Proved |

## Method

- **Horns.** Around each half-branch h, take a horn {dist(x, h) < c|x − a|^Q}. For Q large these horns are pairwise disjoint (Łojasiewicz separation of branches) and the nearest-point projection onto h is single-valued and Nash there (semialgebraic reach estimate).
- **Bounds.** Every derivative of the projection and of the cut-offs grows at most polynomially in 1/|x − a| (semialgebraic growth). Flat data absorb every polynomial loss, so the glued function has all derivatives O(|x − a|^∞).
- **Jets.** By the conductor of the curve singularity, compatible branch jets come from a formal power series. Borel's lemma realises it, and the remainder is flat on every branch.
- **H10.** A C^k solution of high enough order passes the finite tests of the C^∞ decision procedure. Greenberg's strong approximation then gives an algebraic solution with the same low jets.

## Open questions

- An explicit bound for the threshold k₀(P, X) (effective Greenberg constants over algebraic power series).
- Flat extension for one-dimensional sets definable in polynomially bounded o-minimal structures. The proof seems to go through verbatim, but this has not been checked.
- Germs of C⁰ or C^k functions at 0 ∈ R² for systems with positive-dimensional fibres (unchanged).

## Credits

- H. Whitney (1934): extension theorem.
- É. Borel: realising formal power series.
- M. Artin (1968, 1969): approximation theorems.
- M. J. Greenberg (1966): strong approximation.
- J. Bochnak, M. Coste, M.-F. Roy, *Real Algebraic Geometry*: curve selection, Łojasiewicz inequality, Puiseux growth.
- Context:
  - E. Bierstone, P. Milman, W. Pawłucki (Invent. Math. 2003, arXiv:math/0111213): a finite-order criterion of order q(p) for C^p on compact subanalytic sets.
  - S. Izumi (Ann. Inst. Fourier 2004, arXiv:math/0312226).
- A light search found no explicit statement of C^∞(X) = ∩_k C^k(X) for singular curves, nor of the H10 equivalences above.
- Extends `RealFunctionRingsDimensionDichotomy`, `DifferentiableFunctionsOnPlaneCurveSingularities`, `DifferentiableFunctionsOnSpaceCurves`, `AnalyticNashSingularCurvesAndRigidGerms`.

Files: [Proof.md](Proof.md).
