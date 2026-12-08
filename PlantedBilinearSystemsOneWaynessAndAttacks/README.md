# Planted bounded bilinear systems as one-way function candidates

Written proof, not independently audited.

The planted map (a, U, V) ↦ (a, c = Σ a^{(q)}_{ij} B(u_i, v_j)) is a natural one-way function candidate built from the NP-complete bounded B-systems of FeasibleManinBilinearSystems. This package gives a hardness reduction from the MQ problem for a structured distribution, and maps out the regimes where the candidate is not one-way.

## Results

| # | Statement | Status |
|---|-----------|--------|
| 1.1 | Quadratic systems in n unknowns and s' equations reduce exactly to scalar B-systems with r = n + 1, s = s' + n + 1 (over F_q: (q−1)-to-1 on solutions; over a symmetric integer box: 2-to-1) | PROVED |
| 1.2 | The planted scalar bilinear map is one-way on the induced structured distribution if planted MQ(n, s', q) is one-way | CONDITIONAL (MQ assumption) |
| 2.1 | Fixed B, N: from the Gram tensor (B(u_i, v_j)) of some box solution, a box solution is computed in polynomial time | PROVED |
| 2.2 | Fixed B, N: bounded systems with coefficient rank r² are solvable in deterministic polynomial time in the worst case | PROVED |
| 3.1 | Low-density attack: if s log(2M+1) ≥ r² log(2T+1) + log(1/ε) with log T ≈ r²/2, planted integer instances are inverted in polynomial time (linearise, LLL/Babai, then 2.1) | PROVED (uses the KNOWN LLL/Babai guarantee) |
| 4.1 | Exhaustive one-sided search in (2N+1)^{rn}·poly | PROVED |
| — | Uniform planted instances over F_q with ρ r ≥ s p' + k, or rank r² | not one-way (companion package) |
| 5.1 | Scalar B, N = M = 1, r ≤ s ≤ r^{2−γ}: inverting the planted integer map needs superpolynomial time | CONJECTURE |
| — | MQ reduction for non-scalar B | OPEN |

## Known versus new

Known: the MQ assumption and MQ-based identification (Sakumoto–Shirai–Hiwatari); low-density lattice attacks on knapsacks (Lagarias–Odlyzko; Coster–Joux–LaMacchia–Odlyzko–Schnorr–Stern); LLL and Babai's nearest plane algorithm. The reduction of Theorem 1.1 uses standard homogenisation and variable-doubling; not found stated in this form for bipartite bilinear systems. Theorems 2.1, 2.2 and the transfer of the low-density method to linearised B-systems are not found in the literature; they are elementary.

## Weakest step

The security content: Corollary 1.2 is conditional on the MQ assumption and covers only a structured distribution (n + 1 sparse rows remain recognisable); Conjecture 5.1 for uniform coefficient arrays has no reduction behind it.

## Open questions

- A reduction from MQ, or from any named assumption, to uniform planted bilinear systems.
- The MQ reduction for non-scalar B (forcing unknowns onto a line without named vectors).
- A polynomial-time attack on the integer box with small coefficients and s = Θ(r).

## Credits

K. Sakumoto, T. Shirai, H. Hiwatari; J. C. Lagarias, A. M. Odlyzko; M. J. Coster, A. Joux, B. A. LaMacchia, A. M. Odlyzko, C. P. Schnorr, J. Stern; A. K. Lenstra, H. W. Lenstra, L. Lovász; L. Babai.
