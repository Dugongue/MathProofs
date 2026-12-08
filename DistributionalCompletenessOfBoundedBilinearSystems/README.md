# Distributional completeness of bounded bilinear systems

Status: written proof, not independently audited.

For a fixed nonzero bilinear map B: Z^m × Z^n → Z^p, BQBLIN_N(B) asks whether a system of rows Σ a_ij B(u_i, v_j) = c_q has a solution with all coordinates in [−N, N]. It is NP-complete for N ≥ N_B (package FeasibleManinBilinearSystems). This package asks which distributions on B-systems are complete for Levin's class DistNP.

## Results

| # | Statement | Status |
|---|---|---|
| 1.5 | For every nonzero B there is an explicit P-computable distribution μ_B, namely a fixed bilinear template G_{t,k} in which only k coefficient bits are random (t, k with probability ∝ 1/t², 1/k²), such that (BQBLIN_{N_B}(B), μ_B) is DistNP-complete under deterministic average-case reductions. The same holds for every fixed N ≥ N_B. | PROVED (an instance of the pattern of Levin 1986 and Livne 2010) |
| 1.6 | If UP ⊄ DTIME(2^{O(n/log n)}), then (BQBLIN_{N_B}(B), μ_B) ∉ AvgP, for every nonzero B. | CONDITIONAL; uses Hirahara 2021 |
| 2.5 | No flat P-computable distribution on B-systems, in particular no uniform distribution on systems of a given shape whose coefficients carry a fixed power of the length, makes BQBLIN_N(B) DistNP-complete under deterministic reductions unless DEXP = NEXP. | PROVED from Gurevich 1991 (KNOWN barrier, applied) |
| 2.6 | DistNP-completeness of a uniform-shape distribution under randomized reductions, in the style of Venkatesan–Levin | OPEN |

Known versus new: completeness of a padded, structured distribution is a known pattern (Levin's bounded halting and tiling, Livne's paddability theorem), and the flatness barrier is Gurevich's. The explicit form for B-systems (fixed template, random coefficient bits, valid for every nonzero B and a constant box) was not found in the literature. Nothing here is a cryptographic statement.

## Weakest step

The exact hypotheses of Gurevich's flatness theorem (DEXP = ∪ DTIME(2^{cn}), his "RNP" as DistNP with P-computable distributions). These were read from the paper's abstract and summaries, not from the full proof. Theorem 1.5 rests only on the compiler of FeasibleManinBilinearSystems and on Levin's completeness of bounded halting.

## Open questions

- Randomized-reduction completeness for a uniform shape distribution (Open 2.6). Such a distribution has to live below about r² rows, because linearisation solves random systems with more rows.
- Whether Corollary 1.6 can be stated for Avg_P P under NP ⊄ DTIME(2^{O(n/log n)}). Hirahara proves DistNP ⊄ Avg_P P from that assumption; whether Avg_P P is closed under the reductions used here was not checked.

## Credits

L. A. Levin (average-case completeness, bounded halting); Y. Gurevich (flat distributions); S. Ben-David, B. Chor, O. Goldreich, M. Luby (closure properties); R. Venkatesan and L. Levin (randomized reductions); N. Livne (paddability theorem); O. Goldreich (survey); S. Hirahara (average-case hardness from exponential worst-case hardness).
