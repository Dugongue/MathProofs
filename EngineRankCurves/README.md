# Rank-one measurements at the complexified rank bound

For $2k\le n$ construct integer or Gaussian integer intensity probes $z$ for unknown positive semidefinite matrices of rank at most $k$. Each scalar reading is $z^*Xz$. With $a$ arbitrary corruptions, $b$ marked erasures and $\tau=1$ for a protected unit trace or zero for unknown trace, the construction uses

| Probe type | Number of scalar reports |
| --- | --- |
| Real, symmetric problem | $k(2n-2k+1)-\tau+2a+b$ |
| Complex, Hermitian problem | $4k(n-k)-\tau+2a+b$ |

These counts are optimal for a **stronger requirement**. After every deletion of $2a+b$ probes, the complex linear extension of the surviving map, including any protected trace, must have no nonzero matrix of rank at most $2k$ in its kernel. For real probes this concerns complex symmetric matrices. For complex probes it concerns arbitrary complex matrices. The guarantee implies stable intensity tomography. Smaller designs for the positive semidefinite problem alone are not excluded. See [the ordinary state criterion](../EngineTomography/README.md).

The [proof](Proof.md) uses a one-parameter curve whose quadratic products span exactly the target dimension. A first anti-diagonal argument proves rank exclusion. Integer parameters then avoid all bad survivor sets, and a weighted change of coordinates saves a report when the trace is known. The code checks the interpolation and independence conditions by exact arithmetic.

## Example and usage

A rank-two Hermitian problem in dimension five with known trace and one erasure needs 24 reported scalars under this criterion.

```json
{"kind":"rank_curve","n":5,"rank":2,"complex":true,"trace":true,"errors":0,"erasures":1,"budget":24}
```

Use $1\le k\le n/2$ with integral dimension, rank, fault counts and unit-price budget. The answer reports whether the minimum fits the budget. Each generated vector entry is a pair of integers representing its real and imaginary parts. These vectors also fit the [finite menu interface](../EngineTomography/README.md).

Extract [the code](Source.md) with [tomography.py](../EngineTomography/Source.md), [real_charts.py](../RealObservationCharts/RealCharts.md) and [the Engine](../EngineArithmetic/Source.md). Run `python rank_curve.py < case.json` with the example saved as case.json. Call `rank_curve.install()` to enable Engine portfolios. Run `python test_curve.py` for twenty designs with 243 survivor checks, real masks up to rank six and portfolio tests. The finite searches can be combinatorial and coefficients may grow large.
