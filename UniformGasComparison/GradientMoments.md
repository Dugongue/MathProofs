# The exact gradient moment in microscopic limits

Let $g=\rho^{1/3}$ be the cube root of the summed density of a Euclidean fixed-count optimizer, $F=\int g^4$, $K=\int|\nabla g|^2$ and $C_N$ its Lieb–Oxford ratio. Sample $x$ with probability $g^4dx/F$ and put $u_x(z)=g(x+z/g(x))/g(x)$. We prove, uniformly in the count, for $0<\gamma<1/2$,

$$
\mathbb E_x|\nabla u_x(0)|^{2+\gamma}\le c_\gamma.
$$

In particular along any sequence with limiting profile law $\nu$ as in [Microscopic limits](MicroscopicLimits.md),

$$
\boxed{\lim K/F=\mathbb E_\nu|\nabla u(0)|^2.}
$$

The limit is taken on that subsequence. This informal result does not show the moment vanishes.

## Uniform local estimates

By the [contact and separation estimates](PeriodicOptimizers.md) and [row Hessian inequality](RowHessians.md), $g$ is compactly supported, Lipschitz and locally semiconvex with

$$
-\Delta g\le (4\pi/\alpha)g^3,\qquad \alpha=4C_N/3
$$

distributionally. Indeed the diagonal trace gives the inequality almost everywhere on the positivity set, the singular Hessian part is positive semidefinite and the almost-everywhere Hessian at zeros is positive semidefinite. The coefficient is uniformly bounded since $C_N\ge C_1>0$.

Use the following local estimate in any translated, dilated coordinates retaining the scaling of $g$. A bound on $\int_{B_4}g^{15/4}$ gives bounds for the supremum, Lipschitz constant and semiconvexity constant on $B_1$, independent of $N$. Moreover each point of almost every row in $B_1$ is separated from every other point of that row by a distance bounded below in terms of the same data.

First subtract the Newton potential of $g^3 1_{B_4}/\alpha$ from $g$. The remainder is subharmonic, with upper bound on $B_3$ by the mean-value inequality and the integral of $g$. The potential belongs to $L^{15/2}$ with controlled norm by Hardy–Littlewood–Sobolev applied to $L^{5/4}$. Repeat on $B_3$ using $g^3\in L^{5/2}$ to obtain a uniform bound $L$ on $B_{5/2}$ by Hölder.

At a selected point $x=X_i\in B_2$, average the contact inequality (2) of [Periodic optimizers](PeriodicOptimizers.md) on the radius $s=1/4$ sphere. Newton's theorem gives

$$
\sum_{j\ne i}(|x-X_j|^{-1}-s^{-1})_+
\le \alpha L +\frac{2\pi}3 L^3 s^2 .
$$

Here $\alpha$ is also uniformly bounded by the ordinary Lieb–Oxford inequality. This yields the separation. On a fixed smaller ball about $x$ the lower touching function $B_x$ from that inequality satisfies $B_x\le g\le L$, $B_x(x)=g(x)\ge0$, and $-\Delta B_x=4\pi g^3/\alpha$. Subtract the local Newton potential $p$ of $g^3/\alpha$ on this ball. The function $L-B_x+p$ is nonnegative harmonic with bounded center value. Interior harmonic estimates and boundedness of $\nabla p$ give a uniform gradient bound for $B_x$ on a concentric half-ball. Contact at almost every positive center, and the zero barrier elsewhere, give the Lipschitz bound on $B_{3/2}$ by swapping centers. Interior Schauder estimates on still smaller balls now control second derivatives of the touching functions centered on $B_1$. The resulting lower bounds for second differences extend by continuity. This proves the local estimate.

## Controlling the low-density region

Choose $R(x)>0$ by

$$
R(x)^{3/4}\int_{B_{R(x)}(x)}g^{15/4}=1,\qquad m(x)=1/R(x).
$$

There is a unique such radius by continuity and strict increase after positive mass is reached. Ball inclusion gives Lipschitz constant one for $R$. The centered maximal function bound with exponent $16/15$ gives

$$
\int m^4\le c\int (\mathcal M(g^{15/4}))^{16/15}\le c F .
$$

Rescale by $g\mapsto R(x)g(x+R(x)z)$ on the unit ball. The defining integral becomes one, so the interior estimate above, with all ball radii reduced by a factor four, implies

$$
g\le cm,\quad |\nabla g|\le cm^2,\quad |\nabla m|\le m^2
$$

almost everywhere, the last bound by the radius Lipschitz property.

For $0<\delta<1$, test the subsolution inequality against $m^\delta[(g+\epsilon)^{1-\delta}-\epsilon^{1-\delta}]$ for $\epsilon>0$. This compactly supported Lipschitz test is legitimate by nonnegative mollification. The main left term is

$$
(1-\delta)\int m^\delta(g+\epsilon)^{-\delta}|\nabla g|^2.
$$

The term from differentiating $m$ has absolute value bounded by $c\int m^{1+\delta}g^{1-\delta}|\nabla g|\le c\int m^4$. The right side is at most $c\int m^\delta g^{4-\delta}\le cF$. Letting $\epsilon\downarrow0$ gives

$$
\int_{\{g>0\}}(m/g)^\delta|\nabla g|^2\le c_\delta F.
$$

Since $|\nabla u_x(0)|=|\nabla g(x)|/g(x)^2\le c(m(x)/g(x))^2$ almost surely, take $\delta=2\gamma$ to obtain the moment bound.

## Moving the origin and passing to the limit

The local estimates imply that convergence of these profiles in local $L^4$ gives locally uniform convergence of their continuous representatives, by compactness on every fixed ball. The limits are locally semiconvex. In particular $u(0)=1$. To justify differentiability at the sampled origin, we record the following identity for the limiting law. For $u(z)>0$ write

$$
T_z u(y)=u(z+y/u(z))/u(z).
$$

For nonnegative measurable tests $h$ on profile and displacement,

$$
\mathbb E_\nu\int_{\{u(z)>0\}} h(u,z)\,dz
=\mathbb E_\nu\int_{\{u(z)>0\}} u(z)^7 h(T_z u,-zu(z))\,dz .
$$

Before passage to the limit this is just interchanging $x,y$ in $g(x)^7 dx\,dy/F$, with $y=x+z/g(x)$ and both densities positive. First pass to the limit for bounded continuous tests with compact displacement support and a continuous cutoff of $u(z)$ supported inside $(0,\infty)$. On the right this cutoff becomes the same function evaluated at $1/u(z)$, keeping the displacement bounded there as well. Local uniform convergence gives continuity of the integrals on the closure of the profile family. Exhaustion and uniqueness of measures give the stated identity.

Take $h$ to indicate nondifferentiability of the profile at zero and $|z|\le1$. The right side vanishes since each locally Lipschitz profile is differentiable almost everywhere. The left weight is positive by continuity at zero. Hence the limiting profile is differentiable at zero almost surely. Under locally uniform convergence with common local semiconvexity bounds, gradients at differentiability points of the approximants at zero converge to the gradient at zero whenever the limit is differentiable there. This follows by squeezing between forward and backward difference quotients with a quadratic correction.

Use a Skorokhod representation of the weak convergence of laws in local $L^4$ to apply this observation almost surely. The higher moment bound gives uniform integrability of the squared gradients. Their expectations are exactly $K/F$ since $\nabla g=0$ almost everywhere on $\{g=0\}$. This proves the formula. Together with [Microscopic limits](MicroscopicLimits.md), it identifies the matrix saturation problem with excluding a nonzero gradient at a typical sampled origin.
