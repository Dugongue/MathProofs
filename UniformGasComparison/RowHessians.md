# Row Hessians and the cube-root gradient of Lieb–Oxford optimizers

This informal note uses [Periodic optimizers](PeriodicOptimizers.md) and [Gradient comparison](GradientComparison.md). For a Euclidean optimizer at count $N$, put $g=\rho^{1/3}$, $F=\int g^4$, $K=\int|\nabla g|^2$ and $\alpha=4C_N/3$. Existence follows from [Rosenzweig](https://arxiv.org/pdf/2608.17155). We obtain the bounds

$$
\alpha K+8\,\mathbb E\max_{E}\sum_{ij\in E}
\frac{1}{|X_i-X_j|^3g(X_i)g(X_j)}\le4\pi F,
\qquad
\alpha K\le(4\pi-\eta)F\quad(N\ge2)
$$

for a universal $\eta>0$, where $E$ runs over matchings of the row. We also give a stronger semidefinite optimization whose asymptotic saturation would imply the uniform gas conjecture. Saturation remains open.

## A matrix inequality at each row

The argument also works on a cubic torus of volume $V$, replacing $C_N$ by the periodic optimum $T_N$. Use $1/V=0$ in Euclidean space. Write $G$ for the corresponding kernel, $v=G*\rho$ and $g_i=g(X_i)$. Almost every row minimizes

$$
\mathcal L(X)=\sum_{i<j} G(X_i-X_j)-\sum_i(v-\alpha g)(X_i).
$$

Indeed differentiating the excess of gain over the optimal constant times $F$ toward a smooth trial law gives $\mathbb E_{\rm trial}\mathcal L\ge\mathbb E\mathcal L$. Approximation of any collision-free row and continuity give the assertion.

The contact estimates of [Periodic optimizers](PeriodicOptimizers.md) give a Lipschitz representative of $g$ and uniform separation at fixed count. The potential $v$ has locally bounded second derivatives by Schauder regularity. The lower touching functions in (2) of that note thus have Hessians bounded from below uniformly in a common neighborhood of their centers on the support. This gives local semiconvexity of $g$. More explicitly, at almost every positive center the second difference in any sufficiently small direction is at least minus a constant times squared step size. At a zero center this follows from nonnegativity, and continuity extends it everywhere. In Euclidean space the support is compact.

By Alexandrov's theorem second-order Taylor expansions hold at almost every selected point since the marginals are absolutely continuous. Thus the block Hessian of $\mathcal L$ is positive semidefinite almost surely. Its off-diagonal blocks are $-\nabla^2G(X_i-X_j)$ and its diagonal blocks have trace

$$
a(X_i),\qquad a=4\pi(\rho-1/V)+\alpha\Delta_{\rm ac}g ,
$$

where the subscript denotes the absolutely continuous part of the distributional Laplacian. In particular $a\ge0$ almost everywhere on $\{g>0\}$. The singular part of $\Delta g$ is nonnegative. Integration by parts gives

$$
\int ga\le4\pi F-\frac{4\pi}V\int g-\alpha K.
$$

One may test the Laplacian measure against smooth mollifications of $g$, which converge uniformly and in the gradient norm.

For each row define

$$
M(X)=\max_{R_iR_i^\top=I_3}
2\sum_{i<j}\frac{\operatorname{tr}(R_i^\top\nabla^2G(X_i-X_j)R_j)}{g_i g_j},
\qquad R_i\in\mathbb R^{3\times 3N}.
$$

Equivalently optimize over positive semidefinite block matrices $(R_iR_j^\top)$ with diagonal blocks $I_3$. Positivity applied to the columns of the stacked matrices $R_i/g_i$ and summed gives $M(X)\le\sum_i a(X_i)/g_i^2$. Integrating yields

$$
\boxed{\alpha K+\frac{4\pi}V\int g+\mathbb E M(X)\le4\pi F.}
$$

For Euclidean matchings, assign mutually orthogonal three-dimensional subspaces to distinct pairs and singletons. Within a pair align the frames by the polar factor of the Coulomb Hessian. Its singular values are $(2,1,1)/|X_i-X_j|^3$. This proves the first inequality.

## Strict slack uniform in the particle count

We prove that the expected maximum matching sum without its factor eight is at least $cF$ for $N\ge2$. Denote that maximum in a restricted row inside a region $B$ by $Z_B$, the restricted gain by $H_B$, and $\int_B g^4$ by $F_B$. For every fixed mass bound $M_0$ and $\delta>0$ we first show

$$
H_B\le(C_1+\delta)F_B+c(M_0,\delta)\,\mathbb E Z_B
\quad\text{if }\int_B\rho\le M_0. \tag{1}
$$

This holds for arbitrary bounded-count laws, using the density of the original restriction in the matching weights. Normalize $F_B=1$ by dilation, omitting the trivial zero case. Gain and matching weights scale alike. Delete the points with $g>L$ for a large constant $L$. Their mean mass is at most $1/L$. Among the remaining points choose a maximal matching using only edges of length below $R$, for instance greedily in label order. Delete both endpoints of these edges. Their expected number is at most $2R^3 L^2\mathbb E Z_B$ since each chosen edge weighs at least $1/(R^3L^2)$.

If the deleted density has mass $m$, its Hartree energy is at most $C_1m^{2/3}$ by the one-particle inequality and scaling of mass. The original Hartree energy is at most $C_1 M_0^{2/3}$. Coulomb Cauchy–Schwarz thus bounds the Hartree loss by $2C_1(mM_0)^{1/3}$. Pair cost only decreases. Remaining points are separated by at least $R$. Cut by a uniformly shifted cubic grid of side $R/2$. Each cell contains at most one point, hence has mean mass at most one. Summing the one-particle inequality over the cells gives total within-cell Hartree energy at most $C_1$. The expected cross-cell Hartree energy is at most $\sqrt3 M_0^2/R$ by the separation probability bound $2\sqrt3|x-y|/R$.

Choose $R$ large, then $L$ large and finally $\mathbb E Z_B$ sufficiently small to make both errors together at most $\delta$. Above that positive threshold the crude Hartree bound gives (1) by enlarging its coefficient. Undo dilation.

Now use the stopped planes of [Gradient comparison](GradientComparison.md) at a fixed scale $r$ large enough to make the localization error at most $\delta F$. Each terminal cell has mean mass at most $r^3$ since its diameter is no greater than the radius containing that mass at any point in it. If the total mass is already at most $r^3$, take the whole law. Restricted matchings concatenate to a matching, so their maxima sum to at most the global maximum $Z$. Equation (1) gives

$$
C_N F\le(C_1+2\delta)F+c(r^3,\delta)\mathbb E Z.
$$

Choose $2\delta<C_2-C_1$ and use fixed-count monotonicity. This proves the claimed uniform lower bound and hence the second inequality.

## A lower bound from transverse displacements

In Euclidean space we also have

$$
4\pi F-\mathbb E M(X)\le c\sqrt{FK}. \tag{2}
$$

This estimate holds for arbitrary fixed-count laws with $g$ of finite gradient energy, positive finite $F$ and distinct points almost surely. The row maximum has the same definition even without stationarity. It is nonnegative by using mutually orthogonal frames.

For $t>0$ use a matrix covariance

$$
B_t(z)=\tfrac32\mathbb E[(I-uu^\top)\cos(k u\cdot z)],
$$

where $u$ is uniform on the unit sphere and $k$ independently has the distribution of the norm of a five-dimensional standard Gaussian divided by $t$. This is a positive semidefinite matrix kernel by the cosine difference formula, and $B_t(0)=I$. For $z\ne0$ and $r=|z|$ it satisfies

$$
\operatorname{tr}\big(\nabla^2|z|^{-1} B_t(z)\big)
=\frac{e^{-r^2/(2t^2)}}{t^2r}=:L_t(z).
$$

Indeed averaging in direction gives $3j_2(kr)/r^3$ with the spherical Bessel function of order two. This follows by integrating $(1-3s^2)\cos(krs)$ in the direction cosine. Weighting the radial law by $k^2$ gives $5/t^2$ times the seven-dimensional Gaussian radial law at the same scale. Use $15j_2(s)/s^2$ as the characteristic function of the first coordinate on the unit sphere in seven dimensions, as in [Averaged variations](AveragedVariations.md).

For nonnegative deterministic weights $b(x)\le1$ and $f=b\rho$, the ordered pair sum weighted by $b(X_i)b(X_j)$ against $L_t$ has expectation at least

$$
\iint f(x)f(y)L_t(x-y)\,dx\,dy
-c t^{-2}\|f\|_2^{2/3}\left(\int b^2\rho\right)^{2/3}. \tag{3}
$$

To prove this write $e^{-r^2/(2t^2)}/r$ as the integral of $e^{-(s+1/(2t^2))r^2}$ against $ds/\sqrt{\pi s}$ on the positive axis. The difference of density product and expected weighted ordered pair sum for each Gaussian is at most $\int b^2\rho$ by positive definiteness including the diagonal. It is also at most $c s^{-3/2}\|f\|_2^2$ by nonnegativity of the pair sum and Young's inequality. Integrating the smaller bound, splitting where they agree, proves (3). The density product itself for $L_t$ is at least $4\pi\int f^2-c t^2\int|\nabla f|^2$ by the translation estimate in $L^2$, since $\int L_t=4\pi$ and $\int |z|^2L_t=8\pi t^2$.

Choose nonnegative Lipschitz functions $\theta_j$ on the positive half-line supported on $[2^{j-1},2^{j+1}]$ with $\sum_j\theta_j^2=1$ and Lipschitz bounds $c2^{-j}$. For example use $\cos(\pi(\log_2 s-j)/2)$ on the support, zero elsewhere. Take the feasible block Gram matrix with blocks

$$
\sum_j\theta_j(g_i)\theta_j(g_l) B_{t_j}(X_i-X_l),\qquad t_j=A2^{-j}.
$$

The $j$th term after contraction uses weights $b_j=\theta_j(g)/g$ (zero where $g=0$). Formula (3) applies to bounded nonnegative weights of any size by homogeneity. Write $E_j=\{2^{j-1}\le g\le 2^{j+1}\}$. Then $f_j=g^2\theta_j(g)$, $\|\nabla f_j\|_2^2\le c2^{2j}\int_{E_j}|\nabla g|^2$, $\|f_j\|_2^2\le c2^{4j}|E_j|$, and $\int b_j^2\rho\le c2^j|E_j|$. Summing the two errors gives at most $c(A^2K+A^{-2}F)$ by bounded overlap. The main terms sum to $4\pi F$. All contracted pair terms are nonnegative, so the countable sum is legitimate. Take $A=(F/K)^{1/4}$ to obtain (2).

## What would suffice for equality

For Euclidean optimizers with $N\to\infty$, $\mathbb E M(X)/F\to4\pi$ is equivalent to $K/F\to0$ by the boxed estimate and (2). Either would imply $C_{\rm LO}=U$ by the gradient comparison. The matching estimate gives a strictly positive lower bound, with no conclusion that the full semidefinite value reaches $4\pi$.
