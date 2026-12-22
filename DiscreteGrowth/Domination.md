# Two domination bounds from Written on the Wall II

We address 302 (March 2007) and 392d (January 2010) in Ermelinda DeLaViña's [Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/). See the [statements](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/conjectures.json) and [definitions](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/definitions.json). All graphs are finite, simple and connected with more than two vertices.

## 302 fails by an unbounded additive amount

A total dominating set meets the open neighborhood of every vertex, including its own members. Write $\gamma_t$ for its minimum size. Put

$$
e(v)=\#\{w:d(v,w)\text{ is even}\},\qquad L(v)=\alpha(\overline G[N_{\overline G}(v)]).
$$

Thus $L(v)$ measures the largest clique in $G$ among vertices different from and nonadjacent to $v$. The proposed bound is

$$
\gamma_t(G)\le\min_v e(v)+\#\{v:L(v)=\max_w L(w)\}.
$$

For each $k\ge4$ take a clique $Q$ on $q$ and the $2k$ vertices $a_i,b_i$ for $1\le i\le k$. Add a root $v$ and four fresh vertices $p_i,r_i,x_i,y_i$ per index. Add precisely the edges

$$
vp_i,\quad p_iq,\quad p_ir_i,\quad r_ix_i,\quad r_iy_i,\quad r_ia_i,\quad x_ia_i,\quad y_ib_i .
$$

The distance layers after the root are all $p_i$, then $q$ and all $r_i$, then all $a_i,b_i,x_i,y_i$. Thus the graph is connected and $e(v)=k+2$. Every vertex outside $Q$ has degree at most $k$, so $Q$ is the unique largest clique. Only $v$ misses all of $Q$ among vertices outside it. Hence $L$ has a unique maximizer.

Each disjoint block $\{p_i,r_i,x_i,y_i,a_i,b_i\}$ contributes at least two vertices to every total dominating set. Omitting $r_i$ forces both $a_i,b_i$ to dominate $x_i,y_i$. Including $r_i$ requires a neighbor of $r_i$, all of which lie in the block. Conversely choose every $r_i$, together with $p_1$ and $a_2,\ldots,a_k$. The selected pairs dominate one another, the root sees $p_1$, the clique sees selected clique vertices and every remaining vertex outside it sees its $r_i$. Thus $\gamma_t=2k$, while the proposed right side is at most $k+3$. The first member has 26 vertices and gives $8>7$.

## 392d follows from a stronger matching bound

Write $N(S)$ for the union of open neighborhoods and $\mu(X)$ for the matching number of $G[X]$. A 2-dominating set gives each vertex outside it at least two neighbors inside it. Let $\gamma_2$ denote its minimum size. For leaves $P$, supports $S=N(P)$, $W=N(S)$ and $U=V\setminus(W\cup S)$, we have

$$
\gamma_2(G)\le |P|+\mu(V)+\mu(U).
$$

This implies 392d since $P$ is contained in the minimum degree class and $U\subseteq V\setminus N(N(P))$. The improvement is strict whenever there are no leaves, since the proposed bound adds the size of the nonempty minimum degree class to twice the matching number in that case.

**Proof.** Take all leaves and supports, and the set $X$ of endpoints of a maximum matching on $U$. The sets $P,S$ are disjoint by connectedness and the order assumption. The remaining vertices are $I=U\setminus X$ and $R=W\setminus(P\cup S)$. There are no edges within $I$ by maximality.

On $I\cup R$ keep every edge between $I$ and $R$, then add edges within $R$ until the resulting spanning bipartite subgraph $B$ is maximal subject to bipartiteness. Every vertex having a neighbor in the residual graph has a neighbor in $B$, since an edge incident to an isolated vertex can always be added while preserving bipartiteness.

Add a minimum vertex cover of $B$ to our selection. Each omitted vertex of $I$ has all its neighbors selected, since every residual edge at it belongs to $B$. Each omitted vertex of $R$ already sees a support. If it has a residual neighbor, it sees a selected vertex through $B$ as well. Otherwise all its neighbors are selected. In both all-neighbors cases the degree is at least two because every leaf was taken.

By König's theorem the cover costs $\nu(B)$, the matching number of $B$. Match every support to one of its own leaves. These edges, the matching with endpoints $X$, and a maximum matching in $B$ are pairwise vertex-disjoint across the three groups. Consequently

$$
|S|+\mu(U)+\nu(B)\le\mu(V).
$$

The selection costs $|P|+|S|+2\mu(U)+\nu(B)$, proving the claim.
