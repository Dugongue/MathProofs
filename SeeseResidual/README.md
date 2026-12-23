# Sparse errors, ordered quotients and stable covers for Seese's conjecture

We work with ordinary monadic second-order logic on finite simple graphs, quantifying over vertex sets, with fixed finite copying and unary parameters in transductions. Universality means producing all finite simple graphs. It implies undecidability of the common theory by the [finite satisfiability reduction](../SeeseBoundaries/Logic.md).

These are informal proofs for review. They give sufficient conditions for Seese's conclusion. The unrestricted conjecture remains unresolved here.

## Two ways to order a partition

* **Order the classes.** [Theorem 2](Responses.md) allows an arbitrary external deletion order. At each vertex predict its remaining neighbors by choosing an arbitrary union of classes in a supplied ordered quotient. Within each class the answer may also depend by an arbitrary Boolean rule on membership in a bounded number of chosen sets from a fixed pool of bounded Littlestone dimension. The choices need no simultaneous description. Errors may be charged to either endpoint with bounded load. Unbounded clique-width implies universality.
* **Order inside each class.** [Theorem 3](Parts.md) permits a different local order with fresh parameters per part. If graphs on partial transversals exclude a fixed biclique, unbounded clique-width implies universality. In particular this works if each point has later neighbors in boundedly many parts, with arbitrary adjacency inside them. The proof first forces bounded treewidth of the contact graph and gives a version using induced stars without any orders.
* **Allow overlapping sets.** [Theorem 5](Partitions.md) turns a definable family of bounded Littlestone dimension into a partition on its union under nonuniversality. Each part lies in one family member, and each member meets boundedly many parts. If later neighborhoods are merely contained in bounded unions of members, bounded clique-width is equivalent under nonuniversality to uniform bounded width of the matrices with rows in one member. Applications give a test using supports of short sums of adjacency rows and a separate test requiring sublinear covers of just one shore of each large balanced biclique.

## The two main proof steps for ordered quotients

[Theorem 1](Orientations.md) shows that on a nonuniversal host every subset of the backwards arcs of a supplied orientation can be marked when the underlying graph has bounded clique-width and the errors have bounded degeneracy. At an unordered join, split the children in two. On complete rectangles, noisy prefixes admit exact size comparisons by bounded tests. Nested classes of equal profiles let us encode all joins at once. Then sparse graphs on the child names give a fixed number of splits covering every error.

[Theorem 4](Elimination.md) lifts the predictions through an arbitrarily long elimination sequence with simultaneously supplied bounded checks. For singleton checks it yields a definable largest remainder independent of deletion order. The proof permits an additional supplied reference graph of bounded clique-width.

The missing implication is an existence statement. No argument here shows that an arbitrary class with decidable ordinary MSO theory admits one of these descriptions with uniformly bounded local widths or a bounded-width remainder. Taking the whole graph as a single covering set would put the full original width question into the local hypothesis.

## Sources and scope

[Courcelle and Oum](https://www.sciencedirect.com/science/article/pii/S0095895606000463) prove the variant allowing parity. See [Dawar and Sankaran](https://arxiv.org/abs/2011.02894) for hereditary classes and the distinction between minimal classes and escaping sequences. The results here use no hereditary assumption.

[Siebertz's MSO decomposer](https://arxiv.org/abs/2611.36387) and [Campbell and Köhler on laminar systems](https://arxiv.org/abs/2512.02617) supply the trees. The main preceding arguments used here are [one-direction parity](../SeeseOneSided/Operators.md), [joint interpretation](../SeeseOneSided/Covers.md), [acyclic orientations](../SeeseElimination/Orientation.md), [one-point optimization](../SeeseSelection/Selection.md) and [stable dictionaries](../SeeseOrders/Extension.md).

For comparison, [Buffière and Ossona de Mendez](https://arxiv.org/abs/2505.00594) study modelizations with order and stability. Our ordered quotient condition concerns only the later entries of each row. [Coregliano and Jeronimo](https://arxiv.org/abs/2609.25127) study stable regularity equipartitions. The partition in Theorem 5 may have unboundedly many parts of arbitrary sizes and controls exact containment in both directions up to bounded unions. Its hypothesis includes MSO nonuniversality. No priority claim is made.
