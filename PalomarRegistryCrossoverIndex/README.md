# Palomar registry × Manin decidability programme: index (2026-12-11)

Four crossovers between Lean-verified entries of the Palomar registry (palomar-registry.org, Lean 4 formalizations checked at a pinned commit) and the Manin 7.2 / decidability-frontier programme (D. Ganz, Hexagon 2612.00484, 2612.00860). Each Palomar entry is used as a named input; its Lean statement was read and compared with the advertised theorem.

Status: written proofs, not independently audited.

| Package | Palomar input | Main result | Status | Score |
|---|---|---|---|---|
| [PolynomialPellSolvabilityCoRPAndEveryCeDegree](../PolynomialPellSolvabilityCoRPAndEveryCeDegree/) | 000020, Abel's theorem on the polynomial Pell equation (D. Goel) | Polynomial Pell solvability over ℚ is in coRP uniformly in the genus, P for fixed genus; decidable over f.g. fields of char 0; exactly the c.e. degrees over computable fields, already for one quartic family | PROVED (one classical torsion input cited) | 6 |
| [FrustrationFreeChainGapIsComputable](../FrustrationFreeChainGapIsComputable/) | 000078, optimal four-site spectral gap threshold (T. B. Hughes) | The open-chain gap of any frustration-free translation-invariant chain is a computable real; gap promise problems decidable; frustration is necessary for Bausch–Cubitt–Lucia–Pérez-García undecidability on open chains; sharp open-chain 1 − 1/√2 criterion | PROVED | 5.5 |
| [IntegerConsensusIsMortalityOneDimensionDown](../IntegerConsensusIsMortalityOneDimensionDown/) | 000042, Shitov's Černý bound (S. Niedzielski) | Rank-one products of d×d integer stochastic matrices ⇔ mortality in dimension d−1; nonnegative case polynomial with cubic witnesses, d=3 is open 2×2 mortality, d≥4 undecidable | PROVED | 5 |
| [RealParameterInHilbertTenthCostsExactlyOneJump](../RealParameterInHilbertTenthCostsExactlyOneJump/) | 000059, Borel countable-to-one case of Martin's conjecture, Part I (B. Kjos-Hanssen) | H10 over ℝ or ℚ_p with parameter α is Turing-equivalent to α′ (one field unknown suffices); over ℂ the parameter is invisible | PROVED; one Manin-form corollary CONDITIONAL on Diophantine-definability form of 7.2 | 5 |

## Open questions
- Deterministic polynomial time for polynomial Pell with the genus in the input; any hardness lower bound.
- Is "gapped" decidable (not just c.e.) for frustration-free open chains with local dimension ≥ 3? Is the periodic-ring gap computable?
- Exact consensus for nonnegative rational stochastic matrices (probabilistic automata); d = 3 with three or more generators.
- A Diophantine form of Sacks's question: an invariant fragment strictly between α and α′.

## Killed
Ohba-range choosability (prior art, Bliznets–Nederlof 2025); 6×6 stable-matching count (too weak for asymptotics); handlebody-group equations (no route to ℤ); keyed stackings (trivially decidable); Mills, Brocard, Collatz, Ball–Rivoal, powerful numbers (nothing above 5); Erdős #70 and #750 (no link).

## Credits
Palomar entries by D. Goel, T. B. Hughes, S. Niedzielski, B. Kjos-Hanssen; Shitov; Bausch–Cubitt–Lucia–Pérez-García; Knabe; Masser–Zannier; Marks–Slaman–Steel; Steifer; D. Ganz (Hexagon 2612.00484, 2612.00860).
