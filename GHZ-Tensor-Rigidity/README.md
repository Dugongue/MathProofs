# Hypergraph tensors, cancellation and isomorphism

These are informal mathematical proofs for independent review. All spaces are finite dimensional over the stated field. The site set is nonempty. We use no numerical assumptions about matrix multiplication.

* [Recovery and exact conversion](Recovery.md) proves the odd-uniform incomparability conjecture in Ghosh, Pal, Prakash and Shekhawat, even for stochastic separable conversion with exact return of a finite mixed catalyst.
* [Catalytic degeneration](Degeneration.md) proves that equal products of local ranks force rigidity even under one-way degeneration with an arbitrary nonzero tensor catalyst. The argument allows edges of different sizes.
* [Graph isomorphism at identical ranks](Designs.md) encodes graphs on $n$ vertices in simple four-group triple designs on $48n+8$ points. The entire cut profile and the ordinary, border and asymptotic ranks agree at fixed $n$. The isomorphism problem with the designs given by block lists is GI-complete.
* [Cancellation and determinants](Cancellation.md) proves that a common hypergraph factor cancels from the isomorphism of arbitrary tensors. We classify the networks for which this holds universally for special linear equivalence over a finite field.
* [Seven interchangeable slots](Seven.md) reduces concise three-tensor isomorphism in equal dimensions to isomorphism allowing all slot permutations, at equal local dimensions and a prescribed cut profile. One comparison suffices for GL and two suffice for SL over any field. This construction has polynomial dense size.

## Conventions

Fix a field $K$ and a finite labelled set $I$ of sites. A local isomorphism acts by an independent invertible matrix at each site. Special linear (SL) equivalence requires determinant one at **each** site. These are exact tensor equalities. A permutation of sites is allowed only where stated, with fixed coordinate identifications.

The product $X\boxtimes C$ groups the factors of the ordinary tensor product at each site. For $e\subseteq I$, $|e|\ge 2$, put

$$
\Delta_e(d)=\sum_{j=1}^d\bigotimes_{i\in e} u_j^{(i)},
\qquad
X(D)=\mathop{\boxtimes}_{e} \Delta_e(D_e).
$$

Here $u_j$ are coordinate vectors, and sites outside $e$ have a one-dimensional factor with entry one. Each $D_e$ is a positive integer. Missing edges have parameter one. Parallel edges combine by multiplying their parameters via a basis bijection. For SL results involving individual amplifications we keep the specified ordered factors and the same basis conventions on both sides. Each site has dimension and one-site flattening rank

$$
d_i(X)=\prod_{e\ni i}D_e.
$$

Indeed a cut has rank $\prod_{e\text{ crossing}}D_e$ by multiplicativity of matrix rank. A tensor with full one-site ranks is called concise.

The hypergraph model is the placed product of unit tensors used by [Vrana and Christandl](https://arxiv.org/abs/1603.03964) and in [Kias Henry, *Exact Asymptotic Tensor Rank, Border Rank, and Formal Arithmetic Circuit Lower Bounds for Hypergraph and Block-Design Contractions*, v2](https://zenodo.org/records/25858620). The four-group case of Henry's Theorem 2 motivates the construction here. A single flattening proves the required rank equalities directly. No conditional lower bound from that preprint enters the proofs.

The two cancellation directions have different quantifiers. In recovery, $X(D)$ and $X(E)$ are the unknowns and the common labelled factor can be arbitrary. In cancellation, the unknowns are arbitrary and the common labelled factor is a product of diagonals. Neither statement asserts general cancellation for two arbitrary unknowns and an arbitrary common factor.
