# Distinct weights on a spanning tree determine the graph

## Theorem

Let $G$ be a finite nonempty simple graph, and let $\ell:L\to E(G)$ be an injection of a finite set of edge labels. Give $\ell(i)$ weight $w_i$ for each $i\in L$, and give every unmarked edge weight $1$. Write $A_G(\mathbf w)$ for the resulting symmetric weighted adjacency matrix and set
\[
P_{G,\ell}(t,\mathbf w)=\det(tI-A_G(\mathbf w))
  \in\mathbb Z[t,(w_i)_{i\in L}].
\]
If the marked edges of $G$ contain a spanning tree, this polynomial determines $(G,\ell)$ up to a label-preserving isomorphism. More precisely, if $(G',\ell')$ is any finite nonempty simple graph with the same set of distinct edge labels and $P_{G,\ell}=P_{G',\ell'}$, there is an isomorphism carrying $\ell(i)$ to $\ell'(i)$ for every $i$. This includes the case of exactly $n-1$ marked edges on a spanning tree of an $n$-vertex connected graph.

For a convention in which an indeterminate $x_i$ is added to the two entries of $tI-A_G$ on the $i$th edge, use $w_i=1-x_i$. This invertible substitution gives the same conclusion.

## Proof

The degree in $t$ gives the common number $n$ of vertices. Write $H$ for the spanning subgraph of $G$ consisting of the marked edges and $H'$ for its counterpart in $G'$. The first step reconstructs $H$ even if its connectivity is unknown.

In the determinant expansion, a permutation with $k$ nonfixed vertices contributes a term of degree $n-k$ in $t$ if every chosen off-diagonal entry is nonzero. A permutation cycle of length $r\geq 2$ contributes the negative of the product of the adjacency weights on its steps. Indeed, its sign is $(-1)^{r-1}$ and its $r$ matrix entries each carry a minus sign. Thus a transposition on a marked edge $i$ contributes $-w_i^2$. Each of the two orientations of a simple graph cycle of length at least three contributes the same negative product, using each of its edge weights once.

For distinct edge labels $i,j$ and $n\geq4$, the coefficient of $t^{n-4}w_i^2 w_j^2$ is $1$ if their edges are disjoint and $0$ if they meet. Using a marked variable twice forces the permutation to use both directions of its edge, hence to transpose its endpoints. Disjoint marked edges give exactly one product of two transpositions with all other vertices fixed. Meeting edges cannot both be transposed by a permutation. For $n\leq3$, any two distinct edges meet because a disjoint pair needs four vertices. Thus the polynomial gives the incidence relation on pairs of distinct marked edges for every $n$.

For distinct labels $i,j,k$ and $n\geq3$, the coefficient of $t^{n-3}w_iw_jw_k$ is $-2$ if their edges form a triangle and $0$ otherwise. A permutation moving exactly three vertices consists of one 3-cycle on those vertices. It must use these three edges and can do so in exactly the two orientations of their triangle. For $n\leq2$ no such triple exists.

Now take an incident pair $i,j$ of marked edges. Let $S(i,j)$ contain $i,j$ and any other marked edge incident with both whose label triple with $i,j$ does not form a triangle. This is exactly the set of marked edges at the common vertex of $i$ and $j$. An edge meeting both without using their common vertex must join their other endpoints, which forms a triangle. Conversely, a third edge using their common vertex belongs to the same star, and three distinct edges using that vertex cannot form a triangle. Every vertex of degree at least two in $H$ appears as one of these stars. Distinct such vertices give distinct star sets because at most one edge can be incident with both.

Construct a vertex for each distinct star set, and make each marked edge incident with the vertices for the stars that list that edge. When a marked edge has fewer than two such endpoints, attach a separate new leaf for each missing endpoint. This recovers all the nonisolated vertices and edges of $H$, including a one-edge component, which gets two leaves. Add isolated vertices until the vertex count is $n$. This construction works with no marked edges and for $n\leq3$ as well. It gives a label-preserving isomorphism $H\to H'$ because both determinants recover exactly the same data. Since $H$ contains a spanning tree, $H'$ is consequently connected too, with no extra isolated vertices. When $n=1$ the recovered vertex is already the entire graph in each case.

Suppose now that $n\geq2$. Identify the two marked graphs through the recovered isomorphism. Take any pair of distinct vertices $a,b$ not joined by a marked edge. In $H$, choose a simple marked path
\[
a=v_0,\ v_1,\ \ldots,\ v_r=b
\]
with edges labelled $i_1,\ldots,i_r$. Here $r\geq2$ because $a,b$ have no marked edge. Consider the coefficient
\[
[t^{\,n-r-1}w_{i_1}\cdots w_{i_r}]\,P_{G,\ell}.
\]
Any contributing permutation moves exactly $r+1$ vertices. Using the $r$ path edges with exponent one forces the permutation to move all of $v_0,\ldots,v_r$, so these are exactly its nonfixed vertices. Each internal path vertex has two incident chosen path edges and must have one incoming and one outgoing step. The path edges therefore all have a consistent direction, either from $a$ to $b$ or from $b$ to $a$. One step remains and must join the final endpoint back to the initial endpoint. If $ab$ is an edge, it is unmarked by hypothesis and both orientations contribute $-1$ to the coefficient. If $ab$ is absent there is no contributing permutation. The coefficient is therefore $-2$ precisely when $ab$ is an edge of $G$, and zero otherwise. The same path and coefficient test apply to $G'$. This recovers every unmarked edge and extends the marked-graph isomorphism to a label-preserving isomorphism of the full graphs. $\square$

## Source and status

JustThinking asks which edges it suffices to label in [MathOverflow 247416](https://mathoverflow.net/questions/247416/colored-graph-characteristic-polynomial). Chris Godsil's answer treats the characteristic polynomial with a single modified edge or vertex. For related spectral formulas, see Godsil, Sun and Zhang, [Cospectral graphs obtained by edge deletion](https://arxiv.org/abs/2302.03854). The reconstruction above is a direct permutation-expansion proof. This note gives an informal proof.
