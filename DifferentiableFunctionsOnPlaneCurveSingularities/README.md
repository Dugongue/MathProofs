# DifferentiableFunctionsOnPlaneCurveSingularities

**Status: written proof, not independently audited.**

## Question

Fix a real algebraic curve X ⊂ R² and 1 ≤ k < ∞. Let C^k(X) be the ring of restrictions to X of C^k functions on R². Hilbert's tenth problem (H10) for this ring asks the following: given a polynomial system with integer coefficients, in the coordinates and in unknown functions, does it have a solution in C^k(X)?

Earlier folders decided this for curves whose singular points are ordinary or of multiplicity 2 (cusps, tacnodes). Points of multiplicity ≥ 3 with tangent branches stayed open, for example y³ = x⁴, y³ = x⁵ and y(y − x²)(y + x²) = 0. At such points, being a C^k restriction is not a condition on jets at the point, nor on pairs of branches.

## Results

| Statement | Status |
|---|---|
| **Divided-difference criterion.** Work at any point of a plane real algebraic curve, in coordinates where the y-axis is not tangent. Over each side x > 0 and x < 0, the curve consists of finitely many half-branches y = ψ_m(x). A function g on the curve that is semialgebraic on each half-branch is a C^k restriction iff there is a polynomial T of degree ≤ k, with T = g at the point, such that every divided difference of g − T across j + 1 ≤ k + 1 half-branches over a side is o(\|x\|^{k−j}). Necessity holds for every g. | Proved |
| **Germs.** At every point of every plane real algebraic curve over the real algebraic numbers, H10 for C^k germs on the curve is decidable. Solvable systems have solutions that are semialgebraic on each half-branch. | Proved |
| **Global.** H10(C^k(X)) is decidable for every plane real algebraic curve X over the real algebraic numbers and every 1 ≤ k < ∞, with no restriction on the singularities. | Proved (relies on the curve framework of the companion folders) |
| Example: on y(y − x²)(y + x²) = 0 the function with values 0, 0, x³ on the three branches is C¹ but not C², although it passes every jet and every pairwise test. | Proved |
| Reducing space curves to plane curves by linear projection fails for k ≥ 2: there is a smooth function on a union of three curves in R³ whose push-forward is not C² on any injective projection that keeps x. | Proved (kills the route) |
| Space curves; C⁰ / C^k germs at 0 ∈ R² for systems with positive-dimensional generic fibres | Open |

## Method

- **Necessity.** For F ∈ C^k with Taylor polynomial T, the j-th divided difference in y of F − T across j + 1 branch points equals ∂_y^j(F − T)/j! at an intermediate point. This is o(\|x\|^{k−j}).
- **Sufficiency.** At a point P of half-branch i, take the jet of the Newton interpolant in y, built on the k + 1 half-branches closest to i in contact order. Contact orders form an ultrametric. So two nearby points either use the same node set, or both node sets lie in one ultrametric ball whose size is comparable to the distance between the points. Swapping one node changes the interpolant by an order-k divided-difference increment, which is o(1), times a product of k factors that are small on that ball. Together with one flat-function estimate on a convex sector, this verifies Whitney's conditions. Whitney's extension theorem then gives the extension.
- **Decidability.** Minimise a weighted divided-difference error over the fibres and take a semialgebraic minimiser. The criterion "∃T with error → 0" is first-order, so Tarski–Seidenberg decides it. Globally, plug this local test into the graph criterion for curves of the companion folders.

## Open questions

- Space curves. These need multivariate interpolation on non-collinear nodes, and planar projection does not work (see above).
- C⁰ / C^k germs at 0 ∈ R² with positive-dimensional generic fibres.
- C^∞(X) at singular points with tangent branches, via a uniform-in-k version of the criterion.

## Credits

- H. Whitney (extension theorem; divided differences in one variable).
- Bochnak–Coste–Roy, *Real Algebraic Geometry*: Puiseux expansions, semialgebraic choice, Tarski–Seidenberg.
- Context: E. Bierstone, P. Milman, W. Pawłucki (Ann. of Math. 2006) and C. Fefferman (Ann. of Math. 2006) give general extension criteria. E. Bierstone and J.-B. Campesato (arXiv:2610.07210) treat semialgebraic solutions of linear problems on curves. A web search found no explicit divided-difference criterion for plane curve singularities with tangent branches, and no decidability statement for these rings.
- Extends the folders `DifferentiableFunctionsOnCuspsAndTacnodes`, `RealFunctionRingsDimensionDichotomy`, `RealFunctionRingsOneVariable`, `RealFunctionRingsSingularCurves`.

Files: [Proof.md](Proof.md).
