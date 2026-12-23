# Few extra induced edges on paths and cycles with a varying tolerance

Wang [1] established the order of the extremal function for cycles with fewer chords than vertices, answering [Erdős problem 642](https://www.erdosproblems.com/642) negatively. The qualitative fixed-fraction construction for arbitrarily large minimum degree and girth also appears in [2]. We adapt Wang's Section 5 to obtain a bound uniform in the fraction and graph order, imposing the path condition simultaneously.

Use $F_0(x)=2^{x^2}$ and $F_{i+1}(x)=F_i^{\circ x}(x)$ on positive integers, where the superscript denotes iteration. Put

$$
p=A(n)=\max(\{1\}\cup\{k\ge2:F_k(k)\le n\}),\qquad
t=\lceil\log_2(1/\varepsilon)\rceil.
$$

**Theorem.** For all sufficiently large $n$ and all $0<\varepsilon\le1$, some simple bipartite graph on $n$ vertices has

$$
\Omega\left(n\max\left\{1,\frac{p}{\log_2 p+t}\right\}\right)
$$

edges, with an absolute constant. On every nonempty simple path or simple cycle with $w$ vertices, the induced subgraph has strictly fewer than $\varepsilon w$ edges in addition to those of the path or cycle.

For each fixed $B>0$ the choice $\varepsilon=A(n)^{-B}$ therefore gives extremal order $\Theta_B(nA(n)/\log A(n))$ by the upper bound of [1].

## Parameters and induction

Put $D=\lfloor p/(100(\log_2 p+t))\rfloor$. If $D<32$, a tree suffices since the ratio in the theorem is then below 3200. Otherwise use

$$
C_k=k^2+3k-3,\quad
\tau_k=\varepsilon(1/2+k/(4D)),\quad \eta_k=\varepsilon k/(16D),
$$

$$
K=\lceil4(C_D+2)/\varepsilon\rceil,\quad
h=\lceil\log_2(K+1)\rceil,\quad a_k=(k-1)(2h+2).
$$

Write $e(W)$ for the induced edge count on $W$. Use two bounds.

* Local sparsity $(r,\sigma)$ means $e(W)\le(1+\sigma)|W|-1$ for $1\le|W|\le r$.
* The path bound at level $k$ means $e(W)\le(1+\tau_k)|W|+C_k b$ whenever $W$ is covered by $b$ vertex-disjoint paths, including singletons.

Both persist in induced subgraphs. We use Wang's matching lemma [1, Lemma 5.2] in the following form. For integers $m,u$ with $m\ge1$ and $u$ above an absolute threshold, take two disjoint graphs of combined order at most $um$, maximum degree at most $u$ and local sparsity $(m/u,\sigma)$. Equal specified vertex sets of size at least $m/u$ can be perfectly matched across the graphs so that deleting at most $F_0(u)/2$ vertices of the second set gives local sparsity $(m/F_0(u),\sigma+1/u)$.

Take $X_*$ to be the larger of the threshold and $2^{(D+t+10)^5}$. For $1\le k\le D$, integers $R\ge2$, $X\ge\max(X_*,8R)$ and $M\ge H=F_{a_k}(X)$, we construct a bipartite graph with the following properties.

* There are $M$ right vertices of degree $k$ and between one and $M/R$ left vertices.
* Maximum degree is at most $H$, local sparsity is $(M/H,\eta_k)$ and the path bound holds at level $k$.

For $k=1$ partition the right side into groups of at most $2R$ vertices using $\lceil M/(2R)\rceil$ groups and give each group its own center. A forest satisfies both bounds.

## Combining pieces

At level $k\ge2$ start with independent vertices $Z$. Attach successive disjoint bipartite pieces by matchings from their right sides into subsets $Z_i$ of $Z$. Write $u_i$ for their positive left sizes, with $u_{i+1}\le u_i/2$. Each piece before attachment has right degrees at most $k-1$ and the preceding path bound. Require in the graph just before step $i$ that the vertices of $Z_i$ have pairwise distances greater than $K$ and that local sparsity holds with parameters $(8DC_k u_i/\varepsilon,\eta_k)$.

To prove the new path bound, fix $W$ with a cover by $b$ paths. Choose the last $j$ with $8DC_k u_j/\varepsilon\ge |W|$, or zero if none. Later pieces have total left size $U\le\varepsilon|W|/(4DC_k)$. Remove their vertices from $W$. At most $2U$ removed right vertices use a cover edge internal to their piece. Each other removed right vertex must be an endpoint since it has at most one edge to $Z$. Thus the edge loss is at most $2k(U+b)$. The remaining path count is at most $b'=b+U$, since each deleted segment separating two retained runs uses a deleted left vertex. For $j=0$ the retained vertices are independent, giving the bound directly.

Otherwise split the remainder into the portion $W_1$ in piece $j$ and the older portion $W_0$. Cut the paths at the matching between them. Each old run flanked by two cuts joins distinct attachment vertices and uses more than $K$ vertices. Thus there are at most $b'+|W_0|/K$ runs in $W_1$ and $2b'+|W_0|/K$ in $W_0$. Spacing along each old run bounds the number of attachment vertices there by one plus its size divided by $K$. Consequently at most $2b'+2|W_0|/K$ matching edges are induced. The two bounds yield

$$
\begin{aligned}
e(W)&\le(1+\eta_k)|W_0|+(1+\tau_{k-1})|W_1|\\
&\quad +(C_{k-1}+2)(b'+|W_0|/K)+2k(U+b)\\
&\le(1+\tau_{k-1})|W|+C_k(b+U).
\end{aligned}
$$

Here $C_k=C_{k-1}+2+2k$ and $(C_{k-1}+2)/K\le\varepsilon/4<\tau_{k-1}-\eta_k$. The increment in $\tau_k$ absorbs $C_kU$.

## Budget and spacing

Let $m=\lfloor M/(2R)\rfloor$ and $|Z|=m$. In each of $3R$ rounds partition $Z$ recursively to depth $h$, visiting children in order, completing a child before the next. Each leaf $S$ supplies a new piece with $|S|$ right vertices before deletions. Maintain an integer $x$ starting at $X$. At an internal node reserve the update $x\mapsto F_0^{\circ2}(x)$ before its children and allow at most $F_0(x)$ children using the old value. At a leaf the update is $x\mapsto F_{a_{k-1}+1}(x)$.

If a child costs at most $F_i$, the whole node costs at most $F_{i+2}$, because

$$
F_i^{\circ F_0(x)}(F_0^{\circ2}(x))\le F_{i+2}(x).
$$

Indeed two applications of $F_{i+1}$ suffice, the first reaching at least $F_0^{\circ2}(x)$ and the second allowing at least $F_0(x)$ iterations. Thus a round costs at most $F_{a_k-1}$ and all intermediate values are bounded by $T=F_{a_k-1}^{\circ(3R)}(X)$. As $3R+1\le X$, we have $T^2\le H\le M$, so $m\ge T$.

Maintain maximum degree and cumulative deletions at most $x$, local sparsity $(m/x,\sigma)$ starting at $\sigma=\eta_{k-1}$, and node size at least $m/x$ upon entry. At an internal node color its vertices so that each class has pairwise distances greater than $K$ in the current graph. Use $\ell=(x+1)^{K+1}\le F_0(x)$ classes, more than the maximum degree of the distance conflict graph. The inequality follows from $x\ge X_*$ and $K=O(D^2 2^t)$. We can give every class at least $v=\lfloor |S|/(2\ell)\rfloor$ members for node set $S$. If one class is deficient, at most $\ell v$ vertices lie in classes of size at most $v$ and fewer than $\ell v$ have a conflict with that class. Move an eligible vertex from a larger class and repeat. The budget gives $m\ge F_0^{\circ2}(x)$, hence $v\ge m/(4x\ell)\ge m/F_0^{\circ2}(x)$. This proves the size invariant.

On entry at depth $j$ the distances exceed $D_j=\min(K,3(2^j-1))$. This holds at the root. For a child, old paths between its vertices are long by coloring. Any new path using earlier children has an old initial and final segment from the endpoints to vertices in earlier children of the same parent. Each segment has length at least $D_j+1$ and there are at least two new edges. Thus its length exceeds $D_{j+1}$. At depth $h$ this gives the required spacing.

## Leaf step and conclusion

At a leaf let $Y=F_{a_{k-1}}(8x^2)$. The leaf update dominates $F_0(xY)$ because $Y\le F_{a_{k-1}}^{\circ2}(x)$ and $xY\le F_{a_{k-1}}^{\circ3}(x)$. Hence $m\ge F_0(xY)$, in particular $|S|\ge m/x\ge Y$. Invoke induction with parameters $(R',X',M')=(x^2,8x^2,|S|)$. Pad its left side with isolated vertices to $\lfloor m/x^2\rfloor$. These positive sizes at least halve at successive leaves since updates at least double $x$. The gluing radius satisfies $8DC_k m/(\varepsilon x^2)\le m/x$.

Apply the matching lemma with $u=xY$ to $S$ and the new right side. Both graphs have the required radius since $|S|/Y\ge m/(xY)$ and $\sigma\ge\eta_{k-1}$. Total order is at most $(3R+2)m$ by the round partitions and geometric decrease of padding sizes. Maximum degree is at most $xY$. Delete only the specified new right vertices and increase $\sigma$ by $1/(xY)$. The update dominates both $Y+1$ and $x+F_0(xY)/2$. The sum of coefficient increases is at most $2/X\le\varepsilon/(16D)$, as needed. The surviving pieces satisfy the preceding gluing argument.

At the end the left size is at most $m+2m/X^2\le M/R$. At least $3Rm-T>M$ right vertices survive with degree $k$. Keep exactly $M$ of them. Since $m/T\ge M/H$ by $H\ge T^2$ and $T\ge 4R$, this proves the induction.

Finally $h\le2\log_2 D+t+6$, so $a_D+1\le p$ by the choice of $D$. Use $R=2$, $M=\lfloor n/2\rfloor$ and $X=F_0^{\circ2}(p)$. Since $t\le p$ in the case $D\ge32$, $X\ge X_*$ for sufficiently large $p$. Also $H^2\le F_{a_D}^{\circ4}(p)\le F_p(p)\le n$. In particular $M/H>4(C_D+1)/\varepsilon$ for large $p$, since $1/\varepsilon\le 2^p$. For paths or cycles on $w\le M/H$ vertices local sparsity leaves at most $\eta_D w$ extra edges. For larger $w$ a one-path cover gives at most $3\varepsilon w/4+C_D+1<\varepsilon w$ extra edges. Padding to $n$ vertices with isolated vertices preserves the $DM$ edges and proves the theorem.

## References

1. X. Wang, [Cycles with many chords: an inverse Ackermann bound](https://arxiv.org/abs/2612.28629), especially §5, Lemmas 5.2–5.3 and Proposition 5.1.
2. [Linear chord fraction](https://itsdavis.com/solved-conjectures/results/linear-chord-fraction/), on the question of Draganić and Girão.
