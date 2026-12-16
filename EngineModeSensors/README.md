# Universal sensing of positive graph modes

Consider a finite rational metric graph with rational self-adjoint endpoint conditions as in [EngineSpectra](../EngineSpectra/README.md). Fix a finite library of rational linear combinations of values and first derivatives at rational positions. Choose sensors **before** the wave number is known. The decoder receives the positive wave number $k$ and the readings, and must recover every solution of $-f''=k^2f$, including zero.

The [proof](Proof.md) and [program](Source.md) give three results.

1. A fixed sensor menu that ever fails at positive energy fails with positive density in wave number. This remains true with up to $a$ arbitrary corruptions and $b$ known erasures on separate channels. The exact leading coefficient of the failure count is computable.
2. If the whole library separates every positive mode without errors, exactly $\mu+2a+b$ rational linear combinations suffice and are necessary with these faults, where $\mu$ is the maximum positive multiplicity. The construction searches a finite, explicitly bounded integer grid. It works at every positive wave number simultaneously.
3. Successful menus admit an inverse bound growing at most polynomially in $k$, including for the surviving measurements under faults.

The pricing routine also finds a cheapest robust **subset** when arbitrary recombination is unavailable. These statements are proved mathematically and tested with exact arithmetic.

## Example

For a Dirichlet interval of length one, a midpoint value costs two, a midpoint derivative three and the left derivative six. Buy the two midpoint measurements for five. The value alone loses the even modes, the derivative alone loses the odd ones. The two together work everywhere.

```json
{"graph":{"lengths":[1],"boundary":[[1,0,0,0],[0,0,1,0]]},"probes":[[[0,"1/2",1,0]],[[0,"1/2",0,1]],[[0,0,0,1]]],"costs":[2,3,6],"errors":0,"erasures":0,"budget":5}
```

No finite collection of value-only sensors at rational positions suffices on this interval, since a common multiple of the position denominators gives modes vanishing at every sensor. Even a library with no single universally successful channel may be compressed. The sum of the midpoint value and derivative is nonzero on every nonzero Dirichlet mode. Three separately reported copies therefore correct one arbitrary error.

## Interface

Run `python metric_sensors.py < case.json` with the example saved as case.json. Run `python test_sensors.py` for checks. Put [the two listings](Source.md) with [spectra.py](../EngineSpectra/Source.md), [phase.py](../EnginePhase/Source.md), [bivariate.py and expsigns.py](../EngineExponential/Source.md), [real_charts.py](../RealObservationCharts/RealCharts.md), [markov.py](../EngineMarkov/Source.md) and [the Engine](../EngineArithmetic/Source.md).

Boundary columns for each edge are $f(0),-f'(0),f(L),f'(L)$. Each probe is a sum of terms $[i,x,v,d]$ meaning $v f_i(x)+d f'_i(x)$ on the zero-based edge $i$ in its given orientation. All rational inputs are integers or fraction strings. Costs are positive integers. The budget and fault counts are nonnegative integers.

The full failure density output $q$ means $qK/(2\pi)+O(1)$ distinct failing wave numbers through $K$. For a subset of indices $S$, call `Analyzer(graph,probes).defects(tuple(S),2*a+b)` with distinct, valid indices. For arbitrary combinations, `Analyzer(graph,probes).synthesize(2*a+b)` returns the integer mixing matrix or None when the library cannot separate every mode. A channel is one reported linear combination. This second count does not charge separately for library evaluations used inside a channel. The program designs sensors. The proof describes decoding by linear equation solving at a supplied frequency.

The tests cover rational-site failure densities, minimum prices, Robin conditions, a double eigenspace on the circle and independent checking of the synthesized mixtures after expanding them to physical sensors. The algorithms may require exponentially many subsets, and the finite mixing grid can be large.
