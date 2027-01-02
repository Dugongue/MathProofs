# An exact classification of weighted Penrose mixtures

The admissible parameters of a family of densities are governed by a classical notion of generalized convexity. At and above the Penrose bound, **semiconvexity in dimension $d-n$ is the only restriction beyond closedness** on a locus in a $d$-simplex when the manifold dimension is $n<d$. For $d\le n$ even that restriction disappears. At the bound the class contracts to affine sections if one requires strict outer minimization. Allowing equal-area enclosures changes the answer.

We prescribe the mass and horizon area of **every** mixture, including those excluded by the curvature inequality. All the variation can be supported in a single arbitrarily small ball, and an entire closed family of parameter sets can be realized by smoothly varying densities.

## 1. Statement

Use $3\le n\le7$, $k=n-2$, $a=k/(n-1)$, $\beta=2-a$, $\omega=|S^{n-1}|$. Let

$$
P(A)=\frac12(A/\omega)^a .
$$

Take the exterior $M=\{y\in\mathbb R^n:|y|\ge1\}$, $r=|y|$, with $\Sigma=\{r=1\}$ and a Schwarzschild metric

$$
g=\ell^2 U^{4/k}\delta,\qquad U=1+r^{-k},\qquad \ell>0.
$$

For a positive smooth density $\rho$ put $f=-\log\rho$ and $\bar g=\rho^{2/(n-1)}g$. We take $\rho-1=O_2(r^{-k})$ and assume $\Delta_g\rho$ integrable. Here $O_2$ includes decay of the first two derivatives with the corresponding additional powers of $r^{-1}$. The weighted area is $\int_\Sigma\rho\,dA_g$ and the weighted mass is the ADM mass of $\bar g$. Call a density admissible if

* $S_f=R_g+2\Delta_g f-a|df|_g^2\ge0$,
* $H-\partial_\nu f=0$ on $\Sigma$, and
* no smooth enclosing hypersurface has smaller weighted area.

Here $\nu$ points toward infinity, $H$ is trace mean curvature and $\Delta=\operatorname{div}\nabla$. These are nonnegative scalar curvature, minimality and outer minimization for $\bar g$. We use [McCormick, Definitions 2.1–2.2 and Theorems 1.2 and 1.5](https://arxiv.org/pdf/2601.19875), including the conformal mass identity of Law, Lopez and Santiago. Admissibility implies $m\ge P(A)$. We classify where the hypotheses hold.

Take $d\ge1$, the simplex $\Delta^d$ with barycentric coordinates $\lambda_i$ for $0\le i\le d$, and the mixtures $\rho_\lambda=\sum_i\lambda_i\rho_i$. Identify its affine hull with $\mathbb R^d$. For a closed $C\subseteq\Delta^d$ consider the condition

$$
\forall x\in\Delta^d\setminus C\quad
\exists\text{ affine }P_x\ni x\text{ of codimension at most }n
\quad x\notin\operatorname{conv}(C\cap P_x).
\tag{1}
$$

The empty convex hull is empty. When $d\le n$, take $P_x=\{x\}$. When $d>n$, (1) is equivalent to $(d-n)$-semiconvexity in the sense of [Osipchuk, Definitions 1–3](https://arxiv.org/pdf/1711.04757). Indeed shrink $P_x$ to dimension $d-n$ through $x$ and strictly separate $x$ from the compact convex hull in that plane. This gives a closed half-plane of dimension $d-n$ through $x$ disjoint from $C$. Conversely the opposite side contains the convex hull. Points outside the simplex admit such a half-plane by ordinary separation.

**Theorem.** Fix $A>0$, $m\in\mathbb R$. Allow the common Schwarzschild scale to be chosen. Require every mixture to have weighted horizon area $A$, weighted mass $m$, and to satisfy both horizon conditions. The possible admissible sets are exactly the following.

| Prescribed data | Admissible sets |
| --- | --- |
| $m>P(A)$ | All closed sets satisfying (1) |
| $m=P(A)$ with ties allowed | All closed sets satisfying (1) |
| $m=P(A)$ with strict outer minimization | Intersections of the simplex with affine subspaces, including the empty set |
| $m<P(A)$ | Only the empty set |

In the strict version, every mixture is required to have the horizon as unique perimeter minimizer among enclosures, up to equality of sets almost everywhere. The constructions above and below the bound also satisfy this stronger requirement. We use the equality statement only for strict minimizers.

The result has a simultaneous form. Let $Z$ be a compact smooth manifold, and let the densities vary smoothly in $(t,y)\in Z\times M$. Write $\Gamma\subseteq Z\times\Delta^d$ for the admissible pairs, with fibers $C_t$.

* Above the bound, and at equality with ties allowed, the possible graphs are exactly the closed $\Gamma$ with each fiber satisfying (1).
* At equality with strict minimization, the possible graphs are exactly $\{(t,\lambda):G(t)\lambda=0\}$ for smooth positive semidefinite symmetric matrices $G(t)$ of size $d+1$ acting on barycentric coordinates.
* Below the bound, only the empty graph occurs.

In all constructions the densities can be chosen equal to one common profile outside any preassigned open ball compactly contained in the interior. The scale and profile can be fixed independently of the graph and of $d,Z$. Except in the equality construction with ties, the densities can all be made arbitrarily close to $1$ in $C^2$ in the displayed exterior coordinates by choosing the profile accordingly.

## 2. Necessary conditions and separating tests

The key identity is

$$
\rho S_f=\rho R_g-2\Delta_g\rho+\beta |d\rho|_g^2/\rho.
\tag{2}
$$

The locus is closed by continuity of each inequality. At a failed point $x$ of parameter space, take a spatial point $y$ of negative curvature in (2). On the affine slice defined by

$$
(d\rho_\lambda-\rho_\lambda\,d\log\rho_x)(y)=0
$$

the logarithmic gradient is fixed, so the right side of (2) is affine in $\lambda$. It separates $x$ from the convex hull in (1), using at most $n$ scalar equations. Even if the horizon conditions are tested individually, failures there separate by affine functionals since $\rho H+\partial_\nu\rho$ and all weighted area differences are linear in $\rho$.

We prepare a countable supply of tests for the converse. Fix positive constants $b\le B$ and $q\le Q$. For affine maps $X\colon \mathbb R^d\to\mathbb R^n$ and $L\colon \mathbb R^d\to\mathbb R$ define, with $L_\pm=\max(\pm L,0)$,

$$
F=q|X|^2-BL_++bL_-,\qquad
J=Q|X|^2-bL_++BL_- .
\tag{3}
$$

For every $x\notin C$ in (1) there exist rational affine maps and a rational $\delta_0>0$ such that

$$
F>\delta_0\ \text{on }C,\qquad J(x)<-\delta_0.
\tag{4}
$$

First choose $X$ with zero set $P_x$, and choose $L$ positive at $x$ and strictly negative on $C\cap P_x$ by affine separation. For empty intersection take $L=1$. On the compact part of $C$ where $L\ge0$, $|X|$ has a positive minimum if that part is nonempty. Scaling $X$ up gives strict positivity of $F$ on $C$, while $J(x)<0$. Compactness and rational approximation give (4).

Enumerate all rational triples $(X_j,L_j,\delta_j)$ with $\delta_j>0$. The set

$$
O_j=\{t\in Z:F_j>\delta_j\ \text{on }C_t\}
$$

is open, since its complement is the projection of a compact subset of $\Gamma$. Choose a smooth nonnegative function $u_j$ positive exactly on $O_j$. Such a function is obtained by summing nonnegative bumps supported there, covering the open set by their positivity sets and scaling the $i$-th bump to have $C^i$ norm at most $2^{-i}$. No continuity of the fibers as compact sets is needed.

## 3. A common conformal metric with prescribed mass and area

For now set $\ell=1$. Inside the prescribed ball choose disjoint balls $B_j$ with disjoint closures accumulating only at an interior point outside their closures. Choose $0\le\psi_j\le1$ smooth and supported strictly inside $B_j$, equal to one on a concentric open core. Let $\chi_j\ge0$ be smooth with compact support in $B_j$, vanishing near the centre and strictly positive on $\operatorname{supp}d\psi_j$. We may shrink the core to have $\chi_j=0$ there. Choose positive coefficients so small that $\chi_{\rm loc}=\sum_j c_j\chi_j$ is smooth and arbitrarily small in $C^2$. For example bound the $C^{j+2}$ norm of each summand by $\epsilon 2^{-j}$.

For a smooth compactly supported source $\chi$ away from the horizon in the exterior, extend it to the punctured unit ball by

$$
\chi(y)=r^{-n-2}\chi(y/r^2).
$$

Write $N\chi$ for the decaying Newton potential satisfying $-\Delta_\delta N\chi=\chi$ on $\mathbb R^n$. The source vanishes near zero. The Kelvin transform $r^{-k}(N\chi)(y/r^2)$ solves the same equation, is bounded and removable at zero, and decays at infinity. Uniqueness gives equality. Thus for $W=U+N\chi$ one has $\partial_r W=-kW/2$ at $r=1$. The profile

$$
\rho_*=(W/U)^{2/a}
$$

has vanishing normal derivative and gives the comparison metric $g_*=W^{4/k}\delta$. For $\chi\ge0$, $W\ge U$. The scalar curvature is $R_*=a_n W^{-p}\chi$, where $a_n=4(n-1)/k$, $p=(n+2)/k$.

We now tune $\chi$ for $m>P(A)$. For $\chi_{\rm loc}$ alone the comparison metric can be made arbitrarily close to Schwarzschild. Its coefficient of $r^{-k}$ in $W$ tends to one with $\epsilon$, and its mass tends to two. Indeed the coefficient of the Newton potential is the integral of the extended source divided by $k\omega$, and the ADM integral for $W=1+D r^{-k}+O_2(r^{-k-1})$ gives mass $2D$. The horizon area tends to $\omega\,2^{2/a}$, so the ratio of mass to $P$ of area tends to one. Fix $\epsilon$ sufficiently small that the ratio is strictly below $m/P(A)$.

Add a nonnegative radial source $T\chi_R$ in $R<r<2R$ well beyond the prescribed ball, with the same Kelvin extension, normalized so that $N\chi_R$ has coefficient one at infinity. Its exterior part is obtained by dilating a fixed smooth radial bump and multiplying by a normalizing constant. For $r\ge1$,

$$
|N\chi_R|+r|\partial_r N\chi_R|+r^2|\partial_r^2N\chi_R|\le C R^{-k}.
$$

In fact the integral of the inverted interior source is at most $R^{-k}$ times that of the exterior source by change of variables. The radial derivative is minus the enclosed source integral divided by $\omega r^{n-1}$. This gives the first two bounds by integration from infinity and the third by the radial equation and $\chi_R=O(R^{-n})$ on the outer shell.

Choose a finite $T_0>0$ so that adding $2T_0$ to the mass alone would make the ratio strictly larger than $m/P(A)$. For sufficiently large $R$ the same is true with the actual area change at $T_0$, which tends to zero. Continuity on $[0,T_0]$ gives the desired ratio for some $T$, and we fix $\chi=\chi_{\rm loc}+T\chi_R$. Finally scale the base metric by $\ell^2$ with $\ell$ chosen to give the exact area $A$. Area scales by $\ell^{n-1}$ and mass by $\ell^k$, so the mass is exactly $m$. Constant scaling preserves the curvature sign and horizon conditions. We can henceforth work in the unscaled metric.

### Outer minimization

For $g$ at unit scale the area density of a coordinate sphere relative to the unit sphere is $D(r)=r^{n-1}U^{2/a}$. Its logarithmic derivative satisfies

$$
r\,D'/D=(n-1)\frac{1-r^{-k}}{1+r^{-k}}.
$$

Thus $D\rho_*$ is increasing along every ray for $r>1$ if the construction is sufficiently small in the indicated norms. In detail, $\partial_r\rho_*=0$ at one and its derivative is arbitrarily small in $C^1$ on a fixed collar, while $D'/D$ vanishes linearly there. Outside that collar $rD'/D$ is bounded below by a positive constant. The quantity $r|\partial_r\rho_*|$ is uniformly small by the shell estimate and the fixed-support Newton estimates for $\chi_{\rm loc}$ (interior regularity on bounded sets and differentiation of the kernel at infinity). These estimates also give the asserted $C^2$ closeness to one.

The comparison is strict at every point with $r>1$, so equality of perimeters forces the enclosure to coincide with the original one. The calibration also applies to finite-perimeter enclosures by the Gauss–Green formula. The same argument works for every sufficiently $C^2$-small perturbation supported in the prescribed ball. For any such density $\rho$, the pullback of $D(1)\rho(1,\theta)d\Omega$ by radial projection is closed and has pointwise norm at most $\rho$ in $g$. Its integral over an oriented enclosure equals the weighted horizon area by Stokes' theorem. This proves outer minimization. The normal derivative and hence minimality are unchanged.

## 4. Realizing the entire graph

The following construction uses the same $W$ for all graphs. For $\rho=\rho_* h$ the final comparison metric is $h^{2/(n-1)}g_*$. By (2) the scalar test is the sign of

$$
\mathcal S(h)=hR_*-2\Delta_* h+\beta |dh|_*^2/h.
$$

Define $V_X(y)=X\cdot y/W(y)$ and $V_0^{\rm quad}(y)=|y|^2/(2nW(y))$. The map $y\mapsto y/U(y)$ has positive tangential and radial derivatives. Hence on the closed prescribed ball $y\mapsto y/W(y)$ has invertible derivative by the $C^1$ smallness above. Fix positive constants such that there

$$
q|X|^2\le\beta |dV_X|_*^2\le Q|X|^2,\qquad
b\le2W^{-p}\le B .
$$

Use these in (3)–(4). In $B_j$ take

$$
h=1+\psi_j\left(\eta_j V_{X_j(\lambda)}
+\eta_j^2 L_j(\lambda)V_0^{\rm quad}\right),
\qquad \eta_j(t)=s_j u_j(t),
\tag{5}
$$

with $s_j>0$ small. Elsewhere take $h=1$. This is affine in $\lambda$, so its values at the vertices give the entire mixture family after multiplying by $\rho_*$. Choose the $s_j$ small enough that the summands $h-1$ extended by zero have $C^{j+2}(Z\times M)$ norms bounded by $\epsilon 2^{-j}$. This gives joint smoothness even at the accumulation point, positivity, and the previous horizon conclusions. Decreasing the $s_j$ further as follows preserves these properties.

On $\operatorname{supp}d\psi_j$ the scalar curvature $R_*$ has a strictly positive minimum for that $j$. Thus $\mathcal S(h)>0$ there for sufficiently small $s_j$, uniformly in $t,\lambda$. On each remaining region of $B_j$ the cutoff is locally constant. Write its value as $\psi$. The Euclidean product rule gives

$$
\Delta_* v=W^{-p}\big(\Delta_\delta(Wv)-v\Delta_\delta W\big).
$$

Consequently on these regions

$$
\begin{aligned}
\mathcal S(h)
&=W^{-p}\chi\big(a_n h-2(h-1)\big)\\
&\quad+\eta_j^2\left(\psi^2\beta |dV_{X_j}|_*^2
-2\psi W^{-p}L_j+O_j(\eta_j)\right).
\end{aligned}
$$

Choose the cutoffs to decrease strictly between their plateau at one and their zero region, so only $\psi=1$ or $0$ occurs here. The first term is nonnegative. If $\psi=0$ the perturbation vanishes. For $\psi=1$ the expression inside the parentheses before the error lies between $F_j(\lambda)$ and $J_j(\lambda)$. The error is uniform on the compact ball and simplex, by expanding $|dh|_*^2/h$ with $h$ bounded away from zero. Choose $s_j$ so that its magnitude is less than $\delta_j/2$.

At any $(t,\lambda)\in\Gamma$ every active test has $F_j(\lambda)>\delta_j$. Inactive balls have $h=1$. Thus $\mathcal S(h)\ge0$ everywhere. For any excluded pair, (4) supplies an index with $t\in O_j$ and $J_j(\lambda)<-\delta_j$. At the centre of its ball $\psi=1$, $\chi=0$ and $\eta_j(t)>0$, so $\mathcal S(h)<0$. This proves exact realization. Every density agrees with $\rho_*$ near the horizon and at infinity. There $W$ and $U$ are harmonic, so the densities have the stated decay and integrable Laplacian (the exterior Laplacian is $O(r^{2-2n})$).

## 5. Equal-area enclosures, strict equality and subcritical masses

### Ties allow the full class even at equality

The following construction explains the importance of the horizon convention in applying rigidity. Here outer minimization means that no enclosing area is smaller. A second sphere of the same area is permitted. We use only the inequality part of McCormick's theorem in this case.

Inside the prescribed ball choose a point of radius $r_c>1$. Put $z=r^{-k}$ and $\alpha=r_c^k>1$. Consider

$$
W_0(z)=\min\{\alpha(1+z),1+\alpha^2z\}.
$$

This concave function has its corner at $z_c=1/\alpha$. On $0<z\le1$ it satisfies $W_0\ge2\alpha\sqrt z$ with equality exactly at $1$ and $1/\alpha^2$, by the arithmetic-geometric mean inequality. The inequality is strict at the corner. Convolve on the line with an even smooth probability density consisting of two equal nonnegative bumps very near, but on opposite sides of, zero. Choose their supports disjoint from zero and so small that the convolution $W_b$ differs from $W_0$ only inside a compact interval in $(1/\alpha^2,1)$ containing $z_c$, where the strict inequality persists by uniform approximation. The function $W_b$ is affine near $z_c$ and strictly concave on two open intervals flanking it. It is nondecreasing in $z$. Since $z$ is harmonic in the exterior, $-\Delta_\delta W_b\ge0$, strictly on the two corresponding annuli.

At unit scale $W_b^{4/k}\delta$ has horizon area $\omega(2\alpha)^{2/a}$, with minimality since $W_b=\alpha U$ near the horizon. It has mass $2\alpha^2$, exactly $P$ of this area. Its area density on radial spheres is $(W_b/\sqrt z)^{2/a}$, everywhere at least the horizon value, so radial calibration proves outer minimization. At the second equal-area sphere the exterior is exactly Schwarzschild. Between the two spheres the scalar curvature is positive somewhere. Thus if outer minimization in [Definition 2.2](https://arxiv.org/pdf/2601.19875) permits ties, the conclusion that the comparison metric is Schwarzschild all the way down to the chosen sphere requires an additional hypothesis. This example leaves the mass inequality intact.

To obtain the whole family, place the balls of §3 inside a smaller ball around the chosen point where $W_b$ is affine in $z$. Use the same $\chi_{\rm loc}$ and its Newton potential. Choose a radial cutoff $\zeta$ equal to one on this smaller ball and the central interval between the two bands of strict concavity, zero beyond the bands, with derivatives supported strictly inside those bands. Set

$$
W=W_b+\zeta N\chi_{\rm loc}.
$$

The potential is nonnegative. On the two compact transition regions the positive minimum of $-\Delta_\delta W_b$ absorbs the cutoff errors if $\chi_{\rm loc}$ is sufficiently small. Elsewhere $-\Delta_\delta W\ge0$, and it equals $\chi_{\rm loc}$ throughout the smaller ball. In particular $W$ is harmonic on the cores and has the required scalar reserve on the cutoff regions of the individual tests. The derivative of $y\mapsto y/W_b$ is invertible there because $W_b>0$ and its radial derivative is nonpositive. Invertibility persists for $W$ by smallness. Thus the uniform constants and all tests of §4 work on this ball without change.

The resulting profiles are unchanged near the two equal-area spheres and at infinity. On the compact region of the tests the area density for $W_b$ has a strictly positive gap above the horizon value. Choose the perturbations small enough to preserve that gap, so the same calibration works for all mixtures. Finally rescale for the requested $A$. This proves the equality row with ties, including arbitrary parameter families.

### Strict outer minimization

At $m=P(A)$ under strict minimization every admissible density gives equality in McCormick's theorem. Here the comparison metric has a strictly outer minimizing minimal boundary and the manifold is spin. The [zero-charge variation in §4](Rigidity.md) applies with integrable scalar curvature and shows the comparison metric is scalar flat, hence $v=\rho^{a/2}$ satisfies $\Delta_g v=0$ because $g$ is scalar flat. The horizon is minimal in both metrics, so $\partial_\nu v=0$. Integration by parts against $v-1$ gives $dv=0$, since the boundary term at infinity is $O(r^{-k})$. Thus $\rho=1$. Conversely the constant density one is admissible.

At each point $y$ the requirement $\rho_\lambda(t,y)=1$ is affine. For a single family with no auxiliary parameter the resulting section is therefore affine. To obtain the simultaneous statement take a countable dense set $y_j$ in $M$ and let $v_j(t)$ be the column with entries $\rho_i(t,y_j)-1$. Then

$$
G(t)=\sum_j b_j v_j(t)v_j(t)^{\mathsf T}
$$

is smooth and positive semidefinite if the positive coefficients are chosen to bound the $j$-th term in $C^j$ by $2^{-j}$. Its kernel imposes exactly all the required identities by density.

Conversely choose the scale giving the horizon area $A$ for $\rho=1$. Take $d+1$ linearly independent smooth functions $\phi_i$ supported inside the prescribed ball, and set

$$
\rho_\lambda(t,y)=1+\epsilon\sum_{i=0}^d (G(t)\lambda)_i\phi_i(y).
$$

For small $\epsilon>0$ all horizon conditions persist and the masses are unchanged. The density equals one exactly on the specified graph. Any affine section is obtained by writing its equations homogeneously in barycentric coordinates as $D\lambda=0$ and taking $G=D^{\mathsf T}D$.

The family qualification at equality matters. For instance use the triangle $x,y\ge0$, $x+y\le1$ and a smooth circle parameter $t$ with a smooth nonnegative function $s(t)<1/2$ vanishing only at one point. For $s>0$ take the section $y=s^2-sx$, and at $s=0$ take only the origin. This graph is closed because the sections shrink to the origin. Any continuous family of affine equations vanishing on the nondegenerate sections must vanish at the limit on the entire edge $y=0$, since the lines converge to that edge's affine hull. Thus this graph cannot occur at equality.

For $m<P(A)$ the empty graph is forced by McCormick's inequality. It can always be realized. Again choose $\ell$ for area $A$ with density one near the horizon. Put $D=m/(2\ell^k)$ and use the common profile $(W/U)^{2/a}$ where

$$
W=U+(D-1)\zeta(r/R)r^{-k}
$$

and $\zeta$ is a smooth step from zero to one between one and two. For sufficiently large $R$, positivity and outer minimization follow from the uniform $O((1+|D|)R^{-k})$ bounds on $W-U$ and $r\partial_r(W-U)$. The coefficient at infinity gives the required mass.

## 6. Exactly which parameters must be tested?

Above the bound, or at equality allowing ties, a set $E\subseteq\Delta^d$ forces admissibility at $x$ in every family admissible on $E$ if and only if

$$
x\in\operatorname{conv}(\overline E\cap P)
\quad\text{for every affine plane }P\ni x
\text{ of codimension at most }n.
\tag{6}
$$

Sufficiency of (6) follows from the affine slice argument. For the converse, a failed plane supplies (4) for $\overline E$ and $x$. The closed set $\{F\ge\delta_0\}$ in the simplex contains $\overline E$ and omits $x$ since $F\le J$. It satisfies (1), because on the slice fixing $X$, the inequality $F\ge\delta_0$ is a single affine upper bound on $L$ (or a constant test). Thus the theorem gives an actual counterfamily.

In particular, $E$ forces the entire simplex exactly when $\overline E$ contains its $\min(n,d)$-skeleton. Indeed every extreme point of a plane section of codimension at most $n$ has at most $n+1$ positive coordinates, since otherwise there is a nonzero two-sided perturbation preserving the equations and the sum. Conversely, if $\overline E$ misses a point $x$ of a face of dimension at most $n$, fix all but one of the coordinates of that face at their values at $x$. In the resulting slice, $x$ uniquely minimizes the sum of coordinates outside the face. This proves failure of (6).

There is also a sharp size threshold for forcing even one additional point when $d>n$. If $\overline E$ has zero $n$-dimensional Hausdorff measure and $x\notin\overline E$, some plane of codimension $n$ through $x$ misses $\overline E$. To see this, choose a random orthogonal rotation of a fixed such plane. For a ball of radius $h$ centred at distance at least $s>0$ from $x$, the probability of intersection is at most $C_{d,n}(h/s)^n$ for $h<s/2$. This is the spherical measure bound for the first $n$ coordinates of a uniform unit vector to have norm at most $h/s$, obtained by slicing the sphere (the density is proportional to $(1-|z|^2)^{(d-n-2)/2}$ near $z=0$). Cover $\overline E$ by balls centred on it with arbitrarily small sum of $n$-th powers of radii and take $s=\operatorname{dist}(x,\overline E)$. The union bound proves the claim. Conversely a small $n$-sphere about an interior point $x$ in an affine $(n+1)$-plane forces its centre. Every plane in (6) then contains a line through $x$ in that $(n+1)$-plane, hence an antipodal pair. This gives a compact forcing set of finite positive $n$-dimensional measure, though none of its finite subsets forces the centre.
