# Fractional planar networks and the Gilbert–Pollak inequality

Write $\sigma=\sqrt3/2$. ProofAtlas 490 asks whether the shortest network on a finite set of planar terminals has length at least $\sigma$ times their minimum spanning tree length.

**Provenance.** The positive answer and a stronger inequality with marks appear in Ilia Bardamov's [The Steiner ratio of the Euclidean plane](https://arxiv.org/abs/2612.20640), preprint, December 2026. That paper also credits Jialin He's *An Ultrametric Approach to the Gilbert–Pollak Conjecture* and a parallel formal proof project. We use Bardamov's marked cut, extremal motion and triangular lattice arguments. The variation here uses a different feasible set. Independent ultrametric heights move with the sites. This replaces the search for a common optimizing tree at both signs by linear inequalities at contacts. We then transfer the result to fractional networks by a single system of mass and length budgets.

## A simultaneous allocation theorem

Let $P$ be a nonempty finite set in the Euclidean plane. Choose any minimum spanning tree on $P$ and denote its edge lengths by $d_j$. At height $t$ partition $P$ into the components of the graph of all pairs at distance at most $t$. Write $k(t)$ for their number.

Consider finitely many finite straight-edge trees $T$ with weights $w_T\ge0$. Each carries a specified nonempty set $P_T\subseteq P$ among its vertices. Other vertices are unrestricted. Write $k_T(t)$ for the number of parts met by $P_T$. We require only

$$
\sum_T w_T(k_T(t)-1)\ \ge\ k(t)-1\qquad(t\ge0).
$$

In particular this holds under the usual fractional connectivity inequalities for every partition of the terminals. Here only the nested distance partitions need checking.

**Theorem.** Index all network edges separately, including copies, writing $b_i$ for an edge length and $w_i$ for its tree weight. There exist real numbers $z_{ij}\ge0$ with

$$
\sum_i z_{ij}=1,\qquad
\sum_j z_{ij}\le w_i,\qquad
\sum_j \sigma d_j z_{ij}\le w_i b_i.
$$

Thus every terminal tree edge is fully assigned. Each receiving edge respects both its share and its length budget. In particular every increasing concave $f$ on $[0,\infty)$ with $f(0)=0$ satisfies

$$
\sum_i w_i f(b_i)\ \ge\ \sum_j f(\sigma d_j)\ \ge\ \sigma\sum_j f(d_j).
$$

Indeed apply Jensen's inequality in each positive-weight row, adding unused mass at zero. For $f(s)=s^p$, $0<p\le1$, the factor is $\sigma^p$. Taking a single connecting tree of weight one and $p=1$ gives the Atlas inequality. Three unit equilateral vertices have spanning length two and the three radii to their center have sum $\sqrt3$. Thus $\sigma$ in the budgets is sharp. Empty terminal sets give the trivial zero-length inequality separately.

## A movable hierarchy

Put an ultrametric $u$ on a finite set of distinct sites $p$ in the plane, with $u(p,q)\le |p-q|$. Thus $u(p,r)\le\max(u(p,q),u(q,r))$. Draw the **contacts**, pairs with equality. This graph is plane. A third site closer to both ends than the length of a contact contradicts the ultrametric inequality. This excludes sites in open edges and overlapping edges. For crossing diagonals of a convex quadrilateral an angle of at least $90^\circ$ gives just such a third site for one diagonal.

Marks $X$ are a nonempty finite set of points at sites or inside contacts. A site mark reaches that site at time zero. An interior mark reaches each endpoint of its contact at the time given by its distance to that endpoint. At level $t$ the classes are given by $u\le t$. Count the classes reached by any mark so far, writing the count as $n_X(t)$. Set

$$
G(X)=\int_0^\infty (n_X(t)-1)\,dt.
$$

Beyond the largest height the integrand vanishes. A single mark contributes zero. For an interior mark at distances $s,a-s$ from its ends, those ends remain separate up to height $a$ and their two reached durations below $a$ add to $a$. At each level the reached classes are a union of sets, so $G$ is monotone and $G(X\cup Y)\le G(X)+G(Y)$ whenever $X,Y$ meet. Indeed the common mark alone has integral zero after subtracting one. Deleting any site unused as a mark or link endpoint preserves $G$ by restriction of $u$.

We prove

$$
G(X)\le S(X)/\sigma, \tag{1}
$$

where $S$ is shortest network length with arbitrary extra vertices. For a single site or a single mark this is immediate. For two sites with a contact, the extreme coordinates of marks on the segment give $G$ equal to their difference by integration. Without a contact two distinct marks have $G$ equal to the height, at most their distance.

A useful identity is $G=W-W^+$ where $W$ is the minimum tree cost on the complete graph with weights $u$ and $W^+$ is the minimum after adding one extra vertex with links to all reached endpoints at their individual reach times. Indeed minimum tree cost is the integral of the number of components minus one. A minimum tree connects each component at every threshold internally, since otherwise a cheaper edge could replace a dearer one. Adding the vertex changes the component count by $1-n_X$. In particular along any motion with fixed height order and affine heights and link costs, $G$ is convex. The first tree cost is affine by the component formula and the second is a minimum of affine functions.


## Extremal choice

Suppose (1) fails. Minimize the number $m$ of marks and then the number $N$ of sites. We have $m\ge2$ and $N\ge3$. Every site must be used by a mark as an endpoint, counting a site mark as its own endpoint. Choose $\gamma>1/\sigma$ so that some such example has $G-\gamma S>0$. Normalize the first site to zero and the largest height to one. Take a maximum $\epsilon$ of $G-\gamma S$ and among maximizers maximize the sum of squares of all site and mark coordinates and all pair heights.

Here are details ensuring attainment. It suffices to consider positive objective and every site used. Then $G\le N-1$ gives $S<(N-1)/\gamma$. Mark diameter is at most $S$, and each site is within one of a mark, bounding all positions. Take limits, allowing repeated labels and zero heights. There are finitely many choices of endpoints and the closed segment and contact conditions persist. The tree formula gives continuity, as does the estimate on the change of $S$ by the sum of mark displacements obtained by adding those segments. At a contact endpoint the second link is redundant since its weight is the contact height. Coincident sites can be identified since their mutual height is zero and all their other heights agree. A collapsed contact simply gives a site mark. Duplicate marks can then be removed by planarity, which holds also for zero heights between distinct sites.

To remove any residual zero heights between distinct sites, replace each height by the minimum, over paths between its sites, of the largest Euclidean step, capped at one. This is an ultrametric dominating the old heights by the path inequality, retaining every contact and the maximum height. Refining classes cannot decrease $G$. Thus any coincidence in the limit contradicts minimality, and any residual zero height in a maximizing limit contradicts the secondary maximum after replacement. More explicitly one can first maximize on the compact closure of the bounded configurations, including pseudometrics. The replacement always produces an ordinary admissible configuration after identification. Use a coordinate bound strictly larger than the positive-objective bound above, so that it never restricts small motions.

Fix a shortest tree for the marks. Such a tree exists. Prune unnecessary leaves and suppress unmarked vertices of degree two, leaving at most $m-2$ extra vertices by degree counting. Projection into the convex hull cannot increase length, so finitely many compact placement problems suffice, contracting zero edges. The tree is embedded since identifying an intersection after subdivision would create a cycle from which positive length could be saved. Incident angles are at least $120^\circ$. Otherwise separating two branches together along their bisector by distance $s$ and reconnecting to the old point has length derivative $1-2\cos(\theta/2)<0$. Hence every extra vertex is trivalent. Every mark is a leaf, since splitting at an internal mark into two groups of branches would give two smaller marked problems sharing that mark and prove (1) by subadditivity.


## Counting contacts

Linear velocities on the marks that extend to a motion preserving all tree edge directions have codimension at most one. The tree has $2m-2$ vertices and $2m-3$ edges, with one linear equation per edge. The resulting space projects injectively to the leaves. With zero leaf velocities, an internal vertex adjacent to two leaves has velocity parallel to two distinct lines, hence zero. Such a vertex exists by counting leaves whenever $m>2$. Strip off those leaves and repeat, ending with one edge.

Move points linearly with these velocities. For small parameters of both signs, the tree length is affine and bounds $S$ above with equality at zero. If the height order is fixed and the heights and link lengths are affine as well, $G$ minus $\gamma$ times this moving tree length is convex and bounded above by $\epsilon$ with equality at zero. It must be constant locally. A nonzero motion then contradicts the secondary maximum by strict convexity of the squared norm. In particular two interior marks are impossible. Sliding them independently along their contacts gives two parameters with at most one equation from the tree.

The contact graph has all its vertices incident to a common face. For $m=2$ there are at most three sites by endpoint counting, which suffices. Otherwise an intersection of the tree away from its leaves with the graph would permit a cut at that point. Divide the branches into two nonempty groups and include the cut point as a mark on each side. Both mark counts are at most $m$, one strictly smaller. On the smaller side $G_1\le S_1/\sigma<\gamma S_1$ since the cut is distinct from the leaves. On the other side $G_2\le\gamma S_2+\epsilon$ by minimality or maximality on the same sites. The bound applies also with unused sites, since their deletion would otherwise yield a smaller counterexample. Subadditivity gives $G<\gamma S+\epsilon$, impossible. So the tree without leaves is in one face. Its closure contains all marks and both ends of any edge carrying an interior mark, by following that side of the edge. These account for all sites.

Consequently the contact count $h$ is at most $2N-3$. Add a vertex in that face joined to all sites and use the simple planar edge bound. This construction works also for disconnected drawings by joining components in the face first, or by drawing a star along a thin neighborhood of a tree in the face reaching the sites.


Let $c$ count distinct positive heights. Give the sites $2N-2$ velocity coordinates, keeping the first fixed, and give each height except the largest one velocity. Ties move together, so all ultrametric inequalities survive. For each contact $pq$ of height $a$ impose the single equation

$$
\left\langle (q-p)/a, v_q-v_p\right\rangle=\dot a.
$$

For either sign of the parameter, projection onto the old edge direction now gives the required lower bound on the new distance. Noncontacts have strict slack. If there is an interior mark, add its two velocity coordinates and impose that the relative velocities of the endpoints and of the mark with respect to the first endpoint are parallel to the edge. These two conditions keep this contact exact and the two link lengths affine. Other contacts are free to disappear. Site marks follow their sites.

The tree costs at most one further linear condition, and the preceding convexity argument forbids any nonzero solution. Therefore

$$
2N-3\ \ge\ h\ \ge\ (2N-2)+(c-1)-1=2N+c-4.
$$

It follows that $c=1$ and $h=2N-3$.

## The lattice certificate

The graph with the added vertex is maximal planar, so all faces on the sphere are triangles. In particular the neighbors around the added vertex form a cycle through all sites. On the other side of this cycle the graph triangulates a disk. Its triangles are equilateral of side one. Propagating across their shared sides puts all sites in the same unit triangular lattice, even if the common face in the original plane drawing was bounded.

For every lattice vertex $i$ let $f_i$ be its piecewise affine hat function, one there and zero at the other lattice vertices, interpolated on the standard elementary triangles. These functions form a partition of unity. On one triangle the three coordinate changes sum to zero, so the sum of their positive parts equals the largest absolute change. Each gradient has norm $1/\sigma$ by the altitude. Subdivision at triangle boundaries thus gives, for any segment,

$$
\sum_i (f_i(y)-f_i(x))_+\le |y-x|/\sigma.
$$

Below height one all sites are separate. Each is reached for total duration $\max_{x\in X} f_i(x)$, since a unit contact is an elementary lattice edge. Other lattice vertices have zero value at all marks. Hence $G=\sum_i\max_X f_i-1$. Traverse the tree starting at any vertex, visiting parents before children. The sum of coordinate maxima starts at one. Each new vertex increases it by at most the length of the incoming edge divided by $\sigma$ by the segment estimate. This proves (1), a contradiction.


## From cuts to budgets

Return to the terminal partitions and give $P$ the ultrametric of first connection times. For a tree $T$ and $s>0$, remove all $r$ edges longer than $s$. In each remaining component carrying terminals, apply (1) to those terminals as site marks with the restricted ultrametric. Their class count minus one is nonnegative, so the inequality still holds when its integral stops at $s/\sigma$. The sum of the component class counts dominates $k_T(t)$, and at most $r+1$ components contribute. This proves

$$
\sigma\int_0^{s/\sigma}(k_T(t)-1)\,dt
\le rs+\sum_{i\in T,\ b_i\le s} b_i.
$$

Weight and sum. Because $k(t)-1$ counts minimum spanning edges longer than $t$, with $a_j=\sigma d_j$ we obtain

$$
\sum_j\min(a_j,s)\le\sum_i w_i\min(b_i,s). \tag{2}
$$

The same comparison holds for the constant one. Dividing by $s$ and letting $s$ decrease to zero bounds the number of columns by the sum of weights of positive-length rows, hence by all row weights. It holds for the identity by taking $s$ large. Every nonnegative increasing concave piecewise linear function on the half-line with finitely many pieces is a nonnegative combination of these tests. Use its initial value, final slope and successive drops in slope.

Finally suppose the assignment system were infeasible. The finite linear alternative gives prices $\lambda_i,\mu_i\ge0$ on row mass and length and free column prices $q_j$ with

$$
q_j\le\lambda_i+\mu_i a_j\quad\text{for every }i,j,\qquad
\sum_j q_j>\sum_i w_i(\lambda_i+\mu_i b_i).
$$

With any column present the partition condition guarantees a row. The lower envelope $f(x)=\min_i(\lambda_i+\mu_i x)$ belongs to the preceding class. Applying the comparison to $f$ contradicts the strict price inequality. This finishes the simultaneous allocation proof.
