# Intermediate problems in tensor orientation

These research notes study ordinary and special-linear tensor isomorphism over the ternary field. The unrestricted reduction from special-linear to ordinary isomorphism remains open here. We use no separation assumption.

## Which part of orientation is hard?

* [Intermediate problems](fourteen-middle.md) splits the question into reversal by an automorphism and reading a sign when all comparisons agree. Each is at least as hard as ordinary tensor isomorphism. Access to both suffices for the full problem. Special orthogonal comparison and a bound on the dimension carrying a sign give further candidates.
* [A single determinant product](fourteen-signs.md) encodes a sign on an arbitrary linear and bilinear diagram in one special-linear comparison of commutative local multiplication tensors.
* [Subgroup coset tests](fourteen-probes.md) proves sharp exponential query bounds for two hidden-action models, even with arbitrary subgroup coset probes excluding the determinant test itself. The bounds do not apply to algorithms inspecting the input tensors.
* [Graph parity](fourteen-graphs.md) encodes even graph isomorphism directly by the diagonal matrix space enlarged by one adjacency matrix.

## Large actions

* [Alternating pencils](fourteen-algebra.md) eliminates the natural matrix sizes from the sign cost under two multiplicity conditions. Odd natural sizes can still leave large multiplicity spaces.
* [Moving nilpotent spaces](fourteen-geometry.md) extracts a squarefree relative polynomial from generic Jordan frames. If the rank-drop divisors disappear, independent frames suffice. Generic ranks and polynomial factor extraction can use randomization.
* [Hidden alternating groups](fourteen-arithmetic.md) recovers determinant signs for coupled deleted permutation representations, including when the characteristic divides the permutation degree. It assumes matched blocks and a condition on the projected groups or the stated structural certificates.

The last three methods use algebraic structure visible in the input. None guarantees a useful structure for every large absolutely simple action. These are proofs for review, with no priority claim.
