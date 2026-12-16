# Generic real observation at every channel count

Take $m$ Dirichlet strings of positive algebraic lengths that are linearly independent over the rationals. Observe $q$ fixed real linear mixtures of their left derivative traces, $1\le q<m$, for at least twice the total length. In the [weighted coefficient convention](../EngineStringCodes/Proof.md) the optimal infimum order is
$$
s_*=\frac1q-1.
$$
**Almost every real matrix attains this infimum** in the sense that every strictly larger order works for the same matrix. The lower bound applies even to arbitrary fixed complex matrices with finitely many extra scalar linear readings. Add $2a+b$ Vandermonde reports for $a$ moving arbitrary changes and $b$ moving marked erasures.

The [proof](Proof.md) uses the volume of a projected block of a polynomial matrix, multiplicative Diophantine recurrence and a Fourier test of degree $m-1$. It also gives bounds for dependent lengths and a sufficient arithmetic condition beyond algebraic inputs. Endpoint attainment is left open here.

## Examples

For twelve strings of lengths $2^{j/12}$ with $0\le j<12$, three real channels attain infimum $-2/3$. Every partition into three scalar sums has infimum at least zero. With one moving error and one moving erasure, six reports suffice.

```python
from generic_strings import solve
p = dict(kind="generic_strings",basis=dict(coefficients=[2]+[0]*11,prime=2),
         lengths=[[int(i==j) for j in range(12)] for i in range(12)],
         channels=6,errors=1,erasures=1,target="-2/3")
print(solve(p))
```

For seven lengths $1+j\theta+j^2\theta^2$, $0\le j<7$, $\theta=\sqrt[3]2$, three channels have infimum zero because the full set has density three and six is divisible by three.

## Interpretation and use

Use the [algebraic length formats](../EngineStringPencils/README.md). Channel count includes the fault overhead. Counts are nonnegative integers and the target order is an integer or fraction string. A true answer certifies all orders strictly above the target by a partition into the indicated types of blocks. The lower bound applies to every fixed mixer. An excluded target is impossible. When the bounds differ, a false answer without exclusion is inconclusive about arbitrary mixers. Blocks have zero-based indices. A generic block denotes a full-measure family. The partition search is exponential in the dependent case.

For finite rational offsets use `offset_guard.py` with a positive channel count and a list of cases. Each case gives a zero-based target, distinct offsets with zero at the target, and a positive threshold. Use rational strings or integers. The sum of the bounds in (1) of the proof must be below one. The procedure supplies a rational mixer and isolating row polynomials in ascending degree for these finite arrays.

```json
{"channels":2,"cases":[[0,[0,"1/2","1/3"],"1/100"],[1,["-1/2",0,"-1/6"],"1/100"]]}
```

Put [the listings](Source.md) with [string_pencil.py](../EngineStringPencils/Source.md), [string_ports.py](../EngineStringPorts/Source.md) and [the Engine](../EngineArithmetic/Source.md). Run `python generic_strings.py < case.json` for the order bounds or `python offset_guard.py < offsets.json` for the finite list. Use `generic_strings.install()` for Engine portfolios. Run `python test_generic.py` for exact finite polynomial isolation checks, 375 quadratic comparisons, independent and dependent rank tests and portfolio replay.
