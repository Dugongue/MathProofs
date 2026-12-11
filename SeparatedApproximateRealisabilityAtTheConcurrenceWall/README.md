# Separated approximate realisability at the concurrence wall

Status: informal, not independently audited.

## Question

Exact faithful realisability of point–line configurations with every point on 3 lines is ∃ℝ-complete over ℝ (DesarguesForcingAndTheConcurrenceWallAtThree). Is approximate realisability easier, decidable, or stable? If a configuration is almost realisable, is it exactly realisable nearby, and with what ε as a function of its size?

## Results

An **(ε, δ)-realisation** uses unit vectors. Declared incidences are within ε, while non-incidences, distinct points and distinct lines are separated by at least δ (sines of angles).

| | Statement | Status |
|---|---|---|
| Prop 1.1 | **Collapse.** Without a separation scale, every configuration is ε-realisable for every ε > 0. Approximate realisability needs δ. | proved |
| Thm 2.1–2.2 | **Compactness.** A configuration has an exact δ-separated realisation iff it has (ε, δ)-realisations for every ε. For each η, every (ε₁, δ)-realisation is η-close to an exact one. | proved |
| Thm 3.1 | **Effective gap.** If there is no exact δ-separated realisation, there is no (ε, δ)-realisation for ε < ε₀ = 2^{−2^{O(N)}·O(log(1/δ) + log N)}, with an explicit formula. N is three times the number of points and lines. | proved modulo arXiv 1112.0544, Thm 1 (opened) |
| Prop 4.2–4.3 | **Below the wall: Lipschitz stability.** At point-degree ≤ 2, every (ε, δ)-realisation is within 6ε/δ of an exact (δ − 12ε/δ)-separated one. For peelable configurations of depth s the bound is (24/δ)^s ε. | proved |
| Thm 5.1–5.2 | **Above the wall: the gap problem is NP-complete.** Point-degree exactly 3, lines ≤ 8 points. Separating "exactly δ-separated realisable" from "not even (ε, δ/2)-realisable" is NP-complete, already for ε, δ = 1/poly. | in NP: proved. NP-hard: robust soundness proved (unoptimised constants); completeness modulo the unaudited degree-4 construction |
| Cor 5.3 | At point-degree 3, exact realisability is ∃ℝ-complete but the separated gap version is NP-complete. Approximation lowers ∃ℝ to NP, which is a strict drop iff NP ≠ ∃ℝ. | proved (same dependencies) |
| Conj 6.1 | The doubly exponential ε₀ is necessary at point-degree 3. | conjecture with algebraic evidence |

**How it works.** Membership in NP is rounding: δ-separation makes every inequality robust at precision about min(ε, δ), so a polynomial-bit witness suffices.

Hardness runs SAT through the Desargues-forcing scheme T_F with the system x² = x plus one product per clause. Every gadget is bounded and every estimate is local:
- approximate Desargues gives approximate collinearity with loss C δ^{−c};
- rays at a δ-separated centre keep the centre δ²/C away from the lines it links, so perspectivities transport frame values with additive error;
- the multiplication identity holds after projection onto one line.

Each equation's value-program block has bounded length, so errors are amplified only polynomially in 1/δ, and a near-solution rounds to a satisfying assignment.

For completeness, the genericity conditions have bounded degree in boundedly many parameters, so Schwartz–Zippel yields integer coordinates of polynomial size, which gives separation 1/poly.

## Corollaries

| Result used | What follows |
|---|---|
| ∃ℝ-completeness at point-degree 3 (source Cor 2) | The separated approximate version drops to NP-complete. Hardness of exact realisability lives entirely in configurations that need sub-polynomial separation or super-polynomially fine incidences. |
| Degree-2 island (LineSchemeRecognitionDichotomy) | Quantitative form: linear stability below the wall, against a doubly exponential gap above it. |
| Smoothed analysis of ∃ℝ (Erickson–van der Hoog–Miltzow, arXiv 1912.02278) | The same phenomenon in a gap/tolerance form for faithful point–line configurations at the exact degree threshold, with an NP-hardness matching the membership. |

**New corollary.** At point-degree 3 the robust problem (tolerance 1/poly) is NP-complete while the exact problem is ∃ℝ-complete. Below the wall approximate solutions are linearly close to exact ones. So the concurrence wall is also a stability wall: it is where Lipschitz stability gives way to a doubly exponential gap.

## Prior art

- Erickson, van der Hoog, Miltzow, *Smoothing the gap between NP and ∃ℝ* (arXiv 1912.02278, abstract and introduction opened). Smoothed analysis and resource augmentation for ∃ℝ-complete problems such as order types; witnesses of logarithmic precision. Our gap problem is a tolerance version in the same spirit. The faithful-configuration statement and the matching NP-hardness at degree 3 are, as far as we found, not in that paper.
- Jeronimo, Perrucci, Tsigaridas (arXiv 1112.0544, Thm 1 opened): bounds for the minimum of a polynomial on a basic closed semialgebraic set. These give Theorem 3.1. Their §3 shows that doubly exponential behaviour is unavoidable for general semialgebraic minima.
- Sources: DesarguesForcingAndTheConcurrenceWallAtThree (T_F), BoundedDegreeConcurrenceUniversality (value program, relays, completeness), LineSchemeRecognitionDichotomy and TriplePointSlicewiseRealisability (degree-2 island, peelable stratum).

## Open

1. Conjecture 6.1: is ε₀ necessarily doubly exponential at point-degree 3?
2. The gap problem at point-degree ≤ 2. The exact problem is linear-time, but δ-separation adds packing constraints. Is the gap version in P?
3. Exact realisability with separation ≥ 1/poly: NP, ∃ℝ, or in between?
4. Effective quantitative stability above the wall: an explicit ε₁(S, δ, η) in Theorem 2.2. Effective Łojasiewicz exponents would give one, but that is not done here.

## Credits

J. Erickson, I. van der Hoog, T. Miltzow; G. Jeronimo, D. Perrucci, E. Tsigaridas; J. T. Schwartz and R. Zippel; G. Desargues. Builds on DesarguesForcingAndTheConcurrenceWallAtThree, BoundedDegreeConcurrenceUniversality, LineSchemeRecognitionDichotomy, TriplePointSlicewiseRealisability.
