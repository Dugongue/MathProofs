# Under an order bound the plain language already names every exponential

**Status: written proof, not independently audited.** Informal mathematics. Full proofs in [Proof.md](Proof.md). Builds on earlier packages of this repository (cited below).

## Question

Earlier packages proved that Hilbert's tenth problem over entire functions on C^2 with the constants z_1, z_2, e^{2πiz_1}, e^{2πiz_2} is Σ¹₁-complete for order ≤ ρ with arbitrary type (H^ρ), and Σ⁰₂-complete under a finite-type growth bound. They asked: what about the plain language {z_1, z_2}? With a single named exponential? Is the exponential family {(c, e^{cz})} Diophantine once e^z is named?

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Units of H^ρ(C^n) (order ≤ ρ, any type) are exactly e^p with p a polynomial of degree ≤ ⌊ρ⌋; the same bound holds for order ≤ ρ with finite type, and degree < ρ for order < ρ | PROVED (Hadamard, Borel–Carathéodory) |
| 2 | In each of these rings, for ρ ≥ 1, the family E = {(c, e^{c z_j}) : c ∈ C} is Diophantine in the plain language {z_1, …, z_n}: u = e^{cz_j} iff u is a unit, c is constant, and u ≡ Σ_{m ≤ ⌊ρ⌋} (c z_j)^m/m! modulo (z_1, …, z_n)^{⌊ρ⌋+1} | PROVED |
| 3 | Consequently a named e^z, any named e^{cz}, and a single named exponential e^{z_2} add nothing over these rings; over (H^ρ(C); z), ρ ≥ 1, the integers are Diophantine as constants by an explicit formula (Laczkovich's, transferred) | PROVED |
| 4 | **H10 over H^ρ(C^2) in the plain language {z_1, z_2} is Σ¹₁-complete**, for every integer ρ ≥ 1 | PROVED |
| 5 | **H10 in the plain language {z_1, z_2} is Σ⁰₂-complete** over entire functions of exponential type, of order ≤ ρ with finite type (ρ ≥ 1), and of order < ρ (ρ > 1) | PROVED |
| 6 | Finite order (all orders), and all entire functions: plain {z_1, z_2}, and one named exponential over all entire functions | OPEN (units have unbounded degree, resp. are arbitrary e^h) |
| 7 | One variable, H^ρ(C) with z: arithmetical level | OPEN (Σ⁰₁-hard, in Σ¹₁) |

The period problem. The plain language only reaches e^{dz} with d ∈ 2πiZ \ {0}, not d = ±2πi (existential definability of ±2πi is open). We do not pin d. Instead we show the existing line constructions are sound for every nonzero period: the zero lines become (1/k)Z ⊇ Z, the soundness argument reads only the integer lines, and line data in (1/k)Z are forced to be integers because they evolve by exact recurrences from integer starts while every inequality is certified by four squares, and four squares from (1/k)Z still certify N ≥ 0 for an integer N. Completeness takes k = 1. Laczkovich's integer formula is not usable on the lines (its witness 2^x is doubly exponential in the data size and breaks every order bound); it is used once, for a single global constant.

## Open questions

1. The plain language over finite-order functions (order unbounded) and over all entire functions on C^2.
2. {z_1, z_2, e^{z_2}} over all entire functions on C^2.
3. One variable: the arithmetical level of H10 over (H^ρ(C); z), and over (exponential type; z) (in Σ⁰₂ by the earlier ceiling; Σ⁰₁-hard).
4. Is ±2πi Diophantine over (H^ρ(C); z)? (Equivalent, by item 2, to the same question over (H^ρ(C); z, e^z).)

## Literature

Related known results: H. Pasten (arXiv 2406.12791), undecidability over H^ρ in one variable with z; M. Laczkovich (2003), Z existentially definable in (C, +, ·, exp). We found no statement of items 2, 4, 5 in the literature (web search, 2026-12-07); the novelty claim is limited to that search.

## Credits

J. Hadamard (factorisation, order of zero-free functions); C. Carathéodory and É. Borel (Borel–Carathéodory inequality); É. Picard (constants via a genus-2 curve); M. Laczkovich; H. Pasten; D. Harel (recurring problems); M. Minsky (counter machines); Davis, Putnam, Robinson, Matiyasevich; J. Lagrange (four squares).

Earlier packages of this repository: [OrderBoundWithoutTypeBoundIsAnalyticComplete](../OrderBoundWithoutTypeBoundIsAnalyticComplete/), [GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo](../GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo/), [NamedExponentialWithoutPiOverEntireFunctions](../NamedExponentialWithoutPiOverEntireFunctions/), [HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete](../HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete/).
