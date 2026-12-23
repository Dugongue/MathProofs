# Steiner tree packing with local parity budgets

In a finite undirected multigraph write $\lambda(x,y)$ for the maximum number of edge-disjoint paths joining distinct vertices $x,y$. A tree spanning a terminal set $T$ may use other vertices. [Kriesell's conjecture](https://arxiv.org/abs/1307.7621) asks for $k$ edge-disjoint such trees whenever $\lambda(x,y)\ge 2k$ for all distinct terminals. The case with all nonterminals of even degree follows from splitting off. We give a parity allowance at the same connectivity threshold and a criterion combining different allowances in edge-disjoint subgraphs.

**Theorem 1.** Suppose $k\ge1$, $|T|\ge2$ and all terminal pairs have connectivity at least $2k$. Fix $r\in T$ and put
$$
C=\{r\}\cup\{x\ne r\mid \lambda(r,x)\ge2k\}.
$$
If at most $2k$ vertices outside $C$ have odd degree, then $k$ edge-disjoint trees spanning $C$ exist. They may even be chosen so every vertex outside $C$ has even degree in each of the connected subgraphs from which the trees are extracted.

In particular this applies with arbitrarily many nonterminals of odd degree inside $C$. The extra conclusion concerns the connected subgraphs before pruning to trees. The theorem below also allows arbitrarily many odd vertices outside $C$ when their costs can be distributed across the graph. The general conjecture remains open here.

## Preserving more than one connectivity requirement

Take a subgraph $G_i$ and a specified set $S_i$ of at least two vertices in it. Suppose the vertices of $S_i$ have pairwise connectivity at least two within $G_i$. Let $o_i$ be the number of vertices of odd degree in $G_i$ outside $S_i$. Add $q_i=\lceil o_i/2\rceil$ temporary edges by pairing these vertices arbitrarily and joining a leftover vertex, if any, to any member of $S_i$. Denote the augmented graph by $G_i^+$ and its pairwise connectivities by $\lambda_i^+$.

There is a multigraph $H_i$ on $S_i$ realized by mutually edge-disjoint trails in $G_i$, with internal vertices outside $S_i$, satisfying the following inequalities **simultaneously**. For every partition $\mathcal P$ of $S_i$ into at least two parts, the number of edges of $H_i$ between parts is at least
$$
b_i(\mathcal P)=
\max\left\{0,\left\lceil\frac12\sum_{P\in\mathcal P}
\max_{x\in P,\ y\in S_i\setminus P}\lambda_i^+(x,y)
\right\rceil-q_i\right\}.
\tag{1}
$$
Put $b_i=0$ on the trivial partition.

Indeed all vertices outside $S_i$ now have even degree. Work in the component containing $S_i$, discarding loops. There is no bridge. A bridge separating two members of $S_i$ would contradict the connectivity hypothesis, while a shore of a bridge disjoint from $S_i$ would have odd degree sum. Use Mader's splitting-off theorem (W. Mader, *A reduction method for edge-connectivity in graphs*, Annals of Discrete Mathematics 3, 1978, 145–164). At a positive even-degree vertex $v$ outside $S_i$ with no incident bridge we can replace two incident edges $uv,vw$ by $uw$ preserving local edge connectivities between vertices other than $v$. Degree two also follows immediately by suppression. Discard loops and irrelevant components after each step. The same even-degree and bridge arguments continue to hold. Repetition removes all edges incident to vertices outside $S_i$.

Each resulting edge represents a trail in $G_i^+$ by concatenation, and these trails are edge-disjoint. For a part $P$ the size of its cut in this terminal multigraph is at least the indicated maximum by the preserved connectivities. Summing counts crossing edges twice. Erase every edge whose trail uses a temporary edge. This removes at most $q_i$ edges in total, giving (1). In particular the cost is paid just once for the whole partition.

## Combining subgraphs

**Theorem 2.** Let $S\supseteq T$ and take edge-disjoint subgraphs $G_i$ with sets $S_i\subseteq S$ as above. The $S_i$ need not be disjoint. For a partition $\mathcal Q$ of $S$ let $\mathcal Q_i$ be its restriction to $S_i$, omitting empty parts. It suffices for $k$ edge-disjoint trees spanning $S$ that every partition satisfy
$$
\sum_i b_i(\mathcal Q_i)\ge k(|\mathcal Q|-1).
\tag{2}
$$

To prove this, take all the $H_i$ from (1) together on vertex set $S$. The Nash-Williams–Tutte theorem gives $k$ edge-disjoint spanning trees in this multigraph by (2). Lift each tree to the union of the trails representing its edges. Each union is connected and spans $S$. These unions are edge-disjoint even if trails have internal vertices in common. Every vertex outside $S$ has even degree in each union since every trail has both ends in $S$. Taking a spanning tree in each union finishes the proof.

To deduce Theorem 1, use a single graph with $S_1=S=C$. Any cut separating two members of $C$ separates one of them from $r$, so has size at least $2k$. On a partition into $p\ge2$ parts, (1) gives at least $kp-\lceil o_1/2\rceil\ge k(p-1)$.

## Connectivity in several layers

For a concrete consequence suppose each $G_i$ has local terminal connectivity at least $2a_i$ for an integer $a_i\ge1$, and $o_i\le2a_i$. Then it is enough that
$$
\sum_i a_i(|\mathcal Q_i|-1)\ge k(|\mathcal Q|-1)
$$
for every partition. The sets $S_i$ can be proper subsets of $S$, and none of the subgraphs needs to supply $k$ trees by itself.

For example let $a\ge1$ and take $k=2a$. Use a common terminal $z$ and peripheral terminals $x_1,\ldots,x_m$ with indices modulo $m\ge4$. On each set
$$
S_i=\{z,x_i,x_{i+1}\}
$$
take $2a$ stars, each with a fresh centre adjacent to all three terminals, as $G_i$. Its local terminal connectivity is $2a$, and all $2a$ centres are odd. A partition of all terminals into $p$ parts contributes $|\mathcal Q_i|-1$ incidences of $S_i$ with parts not containing $z$. Each such part meets at least two sets, so the total weighted contribution is at least $2a(p-1)$, as needed.

In the full graph any terminal cut separates $z$ from a peripheral terminal, cutting at least $2a$ edges in each of the two corresponding subgraphs. The degree of a peripheral terminal gives equality at $4a=2k$. Each centre has degree three, so all $2am$ odd nonterminals are outside $C$. This illustrates how (2) exploits overlap even when the connectivity is exactly the conjectured threshold and the total number of odd nonterminals exceeds the allowance of Theorem 1 by an arbitrarily large factor.
