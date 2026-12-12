# Simultaneous determinants in tensor isomorphism

**Status.** Informal proofs over a fixed finite field $k=\mathbb F_q$. The unrestricted reduction in [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135) remains open.

Write $A:V\to\operatorname{Hom}_k(X,Y)$ and $hA(v)=B(fv)g$. Call $V$ the label space because its coordinates index a list of matrices. We ask which triples $(\det f,\det g,\det h)$ occur **on the same transporter**. The all-one triple decides special-linear equivalence. Choosing a dual instead of a primal mode inverts that determinant and does not change the all-one test.

## Main results

| Input condition | Conclusion |
|---|---|
| The allowed $f$ form a fixed translate of the unit group of a supplied commutative algebra. | [Polynomial-time determinant decision](Radical.md), including arbitrary products of extension fields and arbitrary nilpotent radicals. |
| In given bases $f$ ranges over a specified subgroup of upper triangular matrices up to a fixed translate. | [Polynomial-time transport and determinants](Triangular.md), including a matched pair of complete rational flags. |
| Repeated indecomposable summands intrinsically supply appropriate subspaces or flags. | [Raw tensor families](Application.md) allowing additional arbitrary matrix tuples. The algorithms keep the determinants of the whole tensor. |
| A balanced cube is a restriction of one field trace as specified in [Rigid.md](Rigid.md). | Deterministic polynomial-time recognition, all determinant triples and a witness for each. Strongly rigid examples have minimum contraction rank at least $\lfloor n/10\rfloor+1$ over the algebraic closure. |
| The modes admit movable blocks linked by suitable graphs or exact sequences. | [One ordinary TI comparison](Reduction.md), even with exponentially many allowed permutations in the examples. |

In the first two rows the other two maps are unrestricted apart from the tensor equation and the determinant request. These results also apply to a raw input when polynomially many constructible translates cover all its possible transporters. Having such a cover is a substantive hypothesis. Over a fixed field a polynomial-time decision procedure also gives a same-field many-one reduction on its class, by outputting a fixed yes or no pair.

## Why the label result is useful

A prescribed label transformation gives a module-isomorphism problem. Allowing even a **single unknown field multiplier** leaves a parameter with exponentially many possible values. Its feasible set can be a multiplicative coset, and choosing a representative may require extracting a root of large degree. The determinant calculation keeps that part of the solution symbolic. The explicit small-prime component controls permutations, additive corrections and the remaining determinants. The two calculations interact through the endomorphism algebra of the comparison already imposed.

The proof proceeds through the following steps.

1. [Split actions](Torus.md) reduce one simple bimodule at a time and explain the affine correction required when earlier comparisons have been imposed.
2. [Rational descent](Descent.md) converts a symbolic family to rational representatives without choosing its parameter. Its last section gives an intermediate Turing reduction, including a stabilizer chain for unordered line data.
3. [The cyclic algorithm](Smooth.md) removes the oracle in a single extension field. A scalar pencil either has only polynomially many candidate scalings or admits every scaling.
4. [The vertex lemma](Vertex.md) bounds the index of a subgroup acting, after inner corrections, by field scalars on the current simple quotient. This bound is independent of the number of field factors.
5. [The many-field proof](Arbitrary.md) combines the preceding results. It invokes the cyclic algorithm on one local field at a time. It never constructs a common splitting field of all the labels.
6. [The radical extension](Radical.md) handles the characteristic-primary subgroup by reducing the remaining translations to a matrix eigenvalue test.

The [triangular proof](Triangular.md) uses a separate recursion on permuted simple components and [subgroup calculations](Subgroups.md). The [trace construction](Rigid.md) and [graph construction](Reduction.md) are independent of the main label algorithm.

## Scope of the reduction

The easy direction from ordinary TI to special-linear TI follows by adding one unused coordinate to each mode. Each map extends with an inverse determinant on that coordinate. In the reverse direction an isomorphism of padded tensors induces isomorphisms on the quotients by the contraction kernels. These recover the concise tensors, and the original kernels have equal dimensions and may be matched freely.

For the hard direction, a general cube with scalar stabilizer still has an unknown transporter to a second presentation. A small stabilizer alone supplies neither an alignment of field factors nor a matched flag. In particular the trace examples show that large ranks and scalar stabilizers can occur in a solvable class, but the trace presentation is an additional condition. The results here do not supply an unrestricted choice of label coordinates.
