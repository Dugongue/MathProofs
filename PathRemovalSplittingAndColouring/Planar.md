# Induced acyclic sets from face imbalance and alternating arcs

Albertson asked whether every planar oriented graph on $n$ vertices has an induced acyclic subgraph of order at least $n/2$. The [constructions of Knauer, Valicov and Wenger](https://arxiv.org/abs/1504.06726) show the fraction would be sharp. We give two sufficient conditions, one suited to many directed faces and one to few. The general question remains open here.

Write $\alpha_{\rm ac}$ for the largest order of an induced acyclic subgraph. Work with orientations of finite simple plane graphs. For the first result take a triangulation of the sphere. Fix an orientation of the sphere and traverse each face with its interior on the left. Give the face charge $s_f$ equal to zero for a directed triangle, and otherwise equal to the number of forward arcs minus the number of backward arcs. Thus a transitive triangle has charge $+1$ or $-1$.

## A cut condition for two acyclic classes

**Theorem 1.** Suppose for every set $X$ of faces
$$
\left|\sum_{f\in X}s_f\right|\le \delta |\partial X|,\qquad 0\le\delta\le1/2,
\tag{1}
$$
where $\partial X$ consists of edges incident with exactly one face of $X$. Then the vertices split into two acyclic sets. Moreover
$$
\alpha_{\rm ac}\ge \left\lceil\frac{2-\delta}{3}n\right\rceil .
$$
The same conclusions hold for any spanning subdigraph.

Orient the dual edge of each arc from its left face to its right face. There are signed values $z_e$ on the dual edges of absolute value at most $\delta$ with net outflow $-s_f$ at every face. Indeed (1) for all faces gives total charge zero. Replace each dual edge by two opposite arcs of capacity $\delta$, add a source feeding negative-charge faces with capacity one each, and join positive-charge faces to a sink with capacity one each. For a cut having precisely the faces $X$ on the source side, the capacity minus the number of negative faces is $\delta|\partial X|+\sum_{f\in X}s_f$. Max-flow min-cut gives saturation and subtracting opposite flows gives the required signed values.

Assign to each primal arc the increment $x_e=(1+z_e)/3$. On a transitive face the signed sum of increments is zero, while on a directed face it is $+1$ or $-1$. Consequently every closed walk has integral signed sum, by summing faces on one side of each simple cycle and decomposing closed walks. Starting from any root, integration modulo one therefore gives phases $\phi(v)$ in $\mathbb R/\mathbb Z$ with
$$
\phi(v)-\phi(u)=x_{uv}\pmod 1,\qquad 0<(1-\delta)/3\le x_{uv}\le (1+\delta)/3.
$$

Take a half-open circular interval of length $(2-\delta)/3$. In the linear order starting at its left endpoint, every induced arc goes forward. A backward arc would require a phase drop of $1-x_e\ge (2-\delta)/3$, impossible in the interval. Averaging over translates proves the bound. Two complementary half-open semicircles both fit, giving the partition.

The coefficient at zero discrepancy is sharp. In an octahedron orient the complete tripartite graph with parts of size two cyclically between parts. Every face is directed and an acyclic set can meet only two parts.

### Concrete families

* With at most two transitive faces, $\alpha_{\rm ac}\ge\lceil5n/9\rceil$. Indeed the total charge is divisible by three, by cancellation of contributions from opposite sides of each edge before discarding directed faces. Thus it is zero. Every nontrivial boundary has at least three edges, since it is a nonempty even subgraph of a simple graph. Use $\delta=1/3$.
* With exactly four transitive faces and no separating triangle the two-class conclusion holds. The total charge is an even multiple of three of magnitude at most four, hence zero. A boundary of size at least four suffices at $\delta=1/2$. A boundary of size three is a facial triangle and separates one face from the rest, since the dual is connected and the two sides of the triangle are face-connected. Its discrepancy is at most one.
* Arbitrarily many defects are allowed. If opposite charges can be paired by two dual paths per pair with all these paths edge-disjoint, then each separated pair costs two boundary edges. This proves (1) with $\delta=1/2$. More generally any routing of unit demands between opposite charges with congestion at most $\delta$ suffices, allowing split flows.

## A bound for sparse directed faces

Now let $D$ be a connected plane orientation on $n\ge3$ vertices with $m$ edges. At each vertex $v$ let $a_v$ be half the number of changes between incoming and outgoing arcs around $v$ in cyclic order. Put $A=\sum_v a_v$. Let $p$ be the maximum number of pairwise arc-disjoint directed triangles, including nonfacial ones.

**Theorem 2.** We have
$$
n-\alpha_{\rm ac}\le
\min\left\{\left\lfloor A/3\right\rfloor,\left\lfloor(A+p)/4\right\rfloor\right\}.
$$
In a triangulation with $t$ directed faces, $A=n-2+t$. In particular Albertson's bound holds if $t+p\le n+2$. When every triangle is facial, this becomes
$$
2t-\nu\le n+2,
$$
where $\nu$ is the matching number of the dual graph induced by the directed faces.

By [Dreyer, Pinlou and Valicov, Theorem 5](https://arxiv.org/pdf/2605.12279), a minimum directed feedback vertex set has size at most the maximum size of a normal packing. Such a packing consists of arc-disjoint directed cycles whose union alternates incoming and outgoing arcs in cyclic order at every used vertex. An alternating subsequence of a cyclic sequence has length at most its number of changes, so the packing uses at most $A$ arcs. If it has $q$ cycles, it uses at least $3q$ arcs and at least $4q-p$, proving the inequalities.

In a triangulation every directed face contributes three alternating corners and each transitive face contributes one. Thus $2A=2n-4+2t$. If every triangle is facial, a packing of directed triangles corresponds to an independent set in the indicated dual graph. This dual subgraph is bipartite by the two possible directions of a directed face, since adjacent directed faces traverse their common edge oppositely in the face boundary convention. Hence $p=t-\nu$ by König's theorem. This also holds for the three-vertex triangulation, where the same directed triangle can be represented by either of its two faces if cyclic.

For example, when every triangle is facial and the directed faces admit a perfect matching in the dual subgraph, $t\le 2(n+2)/3$ suffices. No charge balance is required for this second method.
