# Coded string observation with moving faults

Each positive algebraic length specifies a Dirichlet string. A channel is now **any fixed linear combination** of the left endpoint derivatives, with complex coefficients allowed. At each time up to $a$ channels may be changed arbitrarily and $b$ further channels erased with their locations known. The affected sets can vary measurably over time. Record for at least twice the total length of the strings.

For integer $K\ge1$ require a polynomial loss bound at every order $K-1+\varepsilon$ with $\varepsilon>0$. The [assignment theorem](../EngineStringPorts/Proof.md) treated disjoint groups of strings on separate channels. The minimum number among **all** fixed mixtures with the stated faults is exactly

$$2a+b+\max_{S\ne\varnothing}
\left\lceil\frac{|S|}{1+K(r(S)-1)}\right\rceil,$$

where $r(S)$ is the rational rank of those lengths. In particular arbitrary mixing does not save a channel at this integer specification. An optimal assignment followed by an integer Vandermonde code attains the bound.

At fractional loss specifications mixing can help. For $m\ge2$ strings of joint rank $r\ge2$, with $m-1+2a+b$ channels, the optimal **infimum** loss exponent is $1/(r-1)-1$. Differences with one reference string attain this infimum in the sense of every strict upper exponent. When $r=1$ no finite order works with that channel count. These results allow any finite number of supplementary linear scalar readings in the lower bounds.

## Example

Three strings have lengths $1,\sqrt2,\sqrt3$. Two independent differences give infimum order $-1/2$. A disjoint assignment to two channels must share a channel between at least two strings and therefore cannot have negative order. One moving corruption and one moving erasure require three extra reports to retain the two differences.

```json
{"kind":"string_code","basis":[1,2,3],"lengths":[[1,0,0],[0,1,0],[0,0,1]],"K":"one_relation","errors":1,"erasures":1,"fees":[4,1,2,3,1,1],"budget":8}
```

The cheapest five slots cost eight. The integer rows returned are $(-(1+j),1,j)$ for $j=0,\ldots,4$.

## Interface

Put [the listings](Source.md) with [string_ports.py](../EngineStringPorts/Source.md) and the [base Engine](../EngineArithmetic/Source.md). Run `python string_codes.py < case.json` and `python test_string_codes.py`. Call `string_codes.install()` to add the Boolean fee decision to Engine portfolios. The code returns an actual mixing matrix. Each slot can carry any one row.

Use the square-root basis format from [EngineStringPorts](../EngineStringPorts/README.md). Use a positive integer K for the minimum-channel theorem, or the string one_relation for the fixed-count infimum theorem. Fees, faults and budget are nonnegative integers. In fixed-count mode possible refers to the existence of a finite loss order at that count. The Boolean answer also checks slot availability and budget.

The [proof](Proof.md) concerns the mathematical stability inequality. The program computes the design and prices, without estimating ineffective Diophantine constants or simulating continuous observations. Tests include 35 random rank formulas with all survivor matrices checked, the fractional example, rational collisions and a portfolio query.
