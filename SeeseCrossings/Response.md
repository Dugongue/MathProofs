# A three-point test using only the change of a determinant

This test needs neither a supplied order of the linkage nor access to the entries of its inverse. It uses the change of a bit under a second modification. All determinants are binary.

Take a [minimal linkage](../SeeseLinks/Critical.md) of order $k$ with internal set $I$, mixed matrix $P$ and internal inverse block $N$ as in [the symplectic description](Geometry.md). For three distinct internal points define
$$
 R(z;i,j)=\det(P+E_{ij}+E_{ji})+
             \det(P+E_{ij}+E_{ji}+E_{zz}),
$$
where $E_{ab}$ changes the entry at row $a$ and column $b$. The semicolon separates the distinguished point from the unordered pair. Equivalently this is the mixed second difference at $P$ in the edge and diagonal directions. The two omitted determinant terms cancel by diagonal freedom.

**Theorem.** Suppose a fixed ordinary MSO predicate, with one assignment of its unary parameters per linkage, agrees with $R$ on the triples of a subset $J\subseteq I$ missing at most $ck$ internal points. Any choice of the initial diagonal is allowed. Then a fixed matching procedure supplies partial matchings of size tending to infinity with $k$ on restrictions of the terminal shores. Its formulas are independent of $c$.

In fact, for each center $z$ it suffices to supply a subset of the positive pairs in its link on $J$ forming a connected graph on the nonisolated vertices of that link whenever the link is nonempty. The procedure need not know which positive pairs were omitted.

## The mixed difference

By the determinant lemma for a two-entry update,
$$
 \det(P+E_{ij}+E_{ji})
  =(1+N_{ij})(1+N_{ji})+N_{ii}N_{jj}
  =1+N_{ij}+N_{ji}.
$$
Indeed $N$ is strictly triangular in a linear extension. The same holds on changing the diagonal at $z$, which replaces $N$ by $N+Ne_z e_z^\top N$. Hence
$$
 R(z;i,j)=N_{iz}N_{zj}+N_{jz}N_{zi}.
$$
View $N_{ij}=1$ as the arc $j\to i$. On $J$ the link at each $z$ is the complete bipartite graph between its in-neighbors and out-neighbors. The two sets are disjoint. This describes the bit solely in terms of directed two-step paths, with their direction forgotten. For the weaker version first complete each supplied connected bipartite link by taking all pairs in opposite color classes. Connectivity and existence of a proper two-coloring separating a given pair are MSO tests with $z$ fixed. This restores the full link.

## Recovering directions from unsigned tests

Call a point mixed if its link is nonempty. Among the vertices of $J$, mark the nonmixed ones with a nonempty outgoing set as sources. Call all other nonmixed points sinks. These are external unary choices. A point in the source set has a zero row in $N[J,J]$, and a sink has a zero column. We may omit **all** nonmixed points from the reconstructed matrix, while still using them in link queries.

On the mixed points the undirected support graph is supplied. A pair $z,i$ is an edge exactly if some $j$ in $J$ satisfies $R(z;i,j)=1$. At a mixed center two incident edges have opposite local directions precisely when their other ends are related in the link there. Restrict this rule to edges between mixed points. In each nontrivial connected component of this restricted graph, mark a vertex with only outgoing edges within the component. Such a vertex exists by acyclicity. Only one additional unary mark is needed for all components.

These data supply the correct orientation. Here are details that avoid quantification over edge sets. For the queried edge $uv$ take an induced path from the marked vertex to the nearer endpoint in the component, with all path vertices avoiding the other endpoint. A shortest path to the two-element set has this property. The formula only needs some induced path to one endpoint avoiding the other. Such a path can be selected by a vertex set, connectivity and the endpoint and internal degree tests, with a singleton path allowed. Starting at the mark the first path edge points forward. Store on each noninitial path vertex a bit saying whether its entering path edge points forward along the path. At an internal vertex, the next bit stays the same exactly when the neighboring path vertices are in opposite classes of its link. This follows because a forward step enters the vertex and the next forward step leaves it. Predecessor and successor on the chosen path are definable by separation from its marked start. At the final endpoint use the same rule with the queried edge as the next edge. If the endpoint was the mark the edge points outwards. Every accepted choice gives the true orientation by induction. Thus the orientation uses ordinary MSO on vertices alone.

## Rank of the omitted part

Write $b=|I\setminus J|$. Since $AN+QD=1$ in the [block notation](Geometry.md), the rank of $N$ is at least $|I|-k$. Deleting $b$ rows and columns gives
$$
 \operatorname{rk}N[J,J]\ge |J|-k-b .
$$
Hence at most $k+b$ rows and at most $k+b$ columns of this matrix can vanish. There are at most $2(k+b)$ nonmixed points. In particular the external source and sink marks above are unnecessary. Just keep the mixed points, recognized by the link test.

Let $C$ be the recovered directed matrix, zero elsewhere on $I$. It differs from $N$ only in rows and columns meeting at most $2k+3b$ points. Therefore
$$
 \operatorname{rk}(C+N)\le4k+6b,\qquad
 \operatorname{rk}(1+AC)\le5k+6b .
$$
The [approximate inverse theorem](../SeeseLinks/Sparse.md) gives the conclusion. $\square$

## Exact characterization in a nonuniversal host

Bounded clique-width of the host is equivalent to the existence of a fixed response test and a constant $c$ as above for every induced minimal linkage of the host, with fresh unary parameters per linkage. For the reverse implication it suffices to have a successful linkage for each equal-size disjoint pair in arbitrarily large fully linked terminal sets of the original graphs.

Indeed unbounded rank-width gives such terminal sets by [the terminal theorem](../SeeseTransfer/Terminals.md). Each pair admits an induced minimal linkage by deletion. The matching procedure and terminal synchronization contradict nonuniversality. Conversely in bounded width the bipartite matrix $P$ is a bounded-width interpretation with unary marks for the shores, interior and diagonal. Inverse entries can be supplied simultaneously by [the two-mark linear-system argument](Errors.md), solving $Px=e_j$ with a specified variable bit. The mixed difference identity then supplies $R$ exactly, without omissions.

In the [simultaneous linkage reduction](../SeeseLinks/Tower.md) one may accordingly add any fixed finite list of proposed response predicates to the tests before choosing the matching failure size. For any subsequently chosen $h$, all sufficiently large inherited orders $k$ in the resulting family resist those predicates even with $hk$ omitted vertices and freely chosen initial diagonal. This is a criterion for a positive solution. The determinant notation by itself supplies no ordinary MSO predicate for the response.
