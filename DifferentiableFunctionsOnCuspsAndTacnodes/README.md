# DifferentiableFunctionsOnCuspsAndTacnodes

**Status: written proof, not independently audited.**

## Question

Fix a real algebraic curve X ⊂ R² and 1 ≤ k < ∞. Let C^k(X) be the ring of restrictions to X of C^k functions on R². Hilbert's tenth problem (H10) for this ring asks the following: given a polynomial system with integer coefficients, in the coordinates and in unknown functions, does it have a solution in C^k(X)?

Earlier work in this series decides the question for curves whose singular points are ordinary (smooth branches, distinct tangents), and for k = 1 on every curve. The case 2 ≤ k < ∞ at cusps and tacnodes was open. There, being a C^k restriction is not a condition on jets at the singular point.

## Results

| Statement | Status |
|---|---|
| **Trace criterion at double points.** Suppose X near a singular point of multiplicity 2 is written y² = D(x) with D = xⁿ·(unit), and set β = √D. A function g on X that is semialgebraic on each half-branch is a C^k restriction iff two conditions hold: ½(g(x, β) + g(x, −β)) has a Taylor polynomial of order k, and (g(x, β) − g(x, −β))/(2β) has a Taylor polynomial of order k − 1. The same pair of polynomials must serve on both sides. Necessity holds for every g. | Proved |
| For the cusp y² = x³ this reads: the Puiseux exponents ≤ k of g₊ + g₋ are integers, and the Puiseux exponents ≤ k + ½ of g₊ − g₋ lie in {3/2, 5/2, …}. | Proved |
| **Germs.** At every double point of a plane algebraic curve, H10 for C^k germs on the curve is decidable. Solvable systems have solutions that are semialgebraic on each half-branch. | Proved |
| **Global.** H10(C^k(X)) is decidable for every plane real algebraic curve whose singular points are ordinary or double points. This includes the cusps y² = x^{2l+1}, the tacnodes y² = x⁴ and y(y − x²) = 0, and all curves y² = p(x). | Proved (relies on the curve framework of the companion folders) |
| C^k at singular points of multiplicity ≥ 3 with tangent branches (y³ = x⁴, y³ = x⁵, three tangent branches) | Open |
| C⁰ / C^k germs at 0 ∈ R² for systems with positive-dimensional generic fibres | Open (not addressed) |

## Method

- **Normal form.** A singular point of multiplicity 2 can be brought to the form (y − φ(x))² = xⁿu(x), with u(0) ≠ 0, by Weierstrass preparation and a Nash change of coordinates. The reflection y ↦ −y then exchanges the two half-branches over each side. The criterion only uses the two half-branches, not φ.
- **Necessity.** Expand F − T in y by Taylor's formula, where T is the Taylor polynomial. The even part is o(|x|^k). The odd part is β·∂_yF(x, 0) + o(|x|^{k+ν−1}), where ν = n/2.
- **Sufficiency.** Write g = T + e(x) ± β h(x) on the branches. The even part e(x) extends trivially. For the odd part, take the jets of y·h(x) along X as a Whitney field. This function is not C^k near 0 in R², but its jets along X satisfy Whitney's conditions. The proof uses two weighted estimates: one for pairs of nearby points and one for pairs at comparable distance from the singular point. Whitney's extension theorem then gives a C^k extension.
- **Decidability.** Choose the solution values by minimising a weighted error. Semialgebraic choice gives semialgebraic half-sections, which satisfy the criterion. Existence of polynomials P₀, P₁ with error → 0 is a first-order sentence, decided by Tarski–Seidenberg. Globally, plug this local test into the graph criterion for curves of the companion folders.

## Open questions

- Singular points of multiplicity ≥ 3 with tangent branches. The expected answer replaces the even/odd split by Newton divided differences across branches, with an order-(k − j) Taylor condition on the j-th one.
- Space curves; germs at 0 ∈ R².

## Credits

- H. Whitney (extension theorem for Whitney fields).
- Bochnak–Coste–Roy, *Real Algebraic Geometry*: Puiseux expansions, semialgebraic choice, Nash functions, Tarski–Seidenberg.
- Context: E. Bierstone and J.-B. Campesato, arXiv:2610.07210; C. Fefferman and G. K. Luli, arXiv:2101.06334. They prove that linear semialgebraic C^m problems on curves and in the plane have semialgebraic solutions. Their theory implies, in principle, that C^k-extendability of a single semialgebraic function on a curve is decided by semialgebraic data. The explicit two-condition form above was not found in a light web search.
- Builds on the folders `RealFunctionRingsDimensionDichotomy`, `RealFunctionRingsOneVariable`, `RealFunctionRingsSingularCurves`.

A light web search found no earlier decidability statement for Hilbert's tenth problem over C^k functions on curves with cusps or tacnodes.

Files: [Proof.md](Proof.md).
