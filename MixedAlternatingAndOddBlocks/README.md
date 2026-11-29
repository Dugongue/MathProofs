# Mixed alternating matrices and odd blocks

This bundle gives complete Lean proofs of the mixed determinant criterion, the odd-block theorem, and the paired-matching rank identity used in the matroid-matching approach to diagonal completion. The mathematics follows [Geelen and Iwata, *Matroid matching via mixed skew-symmetric matrices*](https://www.math.uwaterloo.ca/~jfgeelen/Publications/iwata.pdf), sections 2.6, 2.14, 3.2, and 4.1. The checked theorems hold over arbitrary fields, with the zero-diagonal condition for alternating matrices made explicit, including in characteristic two.

- The determinant criterion characterizes a nonsingular principal block of a mixed matrix. There must be a matching of marked edges whose deletion of endpoints leaves a nonsingular constant principal block. The proof adds one independent edge variable at a time, using the constant and quadratic terms of the principal determinant.
- The odd-block theorem supplies an odd class for a singular mixed matrix with a partition into marked cliques. With a maximum-cardinality family of classes whose union is nonsingular, each omitted class has odd cardinality and deleting its rows preserves the rank on the exterior columns. An even omitted clique would admit a perfect matching and extend the nonsingular union. A larger rank would allow a nonsingular extension by a vertex in the omitted class and one in another omitted class. Perfect matchings on both remaining even cliques would extend the union again.
- The rank of the off-diagonal alternating block matrix associated with a rectangular matrix \(A\) is \(2\operatorname{rank} A\).

- The paired-matching rank identity produces a maximum set of independent column pairs. For an input with \(m\) pairs the size of this set is the generic rank of the mixed alternating matrix minus \(2m\), divided by two.
- For a rank-splitting sum the kernel is the intersection of the two kernels.

- Adding an independent marked edge gives the larger of the old rank and two plus the old rank after deleting both endpoints. The order or repetition of a list of marked edges does not affect this rank.
- If no singleton deletion decreases the rank, one can add marked edges without changing the rank until every series class is a marked clique. The classes are defined by proportional, nonzero coordinate functionals on the kernel of the extension.

The bundle includes the source dependencies in one directory. The files named AuditRound9.lean, AuditPairedRank.lean, AuditSaturation.lean, and AuditCompleteSeries.lean contain the independent axiom checks on Lean 4.33.1 with the matching Mathlib toolchain. The results above use only propext, Classical.choice, and Quot.sound. The general matching-certificate extraction for diagonal completion is still in progress.
