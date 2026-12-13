# Every computably enumerable set containing zero is a mapping degree set

There is **one closed connected oriented smooth aspherical ten-manifold** $N$ such that

$$
\{D(X,N):X\text{ a closed connected oriented smooth ten-manifold}\}
=
\{A\subseteq\mathbb Z:0\in A,\ A\text{ computably enumerable}\}.
$$

Here $D(X,N)$ consists of the degrees of all continuous maps from $X$ to $N$. The source can be chosen so that every degree in the set is realized by a map surjective on fundamental groups.

[Full proof](Proof.md) · Written proof awaiting independent verification.

This answers the general realization question in [Ganz, Question 10.21](https://hexagonmath.org/pdf/2612.00860v1). It extends the symmetric and one-signed cases there to arbitrary signs with a common target. In particular it covers the one-sided progressions containing zero in [Costoya, Muñoz, Valverde-Morales and Viruel](https://arxiv.org/abs/2607.27993).

Two steps link a topological degree to an arbitrary computation. First a source with three prescribed Euler classes has degrees exactly $n^2$ into $N$, with $n$ visible in the fundamental group homomorphism. Then surgeries impose equations among the homomorphisms from several such sources. A common copy of a rigid three-manifold group ensures that even a summand contributing degree zero obeys the arithmetic constraints.

The proof uses the classical integral Diophantine representation theorem and needs no assertion about Diophantine definability in number fields.
