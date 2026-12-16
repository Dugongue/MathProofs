# Two missing complex channels for algebraic strings

There are $m\ge4$ Dirichlet strings of positive algebraic lengths. Observe fixed complex linear combinations of their left endpoint derivative traces, for at least twice the total length. The number of reports is $m-2+2a+b$ when $a$ are subject to arbitrary change and $b$ to known erasure, with affected sets allowed to move over time.

Let $r_*$ be the **minimum rational rank after deleting any one length**. If $r_*=1$ no finite polynomial loss works. Otherwise the optimal infimum loss exponent over all fixed complex mixtures is
$$\frac1{r_*-1}-1.$$

This extends the [single missing dimension calculation](../EngineStringCodes/README.md). The proof uses a complex matrix with a two-dimensional kernel chosen from points on a parabola. A pair of rows linear in frequency then controls a whole cluster of nearby oscillations. The construction uses Gaussian integer coefficients. A complex report counts as one channel. The argument does not establish the same optimum for a prescribed number of real reports.

Every strictly larger exponent is guaranteed. We prove attainment of the exact endpoint when the lengths lie in a number field of degree $r_*$. The [proof](Proof.md) is mathematical and includes the lower bound for arbitrary fixed linear mixtures. The [code](Source.md) synthesizes the matrix and selects the cheapest available report slots.

## Example

Use lengths $1,\theta,\theta^2,1+\theta+\theta^2$ for $\theta=\sqrt[3]2$. Every triple has rank three. Two noiseless complex channels attain exponent $-1/2$ exactly. Four suffice with one arbitrary moving corruption. No partition into two ordinary groups has a negative infimum since some pair must share a group.

```json
{"kind":"two_relations","basis":{"coefficients":[2,0,0],"prime":2},"lengths":[[1,0,0],[0,1,0],[0,0,1],[1,1,1]],"errors":1,"erasures":0,"fees":[2,1,2,3,7],"budget":8}
```

A second example takes the four basis vectors of $\mathbb Q(\sqrt[4]2)$ and their sum. With five strings and three noiseless reports the endpoint is $-2/3$.

## Interface

Extract [the listings](Source.md) alongside [string_ports.py](../EngineStringPorts/Source.md) and [the Engine](../EngineArithmetic/Source.md). Save the example as case.json and run `python string_pencil.py < case.json`. Run `python test_pencil.py` for 1,053 exact pencil rank comparisons and checks on the examples, channel survivors and portfolio behavior. Call `string_pencil.install()` to expose the fee check in Engine portfolios.

Use either the [square-root basis](../EngineStringPorts/README.md) or an object with coefficients $[c_0,\ldots,c_{r-1}]$ and a prime. In the latter case the basis consists of $1,\theta,\ldots,\theta^{r-1}$ where $\theta$ is the unique positive root of
$$x^r=\sum_{j=0}^{r-1}c_j x^j.$$
The $c_j$ are nonnegative integers, $c_0>0$, and the prime divides them all but its square does not divide $c_0$. Uniqueness follows by dividing by $x^r$ and strict monotonicity. Eisenstein's criterion gives degree $r$. In both formats each length is a nonzero row of nonnegative rational coordinates. Use integers and fraction strings.

Each mixing coefficient is a pair of real and imaginary integers. Errors, erasures, fees and budget are nonnegative integers. Each slot can report one assigned row. The Boolean answer states feasibility and affordability at the specified report count. A false certified_endpoint field means only that the stated power-basis certificate did not apply. The infimum formula remains exact.
