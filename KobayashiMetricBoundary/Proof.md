# Every projective Kobayashi quotient occurs as the metric boundary of a taut smooth affine variety

*Research note. Independent verification is pending.*

## 1. Realization theorem

Let $B$ be a nonempty connected smooth projective complex variety and $d_B$ its Kobayashi pseudodistance. Write $B_0$ for the compact metric space obtained by identifying points at zero distance.

**Theorem.** There is a connected smooth affine variety $U$ that is taut and Kobayashi hyperbolic and whose metric completion satisfies

$$
\widehat U\setminus U\ \simeq\ B_0
$$

**isometrically**, with the distance induced from the completion. The completion is not locally compact at any boundary point. One can take the dimension of $U$ arbitrarily large.

In particular every smooth projective hyperbolic variety, including products of compact curves of genus at least two, occurs with its full Kobayashi distance. The boundary need not itself be a manifold. For example, one may use the smooth projective hypersurface resolving the compact hyperbolic Moishezon space in *A compact hyperbolic Moishezon space invisible to maps into schemes*. Its metric quotient is the singular space with its intrinsic distance.

The word boundary here has the elementary meaning of newly added Cauchy limits. No ideal boundary defined by geodesic rays is involved. The problem is to control shortcuts between approaching sequences. We will use a projection onto $B$ for the lower bound and transverse perturbations of holomorphic disks for the reverse inequality.

## 2. An affine variety with two projections

Put $b=\dim B$. Embed $S=B\times\mathbf P^1$ by a Segre embedding in $\mathbf P^q$, then linearly in $\mathbf P^N$. Fix a hyperplane $L$ containing $\mathbf P^q$. Choose an integer $m>2b+1$. We take $N$ so large that $N-q-1>b+1$ and $N-2-b-1\ge m+b+1$. All choices are over $\mathbf C$.

Use *Prescribing the zero class of the Kobayashi pseudodistance on a smooth hypersurface* to obtain a smooth hypersurface $H$ containing $S$. We also require $H\cap L$ smooth. Indeed, in the indicated construction the twisted ideal generators permit all normal derivatives to $\mathbf P^q$ inside $L$ at a fixed point of $S$. Singularity of the section there imposes at least $N-1-q$ independent conditions, more than the dimension of $S$. Bertini applies off $S$.

Let $I\subset B\times H$ be the graph of the projection $S\to B$, written with $B$ as first factor. We construct a smooth complete intersection $W\subset B\times H$ of $m$ sufficiently ample divisors through $I$, with projections $\pi:W\to H$ and $p:W\to B$, satisfying

1. $\pi$ is finite onto its image and $\pi^{-1}(S)=I$ as sets.
2. $D=\pi^{-1}(H\cap L)$ is a smooth divisor.
3. For every $b_0\in B$ the fiber $W_{b_0}$ and its hyperplane section by $L$ are smooth complete intersections of the expected dimensions in a neighborhood of the ruling line $\{b_0\}\times\mathbf P^1\subset I$.

Here the reference to complete intersections in a fiber means equations in $\mathbf P^N$, with $H$ counted as one of them. To verify the construction take all $m$ equations from independent copies of the sections of a high power of a product very ample bundle twisted by the ideal of $I$. These bundles are generated as ideal sheaves after twisting, and the equations on a fiber of the first projection can be represented by homogeneous forms in $\mathbf P^N$ by projective restriction in high degree.

Outside $I$ the system has no base points. Consequently general choices have no common zero on $(B\times S)\setminus I$, by $m>\dim(B\times S)$, and give smooth transverse intersections away from $I$ in both $B\times H$ and $B\times(H\cap L)$ by Bertini. At a point of $I$ the differentials restricted to the vertical space $T(H\cap L)$ vary over the full annihilator of the tangent to the ruling line. Indeed the intersection of $T I$ with this vertical space is precisely that tangent line, and the ideal generators supply the full conormal space. The annihilator has dimension $N-3$. Failure of independence of $m$ such differentials has codimension $N-3-m+1>\dim I$ by the choice of $N$. This proves smoothness along $I$ including the assertion on every fiber. The intersection $W$ is connected, for instance by connectedness of successive ample divisors on the smooth connected partial intersections of dimension at least two. For the latter one can apply the same smoothness argument to all initial segments.

For finiteness it remains to rule out positive-dimensional fibers above $h\in H\setminus S$. Choose one fixed power giving global ideal generators, and then increase it by $k>N$ further powers. At $h$ all the restricted generators on $B$ have empty common zero set. On any integral positive-dimensional subvariety $Z\subset B$ one can use a generator nonzero at its generic point times arbitrary degree-$k$ monomials in the very ample coordinates of $B$, using a section in the other factor nonvanishing at $h$. These give restriction rank at least $k+1$ by powers of a nonconstant linear ratio. If $b>0$, a positive-dimensional common fiber requires a first failure to cut dimension properly among the first $b$ forms. At that step the form vanishes identically on a positive-dimensional component of the preceding intersection, imposing at least $k+1$ conditions. There are finitely many components for each preceding tuple. Dimension counting in this incidence over $h$ still gives a proper bad locus since $k+1>\dim H$. For $b=0$ the fibers are automatically finite. This proves quasi-finiteness and hence finiteness by properness.

Set $U=W\setminus D$. It is smooth, connected, and finite over a closed subvariety of the affine $H\setminus L$, so it is affine.

## 3. Disks off the boundary

The derivative estimate on $H\setminus S$ implies $H\setminus L$ is Kobayashi hyperbolic. It is also taut. Here one may apply the height proof in Sections 2 and 3 of *A taut affine hypersurface where every bounded number of disks gives the wrong asymptotic distance*. We justify explicitly the change from a linear plane to the present $S$. The degree-$a$ ideal generators may be chosen to include all products of an equation $\ell$ of $L$ by monomials of degree $a-1$, since $S\subset L$. Hence their normalized norm $\sigma$ on unit homogeneous vectors is at least a positive multiple of $|\ell|$. This is exactly the generator bound used in the height proof. It gives, for all disks $f$ in $H\setminus L$, with $h=1+\log\|x\|$ on lifts satisfying $\ell(x)=1$ for a unit linear form,

$$
h(f(z))\le A e^{2d_{\mathbb D}(0,z)}h(f(0)).
$$

This estimate and properness of $\pi$ on $U$ imply tautness of $U$. After re-centering a nondisappearing subsequence of disks at points approaching a point of $U$, the images of all compact subdisks stay in fixed compact subsets of $U$. Apply Montel in an affine embedding. In particular $U$ is hyperbolic, since unbounded disk derivatives at centers in a compact set would contradict local uniform convergence of such a subsequence.

## 4. Which Cauchy limits are added?

First every point of $I$ has the following property. All sequences from $U$ tending to that point in $W$ are Cauchy and give the same completion point, and the completion point is unchanged along a ruling line. In fact the proof of Lemmas 1 and 2 of *An affine hyperbolic hypersurface whose completion adds one point and admits no holomorphic realization* works in each fiber $W_{b_0}$ from Section 2. We detail the extension to several equations to clarify the rate estimate.

Take coordinates in which $L=(x_N=0)$ and a parametrization $a(z)=e_0+ze_1$ of the ruling line off one point. Write the $m+1$ fiber equations as a vector $F$. The Jacobian in the coordinates $x_0,\ldots,x_{N-1}$ at $a(z)$ has full row rank for every finite $z$ by smoothness of the hyperplane section in the fiber. It has a polynomial right inverse $V(z)$ by Bézout on its maximal minors. Adjoin a zero last row to this inverse. Then

$$
F(a(z)+s e_N+V(z)u)=u+sP(z)+E(z,s,u),
$$

where $E$ has order at least two in $s,u$. On $|z|\le R$, $R\ge1$, the coefficients and the entries of $V$ are bounded by $C R^A$ for some $A\ge1$. Choose $R=|s|^{-\alpha}$ with $0<\alpha A<1/8$. For small $s\ne0$, the map $u\mapsto-sP-E$ is a strict contraction on $\|u\|\le |s|^{1/2}$, with derivative bounded by $C'R^A(|s|+|s|^{1/2})$. Its holomorphic fixed point gives a disk in $U$ of radius $R$. At zero and at $|s|^{-\alpha/4}\le|z|\le |s|^{-\alpha/2}$ the disk approaches the two chosen endpoints with respective normal coordinates $s$ and $s/z$ up to relative errors $O(|s|^{3/8})$. The other coordinates in the two charts differ from their limiting values by $O(|s|^{\alpha/4})$.

The distance from zero to $z$ in this source disk is $O(|s|^{\alpha/2})$. The coordinate errors cost $O(|s|^{\alpha/4})$ inside punctured product charts on $W$, using disks of radius half the current normal modulus for the normal errors. Thus for transverse disks at two chosen points on the line the distance between the parameters $s$ and $s/z$ is $O(|s|^{\alpha/4})$. To compare two parameters at the same point, first suppose their moduli $a\ge t$ obey

$$
t\ge a^{(1+\alpha/2)/(1+\alpha/4)} .
$$

Then the two attainable intervals of normal moduli at the other endpoint intersect. Choose a common parameter, adjusting the argument of $z$ separately, and add the two bounds. For smaller $t$ iterate with radii obtained by repeatedly raising $a$ to the exponent in the display. The sum of costs tends to zero with $a$. Finally arbitrary sequences tending to a point of $I$ differ from transverse disks at the same normal coordinate by vanishing distance in a punctured product chart. This proves the assertion and defines a point $\xi_{b_0}$ for each $b_0$.

These points are outside $U$ by the ordinary topology of a hyperbolic manifold. Conversely every Cauchy sequence has a subsequence converging in $W$. If the limit is in $U$, the subsequence converges intrinsically by local charts. A limit in $D\setminus I$ is impossible. Its projection would give a Cauchy sequence in $H\setminus L$ approaching $(H\cap L)\setminus S$. There the uniform disk derivative estimate holds on an ordinary compact neighborhood. A sufficiently short chain starting near the limit stays in that neighborhood along the marked geodesics. After disk automorphisms all those centers admit a fixed smaller parameter disk mapping to a coordinate chart where $H\cap L$ is $w=0$. Schwarz–Pick in the punctured coordinate disk bounds differences of $\log\log(1/|w|)$ by a constant times the short chain length. The function would have to remain bounded, contradicting convergence to the divisor. Thus all new limits are represented by the $\xi_{b_0}$.

No new point has a relatively compact neighborhood in the completion. Indeed every ball about $\xi_{b_0}$ contains the intersection of $U$ with some ordinary neighborhood of a chosen point of its line in $W$. Otherwise a sequence approaching that point would contradict the established convergence. This neighborhood meets $D\setminus I$ by dimension, so it contains sequences from $U$ with no Cauchy subsequence as just proved.

## 5. The exact boundary distance

Distance decrease for $p:U\to B$ and continuity of $d_B$ give

$$
d_{\widehat U}(\xi_b,\xi_{b'})\ge d_B(b,b').
$$

For the reverse bound let $g:\mathbb D\to B$ be a disk and choose one point of the $\mathbf P^1$ factor. This gives a disk $\widetilde g$ in $I\subset D$. On each compact subdisk it is a uniform limit of holomorphic disks in $U$ defined on a neighborhood of that subdisk.

Indeed, the pullback of the normal line bundle of $D\subset W$ to the unit disk is holomorphically trivial. Lift a nowhere-zero section to a holomorphic vector field along $\widetilde g$ by the vanishing of first coherent cohomology on the disk. Its graph in $\mathbb D\times W$ is a closed Stein submanifold, hence has a Stein neighborhood by [Siu's theorem](https://www.numdam.org/article/AIF_2005__55_3_733_0.pdf). Extend the field there as a vertical holomorphic vector field by Cartan's theorem B. Its local flow for small nonzero times moves the graph off $D$ uniformly on the compact subdisk, since the normal derivative never vanishes. This gives the desired approximations.

For any two parameters use distance decrease on radii tending to one, and take the transverse perturbations to zero first on each fixed radius. Section 4 identifies their limiting endpoints. This gives

$$
d_{\widehat U}(\xi_{g(z)},\xi_{g(w)})\le d_{\mathbb D}(z,w).
$$

Sum over the disks of any chain in $B$ and take the infimum. The resulting equality of distances identifies the full metric boundary isometrically with $B_0$, proving the theorem.
