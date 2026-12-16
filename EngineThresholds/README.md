# Designing noisy thresholds instead of buying from a menu

For a single linear sensor on the unit Hilbert ball, choose the thresholds themselves. Each answer can be corrupted by an unknown additive sensor error bounded by $e$. The [proof](Proof.md) gives a counting theorem with bounded additive error for a general class of ordered recovery problems. It then computes the leading constant for noisy Hilbert measurements.

Write the target as $\alpha x$ plus an orthogonal linear functional of norm $\beta$, where $x$ is the unit sensor coordinate and $\alpha,\beta>0$. If $e<\alpha/\sqrt{\alpha^2+\beta^2}$, the best limiting error is $F=\alpha e+\beta\sqrt{1-e^2}$. For $N$ ordered cells,

$$R_N-F=\frac{\pi^2}{2N^2}\frac{(\alpha-\beta e/\sqrt{1-e^2})^2(1-e^2)^{3/2}}{\beta}+O(N^{-3}).$$

With $b$ adaptive purchases take $N=2^b$. With $b$ thresholds fixed in advance take $N=b+1$. The proof also treats zero coefficients, high noise and other uncertainty profiles such as flat sets of worst locations. The procedure is deterministic with a worst-case absolute error guarantee.

## Run the synthesis

Use [the code](Source.md) with [the Hilbert files](../EngineHilbert/Source.md) and [the Engine](../EngineArithmetic/Source.md). Save the example as case.json. Run `python thresholds.py < case.json` and `python test_thresholds.py` for the checks.

```json
{"parallel":9,"perpendicular":16,"noise":"1/5","adaptive":true,"bits":3,"tolerance":"1/10000"}
```

The first two inputs are **squared** coefficients $\alpha^2$ and $\beta^2$. Noise is a nonnegative absolute bound. Tolerance is a positive absolute error in computing the optimum. Rational inputs are integers or fraction strings. The bit count is a nonnegative integer.

The result brackets the optimum by rational numbers. The cuts are rational and the centers are exact sums of terms $c\sqrt d$ encoded by pairs $[c,d]$. The balanced tree indexes the sorted cuts from zero. True means the noisy value is at most the cut. Its leaves contain one-element JSON vectors as in EngineHilbert. In fixed mode buy all listed cuts together, then follow the tree with the recorded replies.

For the example the certified optimum is between $4.56092$ and $4.56100$. Tests compare generated thresholds with full active-face optimization, replay the trees on reachable noisy words, and check the exact formula in the parallel case. The asymptotic result is proved mathematically. The computations use exact arithmetic.
