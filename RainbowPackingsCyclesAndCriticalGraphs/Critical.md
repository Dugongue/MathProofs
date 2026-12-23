# Double-critical graphs with intersecting independent triples

Call a finite simple graph double-critical if deleting both ends of any edge lowers the chromatic number by two. The [double-critical graph conjecture](https://www.openproblemgarden.org/op/double_critical_graph_conjecture) asks whether every connected such graph is complete.

**Theorem.** A connected double-critical graph in which every two independent triples intersect is complete. Equivalently, a connected noncomplete graph with no two disjoint independent triples has an edge whose endpoints can be deleted with a loss of at most one colour.

This includes the case of independence number at most two and permits independent sets of up to five vertices. We first give a sufficient criterion that also applies to some graphs with many disjoint independent triples.

## A maximal independent set criterion

Let $G$ be connected with at least two vertices and connected complement $H$. Let $S$ be a maximal independent set in $G$ and put $J=H-S$. Suppose $J$ is triangle-free. For each nonsingleton component $D$ of $J$ put
$$
L_D=\{s\in S\mid \text{some edge of }D\text{ has both ends adjacent to }s\text{ in }H\}.
$$

**Claim.** If $|L_D|\le1$ for every such $D$, then $G$ is not double-critical.

Suppose otherwise and write $k=\chi(G)$. Every vertex is critical since it belongs to an edge and a single deletion lowers chromatic number by at most one. Hence $\chi(G-S)=k-1$ by criticality and independence. Moreover $G-S$ is vertex-critical. Indeed any $y$ outside $S$ has a neighbour $u\in S$ in $G$ by maximality, so $G-S-y$ is colourable with $k-2$ colours by deleting $u,y$ first.

Colourings of $G-S$ are clique partitions of $J$. Since $J$ is triangle-free, each consists of a matching and singletons. Thus every vertex of $J$ can be missed by a maximum matching, since deleting it lowers the minimum partition size by one. Each component is therefore factor-critical, meaning deletion of any one vertex leaves a perfect matching. Indeed by the Tutte–Berge formula, in a component $D$ choose $U$ maximizing the number of odd components of $D-U$ minus $|U|$. This difference is the minimum number of unmatched vertices. If a vertex of $U$ went unmatched in a maximum matching, at most $|U|-1$ odd components could be matched to $U$, contradicting optimality. Thus $U$ is empty. Since a maximum matching can miss a vertex, the connected component has odd order and deficiency one.

Fix a nonsingleton component $D$. Suppose $u\in S$ has both a neighbour $z$ and a nonneighbour $y$ in $D$ in the graph $H$. Take a $(k-2)$-colouring of $G-u-y$. Its restriction to $J-y$, viewed as a clique partition, uses every colour by criticality of $G-S$. Each component contributes a minimum partition since no clique crosses components. In particular $D-y$ is partitioned into pairs by a perfect matching. Every vertex of $S-\{u\}$ using one of those colours belongs to $L_D$.

If $L_D$ is empty or consists of $u$ alone, replace those pairs by a perfect matching of $D-z$ and add the clique $\{u,z\}$ in $H$. Keeping all other classes unchanged gives a $(k-1)$-colouring of $G$, impossible. In particular if $L_D=\{t\}$ then $t$ must be adjacent in $H$ to all of $D$, since it has a neighbour there and cannot have mixed adjacency. In this case the same replacement works for any other $u$ of mixed adjacency. If $t$ was on one of the replaced pairs, put it in the new clique $\{u,z\}$ as well, using that $S$ is a clique of $H$. Thus no vertex in $S$ has mixed adjacency to $D$.

As $H$ is connected at least one vertex $t\in S$ is complete to $D$ in $H$. Every vertex of $D$ has the same neighbours outside $D$ in $G$, and these include every neighbour of $t$ in $G$. Therefore a colouring of $G-t$ extends to $t$ by copying the colour of any vertex of $D$, contradicting criticality.

It remains that $J$ has only singleton components. Then $G-S$ is a clique of size $k-1$. If each member of $S$ misses some vertex of this clique in $G$, it can take the colour of that vertex, contradicting $\chi(G)=k$. Otherwise $G$ contains a $k$-clique and criticality gives $G=K_k$, contradicting connectedness of $H$. This proves the claim.

## Intersecting triangles in the complement

Suppose a connected noncomplete double-critical graph violates the theorem. We can assume $H$ connected. Indeed the components of the complement give a join decomposition of $G$, so chromatic numbers add and each induced factor inherits criticality and double-criticality. A vertex-critical graph is connected, since a component attaining its chromatic number must contain every vertex. A noncomplete factor thus gives the desired reduction.

By [Gallai's order bound, also proved by Stehlík](https://doi.org/10.1016/S0095-8956(03)00069-8), we have $|V(G)|\ge2k-1$. No single vertex $x$ meets every triangle of $H$. Otherwise for a neighbour $y$ of $x$ in $G$, the $k-2$ colours of $G-x-y$ have size at most two each, giving $|V(G)|\le2k-2$.

We show there is a maximal clique $S$ in $H$ meeting every triangle in at least two vertices. If $H$ contains a four-clique, every triangle meets it at least twice, since otherwise it misses one of its four triangles. Extend this clique to a maximal one. Hence assume there is no four-clique. If every two triangles meet at least twice, extend any triangle to a maximal clique.

Otherwise two triangles have the form $abc,ade$ with only $a$ common. A triangle avoiding $a$ must meet both, so after relabelling it is $bdz$. Here $z$ lies outside the original five vertices, since $z=c$ or $z=e$ would give a four-clique. Now $abd$ is a triangle. A triangle meeting it only at $a$ must contain $z$ to meet $bdz$, making $abdz$ a four-clique. One meeting it only at $b$ must contain $e$ to meet $ade$, making $abde$ a four-clique. One meeting it only at $d$ must contain $c$, making $abcd$ a four-clique. Disjointness is excluded by hypothesis. Thus $abd$ suffices.

For this $S$, the graph $H-S$ is triangle-free and all $L_D$ are empty. The claim proves the theorem. The unrestricted double-critical graph conjecture remains open here.
