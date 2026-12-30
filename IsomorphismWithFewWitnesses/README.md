# Isomorphism with few witnesses

These are AI-assisted mathematical arguments for review. The unrestricted inclusion
$$
 \mathsf P^{\mathrm{GI}}\subseteq\mathsf{FewP}\cap\mathsf{coFewP}
$$
remains open here. GI denotes graph isomorphism. TI denotes tensor isomorphism over explicit finite fields.

## A single negative certificate suffices

The following are equivalent.

1. The displayed inclusion holds.
2. Graph nonisomorphism is in FewP.
3. $\mathsf{FewP}^{\mathrm{GI}}=\mathsf{FewP}$.
4. Graphs with nilpotent full automorphism group form a language in FewP.
5. The upper estimate test in [Orders](Orders.md) exists, even on the stated large-orbit family.

[Reduction](Reduction.md) combines all negative answers and the tests of minimality for positive answers into one nonisomorphism instance. This is why ambiguities at different queries need not multiply. [Nilpotent groups](Nilpotent.md) uses the last error in a chain of proposed stabilizers. Its promise version allows the supplied groups to be too small on the rejecting side. [Orders](Orders.md) amplifies the index of a single proposed table while keeping all fixed-length tuple orbits large.

Two restricted results give actual verifiers or algorithms.

* [Nilpotent groups, Theorem 2](Nilpotent.md#unique-tables-from-local-normalizers) gives unique full group tables under explicit bounds on orbit multiplicities and on affine actions along individual paths.
* [Pair ranks](Rank.md) gives deterministic search under bounds on the impossible images only. A second test gives unambiguous full group certificates using two pins. A local version allows independent choices of distinguished tuples in many named blocks.

## Tensor comparisons

For the next three results the bound on the number of accepting words is the number of Frobenius-fixed components of the constrained source stabilizer, or its specified extension-field analogue. It must be polynomial on the promised family. All field and tensor inputs are explicit.

* [Solvable identity component](Tensors.md) recovers the intrinsic flags of the unipotent radical by a prime-field rank gap. The component group itself need not be solvable. This uses the [earlier graded section calculation](../FiniteFieldTensorEPAudit/circuits.md).
* [Chambers](Chambers.md) allows a nonsolvable connected group under a Frobenius-stable chamber hypothesis for the two selected tori. It uses the earlier torus and root direction calculations.
* [Descent](Descent.md) treats chambers that move, with separate sufficient conditions using coprimality or a connected constrained centralizer. These conditions ensure that verification after extending the field answers the ground-field question.

[Adaptive tensor queries](Images.md) uses the separate [full-order certificate argument](../UnambiguousTensorComparison/counting.md), including its component selectors. With this input, a single shared random string works with probability at least $1-2^{-n}$ on all $n$-bit inputs simultaneously. On such a string there are at most $64(n+1)$ accepting words and every one gives the correct transcript. Fixing a good string gives a circuit bound. A uniform simulation follows under an additional upper estimate condition over a fixed field. None of these arguments assumes that an optimal score can be recognized merely by reading its value.
