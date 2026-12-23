# Simultaneous selection and forward neighborhoods in Seese's conjecture

**Main theorem.** Suppose an ordinary vertex-set MSO transduction supplies graphs of unbounded clique-width. On each instance let one fixed MSO predicate on sets give a pool of subsets of uniformly bounded Littlestone dimension. Suppose there is an order such that at each vertex its neighborhood on later vertices agrees there with a member of the pool up to a fixed number of exceptions. Then the host MSO-transduces all finite simple graphs. In particular its common MSO theory is undecidable by the [finite satisfiability reduction](../SeeseBoundaries/Logic.md).

The order, the choices and the exceptions can all be external. The pool need not be sparse, and the number of available choices per vertex is unrestricted. The order can have arbitrary length. The conclusion concerns existence of a transduction, with no algorithm for finding correct parameters assumed.

This is a sufficient theorem and an informal proof for review. The unrestricted Seese conjecture remains open here. We do not know how to guarantee an appropriate pool and successful elimination on an arbitrary nonuniversal class. Independent external choices by themselves do not force universality, as the example on pure sets in [the selection theorem](Selection.md) shows.

## Proof guide

1. [Simultaneous optimum selection](Selection.md) gives an ordinary MSO description of one optimum for every single-vertex query on a bounded clique-width background, with arbitrary external additive costs shared by the queries. Two query vertices already invalidate this general statement.
2. [Prefix comparisons](Adaptive.md) encode sparse errors in complete bipartite comparisons without being given the order.
3. [Orientations with errors](Robust.md) passes to stable graphs. Randomly isolating complete rectangles bounds the degeneracy of a graph on labels. A fixed palette then suffices to expose every error.
4. [Forward choices, Theorem 2](Choice.md) uses the last few representatives of each equal-label class. Induction lowers the number of labels per point. The representatives give a bounded-width prediction, which is enough for the optimization theorem even though the original graph need not have bounded width.
5. [Elimination](Elimination.md) allows bounded-size linear combinations of rows when the source incidences are available simultaneously. The response choices are still unrestricted within the pool.
6. [The canonical residual set](Core.md) removes dependence on the deletion sequence for singleton checks and a fixed pool. It also allows a definable reference graph of bounded clique-width.

The results use the earlier [stable dictionary](../SeeseOrders/Extension.md), [acyclic orientation theorem](../SeeseElimination/Orientation.md), [joint interpretation theorem](../SeeseOneSided/Covers.md) and [linear span theorem](../SeeseOrders/Span.md). The argument does not identify all successful external choices with encodable ones. It chooses replacements that suffice on the required later positions.

## Related work and distinctions

[Courcelle and Oum](https://www.sciencedirect.com/science/article/pii/S0095895606000463) proved the counting-logic variant. [Dawar and Sankaran](https://arxiv.org/abs/2011.02894) study the ordinary conjecture for hereditary classes. The proofs here need neither hereditary closure nor an order predicate in the input.

[Siebertz's definable decomposer](https://arxiv.org/abs/2611.36387) supplies unordered expression trees. [Gima's work on optimality predicates](https://arxiv.org/abs/2608.20175) concerns logical optimization and algorithmic model checking. Our selection statement asks for one family of formulas with common unary advice that returns minimizing sets simultaneously across all single-vertex queries. For the broader uniformization question on trees see [Lifsches and Shelah](https://arxiv.org/abs/math/9404227). The finite, externally weighted and advised setting matters here.

[Buffière and Ossona de Mendez](https://arxiv.org/abs/2505.00594) propose modelizations using an order and a stable graph. Our hypothesis concerns only restrictions of individual neighborhoods on the later positions of an external order. [Duron, Mählmann and Toruńczyk](https://arxiv.org/abs/2612.26832) use definability of types in almost-linear neighborhood counting. Their bound alone does not supply the stable response pool used here. No priority claim is made.
