# Four new areas for the Complexity Lens

| Proof | Exact result |
| --- | --- |
| [Lattice isometry and doubly even codes](Lattices.md) | Graph Isomorphism reduces to integral isometry of positive definite even unimodular lattices that agree over every local place and have identical shortest-root systems. Two constructions give root types \(D_{16}^n\) and \(A_1^{24n}\), respectively. The second gives GI-hardness for permutation equivalence of doubly even self-dual binary codes of minimum distance at least eight. Both give explicit isometry fibres. |
| [Multiparameter persistence](Persistence.md) | Bivariate rectangle interleavings over explicit finite fields admit polynomial decision, reconstruction, and normalized counts when the shifted Hom graph is a forest. Bounded-degree forests also give exact raw counts in every dimension. A six-rectangle forest separates interleaving distance from bottleneck matching over every field. |
| [Wait-free distributed synthesis](Distributed.md) | Inputless three-process tasks translate exactly to products of three finitely generated subgroups, and conversely. Product separability makes finite-quotient rejection complete. There is a Halting-complete family of tasks with the fixed aspherical carrier homotopy type of \(F_2\times F_2\) for which every finite quotient accepts. |
| [Rigidity and patch assembly](Rigidity.md) | Commuting transported tree reflections give affine binary equations that preserve every normalized assembly. Exact assembly is strongly NP-complete and counting is #P-complete under counting reductions even for six common-origin poses in dimension three and bounded overlap degree. |

The known-result comparisons are in the individual proofs. The lattice constructions start from self-dual code equivalence and classical glue forms. The persistence result uses the standard shifted Hom calculation for rectangle modules. The task comparison uses the continuous carried-map characterization for inputless three-process tasks. The rigidity proof uses group-valued cycle consistency and contrasts the resulting affine system with two explicit hard subfamilies.

The complete results have written proofs. The partial-swap criterion used in the exact lattice fibre formula was independently kernel checked under Lean 4.33.0. [Lean source](LatticeGlue.lean)
