# A common source for the query, replay, degree and branching bounds

The separate lower bounds can hold on **the same PSPACE-complete source language**. The exceptional sets of easy instances for any fixed finite portfolio of correct procedures can be removed together. There is no need to assign different input lengths to different arguments.

Fix $d\ge2$ and $s=n^d$. Use the language pair of [the adaptive query theorem](Queries.md), with the modification below. Both languages are complete under logspace many-one reductions and the exact growing query gap is unchanged. Outside the source padding set of size $2^{\lfloor n^{1/(4d)}\rfloor}$ the following hold for any fixed finite collection of the indicated descriptions, each correct on its predictions, with at most $s$ advice bits per description. At each sufficiently large length and for each fixed advice choice satisfying correctness, remove at most $O(s)$ further inputs in total.

* Every exact solver in the [local reconstruction model](Replay.md) fails the tile test at every available horizon at which it has halted.
* Every exact uniform evaluation in the [register model](Degree.md) has the high-degree intervals there for every allowed modulus. The conclusion here uses the source itself, with no extra parity prefix.
* Every sound system in the [branching model](Alternation.md) obeys its tree, cache and unfolding lower bounds for proofs of the correct output.

Thus an input-dependent choice among the fixed correct procedures cannot evade all three conclusions on the remaining inputs. Correctness of partial procedures here means that they give no wrong answers on their domains. No simultaneous exception set over all advice or all descriptions is asserted.

## Proof

Use the first signing at each band of the query construction. In addition to its original fiber tests, impose the following splitting tests. For each source length in the band take every row of predictions from the replay and degree simulations, separating the inputs giving each of the two signs. Also take both sign sets from each of the two bounded proof tests of the branching construction. Remove the source padding set from all sets before testing. The descriptions include the advice. Each membership test has a fixed deterministic $O(s)$-space evaluator independent of the new signs. None consults any oracle of the query construction. In particular a program purporting to compute the signs internally is still subject to the same simulation caps.

There are at most $2^{C l^d}$ additional tests in a band starting at $l$, for a fixed constant $C$. For every such set require that its first $M=\lceil (C+5)l^d\rceil$ elements have both labels whenever it has at least $M$ elements. For any specified $M$ distinct positions, expand the indicator of a constant sign prescription as the product of $M$ factors $(1\pm h)/2$. The absolute coefficients sum to one. The common small-bias seed in the first signing therefore gives probability at most $2^{-M}+2^{-E l^d}$ for each prescription. Choose $E>C+5$ as well as satisfying the original requirements. The additional failure probability is below one quarter, and the original moment estimates can be made below one quarter by their fixed choices of constants. Enumeration and checking by counters use $O(l^d)$ space. All later band tests need only the original guarantees, so the induction is undisturbed.

Each set of one predicted sign for a correct procedure must be monochromatic. Soundness gives the same implication for each set admitting a bounded proof of one output. Hence all these sets have size below $M$. The replay and degree verification arguments and the cache-to-unfolding argument now apply unchanged. Taking a finite union proves the claim.

The conclusions constrain three different representations of an exact algorithm. Large backward degree, large proofs after unfolding and failure of local state descriptions are compatible with polynomial running time. A contradiction to polynomial time would require a further argument.

