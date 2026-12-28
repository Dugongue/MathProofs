# Symmetric scalar-centroid cubes and simple algebras

## Decision results

* [Binary canonical bases](BinaryBases.md) proves a deterministic polynomial-time test with exponentially small failure on uniform symmetric arrays over the binary field. On acceptance it gives a canonical basis, comparison against arbitrary ordinary targets and witness recovery. The repeated-input matrix may be singular.
* [Growing fields of characteristic two](GrowingFields.md) gives a different matrix construction with a polynomial zero bound on failure, effective asymptotically when the field size divided by the square of the dimension tends to infinity. It requires an invertible repeated-input matrix.
* [Intrinsic small subspaces](SmallSubspaces.md) gives a polynomial comparison class over every finite field with a free symmetric block occupying an arbitrarily large fraction of the coefficient dimension. This is a structured family, with no uniform density guarantee.

The two probability statements concern symmetric arrays with one independent uniform entry for each unordered triple with repetition. They leave open worst-case comparison and do not imply an expected polynomial cost for an exhaustive fallback. In particular no uniform high-probability conclusion for every fixed extension of the binary field is asserted.

## Reduction

[Simple commutative algebras](SimpleAlgebras.md) embeds unrestricted ordered tensor equivalence into isomorphism of absolutely simple commutative unital nonassociative algebras carrying a unique invariant symmetric pairing up to scale. The symmetric trilinear encoding retains an intrinsic projective unit. This strengthens *Unrestricted comparison inside symmetric cubes with scalar pair adjoints*. It also explains why finding a distinguished invertible contraction alone would leave a substantial problem.

The algorithms do not cover the entire image of this reduction. Unrestricted ordinary tensor equivalence in polynomial time remains open. These are mathematical manuscripts for independent review, with no claim of priority.
