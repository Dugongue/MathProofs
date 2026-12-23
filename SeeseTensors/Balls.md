# Localization to balls of radius two

A host supplies finite simple graphs by a fixed ordinary vertex-set MSO transduction with unary advice and bounded copying. We may select instances and advice externally. A nonuniversal host is one from which no such transduction outputs all finite simple graphs. All bounds below are uniform on the supplied family. Balls are closed and distances to other connected components are infinite. Width means clique-width.

**Theorem 1.** On a nonuniversal host, the supplied graphs have bounded width if and only if all their induced balls of radius two have uniformly bounded width.

In fact there is a fixed number of unary colors, with multiple colors per vertex allowed, such that every edge has a color common to its ends and every connected component of each color is contained in some ambient radius-two ball. Isolated vertices can be included. Thus all the pieces can be supplied simultaneously even though the proof chooses many local roots and centers externally.

## A covering lemma with ordered witnesses

There are constants $h,m$ such that the following holds in every supplied graph $G$. Suppose $B_1,\ldots,B_h$ are nonempty connected, pairwise disjoint and pairwise anticomplete sets. Let $D_1,\ldots,D_h$ be sets of vertices, each point of $D_i$ having a neighbor in $B_i$ and no neighbor in any $B_k$ with $k<i$. Define $N_1(D)$ as the union of the closed neighborhoods of the points of $D$. Then
$$
 X=\bigcap_{i=1}^h N_1(D_i)
$$
is covered by at most $m$ closed neighborhoods with centers in the union of the $D_i$. The order of the sets and the sets $D_i$ need not be supplied. The conclusion also holds for any subset of $X$.

Suppose this fails. For any fixed number $p$ of sets, we can find examples in which arbitrarily many such closed neighborhoods are needed. Choose points $x_1,x_2,\ldots$ in $X$ successively. At stage $j$ avoid the union of all closed neighborhoods centered at previously chosen witnesses $c_{i\ell}$ for $1\le i\le p$, $\ell<j$. Then choose $c_{ij}\in D_i$ with $x_j$ in its closed neighborhood for every $i$. To obtain a list of length $n$ it suffices to require more than $p(n-1)$ neighborhoods. The points are distinct. Write
$$
 A(c,B)=[c\text{ has a neighbor in }B],\qquad
 F(c,x)=[c=x\text{ or }cx\in E(G)] .
$$
The two arrays have fixed triangular portions
$$
 A(c_{ij},B_i)=F(c_{ij},x_j)=1,\qquad
 A(c_{ij},B_k)=0\ (k<i),\qquad F(c_{ij},x_\ell)=0\ (\ell>j).
$$

First thin the column indices $j$ so the matrix of bits $A(c_{ij},B_k)$ over all $i,k$ is independent of $j$, by pigeonhole. Color pairs $j<\ell$ by the vector of bits $F(c_{i\ell},x_j)$ over the $p$ choices of $i$. By finite Ramsey we can retain as many columns as prescribed with constant vector, taking $n$ large enough after fixing $p$. At least half the rows have the same bit on this vector. Thin those rows by pair Ramsey so the bit $A(c_{ij},B_k)$ for $i<k$ is constant. By taking $p$ sufficiently large before choosing $n$ we obtain arbitrarily large arrays. Pass to one of the four possible pairs of constant bits occurring at arbitrarily large sizes.

Thus each witness $c_{ij}$ identifies its two indices. On the retained components its $A$-trace is either the singleton $B_i$ or the suffix beginning at $B_i$. On the retained points its $F$-trace is either the singleton $x_j$ or the prefix ending at $x_j$. In particular all retained witnesses are distinct.

Mark the union of the retained $B_i$, the set of retained $x_j$, and the entire retained array of witnesses by three unary predicates. The $B_i$ are exactly the components on the first mark. Connectivity inside a unary set is MSO-definable by testing all separating subsets, so a further transversal mark supplies one name per component. Overlap between the marked sorts causes no ambiguity since tagged copies can separate the roles.

In the suffix case the sets of marked witnesses having a neighbor in the successive components are strictly increasing by inclusion. These inclusions define the order of the components. Read the first component in each witness trace. In the singleton case simply read its unique component. Likewise in the prefix case the sets of marked witnesses seeing the successive points under $F$ are strictly decreasing by inclusion. Read the last point in each witness trace in that order. In the singleton case again read the unique point. All these tests are uniform MSO formulas, with no need to know the original index sets.

A further unary predicate can now mark exactly the witnesses for the desired pairs, giving every finite bipartite graph on the component names and the points. Applying this to vertex-edge incidence graphs and joining distinct vertices sharing an edge object gives every finite simple graph. This contradicts nonuniversality and proves the lemma.

## Covering edges by radius-two pieces

Use the lemma with $h\ge 1$ and $m\ge 1$. Work separately in all connected components of $G$. A recursion node is a connected set $C$ and a list of edges to be covered in $G[C]$. Initially all edges of each component are on its list. At an internal node choose a root and take distance layers $L_0,L_1,\ldots$ in $G[C]$. These distances serve only to define the construction. All ball covers and all instances of the covering lemma use distances in $G$.

For every $\ell\ge 0$ take the connected components of $G[L_\ell\cup L_{\ell+1}]$ as children, ignoring empty sets. Give a listed edge to the child containing it for which $\ell$ is the lesser of its two endpoint levels. Such a child exists and is unique because levels on an edge differ by at most one. Children may overlap but the edge lists partition the parent's list. Record the residue of $\ell$ modulo three on the step to each child. Children with the same residue are pairwise disjoint and anticomplete, since two different starts with the same residue have a gap of at least two between their strips. Distinct components of one strip are also anticomplete.

A child with $\ell\le 1$ can be stopped immediately since it lies within distance two of the root. For every other step put
$$
 B=\bigcup_{s=0}^{\ell-2}L_s ,\qquad D=L_{\ell-1}.
$$
The set $B$ is connected, disjoint from the child and anticomplete to it. Each point of $D$ has a neighbor in $B$ along a shortest path to the root. Every edge passed to that child has an endpoint in $L_\ell$, hence an endpoint with a neighbor in $D$. Stop any remaining branch after $r=2h-1$ steps.

Consider a terminal piece $T$ reached by $r$ steps without an early stop. The sets $B_1,\ldots,B_r$ obtained along its branch are connected, pairwise disjoint and anticomplete, because every later set is inside the earlier child. Likewise $D_i$ has no edges to any earlier $B_k$. Every edge on the terminal list has at least one end in at least $h$ of the sets $N_1(D_i)$. Indeed the two ends together account for all $2h-1$ indices. For each $h$-subset $I$ of the indices apply the lemma, retaining their inherited order, to
$$
 T\cap \bigcap_{i\in I}N_1(D_i).
$$
It follows that at most $m\binom{2h-1}{h}$ balls of radius one cover a set containing an endpoint of every listed edge. Enlarge those balls to radius two and intersect with $T$. Each listed edge now has both ends together in at least one such intersection. At an early stop use the entire terminal piece. Empty lists require no pieces.

To supply the intersections, index terminals by their words of residues, of lengths at most $r$. Distinct terminals with the same word are disjoint and anticomplete, by the first step where they diverge or by the initial connected components. Number the boundedly many intersections at each terminal arbitrarily. For each word and each position use one unary mark for the union of the corresponding intersections over all these terminals. Every component on one mark lies within a single intersection. This gives the claimed coloring, adding one mark for all isolated vertices. The recursion itself need never be interpreted.

If the induced radius-two balls have bounded width then so do all induced subgraphs on these components. The family of components on the finitely many marks has bounded point multiplicity, is supplied by an MSO predicate on sets, and covers all edges. Apply the [bounded overlap theorem](../SeeseOneSided/Covers.md) to obtain bounded width of $G$. Conversely induced subgraphs inherit any width bound. This proves Theorem 1.

For bipartite matrices a radius-two ball about a row keeps exactly its positive columns and the rows sharing at least one of those columns, including the center itself if isolated. The column case is symmetric. Thus on a nonuniversal host unbounded matrix width persists in restrictions with a row or column of all ones. A bound on radius-one balls would convey no comparable information about bipartite graphs, whose radius-one balls are stars.

## A coloring for arbitrary auxiliary graphs

**Theorem 2.** Let a nonuniversal host supply a graph $R$. There is a fixed finite coloring of its vertices such that every monochromatic component is contained in the union of a bounded number of closed neighborhoods in $R$. Consequently there is an MSO-supplied partition into parts satisfying this same covering bound such that every clique meets only a bounded number of parts.

Apply the lemma to $R$. Use the preceding recursion with single levels in place of two-level strips, parity in place of residue modulo three, and no edge lists. Take all connected components on each level. Stop at level zero or one, or after $h$ steps. At a step with level $\ell\ge 2$ the same earlier ball through level $\ell-2$ is connected and anticomplete to the child. Every child vertex has a neighbor in $D=L_{\ell-1}$, and these $D$ sets have the same ordered witness property along each branch. After $h$ such steps the lemma covers the terminal set by at most $m$ closed neighborhoods. Earlier stops satisfy the same bound with one closed neighborhood. The terminal parity words color the vertices, and different terminals with the same word are anticomplete in $R$. Thus the monochromatic components give the required partition. Each clique meets at most one component of each color.

One can apply this to the supplied graph $R^2$ joining distinct vertices at distance at most two in $R$. Then each part is contained in a bounded union of ambient radius-two balls of $R$, and every closed neighborhood of $R$ meets at most one part of each color since it is a clique in $R^2$. If a cover containing every closed neighborhood in a single member is desired, take the closed $R$-neighborhood of each part. These sets have bounded multiplicity since the parts meeting the closed neighborhood of any point have distinct colors. Each enlarged set is contained in a bounded union of radius-three balls of $R$.

## Application to ladders

Let a nonuniversal host supply a zero-one matrix $M$ and auxiliary graphs on the two shores. No width hypothesis is imposed on the auxiliary graphs. Suppose that on each shore the strips obtained by restricting to any one closed neighborhood and keeping the entire opposite shore have uniformly bounded width. Suppose also that for every $k$ there is an $s$ such that every ladder $M(x_i,y_j)=[i\le j]$ of length $s$ has at least $k$ rows forming a clique in the row graph or at least $k$ columns forming a clique in the column graph.

**Corollary.** Under these assumptions $M$ has bounded width. The same conclusion holds if the ladder hypothesis asks only for $k$ points in one closed neighborhood on either side and the strip hypothesis is imposed on radius-two balls.

Apply Theorem 2 on both shores. The resulting partitions have bounded Littlestone dimension as set families since they have point multiplicity one. Each tested clique meets a bounded number of parts. Thus to capture $k$ points in one part it suffices to start with a clique of size $k$ times the larger color bound. For each individual part, mark it and the bounded list of centers of closed neighborhoods covering it. Each corresponding strip has bounded width by assumption. On a common domain with isolated vertices added, their union restricted to the part has bounded width by [joint interpretation](../SeeseOneSided/Covers.md). The choices of centers need only be made for one part at a time. The [stable cover theorem](../SeeseCovers/Cover.md) proves the first assertion. Apply that assertion to the squares of the two auxiliary graphs for the second.

In particular an arbitrary MSO predicate on sets can supply a family on each shore. Join two distinct points when some member contains them both. Each member is a clique. It suffices that sufficiently long ladders have arbitrarily many points in one member on either side and that for each point the strip on the union of all members containing it has uniformly bounded width. Indeed that union is its closed neighborhood when it belongs to any member, and otherwise the closed neighborhood is a singleton. This imposes no stability assumption on the initial set families.

These localization assertions do not imply bounded width on balls without a separate argument. For instance adjoining a universal vertex puts an entire graph into a radius-one ball and the original graph remains an induced subgraph.
