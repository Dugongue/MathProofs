# A half bound for feedback arc sets using two-step paths

Let $D$ be a finite oriented graph with no directed triangle. Its **missing graph** $H$ has the same vertices and an edge for each nonadjacent pair in $D$. Write $\gamma(D)=|E(H)|$ and let $\beta(D)$ be the minimum number of arcs whose deletion makes $D$ acyclic.

The [Chudnovsky–Seymour–Sullivan conjecture](https://www.openproblemgarden.org/op/non_edges_vs_feedback_edge_sets_in_digraphs) asks whether $2\beta(D)\le\gamma(D)$. The case of bipartite $H$ is known. The [preprint of Peng and Wu](https://doi.org/10.5281/zenodo.25034156) gives a bound of $2\gamma(D)/3$ when $H$ is triangle-free, using placements of the nonneighbours of a pivot. We use the order on these nonneighbours to match imbalances in directed two-step path counts.

## Theorem

If $H$ has girth at least five, then

$$
2\beta(D)\le\gamma(D).
$$

More generally, the same conclusion holds under the following three assumptions.

1. $H$ is triangle-free.
2. Each edge of $H$ belongs to at most one four-cycle of $H$.
3. For each edge $uv$ of $H$, at least one of the two directions between $u$ and $v$ has at most one directed two-step path in $D$.

Indeed, two paths each way would give a four-cycle of $H$ on their four internal vertices. Every pair of internal vertices from opposite directions must be nonadjacent, since either arc would close a directed triangle. Thus girth at least five suffices. The coefficient is sharp already for a directed four-cycle, whose missing graph is a matching. The unrestricted conjecture remains open here.

## Ordering around one vertex

Fix a pivot $v$. Partition the other vertices into its inneighbours $A$, outneighbours $B$ and nonneighbours $M$. No arc goes from $B$ to $A$. By assumption 1, $D[M]$ is a tournament. It is transitive since it has no directed triangle, so write $M$ in the order in which all its arcs go forward.

For $x\in M$ put

$$
A_x=\{a\in A:x\to a\},\qquad B_x=\{b\in B:b\to x\},
\qquad a_x=|A_x|,\quad b_x=|B_x|.
$$

Set $c_x=\min(a_x,b_x)$ and $g_x=|a_x-b_x|$. By assumption 3, $c_x\le1$. Call $x$ positive if $b_x>a_x$, and negative if $a_x>b_x$. Let $P$ count the vertices of $M$ with $c_x=0$.

We split $M$ into an initial segment $L$ and the remaining segment $R$, and consider the ordered parts

$$
A\cup L,\qquad \{v\},\qquad B\cup R.
$$

The number $F_v$ of backward arcs between parts is

$$
F_v=\sum_{x\in L} b_x+\sum_{x\in R}a_x.
$$

In particular a positive vertex pays an extra $g_x$ in $L$, and a negative vertex pays an extra $g_x$ in $R$, above its cost $c_x$.

Give each positive and negative vertex $g_x$ units of its sign. Scan the order, matching each negative unit to an earlier unused positive unit whenever possible. Let $\mu$ count the matched pairs of units. Split immediately after the last vertex with an unmatched negative unit, or at the beginning if none exists. Every positive unit in $L$ must already have been matched within $L$, since otherwise it was available at the last unmatched negative. All negatives in $R$ are matched by definition. Thus no match straddles the split and each matched pair contributes exactly one extra unit to $F_v$.

Consequently

$$
F_v=\sum_{x\in M}c_x+\mu,\qquad
2\mu\le\sum_{x\in M} g_x.
\tag{1}
$$

Write $m_T(x)$ for the number of nonneighbours of $x$ in $T$ when $x\notin T$, and put

$$
W_v=\sum_{y\in L}m_B(y)+\sum_{x\in R}m_A(x).
$$

We claim that

$$
\mu\le W_v+P.
\tag{2}
$$

## Paying for matches

Consider the matches in $L$, grouped by their negative endpoint $y$. Let $t$ be the number of matched units there, and let $X$ be the distinct positive vertices matched to $y$. Assume $t>0$. Then $t\le a_y-b_y$, and $x\to y$ for all $x\in X$. For each such $x$,

$$
B_x\setminus B_y\subseteq N_H(y),\qquad
A_y\setminus A_x\subseteq N_H(x).
\tag{3}
$$

For instance, if $b\to x\to y$ and $b$ does not send an arc to $y$, the reverse arc is forbidden by the triangle condition.

If $X=\{x\}$, then by (3)

$$
m_B(y)\ge b_x-b_y\ge g_x-\mathbf 1_{\{c_x=0\}}\ge t-\mathbf 1_{\{c_x=0\}},
$$

since $a_x=c_x$ and $b_y=c_y\le1$.

Now suppose $|X|\ge2$. We have $a_y\ge t\ge2$. For any distinct $x,x'\in X$, every element $a$ of $A_y\setminus(A_x\cup A_{x'})$ gives the four-cycle $v,x,a,x',v$ in $H$. These cycles share the edge $vx$, so assumption 2 allows at most one such element. Since $a_x,a_{x'}\le1$, we have $a_y\le3$.

* If $a_y=2$, then $b_y=0$ and $t=2$. By (3), $m_B(y)\ge1$, so the one unit counted in $P$ at $y$ covers the possible shortfall.
* If $a_y=3$, every two distinct vertices of $X$ must have distinct singleton sets $A_x,A_{x'}$ contained in $A_y$. Otherwise there would be at least two common omissions. In particular $b_x\ge2$ for every $x\in X$. When $b_y=0$, (3) gives $m_B(y)\ge2$, and again the unit at $y$ suffices since $t\le3$.
* The case $a_y=3$ and $B_y=\{b\}$ is impossible. Choose distinct $x,x'\in X$ and let $a$ be the unique element of $A_y$ outside their two singletons. Let $a'$ be the other element of $A_y\setminus A_x$. Both $a,a'$ miss $x$ by (3). Also $b$ misses all of $A_y$, since for every $w\in A_y$ we have $b\to y\to w\to v\to b$ and either direction between $b$ and $w$ would form a directed triangle. Hence $v,x,a,x',v$ and $x,a,b,a',x$ are distinct four-cycles of $H$ sharing the edge $xa$, a contradiction.

In the singleton case a shortfall is possible only if $c_x=0$ and $t=g_x$, which uses all units at $x$. Thus no positive vertex is charged twice. Negative vertices are charged at most once by the grouping. This proves the desired bound for matches in $L$. Reversing all arcs and reversing the order interchanges the two sides and proves the same bound for matches in $R$, since the grouping argument uses only the order of the endpoints of each match and the unit capacities. The two sides have disjoint vertices, proving (2).

## Summing over pivots

Let $J_v$ count missing pairs between $A$ and $B$. The number of missing pairs crossing the ordered parts is $U_v=|M|+J_v+W_v$. By (1) and (2),

$$
\begin{aligned}
|M|+\tfrac12\sum_{x\in M}(a_x+b_x)+W_v-2F_v
&=P+\tfrac12\sum_{x\in M}g_x+W_v-2\mu\\
&\ge P+W_v-\mu\ge0.
\end{aligned}
$$

Each directed two-step path with nonadjacent ends contributes once to $J_v$ at its middle vertex and once to the sum of $a_x+b_x$ at each endpoint pivot. Hence

$$
\sum_v J_v=\tfrac12\sum_v\sum_{x\in M(v)}(a_x+b_x).
$$

Summing the preceding inequality gives $\sum_v U_v\ge2\sum_v F_v$. Some pivot therefore has $2F_v\le U_v$.

All three assumptions are inherited by induced subgraphs. Induct on the order of $D$, with the cases of at most one vertex immediate. Use the selected pivot and apply induction in each of the two outer parts. Deleting the internal feedback sets and the crossing backward arcs leaves an acyclic graph, since every remaining crossing arc goes forward. The internal missing pairs together with the $U_v$ crossing missing pairs account for $\gamma(D)$ exactly, giving the claimed bound.

## Allowing two paths in both directions

Retain assumptions 1 and 2 alone. Let $q(D)$ count the missing pairs with at least two directed two-step paths each way. Then

$$
\beta(D)\le \frac{\gamma(D)}2+\frac{q(D)}6.
$$

To prove this, note that a pair counted by $q(D)$ has exactly two paths each way. A third path in either direction would give a copy of $K_{2,3}$ in $H$ on internal vertices, contradicting assumption 2. Consequently, at any pivot the vertices with $c_x>1$ have $a_x=b_x=2$. They carry no units and never occur as endpoints of matches. The proof of (1) and (2) therefore applies unchanged.

Let $q_v$ count these exceptional vertices at pivot $v$. In the pivot sum the term $P$ from $|M|-\sum_x c_x$ becomes $P-q_v$. Since $\sum_v q_v=2q(D)$, this gives

$$
\sum_v (2F_v-U_v)\le 2q(D).
$$

Write $D_1(v),D_2(v)$ for the induced digraphs on the outer parts and put

$$
Q_v=q(D)-q(D_1(v))-q(D_2(v)).
$$

Each pair counted in $q(D)$ disappears from the two subproblems for at least six distinct pivots. These include its two endpoints and the four internal vertices of the paths, since pivoting at any internal vertex puts the two endpoints in opposite outer parts. No new pair can qualify in an induced subgraph. Thus $\sum_v Q_v\ge6q(D)$ and some pivot satisfies $2F_v\le U_v+Q_v/3$. Induction on the two outer parts now gives $2\beta(D)\le\gamma(D)+q(D)/3$.

In particular the sharp half bound still holds if $q(D)\le2$, by integrality. It also holds whenever $2q(D')<|V(D')|$ for every nonempty induced subgraph $D'$. In that case the sum of the integer differences $2F_v-U_v$ is strictly less than the number of pivots at each induction step, so a pivot with $2F_v\le U_v$ always exists.
