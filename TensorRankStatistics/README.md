# Tensor transport by rank statistics and matrix actions

Two ways of finding determinant witnesses by ordinary three-tensor isomorphism decision. The first assumes a form for the input tensor and the second assumes a property of one projected stabilizer. None of the hidden decompositions or bases is given.

## A diagonal sum with errors in all three positions

[Lower tails of contraction ranks](RankTail.md) gives a randomized Turing reduction with one-sided error for prescribed determinants. Over fixed finite fields it has polynomial overhead for a sum of independent triples with logarithmic dimension deficits and an arbitrary additive error of logarithmic slice rank. The algorithm also produces a transporter and generators of the full automorphism group with high probability.

The proof works in every quotient of a mode. A low-rank event correlates with at least one linear frequency on a hidden subspace. Searching for the corresponding ambient frequencies gives a short list that includes every possible image of the chosen vector. [Exact finite checks](TailChecks.md) test the Fourier identities involved.

## An unknown matrix structure

The following deterministic algorithms use only ordinary decision queries and return a witness for every attainable determinant triple.

* [Matrix coordinates](MatrixStructure.md) treats an action containing the full left special linear group and contained in the two-sided general linear action.
* [Linear dependence in the exponent](MatrixLinear.md) improves the overhead to $q^{O(b)}\operatorname{poly}(L)$ for width $b$, field size $q$ and input bit length $L$.
* [Matrix quotients](MatrixQuotient.md) allows a hidden invariant kernel.
* [Matrix sections](MatrixSection.md) allows an unknown invariant flag, with total outer dimension $d$, and takes $q^{O(b+d)}\operatorname{poly}(L)$ when the section has $m>3b+d$ rows.

The general containment in [Question 1.9 of Chen et al.](https://arxiv.org/pdf/2306.03135#page=10) remains open.
