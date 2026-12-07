# Few left unknowns in integer bilinear systems: pinning, periodicity, and what five would need

**Status.** Informal written proofs, checked once by hand, not independently audited. **The target is not reached:** undecidability with five left unknowns remains open. This folder records lemmas, exchange rates and failed routes for whoever tries next. The cost count for the Sun–Xie construction was read from a text extraction of an unaudited preprint and was not re-checked.

## Setting

BLIN_r: given integer matrices A₁, …, A_r and a vector c, decide whether (x₁A₁ + ⋯ + x_rA_r)y = c has an integer solution. Known: r ≤ 2 is decidable and r ≥ 12 is undecidable ([ManinThresholdCompanions/FewLeftUnknowns.md](../ManinThresholdCompanions/FewLeftUnknowns.md)); r ≥ 6 is undecidable conditional on Sun–Xie, Hexagon 2612.00568 ([SunXieBilinearCrossovers](../SunXieBilinearCrossovers)).

## Results

| Statement | Status |
|---|---|
| If every right unknown occurs in only one row, the instance is decidable for every r. | Proved (informal), given Lipshitz 1978 |
| Along any line in the left unknowns, the solution set is periodic up to finitely many points. So squares, signs and Lucas sequences cannot be imposed on a single left unknown at no cost. | Proved (informal) |
| **Form pinning.** Any fixed form G with G(x) = ±1 can replace the anchor that supplies constants. With a Pell pair of fixed discriminant among the left unknowns, the anchor costs nothing. | Proved (informal) |
| BLIN₃ contains the problem "does a ternary form represent ±1", which contains integer points on plane curves. | Proved (informal) |
| z ≠ 0 holds exactly when z divides (2u−1)(3u−1) for some u: one left unknown, against two in Hilbert's tenth problem. | Proved (informal) |
| Every variant of the Sun–Xie construction examined costs 6 left unknowns. | The author's reading of the preprint; not re-checked |
| r = 5, r = 4, r = 3. | Open |

## Why five was not reached

In Hilbert's tenth problem, one certificate unknown pays for all divisibilities and for two square roots. Here divisibilities are free, but each root still needs a left unknown, and the anchor takes back the unknown that free divisibility saved. Reaching five means merging two of four roles (slow Pell pair, fast Lucas pair, residual, sign). Each merge tried needs control of the prime factors of values along a Pell sequence.

## Credits

Sun (arXiv 1704.03504) and Sun–Xie (Hexagon 2612.00568) for the constructions analysed; Lipshitz (Trans. AMS 1978) for the decidable fragment; Heger for the solvability criterion; Tung for the nonzero test in Hilbert's tenth problem.

## Files

- [Proof.md](Proof.md): lemmas, cost table, exchange rates, failed routes, exact reformulations for r = 3, 4, 5.
