# Sharp stability for reflected scalings of dense planar packings

Write $\eta=\pi/(2\sqrt3)$. Suppose two labelled planar sets of size $n$ are each unit-separated and have diameter at most $D$. In suitable orthonormal coordinates suppose corresponding points satisfy

$$x'_i=a x_i,\qquad |y'_i|=b|y_i|,\qquad a,b>0.$$

The origins are arbitrary and each label can choose its own sign. Put $e=D^{-1}+(\eta-n/D^2)_+$.

**Theorem.** For sufficiently small $e$ we have $|a^2-1|+|b^2-1|\le C e$ with an absolute constant. The order is sharp even when $D$ is the larger actual diameter.

This quantifies the qualitative theorem in *A global moment obstruction to macroscopic one-step reflected scaling*, Erdős 99 collaboration, report of 12 October 2026, PR 959, revision 1443138eecb0bb92dc5f92024b815aa8d5731caa. Here $b^2,a^2$ are respectively its normal and tangent squared scales. We use N. Oler's packing inequality from *A finite packing problem* (1961).

## Directional variance

Divide coordinates by $D$. Let $K$ be either normalized convex hull. For any convex portion $L$ of $K$, Oler bounds its count by $2D^2 |L|/\sqrt3 + D\operatorname{per}(L)/2+1$, where bars on planar regions denote area. Perimeter is at most $\pi$ by Cauchy's formula. Hence $\pi/4-O(e)\le |K|\le\pi/4$ by the isodiametric inequality. For a rectangle or half-plane $R$, including unbounded strips, uniformly

$$D^{-2}\#R=2|K\cap R|/\sqrt3+O(e).$$

Indeed the complement splits into at most four convex pieces, so the upper bounds there give the reverse estimate. Boundary lines contribute $O(D)$ labels by separation.

Translate the Steiner point to zero so the support function $h$ has vanishing first harmonics. Write $h=m+f$ with $m$ its circular mean. The width bound gives $m\le1/2$. The support function area formula gives

$$|K|=\pi m^2-\tfrac12\int_0^{2\pi}(f'^2-f^2).$$

For smooth strictly convex bodies integrate the signed area of the parametrization $h u+h' u'$ with $u=(\cos t,\sin t)$ and integrate by parts. Circular smoothing of the support function followed by addition of a small disk gives the general formula by uniform and $H^1$ convergence and continuity of area. Parseval gives $\int f'^2\ge4\int f^2$. Thus $m=1/2+O(e)$ and $\int f'^2=O(e)$. Integrating from a zero of $f$ gives $\|f\|_\infty=O(\sqrt e)$.

Consequently $K$ lies between concentric disks of radii $1/2\pm O(\sqrt e)$. Its radial function $r=1/2+v$ satisfies $v(t)+v(t+\pi)\le0$ by the diameter bound. Since $|K|=\tfrac12\int r^2$, we obtain $\int |v(t)+v(t+\pi)|\,dt=O(e)$. In particular

$$\int_K x^2\,dx\,dy=\tfrac14\int r^4\cos^2 t\,dt=\pi/64+O(e).$$

The linear term pairs opposite rays and the quadratic remainder is uniformly $O(e)$. The first moment is $O(\sqrt e)$ by the disk inclusions. The half-plane estimate transfers both moments from normalized area to the empirical probability law with error $O(e)$ by integrating the distribution functions on a bounded interval. Thus the empirical variance along every unit direction is $1/16+O(e)$. In particular $a^2=1+O(e)$.

## Recovering the folded scale

Suppose $|b^2-1|/e$ tends to infinity along examples with $e\to0$. Orient each vertical axis separately so the Steiner points have heights $t,u\ge0$. Center horizontal coordinates at the respective empirical means. Then $x'=ax$ still holds and the centers have horizontal coordinates $O(\sqrt e)$.

The variance of $|y|$ is bounded above by one and below by a positive absolute constant in each cloud. Indeed an interval of length $s$ pulls back to two strips of total area in the hull at most $2s$. By the counting estimate a fixed sufficiently short interval about the mean contains at most half the mass. Hence $b$ stays bounded above and away from zero.

If $t$ tends to infinity on a subsequence, so does $u$ by the disk inclusions. Both clouds then have constant vertical sign and the variance estimate gives the required bound. Otherwise pass to finite limits $t_0,u_0,b_0$, using the same inclusions to bound $u$. The strip estimates give the identity in law

$$b_0|t_0+Z|\ \stackrel{d}{=}\ |u_0+Z|,$$

where $Z$ is the vertical coordinate of a uniform point in the radius $1/2$ disk. By the circular chord formula the mass of $|s+Z|$ in $[0,h]$ as $h\downarrow0$ has order $h$ for $s<1/2$, order $h^{3/2}$ at equality and is eventually zero for $s>1/2$. Thus the two centers belong to the same case.

If both limits are below $1/2$, take a fixed small rectangle $|x|\le l$, $|y|\le l$. It and its corresponding rectangle $|x'|\le al$, $|y'|\le bl$ are strictly inside the respective disks in the limit and hence inside the hulls eventually. They contain exactly the same number of labels. The counting estimate gives $4l^2|1-ab|=O(e)$.

If both limits are at least $1/2$, the two unscaled folded laws have support intervals of length one. Thus $b_0=1$ and $u_0=t_0$ by their endpoints. Take $|x|\le l$, $\big||y|-t_0\big|\le l$ for a fixed small $l>0$, and its image $|x'|\le al$, $\big||y'|-bt_0\big|\le bl$. In each pair the positive rectangle lies strictly inside the limiting disk and the negative rectangle strictly outside. Again $4l^2|1-ab|=O(e)$. In either case the horizontal estimate contradicts the assumed divergence.

## Consequences and sharpness

A translate of the unit triangular lattice has at least $\eta D^2$ points in a disk of diameter $D$ by averaging over a fundamental cell. Thus the minimum diameter for $n$ labels is at most $\sqrt{n/\eta}$. For minimizing sources with target diameter no larger the error is $O(1/D)$.

Take the unit triangular lattice inside a centered disk of even integer diameter $L$, with a horizontal lattice row through the origin and the origin a lattice point. Its horizontal diameter is $L$ and $n=\eta L^2+O(L)$ by counting fundamental cells in the boundary strip. Stretch horizontally by $1+1/L$. Separation persists and $D=L+1$, so $e$ and the squared scale error both have order $1/L$. Interchanging axes gives the other scale. Stretching instead by $1+L^{-1/2}$ shows the necessity of the density term as well. These examples concern general dense pairs. Strict improvement at smaller scales and the original Erdős minimizer question remain open.
