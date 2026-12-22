# Radial circles and independent domination

These arguments address 154 and 418b of Ermelinda DeLaViña's [Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/). See the [statements](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/conjectures.json) and [definitions](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/definitions.json). Graphs are finite, simple and connected.

## 154 (2005). A counterexample with 73 vertices

For each center take its radial circle, the set of vertices at distance equal to the radius. Write $M,m$ for the maximum and minimum orders of these circles. The proposed lower bound for the maximum number of leaves in a spanning tree is $(1+M)/m$.

Start with the tree on $v,x,y,w,h_1,h_2,p_1,p_2$ with edges

$$
vx,\ vy,\ xw,\ xh_1,\ xh_2,\ yp_1,\ yp_2.
$$

Attach one leaf to $w$. For each $b$ in $\{h_1,h_2,p_1,p_2\}$ add eight disjoint pairs of new vertices $z,t$, each with edges $wz,zb,zt,tb$. No other edges are present.

The 65 added vertices are exactly those at distance three from $v$. Only $y$ is at distance three from $w$, with all others closer. No vertex has eccentricity at most two. Such a vertex would have to be within two steps of the leaf, leaving only the leaf, $w,x$ and the vertices of type $z$. The leaf and every $z$ are too far from $v$, while $w$ is too far from $y$ and $x$ from $p_1$. Thus the radius is three, both $v,w$ are centers, and the proposed bound is at least 66.

Suppose a connected dominating set has size at most seven. It contains $w$ because of the leaf. It contains each $b$ because otherwise each of its eight pairs needs a representative to dominate $t$. These five forced vertices leave two slots. If $x$ is missing, connecting both $h_i$ requires one vertex from each of their two groups of pairs. This leaves no slot to connect the $p_i$. The same argument with the groups exchanged forces $y$ as well. But the seven vertices now forced induce two components. Hence every connected dominating set has size at least eight. The original eight vertices form such a set.

The internal vertices of any spanning tree form a connected dominating set. Conversely the original tree extends by attaching all new vertices as leaves, choosing $b$ as parent for both members of each pair. All eight original vertices are then internal. The exact maximum is 65.

## 418b (2010). A path cover bound

Suppose the order exceeds three. Let $A$ consist of the vertices of minimum degree $\delta$, put $N(A)=\bigcup_{a\in A}N(a)$ using open neighborhoods, and let $e(X)$ count edges induced by $X$. Let $p$ be the minimum number of vertex-disjoint paths covering all vertices. We prove that the minimum size $i(G)$ of an independent dominating set satisfies

$$
i(G)\le \alpha(G[V\setminus A])+p\,e(N(A)).
$$

Put $S=N(A)\setminus A$ and $B=N(A)\cap A$. Choose a maximal independent set $J$ in $G[S]$ and extend it to a maximal independent set $I$ of the graph. We specify a tie choice below for leaves. Then $I$ dominates and $I\cap S=J$. Its part outside $A$ costs at most the independence number in the bound. Every vertex in $I\cap B$ has a neighbor in $A$, necessarily in $B$. Charge one such edge per vertex. Independence makes the edges distinct, giving a cost at most $e(B)$.

It remains to bound $U=I\cap(A\setminus B)$ by $p\,e(S)$. Every neighbor of $U$ lies in $R=S\setminus J$, and $r=|R|\le e(S)$ since every vertex of $R$ sees $J$.

If $\delta\ge2$ and $U$ is nonempty, then $r\ge2$. Along each covering path consecutive occurrences of vertices in $U$ use distinct intervening vertices of $R$, by taking the first step after each occurrence except the last. Thus $|U|\le r+p$. For $p\ge2$ this is at most $rp$. For $p=1$ equality $|U|=r+1$ would use every vertex of $R$ between consecutive occurrences. Each gap must then have just one interior vertex, as both ends of a longer gap need distinct neighbors in $R$. Neither end of the path can extend beyond the extreme occurrences, for the same lack of spare neighbors. This alternating path omits the nonempty set $J$, impossible. Thus $|U|\le r$ in this case.

If $\delta=1$, then $A$ consists of leaves, $B$ is empty and $|A|\le2p$ by counting path endpoints. This suffices for $e(S)\ge2$. When $e(S)=0$, take $J=S$, leaving $U$ empty. When $e(S)=1$, take all isolated vertices of $G[S]$ and the endpoint of its unique edge supporting more leaves, breaking ties arbitrarily. At most half the leaves can now belong to $I$, as required.

Adding the bounds proves the claim since $e(B)+p\,e(S)\le p\,e(N(A))$.
