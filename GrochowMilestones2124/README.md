# Four Grochow research problems

## 21. Whole path projections onto traveling salesman polytopes

An acyclic support of internal arc labels on a complete directed host gives exactly a bipartite matching polytope before applying the labels. This rules out polynomial-size traveling-salesman projections in the one-way patch model. A separate extension formulation controls arbitrary hosts whose strongly connected components have small feedback vertex sets. The unrestricted traveling-salesman alternative of Question 5.3 remains open. [Proof and exact checks](WholePathTSP.md)

## 22. Integral rank 48 for \(4\times4\) matrix multiplication

A constructive equivalence compresses the final mod-4 lifting solve to 512 coordinates for any parity scheme in the specified split residual chart. Corrections may move all 32 retained factors and all residual factors. The 49-term control was reconstructed and checked coefficientwise. The bounded searches found no 48-term candidate, and the integral question remains open. [Proof and replay instructions](Rank48.md)

## 23. Sparse refutations for fixed-slice tensor nonisomorphism

For every fixed slice count, geometric nonisomorphism has polynomial-size expanded ordinary PC refutations in characteristic zero and in characteristic greater than both endpoint dimensions. This works on rectangular tensors with the standard named two-sided inverses. The algebraic degree bound also gives a deterministic proof construction in polynomially many field operations. The three-slice claim in characteristic zero is proved without an invertible-slice or finite-stabilizer hypothesis. Small positive characteristic remains open in this scope. [General proof](FixedSlicePC.md) · [Direct determinant and trace-word proofs for regular cases](ThreeSlicePC.md)

## 24. Cancellation by two for polynomial cardinals

Cancellation holds when the two-copy witness splits into polynomially traversable pieces and the odd-path representatives can be paired in polynomial time. A decidable oracle gives length-preserving two-copy bijections for two languages with no polynomial-time injection in either direction relative to the oracle. The unrelativized Question 4.38 remains open. [Proofs and exact checks](CardinalCancellation.md)

The general results are written proofs. Lean independently checks the local [path joining identity](PathStitching.lean) and the [characteristic-zero rectangular trace argument](CompositionTrace.lean). The Python controls check small incidence sets, explicit linearized polynomial identities, the rank-49 replay, and finite cancellation examples.
