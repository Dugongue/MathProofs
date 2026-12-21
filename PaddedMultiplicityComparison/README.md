# Comparing full multiplicities for padded forms and the determinant

Let $m\ge16$ and $n\ge(16m^2)^8$. In every coefficient degree, every irreducible polynomial representation has multiplicity at least as large in the coordinate ring of the determinant orbit closure of size $n$ as in that of the padded permanent of size $m$. The argument works for any single fixed degree-$m$ form in at most $m^2$ variables multiplied by the $(n-m)$th power of a linear form. The padding variable may be internal or independent. The ground field is $\mathbb C$.

1. [Occurrence and small tails](RepWeights.md) proves occurrence already for $n\ge161m^4$ when $m\ge3$. For small tails a trace calculation preserves the entire ambient multiplicity. Larger tails use alternating columns with distinct transverse degrees.
2. [Full multiplicity comparison](RepMultiplicity.md) uses the preceding construction on part of the partition and algebraically independent highest-weight functions on the remainder. The estimates are uniform even when the coefficient degree is arbitrarily large compared to $n$.

[Bürgisser, Ikenmeyer and Panova](https://arxiv.org/abs/1604.06431) ruled out occurrence obstructions at polynomial padding in the full orbit closure. [Multiplicity gaps and degree bounds](https://hexagonmath.org/pdf/2612.00479v1) obtains actual multiplicity gaps in other regimes. The comparison here addresses the possibility of using full multiplicity gaps at superpolynomial padding.

This comparison cannot decide orbit containment. It compares dimensions and permits different subspaces of the same dimension inside an ambient multiplicity space. The proof does not preclude individual separating equations, gaps at smaller padding, or other approaches to determinantal lower bounds.

These are informal mathematical manuscripts for independent review.
