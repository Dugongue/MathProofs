# Three sufficient reductions for the finite Seese problem

All hypotheses here are for ordinary vertex-set MSO with fixed finite copying and unary advice. A nonuniversal class cannot transduce all finite graphs.

## A criterion involving only a bijection

**Theorem.** On a nonuniversal class of finite graphs the following are equivalent.

1. Clique-width is bounded.
2. One fixed MSO formula with fresh advice supplies **some** bijection between the two shores of every square nonsingular submatrix of adjacency. Row and column sets can overlap and are on separate copies.
3. The same applies just to mixed matrices of induced balanced open graphs with generalized flow.

There is no demand to follow edges, recognize nonsingularity, recognize generalized flow, evaluate a determinant or check a count.

**Proof.** Under bounded clique-width, adjacency on two tagged copies with arbitrary row and column marks has bounded width by closure under MSO transductions. Apply the [balance lemma](Blocks.md). The second implication follows by [the flow equivalence](Flow.md).

For the last implication assume unbounded width. By the equivalence of bounded rank-width and bounded clique-width and the [fully linked set lemma](../SeeseTransfer/Terminals.md), some inputs have arbitrarily large sets $W$ such that the minimum separating adjacency rank of any two disjoint subsets equals the smaller size. Fix subsets of equal size. Delete nonterminals preserving the full rank until minimal. Mark the resulting induced graph, which has generalized flow by the proposition. Its mixed row and column sets are $X\cup I$ and $Y\cup I$ for terminal sets $X,Y$ and internal set $I$. Follow the supplied bijection through internal identities. This supplies a matching from $X$ onto $Y$ by [the terminal argument](Blocks.md). Ramsey synchronization in [the terminal theorem](../SeeseTransfer/Terminals.md) gives universality, a contradiction. $\square$

For example, it would suffice that each such pair admit one minimal witness where the mixed diagonal Dulmage–Mendelsohn blocks have uniformly bounded width. The whole mixed matrix may have arbitrary off-block entries. More generally an unbounded surplus in the marked square restrictions of the block theorem suffices with the quantifiers of terminal synchronization. The [relative approximation](Approximation.md) removes any fixed fractional loss, in the sense that the loss can be made at most any prescribed positive fraction by fixing a corresponding formula. This does not establish an exact bijection.

## Simultaneous choices for close pairs

By [the linear trace consequence](Consequences.md), on a nonuniversal class there is always an external elimination by bounded differences of two rows on the remaining coordinates. A simultaneous supply of the chosen pairs suffices to bound width. The selection can even be made after a fixed preliminary transduction whenever the original graph can be interpreted back. The distinction is that a fresh comparison on a single marked remaining set does not give a common relation encoding choices across all stages.

## A conditional implication from modelization

**Proposition.** [Buffière and Ossona de Mendez, Conjecture 7.2′, page 28](https://arxiv.org/pdf/2505.00594) would imply that every nonuniversal class has bounded clique-width, using the earlier stable and orientation theorems. In particular it would imply the finite Seese conjecture.

Indeed pass to hereditary closure, which is supplied by a unary restriction and remains nonuniversal. It is monadically dependent since FO transductions are MSO transductions. By the proposed modelization and [Definition 2.7](https://arxiv.org/pdf/2505.00594), choose accessible models giving the graphs back by a fixed interpretation. Their graph reducts are stable, and their partial orders have stable undirected cover graphs. These are simultaneous supplied relations, since covers are definable by absence of a strict intermediate point.

By [the edge-stable theorem](../SeeseOverlap/Stable.md) both undirected graph families have bounded width. Here stability implies exclusion of a fixed ladder in adjacency. The directed cover is a supplied acyclic orientation of the second graph. Its directed bipartite representation therefore has bounded width by [the orientation theorem](../SeeseElimination/Orientation.md). Combine all these bounded-width relations with copy links by [joint width](../SeeseOneSided/Covers.md). The order is recoverable by directed reachability, and the given interpretation recovers the original graph. This proves the implication, without a treewidth assumption on the cover graphs.

The modelization statement used here is itself conjectural. The proof of the linear trace bound imposes no stability assumption, but it gives neither this modelization nor a simultaneous choice of elimination partners.
