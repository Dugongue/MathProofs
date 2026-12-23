# Branching and recurrent matrices in Seese's conjecture

We prove two sufficient results for the ordinary vertex-set MSO version of Seese's conjecture. The general conjecture remains open here. Universality means that a fixed MSO transduction, allowing unary parameters and finitely many copies, produces every nonempty finite simple graph. It implies undecidability by translating finite satisfiability to the host class. All arbitrary outputs may be required to be finite simple graphs, so good parameter assignments do not need a definable recognition test.

## Regular trees in the minimal hereditary case

[Recurrent patterns](Recurrent.md) extracts an ordered tree with two vertices at each node from the [previous recurrence and extension theorems](../SeeseMinimal/Extensions.md). The entries depend on depths, ancestry, the depth of the meet, relative order and the ancestor bit. At each successive level the two ancestor bits have opposite effects. The proof uses finite Ramsey theory and does not require stability.

[Parallel paths](Paths.md) proves a dichotomy for the entire family of these patterns. Either all the exterior neighborhood counts are uniformly bounded, giving bounded clique-width, or a fixed transduction reads arbitrary adjacency matrices from parallel paths. In the latter case the path partition itself is recovered from the graph by comparing against reference paths and two intervening paths.

It follows that the union of all such template families contained in any nonuniversal recurrent class has bounded clique-width. In particular none can generate a minimal class of unbounded width. Recurrence alone does not prove that the templates account for all the width of that class. Compare the minimal-class and antichain distinction in [Dawar and Sankaran](https://arxiv.org/abs/2011.02894) and the tree patterns for classes already of bounded clique-width in [Bojańczyk and Ohlmann](https://arxiv.org/abs/2501.17556).

## Local tests in the branching case

[The one-sided theorem](OneSide.md) applies to bipartite matrices of unbounded clique-width. On bounded-size samples, give each row and column at most $k$ labels, with adjacency given by odd intersection. Impose a bound $t$ on how many rows can contain any given pair of distinct labels. These local conditions through a computable size $m(k,t)$ suffice for universality. No such pair condition is needed on columns. The proof builds on [the dictionary construction](Branch.md), replacing its additional sample assumption by inversion on the inclusion order of supports.

[Repeated label pairs](Stable.md) permits a bounded number of frequent partners per label. It also illustrates on a bounded-treewidth family why one cannot infer the required pair bounds directly from the known parity decomposition theorem for stable bounded-rank-width classes.

[Repeated column patterns](Contacts.md) gives a separate sufficient criterion via overlapping pieces with groups of equivalent columns forming finitely many laminar families. The proof permits unstable contact matrices.

## Scope of verification

The main proofs are informal. A separate Lean check covers only the order arithmetic for the two intervening paths. Finite examples are checks on the constructions, and no priority claim is made. Neither bounded rank-width on all small samples alone nor unrestricted minimal hereditary recurrence has been proved sufficient here.
