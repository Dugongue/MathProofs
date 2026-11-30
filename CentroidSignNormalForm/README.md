# Centroid determinant signs and a level-algebra normal form

The target is to decide if two raw even-dimensional scalar-residue commutative local cube-zero algebras over \(\mathbb F_3\) admit an isomorphism of specified determinant, by a deterministic polynomial-time many-one reduction to ordinary ternary TI. The two signs include odd self-automorphism existence and relative orientation. The rank-two centroid construction carries the sign of the centroid ring exactly.

| Result | What is proved |
| --- | --- |
| [Two dual copies](TwoDualCopies.md) | A deterministic polynomial-time, sign-preserving reduction of the entire cube-zero problem to raw standard graded level algebras with socle degree three and socle dimension two. A multiplication-rank cutoff recovers the original padded quotient. The reverse recovery in the image preserves both attainable signs. |
| [Commutative slice anchors](UniversalGadget.md) and [unit equations](CommutativeUnits.md) | A deterministic polynomial-time signed decision when a polynomial-size covariant bank of anchor tuples includes a nondegenerate one with commutative strict adjoint. The second proof eliminates the ordinary TI guard for the whole anchor class by solving the remaining finite-field unit equations. The full output can be large. |
| [Thin tangent quotients](Oracle.md) | A deterministic polynomial-time signed comparison with witnesses when a recoverable characteristic subspace has bounded codimension and its internal products span a bounded-dimensional output. Both radical layers and the mixed multiplication kernel can be large. |
| [Nonreduced adjoints](Structure.md) | A one-query signed comparison on the stated truncated or cyclic-module adjoint classes. Combined determinants cancel entire wide odd-length primitive pieces in explicit nonfree examples. |

The level-algebra normal form applies to every input to the original test. An ordinary-TI algorithm for the signed comparison on its explicit image would close the original test. The algorithms in the other rows require their displayed structure, and a coverage proof for the whole image has not been established. A signed result on the image needs the determinant of an actual compatible algebra map. The two-dimensional socle action is freely variable and its determinant cancels.

The prior project used one dual copy to preserve ordinary isomorphism via a rank cutoff. Using an even number of dual copies retains the determinant of the recovered quotient. The published tensor-system compiler and fixed-characteristic symmetric tuple isometry supply the invoked reductions for the scoped results. [Tensor systems and Open Question 1.9](https://arxiv.org/html/2306.03135v2) · [Ivanyos and Qiao](https://arxiv.org/html/1708.03495)

These are written proofs. [DualCopySign.lean](DualCopySign.lean) passed an independent Lean kernel and transitive axiom audit for the abstract determinant-sign identity. Publication priority is unverified.
