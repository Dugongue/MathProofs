# Phase retrieval frames for a bank of strings

How many weighted derivatives can be omitted while retaining sharp observability? Let $m$ be the number of Dirichlet strings and $r\ge2$ the number of missing dimensions. Set $q=m-r$. For **every $m\ge4r-4$** we construct a Gaussian integer matrix mixing the left derivative traces into $q$ complex channels. The same design works for all positive lengths at all attainable polynomial orders, for observation time at least twice the total length. Use $q+2a+b$ reports if $a$ can be arbitrarily changed and $b$ visibly erased at each time, including changing fault sets.

The [proof](Proof.md) characterizes a uniform matrix pencil estimate by complex phase retrieval and independence of every $r$ frame rows. A two-line polynomial evaluation frame gives the construction. For real lengths the resulting exact arithmetic criterion even decides the endpoint in terms of simultaneous approximation. The criterion quantifies over all positive integers. We implement a finite procedure for algebraic lengths to compute the infimum and a sufficient endpoint certificate.

In the [weighted coefficient convention](../EngineStringCodes/Proof.md), let $\rho$ be the least rational rank of $q+1$ lengths. For algebraic lengths the optimum over all fixed complex report matrices is
$$
s_*=\frac1{\rho-1}-1,
$$
with impossibility of finite order at $\rho=1$. Every larger order works. Equality holds, in particular, if all lengths lie in a number field of degree $\rho$. These conclusions also apply whenever $m\ge2r$ and one supplies a frame satisfying the two conditions. The executable synthesizer uses the stated $4r-4$ range.

## Example and interface

Take eight lengths $\ell_j=\sum_{k=0}^5 j^k 2^{k/6}$ for $j=0,\ldots,7$. Every six have rank six by Vandermonde, and they lie in a field of degree six. Five noiseless channels attain $s_*=-4/5$ exactly. Eight reports suffice with one moving corruption and one moving erasure.

```python
from phase_frame import solve
p = dict(kind="phase_frame",basis=dict(coefficients=[2,0,0,0,0,0],prime=2),
         lengths=[[j**k for k in range(6)] for j in range(8)],missing=3,
         errors=1,erasures=1,fees=list(range(8)),budget=28)
print(solve(p))
```

Use the [basis, prices and matrix formats](../EngineStringPencils/README.md) and add the integer missing count. Each slot can carry any one assigned row and indices are zero based. The Boolean answer checks possibility and the fee budget at the indicated report count. The code enumerates all subsets of the specified size to obtain the rank minimum. A false certified_endpoint value leaves equality open.

Extract [the source](Source.md) alongside [string_pencil.py](../EngineStringPencils/Source.md), [string_ports.py](../EngineStringPorts/Source.md) and [the Engine](../EngineArithmetic/Source.md). Run `python phase_frame.py < case.json` or call `phase_frame.install()` to use Engine portfolios. Run `python test_frame.py` for exact comparisons of 284 pencils, kernel identities, survivor ranks, endpoint examples and portfolio checks. The proofs are mathematical. The finite tests check the implementation.
