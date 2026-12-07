# UniversalProductCountReconciled

**Status: written proof, not independently audited.** All upper bounds are conditional on a 2026 preprint (Z.-W. Sun, arXiv:2609.01594v3), used as a black box.

How many product constraints l·l′ = l″ does a linear system over Z need before integer solvability becomes undecidable? Call the least such number m*.

## Results

| # | Statement | Status |
|---|---|---|
| 0 | The counts 107 and 99 found in this repository are not inconsistent: 107 = 50 + 3·19 is the first count, 99 = 50 + 3·14 + 3 + 4 the same count after three proved savings | verdict |
| 2 | Sun's universal quadratic system (35 equations, 47 positive unknowns) can be written with 50 products; re-checked line by line against the printed equations | PROVED (bookkeeping) |
| 3.1 | Positivity of 19 named unknowns forces positivity of all 47 | PROVED (re-checked) |
| S1–S3 | λ needs no sign condition; i needs none (sign symmetry); three conditions on L, η, s cost 7 instead of 9 | PROVED (re-checked) |
| 3.2 | **H_n is undecidable for every n ≥ 99** | CONDITIONAL on Sun's preprint theorem |
| — | **3 ≤ m* ≤ 99** (lower bound from ProductSystemsExactRankReduction) | lower PROVED, upper CONDITIONAL |
| 4 | Published-only route (Jones 1982 via Mishchenko–Treier 2018): n ≥ 241 | QUOTED, not re-derived |

## Known versus new

Sun's theorem is his (preprint); the counts are elementary derivations from it; Sun states no product count. The positivity gadget uses the Gauss–Legendre three-square theorem.

## Weakest step

Sun's preprint theorem itself (not audited). The counting is elementary.

## Open questions

1. Can one sign condition cost 2 products instead of 3 (with auxiliary equations)?
2. Which of the remaining 14 sign conditions can be weakened to "nonzero" (cost 1) by re-reading Sun's proof?
3. A universal system designed over Z with few products.

## Credits

Z.-W. Sun (universal system); J. P. Jones (universal equation, 1982); A. Mishchenko and A. Treier (degree-2 transcription); earlier packages MultiplicativeComplexityThresholds and ProductThresholdSignSavings (first counts and savings, re-checked here).
