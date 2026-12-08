# The Boolean sphere: maximal rank, height 1, exponentially wrong main term

Status: **written proof, not independently audited.**

Take E_N = Σ (v_i² − v_i). Its integer zeros are exactly {0,1}^N (2^N points). Its top form Σ v_i² is nonsingular (maximal strength and analytic rank), and its coefficients are 0 or ±1. Yet both standard circle-method main terms are wrong: the Birch–Schmidt one is 0, and the inhomogeneous Hardy–Littlewood one is (4/√(πN))(πe/2)^{N/2}, which exceeds 2^N by the factor (πe/8)^{N/2}. Indefinite top forms cannot enforce Booleanity outside a box.

## Results

| # | Statement | Status |
|---|---|---|
| 1a | Birch–Schmidt main term (B → ∞) for E_N is 0; true count 2^N | PROVED |
| 1b | Hardy–Littlewood main term 𝔖·J = (4/√(πN))(πe/2)^{N/2}(1+o(1)); ratio to 2^N is (4/√(πN))(πe/8)^{N/2} → ∞ | PROVED |
| 2 | Singular series of E_N: σ₂ = 2 exactly, odd primes 1 + O(p^{1−N/2}) | PROVED (classical F_p count cited) |
| 3 | Quadratic part nondegenerate with both inertia indices ≥ 2, N ≥ 7: every integer zero lies on a line of integer zeros | PROVED (uses Meyer's theorem) |

## Known versus new

- KNOWN: Birch's and Schmidt's theorems; Meyer's theorem; the asymptotic r_N(N) ~ A^N/(2√(πN)), A ≈ 4.133, of Holley-Reid and Rouse (2023), which matches the Hardy–Littlewood main term for the full lattice (our identification A = √(2πe) is checked only to the quoted decimals).
- Not found in the literature: the coset (Boolean) computation and its use as a counterexample to "high rank implies an accurate main term" at bounded height.

## Weakest step

The o(1) in 𝔖 = 2 + o(1) relies on an O-bound for the singular-point lifts at odd primes. A constant-factor error would not change the exponential conclusion.

## Open questions

- Compute either main term for an indefinite high-rank circuit encoding at bounded height.
- Is there any explicitly computable "main term" that is accurate to ±2^N/10 for the Boolean sphere family and its circuit analogues?

## Companion

[RankOfDiophantineCircuitEncodings](../RankOfDiophantineCircuitEncodings/).

## Credits

B. J. Birch; W. M. Schmidt; J. Holley-Reid and J. Rouse; A. Meyer; J.-P. Serre; R. Lidl and H. Niederreiter.
