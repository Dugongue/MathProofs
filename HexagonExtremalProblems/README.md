# Alternating symmetry, tensor rank and planar graph tests

These are proposed mathematical proofs for independent review. The graph-order statements concern sufficiently large degrees throughout.

## Alternating quotients

[Odd-order kernels](OddKernels.md) gives exact candidate minima for graphs and binary structures. For a graph whose full automorphism group maps onto $A_n$ with odd-order kernel, put $B=\binom n{\lfloor n/2\rfloor}$ and $D=2^n-2n-2$. In residues $0,1,2,3$ modulo four the proposed minima are respectively $D,D,D+B,D+2B$. All four constructions have trivial kernel.

**Numerical comparison requiring review.** The first two cases give orders smaller by $n$ than the bound attributed to Liebeck in [Babai, §16](https://arxiv.org/pdf/2110.08492#page=33). The proof gives the explicit graphs and checks their automorphisms in Section 6. The original 1983 statement remains to be reconciled with this comparison. The leading asymptotic is the same under either numerical convention.

[Prescribed kernels](PrescribedKernel.md) identifies the exact condition on any fixed finite group $K$ for attaining the central binomial scale. It is the existence of a central involution. With odd center the cost is $d(n)+O_K(1)$ where $d(n)$ denotes the odd-kernel formula. Both orders of growth are attained by direct products. The distinction answers a refinement of the question in [Ganz, Alternating quotients of graph automorphism groups](https://hexagonmath.org/pdf/2612.09928v1).

## Tensor rank

[Equality patterns](EqualityPatterns.md) compares every invariant tensor on polynomial-size alternating permutation bases with a direct sum of explicitly selected hypergraph tensors carrying the orbit coefficients. The reductions cost boundedly many copies over every field. Bounded orbit counts give a finite list of rank exponents, with an explicit three-mode formula extending [Bharadwaj's disjoint triples](https://hexagonmath.org/pdf/2612.10952v2).

## Planar graph tests

[One sparse sequence](PlanarTests.md) constructs asymmetric planar bipartite tests of maximum degree three. On transformed targets a negative pair disagrees at every sufficiently late stage. Every infinite subsequence retains undecidability, even on cospectral regular targets of diameter three. The source graphs can be required to have arbitrarily slowly growing bounds on treewidth and the number of branching vertices. The starting point is the [planar homomorphism characterization of quantum isomorphism](https://arxiv.org/abs/1910.06958).

