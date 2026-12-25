# Reoptimization in zero-error coding

Ordinary Shannon capacity optimizes over every code in every strong power of a fixed graph. If a source carries noncomputable information, reoptimizing over sources can erase it. The results here distinguish precisely which choices are still available. A code means an independent set, and rates in bits are logarithms of exponential growth factors.

## Two ways to preserve an arbitrary enumerable degree

* [Every first optimizer, then a fresh maximum](Reoptimization.md). On a fixed nine-vertex graph choose any maximum code. Apply a reversible rule and find the largest code in the resulting set. The exponential growth factor has any prescribed computably enumerable Turing degree. There is a parallel theorem for the support of every optimal limiting source and an example with [no finite hidden Markov maximizer](Support.md).
* [Simultaneous optimization](Simultaneous.md). On one ten-vertex graph optimize over all codes that stay codes under a reversible rule. Even requiring the rule to permute the code gives the same rate. Multiplying by an arbitrary auxiliary graph contributes exactly its independence number up to subexponential factors uniform in that graph. The stationary problems select a unique binary renewal law in the limit. For noncomputable degrees the suprema are unattained and the limiting inputs lose the rate when the rule is applied again.

The rules use bounded witness tests on periodic strings. Their spatial range can grow. In each construction the set being encoded enters through the rule. The graphs alone have explicit computable ordinary capacities. In particular the existence of a finite graph whose **ordinary** capacity has halting degree remains unresolved here.

## Results with ordinary strong powers alone

* [A sharp disclosure criterion](Laws.md) expresses the change in capacity under a rational observation by a stationary variational formula. It characterizes when adaptive readings of arbitrary codes obey product probability bounds. Two readings can pass individually and fail together even with a unique optimal weak limit.
* [Forced path laws](Matching.md) realize prescribed centered integer-valued steps with rational probabilities and full span. Every maximum code has Brownian bridge scaling. At a macroscopic cut, codes within a fixed factor of maximum have logarithmic observed mutual information and at least square-root mutual information in their full words. The latter order is sharp.
* [Simultaneous spectral prices](Prices.md) recovers the values of all components at all minimizing spectral points from a single ordinary capacity. Arrays of graphs can impose any specified upward-closed pattern of subsets in the construction. In particular one can require all rows to recover the designated prices while every proper subfamily has only the elementary maximum codes.

The distinction between the two groups is visible already in finite words. In the simultaneous construction, different marker placements allow the same input labels while changing the output labels. The second comparison imposes a restriction across positions. In the ordinary constructions every distinction is witnessed in a single coordinate. No replacement of the marker rule by that kind of graph adjacency is assumed.
