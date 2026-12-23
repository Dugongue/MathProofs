# Stable relations together with orders

Here is a consequence for classes containing arbitrarily long half-graphs. It specifies one sufficient form of a decomposition into stable and ordered parts. Compare [Decomposing graphs into stable and ordered parts](https://arxiv.org/abs/2505.00594), especially the proposed general modelization by partial orders and stable graphs. Our hypothesis below asks explicitly for the forward transduction and the recovery interpretation.

**Theorem.** Suppose each member of a class can be recovered up to isomorphism by a fixed MSO interpretation of some structure obtained from that member by a fixed ordinary MSO transduction. Allow fixed finite copying and unary predicates throughout. In addition to unary predicates the structure may have a fixed finite list of the following relations.

1. Binary relations with uniformly bounded row Littlestone dimension.
2. Directed or undirected graphs whose underlying simple graphs exclude a fixed biclique.
3. Partial orders whose undirected cover graphs exclude a fixed biclique.

If the class has unbounded clique-width, it MSO-transduces every finite graph.

**Proof.** Assume nonuniversality. Apply the [stable decomposition](Stable.md) to each relation of type 1 on separate row and column copies, including isolated points as needed. Only the selected instances need satisfy the bounds. Each gives a tagged graph of bounded outdegree in some orientation, with a path from each column to its associated representative row. Keep the original domain as an additional sort. Connect its points to their column copies by matchings. We can now evaluate each relation on any ordered pair, using the row associated to the first point and the column of the second.

Replace each order by its directed cover relation, which is first-order definable. Reachability is definable in MSO by quantifying forward-closed sets, so this loses no information on finite domains. By the [sparse graph lemma](Foundations.md), each underlying graph of types 2 and 3 admits a bounded outdegree orientation whose outgoing neighbors are distinguishable by colors. At a tail store which of the two possible original directions hold for each such neighbor, using unary flags per color. Store loops separately. Use one tagged copy of the domain for each such graph, attached by a matching to the original sort.

All constructions compose since only a fixed number of transductions and parameters are required. The union has an orientation of bounded outdegree, including the matchings. Hence it excludes a fixed biclique and has bounded treewidth by the sparse graph lemma. Unary colors and the indicated interpretations recover the entire structure and then the original graph, giving bounded clique-width by the MSO characterization. This is a contradiction.

In particular, for any unbounded clique-width class **admitting the conjectured kind of modelization** with an available forward MSO transduction and MSO recovery, the proposed stable graph and bounded-treewidth cover graph suffice. This does not establish the general modelization conjecture. An order defined only externally with no way to supply it by a transduction would not justify this argument.
