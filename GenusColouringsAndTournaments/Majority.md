# Majority colouring by weighted cuts and cyclic recolouring

Let $D$ be a finite loopless digraph with opposite arcs allowed and no parallel arcs. A majority colouring gives each vertex the colour of at most half its out-neighbours. The [majority three-colour conjecture](https://arxiv.org/abs/1608.03040) asks for three colours on every such digraph. We give sufficient conditions, including a criterion allowing equality in a local cut estimate. The general question remains open here.

Write $d_v=d^+(v)$ and $h_v=\lfloor d_v/2\rfloor+1$. Call an arc single if its reverse is absent. Denote by $I_v$ the tails of single arcs entering $v$, and by $B_v$ the neighbours joined to $v$ in both directions.

## A degree condition

**Theorem 1.** Suppose
$$
d_v+|I_v|\le 3h_v
$$
at every vertex. From the vertices of strict inequality follow single arcs, reaching a set $S$ that includes the starting vertices. If $S=V(D)$ then there is a majority colouring from arbitrary three-element lists. For the common palette of three colours it also suffices that $D-S$ contain no directed cycle of length congruent to one modulo three.

For example, suppose the indegrees and outdegrees all equal $k$, and every vertex has at least
$$
r=2k-3(\lfloor k/2\rfloor+1)
$$
reciprocal neighbours. If every weak component of the single arcs, including isolated vertices, has a vertex with more than $r$ reciprocal neighbours, the list conclusion holds. Indeed the single arcs form a balanced digraph, so each weak component is strongly connected by summing degrees over a source component. For $k=5$ the condition allows one reciprocal neighbour at every vertex except one per such component, where two suffice. There is no upper bound on the order.

## Weighted version

Give each vertex a positive real weight $w_v$. Require
$$
d_v w_v+\sum_{u\in I_v}w_u+\sum_{u\in B_v}\max(0,w_u-w_v)
\le 3h_v w_v. \tag{1}
$$
Let $Z$ consist of the vertices of equality. Form a digraph $F$ on $Z$ by keeping all single arcs there and keeping a reciprocal arc $u\to v$ only if $w_u\ge w_v$.

**Theorem 2.** If $Z$ is empty there is a majority colouring from arbitrary three-element lists. For a common palette it suffices that there exist signs $\epsilon_v\in\{-1,1\}$ on $Z$ such that for every directed simple cycle $C$ of $F$ and every $a\in C$,
$$
\sum_{v\in C\setminus\{a\}}\epsilon_v\not\equiv 0\pmod 3. \tag{2}
$$
In particular all signs can be positive when $F$ has no cycle of length one modulo three.

**Proof.** On the underlying simple graph put weight $w_u$ on a single arc $u\to v$ and $\max(w_u,w_v)$ on the edge of a reciprocal pair. The left side of (1) is the weighted degree. Minimize the weight of monochromatic edges. This is a weighted cut argument in the spirit of [Anholcer, Bosek and Grytczuk](https://arxiv.org/abs/1608.06912).

At a vertex $v$ the cost of its current colour is at most the average cost over its list, which is at most $h_v w_v$ by (1). If $v$ violates the majority condition it already pays at least this much on its outgoing edges. Thus $v\in Z$, all three choices tie, and there are exactly $h_v$ matching out-neighbours. Every matching edge comes from an outgoing arc of edge weight exactly $w_v$. This proves the list assertion for $Z$ empty.

For a common palette identify the colours with residues modulo three. Recolour a violating vertex $v$ by adding $\epsilon_v$. This preserves minimum cost, so all preceding observations continue to hold. If another vertex $u$ becomes violating, it has just gained a matching out-neighbour $v$, so $u\to v$ belongs to $F$. Its colour before its own repair, provided it stays violating until then, is the new colour of $v$.

Use the following recursive rule. Repair a violating vertex by this recolouring and make a list of all other vertices that have just changed from satisfying to violating. For each in turn, if it still violates the condition, repair it recursively before continuing the list. The recoloured vertex itself becomes satisfactory since its other two colours together occurred on at most $d_v-h_v<h_v$ out-neighbours.

A pending list entry must be cancelled as soon as that vertex becomes satisfactory, even if it later violates the condition again. A fresh violation then gets a fresh entry. In particular a child in the recursion has kept its colour since its parent recoloured.

No vertex can appear twice on the active recursion stack. Consider the first such repetition, on a segment
$$
v_0,v_1,\ldots,v_{m-1},v_m=v_0.
$$
The reverse arcs around this segment form a directed simple cycle of $F$. Let $c_i$ be the colour at entry to the corresponding call. Then $c_{i+1}=c_i+\epsilon_{v_i}$ modulo three. Moreover $c_m=c_0+\epsilon_{v_0}$, since any intervening recolouring of $v_0$ would have repeated it on the stack earlier. Subtracting contradicts (2) with $a=v_0$.

The recursion therefore has bounded depth and finite branching. Start a top-level call at any violating vertex. When it returns every violation created during that call has been repaired or cancelled, and the original vertex is satisfactory. Indeed each new violation has a list entry which cannot be passed over while that violation persists. Thus the number of violations drops strictly after each top-level call, proving the result.

## Propagating strict inequalities

To deduce Theorem 1 start with all weights one. Whenever there are single arcs from strict vertices into equality vertices, decrease the weights of **all** currently strict vertices by the same sufficiently small positive amount. Their inequalities stay strict by continuity. At every equality vertex the left side can only decrease, and decreases strictly if there is a single arc entering from a strict vertex. Its right side is unchanged. Iterating at most the number of vertices makes all of $S$ strict. Theorem 2 now applies since $F$ is a subdigraph of $D-S$.

The boundary between strict and equal vertices matters in this argument. The strict vertices can participate in arbitrary directed cycles. Only a cycle made entirely of potential causes of new violations enters the recursion proof.
