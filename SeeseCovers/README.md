# Stable covers and ladders across partitions

**Main theorem.** Suppose ordinary vertex-set MSO transductions with unary parameters and bounded copying supply matrices of unbounded clique-width together with partitions on both shores. Assume every part on either shore against the entire opposite shore gives uniformly bounded clique-width. If no ladder of a fixed length has rows in distinct parts and columns in distinct parts, the host transduces all finite graphs. In particular its common MSO theory is undecidable.

These are informal proofs for review. The unrestricted Seese conjecture remains unresolved here. The decision procedure lets us test a fixed proposal for the partitions and local expressions. We do not show some proposal must succeed.

1. [One partition](Transversals.md) uses majority words to recover shared entries by bounded-coordinate tests.
2. [Exceptional blocks](Blocks.md) shows that for arbitrary supplied partitions under nonuniversality the blocks having many distinct row or column profiles form a graph of bounded treewidth on part names.
3. [Both partitions](Both.md) shows that projection to part names preserves the ladder exclusion and uses simultaneous optimization to learn the ordinary blocks.
4. [Stable families](Cover.md) proves that capturing arbitrarily slowly growing numbers of points on just one shore of each ladder suffices. The shore can vary. The proof amplifies this guarantee to a fixed positive fraction.
5. [Neighborhood comparisons](Inclusion.md) constructs the partitions under finite conditions with approximate inclusion or bounded branching.
6. [Trees](Trees.md) shows that a decidable example forces entire branching patterns inside single members, ruling out a strengthening requiring locally orderable members or bounded linear rank-width.

[Courcelle and Oum](https://www.sciencedirect.com/science/article/pii/S0095895606000463) prove the parity variant. [Dawar and Sankaran](https://arxiv.org/abs/2011.02894) study the hereditary reduction. This argument uses ordinary MSO and does not require hereditary closure. The main dependencies are [bounded-coordinate dictionaries](../SeeseOrders/Orders.md), [joint interpretation](../SeeseOneSided/Covers.md), [one-point optimization](../SeeseSelection/Selection.md) and [stable partitions](../SeeseResidual/Partitions.md). No priority claim is made.
