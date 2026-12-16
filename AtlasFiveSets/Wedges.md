# A sharper bound from clipped wedges and competing edge tests

Let $\delta$ denote the supremum of upper volume densities of packings of Euclidean three-space by congruent regular tetrahedra with disjoint interiors, using balls about the origin.

**Theorem.** We have $\delta\le 0.999999794$.

This improves the uncovered fraction from $1.28\cdot10^{-7}$ in *Adaptive edge radii for regular tetrahedron packings* to $2.06\cdot10^{-7}$. We retain the spherical and disk estimates in [Zhang and Yang, Lemmas 6 and 9](https://hexagonmath.org/pdf/2612.02294v1). Their Theorem 2 gives an uncovered fraction of $5\cdot10^{-8}$. Our calculation uses their computer-assisted lemma as an input. The accompanying arithmetic check covers the new estimates. The gap to the [Chen–Engel–Glotzer construction](https://arxiv.org/abs/1001.0586) of density $4000/4671$ remains substantial.

Work with unit edges and a periodic packing of $n>0$ copies per period. The period contains $6n$ indexed edges counted with multiplicity. Periodic packings suffice by the approximation in Zhang and Yang, Theorem 1. Write

$$
\alpha=\arccos(1/3)/(2\pi),\quad
\beta=\sqrt{2/3},\quad
g(z)=.19591-.28868z+.075z^2.
$$

The spherical trace fraction of a full dihedral wedge on a sphere whose center is $z<1$ radii from its edge line is at least $g(z)$ by Lemma 6 there. This statement for a wedge is scale invariant. A sphere trace always means relative surface area.

## 1. A cancellation when the sphere crosses an end face

Consider the unit sphere centered at the origin and a regular dihedral wedge whose two inward unit normals are $n_1,n_2$ with dot product $-1/3$. Write its inequalities as $n_i\cdot x\ge d_i$ and suppose its edge line has distance $z\le1/2$ from the origin. Its spherical trace fraction is at least

$$
\alpha-\frac{d_1+d_2}{4}-.11z^2.
\qquad(1)
$$

To prove this, move the two offsets linearly from zero to $d_i$, using a parameter $0\le t\le1$. The two circles remain transverse. The derivative of the trace fraction due to offset $i$ is

$$
-\frac{d_i}{2\pi}\arccos
\frac{t(d_j+d_i/3)}{\sqrt{8/9}\sqrt{1-t^2d_i^2}},
\qquad j\ne i.
$$

Indeed the zone between two nearby latitudes has normalized area half its height, and the retained longitude fraction follows by projecting $n_j$ onto $n_i^\perp$. In the plane of the two normals the closest point of the edge line has coordinates $d_i$ and $(d_j+d_i/3)/\sqrt{8/9}$. Thus the absolute argument is $t\sqrt{z^2-d_i^2}/\sqrt{1-t^2d_i^2}\le z$. Using $|\arcsin x|\le |x|/\sqrt{1-z^2}$ for $|x|\le z$ and summing, the integrated departure from the linear term is at most

$$
\frac{\sum_i |d_i|\sqrt{z^2-d_i^2}}{4\pi(1-z^2)}
\le \frac{z^2}{3\pi}<.11z^2
$$

when $z>0$, with equality to zero in the centered case. This proves (1).

Now let the sphere have radius $Tr$ about a packing vertex $w$, with $T=2.4$. Suppose the distance to a different tetrahedron's edge line is $xr$, $0\le x\le1$. Let the perpendicular foot be inside the edge at distance $yr$ from the closer endpoint. Normalize by $Tr$ and use offsets $d_1,d_2$ for the two planes through the edge. The signed distance of $w$ from the nearer end face, positive inwards and normalized by $Tr$, is

$$
b=\beta y/T+(d_1+d_2)/2.
$$

Indeed the inward normal has axial component $\beta$ and transverse component $-(n_1+n_2)/2$. Suppose the farther face does not cut the sphere and $b\ge0$. If $b\ge1$ we have a full wedge. Otherwise subtract the entire missing cap of fraction $(1-b)/2$ in (1). The two linear offset terms cancel. In both cases the tetrahedron contributes at least

$$
\min\left\{g(x/T),\
\alpha-\frac12+\frac{\beta y}{2T}-.11(x/T)^2\right\}.
\qquad(2)
$$

## 2. Counting the lost edge length

For a point $p$ let $d(p)$ be its distance to the nearest packing vertex capped at $.074$. Fix $0<r\le6/81.5$. Trim $2.8r$ from each end of each edge. A ball of radius $r$ about $w$ misses the trimmed edges of its own tetrahedron. It meets at most one trimmed edge per other tetrahedron by the $60$ degree angle of adjacent edges and the distance $1/\sqrt2$ between opposite edges.

For an edge it meets, use $x,y$ as above, and put $h=\sqrt{1-x^2}$. The foot is inside the edge, $y\ge2.8-h\ge1.8$, and the length removed by the ball is at most $r\ell$, where $\ell=\min(2h,y-2.8+h)$. The farther face has signed distance at least $\beta/2-r/\sqrt3>Tr$. The nearer face has signed distance at least $(1.8\beta-1/\sqrt3)r>0$. Thus (2) applies.

Both entries of (2) are at least $\ell/12.5$. For the first entry the tangent at $x=.55$ gives $g(x/T)\ge .19197-.10597x$. Since $.19197^2-.10597^2>(2/12.5)^2$, Cauchy–Schwarz gives the claim. For the second use $y\ge1.8+x^2/2+\ell$ from $h\le1-x^2/2$. The constant term and coefficient of $x^2$ are positive after substitution and $\beta/(2T)>1/12.5$.

The tetrahedron of $w$ contributes spherical fraction $3\alpha/2-1/4$ by spherical excess. The remaining traces are disjoint up to null sets and have total fraction below $.9562$. Counting pairs of indexed vertices and trimmed edges modulo simultaneous period translation gives

$$
\sum_e |\{p\in e\mid d(p)\ge r\}|
\ge n(6-(12\cdot2.8+4\cdot12.5\cdot.9562)r)
\ge n(6-81.5r).
$$

Take $a=.47125$ and $R(p)=a d(p)$. Integrating the last bound against $2r\,dr$ gives

$$
\sum_e\int_e R(p)^2\,dp\ge 2n a^2(6/81.5)^2.
\qquad(3)
$$

## 3. Local alternatives

Let $V$ be the void. At an edge point $p$ with $R=R(p)>0$ write

$$
K_s(p,x)=\frac{1}{\pi^2\sqrt{(sR)^2-|x-p|^2}}
\quad\text{if }|x-p|<sR,
\qquad K_s(p,x)=0\ \text{otherwise},
\qquad J_s=\int_V K_s(p,x)\,dx .
$$

The five following expressions in $J$ have maximum at least $R^2$.

$$
\frac{J_{.0264}}{.074(.0264)^2},\qquad
\frac{J_{.044}}{.010(.044/.70)^2},\qquad
\frac{.346J_{.044}+.654J_{.08}}{.009(.08)^2},
$$

$$
\frac{.103J_{.096}+.382J_{.112}+.515J_{.32}}{.0015(.32)^2},
\qquad \frac{J_{.1344}}{.010(.192)^2}.
\qquad(4)
$$

Here are the details from the shared-radius test. Since $R<.1$ and all vertices have distance at least $3R/\sqrt2$, Lemma 6 of Zhang and Yang reduces the pieces in the ball of radius $R$ to wedges and caps. The edge of $p$ gives a centered wedge. Count the pieces including it at relative radius $s$ by $N_s$. Their Lemma 9 applies at smaller scales by scaling weighted areas quadratically, omitting negative terms. For a piece, the larger normalized inward offset is called the first offset and the negative of the smaller is the second parameter, set to one for caps.

* If $N_{.0264}\le3$, part 1 gives the first test.
* If $N_{.0264}\ge4$ and $N_{.08}\le4$, the first offsets at scale $.08$ are at most $.33$. If each second parameter is at most $.80$, part 2 gives the third test. Otherwise reduce the scale to $.044/.70<.064$. The four pieces remain, one additional piece is a cap and the first offsets are at most $.42$. Part 4 gives the second test.
* If $N_{.08}\ge5$, then $N_{.32}=5$ since $\alpha+4g(.08)+g(.32)>1$ rules out a sixth piece by Lemma 6. The first offsets at scale $.32$ are at most $.25$. If each second parameter is at most $.60$, part 3 gives the fourth test. Otherwise at scale $.192$ one additional piece becomes a cap and all first offsets are below $.42$. Part 4 gives the last test.

## 4. Competing chord charges

For fixed $x\in V$ consider the kernels along one edge. With unit-speed parameter $t$, put $F=(sR(p(t)))^2-|x-p(t)|^2$. The function $F+(1-s^2a^2)t^2$ is concave, since it is an infimum of affine or concave quadratics from the vertices and the cap. Thus if the positive interval is $(l,h)$, then $F\ge (1-s^2a^2)(t-l)(h-t)$ there, as $R$ vanishes at the endpoints of the edge. Hence

$$
\int_e K_s(p,x)\,dp\le \frac{1}{\pi\sqrt{1-s^2a^2}}\le\frac{1}{.988\pi}
\qquad(s\le.32).
\qquad(5)
$$

At each $s\le.32$, distinct contributing edges come from distinct tetrahedra. For adjacent edges the distance between two contributing points would be at least half the sum of their distances from their common vertex, but strictly below $sa$ times that sum. Opposite edges are excluded by the cap. Choose one contributing point on each contributing edge and let $d_*$ be the largest of their $d$ values. Every vertex is at least $(1-sa)d_*$ from $x$. Each contributing line has distance below $sa d_*$ and its perpendicular foot lies inside the edge, since the contributing point is farther from either endpoint than from $x$. Hence the distance along that line to each endpoint from the foot is at least $\sqrt{1-2sa}\,d_*$. The signed distances to the end faces are therefore at least

$$
\left(\beta\sqrt{1-2sa}-sa/\sqrt3\right)d_* .
$$

For $s\le.1344$ this exceeds $.725d_*$, and up to $.32$ it exceeds $.594d_*$. Thus the sphere about $x$ of the respective radius has full wedge traces of fractions at least $g(.1344a/.725)>1/6$ or $g(.32a/.594)>1/8$. At most five edges contribute up to $.1344$, and at most seven up to $.32$.

For each expression in (4) replace $J_s$ by $K_s$ to obtain a function of $(p,x)$. The integral over $V$ of their pointwise maximum is at least $R^2$. Let $c_s$ be the largest coefficient of $J_s$ among the five tests. Their pointwise maximum is bounded above by $\sum_s c_s K_s$. By (5) and the multiplicities, this sum integrated on all indexed edges for fixed $x$ is bounded by

$$
\frac{5\sum_{s\ne.32}c_s+7c_{.32}}{.988\pi}
<\frac{333100}{.988\pi}.
$$

We can deduct at least $5300/\pi$ for each of five possible contributors to the $.0264$ term. For a missing contributor the unused allowance of that term alone suffices. For an actual contributor, use these pointwise observations.

* Where $K_{.08}>0$ we can discard all terms at larger radii. Their total coefficient is smaller than $c_{.08}$. Their kernels are smaller there and they occur in different tests from the $.08$ term.
* Where $K_{.044}>0$ we can also discard the $.08$ term. The third test there is bounded by the second since the sum of its two coefficients is smaller than $c_{.044}$.

To bound these deductions from below choose $p_0$ on this edge contributing at $.0264$, and put $d_0=d(p_0)$. For $s=.044,.08$ set $u_s=.95sa$. The chord of the line in $B(x,u_s d_0)$ lies inside the edge since the endpoints are at least $(1-.0264a)d_0$ from $x$. Its length is at least $2d_0\sqrt{u_s^2-(.0264a)^2}$. Here $d(p)\ge(1-u_s-.0264a)d_0$. For both chords $u_s+.0264a<.05$. The chord is then inside the positive set of $K_s$. On it $d(p)\le1.05d_0$, hence for each larger $t$ the kernel $K_t$ is at least $1/(\pi^2\,1.05ta d_0)$. The deductions are on different terms, so they add. The resulting saving multiplied by $\pi$ is at least

$$
\frac{2}{1.05\pi a}\left(
\sqrt{u_{.044}^2-(.0264a)^2}\frac{c_{.08}}{.08}
+\sqrt{u_{.08}^2-(.0264a)^2}
\sum_{t>.08}\frac{c_t}{t}\right)>5300.
$$

Using the conservative value $5300$ for all five slots, Tonelli and period translation now give, for uncovered volume $V_0$ per period,

$$
2na^2(6/81.5)^2\le
\frac{V_0}{\pi}\left(\frac{333100}{.988}-5\cdot5300\right).
$$

Indeed one sums over representative edges and all void points, then translates the void cells into one period while summing over every translated edge. Comparing $V_0$ with the volume $n\sqrt2/12$ of the packed tetrahedra gives the theorem.

[Overview and companion proofs](README.md)
