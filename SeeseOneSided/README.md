# One-sided parity and definable covers for Seese's conjecture

All results use ordinary MSO on finite graphs, with vertex sets, finitely many unary parameters and bounded copying. Universality means that a fixed MSO transduction has every nonempty finite simple graph among its outputs. It implies undecidability of the common MSO theory. The unrestricted conjecture remains unresolved here. The main proofs are informal.

## The main reduction

[One direction of parity suffices](Operators.md). A fixed list of MSO-testable binary linear maps has a common tree with bounded cut-ranks in both directions, or the input class is universal. The proof keeps a unit, a row and their sum together algebraically even when a branch decomposition separates them physically. The binary matroid grid theorem then supplies the universal case.

This gives a shorter route to the ancestor theorem. Orient comparable edges toward ancestors. Computing the outgoing parities suffices. Several different partial orders are allowed, and even individual principal ideals may use different parameters for their orders. A second application computes row differences along arbitrary connected chains.

[Naming overlapping pieces](Covers.md). A definable family of sets of bounded point multiplicity can be named by a bounded number of copies of the ground set. Applying this lemma and a definable clique-width decomposer, bounded-width local descriptions on overlapping pieces combine into a common bounded-width representation unless the class is universal. One consequence covers graphs admitting a bounded coloring in which every pair of colors induces bounded clique-width.

## Other sufficient theorems

* [Laminar rectangles](Interfaces.md) only require pathwise orders of the sets placed at their last interactions.
* [Incomparable edges](Transport.md) moves interactions of bounded cut-rank to graphs on sibling groups. Unbounded width either gives universality or survives in a transduced local family.
* [Definable choice](Choice.md) gives a simultaneous selection theorem under a two-step splitting bound, with an application to stable graph classes and sequential descriptions.

## What the proposed dichotomy would prove

Consider the assertion that every unbounded-clique-width class either supplies the hypotheses of the [ancestor theorem](../SeeseAncestorTrees/Trees.md) on induced witnesses or is universal. The ancestor theorem makes this assertion **equivalent to universality of every unbounded-clique-width class**. The reverse implication uses the second alternative alone. Universality is a sufficient route to Seese's conjecture. Undecidability by itself does not furnish a transduction in this argument.

Allowing arbitrary transduced witnesses makes the first alternative alone equivalent to universality. Indeed a universal class can produce every graph, in particular grids, with definable orders obtained by unary coloring of grid directions and marking a diagonal as in the grid proof. More explicitly, mark row and column indices modulo three on a square grid, read directed horizontal and vertical edges by their increments, and use directed reachability to order rows along the first column and positions along each row. These grids have unbounded clique-width since the diagonal and an arbitrary bit predicate let them transduce all graphs, while bounded clique-width is closed under MSO transductions. A single ordered bag suffices.

The unresolved structural question is whether unbounded width always survives in a description with any of the proved properties, or forces a different undecidability mechanism. No uniform way of making these choices in all monadically dependent classes is proved. Compare [Siebertz, Section 10](https://arxiv.org/abs/2611.36387).
