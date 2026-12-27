# A scale-invariant gradient error for the uniform gas comparison

For a bounded-count law in three dimensions let $G$ be its Euclidean Coulomb gain (Hartree energy with factor $1/2$ minus expected unordered pair cost), $\rho$ its summed density, $w=\rho^{1/3}$, $F=\int w^4$ and $K=\int|\nabla w|^2$. Assume $0<F<\infty$ and a square-integrable weak gradient. With $U=-e_{\rm UEG}$ and a universal finite constant $c$ we prove

$$
\boxed{G\le UF+cF^{4/5}K^{1/5}.}
$$

Consequently $C_{\rm LO}=U$ is equivalent to existence of a sequence of fixed-count laws approaching $C_{\rm LO}$ with $K/F\to0$. The argument gives no such sequence unconditionally. This is an informal proof.

We use the stopped plane idea of David Ganz, *Plane cuts and finite witnesses for the sharp Lieb–Oxford constant*, [version 1](https://hexagonmath.org/2612.08986v1), with a different geometric stopping rule. Other inputs are the uniform gas limit and Graf–Schenker localization of [Lewin, Lieb and Seiringer](https://arxiv.org/pdf/1705.10676), the [Neumann comparison](DensityBounds.md) following from [jellium equality](https://arxiv.org/pdf/1905.09138), and the ordinary Lieb–Oxford inequality. Its bounded-count version follows by replication as in [Periodic optimizers](PeriodicOptimizers.md). Constants denoted by $c$ can change between bounds.

## Adaptive cuts

We prove $G\le UF+c(F/r+r^4K)$ for every $r\ge1$. Initially take bounded support and finite expected pair cost. When total mass exceeds $r^3$, let $\ell(x)$ be the least radius with mass $r^3$ in the centered ball. It is positive, finite and 1-Lipschitz by inclusion. The small-total-mass case is treated below.

Run a stationary isotropic Poisson process of planes in time, normalized so planes separating two points at distance $d$ arrive at rate $d$. Take uniform directions and Lebesgue offsets with rate factor two, since the mean absolute direction cosine is $1/2$. At times $t=2^j$ for integers $j$, freeze every still active cell $B$ with diameter $D(B)\le\inf_B\ell$. Frozen cells are never cut again. Let $B_x,\tau_x$ be the terminal cell and time at $x$. Write $B_t(x)$ for the cell of the unrestricted process.

The radius of $B_t(x)$ about $x$ has tail at most $c e^{-c'ts}$ at radius $s$. Require a plane in each of six small angular caps about the signed coordinate axes, with positive offset from $x$ between $s/8$ and $s/4$. The intersection of their half-spaces containing $x$ lies inside the radius $s$ ball. Thus cells are bounded polytopes almost surely. On any compact region the construction starts unambiguously because as $t\downarrow0$ eventually no plane hits any fixed larger ball, while $\ell$ stays bounded on the region. If $D(B_t(x))\le\ell(x)/2$, the cell qualifies to freeze. The dyadic tail sum gives $\mathbb E\tau_x\le c/\ell(x)$.

For an active cell with random count $n_B$, the instantaneous expected loss of gain from cutting it is $(\mathbb E n_B-\operatorname{Var} n_B)/2$. The separation rate cancels the reciprocal distance in both the density product and the pair sum. Integrating this intensity identity and dropping the variance gives

$$
G\le\mathbb E\sum_B G_B+\tfrac12\int\rho(x)\mathbb E\tau_x\,dx
\le\mathbb E\sum_B G_B+cF/r. \tag{1}
$$

Here $G_B$ is the gain of the restricted law in a terminal cell. First integrate up to a finite time, since only finitely many planes hit the support hull, then use domination by the original Hartree and expected pair costs. The last bound uses $1/\ell(x)\le c(\mathcal M\rho(x))^{1/3}/r$ and Hölder with the strong $L^{4/3}$ bound for the centered maximal operator $\mathcal M$.

## Thin cells and face counts

Write $J(B)$ for the number of faces. For every fixed nonnegative integer $p$,

$$
\mathbb E\frac{(1+J(B_x))^p}{|B_x|}\le c_p\ell(x)^{-3}. \tag{2}
$$

At the terminal dyadic time $t$, the unrestricted parent at $t/2$ has diameter at least $\ell(x)/2$ since it failed the test. For unrestricted cells we claim

$$
\mathbb E\left[\frac{(1+J(B_t(x)))^p}{|B_t(x)|}
1_{\{D(B_{t/2}(x))\ge s\}}\right]\le c_p t^3 e^{-c'ts}.
$$

By scaling and stationarity take $t=1$ and average over $x$ in a unit cube. Each cell contributes at most its face weight since the volume cancels. The number of cells meeting the cube is at most a polynomial in the number of planes hitting it (successively add planes, each cut into at most quadratically many regions). All parent cells meeting the cube lie in a common random ball about the cube center whose radius has exponential tail by the six-cap argument with offsets beyond the cube. Thus the maximum face count of relevant children has all moments. Indeed on radius interval $[n,n+1)$ bound it by the number of time-one planes hitting the radius $n+1$ ball, whose moments grow polynomially, and sum by Cauchy–Schwarz against the radius tail. A parent of diameter at least $s$ forces radius at least $s/2$. Another Cauchy–Schwarz proves the claim. Sum over dyadic times to obtain (2).

## Pointwise comparison

At a Lebesgue point $x$ with $w(x)>0$ put

$$
\eta(x)=\frac{(\mathcal M(|\nabla w|^{12/7})(x))^{7/12}}{w(x)^2}.
$$

Then $\int w^4\eta^2\le c K$ by the strong maximal inequality at exponent $7/6$. Use coordinates $z=w(x)(y-x)$ and replace $w$ by $w(y)/w(x)$, so the normalized value at zero is one. Both gain and denominator scale by the same factor. In these coordinates Sobolev–Poincaré with exponent $12/7$ and telescoping averages on successive half-radius balls give

$$
\left(\frac{1}{|B_s(0)|}\int_{B_s(0)}|w-1|^4\right)^{1/4}\le c s\eta(x).
$$

Indeed the inequality relative to the ball average follows by scaling, and the difference of consecutive averages is bounded by the same right side up to a constant, summable along the halving sequence.

If $r\eta(x)$ is below a sufficiently small universal threshold, the mass in $B_{r/4}$ is less than $r^3$ and that in $B_r$ is greater, by the displayed estimate. Thus $\ell$ in these units lies between $r/4$ and $r$. If total mass is at most $r^3$ no such points exist, so $F\le cr^2K$ and ordinary Lieb–Oxford suffices. Otherwise use the terminal cell $B=B_x$ at such a point, still in normalized coordinates. It lies inside $B_r(0)$.

Place $B$ inside a cube $Q$ of side $4r$. Fill $Q\setminus B$ independently at intensity one with gain at least

$$
U|Q\setminus B|-c(1+J(B))^p r^2
$$

for a fixed integer $p$. To see this, cut by all face planes of $B$. There are at most cubically many convex regions in the number of planes, each with polynomially many edges. Triangulate their faces and cone to interior points, retaining regions outside $B$. Every resulting tetrahedron has surface area at most $cr^2$. On any tetrahedron $T$ the bounded-count uniform gain supremum is at least $U|T|-|\partial T|/8$. This is the localization direction of [Finite tests](FiniteTests.md) using Graf–Schenker on a large unit-density canonical cube. Only bounded-count restrictions occur, and the overlap derivative formula applies to every tetrahedron. Take independent near-optimizers, absorbing an arbitrarily small error.

The augmented density $\sigma$ satisfies $\|\sigma-1\|_{4/3,Q}\le c\eta r\cdot r^{9/4}$ by factoring $w^3-1$ and applying Hölder. Its Neumann energy is at most $c\|\sigma-\bar\sigma\|_{6/5,Q}^2\le c\eta^2 r^7$ by Sobolev duality on the cube. Apply the Neumann comparison, bound the mean term by Jensen, and subtract the filler gain. With $F_B=\int_B w^4$ this gives

$$
G_B-UF_B\le c\big((1+J(B))^p r^2+\eta^2r^7\big).
$$

If $F_B\ge |B|/16$ divide by $F_B$. Otherwise $\int_B|w-1|^4\ge |B|/16$ by the reverse triangle inequality, whence $|B|\le c(\eta r)^4 r^3\le c\eta^2r^7$. In this case ordinary Lieb–Oxford gives the same ratio estimate

$$
\frac{(G_B-UF_B)_+}{F_B}
\le c\frac{(1+J(B))^p r^2+\eta^2r^7}{|B|}.
$$

The volume here is normalized, so (2) bounds its expected weighted reciprocal by $c r^{-3}$. The expected ratio is at most $c(1/r+\eta^2r^4)$. This bound also holds when $r\eta$ exceeds the threshold by ordinary Lieb–Oxford. Integrating against the original $w(x)^4dx$ counts each cell's positive excess once, omitting zero-mass cells. Substitution in (1) proves the asserted estimate.

## Limits and equivalence

For unbounded support thin independently with retention $\chi(x/T)^3$ for a smooth compactly supported cutoff between zero and one equal to one near zero. The new cube root is $\chi(x/T)w$. Its gradient converges in $L^2$ since $T^{-2}\int_{|x|\le cT}w^2=O(T^{-1})$ by $w\in L^3$. Pair and Hartree energies converge by domination. Infinite expected pair cost is trivial. Optimize with $r=(F/K)^{1/5}$ if $K\le F$, using ordinary Lieb–Oxford otherwise. Zero gradient is impossible for positive finite mass.

If $K/F\to0$ along near-maximizers the result implies $C_{\rm LO}\le U$, and the reverse follows by unit-density cube trials. Conversely, if equality holds, take canonical unit-density cube trials of side $L\to\infty$ approaching $U$. Translate each entire configuration by a common random shift with density given by a product of normalized copies of $(1-t^2)_+^3$ scaled to width $s=L^{-1/2}$. Pair costs are unchanged. Plancherel and $1-|\widehat k(s\xi)|^2\le c s^2|\xi|^2$ for the unscaled shift kernel $k$ bound the Hartree loss by $cs^2 L^3$. The smoothed density is a product of one-dimensional profiles, each one in the interior and varying on boundary strips of width $2s$. Their cube roots have derivative bounded by $c/s$ since each profile vanishes to fourth order at its outer edge. Hence $F\sim L^3$ and $K\le cL^2/s$. These laws retain the limiting ratio and have $K/F\to0$.
