# Tensor determinants from radical layers, classical groups and multiplication

For a fixed finite field $k=\mathbb F_q$ consider invertible comparisons
$$
 hA(v,x)=B(fv,gx).
$$
The target is the set of triples $(\det f,\det g,\det h)$ on a common comparison. Membership of $(1,1,1)$ decides special-linear tensor isomorphism. In natural tensor coordinates invert the first two entries.

**Status.** These are informal proofs of sufficient cases of [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135). The unrestricted reduction of special-linear tensor isomorphism to ordinary tensor isomorphism (TI) remains open. The reverse reduction follows by adding a spare coordinate in each mode. Extend each ordinary map by its reciprocal determinant. Conversely a padded comparison matches contraction kernels and induces isomorphisms of their quotients. The original kernels have equal dimensions and one can lift back by choosing splittings. For $q=2$ the two tests agree immediately.

## Which tensors admit a reduction?

* [The first radical layer](Layers.md) gives a deterministic reduction to ordinary TI with cost $q^{O(w)}\operatorname{poly}(N)$ on concise tensors. From two inputs of a bilinear map compute the algebra of operators that can be moved from one input to the other. Only multiplicities on the head of one input and the radical modulo its square enter $w$. A simple constituent occurring once contributes nothing, regardless of its field degree. For multiplication in arbitrary associative unital algebras only the radical modulo its square is needed. Logarithmic $w$ suffices for a polynomial reduction.
* [Hidden fields](Translations.md) gives a deterministic polynomial-time reduction with witnesses on matched flags with specified large special-linear or symplectic subgroups over hidden fields of polynomial order. The ratio of the field degree to the dimension over that field is unrestricted.
* [Flags over supplied fields](Flags.md) allows arbitrary field degrees, including unitary actions, under the indicated group promises. [Combining quotients](Assembly.md) permits unbounded mixtures of the supplied and hidden cases and small quotients. The algorithm computes the determinant set. [Orthogonal groups](Orthogonal.md) gives a separate randomized reduction with one-sided error.
* [Linked commutators](Lines.md) uses a single ordinary TI instance for simultaneous monomial constraints on ordered projective traceless commutator factors with arbitrary additional relations.

The first and combined results invoke the earlier basic label algebra theorem stated in [Assembly](Assembly.md). They rely on its deterministic determinant algorithm for algebras with commutative semisimple quotient. In particular an upper triangular matrix over a large field need never be enumerated. The hidden-field result with witnesses has an independent ending.

## Two exact algorithms without an oracle

1. [Projective traceless commutators](Projective.md) treats the Lie algebra of traceless matrices modulo its center for matrix size at least seven, even in characteristic two and when the characteristic divides the size. It recovers a missing central line and completes an associative multiplication by linear equations. The algorithm recognizes the orbit and returns counts and witnesses by determinant triple.
2. [Unequal truncation lengths](Lengths.md) recognizes multiplication in $k[x_1,\ldots,x_e]/(x_1^{s_1},\ldots,x_e^{s_e})$ for arbitrary lengths $s_i\ge2$ in independent bases. A lifting argument using the full characteristic part of each length gives exact counts. The [executable extension](Source.md) implements this case over small prime fields.

## Scope

The hypotheses are not automatic. For example when the operator algebra of an input pair is just the base field, the head of the first input is that entire input and may have large multiplicity. Nor need the projection of the automorphism group contain any of the indicated classical groups. The direct algorithms apply to their respective model orbits. No bound here makes the remaining search polynomial on every tensor.
