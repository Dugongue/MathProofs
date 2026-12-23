# Counting pairs of parts on vertex subsets

We use ordinary vertex-set MSO with bounded copying and unary parameters on finite graphs. A nonuniversal host cannot transduce all finite simple graphs.

**Theorem 3.** Suppose the host is nonuniversal and supplies a graph $G$ with a partition into parts. No orders are needed for the first conclusion. For $S\subseteq V(G)$ let $p(S)$ be the number of unordered pairs of distinct parts joined by at least one edge of $G[S]$. If
$$
 p(S)\le d|S|
$$
for all $S$ and a uniform constant $d$, then the graph on the parts recording nonempty contacts has bounded treewidth. If in addition each part admits a linear order by a fixed MSO formula with unary parameters chosen independently for that part, then $G$ has bounded clique-width.

The count is made once per pair of parts regardless of the number of edges in the corresponding rectangle. It is enough to assume that graphs induced by partial transversals exclude a fixed biclique. A partial transversal uses at most one point per part. All these conditions are equivalent on the stated nonuniversal host, up to changing fixed bounds, to each of the following.

* There is an orientation in which the outgoing neighbors of each point outside its own part lie in a bounded number of parts.
* There is an external vertex order in which the later neighbors of each point outside its own part lie in a bounded number of parts.

Neither orientation nor order has to be available. Thus each vertex may prescribe a completely arbitrary subset of each of its chosen parts on the remaining vertices. A single part may be chosen by arbitrarily many vertices.

**Proof.** An order gives the orientation, which gives the count by charging each touched pair to the tail of one witnessing edge in $S$. The count excludes large bicliques on partial transversals by taking their vertices as $S$. For the converse under nonuniversality we will in fact recover an order in which all vertices of a part can be kept consecutive.

Name each part by an arbitrary unary transversal. We claim that the contact graph excludes a fixed biclique. Suppose instead there are arbitrarily many parts $P_i$ on one shore and $Q_j$ on another, all distinct, with all cross contacts. Choose one edge
$$
 x_{ij}y_{ij},\qquad x_{ij}\in P_i,\quad y_{ij}\in Q_j
$$
per cell. Order the two index lists externally. Thin both lists to arbitrarily large sublists so that
$$
 G(x_{ih}, y_{\ell j})
$$
depends only on the comparisons of $h$ with $j$ and $\ell$ with $i$, each taking three values. This follows from finite Ramsey on pairs. Color every pair of rows and pair of columns by the entire adjacency table between the four chosen left and four chosen right endpoints, in index order. First take enough rows for ordinary pair Ramsey with these table colors. With this number fixed, thin the columns by pair Ramsey for the vector of colors over every row pair, then thin the rows. To avoid dependence on which slot of a pair is used when two indices agree, keep spare larger indices on both sides and use the smaller slot for every equality.

If any entry with **both** comparisons strict equals one, reserve a column $h$ and row $\ell$ at the appropriate extremes. On $n$ remaining rows and columns the $2n$ points $x_{ih}$ and $y_{\ell j}$ touch at least $n^2$ different pairs of parts. These vertices form a biclique on a partial transversal, excluded for large $n$. Thus all double-strict entries vanish on arbitrarily large such tables. Both equalities together give one.

Suppose first that some entry with $h=j$ and $\ell$ strictly to one side of $i$ is one. Reserve the corresponding extreme row $\ell$. Mark just $y_{\ell j}$ on the right in each retained column. Each $x_{ih}$ now sees exactly the marked vertex of column $h$ among these right marks. Thus arbitrary bipartite adjacency on the part names is obtained by marking just the desired $x_{ih}$ on the left and testing for an edge between marks of the two parts. The singleton traces ensure distinctness where required. An entry with $\ell=i$ and $h$ strictly to one side of $j$ works by interchanging shores. Finally, if all entries with just one equality vanish, mark all chosen right witnesses on the retained square. Each $x_{ih}$ sees a marked right witness precisely in column $h$, again giving arbitrary bipartite adjacency.

All cases use the same transduction with the two roles interchangeable. The thinned parts and the marks are unary choices, and no index order need be read. Arbitrary bipartite adjacency suffices to produce every finite graph by realizing its vertex-edge incidence graph and testing for a shared edge object on distinct vertices. This contradicts nonuniversality and proves the claim. The [sparse graph lemma](../SeeseOverlap/Foundations.md) on the transduced contact graph now gives bounded treewidth. In particular a degeneracy order with uniformly bounded outdegree exists. Concatenating the parts in this order proves the other implications.

Now suppose the individual order assumption. The orientation by that order can be supplied on the part names by the sparse graph lemma. Orient cross edges of $G$ accordingly, and include both directions on edges within a part. At any vertex the outgoing neighbors are in boundedly many ordered parts. Locally number these parts by unary parameters, verify the numbering and guess a separate tuple of parameters per number to order its part. Verify each order and concatenate them. These choices are made for only one vertex at a time. The [one-direction operator theorem](../SeeseOneSided/Operators.md) gives bounded clique-width after symmetrizing. This proves the assertion.

The counting condition and the two order conditions are compared here on the stated nonuniversal host. No general conversion of density into an order on arbitrary inputs is needed.

## Overlapping lists

Suppose the host supplies a cover by nonempty sets with at most $b$ sets containing any vertex and with an individually available linear order inside each set. The sets can be given by a predicate on sets with a formula for the order using the set as a parameter. Suppose in some external vertex order the later neighbors of each vertex are contained in the union of at most $q$ chosen cover members. Then under nonuniversality the graph has bounded clique-width.

Name the members by the [bounded overlap theorem](../SeeseOneSided/Covers.md). On member names join two that occur together at a point. This graph has bounded degeneracy $D$ by the [small trace lemma](../SeeseOverlap/Foundations.md) on the lists of at most $b$ names at each point. Supply the orientation of a degeneracy order by the sparse graph lemma. Assign each point to its **last** member, the sink of the clique on its list. This gives a definable partition inheriting the orders. Every member is contained in the union of its own assigned part and the parts assigned to its at most $D$ outneighbors. Hence any $q$ chosen members use at most $q(D+1)$ parts. Theorem 3 applies.

More generally it suffices that each edge can be charged to an endpoint so that all opposite ends of edges charged to any one vertex lie in at most $q$ cover members. The same partition works using the orientation form of the theorem. This permits an arbitrary reference graph of bounded clique-width if the condition holds on the symmetric difference with that supplied reference. Recover the original graph by [joint interpretation](../SeeseOneSided/Covers.md).




## A version with no orders and dense individual parts

Under the transversal hypothesis, bounded clique-width of the entire graph is equivalent to uniform boundedness on unions of parts whose names induce a star in the contact graph, allowing a single part as a star. In particular bounded width on all closed neighborhoods of parts suffices. The forward implication is immediate. For the converse take a tree decomposition of bounded width $w$ of the contact graph, as proved above. Fill each bag into a clique. Root the decomposition tree and order part names by decreasing depth of the highest bag containing them, resolving ties arbitrarily. Every later neighbor of a name in the filled graph is in its highest bag. Indeed the two bag subtrees intersect, and the one starting higher must pass through the lower top. Thus later neighbors form a clique of size at most $w$.

Color names in reverse order to distinguish a name from each later neighbor and each later vertex reached by two increasing steps in the filled graph. At most $w+w^2$ colors are blocked at any step. Between any two colors the original contact graph is a star forest. A path of three edges in two colors cannot contain an internal vertex earlier than both its path neighbors, since those neighbors would be adjacent in the filled graph. It also cannot contain two consecutive increasing or decreasing steps by the coloring rule. Every sequence of three steps either has such a pair or alternates and has an internal minimum. Proper coloring also excludes triangles.

Store the colors on original vertices by part. Any graph induced on two colors is a disjoint union over stars, each piece induced on the corresponding parts. Single colors use disjoint parts. These finitely many induced graphs have bounded clique-width by hypothesis and closure under disjoint union. Apply [joint interpretation](../SeeseOneSided/Covers.md) with the color marks to recover the entire graph. No tree decomposition has to be encoded.

In the individually orderable case it is also possible to derive this local hypothesis. On an induced star of parts, direct every edge between center and leaves toward the center. The subgraph of cross edges then has individually orderable outgoing neighborhoods. The edges inside each part form a disjoint union of bounded-width graphs, and the operator theorem and joint interpretation apply.
