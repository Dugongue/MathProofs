# Verification

The algorithm theorems, source-density calculations, and arbitrary-characteristic Koszul construction are written proofs. The proof of the fixed-field square-root algorithm received an independent mathematical review of the conditional trace-hull calculation, the canonical record, and the collision probability. The weighted Koszul proof was reviewed independently at the Vandermonde elimination, cyclic matching, and determinant weighting steps.

## Lean

The independent Lean 4.33.0 kernel and transitive axiom audit verified these statements in [SliceCore.lean](SliceCore.lean), using Mathlib.

| Theorem in `AverageSpecialLinearSlices` | Transitive axioms |
| --- | --- |
| `normalize_iff` | `propext` |
| `intertwiner_iff` | None |
| `reciprocal_rescale_iff` | `propext` |

The source SHA-256 is `187db841dfaa49b65c8837f8e87fc72666d984a841777ee39350638aa1df0753`. The statements verify the reduction from strict slice equivalence to normalized conjugacy, the scalar-commutant intertwiner argument, and reciprocal scalar adjustment. The finite-field density and whole algorithm are covered by the written proofs.

## Finite controls

The pointed canonical record passed twelve exact conjugation and basis-change controls over \(\mathbb F_2\) and \(\mathbb F_3\). The cyclic Koszul matching and incidence controls covered \(m=1,\ldots,5\). Exact small-field checks for the matched-slice formulas illustrate the conditions in the proof. These are finite validation cases.

The Koszul controls are reproducible with [check_koszul.py](Orientation/check_koszul.py). Compile [check_hessian.cpp](Orientation/check_hessian.cpp) with a C++17 compiler to reproduce the rank certificate at \(n=7\) in characteristics \(11\) and \(101\). That single finite witness in each characteristic proves the two corresponding polynomial nonvanishing claims used in the extension-field corollary.
