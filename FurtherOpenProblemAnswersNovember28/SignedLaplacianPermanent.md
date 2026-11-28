# The permanent of a signed graph Laplacian

[MathOverflow 269925](https://mathoverflow.net/questions/269925) asks for
an analogue of Bapat's permanent bound for signed graph Laplacians. The
same sharp bound holds for every signing. It admits a weighted version
and a finite expansion over spanning unicyclic multigraphs.

## Statement

Let $G=(V,E)$ be a nonempty connected simple graph. Give each edge
$e$ a positive real weight $w_e$ and a sign $\sigma_e\in\{1,-1\}$.
The signed Laplacian $L_\sigma$ has diagonal
$\sum_{e\ni v}w_e$ at $v$ and off-diagonal entry
$-\sigma_e w_e$ across an edge $e$. If $\mathcal T$ is its set of
spanning trees, then
$$
 \operatorname{per}(L_\sigma)\ \ge\
 2\sum_{T\in\mathcal T}\left(\prod_{e\in T}w_e\right)
                         \left(\sum_{e\in T}w_e\right).
$$
Thus for unit weights $\operatorname{per}(L_\sigma)\ge
2(|V|-1)\tau(G)$. For $|V|\ge2$, equality holds exactly for stars
and triangles whose three edge signs have product $+1$. This extends
[Bapat's unsigned bound](https://doi.org/10.1016/0024-3795(86)90124-2).

## Proof

Orient every edge arbitrarily, and let $B$ be the real matrix whose
column for $e=(v,u)$ is $\sqrt{w_e}(\mathbf e_v-\sigma_e\mathbf
e_u)$. Then $L_\sigma=BB^\mathsf T$. For $|V|=n$, an edge
multiplicity vector $\alpha$ with $\sum_e\alpha_e=n$ determines an
$n\times n$ matrix $B_\alpha$ by repeating column $e$ exactly
$\alpha_e$ times. Expansion gives
$$
 \operatorname{per}(BB^\mathsf T)
   =\sum_{\alpha:\,\sum_e\alpha_e=n}
       \frac{\operatorname{per}(B_\alpha)^2}{\prod_e\alpha_e!}.
 \tag{1}
$$
Indeed, expand each chosen entry of $BB^\mathsf T$ as a sum over edges.
For a function $f:V\to E$ selecting one edge per row, the remaining
permutation sum is $\operatorname{per}(B_\alpha)$ with
$\alpha_e=|f^{-1}(e)|$. The sum of the other products over functions
with these multiplicities is $\operatorname{per}(B_\alpha)/\prod_e
\alpha_e!$, since each such function is represented by that many
permutations of the labeled copies of the edge columns.

Fix a spanning tree $T$ and an edge $e$ of $T$. Take $\alpha$
to consist of the edges of $T$ with $e$ repeated. Every vertex
off the endpoints of $e$ is forced to take the edge pointing
towards $e$ in any nonzero permanent term. This follows by
recursively deleting leaves away from $e$. At the remaining two
vertices the two copies of $e$ can be assigned in either order.
Those two products agree, since the copies are identical, and their
absolute value is $\sqrt{w_e\prod_{f\in T}w_f}$. The term of (1) is
therefore $2w_e\prod_{f\in T}w_f$. The multiplicities uniquely identify
$(T,e)$, so the bound follows from (1).

## All contributions and equality

View any multiset $\alpha$ as a spanning multigraph. A nonzero
product from the permanent assigns every vertex to one incident edge
copy and uses all copies exactly once. In each component the numbers
of vertices and edge copies must therefore agree. Such a connected
component has exactly one cycle. Its off-cycle vertices are forced
to take their parent edges, and its cycle has two possible assignment
directions, including the length-two cycle consisting of two copies
of one edge. On a cycle $C$ the ratio of the signs of the two
products is $(-1)^{|C|}\prod_{e\in C}\sigma_e$, with repetitions
counted. They cancel if this ratio is $-1$ and add otherwise.

Consequently (1) is exactly a sum over spanning multigraphs with one
cycle in each component, obtained by choosing edge copies of the
underlying graph, subject to
$$
                         (-1)^{|C|}\prod_{e\in C}\sigma_e=1
$$
for every cycle. Each of those terms is
$4^c 2^{-d}\prod_e w_e^{\alpha_e}$, where $c$ is its number of
components and $d$ is its number of doubled edges. Each doubled
edge is a length-two cycle, so all other edges have multiplicity
one.

If the underlying graph contains two disjoint edges, extend them
to a spanning tree and remove an edge on the path joining them.
Doubling one of the original designated edges in each of the two
components produces a further positive term of (1). Thus equality
requires the graph to have no two disjoint edges. A connected
simple graph with at least two vertices and pairwise intersecting
edges is a star or a triangle. A graph with only one edge is a
star. Otherwise, choose two distinct edges sharing a vertex.
Any edge avoiding that vertex must join their other endpoints.
The resulting triangle excludes any further edges.

A star contributes only a spanning tree with one edge doubled.
A triangle contributes the same tree terms and, additionally,
its three-edge cycle precisely when the cycle sign product is
$-1$. This proves the stated equality characterization.
