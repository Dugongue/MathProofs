# The exact frequency loss of a scalar wave sensor

For rational metric graphs and rational probes, [the time-window theorem](../EngineWaveWindow/README.md) decides whether some polynomial observation bound holds. Here we compute the **smallest exponent itself**. It is always an integer when finite. The bound holds at the endpoint exponent. It can even be negative for a derivative measurement.

For unit positive-energy modes indexed by signed wave number $\xi$, a packet has coefficients $a_\xi$ of finite support. The observation is the scalar wave trace and finitely many complex scalar readings. The exponent is the least real $s$ for which
$$\sum_\xi(1+|\xi|)^{-2s}|a_\xi|^2\le C\left(\int_{-T/2}^{T/2}|y(t)|^2dt+\sum_j|b_j|^2\right)$$
holds with $C$ independent of the packet. We use $T>2L$ without additional readings, or $T=2L$ with the minimum number of distinct signed coefficients read directly as in the earlier theorem. Here $L$ is total length. No finite number of additional linear readings can improve the computed exponent, even on a longer fixed interval.

The [proof](Proof.md) shows that frequency clustering and loss in the sensor response combine multiplicatively. A rational function trace over all algebraic phase branches determines the worst exponent without tracking the branches individually. The [program](Source.md) prices a choice of one probe from a finite catalogue. The proof is mathematical and the code uses exact rational and integer operations.

## Two orders on one interval

Take a unit interval with $f'(0)=f(0)$ and $f'(1)=-2f(1)$. The left endpoint value alone costs five. The endpoint difference costs one.

```json
{"graph":{"lengths":[1],"boundary":[[1,1,0,0],[0,0,2,1]]},"probes":[[[0,0,1,0]],[[0,0,1,0],[0,1,-1,0]]],"costs":[5,1],"order":1}
```

The two orders are zero and two. Requiring order at most one therefore costs five. The invariant $|f'|^2+k^2|f|^2$ gives $|f(1)/f(0)|^2=(k^2+1)/(k^2+4)$. The endpoint difference never vanishes, but loses two powers along modes with the same endpoint sign.

A different cause of loss arises when frequencies approach one another. Two unit intervals with distinct positive Robin constants and a probe summing left endpoint values give order one even though individual responses stay bounded away from zero. With Dirichlet endpoints a left derivative gives order minus one.

## Interface

Put [the listings](Source.md) next to [wave_window.py and its dependencies](../EngineWaveWindow/README.md). Use `python wave_power.py < case.json` for the example and `python test_power.py` for the checks. All formats follow [the sensor interface](../EngineModeSensors/README.md). Each probe is a sum of terms $[i,x,v,d]$ meaning $v f_i(x)+d f'_i(x)$ on the zero-based edge $i$. Costs are nonnegative integers and order is the maximum acceptable integer exponent.

A null order means this probe misses a positive mode, so no finite supplement works. Critical slots refers only to probes with finite order. The selected index is zero-based. Tests exercise blind sensors, positive and negative orders, clustering, endpoint cancellation and 80 direct comparisons of the rational trace calculation. Symbolic determinants may be large. Neither individual wave numbers nor numerical stability constants are returned.
