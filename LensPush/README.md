# Four advances on Complexity Lens problems

| Problem | Result and scope |
|---|---|
| [Central-radical epimorphisms and sparse codes](Code.md) | A recognizable sparsity condition gives single-exponential decision, counting and witness construction for permutation containment. On corresponding group inputs it gives polynomial table time, uniformly over primes. Dense binary containment remains open. |
| [Equations over prime lamplighter groups](Lamp.md) | Arbitrarily many shifts and equations are decidable when a symbolic module has finite dimension over the coefficient field. One balanced equation also expresses nonvanishing of any specialized Laurent polynomial. General single-equation decidability remains open. |
| [Ternary graph-incidence minors](Minors.md) | Exact cut-vertex composition, three eliminated obstructions, an equivalent minor of size cubic in the vertex cover or a positive certificate, and a mixed curvature test. The full ternary list remains open. |
| [Polynomial Calculus and tensor border rank](Border.md) | A linear degree bound covers diagonal cube-zero products with arbitrary dependencies among their squares, against unrestricted targets. A separate linear bound covers fixed-dimensional spaces of square matrices where the source determinant contains a projective frame of linear factors, against any negative target. The regular two-slice calculation independently recovers an earlier bound. The general border-rank problem remains open. |

The proofs are informal and independent priority assessment is pending. The [scalar Jordan-chain lemma](Jordan.lean) used in the fourth argument passed a Lean kernel and transitive axiom audit with propext as its sole axiom.
