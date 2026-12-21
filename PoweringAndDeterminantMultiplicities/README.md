# Full multiplicities for determinant, powering and sums of powers

All comparisons are over the complex numbers on reduced affine closures, simultaneously in every coefficient degree. They compare multiplicities of each irreducible representation, without identifying its copies inside the polynomial ring.

* [Determinant](RepSharper.md). For a degree-$m$ form in $m^2$ variables, padding up to any size $n\ge C m^8\log^2 m$ suffices for the determinant to dominate its padded orbit in full multiplicity, for $m\ge16$. The argument uses the [elementary comparison](../PaddedMultiplicityComparison/RepMultiplicity.md) and improves its exponent.
* [Unpadded forms](RepUnpadded.md). For each single orbit as above, sums of polynomially many $m$th powers already dominate every multiplicity. This includes forms with exponential border Waring rank. It implies the analogous comparison against the trace of a matrix power by diagonal specialization.
* [Families](RepFamilies.md). A polynomial bound on essential variables and the stated uniform Hilbert function estimate suffice even for a union of orbits after closure. The polynomial exponent depends on the resource bounds for the family.

This leaves room for smaller-size multiplicity gaps, tests involving particular vectors in multiplicity spaces and other methods of separating individual forms. These are informal proofs for independent review.
