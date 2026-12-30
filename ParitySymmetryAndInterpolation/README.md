# Lattice parity, graph symmetries and ordered interpolation

These are AI-assisted informal mathematical proofs for review. No formal verification or priority claim is made.

## Answers and scope

| Question | Result |
| --- | --- |
| [Odd lattice-point count in a bounded polytope](Lattice.md) | Membership in $\mathsf{UP}$ is equivalent to $\mathsf{UP}=\oplus\mathsf P$. Hardness already holds for integral axis simplices, and separately for sparse totally unimodular systems. With total unimodularity and at most two nonzeros per column the problem is in $\mathsf P$. |
| [Sylow thresholds on the specified line graphs](Sylow.md) | **Yes for fixed degree.** For variable degree, membership in $\mathsf{UP}\cap\mathsf{coUP}$ is equivalent to graph nonisomorphism in $\mathsf{UP}$. The equivalence persists on connected inputs with threshold one and the prime larger than the degree, or with any one fixed prime and variable threshold. |
| [Smooth relative dimension zero over the integers](Sections.md) | **No in the plane.** Reduction modulo 2 separates the sections, so four is the maximum. The complete graph on five vertices requires six. The least ambient dimension for exactly $t\ge1$ sections is $\lceil\log_2 t\rceil$. |
| [Ordered interpolation together with exponential SAT-oracle hardness](Interpolation.md) | The conjunction follows from $\mathsf P=\mathsf{NP}$ and implies $\mathrm{GI}\in\mathsf P$. Together with a positive lattice-parity answer it is equivalent to $\mathsf P=\mathsf{NP}=\oplus\mathsf P$. |

The proofs leave open the first question, the variable-degree case of the second, and the fourth question in the ordinary model. Either a positive first answer or the conjunction in the fourth question would imply a positive second answer. Weakening the third question to require smooth zero-dimensional fibers only over the rationals and at the chosen prime gives a construction equivalent to polynomial-time graph isomorphism for explicit polynomials.

## What changes with an oracle?

[Four oracle models](Oracles.md) realize every combination of the disjoint-NP-pair separation statement and the eventual exponential circuit lower bound, with all classes and gates relativized. In the joint positive case a tally language outside deterministic polynomial time can have its number of accepting paths bounded by any prescribed positive integer function tending to infinity. This contrasts with the deterministic simulation for each fixed constant bound.
