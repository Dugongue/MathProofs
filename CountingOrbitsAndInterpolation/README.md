# Counting, graph orbits and interpolation

These informal, AI-assisted proofs address the unrestricted questions. They give exact equivalences and oracle constructions. They leave all three ordinary yes-or-no questions open. No formal verification or priority claim is made.

## Lattice parity

Let $A$ assert that bounded rational H-polytopes with an odd number of integer points form a language in $\mathsf{UP}$. By the [parity reduction](../ParitySymmetryAndInterpolation/Lattice.md), this is equivalent to $\mathsf{UP}=\oplus\mathsf P$.

[Cancellation and edge editing](Pairing.md) gives two further equivalents. The first pairs witnesses by an efficiently checkable involution after a unique labeling, with at most one fixed point. The second asks whether $\#\mathsf P$ can count the minimum number of adjacency changes making every degree even in a succinct graph. This optimum is parsimoniously complete for $\#\mathsf P^{\oplus\mathsf P}$.

## Sylow thresholds and graph decks

Let $B$ assert membership in $\mathsf{UP}\cap\mathsf{coUP}$ for the valuation thresholds on line graphs of simple $(d,2)$-biregular bipartite graphs, with $d\ge3$ variable. The [Sylow reduction](../ParitySymmetryAndInterpolation/Sylow.md) identifies $B$ with graph isomorphism in $\mathsf{UP}\cap\mathsf{coUP}$.

[Distinct vertex deletions](Decks.md) proves that $B$ holds exactly when the number of nonisomorphic cards in the vertex deck belongs to $\#\mathsf P$. The same holds for the number of vertex orbits. The proof turns an exact count into a unique certificate for every level of a stabilizer chain. It also identifies the corresponding deterministic and NP threshold questions.

## Interpolation and circuit lower bounds

Write $I$ for ordered $\mathrm{FO}(\mathrm{LFP})$ separation of disjoint existential second-order classes. Write $H$ for worst-case exponential SAT-oracle circuit hardness in $\mathsf E$ at every sufficiently large length.

* [Sampling partial outputs](Coloring.md) characterizes $I\land H$ by one polynomial-time sampling requirement on precolored graphs. The same sample must work for every test within a prescribed size.
* [Completing tables](Tables.md) gives another exact characterization. Produce one table obeying sparse, implicitly specified entries while differing on a constant fraction of addresses from every small lexicographic coloring test.
* [Isolation with a hard truth table](Isolation.md) proves that $A\land H$ already implies $\mathsf{NP}=\mathsf{UP}=\oplus\mathsf P$ without using $I$. Replacing $\mathsf E$ in $H$ by $\mathsf{UE}\cap\mathsf{coUE}$ gives an equivalence for this joint assertion.

## Oracle theorems

[Two fixed oracles](Oracles.md) realize $\mathsf{UP}\cap\mathsf{coUP}$ exactly as the intersection of their deterministic polynomial-time classes, with simultaneous preservation results for ordinary recursive problems. This gives a common test for $A$ and $B$. There is also a characterization quantifying only over recursive oracles.

[Preservation of parity](ParityOracle.md) constructs an oracle $O$ with $\mathsf P^O=\oplus\mathsf P^O$ and $\mathsf{NP}^O=\mathsf{EXP}^O$ for which the recursive languages in $\mathsf P^O$ are exactly ordinary $\oplus\mathsf P$. This yields an equivalent oracle existence statement for $A$.
