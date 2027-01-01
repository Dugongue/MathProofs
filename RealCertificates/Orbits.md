# A transition at four for sums over graph and tensor symmetries

Let $G$ be a finite simple graph on $N$ vertices. Define the weighted sum

$$
Z_G(W)=\sum_{\pi\in\operatorname{Aut}(G)}\prod_{i=1}^N W_{i,\pi(i)}.
$$

When the true vertex orbits are supplied, the following statements hold.

* If every orbit has size at most three, one can evaluate $Z_G$ in deterministic polynomial time over the reals for arbitrary $W$.
* There is a uniform family $G_m$ of connected bipartite graphs of maximum degree three, on $N=O(m^3)$ vertices, with orbits of size at most four and automorphism group $(\mathbb Z/2)^{m^2}$. The real permanent of an arbitrary $m\times m$ matrix is recoverable by polynomially many nonadaptive evaluations of $Z_{G_m}$ and polynomially many real arithmetic operations. All queries may have symmetric positive semidefinite, doubly stochastic weights of rank exactly two satisfying $|NW_{ij}-1|<2^{-N}$.
* The same sum is realized by the full three-factor general linear stabilizer of an explicit real tensor of format $N\times N\times (N+1)$, modulo the scalar kernel. Every class has a unique representative consisting of permutation matrices. Its action on the first factor gives the weights above.

At rank one, $W=ab^\top$ gives $|\operatorname{Aut}(G)|\prod_i a_i b_i$. In the hard family even the group order and a basis of involutions are available by construction. The cost in question is that of aggregating weights over witnesses. Ordinary graph and tensor isomorphism decisions on these self-comparisons are constantly true.

## Small orbits

Between two different orbits the bipartite adjacency matrix has constant row sums and constant column sums, by transitivity on each side. Unequal sizes at most three are coprime, so the matrix is constant. For equal sizes at most three, every nonconstant matrix is a perfect matching or its complement.

Link the orbits across each such nonconstant matrix and remember the corresponding matching. On a connected component of these links, a permutation of one orbit forces every other permutation by transport along matchings. Try all at most six initial permutations and check consistency around cycles and preservation of internal edges. Every surviving assignment extends by the identity elsewhere because all cross-component matrices are constant. Conversely every graph automorphism occurs by these choices since the true orbits are invariant. Sum the products of weights within each component and multiply the answers. This also works when generators are supplied, since one finds the orbits by reachability.

## The graphs

Assume $m\ge 2$. Put $V=[m]\times[m]$ in lexicographic order. Two distinct cells conflict if they share a row or column. The conflict graph has degree $d=2(m-1)$. Use the following vertices and edges.

First construct a graph $H_m$.

1. Make a path of vertices $p_v$ indexed by $V$ in order. Attach a leaf to the last vertex. Make a disjoint triangle, join one of its vertices to the first $p_v$, and attach a leaf to a second triangle vertex.
2. Join a new vertex $r_v$ to each $p_v$. At $r_v$ attach two disjoint paths of $d$ new vertices each, indexed by $b=0,1$. In each path label the vertices $x_{v,e}^b$ by the incident conflicts $e$, ordered by the other endpoint. Attach a leaf to the last vertex of each path.
3. Join a new vertex $a_{v,e}^b$ to each $x_{v,e}^b$. For each conflict $e=\{v,w\}$ with $v<w$, put four new vertices $y_e^{bc}$ for $b,c\in\{0,1\}$, each adjacent precisely to $a_{v,e}^b$ and $a_{w,e}^c$.

This gives $5+4m^2+6m^2d$ vertices and maximum degree three. The triangle is unique, since the rest is built from a tree by adding degree-two vertices whose two neighbors are nonadjacent. The triangle is fixed pointwise by the degrees and the attached leaf. Outside it, the degree-two vertices are exactly the $y$ vertices.

Delete the triangle, its attached leaf and all the $y$ vertices, retaining the original degrees as labels. The remaining tree is rooted at the first $p_v$, distinguished by its former neighbor in the triangle. At each $p_v$ the subtree rooted at $r_v$ has the same size $s=1+2(2d+1)$. The other child has a larger subtree if the path continues, and is a leaf at the last step. This fixes the whole path and all $r_v$. At each $r_v$ only the two paths can interchange. Along a path the next vertex, when present, has descendants, whereas the attached $a$ vertex has none. At the last step the two pendant vertices are distinguished by original degrees one and three. Thus a path interchange forces all its attachments. Each such choice independently extends, uniquely, by its action on the two indices of every $y$. Write $S\subseteq V$ for the cells whose paths interchange.

Obtain $G_m$ by subdividing every edge of $H_m$ once. Its bipartition is unique up to interchange by connectivity, and the original side contains a vertex of degree three while the new side consists of degree-two vertices. Thus every automorphism descends to an automorphism of $H_m$ and every such automorphism extends uniquely. Each original edge is affected by at most two cell bits, so the new orbits also have size at most four. This proves the group and orbit assertions, with $N=|V(G_m)|=O(m^3)$.

The same argument applies at every subsequent subdivision since every descendant edge is still controlled by at most two bits. After $k\ge 1$ rounds the girth is $3\cdot 2^k$ and the order is $\Theta(m^3 2^k)$. For any fixed $0<\varepsilon<1$, taking $k=\lceil C\log_2 m\rceil$ with an integer $C\ge 3(1-\varepsilon)/\varepsilon$ gives girth $\Omega(N^{1-\varepsilon})$ at polynomial cost. The reductions below apply unchanged with zero vector entries on all subdivision vertices.

## Recovering the permanent

For a real vector $u$ let $J$ denote the all-ones matrix and put

$$
F(u)=Z_{G_m}(J+uu^\top).
$$

At each cell assign the first vertices of the two attached paths the values $1,z_v$ respectively. At a conflict, assign the four vertices in order $00,01,10,11$ the values $1,0,0,-1$. Assign zero elsewhere except on the leaf originally attached to the triangle, whose value balances the sum to zero.

Divide $F$ by the contribution $D(u)=\prod_i(1+u_i^2)$ of the identity. The leaf is fixed and cancels. Swapping the two paths at $v$ contributes a relative factor

$$
q(z_v)=\frac{(1+z_v)^2}{2(1+z_v^2)}
=\frac12+\frac{z_v}{1+z_v^2}.
$$

On a conflict the relative factor is $1$ if neither endpoint swaps, $1/4$ if exactly one swaps, and zero if both swap, since in the last case $00$ maps to $11$. Each conflict-free set $S$ meets exactly $d|S|$ conflicts in one endpoint. Hence

$$
\frac{F(u)}{D(u)}
=\sum_{S\ \mathrm{conflict\text{-}free}}4^{-d|S|}\prod_{v\in S}q(z_v).
$$

Given $X=(X_v)$, set $z_v=h(tX_v)$, where $h(s)$ is the truncation through degree $m$ of the formal solution $h=s(1+h^2)$ with zero constant term. Each coefficient is determined by lower ones. Then $q(h(s))=1/2+s\bmod s^{m+1}$. Conflict-free sets have size at most $m$, and those with equality are exactly the permutation matrices. Thus

$$
\operatorname{per}(X)=4^{dm}[t^m]\frac{F(u(t))}{D(u(t))}.
$$

Both numerator and denominator have degree at most $2Nm$, and $D(u(0))>0$. Interpolate the numerator at $2Nm+1$ distinct integers, compute the denominator directly, and divide truncated series. All operations are polynomial in $m$.

For every vector $u$ needed for this interpolation, write $B=1+\sum_i u_i^2$ and choose $N+1$ distinct numbers

$$
a_j=\frac{j}{(N+2)2^N B},\qquad 1\le j\le N+1.
$$

Query $W=(J+a_j uu^\top)/N$. Since $u$ is centered and nonzero, these matrices are doubly stochastic, positive semidefinite and of rank two. The inequality $|u_i u_k|< B$ gives the required strict entry bound. Multiplying each answer by $N^N$ and interpolating the polynomial $Z_{G_m}(J+a uu^\top)$ of degree at most $N$ at $a=1$ recovers $F(u)$. All query points depend only on $X$ and $m$.

## Real tensors with exactly these symmetries

Let $A$ have zero diagonal and off-diagonal entries $2$ on edges of $G_m$, $1$ elsewhere. Use the ordered slices $E_{11},\ldots,E_{NN},A$ as the tensor $T_m$. Under $P\otimes Q\otimes R$, the first two factors act on matrices by $M\mapsto PMQ^\top$. A pair $(P,Q)$ admits a stabilizing $R$ exactly when it preserves the slice span, and then $R$ is unique, the inverse transpose of the induced matrix in the slice basis. This follows by comparing coefficients of the independent slices.

The only rank-one lines in the slice span are the diagonal coordinate lines. Indeed choose an edge $ij$ and two further distinct vertices $k,l$ such that $il,kj,kl$ are nonedges. These choices exist since degrees are at most three and $N\ge 69$. The minor on rows $i,k$ and columns $j,l$ of any diagonal matrix plus $cA$ equals $c^2$. Consequently $P e_i=p_i e_{\pi(i)}$ and $Q e_i=q_i e_{\pi(i)}$ for a common permutation $\pi$ and nonzero scalars.

Preservation of the last slice modulo diagonals now reads

$$
p_i q_j A_{ij}=c A_{\pi(i),\pi(j)}\qquad(i\ne j)
$$

with $c\ne 0$. For any $i,k$, choose $j$ distinct from both and adjacent to neither in the original graph or its pullback by $\pi$. At most $2+4\cdot 3$ vertices are excluded. Both equations give $p_i q_j=p_k q_j=c$. Thus $p_i$ is constant, and by symmetry $q_j$ is constant. Their product is $c$, so $\pi$ preserves adjacency. Conversely each graph automorphism acts by the same permutation on the first two factors and by its extension fixing the last slice on the third. The remaining freedom is precisely $(pI,qI,(pq)^{-1}I)$. This proves the full stabilizer assertion. The same proof works over the complex numbers.

Equivalently the tensor sum can use the canonical first factor $P$ of each class and the polynomial weight $\prod_i(P^\top W^\top)_{ii}$. Indeed $(P^\top W^\top)_{ii}=W_{i,\pi(i)}$. No additional markings or subgroup restrictions on the tensor stabilizer are required.

## Consequences for exact verification

Use the real arithmetic model and take inputs $(m,W,Y)$ with $m$ in unary. Require the weight conditions above and $Y=Z_{G_m}(W)$. The graph of this function belongs to $\mathrm{PAR}_{\mathbb R}$ by summing over $m^2$ independent bits in parallel. The indexing of the graphs and the local actions is polynomial-time uniform. The weight conditions are polynomial-time testable, for example by symmetry, row sums, entry bounds, minors of orders two and three, and trace greater than one. For a symmetric stochastic rank-two matrix the latter test makes the second nonzero eigenvalue positive.

The graph reduction directly transfers existential and existential-universal certificates. Guess all query answers and verify their graphs together with the final equality. Independent blocks of the same type combine into one. For a stronger local conclusion, the following argument also treats universal certificates without guessing the answers.

**Local consequence.** Take $F$ on centered vectors, parametrized by the first $N-1$ coordinates. Even on an arbitrary nonempty open subset of this parameter space for each $m$, polynomial-depth real computation trees with polynomially many existential and then universal certificate coordinates for the graph of $F$ would imply polynomial border complexity of the permanent.

Indeed, $F$ has degree at most $2N$. The [local two-block graph theorem of Everett and collaborators](https://github.com/samueleverett01/NP_R-neq-PAR_R/blob/0dbcbbdf59adf6654c0d6611792e5c18ed4878a0/sections/second-level.tex) gives polynomial border complexity for $F$ under this assumption. Our first interpolation then gives polynomial border complexity for the permanent. To see this, substitute the polynomial vectors $u(t)$ at the fixed interpolation nodes into copies of the approximating circuits. Interpolation and division of truncated series use polynomially many arithmetic gates, since $D(u(0))$ is a nonzero constant independent of $X$. These operations on coefficients commute with the limit. If a degree bound on approximants is required, truncate the result in $X$ through degree $m$ by keeping the homogeneous components at each gate, with polynomial overhead.

The input restriction $W=(J+uu^\top)/N$ for sufficiently small nonzero centered $u$ satisfies all weight conditions on a nonempty open set in these coordinates, and $Z_{G_m}(W)=F(u)/N^N$. Thus, subject to the cited graph theorem and the permanent border lower bound used in the [original manuscript](https://github.com/samueleverett01/NP_R-neq-PAR_R/tree/0dbcbbdf59adf6654c0d6611792e5c18ed4878a0), both weighted problems lie outside $\Sigma_2^{\mathbb R}$ and hence outside $\mathrm{NP}_{\mathbb R}$ and $\mathrm{coNP}_{\mathbb R}$. This conclusion also holds if the allowed queries are narrowed to any such nonempty open patch for purposes of the lower bound. The constructions and reductions are independent of the lower bound.
