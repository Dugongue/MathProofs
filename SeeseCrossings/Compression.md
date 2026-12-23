# Component compression with large errors

Use the [conventions](README.md) on ordinary vertex-set MSO over a nonuniversal class. Matrices are supplied and width means clique-width of their bipartite graphs.

## A forest in the fourth power

**Lemma.** For any supplied simple graph $G$ one can supply a forest on its vertices with exactly its components, every forest edge joining points at distance at most four in $G$.

Use the [radius-two cover](../SeeseTensors/Balls.md). A bounded list of unary marks covers each edge by one of the induced marked subgraphs. Each connected component of each such subgraph lies in an ambient ball of radius two. Mark one representative of each component separately per mark. The union of the stars to these representatives is supplied by connectivity inside the marks. Its edges have length at most four, and the ends of every old edge are connected in it. Each induced subgraph has at most a constant times its number of vertices in edges, by charging each star edge to a leaf. Thus the union excludes a fixed biclique. The [sparse orientation lemma](../SeeseOverlap/Foundations.md) supplies any chosen subgraph by bounded unary advice. Choose a spanning forest. This also handles isolated vertices.

## Two kinds of error on a row transition

Write $M$ on $X\times Y$ and $N(x)$ for a row support. Assume a supplied partition $\mathcal Q$ of $Y$ with all strips $M[X,Q]$ of uniformly bounded width. Let $\mathcal E$ be a supplied family of sets of columns, each linearly orderable by a fixed MSO test with fresh advice for that set, including singletons. Define the price $\nu(D)$ as the minimum number of members of $\mathcal Q\cup\mathcal E$ whose union contains $D$. It is monotone and subadditive. A test for any fixed price bound is MSO.

**Theorem.** Suppose $G$ is any supplied graph on the rows such that
$$
 \nu(N(x)\mathbin{\triangle}N(x'))\le c
$$
on each edge for a fixed $c$. Take **any** one representative per component. Then $M$ has bounded width if and only if the restriction to the representatives with all columns retained has bounded width.

No order is required on the parts of $\mathcal Q$. The second family need not have bounded overlap or a common order.

**Proof.** Restriction proves necessity. Root the forest of the lemma at the representatives and index its edges by their nonroot children. Parents are supplied by testing which neighbor leads to the root. The forest has bounded treewidth, and its directed incidence is available by marking roots. Each edge now costs at most $4c$.

On the edge indices form the matrix $D$ of the symmetric differences of the endpoint rows. We explain how to split it simultaneously, since independently choosing $4c$ pieces for each edge would presume a selection operation.

Call a part required for an edge if the difference inside that part cannot be covered by $4c$ members of $\mathcal E$. This is a supplied predicate on edges and part names. Every required part belongs to any successful cover by $4c$ pieces, so there are at most $4c$ required parts per edge. Keep the difference on exactly the required parts in $D_1$.

Each strip of $D$ on one part has bounded width by [joint width](../SeeseOneSided/Covers.md) on the forest and the corresponding strip of $M$. Individual strips may be marked one at a time. The same holds for $D_1$ since the eligible edge indices for one part can be marked. A ladder of length $4c+1$ in $D_1$ on distinct column parts is impossible, since one row would see them all. The [one-shore transversal theorem](../SeeseCovers/Transversals.md) on the transpose gives bounded width of $D_1$.

The remaining support on each edge is covered by at most $4c+(4c)^2$ members of $\mathcal E$. In an original cover retain the orderable pieces and replace each nonrequired partition piece by its local cover. A subset of this union can be ordered individually by guessing the pieces, checking their orders and concatenating their disjoint first occurrences. Thus $D_2=D+D_1$ admits an ordinary MSO test for its binary linear action on an input set. For each edge separately take parity of the selected support by alternating along a verified order. All successful orders yield the same bit. The [one-direction operator theorem](../SeeseOneSided/Operators.md) bounds the width of $D_2$.

Finally use joint width for the two matrices, the rooted forest and the representative strip, on a padded common domain with copy links. For a queried column the bit at a row is the bit at its root toggled at precisely the edges of the root path selected by $D_1+D_2$ in that column. This is an MSO interpretation by propagation of a single bit down the tree. It gives bounded width for $M$. $\square$

One may replace the partition by a supplied stable family of column sets with bounded-width strips. Apply the [stable partition theorem](../SeeseResidual/Partitions.md), adding singletons outside the union. Every old set meets boundedly many new parts and each new part lies inside one old set or is a singleton. The conclusions follow with a fixed multiplication of the price bound.
