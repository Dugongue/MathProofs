# A prescribed real mixer with three distinct loss regimes

Choose four algebraic lengths of rational rank three with each triple independent. Record two fixed combinations of left derivative traces of Dirichlet strings for at least twice the total length. The rows are
$$
(1,0,1,1),\qquad (0,1,1,-1/b),\qquad b>0.
$$
Take any nonzero rational length relation $(a_j)$ and put $c_j=a_j\ell_j$. The [proof](Proof.md) determines the exact infimum order $s$ in the [weighted packet convention](../EngineStringCodes/Proof.md) for this prescribed mixer. It uses
$$
\Delta=(c_1+c_3+b(c_2+c_3))^2-4bc_1c_2.
$$

| Discriminant | Infimum order |
| --- | --- |
| Negative | $-1/2$ |
| Positive | $-1/3$ |
| Zero | $-1/5$ |

Every strictly larger order works. The endpoint is left open. The double real root gives the largest loss. The calculation uses a quadratic matrix estimate, multiplicative approximation after changing algebraic coordinates and unequal widths in a pigeonhole argument.

## Example

Let $u=1+\sqrt[3]2$. Take the lengths $1,u^2,(u-1)^2/2,(u+1)^2/2$. Choosing $b=1/2,1,2$ gives the negative, zero and positive cases respectively.

```json
{"kind":"pencil_transition","basis":{"coefficients":[2,0,0],"prime":2},"lengths":[[1,0,0],[1,2,1],[0,0,"1/2"],[2,2,"1/2"]],"b":1,"target":"-1/5"}
```

Use the [power-basis format](../EngineStringPencils/README.md). Enter b and the target as integers or rational strings. A true answer certifies every order strictly above the target. The returned remainder represents the discriminant for the computed relation in ascending powers.

Place [the code](Source.md) with [oriented.py](../EngineOrientedStrings/Source.md), [string_ranks.py](../EngineStringRanks/Source.md), [generic_strings.py](../EngineGenericStrings/Source.md), [string_pencil.py](../EngineStringPencils/Source.md), [string_ports.py](../EngineStringPorts/Source.md) and the [Engine](../EngineArithmetic/Source.md). Save the example as case.json and run `python transition.py < case.json`. Call `transition.install()` for portfolio use. Run `python test_transition.py` to check the three regimes over three fields and replay a portfolio.
