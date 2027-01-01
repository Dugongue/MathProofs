# Tensor isomorphism across fields and symmetric reductions

The results below concern ordinary orbit decisions and stabilizer orders. An ordinary tensor comparison allows independent general linear changes in the ordered slots. A special-linear comparison imposes determinant one on each change. A simultaneous comparison uses just one change in every slot. All proofs are informal.

## A reduction over every field

[Symmetric cubes and stabilizer counts](Symmetric.md) takes an arbitrary three-tensor of side $n$ to a symmetric concise cube of side $12n+33$ using entry copies and constants. The centroid consists only of scalars even over an algebraic closure. Ordinary input equivalence is exactly output equivalence under all four comparisons, including one simultaneous determinant-one substitution. The proof gives exact finite-field stabilizer factors and a one-evaluation reduction for unrestricted ordinary counts.

Unambiguous estimates with the specified **ratio** accuracy on three such cubes of the same size would put ordinary finite-field TI in $\mathrm{UP}\cap\mathrm{coUP}$. Their common absolute scale is irrelevant. The required unambiguous estimator remains an open hypothesis.

## Four directions

| Setting | Result |
| --- | --- |
| [Ordered computable fields](Zero.md) | One field with effective factorization has a sharp minimum-side threshold of three for ordinary undecidability and two for special-linear undecidability. One integer entry suffices in a symmetric three-cube. Full special-linear comparison of two-cubes has the degree of conic solubility. |
| [Extensions of a finite field](Spectra.md) | A pair with base-field entries is equivalent over an extension precisely when the extension contains one of a computable finite list of finite subfields. Every finite list can be realized. The construction includes a sharp size bound for prime-power alternatives in the étale algebra model. |
| [One infinite field with different encodings](Labels.md) | Canonical polynomial-time presentations of one separably closed field realize every $\Sigma^0_2$ preorder for decidable unrestricted GL and SL comparison. Fixed formats with all sides at least two already realize these preorders with one advice bit per input length. |
| [Ordinary bit inputs over fixed finite fields](Finite.md) | Explicit optimal-order bounded independence inside the isomorphism relation gives a lower bound of $n^{\lceil d/2\rceil}/(\log n)^C$ graph vertices for constant-depth polynomial-size Boolean reductions to GI, at each fixed order $d\ge3$. Both graphs may use both tensors. At order three the bound transfers to the symmetric construction. |

[Comparison degrees](Positive.md) connects the two characteristic regimes. Every $\Sigma^0_3$ preorder can be represented simultaneously under injective many-one and unrestricted Turing reductions, allowing even a change of characteristic and problem between the endpoints.

The undecidability results concern specifically constructed infinite fields. They do not settle the rational case. The shallow-circuit theorem leaves unrestricted polynomial-time reductions from finite-field TI to GI open. No general $\mathrm{UP}\cap\mathrm{coUP}$ containment or priority claim is made. See also the earlier [ordinary comparison results](../TensorFieldDegrees/README.md).
