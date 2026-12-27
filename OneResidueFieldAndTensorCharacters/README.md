# One residue field, determinant characters and ordinary tensor tests

Five research notes for review, extending *From graph parity to tensor transporter characters*. The central question is whether ordinary three-tensor isomorphism decisions suffice in polynomial time for unrestricted special-linear equivalence over the field of three elements. It remains open.

## Reduction to one constrained map

[One residue field and one constrained mode](five-local.md) reduces every input to at most seven nonadaptive tests. Each test uses an even-dimensional commutative local algebra with one-dimensional residue field, radical cube zero and annihilator of the radical equal to its square. The inputs are its multiplication tables in given bases. A single sign constraint on the first transporter map imposes all three. The dimension overhead is linear. A polynomial-time ordinary tensor reduction on these particular tables would therefore suffice for the full ternary problem.

[Permutation parity on special groups](five-transfer.md) realizes the same character tests on compactly presented centrally indecomposable groups of class two and exponent three. It gives an exact lift multiplicity. The permutation is on the entire element set, which may be exponentially larger than the input. The graph parity algorithm on explicitly listed vertices does not by itself yield a polynomial bound here.

## Positive ordinary decision reductions

[Two-mode compression](five-algebra.md) gives the linear category for all remaining maps after fixing two quotient actions. It recovers their joint determinant image, including changes of complements. It also gives an elementary way to find a compression.

[Optimal compression and canonical flags](five-rank.md) uses noncommutative rank to find optimal spaces. For input length $N$ and two-mode compression cost $c$, it gives deterministic time $3^{c^2}\operatorname{poly}(N)$ without an oracle. With ordinary tensor decisions the stronger bound is $3^j\operatorname{poly}(N)$ for a computable largest flag jump $j\le c$, minimized over the indicated cuts and mode choices. This handles logarithmic jumps without any flag supplied in the input. Large jumps remain possible.

## A limitation of polynomial invariants

[Quadratic degree for orientation](five-geometry.md) constructs an affine family on which any polynomial detecting the determinant bit requires degree quadratic in the algebra dimension. The last section of the one-residue-field note transfers the lower bound to the commutative local family, even with an ordinary isomorphism supplied. It does not bound circuit size or general oracle algorithms.
