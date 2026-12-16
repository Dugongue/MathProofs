# Fractional loss for real and complex string channels

For a bank of Dirichlet strings of positive algebraic lengths, how much Sobolev loss is forced by a fixed number of channels? The [proof](Proof.md) gives upper and lower bounds computable from rational ranks. It allows repeated or rationally proportional lengths, handles moving errors and erasures, and sometimes proves a strict difference between real and complex mixing.

Use the [weighted finite packet convention](../EngineStringCodes/Proof.md) and observe left endpoint derivatives for at least twice the sum of all lengths. Write $q$ for the report count after subtracting twice the arbitrary-error count and the marked erasure count. The quantity reported is the optimal infimum order $s$. Every order strictly above the upper bound works for almost every base mixer followed by Vandermonde encoding. Every order strictly below the lower bound fails for all fixed mixers in the indicated field. The endpoint is not decided.

## Exact cases

* If $q$ divides $m-1$, the bounds coincide for **all $m$ lengths**, over either field. They also coincide for every complex two-channel problem.
* For $2q$ strings with odd $q\ge3$ and total rational rank four, with every four independent, the complex infimum is $-3/5$. The usual cancellation of a common phase alone only gives $-2/3$ as a lower bound.
* For five strings of total rank four with every four independent, three channels give infimum $-3/5$ over the reals and $-2/3$ over the complex numbers. A complex report counts as one channel.

These results combine balanced colorings of frequency clusters, negative moments of determinants, arithmetic packing and a topological obstruction to nonsingular bilinear maps. They extend [the independent-length result](../EngineGenericStrings/README.md).

## Example

Take lengths $1+j\theta+j^2\theta^2+j^3\theta^3$ for $0\le j\le4$ and $\theta=\sqrt[4]2$. Vandermonde independence gives the third case above.

```json
{"kind":"string_ranks","basis":{"coefficients":[2,0,0,0],"prime":2},"lengths":[[1,0,0,0],[1,1,1,1],[1,2,4,8],[1,3,9,27],[1,4,16,64]],"channels":6,"errors":1,"erasures":1,"target":"-3/5","complex":false}
```

Use the [algebraic length formats](../EngineStringPencils/README.md). Counts are nonnegative integers, including the fault overhead in channels. The target order is an integer or rational string. A true answer certifies every order strictly above that target. An excluded target is impossible in this sense. If neither flag is true the bounds leave a gap. Indices are zero based. The rank search can be exponential for dependent lengths.

Put [the code](Source.md) with [generic_strings.py](../EngineGenericStrings/Source.md), [string_pencil.py](../EngineStringPencils/Source.md), [string_ports.py](../EngineStringPorts/Source.md) and the [Engine](../EngineArithmetic/Source.md). Run `python string_ranks.py < case.json` with the example saved as case.json or use `string_ranks.install()` in portfolios. Run `python test_string_ranks.py` for 1,022 quadratic comparisons, exhaustive small coloring checks, uniform rank families, the field separation and a portfolio replay.
