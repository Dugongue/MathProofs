# Random mixed discriminants and their evaluation

These research drafts address one ingredient in intrinsic tensor comparison. In characteristic two the mixed discriminant $D$ of the slices of a three-tensor transforms by the product of the three determinants. Its gradient transforms as a dual tensor times the same product.

* [Full gradient ranks](Gradient.md) proves that for a uniform tensor over every fixed finite field of characteristic two the gradient has all three flattenings of full row rank except with probability $O_q(q^{-n})$, even conditioning on $D=0$. All its nonzero slices have rank above $n/4$ except with probability $O_q(q^{-n/2})$.
* [Determinant probes](Probes.md) proves lower bounds for extracting the binary mixed discriminant from evaluations and low-order derivatives. It treats adaptive binary probes and fixed linear formulas over arbitrary extensions separately.
* [Explicit slices in a stream](Streaming.md) proves a multipass memory bound by embedding an inner product over an arbitrary finite field. In characteristic two it proves a one-pass lower bound of order $n^3\log q$ bits even on a uniform tensor.

The two lower bounds concern restricted ways of computing $D$. Both allow the possibility of faster algorithms with polynomial random-access memory. Full gradient rank by itself does not imply a distinguished point or a nonscalar intrinsic endomorphism.
