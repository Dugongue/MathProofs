# Acyclic list colouring by omitting a forest of diagonals

A proper colouring is acyclic if no cycle uses only two colours. The [planar acyclic list-colouring question](https://www.openproblemgarden.org/op/acyclic_list_colouring_of_planar_graphs) asks whether arbitrary lists of five colours suffice. We give a sufficient condition allowing unbounded degrees on both sides of a bipartite graph.

**Theorem.** Let $G$ be a finite simple planar bipartite graph with parts $A,B$. Put $H=\{a\in A \mid \deg(a)\ge5\}$. If distinct vertices of $H$ have disjoint neighbourhoods, then $G$ is acyclically colourable from arbitrary lists of size five.

More generally, delete the vertices of $A$ of degree at most three. It suffices that in each remaining component at most one vertex of $B$ has more than one neighbour in $H$. Lists on the deleted vertices need only have size one more than their degree.

The argument gives an acyclic colouring in which every deleted vertex has distinctly coloured neighbours. We first prove a plane selection lemma.

## Choosing the missing diagonals

**Lemma.** In a plane bipartite graph with parts $Q,U$, suppose every vertex of $Q$ has four distinct neighbours. For each $q\in Q$ one may select a pair of opposite neighbours in its cyclic order so that the selected pairs form a forest on $U$, counting repeated pairs as a cycle of length two.

**Proof.** Induct on $|Q|$, with the empty case immediate. Fix $q$ with cyclic neighbours $a,b,c,d$. If no other vertex of $Q$ sees both $a,c$, identify $a,c$ by contracting the path $a q c$ after deleting $qb,qd$. All remaining stars have four distinct ends and the same cyclic orders. Apply induction and lift the selected pairs, adding $ac$. They form a forest since contracting the added edge recovers a forest. The same applies to $b,d$.

Otherwise there are other stars $p,r$ seeing $a,c$ and $b,d$ respectively. They cannot be distinct. The simple closed curve $q a p c q$ would separate $b$ from $d$ by the cyclic order at $q$, precluding the path $b r d$. This argument works for every choice of the two witnesses. Thus a single other star $p$ sees all four neighbours and no further star contains either opposite pair. The four internally disjoint paths from $q$ to $p$ via these neighbours occur in reverse cyclic orders at their ends by planarity, so $b,d$ are opposite at $p$ too.

Choose $ac$ at $q$ and $bd$ at $p$. Delete the unused incidences at those two stars and contract both chosen paths, which are vertex-disjoint. Again every remaining star has four distinct ends and unchanged cyclic order. Induction and lifting with the two chosen pairs prove the result. $\square$

## The auxiliary planar graph

Apply the lemma to the degree-four vertices of $A$ and their neighbours in $B$. Call the selected pairs omitted, and let $F$ be their forest. In each component of the graph obtained by deleting the low-degree vertices specified in the theorem, root each tree of $F$ arbitrarily, except that any vertex of $B$ having multiple neighbours in $H$ must be the root of its tree. This is possible since the endpoints of each forest edge are joined through their original degree-four vertex. Every nonroot therefore has at most one neighbour in $H$.

Keep $H,B$ and all edges between them. Replace each star centred in $A$ of degree at most three by a clique on its neighbours. Replace each degree-four star by the four rim edges in cyclic order and the diagonal other than its omitted pair. This is a planar graph after discarding repeated edges. Indeed each replacement can be drawn in the neighbourhood of the original star by running parallel strands along its spokes and making the connections inside a small disk around the centre. The spokes used by different replacements have disjoint interiors and the local drawings respect their cyclic orders.

Use [Thomassen's planar five-list theorem](https://www.sciencedirect.com/science/article/pii/S0095895684710628) to colour this auxiliary graph properly. Every vertex of $A$ of degree at most three now has distinctly coloured neighbours and can take any unused list colour. For a degree-four vertex, the only possible repetition among its neighbours occurs on its omitted pair. If all four colours are distinct, again use any unused list colour.

Otherwise the vertex corresponds to an edge of $F$ with equally coloured ends. Write $x$ for the child end in the rooted tree. In addition to the at most three neighbour colours, forbid the colour of the unique neighbour of $x$ in $H$ if present. This leaves at least one list colour. All these choices are independent because $A$ is an independent set.

## Excluding alternating cycles

Suppose a two-coloured simple cycle exists. All its vertices in $A$ have the same colour, say red, and all its vertices in $B$ have the same second colour. Every vertex of the cycle in $A-H$ therefore corresponds to an omitted edge joining its two cycle neighbours. If the cycle avoids $H$, projecting these two-step paths onto $F$ gives a cycle in a forest, impossible.

Between two consecutive visits to $H$ on the cycle, the intervening vertices of $B$ trace a path of omitted edges, possibly of length zero. When there is just one visit to $H$, use the segment returning to it. A positive-length path has distinct endpoints, both adjacent in $G$ to red vertices of $H$. At least one endpoint is a child on its incident path edge, for instance an endpoint of greatest depth. The centre corresponding to that edge was forbidden red, a contradiction.

Thus every segment has length zero in the forest. The original cycle then uses only $H$ and $B$, with at least two distinct vertices of $B$ each having two neighbours in $H$ in the same component. This contradicts the hypothesis and proves the theorem. The general planar question remains open here.
