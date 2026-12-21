# Reconstruction from one regular degree and arbitrarily large girth

In *Reconstructing a channel by counting codes with highly connected auxiliaries*, the total number of codes in the strong product $AX$ was shown to determine $A$ when $X$ ranges over sufficiently connected graphs of arbitrarily large girth. Here the entire testing family can instead be restricted to a single regular degree prescribed before the girth threshold. No size grading or external numerical weights are supplied in the tests.

For $n\ge1$ take any odd integer
$$
d\ge\max(3,n^2-1).
$$

**Theorem.** Suppose $A,B$ have order at most $n$. Fix any $g\ge3$. If the total numbers of independent sets of $AX$ and $BX$ coincide for all connected simple $d$-regular graphs $X$ of girth at least $g$, then $A\cong B$.

The degree bound is sufficient. The key is to force a unique looped vertex after recovering low-degree multigraph tests by subdivision. This cancels the weights introduced by regular completion.

## 1. Regular completion

A connected graph $D$ exists of girth at least $g$ with one distinguished vertex $r$ of degree $d-1$ and every other vertex of degree $d$. To see this, first build a $d$-regular graph with sufficiently large girth by taking iterated covers starting at $K_{d+1}$. From a graph $Z$, take vertices $(x,v)$ for $x\in V(Z)$ and $v\in\mathbb F_2^{E(Z)}$, connecting $(x,v)$ to $(y,v+e_{xy})$ on every edge $xy$. This preserves degree and increases girth. Indeed a cycle projects to a nonbacktracking closed walk, and a walk no longer than the original girth must be a shortest cycle, which cannot lift closed since each of its edge coordinates flips exactly once. Take a connected component and repeat. At girth at least $g+2$, delete a vertex and match all but one of its $d$ neighbors in pairs by new edges. Distances between those neighbors after deletion are at least $g$, so no short cycle is introduced. The component of the unpaired neighbor gives $D$.

For a target $Q$ with exactly one looped vertex $o$, assumed universal, and adjacency matrix $M$, let $w_x$ be the number of homomorphisms of $D$ into $Q$ sending $r$ to a neighbor of $x$. All $w_x$ are positive. On any connected simple graph $F$ of girth at least $g$ and maximum degree at most $d$, attach $d-\deg(v)$ separate copies of $D$ at each $v$, each by one edge to its distinguished vertex. The result is a connected $d$-regular graph of the required girth. Its homomorphism count into $Q$ equals
$$
\sum_{f:V(F)\to V(Q)}
\prod_{v} u_{f(v)}
\prod_{vw\in E(F)} L_{f(v),f(w)},
\quad
u_x=w_x^d,\quad L_{xy}=\frac{M_{xy}}{w_xw_y}.
\tag{1}
$$
Each terminal contributes precisely its number of available extensions raised to the missing degree. Thus equal homomorphism counts on the regular tests imply equality of these weighted counts on graphs of maximum degree at most $d$ and girth at least $g$, including disconnected graphs by multiplication.

## 2. Elimination of the girth threshold

For a multigraph $F$ allowing loops and of maximum degree at most $d$ with loops counted twice, subdivide every edge to a path of common length $l\ge g$. A loop gives an $l$-cycle. All new internal vertices are separate, giving a simple graph of large girth. Put $D_u=\operatorname{diag}(u)$ and $P=D_u^{1/2} L D_u^{1/2}$. The count on the subdivision is (1) with each edge weight matrix replaced by
$$
D_u^{-1/2}P^l D_u^{-1/2}.
$$
This sums the internal vertices with their weights and leaves the endpoints to be weighted once. By symmetry of $P$, the result for positive $l$ is a finite linear combination of $\lambda^l$ over nonzero real numbers $\lambda$. Zero eigenvalues never contribute. Equality for every $l\ge g$ implies equality at $l=1$ by Vandermonde inversion. We now know (1) for all multigraphs of maximum degree at most $d$.

## 3. Cancelling every completion weight

For a multigraph $F$ of maximum degree at most $d$ we can now recover its ordinary unweighted homomorphism count. Indeed the test consisting of one vertex with a loop has weighted count $w_o^{d-2}$, since its image must be $o$. This determines $w_o>0$.

For each vertex $v$ of $F$ attach $d-\deg(v)$ new private leaves, giving each leaf a loop. Each leaf has degree three and must map to $o$, which is adjacent to every vertex. Thus every unweighted homomorphism of $F$ extends in exactly one way. In the weighted sum (1) every original vertex has total factor $w_x^{d-d}=1$ and every new leaf contributes $w_o^{d-3}$. Dividing out the known common factor gives the desired count. No loops or multiple edges need to be supplied to the original regular-graph observations, since they entered only after the subdivision argument.

## 4. Extracting singleton fibers with bounded degree

Let $Q_A$ have the independent sets of $A$ as vertices, with two adjacent when disjoint and anticomplete. Only the empty set has a loop and it is universal. A homomorphism from a simple graph $X$ to $Q_A$ specifies exactly the code fibers in $AX$. We therefore know that the total code counts agree for $A,B$ on all simple graphs of maximum degree at most $d$.

Take any simple graph $F$ with at most $n$ vertices. Replace each vertex $v$ by a clique of size $m_v\in\{0,1,\ldots,n\}$, joining two cliques completely for each edge. The result has order at most $n^2$, so its maximum degree is within the bound. If the result is empty use count one.

The count on this replacement equals
$$
\sum_{C\text{ independent in }AF}\prod_{v\in V(F)}m_v^{|C_v|},
$$
where $C_v$ is the fiber over $v$ and $0^0=1$. Indeed projection from the clique copies is injective on a code and preserves distinctions. Conversely every codeword in the base product has exactly the indicated number of independent choices of its lift. The degree in each variable is at most $n$. Interpolation on the grid thus recovers the coefficient of $\prod_v m_v$. This counts codes with precisely one letter per vertex, equivalently homomorphisms $F\to\overline A$.

Hence $\overline A$ and $\overline B$ have equal homomorphism counts from all simple graphs on at most $n$ vertices. Partitioning maps by the equality partition of their vertices recovers injective counts by induction on order. Partitions collapsing an edge contribute zero since the targets have no loops, and parallel edges in quotients can be merged. Testing with the two target graphs themselves gives injective homomorphisms in both directions. They have the same order and edge count, hence are isomorphic. Taking complements proves the theorem.
