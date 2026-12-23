# Path decompositions by restoring an ordered forest

[Gallai's conjecture](https://arxiv.org/abs/1911.04546) asks whether every connected simple graph on $n$ vertices admits an edge partition into at most $\lceil n/2\rceil$ simple paths. We prove a sufficient condition on its even-degree vertices. It allows arbitrarily dense subgraphs, including cliques of unbounded size, among both the centres and the leaves of a spanning star forest. The unrestricted question remains open here.

## Ordered forests

For a simple graph $G$ let $E$ denote the graph induced by its even-degree vertices. Choose a spanning forest $T$ of $E$, meaning an acyclic subgraph on all its vertices, without requiring its components to span the components of $E$. Require every vertex to have odd degree in $T$. Root each tree and order all vertices of $T$ having children so that descendants precede ancestors. Call these vertices centres.

At the turn of a centre $v$ let $P_v$ consist of all vertices whose parent has already had its turn. Let $C_v$ be the children of $v$, and put $h=|C_v|$. For each child $w$ put
$$
b_v(w)=|N_E(w)\cap(P_v\cup C_v)|.
$$
Sort these numbers as $b_1\ge\cdots\ge b_h$ separately at each turn.

**Theorem.** Suppose at every turn
$$
N_E(v)\cap P_v=\varnothing,\qquad
b_{i+1}\le \lceil h/2\rceil-i+1
\quad(1\le i\le\lfloor h/2\rfloor).
\tag{1}
$$
Then $G$ has a partition into $n/2$ paths. Each root is an endpoint of at least two paths, and every odd-degree vertex of $G$ is an endpoint of exactly one. For odd $n$, it suffices that the same forest conditions hold on $E-z$ for some vertex $z$ of $E$, giving at most $\lceil n/2\rceil$ paths.

For example, let the even graph have a partition into centres and leaves, with each leaf assigned to an adjacent centre and each centre assigned a positive odd number of leaves. Order the centres so each leaf's assigned centre is the last centre adjacent to it. If the leaves induce a graph of maximum degree two then (1) holds. In fact, for each centre one assigned leaf is allowed arbitrarily many leaf neighbours, since $b_1$ is unrestricted. There is no condition on edges between centres. When each centre has just one leaf there is no condition on edges between leaves either. Thus two cliques of the same size with a matching between corresponding vertices and arbitrary extra edges from each leaf to earlier centres are permitted as the even graph, provided the stated assignment is used.

## Restoring the edges

We use Lovász's path decomposition theorem for graphs with all degrees odd and two switching lemmas of Fan. For the latter see [Botler and Sambinelli, Lemmas 6 and 7 and Definition 1](https://arxiv.org/pdf/1911.04546). Write $p(x)$ for the number of paths with endpoint $x$ in a decomposition. Restoring an omitted edge towards one endpoint means obtaining a decomposition with the same number of paths, increasing $p$ there by one and decreasing it at the opposite endpoint by one, leaving other counts unchanged. The corresponding changes add for a set of edges. The two facts needed are as follows.

* An omitted edge $xy$ can be restored towards $x$ if $p(y)$ exceeds the number of current neighbours of $x$ with endpoint count zero.
* Suppose the omitted edges to be restored form a star of $h$ edges at $v$, and every neighbour of $v$ in the graph including that star has positive endpoint count. Then a subset of at least $\lceil h/2\rceil$ of the edges, containing any one specified edge, can be restored together towards $v$.

At any application, edges omitted for future turns are absent from the ambient graph of the lemma.

Delete $E(T)$ from $G$. Every vertex has odd degree, so Lovász's theorem gives $n/2$ paths, with endpoint count one at every vertex. Process the centres in order, restoring the edges to their children. We maintain that all zero endpoint counts occur among vertices whose parent has already acted. Each centre has positive count before its turn. In fact that count is still one because its own parent, if any, comes later and all earlier restorations preserved its count.

At the current turn, every neighbour of $v$ has positive count by (1) and the invariant. Apply the star lemma, specifying a child with value $b_1$. Suppose $a\ge\lceil h/2\rceil$ edges are restored towards $v$. Its count becomes $1+a$. Restore the remaining $h-a$ edges outwards, in nonincreasing order of $b_v(w)$ of their children. At the $i$th such restoration the count at $v$ is
$$
1+a-(i-1)\ge \lceil h/2\rceil-i+2 .
$$
All vertices with count zero belong to $P_v\cup C_v$, since only the current children could newly have reached zero. The receiving child has at most $b_{i+1}$ neighbours of count zero, because a largest value was removed at the star step. The single-edge lemma therefore permits this restoration by (1). At the end $v$ has count $1+2a-h\ge1$, proving the invariant. For a root, $h$ is odd so this is at least two, and no later step changes the count. The odd-degree vertices of the original graph were untouched throughout.

For odd $n$, attach a new pendant vertex at $z$. The even graph becomes $E-z$, so the result for even order applies. The pendant edge is terminal on its path and can be removed, discarding an empty path if necessary. This proves the theorem.
