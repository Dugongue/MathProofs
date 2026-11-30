# Exact transfer in the Complexity Lens

A translation can preserve the existence of a solution, the classes of solutions under specified identifications, the total count, or the full groupoid including symmetries. These are distinct claims. The proofs give an exact criterion for each and effective tests in several structured families.

| Proof | Result |
| --- | --- |
| [Witness criterion](Criterion.md) | Marked fibers and their automorphism orbits characterize exact transfer. Testing unrestricted effective translations is \(\Pi^0_2\)-complete. |
| [Quiver mutation and nilpotent equations](Congruence.md) | Stable finite stabilizer images determine exact congruence transfer. The quiver test fails even for all symbolic finite probes on the hard family. Full-column-rank nilpotent systems give a positive case with effective rejecting and stabilizing moduli. |
| [Tensor factorization and diagrams](Tensors.md) | Unmarked factor types transfer bijectively. Marked witnesses have computable unit-group obstructions, multiplicities, and symmetries. |
| [Finite interfaces and graph incidence](Fibers.md) | Finite tests decide universal existence, count equality, and witness-map bijectivity for gluing problems, including witnesses modulo common finite symmetries. |
| [Additive lifting and obstruction theory](Cochains.md) | Cohomology gives exact criteria for reduction and completion, including equal counts despite lost and new witness classes. |

The linked papers give written proofs. The supporting [Lean theorem](PinnedTorsor.lean) was independently kernel checked under Lean 4.33.0. Its axiom audit returned \(\texttt{propext}\), \(\texttt{Classical.choice}\), and \(\texttt{Quot.sound}\). The theorem covers normalization of pinned additive lifts to homogeneous corrections.
