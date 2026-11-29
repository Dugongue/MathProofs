# Distinct weights on a tree missing one vertex determine the graph

## Theorem

Let $G$ be a finite simple graph with $n\geq2$ vertices. Distinctly label some of its edges so that a connected component of the marked subgraph has $n-1$ vertices. Give marked edge $i$ the indeterminate weight $w_i$ and give each unmarked edge weight $1$. Then the polynomial
\[
P_G(t,\mathbf w)=\det(tI-A_G(\mathbf w))
\]
determines $G$, together with its edge labels, up to label-preserving isomorphism among all finite simple graphs. The competitor uses the same set of labels, once per label, and is otherwise arbitrary.

In particular one may mark the $n-2$ edges of a tree spanning all but one vertex. Every connected graph has such a tree, obtained by removing a leaf from a spanning tree. For $n=2$ this uses no labels.

## Proof

The degree in $t$ gives $n$. For $n=2$, the ordinary characteristic polynomial distinguishes the two possible graphs. Suppose $n\geq3$. Denote the vertex set of the marked component of size $n-1$ by $U$ and the unique vertex outside it by $z$. No marked edge is incident with $z$.

First recover the marked subgraph and the graph induced on $U$. The marked-subgraph reconstruction in [Distinct weights on a spanning tree determine the graph](MarkedSpanningTreeReconstruction.md) applies to any marked subgraph, including its isolated vertices. The coefficient of $t^{n-4}w_i^2w_j^2$ for different labels detects disjoint marked edges when $n\geq4$, and no such disjoint pair can exist for $n=3$. The coefficient of $t^{n-3}w_iw_jw_k$ for three different labels detects marked triangles. These data recover the stars of size at least two and then recover the remaining leaf endpoints and isolated vertices. Thus any competitor with the same polynomial has exactly the same marked subgraph up to label-preserving isomorphism, including its singleton vertex outside $U$.

For any distinct $a,b\in U$ with no marked edge between them, take a simple marked path $Q$ in $U$ from $a$ to $b$ with length $r$. Write $W_Q$ for the product of its distinct edge variables. The coefficient $[t^{n-r-1}W_Q]P_G$ is $-2$ if $ab$ is an unmarked edge and $0$ if it is absent. Indeed, a contributing determinant permutation moves exactly the $r+1$ path vertices. Every internal path vertex forces the incident path edges to have compatible directions. The $r$ path steps therefore form a consistently oriented path, and the only possible remaining step closes that path directly. Its two orientations both contribute $-1$. This recovers all edges of $G[U]$.

It remains to recover the neighbor set $N(z)\subseteq U$. The coefficient of $t^{n-2}$ with no marked variables is minus the total number of unmarked edges. Each possible term is one unmarked transposition. Subtracting the known number of unmarked edges in $G[U]$ therefore determines $|N(z)|$.

For any distinct $a,b\in U$, use a simple marked path $Q$ from $a$ to $b$ of length $1\leq r\leq n-2$. It may consist of the single marked edge $ab$. The exponent $n-r-2$ is nonnegative. Consider
\[
[t^{n-r-2}W_Q]P_G.
\]
A contributing permutation moves the $r+1$ path vertices and exactly one additional vertex $q$. When $r\geq2$, the internal path vertices again force a consistent orientation. When $r=1$, the single chosen step already has a direction. The two remaining steps must go from the final endpoint to $q$ and then to the initial endpoint. A direct closing step would leave the additional vertex by itself, which cannot form a nontrivial permutation cycle. The closing edges are both unmarked, since their marked variables would alter the required monomial. Conversely, each $q$ outside the path that joins both endpoints by unmarked edges gives the two orientations of a cycle, each contributing $-1$. Thus the coefficient is $-2$ times the number of such $q$.

The recovered graph on $U$ determines all eligible $q\in U$. Subtracting their contribution leaves $-2$ if $a,b\in N(z)$ and $0$ otherwise. This reconstructs all two-element subsets of $N(z)$. Their union gives $N(z)$ when it has size at least two. If its known size is zero there is nothing to reconstruct.

Suppose finally that $N(z)=\{a\}$. If $n=3$, the two vertices of $U$ are joined by the single marked edge, and interchanging those vertices preserves that label. Consequently either possible attachment produces isomorphic marked graphs. For $n\geq4$, for each marked edge $i$ use the coefficient
\[
[t^{n-4}w_i^2]P_G.
\]
A term of this coefficient transposes the endpoints of $i$. Its only two other moved vertices must be transposed using an unmarked edge disjoint from $i$. Each such edge contributes $1$. Subtracting the known unmarked edges disjoint from $i$ inside $U$ leaves $1$ if the sole external edge $az$ is disjoint from $i$, and $0$ otherwise. Thus these coefficients recover the set of marked edges incident with $a$. In a connected simple graph on at least three vertices, two distinct vertices cannot have the same incident-edge set. If their sets were equal, both sets would consist of their shared edge, which would be an entire two-vertex component. Hence the attachment vertex is determined.

Each step uses only the common polynomial and the recovered marked core. This gives a label-preserving isomorphism of the full graphs. $\square$

## A tree missing two vertices can fail

Take the path $1-2-3-4$ with its edges labelled $1,2,3$ in path order. Form a six-vertex tree $G_1$ by attaching separate unmarked leaves at vertices $1,3$. Form $G_2$ by attaching them at vertices $2,4$. Labels are attached to edges, so any label-preserving isomorphism must fix the two vertices where consecutive labelled edges meet. It must then fix the other path endpoints as well. The different locations of the added leaves prevent such an isomorphism.

Both weighted characteristic polynomials are
\[
t^6-(2+w_1^2+w_2^2+w_3^2)t^4
  +(1+w_1^2+w_2^2+w_3^2+w_1^2w_3^2)t^2.
\]
To see this, every nontrivial cycle of a contributing permutation on a tree must be a transposition. A single edge gives the negative of its squared weight. The two unmarked edges are disjoint, each marked edge is disjoint from exactly one unmarked edge, and the only disjoint pair of marked edges consists of edges $1$ and $3$. These are all the two-edge matching contributions. There is no three-edge matching. A matching containing both unmarked edges would require the two remaining core vertices to be adjacent. They are $2,4$ in one graph and $1,3$ in the other. A matching containing at most one unmarked edge would have to use both outer marked edges, which already cover all core vertices. Consequently the theorem cannot be extended by replacing the size of the connected marked component from $n-1$ to $n-2$.

## Source and status

This strengthens the spanning-tree reconstruction response to [MathOverflow 247416](https://mathoverflow.net/questions/247416/colored-graph-characteristic-polynomial), where JustThinking asks which edges it suffices to label. This note gives an informal proof.
