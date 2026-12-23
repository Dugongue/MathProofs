# Minimal linkages and recursive decomposition in Seese's problem

**Status.** Informal proofs for independent review. The unrestricted implication from decidable common ordinary MSO theory to bounded clique-width of a class of finite graphs remains open here. No priority claim is made.

**Main result.** [The simultaneous reduction](Tower.md) gives a sufficient condition allowing a different reduction at each instance and a loss of terminal order at any rate that still tends to infinity. A counterexample to Seese would have to support arbitrarily large distant bipartite minimal linkages in which **every** sufficiently large induced minimal sublinkage resists both reductions. The first reduction removes a hidden matrix with few row types to expose a sparse graph. The second discards a number of points linear in the terminal order and uses a recursive decomposition with one sample per child.

## Proof guide

* [Two colors](Colors.md) preserve full separation rank for any one chosen terminal pair. A consequence upgrades width bounds on disjoint rectangles of a supplied binary relation to a bound on its whole graph representation.
* [Recursive decomposition](Recursion.md) permits unbounded tree depth with bounded rank from strict descendants past their own bag. Under the stated sibling hypotheses, testing the core with one point per child suffices. The exterior rank cost is paid once per cut.
* [Exact deletion](Critical.md) identifies the order of the minimum cuts. Deleting a chain costs one, deleting an antichain costs its size, and deleting a maximal chain permits a balanced restart. [Antichain blocks](Batches.md) give separators, simultaneous edge erasures and a local width test.
* [A matching formula independent of path length](Anonymous.md) decodes large compatible minors on lists that may overlap. [Distance](Distance.md) applies it to edge deletions priced by adjacency rank.
* [Approximate inverses](Sparse.md) allow errors linear in the terminal order, and even a sufficiently slow superlinear error. [Hidden summands](Hidden.md) recover a bounded-degeneracy graph outside a small exceptional set.
* [Rank deficit and distance](Reduction.md) absorb deleted edges into the rank estimates without naming their positions. [The simultaneous version](Tower.md) fixes the distance first and obtains both tests on all sufficiently large minimal sublinkages.

## Conventions and dependencies

Graphs are finite and simple. A supplied object is given by fixed ordinary vertex-set MSO formulas with a fixed number of unary parameters and tagged copies. Parameters and the instances on which the object is used may be chosen externally. A nonuniversal host is a graph class from which no such transduction produces all finite graphs. A decidable common MSO theory implies nonuniversality by translation of sentences and undecidability of finite graph satisfiability, also following from the [counter argument](../SeeseTransfer/Counters.md).

A rank tree is a tree of maximum degree three with leaves the vertices. Its width is the largest binary rank of adjacency across an edge cut. Rank-width is the least such width, zero on empty graphs and singletons. We use the standard equivalence of bounded rank-width and bounded clique-width of Oum and Seymour. For disjoint $X,Y$, separation rank is
$$
 \lambda_G(X,Y)=\min_{X\subseteq S\subseteq V(G)\setminus Y}
        \operatorname{rk}_{2} A_G[S,V(G)\setminus S].
$$
A set is fully linked if this equals the smaller shore size for every pair of disjoint subsets. An order $k$ linkage has two shores of size $k$ and separation rank $k$. Minimality concerns deletion of nonterminals only.

Three background results about nonuniversal hosts are used repeatedly.

1. [Terminal synchronization](../SeeseTransfer/Terminals.md) turns a finite menu of partial matching tests into universality if, on arbitrarily large terminal sets, every two sufficiently large disjoint subsets can be matched to any prescribed size on restrictions. The threshold may depend on the requested size. One may instead obtain unbounded separation rank on the two shores in locally supplied graphs of a single bounded width, respecting the origins of terminal vertices.
2. [Joint width](../SeeseOneSided/Covers.md) allows a fixed number of simultaneously supplied bounded-width graph relations on a common domain, padded by isolated vertices. On a nonuniversal host every fixed MSO graph interpretation of their joint structure has bounded width. It uses [Siebertz, Theorem 2.2](https://arxiv.org/abs/2611.36387) for ordinary MSO expression trees with leaf origins. The [tree argument](../SeeseTransfer/Trees.md) describes the local tree properties used here.
3. [The sparse graph theorem](../SeeseOverlap/Foundations.md) gives bounded treewidth for supplied graphs excluding a fixed biclique as a subgraph.

The distinction between local and simultaneous advice matters. A decomposition tree can be entirely external. An equivalence identifying children at one node, when required, must be supplied there with a uniform formula. Likewise a product of many matrices in the unnamed sequence theorem uses one fixed list of predicates with common advice.
