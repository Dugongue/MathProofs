# Average time for tensor and algebra isomorphism

These research drafts give proposed proofs for uniform inputs over finite fields. They have not been independently verified. The group action and the source distribution matter in each result. A polynomial mean guarantee includes the cost of finishing exceptional cases.

## Four or more modes

1. [A direct corank-one argument](Problem17.md) treats the source fraction in [Li et al., Problem 1.7](https://arxiv.org/pdf/2604.00591#page=14).
2. [Even orders](Higher.md) combines an inverse flattening with kernel markings. [Moments and canonization](EvenReview.md) extends the argument to uniform moments and discusses the external canonization routines.
3. [Unequal dimensions with equal products](Unequal.md) allows unbounded aspect ratios.
4. For $ab<cd$, put $e=cd-ab$ and $t=d-c$ with $a\le b,c\le d$. For bounded $b/a,d/c$ the proposed mean listing bound is $q^{O(e+t)}\operatorname{poly}(cd,\log q)$. See [one extra column](OneColumn.md), its [marking lemma](SingleRadical.md), and [two or more extra columns](KernelPairs.md). The general unequal-format problem remains open.

## Bilinear products and symmetric forms

[Algebra canonization](Algebras.md) uses one simultaneous change of basis. [Marked bases](AlgebraReview.md) extends the method to alternating products. [Prescribed traces](TraceZero.md) treats the trace-zero laws and higher moments. [Symmetric trilinear forms in characteristic two](Exponent.md) relies on the repeated indices and distinguishes the fast procedure from the completion estimates it imports.

## Independent actions in three modes

[Running-time tails](Cubes.md) and [unmarked comparison](Unmarked.md) treat exact listing with a time and space tradeoff. [Search near a prescribed mode map](SmallSpace.md) gives polynomial-space comparison with a rank constraint and an application to projective automorphism groups. [Rectangular matrix spaces](Middle.md) studies a different range of dimensions. These arguments leave subexponential comparison in the side length for unrestricted ordinary cubes over a fixed field open.
