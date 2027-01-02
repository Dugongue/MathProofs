# Exact sparsification of idempotent packings

For a finite simple graph $J$, a field $K$ and an integer $m>0$, let $p_m(J)$ be the largest sum of the ranks of idempotents $P_v$ on $K^m$ satisfying $P_uP_v=P_vP_u=0$ on every edge. Write $s(J)=\sup_m p_m(J)/m$. The field is fixed throughout each identity.

**Theorem.** Every graph $J$ has an effective replacement $L$ of maximum degree at most seven and an explicit nonnegative integer $b$ such that
$$
 p_m(L)=b m+p_m(J)
$$
simultaneously for every field and every $m$. The size is linear in the number of vertices plus edges. For any prescribed girth one can instead take a 2-degenerate graph of maximum degree at most fourteen and at least that girth. The equality preserves the full sequence of deficits from the supremum and every dimension of attainment.

Consequently even on graphs of maximum degree fourteen whose girth tends to infinity, for which canonical labeling takes polynomial time, the characteristic-zero constants $s$ realize all c.e. Turing degrees and both algebraic dependence classifications in [Algebraic dependence and Turing degrees of fractional Haemers bounds](Haemers.md). Here sparsity is imposed on the graph of annihilation constraints. It is not a claim of bounded degree for the graphs realizing the fractional Haemers bounds.

## 1. Bounded degree with no loss in a fixed dimension

Replace a vertex $v$ of degree $d$ by a chain of $\max(1,d)$ nodes. Assign its incidences to distinct nodes. A node consists of a complete bipartite graph between six vertices of type $A$ and six of type $B$, except that the first node has only five of type $B$.

* Between consecutive nodes put two matching edges from the earlier $A$ side to the later $B$ side.
* For each old edge put two matching edges between the $A$ sides at its assigned nodes.

Use distinct endpoints for all edges outside the complete bipartite graphs. There are enough vertices since each node has at most one successor and one assigned incidence. This gives the claimed degree bound. Take $b$ to be the total number of vertices of type $B$. A packing on $J$ extends by putting $P_v$ at every $A$ of its chain and $I-P_v$ at every $B$. Its rank sum increases by $bm$.

For the reverse inequality take any packing on the replacement. At each node $i$ choose an $A$ idempotent $P_i$ and a $B$ idempotent $Q_i$ of maximum rank on their respective sides. Write
$$
 a_i=\operatorname{rank}P_i,\quad b_i=\operatorname{rank}Q_i,\quad
 t_i=m-a_i-b_i\ge0 .
$$
For each vertex $z$ let $d_z$ be the difference between the maximum on its side and its rank. If $c_i$ is the number of $B$ vertices of node $i$, the rank sum less $bm$ is exactly
$$
 \sum_v a_{\mathrm{first}(v)}-\sum_i c_i t_i-\sum_z d_z . \tag{1}
$$

Set $V_i=\operatorname{im}P_i$ and $V_i^*=\operatorname{row}P_i$, the latter regarded as a subspace of the ambient dual. Their pairing is perfect by idempotence. For every vertex $z$ on the $A$ side, the image of its idempotent is a subspace of $\ker Q_i$ of codimension $t_i+d_z$ there. Hence restricting $V_i$ to that image costs at most $t_i+d_z$ dimensions. The row version has the same cost, with the left kernel replacing the kernel.

We transport two subspaces down each chain. Start with the image and row space at the first node. At node $i$ the carried spaces are contained in $V_i$ and $V_i^*$. Only intersections will be taken.

1. Orient each old edge arbitrarily. For its first matching edge restrict the carried row space at the tail to the row space at that endpoint, and the carried image at the head to the image at its endpoint. For the second matching edge reverse the roles. This costs at most $2t_i$ plus the two endpoint deficits at each incident node. It enforces zero pairing in both orders between the final spaces at the two original vertices.
2. For the transition $i\to j$ use the first matching edge to restrict the image to the image at its $A$ endpoint $z$. The result lies in the kernel at its $B$ endpoint $w$ in node $j$. That kernel contains $V_j$ with codimension $t_j+d_w$. Intersect with $V_j$. Thus the cost is at most $t_i+d_z+t_j+d_w$. Use the second edge for the dual transition at the same bound with its own endpoints.

These instructions can be performed separately down each chain, since all endpoint spaces are fixed. Each endpoint is used at most once. At an internal node the two transitions and one incidence charge at most $6t_i$ in total, and at a first node the charge is at most $4t_i$. Thus the total loss is bounded by the two subtracted sums in (1).

The pairing of the surviving row and image spaces at $v$ has rank at least $a_{\mathrm{first}(v)}$ minus the sum of the two losses there, by deletion of rows and columns from a perfect pairing. Choose paired bases for a nonsingular minor of this rank, normalizing the pairing to the identity. The product of the matrix of basis columns and the matrix of basis rows is an idempotent of that rank. The zero pairings on old edges make these idempotents a packing on $J$. Its sum dominates (1), as required.

## 2. Long paths

For any graph $L$ replace each edge by two internally disjoint paths of length $2k+1$ with $k\ge1$, with fresh internal vertices for all paths. Call the result $D$. Then
$$
 p_m(D)=2k|E(L)|m+p_m(L).
$$
Indeed for an edge $uv$ extend a packing by repeating the pair $I-P_u,P_u$ along each path starting after $u$. This proves the lower bound.

Conversely, on one path write the internal idempotents as $X_1,Y_1,\ldots,X_k,Y_k$. The matrices $Z_i=I-X_i-Y_i$ are idempotents. Their ranks sum to the shortfall $e$ of the internal rank sum from $km$. Then
$$
 \operatorname{rank}(P_u P_v)\le e.
$$
To see this, insert $(X_1+Y_1+Z_1)\cdots(X_k+Y_k+Z_k)$ between the endpoints. Replacing each factor successively by $X_i+Y_i$ costs at most $\operatorname{rank} Z_i$ in rank distance. The resulting product between the endpoints vanishes since the left endpoint kills $X_1$, each $Y_i$ kills $X_{i+1}$ and $Y_k$ kills the right endpoint. The reverse order has the same bound.

For each $v$ intersect $\operatorname{im}P_v$ with all $\ker P_u$ for its neighbors in $L$. Each directed loss costs at most the smaller of the two path shortfalls. Thus the two directions together cost at most their sum. Project onto the surviving space along a kernel containing the old kernel, possible since the image only shrank. This gives a packing on $L$ with total loss bounded by the entire internal shortfall, proving the formula.

Any cycle traverses at least two full paths. Every subgraph either contains an internal vertex of degree at most two or is edgeless. Applying this to §1 proves the theorem.

## 3. Consequences for exact rank constants

Fix characteristic zero. In the notation of equation (2) of the [companion proof](Haemers.md), apply both replacements to $J_e$. This gives
$$
 s(D_e)=b_e+c x_e
$$
with computable integer $b_e$, the same positive rational $c$, and exactly the same synchronized digit sums. Thus the Turing degrees and both transcendence degree formulas transfer unchanged. This uses [Grenfell's multiplication-table and graph construction](https://hexagonmath.org/2701.00550v1) through that proof, including its external hypotheses and fixed repetition parameter.

One can take $k=|V(L)|+|E(L)|+e+1$. Then the order $N$ of the output satisfies $N\le k+4k^2$ and the girth is at least $4k+2$, taking forests to have infinite girth. Thus even a square-root girth restriction is possible. The comparison and dependence lower bounds of the companion proof also transfer to this restriction. For two rows use a common $k$ exceeding the sum of both intermediate orders, edge counts, indices and absolute original integer offsets plus one. Equalize the final integer offsets by adjoining isolated vertices to the lower one. Its order grows by at most $k+2k^2$, still giving girth at least $\sqrt N$. For strict comparison reverse the order of the rows since the sign of the digit term has changed. The same upper bounds apply using increasing rational approximations from enumeration of rational idempotents, by the characteristic-zero transfer. Consequently equality is $\Pi^0_2$-complete, strict comparison is $\Sigma^0_2$-complete, and computability and both dependence problems are $\Sigma^0_3$-complete.

These graphs exclude a topological $K_{16}$ by degree, so [Ye's canonical labeling theorem](https://hexagonmath.org/2701.00751v1), building on [Ganz's local permutation group method](https://hexagonmath.org/2612.06960v1), applies with a fixed parameter. Polynomial-time canonical labeling in this bounded-degree situation also follows from classical bounded-degree canonization. The reductions can therefore output canonical representatives. No canonization theorem enters the packing identities.

Finally, for subspace ranks $r$ the optimal constant in
$$
 \sum_v (r(N_v\cup\{v\})-r(N_v)) \le s(D_e)\,r(V(D_e))
$$
is as stated by §3 of the companion proof. Each summand on the left involves at most fifteen subspaces, and at most eight if only §1 is used. The same constants occur in the corresponding rank-distance inequalities by [Grenfell's Theorem 11](https://hexagonmath.org/2701.00552v1). The locality assertion concerns the subspace summands, not the distance penalty.

*Status.* Informal proof. The finite-dimensional identities use only linear algebra. The computability applications use the results and references specified above.
