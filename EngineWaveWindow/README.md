# How long must one wave sensor listen?

Take a rational metric graph with rational self-adjoint endpoint conditions as in [EngineSpectra](../EngineSpectra/README.md). A single rational combination of values and oriented derivatives at rational sites is recorded for time $T$. In addition we can buy finitely many complex scalar readings of the initial modal amplitudes.

Consider finite complex superpositions of both signs of the **positive** wave frequencies. The requirement is a lower observation bound with some finite polynomial loss in frequency, uniform over all finite superpositions. The [theorem and proof](Proof.md) classify this requirement, including the critical time and its exact deficiency in scalar readings.

Let $L$ be total length, $n$ the number of edges, $r$ the rank of the derivative block in the boundary conditions, and $h$ the number of nonpositive Laplacian eigenvalues counted with multiplicity. First test whether the sensor is injective on every positive eigenspace. In particular they must all be simple.

| Situation | Minimum additional complex scalars |
| --- | --- |
| Sensor fails on any positive mode | No finite number |
| Sensor passes and $T<2L$ | No finite number |
| Sensor passes and $T=2L$ | $\max(0,r-n-2h)$ |
| Sensor passes and $T>2L$ | Zero |

The lower bound allows arbitrary linear scalar readings. When the minimum is finite, reading that many distinct signed mode coefficients suffices. Time and the readings concern the mathematical observation inequality. This is not a uniform-energy observability claim or a numerical reconstruction routine.

## Arbitrarily large deficits at the critical time

Use $n$ disjoint unit intervals. On the two ends of interval $j$ impose outward derivative plus $j$ times the value equal to zero, for $j=1,\dots,n$. Observe the sum of left endpoint values. Each positive eigenvalue is simple and the sensor sees it. Indeed a nonzero solution cannot have zero left value by the boundary condition. At positive wave number $k$ the equation is
$$(j^2-k^2)\sin k+2jk\cos k=0.$$
A common root for distinct positive $i,j$ would imply $(i-j)(ij+k^2)\sin k=0$, which is impossible by the original equations. The energy form is strictly positive, so $h=0$ and $r=2n$. Exactly $n$ extra scalars are needed at time $2n$, though any longer window needs none.

```json
{"kind":"wave_window","graph":{"lengths":[1,1],"boundary":[[1,1,0,0,0,0,0,0],[0,0,1,1,0,0,0,0],[0,0,0,0,2,1,0,0],[0,0,0,0,0,0,2,1]]},"probe":[[0,0,1,0],[1,0,1,0]],"time":4,"fees":[5,3,7,1],"budget":8}
```

The example needs two slots. The cheapest pair costs four.

## Running the decision procedure

The [listings](Source.md) require [metric_sensors.py and its dependencies](../EngineModeSensors/README.md). Put the files together, save the example as case.json and run `python wave_window.py < case.json`. Run `python test_wave.py` for checks on one to three intervals, a circle, mixed endpoint conditions, inertia and an Engine portfolio.

Boundary columns on an edge are $f(0),-f'(0),f(L),f'(L)$. Each term $[i,x,v,d]$ of the probe contributes $v f_i(x)+d f_i'(x)$ with a zero-based edge index. Time and positions are rational. Use integers or fraction strings. Fees and budget are nonnegative integers. Each slot can be assigned to any one signed coefficient. A null minimum slot count means that finitely many readings cannot suffice. The Boolean answer includes availability and total price. Call `wave_window.install()` to register the atom with the Engine.

The proof is mathematical. The code uses the [positive-mode sensor criterion](../EngineModeSensors/Proof.md) and a rational symmetric inertia computation. It avoids locating individual transcendental frequencies. Symbolic matrix operations can become expensive. For related wave control questions on metric graphs see Avdonin, [Control, Observation and Identification Problems for the Wave Equation on Metric Graphs](https://doi.org/10.1016/j.ifacol.2019.08.010).
