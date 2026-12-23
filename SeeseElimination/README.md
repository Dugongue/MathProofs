# Acyclic orientations and linear elimination for Seese's conjecture

**Main result.** Under ordinary MSO nonuniversality, an acyclic orientation supplied by the host of a graph of bounded clique-width has bounded clique-width in its directed encoding. Consequently one can lift an arbitrarily long triangular elimination in one step when the checks and the proposed responses have simultaneous descriptions. Neither the elimination order nor an order on siblings in a decomposition is part of the input.

The proofs are informal and subject to review. They do not establish the unrestricted conjecture. We do not know how to obtain suitable simultaneous descriptions on every nonuniversal class, or how to derive universality directly when no description is available. No claim of priority is made.

## Results

* [Acyclic orientations](Orientation.md) treats joins of unbounded arity. It completes the missing comparisons inside children and encodes the cross-child order by links between successive groups.
* [Simultaneous elimination](Lift.md) uses the orientation of a disagreement graph. Entries from the earlier of two steps determine a symmetric matrix even when the proposed answers in the two directions disagree.
* [Choices at each step](Menus.md) permits choices of equations that need not be definable individually. A bounded menu and a stable family of possible responses suffice when some elimination reaches bounded width.
* [Independent half-graph extensions](Survive.md) applies partial elimination to minimal witnesses. Every finite pattern in the recurrent class extends by an invertible family of vectors, each replicated on one side of a long half-graph. Exclusion of any fixed tower of these extensions suffices for universality at unbounded width.
* [Inclusion orders](Minimal.md) supplies finite exclusions via balanced branching and ladders on incomparable columns. It applies to both branches of the recurrent-class reduction.

Here universality means producing all finite simple graphs by one ordinary vertex-set MSO transduction with unary parameters and bounded copying. It implies undecidability of the common MSO theory via [finite satisfiability](../SeeseBoundaries/Logic.md). The witness class need not be hereditary.

## Consequence for stable and ordered descriptions

In the [stable and ordered transfer theorem](../SeeseOverlap/Transfer.md) one can replace exclusion of a fixed biclique for undirected cover graphs by **bounded clique-width**. These conditions give different sufficient tests, and either can be allowed separately for each order. In particular a cover graph may now contain arbitrarily large complete bipartite subgraphs.

Indeed, under nonuniversality the acyclic orientation theorem applies to the directed cover relation, definable from the order. Recover the order by directed reachability. For several orders use the operator constructions together. The proof of the orientation theorem provides a fixed list of simultaneously testable binary linear maps for each encoding. Take their disjoint union, retaining links to the common domain directed from copies to origins, and extend each map by zero. The sparse graphs in the stable transfer argument can be included by orienting them by the [sparse graph lemma](../SeeseOverlap/Foundations.md), storing the direction flags needed to recover the original relations. The [one-direction theorem](../SeeseOneSided/Operators.md) gives bounded clique-width for every fixed MSO interpretation of this joint data, proving the assertion.

## Literature context

[Courcelle and Oum](https://www.sciencedirect.com/science/article/pii/S0095895606000463) established the counting-logic version. [Dawar and Sankaran](https://arxiv.org/abs/2011.02894) study ordinary MSO for hereditary classes. [A framework for minimal hereditary classes of graphs of unbounded clique-width](https://arxiv.org/abs/2203.15446) concerns the minimal branch. The [recurrent-class argument](../SeeseMinimal/Minimal.md) also allows an escaping sequence whose eventual patterns have bounded clique-width.

[Buffière and Ossona de Mendez](https://arxiv.org/abs/2505.00594) propose modelizations by a stable graph and a partial order with bounded-treewidth cover graph. The result here relaxes the width requirement on the cover graph for this application. It does not establish the existence of their modelizations. The orientation proof uses [Siebertz's decomposer](https://arxiv.org/abs/2611.36387) and the [ordinary MSO transduction of laminar trees](https://arxiv.org/abs/2512.02617). The [span theorem](../SeeseOrders/Span.md) transfers the resulting bounds through linear operations.
