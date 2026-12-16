# The sign of a length relation changes the optimal real loss

Four Dirichlet strings, two fixed real mixtures of left endpoint derivative traces. Record for at least twice the total length. For positive algebraic lengths the [proof](Proof.md) determines the optimal infimum order $s$ in the [weighted coefficient convention](../EngineStringCodes/Proof.md) in every case.

| Length data | Infimum |
| --- | --- |
| Three proportional | No finite order |
| Some triple of rational rank two and none of rank one | $0$ |
| Rational rank four | $-1/2$ |
| Rank three, every triple independent, relation with two signs of each kind | $-1/2$ |
| Rank three, every triple independent, relation with three signs of one kind | $-1/3$ |

In the last two cases the rank of **every subset** is the same across both cases. The sign pattern of the unique rational dependence supplies additional information. For the two-against-two relation the program synthesizes an integer matrix. It attains the endpoint if the lengths lie in a cubic number field. The general conclusions concern the infimum, with every strictly larger order attainable.

## Example

Write $\theta=\sqrt[3]2$. The lengths $1+j\theta+j^2\theta^2$ for $0\le j\le3$ have a balanced relation. The returned rows $(1,1,0,1)$ and $(0,1,1,-1)$ work at $s=-1/2$.

```json
{"kind":"oriented_strings","basis":{"coefficients":[2,0,0],"prime":2},"lengths":[[1,0,0],[1,1,1],[1,2,4],[1,3,9]],"target":"-1/2"}
```

Change the lengths to $1,\theta,\theta^2,1+\theta+\theta^2$. Every triple is still independent, but every real mixer fails at orders below $-1/3$. In contrast, the [complex result](../EngineStringPencils/README.md) attains $-1/2$ in both examples using two complex reports.

## Interface

Use the [algebraic length formats](../EngineStringPencils/README.md). The target is an integer or fraction string. A true answer certifies every order strictly above the target. A returned matrix uses the original column order. For larger even lists the program gives half as many real channels as strings. It tests balanced partitions in the uniform rank-three case and otherwise uses the [general bounds](../EngineStringRanks/README.md). A false answer with unequal bounds may leave the requested order open.

Use [the listings](Source.md) with [string_ranks.py](../EngineStringRanks/Source.md), [generic_strings.py](../EngineGenericStrings/Source.md), [string_pencil.py](../EngineStringPencils/Source.md), [string_ports.py](../EngineStringPorts/Source.md) and the [Engine](../EngineArithmetic/Source.md). Run `python oriented.py < case.json` with the example saved as case.json. Call `oriented.install()` for portfolio use. Run `python test_oriented.py` for 210 quadruples, explicit rows, block covers, field formats and a portfolio check.
