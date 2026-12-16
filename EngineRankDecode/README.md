# Exact decoder for intensity curves

This reconstructs any real symmetric or complex Hermitian matrix of rank at most $k$ from the [integer probes](../EngineRankCurves/README.md), for $2k\le n$. Known unit trace is optional. Rational readings may contain marked erasures and arbitrary rational substitutions. The solver returns the unique fitting matrix together with the mismatched indices, or decides that none exists. Indefinite inputs are allowed. Positivity is not tested.

The decoder processes successive anti-diagonals using rank pivots. In the complex case a polynomial locator removes the need to enumerate hidden pivot patterns. The [proof](Proof.md) treats repeated or vanishing pivots, protected trace and arbitrary errors. This is an exact arithmetic decoder. It has no tolerance for rounding on clean readings.

## Example

```json
{"kind":"rank_decode","n":2,"rank":1,"complex":true,"trace":true,"errors":1,"erasures":1,"values":["70/13","1585","244","1220","865",null]}
```

The unique answer has mismatch at zero-based position zero. The matrix is
$$
\frac1{13}\begin{pmatrix}8&6-2i\\6+2i&5\end{pmatrix}.
$$

Use exactly the same dimension, rank, field, trace and fault parameters as for probe synthesis. Supply readings in the original probe order as integers or rational strings with null for erasures. Each output entry is a pair of rational strings giving its real and imaginary components. For reproducibility keep the same synthesis implementation and Python version for preparation and decoding.

Extract [the listings](Source.md) alongside [rank_curve.py](../EngineRankCurves/Source.md), [tomography.py](../EngineTomography/Source.md), [real_charts.py](../RealObservationCharts/RealCharts.md) and the [Engine](../EngineArithmetic/Source.md). Run `python rank_decode.py < case.json` with the example saved as case.json. Use `rank_decode.install()` in Engine portfolios to ask if a fit exists. Run `python test_decode.py` for 60 retrievals across twenty parameter choices, two indefinite examples with paired pivots, a rejection and an Engine portfolio check.
