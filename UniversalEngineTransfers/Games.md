# The reverse direction from expected cost to games on faces

Let $C$ be any finite real matrix with nonempty row and column sets $R,S$. Write $\Delta(A)$ for the probability simplex on $A$. On $\Delta(R)\times\Delta(S)$ consider the entire family

$$
Y_t=\{(p,q):p^\top Cq\le t\}.
$$

The following description is useful even if $C$ was supplied without a geometric construction.

## The two complexes

For every nonempty row subset $A$ assign the number

$$
b(A)=\max_{p\in\Delta(A)}\min_{j\in S}\sum_{i\in A}p_i C_{ij}
=\min_{q\in\Delta(S)}\max_{i\in A}\sum_{j\in S}C_{ij}q_j.
$$

This is the finite zero-sum game value. For completeness, the first expression is at most the second by averaging. At $u$ equal to the first expression, the compact convex hull of the row vectors indexed by $A$ misses the open orthant $(u,\infty)^S$. A nonzero separating normal bounded below on that orthant has nonnegative entries. Normalizing its sum to one gives a column law for which every row in $A$ has cost at most $u$, proving equality.

Let $K_t$ consist of row subsets with $b(A)\le t$, together with the empty face. These are simplicial complexes by monotonicity. Define $H_t$ analogously for $C^\top$. The roles of the maximizing and minimizing players interchange when forming the second complex.

**Theorem.** The filtrations $|K_t|$, $Y_t$ and $|H_t|$ are connected by a zigzag of maps commuting with all level inclusions and giving a homotopy equivalence at each level.

**Proof.** Put

$$
U_t=\{p: \min_j (p^\top C)_j\le t\}.
$$

Projection $Y_t\to U_t$ is a homotopy equivalence by the approximate section argument of [Binary witnesses](Binary.md), Step 1. In this case normalize the weights $[\delta+\min_j(p^\top C)_j-(p^\top C)_k]_+$ on columns $k$. Their cost is at most $t+\delta$, and the fibers over $U_t$ are convex.

A face $\Delta(A)$ lies wholly in $U_t$ precisely when $b(A)\le t$. The complement of $U_t$ is relatively open and convex. On any positive-dimensional face that is not contained in $U_t$, choose a point $z$ of its relative interior outside $U_t$. Such a point exists by openness. Radial projection away from $z$ sends the part of that face in $U_t$ into its boundary. The segment from any point in this part to its projection stays in $U_t$, by convexity of the complement. This deformation fixes the boundary. Perform it in descending dimension on all faces not wholly in $U_t$. At each stage all previously retained larger faces are wholly in $U_t$, so they intersect the faces being treated only along fixed boundaries. Excluded vertices contribute nothing. The result is a strong deformation retraction onto $|K_t|$.

Consequently the inclusion $|K_t|\hookrightarrow U_t$ and projection $Y_t\to U_t$ are homotopy equivalences. Both commute with inclusions regardless of choices in the proof. Transposition gives the other two arrows. $\square$

The construction is related to [Dowker persistence for asymmetric networks](https://arxiv.org/abs/1608.05432). A common column with each entry at most $t$ is sufficient for membership of a row face. Here a mixed column law can certify the face. For the two by two identity matrix both rows form an edge at $t=1/2$ via the uniform law, whereas a common pure column requires $t=1$.

## Consequences

1. Changes in homotopy type can occur only at game values on row faces, and also only at game values on column faces. If no row value lies in $(t,u]$, inclusion $Y_t\hookrightarrow Y_u$ is a homotopy equivalence by the commuting arrows. The same holds for column values.
2. Entrywise perturbations bounded by $\varepsilon$ shift every face value by at most $\varepsilon$, by averaging. The complexes for one table include into those for the other at a shift of $\varepsilon$ in either direction.
3. The [matrix construction](Matrix.md) for one scalar function gives an exact combinatorial inverse on the specified range. For a face $A$ of the supplied complex, $b(A)=\max_{v\in A}a_v$ by choosing a containing maximal face and observing that all costs dominate $a_v$ on row $v$. If $A$ is a nonface, take a minimal nonface inside it. Its size is at most $s+1$. The uniform distribution on its vertices gives every column cost at least $L/(s+1)>T$. Thus precisely the input faces whose vertices are below or at threshold appear. In particular any finite increasing filtration of subcomplexes can be obtained on a bounded range after subdivision, by assigning each subdivision vertex the birth time of the corresponding face. Shift the time origin to make these times nonnegative.

## A sharp rank bound

Suppose $C$ is nonnegative of rank $r\ge1$. Then for any coefficients and all $t$,

$$
\widetilde H_k(Y_t)=0\qquad(k\ge 0,\ k\ge r-1).
$$

Indeed, let $P$ be the convex hull of the row vectors, of affine dimension $d\le r$. The map $p\mapsto p^\top C$ on $U_t$ has image $P_t=P\setminus(t,\infty)^S$ and convex fibers. It has a continuous section obtained by triangulating $P$, choosing a preimage of each vertex and extending affinely on simplices. Interpolation in each fiber yields a homotopy equivalence.

Ignore the empty case. If $P_t=P$, it is contractible. Otherwise choose $z$ in the relative interior of $P$ inside the open orthant $(t,\infty)^S$. Radial projection as before retracts $P_t$ onto its intersection with the boundary of $P$. This gives the desired bound for $d<r$. For $d=r$, the affine hull is the linear span of the rows. Since $t\ge0$ in the nonempty case, the ray $\lambda z$, $\lambda\ge1$, stays in the orthant and this affine hull. It exits $P$ at a boundary point outside $P_t$. Thus the retracted set is a proper polyhedral subset of a sphere of dimension $d-1$. Its top reduced homology vanishes. Indeed in a compatible triangulation a top cycle on a positive-dimensional sphere must have equal oriented coefficients across adjacent facets, hence must vanish if any facet is absent. For a zero-dimensional sphere a nonempty proper subset is a point.

For the identity matrix of size $r\ge2$, $U_t$ at $t=0$ is the boundary of the row simplex, giving nonzero reduced homology in degree $r-2$. This proves sharpness.
