# AnalyticNashSingularCurvesAndRigidGerms

**Status: written proof, not independently audited.**

## Question

Hilbert's tenth problem (H10) for a ring R of real functions asks whether a given polynomial system P(x, y) = 0, with integer coefficients, has a solution y = f(x) with coordinates in R.

The folders `RealFunctionRingsDimensionDichotomy` and `RealFunctionRingsSingularCurves` prove that this problem is undecidable on every real algebraic set of dimension ≥ 2. On curves they prove decidability for C⁰, C¹ and C^∞. For real-analytic and Nash functions on singular curves, the decidability theorem (Theorem 6 there) was written only at sketch level.

This folder gives a complete proof of that theorem. It also settles the germ problem in every dimension for "rigid" systems, meaning systems with finitely many solutions over generic points.

## Results

| Statement | Status |
|---|---|
| **Analytic and Nash on singular curves.** For every real algebraic curve X over the real algebraic numbers, with arbitrary singularities, H10 is decidable for analytic and for Nash functions. Here "analytic" and "Nash" mean functions that are locally restrictions of analytic, resp. Nash, germs. A system is solvable in one ring iff it is solvable in the other. | Proved |
| Consequently all six analytic and Nash rings on X have the same solvable systems, and H10 is decidable for each. The six are: global restrictions, neighbourhood restrictions, and local restrictions, for each of the two classes. | Proved (with the extension theorem of `RealFunctionRingsSingularCurves`) |
| **Rigid germ problems.** For every n and every 0 ≤ k < ∞, H10 for germs at 0 ∈ Rⁿ of C^k functions is decidable on systems whose solution set has finite fibres over a dense subset of a punctured neighbourhood of 0. The same holds for C^k on open semialgebraic sets. | Proved |
| Hence every undecidable family for germs or open sets must have positive-dimensional generic fibres. | Proved |
| C⁰ / C^k germs at 0 ∈ R², general systems | Open |
| C^k, 2 ≤ k < ∞, on curves with cusps or tacnodes | Open |

## Method

- **Conductor.** At a singular point a, functions on the curve that are restrictions of analytic or Nash germs are characterised as follows: analytic (resp. Nash) along each real branch, with joint jets of bounded order in a fixed linear subspace W_a. The bound comes from the conductor of the local ring, computed through the completion.
- **Chain of singular loci.** Consider the solution scheme, its singular locus, the singular locus of that, and so on. An analytic solution curve lies in one member of this chain and meets that member's singular locus only at isolated points. It therefore lifts to a resolution of that member, where it becomes a section of a submersion.
- **Back to Nash.** Conversely, a continuous section of the submersion with prescribed jets at finitely many points becomes a Nash section with the same jets: jet interpolation, Efroymson approximation and a tubular-neighbourhood correction.
- **Jets.** The admissible jets are described by explicit polynomial conditions on the smooth resolution. Everything reduces to finitely many first-order sentences, which Tarski–Seidenberg decides.
- **Rigid germs.** Over each top-dimensional cell the solution set is a finite union of graphs ("sheets"). By the local conic structure theorem, the cells meet small balls in connected sets. So there are finitely many candidate solutions, and C^k-extendability of a definable function is first-order.

## Open questions

- Germs of continuous or C^k functions at 0 ∈ R² for systems with positive-dimensional generic fibres. What is missing is uniform control of semialgebraic trivialisations at the boundary of a 2-cell near a point.
- C^k on curves with tangential singular points. Bierstone and Campesato proved the existence of semialgebraic solutions for linear problems on curves. What is missing is a version for non-convex pointwise constraints, or a version with complexity bounds uniform in definable families.

## Credits

- H. Hironaka: resolution of singularities. O. Villamayor; E. Bierstone and P. Milman: constructive resolution.
- J. Bochnak, M. Coste and M.-F. Roy, *Real Algebraic Geometry*: Efroymson approximation, Nash tubular neighbourhoods, local conic structure, Hardt triviality.
- G. E. Collins: cylindrical algebraic decomposition.
- A. Tarski and A. Seidenberg.
- E. Bierstone and J.-B. Campesato, arXiv:2610.07210, and C. Fefferman and G. K. Luli, arXiv:2101.06334: semialgebraic C^m solutions on curves and in the plane (context for the open C^k question).
- J. F. Fernando and R. Ghiloni, arXiv:2506.18347: extension theorems used by `RealFunctionRingsSingularCurves`.

A web search found no earlier statement of decidability of H10 for analytic or Nash functions on singular real curves, and none for rigid C^k germ problems.

Files: [Proof.md](Proof.md).
