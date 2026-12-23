# Laminar rectangles and ordering only the exposed interfaces

All structures are finite. MSO means vertex-set monadic second-order logic without counting, with a fixed finite number of unary parameters. An MSO transduction may use a bounded number of tagged copies. Classes and witnesses below need no effective presentation.

## A sufficient theorem

Let a graph class admit a fixed MSO transduction with outputs $G$ of unbounded clique-width carrying the following data. It suffices that the data exist on the selected outputs, defined by fixed MSO formulas with unary parameters on $G$. In particular the initial transduction may simply select induced subgraphs.

1. A laminar family of nonempty clusters on $V(G)$ contains the full set and all singletons. Its inclusion tree is rooted at the full set.
2. A second laminar family consists of nonempty sets called ports. A symmetric relation links certain disjoint port pairs. For distinct vertices $u,v$, adjacency in $G$ is the union of the linked rectangles, meaning there exist linked ports $P,Q$ with $u\in P$, $v\in Q$. Alternatively one may take the binary sum of the rectangles, meaning the number of such ordered pairs is odd. Fix the convention throughout the class. Neither laminar family need be laminar jointly with the other.
3. For each link $PQ$ let $t(P,Q)$ be the smallest cluster containing $P\cup Q$. Discard unlinked ports. Put each remaining port $P$ at the **highest** of the nodes $t(P,Q)$ over its links. This is well-defined since the nodes all contain $P$. On each root-to-leaf path the ports put at its nodes admit a linear order by one fixed MSO formula with unary parameters that may be chosen afresh for each path. The formula receives the endpoint of the path and may use the entire graph and the defining parameters. Its two port arguments can be set variables.

Then the original class MSO-transduces all nonempty finite simple graphs and has undecidable ordinary MSO theory.

The order hypothesis only concerns ports placed on the path. Many other ports can participate in the same rectangle cover. As a useful test, it suffices that for each path some locally MSO-orderable marker set distinguishes the placed ports by their traces under a fixed incidence formula. Compare the traces at their first differing marker. The marker set, its order parameters and incidence parameters may all depend on the path.

## Proof

We use [Theorem 2 on laminar set systems](https://arxiv.org/abs/2512.02617). An MSO-definable laminar set system containing all singletons and the full set can be represented by its inclusion tree by an ordinary MSO transduction. Importantly the proof of that theorem gives leaders on finitely many copies with the leaf for a singleton represented by its own element (the predicate for copy zero in the proof). Thus original elements remain identifiable and the subset represented by a node is definable by its descendant leaves. The set-system predicate is replaced by the defining formula for the family. Apply this separately to both families, adding singletons and the full set to the port family if necessary and retaining only the intended linked ports. The two representations use separate parameters. Relation tests on represented sets can be translated by specifying their members with a quantified unary set and then applying the given formula.

Build an auxiliary simple graph $H$ with three unary sorts. There is one node per cluster, one object per original vertex and one object per linked port. Add precisely the following edges.

* Join cluster nodes by the parent edges of their tree.
* Attach each vertex object to its singleton cluster and each port object to its placement cluster.
* Join port objects for links and join each port object to its member vertex objects.

All these relations are MSO-definable given the representations. The sorts and root are a fixed finite unary coloring. The underlying uncolored graphs $H$ have unbounded clique-width. Indeed the colored graphs recover $G$ by a fixed MSO interpretation on vertex objects. For the union convention this is the existence of a path through the two linked ports with the specified sorts. For the binary sum, order the ports containing $v$ by proper inclusion of their member sets, a chain by laminarity. For each port containing $u$ test whether it links to oddly many of the ports on that chain. Then test whether oddly many ports on the analogous chain for $u$ pass this test. Both parity tests use ordinary MSO by alternation along a definable linear order, with the empty case even. This computes exactly the specified sum. Bounded clique-width is preserved under finite unary coloring and fixed MSO transductions by the [tree-transduction characterization](https://www.cambridge.org/core/books/graph-structure-and-monadic-secondorder-logic/64B5637C839631A748DA06DD5BFBE52F), proving the assertion.

Use the cluster nodes as representatives of bags consisting of the node and the objects attached to it. Each port lies at a cluster containing every member, so membership edges have comparable endpoints in this tree of bags. For a link $PQ$, both placements are ancestors of or equal to $t(P,Q)$, hence comparable. All other edges are internal to bags or follow the tree. On a root-to-leaf path, order the cluster nodes by ancestry, followed by its single vertex object and then the placed ports by hypothesis. The order formula transfers to $H$ via the recovery of $G$ and port membership. Shorter paths can restrict an order from any leaf extension. The sort colors and root can be supplied as unary parameters of the ancestor theorem.

Apply the [ancestor-tree theorem](../SeeseAncestorTrees/Trees.md) to the uncolored family of these auxiliary graphs. Composing its transduction with the construction of $H$ gives all finite graphs from the original class. The original witnesses need no logical recognition. All unwanted outputs can be required to be finite simple graphs by symmetrization and loop removal. This proves the theorem, including undecidability by finite satisfiability.

## Producing the rectangles by neighborhood equivalence

Given the cluster tree alone, for every cluster $B$ partition $B$ by equality of neighborhoods outside $B$. Collect the distinct classes as ports, identifying identical subsets across levels. This family is laminar. For $B\subseteq D$, equality outside $B$ implies equality outside $D$, so every class at $B$ is contained in one class at $D$. Disjoint clusters cause no intersections.

At each internal node $T$ consider classes of its children. Link two classes of different children when there is an edge between them. Adjacency is constant across that product by applying the two equivalences in succession. The lowest common ancestor of two distinct leaves is the unique node at which this pair can be covered. There each leaf lies in exactly one class of its child. Thus there is exactly one covering link per edge, and $t(P,Q)=T$ for a link made there. Only the last nonempty interaction of a class on its way toward the root determines its placement. All these tests are MSO formulas quantifying clusters and neighborhood classes as sets.

Consequently it suffices to order, on each path separately, the classes whose last nonempty interaction occurs along that path. There is no uniform rank bound on the matrices between child clusters. For instance on a path of even order at least four, take the two parity sides as the root children and their members as singleton leaves. The bipartite adjacency matrix in path order is triangular with unit diagonal, so has full rank. Distinct vertices on one side have distinct neighborhoods on the other. The path order comes from naming one endpoint and testing separation, so the classes are orderable. This example illustrates the rank issue alone.

The result leaves open the existence of such witnesses in every class of unbounded clique-width. The trivial choice of singleton ports with all edges as links can require ordering almost the whole graph at the root. Laminarity of the neighborhood classes alone does not supply the order hypothesis.
