# Boundary transfer and the cubic connective constant

Let $\mu$ be the connective constant of the nearest-neighbor graph of $\mathbb Z^3$, with walks rooted at the origin. Denote by $\lambda_w$ the upper exponential growth rate of self-avoiding walks in $\{0,\ldots,w-1\}^2\times\mathbb Z$, counting starts anywhere on level zero. Then $\lambda_w\le\mu$ since there are $w^2$ starts. The limit defining $\mu$ exists by submultiplicativity. See [Slade](https://arxiv.org/abs/1808.04476) for background.

## A single polynomial matrix for both bounds

For $L\ge2$ take $B=\{0,\ldots,L-1\}^3$. For boundary vertices $p,q$ put
$$
F_{pq}(z)=\sum_{\gamma:p\to q\text{ in }B}z^{|\gamma|+1}
$$
over vertex-simple nearest-neighbor paths, only the empty path for $p=q$. Each face $f$ through $q$ has an outward step there reaching a point $q^f$ in local coordinates of the neighboring box. This switches the indicated extreme coordinate. On the boundary define
$$
M_{pr}(z)=\sum_{(q,f):q^f=r} F_{pq}(z),\qquad
R(z)=\rho(M(z)),\qquad Q_L=32 L^3 .
$$
The extra power pays for an outward step. Every matrix entry is positive for $z>0$ by connectedness and the existence of an incoming step at every boundary point. By Perron–Frobenius $R$ increases continuously and strictly from zero to infinity. Define $a_L$ by $R(a_L)=Q_L$. It is algebraic, the first positive zero of $\det(Q_L I-M(z))$.

**Theorem.** For every $z>0$,
$$
a_L^{-1}\le\lambda_{2L}\le\mu\le z^{-1}\max(1,R(z))^{1/L}.
\tag{1}
$$
In particular
$$
0\le\log\mu-\log\lambda_{2L}\le\log\mu+\log a_L
\le L^{-1}\log(32L^3).
\tag{2}
$$
The upper bound can be optimized in $z$ independently of the lower certificate.

## Cutting without a binomial factor

Tile by translates of $B$ by $L\mathbb Z^3$ with a common shift chosen from $B$. Each step crosses a box boundary for exactly a fraction $1/L$ of shifts. Every length-$n$ walk therefore has some shift with at most $n/L$ crossings. Sum over all $L^3$ shifts.

For $m\ge1$ crossings, the first piece runs from the origin through its first exit. The last starts on a boundary and stays within one box. Their weight vectors at fixed $z$ are bounded independently of $n,m$. Between these pieces use $M(z)^{m-1}$. The matrix remembers the entry vertex and counts all internal paths followed by an exit. It ignores conflicts with earlier visits to the same box, giving an upper bound. Exits determine the translations and there is no independent choice of cut times. A positive Perron vector bounds each entry of $M(z)^j$ by a constant times $R(z)^j$. The case $m=0$ adds a bounded term. Thus the rooted count satisfies
$$
c_n z^n\le C(L,z)(n+1)\max(1,R(z))^{n/L}.
$$
Taking roots proves the upper bound.

## A tube estimate for weighted polygons

Count polygons as undirected simple cycles in their specified positions in the cube of side $w$. Fix a longitudinal coordinate. For $0<z<1/\lambda_w$ the total weight $\sum_\pi z^{|\pi|}$ of polygons with positive longitudinal span in this cube is at most $4w^6$.

Mark deterministically a transverse edge in each of the bottom and top planes of the polygon. Such edges exist since at an extremal vertex at most one incident edge can go into the interior. The two edges are distinct. Group polygons by both extremal levels and both marked edges. There are at most $w^2(2w^2)^2$ groups. For one group of weight $S$, take an ordered list of $j$ polygons independently from it. Normalize each bottom to level zero, reflect alternate polygons longitudinally reversing top and bottom, and stack their disjoint slabs with successive extremal levels one apart. Join each neighboring pair by deleting the facing marked edges and adding the two unit longitudinal edges between corresponding ends. The marks align by reflection. Each join merges two cycles, preserves total length and leaves the other mark of the newly added polygon available.

This is injective for fixed group and $j$. The equal-height slab cuts are known. Deleting interslab edges and restoring the marks recovers each polygon, including its original position by the prescribed levels. The unused bottom mark survives. Delete it and start at its lexicographically first end to obtain an injectively encoded tube walk of length one less than the sum of lengths. The tube walk series at $z$ dominates $z^{-1}S^j$ for every $j$. It converges by definition of $\lambda_w$, forcing $S\le1$. Summing proves the estimate, also at $1/\lambda_w$ by continuity of the finite polynomial.

## Closing entire boundary matrices

Take $w=2L$ and $0<z<1/\lambda_w$. Label every entry point by its incoming face. The matrix on these incidences is the six-by-six block matrix with blocks
$$
D_{fg}=(F_{pq}(z))_{p\in f,q\in g}
$$
followed by the permutation taking each exit incidence to the neighboring entry incidence. Its Perron radius is $R(z)$. Indeed the positive Perron vector of $M$ lifts by copying each coordinate to every incoming face at that vertex. We estimate Euclidean operator norms of the whole blocks before the permutation.

* **Opposite faces.** Identify the faces by their transverse coordinates and take their normal as longitudinal direction. By reflection and path reversal the resulting square block $D$ is symmetric. Stack arbitrary paths in consecutive slabs of $L$ levels with matching transverse endpoints, joining successive pieces by one step. The fixed slab cuts recover every piece. The tube series dominates $z^{-1}\mathbf1^t D^j\mathbf1$ for each $j$, so the Perron radius and hence the operator norm are at most one.
* **Same face.** The diagonal contributes $zI$. For $p\ne q$, reflect a second independent path from $p$ to $q$ across the half-integral plane just outside this face. Join corresponding endpoints by two unit steps across the seam. This gives a polygon of positive span normal to the seam. The two boxes and their cut recover the two paths and the unordered pair of endpoints. Only two choices of order are possible. Thus $\sum_{p\ne q} F_{pq}(z)^2\le8w^6$ on this face. The operator norm is at most $1+\sqrt8\,w^3$ by the Frobenius norm and $z\le1$.
* **Perpendicular faces.** Let $S,T$ be reflections in the half-integral planes just outside $f,g$. In the four disjoint copies indexed by $1,S,ST,T$, place independently paths with endpoint pairs in original coordinates
$$
(p,q),\quad (p,q'),\quad (p',q'),\quad (p',q)
$$
for $p,p'\in f$ and $q,q'\in g$. Join matched ends across each seam. The four joining edges form a cycle on the boxes even if some internal paths have length zero. They give a single simple polygon fitting in a cube of side $w$, with positive span along the first reflection axis. Seam edges are recognizable by their boxes. Cutting recovers all choices, including which endpoint went to each face. The four powers for the extra steps pay exactly for the four joins. Thus for $D=D_{fg}$,
$$
\|D\|_2^4\le\operatorname{tr}((DD^t)^2)
=\sum_{p,p',q,q'}F_{pq}F_{pq'}F_{p'q'}F_{p'q}
\le4w^6 .
$$

The matrix of these block norm bounds is symmetric and has constant row sum $2+\sqrt8\,w^3+4\sqrt2\,w^{3/2}$. Applying it to the six norms of the input subvectors bounds the full operator norm by that row sum. The final permutation preserves the norm. Since $w\ge4$, this gives $R(z)\le4w^3=Q_L$. Continuity implies $1/\lambda_{2L}\le a_L$, proving (1). Taking $z=a_L$ proves (2).


## An absolutely convergent algebraic series

Set $b_j=a_{2^j}^{-1}$ and $u_j=\max_{1\le i\le j} b_i$. Then
$$
\mu=u_1+\sum_{j\ge1}(u_{j+1}-u_j),\qquad
0\le\mu-u_j\le5\left(1-\exp\left[-\frac{\log32+3j\log2}{2^j}\right]\right).
$$
Indeed $u_j\le\mu$ and (2) bounds the relative deficit already for $b_j$. The elementary nonbacktracking bound is $\mu\le5$. This is a positive series in explicitly specified algebraic numbers, with a tail independent of unknown lattice counts. The finite polynomials can be very large. The formula provides certified approximation and a tube convergence rate. It does not identify the constant with a known closed value or claim a resolution of the usual exact-value question.
