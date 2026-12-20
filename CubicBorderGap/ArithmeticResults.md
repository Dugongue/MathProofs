# Arithmetic of split cubic degenerations

**Equivalence.** Over each fixed number field $K$, Hilbert's tenth problem over $K$ reduces in polynomial time to deciding whether a symmetric binary cubic has a split formal degeneration of a given length. On the specific graph family in the proof the reverse reduction holds as well. The same equivalence holds for realising a prescribed symmetric matrix off the diagonal of a simple graph at a given rank over $K$, with or without deletion of vertices at unit cost.

**Meaning of split.** A single formal parameter is used. Each summand itself must be defined over $K((e))$. After summing, all poles cancel and the constant tensor is prescribed. This distinguishes the problem from geometric border rank over an algebraic closure.

1. [Arithmetic reduction](CubicArithmetic.md) gives the equivalences, proves hardness with uniform slack at every completion, and constructs a fixed-dimensional rational family varying in one pure cube under the stated Diophantine hypothesis.
2. [Removing scalar weights](PureCubes.md) gives the version with literal cubes, and reductions to exact equations over truncated polynomial rings of orders three and four.
3. [The field formula](CubicFields.md) proves the split length formula used throughout. See also [the real and complex results](Results.md).

These are informal proofs. The equivalences use [Poonen's projective construction](https://arxiv.org/abs/0712.1782). The additional undecidability conclusions use external Diophantine definitions of the integers. In particular the rational application invokes the [Bhargava–Burungale preprint](https://arxiv.org/abs/2611.16130). Section 7 of the arithmetic reduction identifies the separate arithmetic inputs for other number fields.
