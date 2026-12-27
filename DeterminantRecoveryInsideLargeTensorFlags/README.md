# Determinant recovery inside large tensor flags

Four research proofs for review over the field of three elements. They continue the study of whether ordinary tensor isomorphism decisions suffice to test special-linear equivalence in polynomial time. The unrestricted question remains open.

## Recovery results

1. [Three-sided slice rank](six-algebra.md). For the larger slice rank $s$ of the two inputs and input length $N$, the full determinant coset is computable deterministically in $3^{O((1+s)^4)}\operatorname{poly}(N)$ time without an oracle or supplied decompositions. The fixed-quotient argument is polynomial even for large quotients. It retains the translation of the final block under changes of complements.
2. [Simple factors inside a flag jump](six-labels.md). Ordinary decisions give a $3^b\operatorname{poly}(N)$ reduction when the recursive coefficient-space test succeeds at budget $b$. There is no bound on multiplicities or on the original jump dimensions. Truncated polynomial multiplication has budget one at arbitrary dimension. An extension gives $3^{O((1+s)^3)}\operatorname{poly}(N)$ time and queries for general slice rank $s$.
3. [Iterated Frobenius flags](six-transfer.md). On the one-residue-field algebras, the kernels of cubing modulo the intrinsic quadratic relations give a separate ordinary decision reduction with cost $3^w\operatorname{poly}(N)$ at maximum step dimension $w$. An infinite family has width two despite the absence of rank-one quadrics even over the algebraic closure.

## How far the original reduction survives

[An invertible radical contraction and linear flag jumps](six-geometry.md) strengthens the one-residue-field construction. The radical product admits a nonsingular scalar contraction. All six ordered mode choices for the original weighted compression method have linear cost parameter. The same construction carries the earlier quadratic polynomial-degree obstruction. The linear jumps do not constitute a lower bound for the refined methods or for unrestricted oracle algorithms.

The first two notes fit together. The successive simple factors need only expose enough small sets of vectors to make the restricted trilinear form zero. The first note then handles all unexposed directions by linear algebra with involution. A large simple coefficient space can still stop the recursion. The trace of field multiplication gives an explicit stop for this rule, though that family admits other methods.
