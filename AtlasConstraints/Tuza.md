# Compressing joint choices in triangle covers

For a finite simple graph let $k=\nu(G)$ be the maximum number of edge-disjoint triangles, and $\tau(G)$ the least number of edges hitting all triangles. Tuza asks whether $\tau(G)\le 2k$. See [Vuong](https://arxiv.org/abs/2612.12882) for the general $8/3$ bound and [Tsujimura](https://arxiv.org/abs/2611.11128) for overlap and density hypotheses. Here are sufficient conditions using a maximum packing. We impose no bound on vertex degrees or average degree. The general question remains open.

## A local rule from joint replacement

Assume $G$ is $K_4$-free and fix a maximum packing $P$. Call its edges packed. Every triangle uses a packed edge. Call $A\in P$ marked if some triangle outside $P$ uses just one packed edge and that edge belongs to $A$. Choose one such replacement $A'$ for each marked $A$. Call the shared edge its base. All such replacements for $A$ use this same base. Indeed two triangles other than $A$ meeting different edges of $A$ cannot share an edge, since their third vertices would then coincide and give a $K_4$. Two replacements on different bases would therefore augment $P$.

Buy every base for the cover. Call the remaining packed edges ports. Each marked triangle has two ports, each unmarked one three. Consider a triangle $R$ outside $P$ avoiding the bases. It uses at least two ports, from distinct packed triangles.

**Rule.** If all the packed triangles met by $R$ are marked, two of their chosen replacements share a free (unpacked) edge. Otherwise one could exchange all the packed triangles met by $R$ for their replacements together with $R$. Indeed none of the replacements can meet $R$ by the same $K_4$ argument at its packed triangle.

Suppose these two packed triangles are $A,B$. They share a vertex $v$, where their two ports in $R$ meet. Their replacements share an edge $vx$ with $v$ on both bases, and $x$ the third vertex of both replacements. Indeed a common free edge has one endpoint on each base in the respective descriptions. If those endpoints differed, the two replacement tips would be on opposite bases. Neither tip can be $v$ since it is outside its own packed triangle. At least one base then omits $v$ (if both contain $v$, the common edge joins their other endpoints and the two replacements coincide, impossible). The replacement on that base would have all three vertices adjacent to $v$, a contradiction.

Form a simple graph $H$ on the ports. For each such $R$ involving only marked triangles join the two ports just found. For any other such $R$ join two of its ports, using at least one unmarked port. Each edge of $H$ comes from a distinct $R$. A vertex cover of $H$, supplemented by all bases and meeting each unmarked packed triangle, suffices.

Each marked port has a label $(v,x)$ given by its endpoint on the base and the replacement tip. Edges between marked ports have equal labels at both ends. For a fixed label, ports $vy$ correspond to distinct neighbors $y$ of $v$, and adjacency requires the two neighbors to be adjacent in $G$. Thus the marked subgraph is triangle-free. Moreover each label occurs at most as often as there are triangles containing $vx$, by counting distinct replacements.

**First consequence.** If all packed triangles are marked and either every free edge belongs to at most four triangles or every vertex neighborhood is bipartite, then $\tau(G)\le 2k$. Indeed the marked graph is bipartite in either case, so at most half its $2k$ vertices suffice. More generally if $u$ triangles are unmarked and the marked graph has $b$ isolated vertices, the same hypotheses give $\tau(G)\le 2k+u-b/2$ by buying all unmarked ports.

## Mixed packings

Assume now that every packed edge is in at most three triangles. Thus $H$ has maximum degree two. Assume also that its induced marked subgraph is bipartite. This holds in particular under either hypothesis of the first consequence. We need no bound on free edges under this bipartiteness assumption.

The following test concerns only paths and cycles in $H$. Write $U$ for the $3u$ unmarked ports. Between consecutive members of $U$ along a path or cycle of $H$, count the intervening marked vertices. This includes the return segment of a cycle containing only one member of $U$. A segment with even count is called a separation, one with odd count a tie. Join the endpoints of each tie, keeping loops and multiplicities. The resulting components on $U$ have maximum degree two. Retain just path components of orders one and two, counting isolated vertices as paths. Make a graph $D$ on these retained components by drawing the separations between them, keeping loops and ignoring duplicate edges.

**Theorem.** If $D$ has no loop and no cycle of length four then $\tau(G)\le2k$. In particular the conclusion holds when $H$ is a forest. If every free edge lies in at most four triangles, a sufficient condition for the cycle test is that $H$ have no cycles of length at most 36.

**Proof.** We seek an independent set of ports omitting at least one port of each unmarked packed triangle. With $m=k-u$ marks we need size at least $m+u$, since buying the complementary ports and bases costs at most $2k$.

Choose some retained components independent in $D$, and take every unmarked port in these components. Require that these choices leave no unmarked packed triangle fully taken. On a separation with $2j$ internal marked vertices one can also take $j$ of them, since at most one endpoint is taken. This includes $j=0$. On a tie with $2j+1$ internal vertices take $j+1$ if its component is unchosen and $j$ otherwise. A terminal string of marked vertices with only one unmarked endpoint contributes at least half its length rounded down, and at least half rounded up if the endpoint is unchosen.

Drop from consideration every retained path incident to an odd terminal string, always leaving its unmarked vertices unchosen. Components of $H$ without unmarked vertices contribute at least half their order by bipartiteness. Thus, above a baseline of $m$ from half the marked vertices, each unchosen tie component on $r$ vertices contributes half its number of ties, plus half the number of incident odd terminal strings. This is at least $r/3$ for a cycle, a path with $r\ge3$, or any path dropped because of a terminal string. For the remaining paths of orders one and two, the unchosen contributions are $0$ and $1/2$ respectively. Choosing such a path increases its contribution by one, since each of its $r-1$ ties loses one and $r$ unmarked ports are gained.

With $a$ remaining singletons and $b$ remaining pairs, we therefore need at least $a/3+b/6$ chosen vertices of the corresponding induced subgraph of $D$, which has maximum degree two by contraction. The following argument imposes the packed triangle constraints simultaneously.

Keep only unmarked packed triangles whose three ports are still available. Regard each as a node with three incidences, one per port. A pair with both incidences among these nodes is an edge between them, possibly a loop. Other incidences are private to their node. We will discard at most $b/2$ vertices of $D$ and assign to every still intact node two distinct vertices of $D$ incident to it, without reusing any assigned vertex.

In a connected component with at most as many edges as nodes, every subset of $s$ nodes spans at most $s$ edges, since the component is a tree or unicyclic. Its $3s$ incidences therefore access at least $2s$ distinct vertices of $D$. Hall's theorem applied to two copies per node gives the assignment. In a component with more edges than nodes take a maximal matching of nonloop edges. Discard the pair for each matching edge, breaking both endpoint triangles. This costs at most half the number of nodes and thus at most half the number of pairs in the component. Surviving nodes share no pair with each other and each has at least two distinct incident vertices even in the presence of a loop. This gives the required assignment.

After these discards, add an edge between each assigned pair of vertices of $D$ if missing. The added edges form a matching. The resulting graph is subcubic and has no $K_4$, since a $K_4$ after removal of a matching would still contain a four-cycle. Brooks' theorem gives a three-coloring (odd cycles also use three colors). Its largest class has size at least $(a+b-b/2)/3$ and cannot take a full unmarked packed triangle. This proves the bound.

Finally, under the extra free-edge bound each marked component has at most four vertices by its common label. Hence a separation has length at most five and a tie at most four. A loop or four-cycle in $D$ lifts to a cycle in $H$ using at most four separations and at most four internal ties, proving the length assertion. $\square$

Under the packed-edge and marked bipartiteness assumptions, even when the cycle test fails one can delete a set of $d$ vertices of $D$ hitting every loop and four-cycle, forcing their ports unchosen. The preceding proof loses at most $d/3$ in the independent set bound, since each deletion removes a demand of $1/3$ or $1/6$. Consequently $\tau(G)\le 2k+\lfloor d/3\rfloor$, so two such deletions are harmless. These arguments do not bound the deletion cost for arbitrary packings or handle unrestricted edge multiplicities.


