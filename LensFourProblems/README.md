# Four problems for the Complexity Lens

These four papers give informal mathematical arguments. Two address their original decision problems in full. The other two identify decidable families inside open problems. Independent specialist review and priority checks are pending.

| Problem | Result in the paper |
|---|---|
| [Closed smooth immersions in codimension two](Immersion.md) | For closed oriented manifolds, dimension five is the first undecidable dimension. In dimension five the hard instances can have a fixed free fundamental group and fixed integral homology. On the stated spin family, fixing the free rank and second Betti number gives a two-way computable translation preserving the number of equations and variables. |
| [Retracts in one fixed nilpotent group](Retracts.md) | A negative answer to Miasnikov’s N9(a). A single torsion-free nilpotent group of class two has a halting-complete retract problem even for two-generator subgroups all isomorphic to the integral Heisenberg group. |
| [Ordered matrix tuple isometry in characteristic two](MatrixIsometry.md) | A deterministic polynomial-time decision, search, and counting algorithm when the individual simple factors of the adjoint algebra modulo its radical have bounded cardinality. Their number and the radical length can grow. |
| [Equations in prime lamplighter groups](Lamplighter.md) | A decision algorithm for finite systems with at most one free integer shift and further decidable families with arbitrary numbers of shifts. A two-way translation identifies unrestricted single equations with one specialized Laurent ideal-membership problem. |

[DeterminantPin.lean](DeterminantPin.lean) checks one arithmetic implication in the retract proof over the rationals with a nonzero integer determinant. Its source was independently kernel- and axiom-audited with Lean 4.33.0. Its axiom dependencies were propext, Classical.choice, and Quot.sound. The four full mathematical arguments are written proofs.
