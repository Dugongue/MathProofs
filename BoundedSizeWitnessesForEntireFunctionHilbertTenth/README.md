# Bounded-size witnesses for Hilbert's tenth problem over entire and smooth functions

**Status: written proof, not independently audited.**

## Question

Hilbert's tenth problem over function rings runs from decidable (continuous, smooth, real-analytic functions of one complex variable) through open (entire functions O(C)) and Σ⁰₁-complete (C[z], exponential polynomials) up to Σ¹₁-complete (entire functions on C² with constants z_k, e^{2πi z_k}), with intermediate rungs Σ⁰₂ (exponential type) and Σ⁰₃ (computable witnesses). What is the resource-bounded rung, where witnesses have polynomial size?

## Results

| # | Statement | Status |
|---|---|---|
| Thm 2.1 | Solvability by exponential polynomials Σ p_t(z)e^{λ_t z} with at most T terms of degree ≤ D (unary), for quadratic systems over Z[z], is polynomial-time equivalent to Hilbert's Nullstellensatz problem HN: NP-hard, PSPACE, counting hierarchy | PROVED |
| Thm 2.1 (AM) | It lies in AM | PROVED from announced ExtendedRiemannHypothesis.Statement (announced December 2026, full proof not yet public), via Koiran |
| Thm 2.2 | Same equivalence with HN for bounded-size exponential polynomials in two variables, and for bounded-degree polynomials in z, z̄ inside C^ω(C), C^∞(C), C(C,C); real analogues are ∃R-complete | PROVED |
| Prop 2.3 | With the constants e^{2πi z_k}: NP-hard, in PSPACE, in AM (from the announced ERH, through the parametric Nullstellensatz theorem of Ait El Manssour et al.) | PROVED from announced statement and cited theorem |
| Prop 3.1 | Over exponential polynomials, the Pell equation a² − (z² − 1)b² = 1 has only Denef's solutions; hence Denef's encoding works and H10 over exponential polynomials is undecidable | PROVED (elementary Pell step); undecidability KNOWN (Chompitaki–Garcia-Fritz–Pasten–Pheidas–Vidaux) |
| — | Complexity of the full decision procedures for C(C,C), C^∞(C), C^ω(C) | OPEN (HN-hard; EXPSPACE in fibre dimension 0) |

The ladder for one fixed language (entire functions on C², constants z_k, e^{2πi z_k}) now reads: bounded-size exponential polynomials — NP-hard, in AM; exponential type — Σ⁰₂-complete; computable — Σ⁰₃-complete; all — Σ¹₁-complete. In every ring considered, the bounded rung sits at the level of HN, whatever the full problem's status.

## Known versus new

KNOWN and cited: linear independence of exponentials over rational functions (classical); undecidability over exponential polynomials (Chompitaki, Garcia-Fritz, Pasten, Pheidas, Vidaux, arXiv 2004.00612); Koiran's AM theorem; the parametric Nullstellensatz in AM under GRH (Ait El Manssour, Balaji, Nosan, Shirmohammadi, Worrell, arXiv 2408.13027); HN in the counting hierarchy (Andrews, Garg, Schost, arXiv 2602.17904); Denef's Pell encoding; Sun's 11 unknowns. Not found in the literature: the HN-equivalence of the bounded-size rungs (selector encoding of frequency coincidences) and the resulting complexity ladder; the elementary Pell classification over exponential polynomials may duplicate a step of the cited undecidability proof (not checked).

## Weakest step

Proposition 2.3 relies on the claim that the AM proof for the parametric Nullstellensatz uses GRH only through Koiran's algorithm, read from the paper's abstract and introduction; Theorem 2.1 and 2.2 do not depend on it.

## Open questions

1. Upper complexity bounds for the decidable rings C(C,C), C^∞(C), C^ω(C).
2. A deterministic reduction from one-parameter HN to HN (would make Proposition 2.3 an equivalence).
3. Bounded-size rungs with polynomial exponents of higher degree (expected HN-equivalent by the same selector method).

## Credits

D. Chompitaki, N. Garcia-Fritz, H. Pasten, T. Pheidas, X. Vidaux; J. Denef; Z.-W. Sun; P. Koiran; R. Ait El Manssour, N. Balaji, K. Nosan, M. Shirmohammadi, J. Worrell; R. Andrews, A. Garg, É. Schost; M. Schaefer. Builds on the repository packages DegreeBoundedHilbertTenthOverPolynomialRings, WitnessDegreeGrowthOverComplexPolynomialRings, ProductsOfPellToriOverPolynomialRings, GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo, WitnessEffectivityLadderForAnalyticHilbertTenth, HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete and WindingNumbersOfEntirePellSolutions.

See [Proof.md](Proof.md).
