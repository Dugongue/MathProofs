# Determinant tests on prime-sided tensor cubes

Write $T'(g_1x,g_2y,g_3z)=T(x,y,z)$ over an explicitly presented finite field $k=\mathbb F_q$, and let $Z=\prod_i\det g_i$. On a cube of side $n$ with $\gcd(n,q-1)=1$, existence with $Z=1$ is equivalent to existence with every determinant one. Indeed take the unique $n$-th roots of the inverse determinants and multiply the three slot maps by those roots. Their product is one.

The [reduction to prime sides](../TensorDeterminantsOnCubes/Products.md) isolates the product test for the general finite-field question in fixed characteristic. Here we eliminate that test for several families. The general reduction in [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/pdf/2306.03135#page=10) remains open. These are informal mathematical proofs.

## Reductions to one ordinary tensor comparison

All the reductions in this section are deterministic, polynomial in bit length, and preserve the finite field. In pencil notation $hA(v)=B(fv)g$ the third trilinear slot is dual, so $Z=\det f\det g/\det h$.

| Result | Sufficient input structure | Conclusion |
|---|---|---|
| [Polynomial functions](Flags.md) | A bounded-dimensional slice space with bounded ordered endomorphism algebra, or the growing spaces of Section 6 | Impose the three determinants jointly |
| [Successive quotients](Layers.md) | The image of the ordered algebra on each selected layer is bounded, possibly using different small slice spaces | Impose the three determinants even with unbounded radical dimension and depth |
| [Moving slices](Moving.md) | Short polynomial parametrizations, including unordered collections of small subspaces and Veronese points | The useful tuple need not be invariant or even defined over the input field |
| [Unmarked examples](Family.md) | Explicit families at every side at least $192$, with arbitrary independent basis changes | Singular contractions in all slots, scalar pair adjoints, growing ordered algebra and simultaneous determinant tests |
| [Alternating restrictions](Recovery.md) | A formally nonvanishing Pfaffian on the specified parameter and quotient spaces | Impose the product, including examples with only singular contractions |
| [Perpendicular filtration](Descent.md) | Hidden symmetric presentations in characteristic two with the stated bounds on active block multiplicities | Impose the product with unrestricted multiplicities at all inactive lengths, including graph-isomorphism reductions with linear corank |

The subspaces in the first three results must be intrinsically obtainable, explicitly marked, or replaced by the invariant families specified in the individual proofs. The unmarked construction proves the hypotheses for its own families. It does not identify every cube with one of those families. The many-parameter identity test in [Recovery, Section 3](Recovery.md) uses [Matoya, Theorem 1.1(i)](https://hexagonmath.org/pdf/2612.13433v2) as a preprint input. The bounded-parameter tests and the explicit examples there do not require that result.

## Parallel search and counting

[Solvable group transport](Groups.md) handles vectors and subspaces in auxiliary representations of solvable permutation groups without a numerical bound on the group exponent. Time is polynomial in the bit length and the characteristic. [Parallel recovery](Batch.md) combines this with [Kaled, Proposition 2](https://hexagonmath.org/pdf/2612.12758v1#page=1) as a preprint input. It obtains search and counting by one nonadaptive batch of ordinary decisions for permutation equivalence of linear codes and for the stated tensor families with vector or operator sets. These conclusions allow polynomially many queries and polynomial processing of the answers.

The reductions distinguish actual comparisons from auxiliary linear solutions throughout. An auxiliary solution can expose a determinant on one quotient without extending to a full comparison. The original tensor equations remain in the ordinary comparison, so all determinant constraints are imposed on one actual witness.
