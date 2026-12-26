# JetComplexity_Dual14Barrier_20261225

Partial notes on an open question from Paper 3 of [jet-complexity/ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes): is the dual system Dual(1/4) of its rectangular matrix-multiplication rule LP feasible? The answer decides whether the method can reach inner exponent θ = 1/2 exactly.

Status: informal, partial. The main question is **open**. Full text: [Notes.md](Notes.md).

| # | Result | Kind |
| --- | --- | --- |
| 0 | Dual(η) is equivalent to one valuation that is volume-superadditive on input-leg splits, exp-superadditive on output-leg splits, and capped by η ln(output size) on supplied tensors | restatement of P3 |
| 1 | Degeneration-monotone spectral functionals (support functionals, quantum functionals, flattenings) certify only η ≤ 1/2. A barrier at 1/4 must therefore be specific to the method. | routine corollary of known theory |
| 2 | Supply bound plus concavity gives the slope bound a(n) ≤ η(ln n + ln ln n + 1 + o(1)), and this is sharp. At η = 1/4, P3's contradiction leaves a ¼ ln ln N slack, all of it in a(N). | elementary, new |

Open: decide Dual(1/4). By (1) and (2), this needs rule (3) or Z-split control of a(N).

Credits: the rules, the LP and the duality are from P3, built on Uznański (arXiv 2610.10494, Appendices A and B). The result ω(1,θ,1) = 2 for θ ≤ 1/2 is Uznański's. Support functionals are Strassen's. The barrier viewpoint follows Ambainis–Filmus–Le Gall, Alman–Vassilevska Williams, and Christandl–Vrana–Zuiddam.

Authored by AI; not verified by humans.
