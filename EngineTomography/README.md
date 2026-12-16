# Fault-tolerant intensity tomography

Choose scalar readings $z^*Xz$ to distinguish every real symmetric or complex Hermitian positive semidefinite matrix $X$ of rank at most $k$ in dimension $n\ge2$. The trace is either unrestricted or known to be one. Rank one with unrestricted trace includes recovery of vectors up to global phase.

* **Given a finite menu**, the Engine finds the exact cheapest fixed purchase tolerating $a$ arbitrary corruptions and $b$ marked erasures. There is no dimension restriction. The decision uses sign charts on the projective measurement kernel.
* **With freedom to design the vectors**, for $n\le 2k+1$ the code constructs optimal integer or Gaussian integer intensity rows. Write $N=n(n+1)/2$ over the reals and $N=n^2$ over the complex numbers. Let $\tau=1$ if the trace is known and zero otherwise. The exact minimum number of readings is
$$
N-\tau-\mathbf1_{k\le n-2}+2a+b.
$$

The [proof](Proof.md) also establishes uniform stability of the design under additional bounded noise. These are ideal scalar readings. Counting samples from a statistical experiment and reconstructing a noisy state are outside this design problem.

## Example

For a real three-dimensional rank-one state with trace one, six intensity readings suffice and are necessary against one arbitrary corruption. The program returns an integer design.

```json
{"kind":"intensity_tomography","n":3,"rank":1,"complex":false,"trace":true,"errors":1,"erasures":0,"budget":6}
```

To price an existing menu, append fields `vectors` and `costs`. Each vector has n pairs of real and imaginary coordinates specified by integers or rational strings. Imaginary entries must vanish for the real model. Each price is a strictly positive integer. Indices are zero based. In synthesis each row has unit price. The budget and fault counts are nonnegative integers. A true answer means the optimum fits the budget. The algorithm can be expensive in menu size, nullity and dimension.

Put [the listings](Source.md) with [real_charts.py](../RealObservationCharts/RealCharts.md) and the [Engine](../EngineArithmetic/Source.md). Save the example as case.json and run `python tomography.py < case.json`. Use `tomography.install()` for Engine portfolios. Run `python test_tomography.py` for twenty design cases, survivor checks, an obstruction at irrational projective slopes, a three-dimensional kernel avoiding the obstruction cone and a priced menu with corruption.
