# A linear common intersection for three longest paths

**Theorem.** In a finite simple $k$-connected graph $G$ of order $n$ with
$$
n\le k^{3/2}/10000,
$$
any three longest paths have at least $k/100$ vertices in common.

In particular, every fixed linear bound on the order in terms of connectivity suffices for all sufficiently large connectivity. The [three longest paths question](https://www.openproblemgarden.org/op/do_any_three_longest_paths_in_a_connected_graph_have_a_vertex_in_common) asks for one common vertex without the order restriction. For background see [Axenovich](https://iag.math.kit.edu/downloads/discrete-math/MA-papers/a-three-longest-paths.pdf) and [de Rezende, Fernandes, Martin and Wakabayashi](https://doi.org/10.1016/j.disc.2013.02.016).

The key point is that on a longest path, many edges must touch vertices with few exterior neighbours. Those vertices can often be paired along the path with vertices having many exterior neighbours. We show by a four-edge exchange that the paired vertices on the first side span very few edges. For three paths with small common intersection the same sets would have to span many edges.

Write $L$ for the number of vertices in a longest path. We have $L\ge k+1$ by considering an endpoint, and $k\ge10^8$ by the order hypothesis. Put $d=k/10$.

## Two exchanges on a longest path

Fix a longest path $P$ with an orientation. Call a vertex on $P$ **loose** if it has at least $d$ neighbours outside $P$, and **tight** otherwise. Let $T_P$ consist of the tight vertices consecutive on $P$ with at least one loose vertex.

First, at most $2n^2/d^2$ edges of $P$ have two loose ends. For each such directed edge $uv$ there are at least $d(d-1)$ ordered pairs of distinct exterior vertices $y,z$ with $uy,vz$ edges. The same pair cannot serve two edges $uv,u'v'$ in that order. Deleting these edges and joining $u$ to $u'$ through $y$ and $v$ to $v'$ through $z$ reverses the middle piece and adds two vertices. This works also for $v=u'$. Every other path edge touches a tight vertex, but a tight vertex without loose neighbours along the path need not belong to $T_P$. We will count the two types separately below.

For the second exchange, choose for each $u\in T_P$ a path edge joining it to a loose vertex. All chosen edges are distinct. Number the edges of $P$ in order, and write $t_i,l_i$ for the tight and loose ends of a chosen edge $i$.

We claim that
$$
e(G[T_P])\le 16L n^2/d^2. \tag{1}
$$

For each ordered pair $y,z$ of distinct exterior vertices and each prescription of two orientations (tight first or loose first), draw chords on the path edge indices in cyclic order. Draw $ik$ for $i<k$ when both edges are chosen, have the prescribed orientations respectively, and
$$
t_i t_k,\quad l_i y,\quad l_k z
$$
are edges in $G$.

Two chords cannot cross. Indeed, suppose $i<j<k<h$ with chords $ik,jh$. Cut the four path edges at those indices. Use the edges $t_i t_k,t_j t_h$ and the two paths $l_i y l_j,l_k z l_h$. To check the reconnection, number the five remaining pieces from 0 to 4 in order. The following table gives their traversal order, with T or L indicating the first end of the cuts in each of the two pairs $(i,j)$ and $(k,h)$.

| First pair | Second pair | Piece order |
|---|---|---|
| T | T | 0, 2, 1, 3, 4 |
| T | L | 0, 3, 2, 1, 4 |
| L | T | 0, 1, 2, 3, 4 |
| L | L | 0, 1, 3, 2, 4 |

Each cut end is used once, including when an intervening piece is a singleton. Thus we obtain a longer path, a contradiction. A noncrossing graph on the indices has at most $2L$ edges by triangulating the polygon. Every edge of $G[T_P]$ contributes at least $d(d-1)$ chords over the choices, and there are at most $4n^2$ choices, proving (1).

## Vertices off a longest path

Let $E_P$ be the vertices outside $P$ having at least $d$ neighbours outside $P$. We prove
$$
|E_P|\le 40n^2/k^2. \tag{2}
$$

We use fans as in [Gutiérrez's work on longest cycles](https://arxiv.org/pdf/2611.07145). Put $b=\lceil4n/k\rceil\le5n/k$. First, no path in $G-P$ has $r=8b^2$ vertices. Otherwise take such a path $W=w_1\cdots w_r$. From each $w_i$ take a fan of $k$ paths to distinct vertices of $P$, disjoint except at $w_i$ and stopping at first contact with $P$, by the fan lemma. Discard those touching another vertex of $W$. Each index retains at least $k-r+1$ paths.

Partition $P$ into consecutive blocks of at most $b$ vertices, using $\lceil L/b\rceil$ blocks. If two retained paths from $w_i$ end in one block, every index $j$ with an end there satisfies $|i-j|\le b$. Indeed for $j\ne i$ follow its path toward the block. If it meets either of the two paths, switch at first contact to that path and use the other path from $w_i$. Otherwise use either path from $w_i$. Together with $W[w_i,w_j]$ these give a path between distinct vertices in the block, internally off $P$. Its length cannot exceed the distance along $P$, by replacement.

Hence each block receives at most $(2b+1)b\le r$ ends with multiplicity if an index occurs twice, and at most $r$ otherwise. This gives $k-r+1\le\lceil L/b\rceil\le k/4+1$, impossible since $r\le200n^2/k^2<k/8$.

Let $p$ be the maximum order of an exterior path, taking (2) as immediate if $G-P$ is empty. We improve $p<r$ to $p\le 2n/k$. Take a maximum exterior path $w_1\cdots w_p$. In $G-P$ there are $p$ disjoint paths from this path to vertices of exterior degree at most $2p$, allowing trivial paths. Indeed after deleting fewer than $p$ vertices some $w_i$ survives. In its remaining component an endpoint of a longest path has remaining degree at most $p-1$, so had original exterior degree at most $2p-2$. The claim follows by Menger's theorem.

Let $A_i$ be the neighbours on $P$ of the low-degree end reached from $w_i$. Each has size at least $k-2p$. Write $I(u)=\{i:u\in A_i\}$ for $u$ in their union. For consecutive vertices $u,v$ of the union along $P$, their distance on $P$ is at least
$$
2+\max_{i\in I(u),j\in I(v)} |i-j|\ge 1+(|I(u)|+|I(v)|)/2.
$$
Indeed the disjoint paths avoid the original exterior path except at their respective starts, so replacement gives the first inequality, using just the common low-degree end for equal indices. Comparing opposite extremes of the two index sets gives the second. Summing loses at most $p$ from the two ends, hence
$$
n\ge L-1\ge \sum_i |A_i|-p\ge p(k-2p-1)\ge pk/2.
$$
Every nonempty induced subgraph of $G-P$ has minimum degree less than $p$ by taking a longest path. Thus $G-P$ has at most $np$ edges, proving (2) by the degree sum.

## Counting across three paths

Take three longest paths $P,Q,R$, identifying paths with their vertex sets in set operations. Suppose their triple intersection has size below $k/100$. Combine this intersection with $E_P,E_Q,E_R$ into a set $B$. By (2), $|B|<0.011k$.

A tight vertex on $P$ outside $B$ belongs to exactly one of $Q,R$. Indeed if it missed both, it would have fewer than $d$ neighbours outside each of the three paths, leaving at least $k-3d$ in their triple intersection. Also it cannot be tight on the other path containing it, by the same argument applied to the path it misses. These observations hold cyclically.

For each path $P$ let $S_P$ consist of all its tight vertices outside $B$. These three sets are disjoint, and each member uses two path incidences. Consequently their total size is at most $3L/2$. On any one path at most $2n^2/d^2$ edges have two loose ends. As every vertex covers at most two path edges,
$$
|S_P|\ge (L-1-2n^2/d^2)/2-|B|\ge L/2-0.012k .
$$
In particular $|S_P|\le L/2+0.024k$ by the other two lower bounds. At most $0.072k$ vertices of the union outside $B$ are in none of the three sets, by counting the unused incidences.

On $P$ the number of edges with two tight ends is at most
$$
2(|S_P|+|B|)-(L-1-2n^2/d^2)\le 0.071k,
$$
by counting incidences at tight vertices. Each tight vertex missing from $T_P$ touches such an edge. Thus $|S_P\setminus T_P|\le0.142k$ and $|S_P\cap T_P|\ge0.34L$.

Finally take $v\in S_P\cap T_P$, say $v\in Q$ and $v\notin R$. All but fewer than $2d$ of its neighbours lie in $P\cap R$. Among these, outside $B$, a vertex cannot belong to $S_Q$. To exclude $S_R$ we must also account for neighbours of $v$ that are tight on $R$ and miss $Q$. Such a neighbour has fewer than $d$ neighbours outside $R$, including $v$. We use this bound in aggregate.

Indeed write $A=S_P\cap T_P$. Each member of $A$ has at least
$$
k-2d-(0.011+0.072+0.142)k=0.575k
$$
neighbours in $A$ or the tight set of the path it misses. This subtracts $B$, the unassigned vertices, and $S_P\setminus T_P$ after restricting to the two indicated paths. Contributions from the tight sets of missed paths total at most $d(|S_Q|+|S_R|)$, counting at their ends since the contributing edges run outside their paths. Therefore
$$
2e(G[T_P])\ge 2e(G[A])\ge 0.575k\cdot0.34L-0.1k\cdot1.048L>0.09kL.
$$
This contradicts (1), since $32Ln^2/d^2\le 0.000032kL$. This proves the theorem.
