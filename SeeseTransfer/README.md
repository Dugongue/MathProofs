# Adaptive transfer and counter closure in Seese's problem

**Status.** Informal proofs for review. The general conjecture that decidable common ordinary MSO theory forces bounded clique-width of finite graphs remains open here. No claim of priority is made.

**Main result.** [Ten equivalent conditions for ordinary MSO universality](Equivalence.md) include local transfers along disjoint blocks, a forward cut-rank condition using only entry tests, a condition on multivalued binary linear relations and a partial matching condition on terminal sets. The order of the blocks can be external. Every neighboring pair can use fresh unary parameters. Comparing two separated intervals turns the resulting counter tests into one fixed transduction producing all finite graphs.

The distinction between individual ranks and rank surviving a whole sequence matters. Two successive matrices may each have arbitrarily high rank while the second kills the image of the first. The forward theorem accounts for this by minimizing a sum over all intermediate cuts.

## Proofs of the transfer results

* [Independent prefix tests](Counters.md) use a signed record for each register. Fresh choices on each prefix suffice to certify a genuine halting computation. A separate clock recovers the order of the selected names.
* [Forward cuts](Forward.md) give compatible nonsingular submatrices via the two-matroid intersection argument. Ramsey thinning replaces the matrices by locally readable bijections without evaluating any matrix on arbitrary subsets.
* [Linear relations](Linear.md) allow arbitrary kernels and nonunique trajectories. A normalization and exterior algebra give two sequences of coordinate subsets. Bijective projections force the difference of their sizes to evolve as an exact counter, even on incorrect guesses of linear data.
* [Undirected linking](Linking.md) handles local matrices whose actions and transposes can be tested. Eliminating one site at a time preserves a minimum separating cut-rank.
* [Tree routing](Trees.md) handles bounded clique-width on individual interfaces. Vertex-disjoint paths in the joined expression trees can go backwards through previously visited blocks. Signed crossings account for the excursions.
* [Terminal sets](Terminals.md) synchronize independently chosen partial matchings by Ramsey thinning. Arbitrarily slow unbounded matching sizes on all sufficiently large pairs of disjoint terminal subsets suffice.

## Alternative tests for approximate information

* [One-sided counter estimates](Estimates.md) use different forward and backward witnesses with a total error smaller than one unit. Intersecting families of reliable channels permit the reliable fraction to tend to zero.
* [Cancellation of transition occurrences](Flow.md) permits a dead end at a nonhalting state, even on the only represented forward path from the start. Locally paired ports or affine fiber tests give a sound ordinary certificate after cancellation.
* [Collective queries](Errors.md) show that on pair displays of growing girth, superlinearly many markers participating in any readable bounded-size queries force universality. A related estimate applies to nonlinear response families with bounded doubling.
* [One-sided prefix observations](Prefixes.md) allow missing positives on two chains with asymmetric density bounds. A bounded-width example explains why both density bounds cannot simply be weakened to scale-dependent ones.

## What is left for the conjecture

The [terminal argument](Terminals.md) proves that graphs of large rank-width have large sets on which every two disjoint subsets have the maximum possible separating cut-rank. One sufficient route would extract an unbounded portion of that rank inside induced subgraphs of one fixed clique-width bound, chosen separately for each pair. The existence of those induced witnesses is unresolved. The transfer equivalences also do not show that arbitrary high-width graphs supply disjoint named blocks with the required capacity.

The quantitative results use [finite reflection](../SeeseGrowth/Escape.md) and [logical representative bounds](../SeeseGrowth/Tower.md). The geometric applications distinguish [a vertex-minor display](https://arxiv.org/abs/1909.08113) from an ordinary logical description of its responses. [Courcelle and Oum](https://doi.org/10.1016/j.jctb.2006.04.003) address the parity variant.
