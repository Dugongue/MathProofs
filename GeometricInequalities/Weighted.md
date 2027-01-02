# Which mixtures satisfy the weighted Penrose hypotheses?

For $d\ge1$, a family of $d+1$ positive densities on a single Schwarzschild exterior determines a region in the $d$-simplex. A parameter belongs to the region when its mixture satisfies the geometric hypotheses of the weighted Penrose inequality. In dimension $n$, **every closed subset of the simplex occurs if and only if $d\le n$**. Even two arbitrarily small perturbations of the constant density can give a Cantor set of admissible mixtures.

Three different testing statements accompany this realization theorem.

* Geometric admissibility throughout the simplex is determined by its $n$-skeleton.
* The numerical mass inequality throughout the simplex is determined by its edges. Testing vertices alone can fail even when every vertex is geometrically admissible.
* Existence of one admissible mixture in a compact convex parameter set of dimension $D$ has a dual criterion with at most $D+1$ simultaneous tests and a common covector field. Both the test count and the coefficient of the squared gradient error are sharp, even for the resulting mass bound.

## Geometric setting

We use [Stephen McCormick, *Mass, Staticity, and a Riemannian Penrose Inequality for Weighted Manifolds*, SIGMA 22 (2026), 041](https://doi.org/10.3842/SIGMA.2026.041), in particular Definitions 2.1 and 2.2 and Theorems 1.2 and 1.5. The conformal mass identity in Theorem 1.2 is due to Law, Lopez and Santiago.

Let $(M,g)$ be a smooth, connected, oriented, complete asymptotically flat exterior with one end and smooth nonempty compact boundary $\Sigma$, in dimension $3\le n\le7$. Write

$$
a=\frac{n-2}{n-1},\qquad \kappa=2-a=\frac{n}{n-1},\qquad \omega=|\mathbb S^{n-1}|.
$$

Take $g-\delta_{\rm E}=O_2(r^{-\tau})$ in end coordinates and smooth positive densities $\rho_i=1+O_2(r^{-\tau})$, $0\le i\le d$, with $\tau>(n-2)/2$. Assume $R_g$ and $\Delta_g\rho_i$ are integrable. These assumptions ensure the scalar integrability and flux limits used below. We take $\Delta=\operatorname{div}\nabla$. For a density $\rho$ write $f=-\log\rho$ and set

$$
S_f=R_g+2\Delta f-a|df|^2,\qquad H_f=H-\partial_\nu f,
\qquad A_\rho(T)=\int_T\rho\,dA_g.
$$

Here $\nu$ on $\Sigma$ points toward the end and $H$ is the trace of the second fundamental form with the convention of positive outward mean curvature on round Euclidean spheres. McCormick's normalization gives

$$
m_\rho=m_{\rm ADM}(g)-\frac{1}{(n-1)\omega}
\lim_{r\to\infty}\int_{S_r}\partial_\nu\rho\,dA_g.
$$

Call $\rho$ **admissible** when $S_f\ge0$, $H_f=0$ on $\Sigma$, and $A_\rho(T)\ge A_\rho(\Sigma)$ for every smooth closed enclosing hypersurface $T$. McCormick's theorem yields

$$
m_\rho\ge P(A_\rho(\Sigma)),\qquad P(A)=\tfrac12(A/\omega)^a.
$$

Indeed the comparison metric is $\rho^{2/(n-1)}g$. Its scalar curvature is $\rho^{-2/(n-1)}S_f$, its hypersurface areas are $A_\rho$, and its ADM mass is $m_\rho$.

Use barycentric coordinates $\lambda_i\ge0$ with $\sum_i\lambda_i=1$ on $\Delta^d$, and put $\rho_\lambda=\sum_i\lambda_i\rho_i$. Areas and masses are affine in $\lambda$, as is $\rho H_f=\rho H+\partial_\nu\rho$. The key nonlinear identity is

$$
\rho S_f=\rho R_g-2\Delta\rho+\kappa\frac{|d\rho|^2}{\rho}. \tag{1}
$$

Thus the admissible set is closed, by continuity for each point and each enclosure.

## 1. A sharp dimension threshold

**Theorem 1.** If every mixture on at most $n+1$ vertices is admissible, then every mixture is admissible. Conversely, for each $1\le d\le n$ and every closed $C\subseteq\Delta^d$, there are $d+1$ densities on one fixed Schwarzschild exterior for which the admissible set is exactly $C$. They may be taken arbitrarily close to $1$ in $C^2$, and every mixture satisfies both boundary requirements. The densities may agree outside an arbitrarily small interior ball, even across all choices of the closed set.

**Reduction to the skeleton.** The linear boundary conditions pass from vertices to all mixtures. Suppose (1) is negative at a point $y$ for a mixture with more than $n+1$ positive coefficients. Choose a nonzero vector $p$ supported on those coefficients solving

$$
\sum_i p_i=0,\qquad
\sum_i p_i(d\rho_i-\rho_i\,d\log\rho_\lambda)(y)=0.
$$

There are at most $n+1$ scalar equations. Along the entire simplex segment through $\lambda$ in direction $p$, the covector $d\log\rho$ at $y$ is fixed. Hence $|d\rho|^2/\rho=\rho|d\log\rho|^2$ there is affine. One endpoint still violates (1), and its support is smaller. Iteration proves the assertion. In particular, the boundary of a simplex of dimension greater than $n$ cannot be its exact admissible set.

### A Neumann inverse on the fixed exterior

For the converse take $M=\{y\in\mathbb R^n:|y|\ge1\}$ with

$$
U(y)=1+|y|^{2-n},\qquad g=U^{4/(n-2)}\delta_{\rm E}.
$$

Here $R_g=0$ and $\Delta_g v=U^{-(n+2)/(n-2)}\Delta_{\rm E}(Uv)$. In geodesic distance $s$ from the horizon write $g=ds^2+r(s)^2g_{\mathbb S^{n-1}}$. Then $r(0)^{n-2}=4$, $r'(0)=0$, $r''(0)>0$, and $r'>0$ for $s>0$ with $r'\to1$. These follow from $r=|y|U^{2/(n-2)}$ and $ds=U^{2/(n-2)}d|y|$.

For a source $h$ supported in a fixed compact annulus away from the horizon, let $Gh$ solve

$$
2\Delta_g Gh=h,\qquad \partial_s Gh|_{s=0}=0,\qquad Gh\to0.
$$

For clarity, extend $h$ inside the unit sphere by inversion symmetry and take the decaying Newton potential $N$ solving $\Delta_{\rm E}N=\tfrac12 U^{(n+2)/(n-2)}h$ on $\mathbb R^n$. This source vanishes near zero. The Kelvin transform $|y|^{2-n}N(y/|y|^2)$ satisfies the same equation by the Kelvin formula and $U(y)=|y|^{2-n}U(y/|y|^2)$. It is bounded at zero, so its singularity there is removable. Both solutions decay, hence agree. Thus $Gh=N/U$ is inversion invariant, giving the Neumann condition. The Newton kernel bound and the interior Schauder estimate give a bounded map from $C^{0,\alpha}$ sources on the fixed support to $C^{2,\alpha}$ on each compact annulus, $0<\alpha<1$. Differentiating the kernel at infinity gives $O_2(|y|^{2-n})$ decay controlled by the source norm.

### Preparing independent gradients

Use coordinates $z\in\mathbb R^d$ with vertices $e_0=0,e_1,\ldots,e_d$ and extend mixtures affinely by $\rho_z=\rho_0+\sum_{j=1}^d z_j(\rho_j-\rho_0)$. Fix a ball $B$ with compact closure in the open exterior. Take a smooth radial cutoff $\psi$ equal to $1$ on an annulus containing $\overline B$ in its interior and supported away from the horizon and infinity. Put

$$
v_0=0,\qquad v_i=\psi y_i/U\quad(1\le i\le d).
$$

They are harmonic on $B$, and $dv_1,\ldots,dv_d$ there are independent since $y\mapsto y/U$ has positive tangential and radial derivatives. Choose a nonnegative smooth radial $\chi$ supported in compact transition annuli away from $\overline B$ and the horizon, dominating every $2|\Delta_g v_i|$. Set $w_i=G(-\chi)+v_i$. Then $2\Delta_g w_i\le0$ everywhere, with equality on $B$.

Take a smooth cutoff $0\le\eta\le1$ compactly supported in $B$ and equal to $1$ on a smaller ball. Choose an affine map $\xi\colon \mathbb R^n\to\mathbb R^d$ carrying this smaller ball onto a set containing $\Delta^d$. Let $K$ be the compact convex hull of $\xi(\operatorname{supp}\eta)\cup\Delta^d$. Fix $c>0$ small enough that

$$
2\kappa\left|\sum_{j=1}^d p_j\,dv_j(y)\right|_g^2\ge 2c|p|^2
\quad(y\in\operatorname{supp}\eta).
$$

Choose a smooth nonnegative function $\delta$ vanishing precisely on $C$ with $\delta(z)\le c\,\operatorname{dist}(z,C)^2/4$. For nonempty $C$, cover its complement by countably many positivity sets of nonnegative smooth bumps with compact supports in the complement. Scale bump $j\ge1$ to have $C^j$ norm at most $2^{-j}$ and height at most $2^{-j}c/4$ times the minimum squared distance of its support from $C$. Their sum works. For $C=\varnothing$ simply take $\delta=1$ and omit the distance condition.

### Prescribing exactly the desired set

For the unknown densities define on $B$

$$
Q_y(z)=\kappa\frac{|d\rho_z(y)|^2}{\rho_z(y)},\qquad
L_y(z)=Q_y(\xi(y))+D_zQ_y(\xi(y))[z-\xi(y)].
$$

The differential $d$ acts in space and $D_z$ in the parameter. Solve the coupled equations

$$
\rho_i=1+\varepsilon w_i+
G\left[\eta\left(L_y(e_i)+\varepsilon^2\delta(\xi(y))\right)\right]. \tag{2}
$$

The bracket is extended by zero outside $B$. Restrict first to $(C^{2,\alpha}(\overline B))^{d+1}$. Near the constant tuple $1$, all denominators for $z\in K$ are bounded away from zero. The bracket is smooth as a map to $C^{0,\alpha}$, and its derivative in the densities at the constant tuple vanishes because the numerator is quadratic in spatial gradients. At $\varepsilon=0$ the derivative of left minus right in (2) is the identity. The implicit function theorem therefore gives a solution with $\rho_i=1+\varepsilon w_i+O(\varepsilon^2)$. Extend by (2) to the whole exterior. Elliptic regularity gives smoothness, and the bounds on $G$ give uniform $C^2$ control and the stated decay for the perturbations.

At fixed $y$, let $b=D_z\rho_z[p]$. Differentiation gives

$$
D_z^2 Q_y(z)[p,p]=\frac{2\kappa}{\rho_z}
\left|db-\frac{b}{\rho_z}d\rho_z\right|^2.
$$

Since $b=\varepsilon\sum_j p_jv_j+O(\varepsilon^2|p|)$ in $C^1$, this Hessian is at least $c\varepsilon^2|p|^2$ uniformly on $\operatorname{supp}\eta\times K$ for sufficiently small positive $\varepsilon$. Consequently

$$
Q_y(z)-L_y(z)\ge \tfrac12 c\varepsilon^2|z-\xi(y)|^2
\qquad(z\in\Delta^d,\ y\in\operatorname{supp}\eta).
$$

If $z\in C$, this dominates $\varepsilon^2\delta(\xi(y))$. Since $Q_y(z)\ge0$, equation (2) and the affinity of $L_y$ give $2\Delta_g\rho_z\le Q_y(z)$ on the support of $\eta$. Elsewhere $2\Delta_g\rho_z\le0$. Thus (1) is nonnegative. For $z\notin C$, choose $y$ with $\eta(y)=1$ and $\xi(y)=z$. There $2\Delta_g\rho_z=Q_y(z)+\varepsilon^2\delta(z)>Q_y(z)$, so (1) is negative.

All densities have zero normal derivative on the minimal horizon. For small $\varepsilon$, $r(s)^{n-1}\rho_i(s,\theta)$ is nondecreasing in $s$ for each direction $\theta$. Indeed $\partial_s\rho_i=O(\varepsilon s)$ near zero by the Neumann condition, $r'(s)$ is comparable to $s$ there, and $\partial_s\rho_i=O(\varepsilon r^{1-n})$ near infinity. On intermediate compact intervals use $r'>0$. The same monotonicity holds for every mixture. The closed form $r(0)^{n-1}\rho_z(0,\theta)\,d\Omega$, pulled back from the unit sphere, has pointwise norm at most $\rho_z$ and integrates to the horizon area with weight $\rho_z$ on every oriented enclosure by Stokes' theorem. This proves outer minimization and finishes the realization. Taking $C=\partial\Delta^n$ proves sharpness of the skeleton.

### Localisation with fixed mass and horizon data

The entire variation between the densities can be confined to any preassigned nonempty open set in the interior. In fact **one common exterior profile works simultaneously for all closed sets** $C$ at a fixed $d\le n$. All the mixtures in all these examples have identical data on a neighbourhood of the horizon and on the entire end, including the same mass and weighted horizon area.

Choose $B$ with closure inside the given open set. Replace the radial cutoff $\psi$ by a smooth spatial cutoff supported in that open set and equal to one near $\overline B$, and choose another such cutoff $\beta$. Choose $\chi$ smooth, nonnegative and compactly supported there away from $\overline B$, so that

$$
\chi\ \ge\ 2|\Delta_g v_i|+1
$$

on the union of the supports of the derivatives of the two cutoffs for every $i$. There is no radial requirement on the source of $G$. Keep $w_i=G(-\chi)+v_i$ but multiply the last term $G[\cdots]$ in (2) by $\beta$. The equation restricted to $B$ has exactly the previous form. If $u_i$ denotes the resulting potential before multiplication by $\beta$, then $\|u_i\|_{C^2}=O(\varepsilon^2)$. Where derivatives of either cutoff occur the product rule gives

$$
2\Delta_g\rho_i
=\varepsilon(-\chi+2\Delta_g v_i)+O(\varepsilon^2)
\le-\varepsilon+O(\varepsilon^2).
$$

Off those transitions and outside $B$ the Laplacian is nonpositive. Inside $B$ the tangent inequality and its strict violation at the chosen points are unchanged. The same horizon argument applies. Outside the prescribed open set all the densities are exactly $1+\varepsilon G(-\chi)$.

To check uniformity in $C$, shrink the bump coefficients defining $\delta$ further so its global $C^1$ norm is bounded by two, also allowing the empty-set choice. Regard the additive term $\varepsilon^2\eta\,\delta(\xi)$ as an independent source parameter in the closed subspace of $C^{0,\alpha}(\overline B)$ supported in $\operatorname{supp}\eta$. Its norm is uniformly $O(\varepsilon^2)$. The implicit function theorem at zero in this enlarged parameter space gives a single neighbourhood and a uniform first-order expansion with quadratic remainder, since the solution map is smooth there. The Hessian and transition estimates therefore allow one fixed sufficiently small $\varepsilon>0$ for every $C$. The common profile itself is admissible by (1), the Neumann condition and the same area argument. Taking $\varepsilon$ smaller makes its mass and area as close as desired to Schwarzschild equality.

## 2. The mass inequality itself only needs edges

**Theorem 2.** The numerical inequality $m_{\rho_\lambda}\ge P(A_{\rho_\lambda}(\Sigma))$ holds on the whole simplex if it holds on every edge. For $d\ge1$ the vertices alone do not suffice, even if they are admissible.

At fixed attainable area the mass is linear on a compact polytope cut out by the simplex and one additional affine equation. A minimizing extreme point has support at most two, since any larger support admits a nonzero perturbation preserving the sum and the area in both directions. This proves the first assertion.

For the second use the preceding Schwarzschild exterior with $\rho_0=1$. Set $t=|y|^{2-n}$ and take $b>1$ and $M>b^2$ sufficiently close to $b^2$. Smooth the concave function

$$
\min\{b(1+t),1+Mt\}
$$

by convolution on the real line with a symmetric nonnegative smooth mollifier of small compact support and integral one. The result $W$ is concave and unchanged outside a small neighborhood of the crossing $(b-1)/(M-b)\in(0,1)$. Both branches are at least $2b\sqrt t$ on $0<t\le1$ and the inequality is strict at the crossing, so sufficiently small smoothing preserves this bound. Take $\rho_1=(W/U)^{2/a}$.

The comparison metric is $W^{4/(n-2)}\delta_{\rm E}$. Its scalar curvature is nonnegative since $t$ is harmonic and $W$ concave. It is a constant multiple of $g$ near the horizon. Its spherical area density is $(W/\sqrt t)^{2/a}$, minimized at the horizon, so the same spherical form argument gives outer minimization. Hence both vertices are admissible. Their masses are $2,2M$ from the Schwarzschild ends and their horizon areas are $A_0,b^{2/a}A_0$, with $P(A_0)=2$. At the midpoint the mass $1+M$ tends to $1+b^2$, strictly below $P((A_0+b^{2/a}A_0)/2)$ by strict concavity. This gives the failure already on an interval. Repeating vertices gives higher dimensions.

## 3. Finding one common mixture by simultaneous tests

**Theorem 3.** Take a nonempty compact convex set $K\subseteq\Delta^d$ of affine dimension $D$. For a fixed covector field $V$ on $M$, use the following rows, each having one entry for each $i$. Write $f_i=-\log\rho_i$.

| Test | Entry $b_i$ |
| --- | --- |
| Interior point $y$ | $\rho_i(y)(S_{f_i}(y)-\kappa\lVert df_i(y)-V(y)\rVert_g^2)$ |
| Boundary point $y$ and either common sign | $\pm\rho_i(y)H_{f_i}(y)$ |
| Enclosing hypersurface $T$ | $A_{\rho_i}(T)-A_{\rho_i}(\Sigma)$ |

There is an admissible mixture in $K$ if and only if there exists a single smooth $V$ for which the following holds. For every collection of at most $D+1$ rows $b_j$ and every choice of nonnegative real coefficients $u_j$,

$$
\max_{\lambda\in K}\ \lambda\cdot\sum_j u_j b_j\ \ge0. \tag{3}
$$

The maximizing mixture may depend on the whole collection. On the full simplex the maximum only requires a single vertex. For any fixed $V$ passing (3) the conclusion includes

$$
\max_{\lambda\in K} m_{\rho_\lambda}
\ \ge\ P\left(\min_{\lambda\in K}A_{\rho_\lambda}(\Sigma)\right).
$$

In particular, one may impose a mass ceiling and area floor in advance by cutting the parameter set with the corresponding halfspaces.

**Proof.** If no $\lambda\in K$ satisfies all the halfspaces $\lambda\cdot b\ge0$, compactness gives a finite incompatible subfamily. Helly's theorem applied to their intersections with $K$ inside its affine hull gives at most $D+1$ incompatible rows. The compact convex set of vectors $(\lambda\cdot b_j)_j$ for those rows is disjoint from the nonnegative orthant. Strict separation supplies a nonnegative vector $u$ with negative maximum in (3), a contradiction. Conversely, one simultaneous solution implies (3).

For any $\lambda$ and $f=-\log\rho_\lambda$, the sum of the curvature row with weights $\lambda_i$ is exactly

$$
\sum_i\lambda_i\rho_i(S_{f_i}-\kappa|df_i-V|^2)
=\rho_\lambda(S_f-\kappa|df-V|^2).
$$

Indeed subtracting the square in (1) cancels the quadratic term, leaving $\rho R_g-2\Delta\rho-2\kappa\langle d\rho,V\rangle-\kappa\rho|V|^2$, which is linear in $\rho$. The other rows encode the boundary conditions exactly. A simultaneous solution therefore gives an admissible mixture, and any admissible mixture supplies $V=df$. The mass bound follows from McCormick's theorem.

### Sharpness of the simultaneous test count

We use a radial observation on the same Schwarzschild exterior. For smooth compactly supported radial $F$ supported where $r\ge L$ and $\int_M|F|\,dV_g\le B$, solve

$$
-2\Delta_g\rho=\varepsilon F,\qquad \rho'(0)=0,\qquad \rho(\infty)=1.
$$

Primes denote distance derivatives. Integration gives

$$
\rho'(s)=-\frac{\varepsilon}{2r(s)^{n-1}}
\int_0^s r(t)^{n-1}F(t)\,dt,\qquad
m_\rho=2+\frac{\varepsilon}{2(n-1)\omega}\int_M F\,dV_g.
$$

Since $r'\to1$ and $\rho$ is constant inside the shells, $\rho=1+O_B(\varepsilon L^{2-n})$ uniformly for large $L$. For $0<\varepsilon\le1$ and sufficiently large $L$ these densities are positive with nondecreasing $r^{n-1}\rho$ by the derivative formula. Thus the horizon conditions hold, and $P(A_\rho(\Sigma))=2+O_B(\varepsilon L^{2-n})$. All profiles are harmonic near infinity.

Take $k=D+1$ disjoint nonnegative smooth radial bumps $\phi_i$ beyond $L$, each of volume integral one. On the full simplex of $k$ weights choose the preceding densities with

$$
F_i=\sum_{j=1}^k\phi_j-(k+1)\phi_i.
$$

For $V=0$ the point rows are simply $\varepsilon F_i(y)$. Any $k-1$ rows are passed simultaneously by a vertex whose own bump is missed by the queried points. Yet $\int_M F_i\,dV_g=-1$ for all $i$, so every mass is $2-\varepsilon/(2(n-1)\omega)$, strictly below $P$ of the smallest horizon area when $L$ is large. Thus even the numerical conclusion fails under the reduced test count.

### Sharpness of the error coefficient

Replace $\kappa$ in the test row by any $\gamma<\kappa$, leaving $S_f$ unchanged. Choose a smooth radial function $\psi$ supported in a compact shell beyond $L$, normalized by $\int_M|d\psi|^2\,dV_g=1$. Let $\sigma$ be the radial solution above for $F=-|d\psi|^2$ and $\varepsilon=(\kappa-\gamma)t^2/4$. Take

$$
\rho_\pm=\sigma\pm t\psi.
$$

First choose $L$ sufficiently large, then $t>0$ sufficiently small. Both densities lie between $0$ and $2$ and retain nondecreasing $r^{n-1}\rho_\pm$, since the perturbation is supported in a fixed compact shell with $r'>0$. Their masses and horizon areas equal those of $\sigma$, so the numerical conclusion fails as before.

Nevertheless, with $V=0$ the equally weighted mean of the modified point rows is

$$
-\varepsilon|d\psi|^2+
\frac{\kappa-\gamma}{2}\left(
\frac{|d\rho_+|^2}{\rho_+}+\frac{|d\rho_-|^2}{\rho_-}\right)
\ \ge\ \left(-\varepsilon+\frac{\kappa-\gamma}{2}t^2\right)|d\psi|^2\ge0.
$$

Thus a single fixed mixture passes every modified test. This proves sharpness even without restricting the number of rows.
