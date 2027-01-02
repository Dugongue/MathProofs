# Cubic graphs preserving every idempotent packing order over every field

Write $p_K(G,m)$ for the maximum total rank of idempotents in $M_m(K)$, one per vertex, with both products zero on edges. Zero ranks are allowed. In the orthogonal version require self-adjointness for the standard form over $\mathbb Q,\mathbb Q(i),\mathbb R$ or $\mathbb C$.

**Theorem.** Every finite simple graph $G$ and integer $g\ge3$ admit an effective replacement by a connected simple cubic graph $X$ of girth at least $g$ and a nonnegative integer $b$ with
$$
 p_K(X,m)=bm+p_K(G,m)
$$
for **every** field $K$ and every $m\ge1$. The same replacement works for the orthogonal versions. For fixed $g$ its size is linear in $1+|V(G)|+|E(G)|$.

This combines the row and image bookkeeping of [Exact sparsification, §1](../GraphRanksAndUniversality/SparsePackings.md) with paths and odd-cycle fillers from NuShen, [Boundary Domains II, Theorem 8.1](https://github.com/NuShen1337/Math/blob/2c8e1cd5915f674b67f8ca016aede3349c0ffa0a/Boundary-Domains/II/paper.pdf#page=14). The latter treats orthogonal projections including positive error windows. For arbitrary idempotents at zero error, intersecting both images and rows on one path could spend the same dimension loss twice.

## Separate the two directions

Add a vertex adjacent to every old vertex and a leaf adjacent just to it. This makes the graph connected and adds exactly $m$ since their ranks sum to at most $m$ and zero and identity suffice.

Replace each vertex $v$ of the connected graph by a central site and two arms, called image and row. Each arm has $2g\deg(v)$ edges and starts at the centre. Number the incidences at $v$ from one through $\deg(v)$. Put a port for incidence $j$ on each arm at distance $2gj$. For each edge $uv$ join the row port at $u$ to the image port at $v$ and the row port at $v$ to the image port at $u$, using the respective incidences. The new edges form a matching. The result has maximum degree three, and each cycle uses a path between distinct ports inside some replacement, of length at least $2g$.

Each arm of length $2h$ adds $hm$ to the optimum, summing over the construction. For the lower bound put the old idempotent at the centre and even distances and its complement at odd distances.

For the reverse write an arm as
$$
 C_0,D_1,C_1,\ldots,D_h,C_h
$$
with $C_0$ at the centre. Set $e_j=m-\operatorname{rank}D_j-\operatorname{rank}C_j\ge0$. The contribution excluding the centre is $hm-\sum_j e_j$. On the image arm carry the image of $C_0$ outwards, intersecting successively with $\operatorname{im}C_j$. Each step loses at most $e_j$ dimensions since both successive images lie in $\ker D_j$ and the latter has codimension $e_j$ there. On the row arm carry the row space of $C_0$ by the dual operation using the left kernels. Write $U_v,W_v$ for the surviving image and row spaces.

The initial pairing at the centre has rank $\operatorname{rank}C_0$ by idempotence. Restriction on either side reduces rank by at most the codimension. The final pairing has rank at least the central rank minus the **sum** of the two arms' losses. Take subspaces of $U_v,W_v$ perfectly paired in that final rank. Multiplying their dual column and row basis matrices gives an idempotent. For each old edge the two matching edges give $W_u U_v=W_v U_u=0$ in pairing notation. Thus we have a packing of the connected input. Summation proves the claim.

In the orthogonal model instead transport images on both arms and intersect the two final images inside the central one. Their combined codimension there is at most the same sum. The resulting spaces are orthogonal across edges and admit orthogonal projections over the same field by the Gram inverse formula.

## Complete the degrees

The odd-cycle filler of the cited Theorem 8.1 works without a form. On a cycle of length $2k+1$, view the vertices in order as the arm above with $h=k$. The intersection of all even images is zero since the first and last vertices are adjacent. Thus $\sum e_j\ge\operatorname{rank}C_0$, proving the upper bound $km$ in every field. Identity at odd sites and zero elsewhere attains this bound.

Reserve site zero. Match the $k$ positive even sites to the $k$ odd sites while keeping girth at least $g$. Take $k>2\cdot4^{g+1}+g$. For unmatched even and odd sites $u,v$, choose a positive even site $i$ at distance greater than $g+1$ from both, possible by the degree-three ball bound. If unmatched, join it to $v$. Otherwise remove its matching edge $ij$ and add $iv,uj$. The old distances from $j$ to $u,v$ exceed $g$. A cycle using one new edge is long enough. A cycle using both has old paths either pairing $i$ to $u$ and $j$ to $v$, or pairing $i$ to $j$ and $u$ to $v$. In the latter case the surviving $i,j$ path has length at least $g-1$ by the old girth. This increases the matching size without parallel edges or short cycles.

Each missing incidence now gets its own filler, attached by a bridge to site zero. It contributes exactly $km$ regardless of the old assignment. The resulting graph is connected, cubic and has the claimed girth. With $f$ missing incidences before completion we have $b=1+\sum_{\rm arms} h+fk$. This proves the theorem.

In particular the scalar packing optimization in [Rank bodies, Theorem 2](../RankConeClosednessAndUniversality/RankBodies.md) can use connected cubic graphs of arbitrarily prescribed girth by adjusting its integer translation. All order-by-order statements and dimensions of attainment for that packing objective survive. This consequence concerns the graph carrying the packing objective, with no degree assertion for its associated fitting graph.
