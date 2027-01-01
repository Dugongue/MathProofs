# Isolation versus packing in maximal outerplanar graphs

**Theorem.** Every maximal outerplanar graph $G$ satisfies $\iota(G)\le\rho(G)$. This answers the third question in [Boyer, Goddard and Henning, §7](https://arxiv.org/pdf/2606.18172#page=18).

A packing consists of vertices pairwise at distance at least three, and $\rho$ is the largest size. Say a selection of vertices dominates its closed neighborhood and covers an edge if it dominates at least one endpoint. The minimum size of a selection covering every edge is the isolation number $\iota$.

A maximal outerplanar graph on at least three vertices is a triangulated polygon. Indeed a cut vertex in an outerplane embedding would allow an extra edge between consecutive branches along the outer face, and a bounded face of size greater than three would allow a diagonal. Root the polygon at a boundary edge $ab$. Allow also the degenerate polygon consisting of that edge. In what follows **interior** means every vertex except the two root endpoints.

## Four simultaneous bounds

Let $P$ be the largest size of an interior packing. Write $p_a$ for the maximum when neighbors of $b$ are forbidden and $p_b$ when neighbors of $a$ are forbidden. Write $p$ when neighbors of both are forbidden. Removing one restriction increases the maximum by at most one, since a packing contains at most one neighbor of a given vertex. Call $a$ forced if every interior packing of size $P$ contains a vertex within distance two of $a$, and similarly for $b$.

We prove four assertions by induction. A cost counts vertices selected in addition to any preselected ones. Further selections may include boundary vertices.

1. With both endpoints preselected, all edges can be covered at cost at most $p$.
2. With $a$ preselected, all edges can be covered at cost at most $p_b$, and symmetrically for $b$. If $p_a=p_b=P=p+1$, either single preselection suffices at additional cost at most $p$.
3. If $p_a=p_b=p<P$, all edges with both endpoints interior can be covered at cost at most $p$.
4. At cost at most $P$ one can cover every edge except possibly $ab$ and simultaneously dominate every forced endpoint.

All hold for a single edge since neither endpoint is forced. For the induction let $abc$ be the triangle at the root and $X,Y$ the two subpolygons rooted at $ac,bc$ respectively.

## Combining packings

Set $m=p(X)+p(Y)$ and define increments by

$$
\begin{aligned}
(l,x,L)&=(p_a(X)-p(X),\,p_c(X)-p(X),\,P(X)-p(X)),\\
(r,y,R)&=(p_b(Y)-p(Y),\,p_c(Y)-p(Y),\,P(Y)-p(Y)),\\
(U,A,B,Z)&=(p-m,\,p_a-m,\,p_b-m,\,P-m).
\end{aligned}
$$

The four lower-case increments are zero or one. We have $\max(l,x)\le L\le1+\min(l,x)$ and likewise for $r,y,R$. The following relations suffice.

$$
\begin{aligned}
U&=\max(x,y),\\
A&=\max(L,l+y),\qquad B=\max(R,r+x),\\
\max(L+r,l+R)&\le Z\le\max(L+r,l+R,1).
\end{aligned}
$$

Distances within a subpolygon do not change because its attachment is an edge. Interior packings in opposite subpolygons conflict only when both contain a neighbor of $c$, their only possible common neighbor across the two sides. If $c$ is omitted, at least one side must therefore forbid its neighbors. Taking the better of these two choices gives the displayed maxima. For example, for $p_a$, the right side must also avoid neighbors of $b$, giving the two increments $L$ and $l+y$. Packing $c$ itself is possible only for the unrestricted maximum, and then neither side can contain a neighbor of either endpoint of its own root. This gives the upper bound $m+1$ for that option.

## Proof of assertions 1 and 2

For assertion 1, when $U=1$ select $c$ and use assertion 1 in both children. Otherwise use assertion 2 with $a$ and $b$ preselected on their respective sides. The cost is at most $m+U$.

For assertion 2 suppose $a$ is preselected. When $x=1$, select $c$ and apply assertions 1 and 2 in $X,Y$ respectively at cost at most $m+1+r\le m+B$. When $x=0$, use assertion 2 in $X$ and assertion 4 in $Y$, costing at most $m+R\le m+B$. The possible exception $bc$ is covered because $a$ dominates $c$. In both cases $ab$ is covered.

For the stronger bound suppose $A=B=Z=U+1$.

* If $x=y=0$, then $L=R=1$ and $l=r=0$ by the bounds on $Z$. Use assertion 2 in $X$ with $a$ preselected and assertion 3 in $Y$. Both $b,c$ are already dominated by $a$, so this costs at most $m$.
* If $x=1,y=0$, then $A=2$ forces $L=2$, so $Z=2$ forces $r=0$. Hence $R\le1$ and $B\le1$, impossible. Interchanging the sides excludes the reversed case.
* If $x=y=1$, select $c$. For $r=0$ the first construction costs at most $m+1$. For $r=1$ the bounds $Z=2$ and $A=2$ imply $L\le1$ and $l=1$, whence $R\le1$. Thus $r=y=R=1$, so the stronger inductive assertion 2 in $Y$ with $c$ preselected saves one vertex. Together with assertion 1 in $X$ the cost is at most $m+1$.

## Proof of assertion 3

Suppose $A=B=U<Z$. If $U=0$, then $L=R=0$. Assertion 4 in each child costs at most $m$ in total, and the exceptions touch $a$ or $b$. If $x=y=1$, the equations force $l=r=0$ and $L,R\le1$, contradicting $Z>1$. In the remaining case take $x=1,y=0$ by symmetry. Then $r=0$, $L,R\le1$ and $Z>1$ forces $l=R=1$. Consequently $l=x=L=1$. Select $c$ and use the stronger assertion 2 in $X$ and basic assertion 2 in $Y$, at total cost at most $m+1$.

## Proof of assertion 4

If $P>p$ and $p_b<P$, select $a$ and use the basic bound in assertion 2, already proved at the parent. Reverse the roles if $p_a<P$. Otherwise $p_a=p_b=P=p+1$ since one relaxation adds at most one. Select $a$ and use the stronger bound. In each case both endpoints are dominated.

It remains to treat $P=p$. If $Z\ge1+l+r$, select $c$ and apply assertion 2 in both children at cost at most $m+1+l+r$. Otherwise $Z=l+r$ by the lower bound on $Z$, forcing $L=l$ and $R=r$. If $x=1$, then $L=l=x=1$, so selecting $c$ and using the stronger assertion 2 in $X$ and basic assertion 2 in $Y$ costs at most $m+1+r=P$. The case $y=1$ is symmetric. All these selections dominate both endpoints.

We are left with $x=y=0$, hence $Z=U=0$ and $l=L=r=R=0$. Use assertion 4 in both children. At least one child forces its endpoint $c$. Otherwise maximum interior packings in both children staying at distance at least three from $c$ combine with $c$ into a packing of size $m+1$, impossible. Thus $c$ is dominated and the two possible exceptions $ac,bc$ are covered.

If $a$ is forced in the parent, it is forced in $X$. Indeed a maximum interior packing in $X$ staying at distance at least three from $a$ could be combined with a packing counted by $p(Y)=P(Y)$. The latter avoids neighbors of both $b,c$ and therefore stays at distance at least three from $a$. This would contradict forcedness in the parent. The same holds for $b$, which finishes the induction.

## The root edge

Apply assertion 4 to the whole polygon. If $ab$ is covered we are done since $P\le\rho(G)$. Otherwise $a$ is undominated and therefore not forced. A maximum interior packing staying at distance at least three from $a$ can be enlarged by $a$, giving $\rho(G)\ge P+1$. Selecting $a$ covers the remaining edge within that bound. The cases of at most two vertices follow directly.
