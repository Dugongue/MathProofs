# Conformal drift, charged horizons and closed volume bounds

A single critical coefficient allows two reductions. On an asymptotically flat exterior a positive stationary density selects a metric with the prescribed mass and turns the part of the drift that survives the change of metric into scalar curvature. On a closed manifold one can instead optimize the negative scalar curvature over all exact changes of drift. The resulting function interpolates between a quadratic norm of the co-closed representative and a conformally invariant norm.

Write $N=n-1$, $p=n-2$, $b=p/N$, $A=4/b$, $\omega=|S^{n-1}|$, $n\ge3$, and $\Delta=\operatorname{div}\nabla$. For a smooth one-form $\beta=X^\flat$ put

$$
R_\beta(g)=R_g+2\operatorname{div}_g X-b|X|_g^2.
$$

The background is the [Mantegazza–Oronzio mass](https://arxiv.org/abs/2602.11372), [McCormick's conformal reduction](https://arxiv.org/abs/2607.03629) and [Oronzio's decomposition and mass–charge estimates](https://arxiv.org/abs/2608.22395). Here the divergence-free representative is taken in the **transformed metric**. The closed volume comparison uses [McCormick's Hexagon preprint, Theorem 1.1](https://hexagonmath.org/pdf/2701.01610v1) as stated there. We have not independently verified that theorem. Neither the exterior results nor the variational identities depend on it.

## 1. A canonical representative

For a positive function $f$ write

$$
h=f^{2/p}g,\qquad \gamma=\beta+b^{-1}d\log f,\qquad
Y=\gamma^{\sharp_g},\qquad Z=\gamma^{\sharp_h}=f^{-2/p}Y .
$$

With the same choice of side for the unit normals and mean curvature equal to the trace of the second fundamental form, we have

$$
\begin{aligned}
R_\gamma(h)&=f^{-2/p}R_\beta(g),\\
H_h-\gamma(\nu_h)&=f^{-1/p}(H_g-\beta(\nu_g)),\\
\operatorname{div}_h Z&=f^{-n/p}\operatorname{div}_g(fX+b^{-1}\nabla f).
\end{aligned} \tag{1}
$$

Indeed for $u=\log f$ the scaled ordinary scalar curvature is $R_g-2b^{-1}\Delta u-b^{-1}|du|^2$. Twice the scaled divergence contributes $2\operatorname{div}X+2b^{-1}\Delta u+2du(X)+2b^{-1}|du|^2$. Subtracting $b|\gamma|_g^2$ gives the cancellation. The corresponding scaled mean curvature adds $b^{-1}\partial_\nu u$, and the volume element scales by $f^{n/p}$.

Let $M$ be smooth, connected, oriented and complete up to its smooth compact boundary, with a single asymptotically flat end. Allow an empty boundary here. Assume in end coordinates

$$
g-\delta=O_{2,\alpha}(r^{-\tau}),\qquad
X=O_{1,\alpha}(r^{-1-\tau}),\qquad p/2<\tau<p,\quad 0<\alpha<1,
$$

using scaled Hölder bounds on annuli. Faster decay is allowed by lowering $\tau$. Assume $R_g+2\operatorname{div}_g X\in L^1$.

**Stationary density.** There is a unique smooth positive solution with $f-1=O_{2,\alpha}(r^{-\tau})$ of

$$
\operatorname{div}_g(\nabla f+bfX)=0,\qquad
(\nabla f+bfX)\cdot\nu=0\quad\text{on }\partial M . \tag{2}
$$

In particular $Z$ is divergence free and tangent to the boundary. Equations (1) become

$$
R_h=f^{-2/p}(R_\beta(g)+b|Y|_g^2),\qquad
H_h=f^{-1/p}(H_g-\beta(\nu_g)). \tag{3}
$$

To prove existence use the completion $\mathcal D$ of smooth functions of compact support up to the boundary in gradient norm. It embeds in $L^{2n/p}$. In fact radial integration from infinity and Cauchy–Schwarz control the $L^2$ norm on a fixed end annulus by gradient norm. Poincaré with this anchor controls the compact core, and a partition of unity gives the estimate by the local and Euclidean Sobolev inequalities. Since $X\in L^2\cap L^n$, multiplication by $X$ maps $\mathcal D$ compactly to $L^2$ by local Rellich compactness and the small $L^n$ tail. For $w=f-1$ solve

$$
B(w,v):=\int_M(\nabla w+bwX)\cdot\nabla v=-b\int_M X\cdot\nabla v,\qquad v\in\mathcal D.
$$

This operator is an identity plus a compact operator in the gradient inner product. Its adjoint kernel consists of solutions of $-\Delta v+bX\cdot\nabla v=0$ with homogeneous Neumann condition. Elliptic regularity gives smoothness. Interior estimates on scaled annuli give $v=o(r^{-p/2})$ from its $L^{2n/p}$ tail. The maximum principle and boundary point lemma give $v=0$, proving invertibility.

The same estimates for $w$, with scaled forcing $O(r^{-\tau})$ from the divergence of $X$, give $w=O_{2,\alpha}(r^{-p/2})$ by local boundedness and Schauder estimates. Then $\Delta w=-b\operatorname{div}(fX)=O_{0,\alpha}(r^{-2-\tau})$. Since $-\Delta r^{-\tau}$ has positive leading coefficient $\tau(p-\tau)$ at this order, comparison with multiples of $r^{-\tau}$ and rescaling give the claimed decay. Any such $w$ lies in $\mathcal D$ by cutoff, proving uniqueness.

For positivity take any nonzero smooth compactly supported $q\ge0$ in the interior. Solve $B(\cdot,v)=\int q\,(\cdot)$ in $\mathcal D$. The same decay and maximum principle give $v>0$. Test the adjoint equation with $\min(1,v/t)$ for $t>0$. The gradient pairing is nonnegative, so dominated convergence as $t\downarrow0$ gives

$$
\int f q=\int q+B(w,v)=\int(q-bX\cdot\nabla v)\ge0 .
$$

Thus $f\ge0$. In $\Delta f+bX\cdot\nabla f+b(\operatorname{div}X)f=0$ replace the zeroth order coefficient by its nonpositive part to obtain a supersolution. The strong minimum principle and the boundary point lemma exclude zeros since at a boundary zero (2) forces zero normal derivative.

Define the mass in these conventions by

$$
m_X(g)=\lim_{r\to\infty}\frac1{2N\omega}
\int_{S_r}(\partial_j g_{ij}-\partial_i g_{jj}+2X^i)\nu_\delta^i\,dS_\delta .
$$

Then **$m_X(g)=m_{\rm ADM}(h)$**. Indeed $R_h$ is integrable by (3) and the decay, so the ADM limit exists. In the ADM integral the metric change adds $-2b^{-1}\partial_i f$ to the integrand vector up to integrated errors $O(r^{p-2\tau})$. By (2) the flux of $fX+b^{-1}\nabla f$ vanishes on every large sphere. Switching to Euclidean flux and replacing $fX$ by $X$ costs the same vanishing error. This proves the identity even if the two terms in the mass definition have no separate limits.

Under a preliminary change $(g,\beta)\mapsto(k^{2/p}g,\beta+b^{-1}d\log k)$ with $k>0$ and $k-1=O_{2,\alpha}(r^{-\tau})$, the new stationary density is $f/k$. Indeed it produces the same $(h,\gamma)$ and so solves (2) by (1). Thus the final pair and its areas are invariant. For $\beta=dF$ with $F\to0$ one recovers $f=e^{-bF}$ and surface measure $e^{-F}dA_g$.

## 2. A charged inequality with exterior sources

Assume $3\le n\le7$, and take nonempty, possibly disconnected boundary $\Sigma$ with $H_g\le\beta(\nu)$ for the normal pointing toward infinity. Use the density (2) to set

$$
a=\left(\frac1\omega\inf_{T\ {\rm enclosing}\ \Sigma}
               \int_T f^{N/p}\,dA_g\right)^{p/N}.
$$

Enclosures are smooth compact boundaries separating the whole inner boundary from infinity. Equivalently one may minimize perimeter after filling the inner side, counting portions on $\Sigma$. The equivalence also follows from the smooth minimizing enclosure below and slight outward approximations.

Let $E_1,\ldots,E_\ell$ be smooth fields with integrable divergences $\rho_i$ and charges $Q_i=\lim_{r\to\infty}\omega^{-1}\int_{S_r}E_i\cdot\nu_g\,dA_g$. Let $K$ be any nonempty compact convex origin-symmetric subset of the closed unit ball of $\mathbb R^\ell$, with support function $\sigma_K(y)=\max_{c\in K} c\cdot y$. Suppose

$$
R_\beta(g)+b|Y|_g^2\ \ge
Np f^{-2}\sum_i|E_i|_g^2+2N f^{-1}\sigma_K(\rho). \tag{4}
$$

Then

$$
m_X(g)\ \ge\ \frac a2+\max_{c\in K}
       \left(c\cdot Q-\frac a2|c|^2\right). \tag{5}
$$

In particular the full ball gives $(a+|Q|^2/a)/2$ below $|Q|=a$ and $|Q|$ above. One may drop $b|Y|^2$ from the hypothesis's left side to obtain a stronger sufficient condition. The area is intrinsic to the drift class. The unweighted area in an arbitrary representative could be enlarged without limit by changes of $k$ supported near the boundary, even starting from a minimal Schwarzschild horizon.

**Proof.** In $h$ use $D_i=f^{-n/p}E_i$. Flux is unchanged on each hypersurface, divergence is $f^{-n/p}\rho_i$, and $|D_i|_h^2=f^{-2N/p}|E_i|_g^2$. By (3) and homogeneity, (4) is exactly

$$
R_h\ge Np\sum_i |D_i|_h^2+2N\sigma_K(\operatorname{div}_h D).
$$

The boundary has $H_h\le0$. Take its strictly minimizing hull in $h$. For precision, attach an inner collar with the same smooth metric across $\Sigma$ and require the enclosed sets to contain the inner side. A distant coordinate sphere bounds the search since the outward normal field of the exterior spheres has positive divergence, so truncation there cannot increase perimeter. Compactness gives a minimizer, and maximizing enclosed volume among minimizers gives a strictly outer minimizing representative. The distant strictly mean convex barrier excludes contact. There are no bounded complementary components, since filling one would decrease perimeter.

By [Huisken–Ilmanen, Theorem 1.3 and (1.15)](https://math.jhu.edu/~js/Math646/huisken-ilmanen.pdf) the hull boundary is $C^{1,1}$ in this dimension range, minimal off contact, with the obstacle's mean curvature almost everywhere on contact. Outward minimization gives nonnegative weak mean curvature. Thus the hull is weakly minimal everywhere and smooth by elliptic regularity. Its area is $\omega a^{N/p}$. Restricting to the component toward infinity gives the required one-ended exterior with strictly outer minimizing minimal boundary.

Now apply [the charged Penrose inequality, §7](../MassAndCurvature/Penrose.md) to that exterior. Explicitly, for $0\ne c\in K$ project $D$ onto $c/|c|$. Its squared norm is bounded by the sum, and its absolute divergence multiplied by $|c|$ is at most $\sigma_K$. The scalar supporting inequality gives $m_{\rm ADM}(h)\ge c\cdot Q+(1-|c|^2)a/2$. Zero uses ordinary Penrose. Taking the maximum proves (5).

**Sharpness and equality.** The right side of (5) is the exact infimum at fixed $a,Q,K$, already for $X=0$, by the examples in [§7](../MassAndCurvature/Penrose.md). For the equality classification assume the exterior of the hull is spin when $n>3$. By [charged rigidity, §4](../MassAndCurvature/Rigidity.md) equality holds precisely when $|Q|<a$, $Q/a\in K$, and outside the hull

$$
h=\frac{dr^2}{(1-a/r^p)(1-|Q|^2/(ar^p))}+r^2g_{S^N},
\qquad D_i=Q_i r^{-N}\nu_h ,
$$

where $r$ is area radius and $\nu_h$ the outward radial unit vector. In this statement all conclusions concern the exterior of the chosen hull. For (4) any compactly supported divergence-free drift tangent to the boundary on the model works with $g=h$ and $f=1$. For the stronger condition obtained by dropping $b|Y|^2$, saturation of the model scalar inequality forces $Y=0$ throughout the hull exterior, hence $\beta=-b^{-1}d\log f$ there.

**The coefficient of $|Y|^2$ cannot be increased.** Given $\epsilon>0$, let $g=(1-2M(r)/r^p)^{-1}dr^2+r^2g_{S^N}$ for $r\ge a^{1/p}$. Choose smooth $M$ equal to $a/2$ near the horizon, decreasing to $a/4$ in a compact annulus away from it and constant thereafter. The horizon is smooth in the square-root coordinate, and radial projection proves outer minimization. The scalar curvature $2N M'(r)/r^N$ is nonpositive. There is a compactly supported divergence-free field nonvanishing throughout the support of $M'$. In Euclidean coordinates $x$ on the annulus take a compactly supported smooth $\Phi$ equal to $x_2$ near that support and divide

$$
(\partial_2\Phi)\partial_1-(\partial_1\Phi)\partial_2
$$

by the metric volume density relative to Euclidean volume, extending by zero. For $X$ a sufficiently large multiple we have $f=1$ and $R_\beta+(b+\epsilon)|Y|^2=R_g+\epsilon|X|^2\ge0$. Even with zero electric fields the mass $a/4$ violates (5).

## 3. A closed conformal invariant and a volume bound

Let $(L^n,g)$ be closed and connected in a negative Yamabe class. Let $h$ denote its unique conformal metric of scalar curvature $-C$, $C=nN$, given by the Yamabe theorem. Write $V=\operatorname{Vol}_h(L)$. For any smooth one-form $\alpha$ let $\xi$ be its co-closed representative modulo exact forms in $h$, obtained by solving a Poisson equation. Closedness of $\alpha$ is unnecessary. Define for $s\ge0$

$$
\mathcal F(s)=\inf_{\phi\in C^\infty(L)}
  \left\|(R_{\sqrt{s}\alpha+d\phi}(g))^-\right\|_{L^{n/2}(g)},
\qquad z^-=\max(-z,0).
$$

By (1), the shift by $b^{-1}d\log f$ is absorbed into $\phi$ and the scalar scaling cancels in this norm. Hence $\mathcal F$ depends only on the conformal class and $\alpha$ modulo exact forms. We obtain the two-sided estimate

$$
C V^{2/n}+bs V^{-p/n}\int_L|\xi|_h^2\,dV_h
\ \le\ \mathcal F(s)\ \le
\left\|C+bs|\xi|_h^2\right\|_{L^{n/2}(h)} . \tag{6}
$$

Indeed work in $h$ and write the candidate form as $\theta=\sqrt{s}\xi+d\psi$. By Hölder, the norm of the negative part is at least $V^{-p/n}\int(-R_\theta)$. The divergence integrates to zero and $\int|\theta|^2=s\int|\xi|^2+\int|d\psi|^2$ by orthogonality. Taking $\psi=0$ gives the upper estimate. This also gives $\mathcal F(0)=CV^{2/n}$ and the exact right derivative at zero by differentiating the upper bound.

For a continuous map $F:L\to T$ to a complete connected manifold with sectional curvature at most $-1$, let $\mathcal V_{\min}(F)$ denote the infimum of the integrated absolute $n$-Jacobian in the homotopy class. The conclusion also applies to finite point identifications of such targets with locally smooth representatives as in [the comparison for singular targets](Wedges.md). Using [McCormick, Theorem 1.1](https://hexagonmath.org/pdf/2701.01610v1) in the smooth case and [the extension, §1](Wedges.md) in the other case gives $\mathcal V_{\min}(F)\le V$. Thus

$$
C\mathcal V_{\min}(F)^{2/n}
+bs V^{-p/n}\int_L|\xi|_h^2\,dV_h
\le \left\|(R_{\sqrt{s}\alpha+d\phi}(g))^-\right\|_{L^{n/2}(g)}. \tag{7}
$$

For maps to a wedge of closed oriented $n$-manifolds from oriented $L$, one may replace $\mathcal V_{\min}(F)$ on the left by the sum of the target volumes times the absolute degrees after projection onto the respective pieces. Indeed the area formula away from the wedge point adds these contributions on disjoint inverse images.

**Strict contraction with a drift.** For a smooth form $\beta$ on any closed connected source of dimension $n\ge3$ suppose

$$
\|(R_\beta(g))^-\|_{L^{n/2}(g)}\le C\operatorname{Vol}_g(L)^{2/n}.
$$

If $\beta$ is nonexact, every such map admits a representative with $J_n<1$ everywhere in $g$. More generally, in a negative Yamabe class the only possible exception requires $V=\operatorname{Vol}_g(L)$, $h=f^{2/p}g$ hyperbolic, $\beta=-b^{-1}d\log f$, and the class of a totally geodesic isometric immersion from $(L,h)$ into a single piece. For the pointwise assumption $R_\beta(g)\ge-C$ this exception requires $g=h$ and $\beta=0$.

Indeed a nonnegative Yamabe class has a representative of nonnegative constant scalar curvature which can be rescaled to arbitrarily small volume. The same comparison then gives $\mathcal V_{\min}=0$. In a negative class take $\alpha=\beta$ and $s=1$ in (6). We have $\mathcal V_{\min}\le V\le\operatorname{Vol}_g(L)$. If equality holds throughout, the actual candidate in $h$ has form $\gamma=\beta+b^{-1}d\log f$, and the integrated estimate preceding (7) gives $\int|\gamma|_h^2=0$. The comparison equality statement in [Wedges, §1](Wedges.md) gives the geometric conclusion. For the pointwise version, (1) gives $R_\beta(g)=-Cf^{2/p}$, so $f\le1$ and the equal volumes force $f=1$.

Finally, whenever $\mathcal V_{\min}<\operatorname{Vol}_g(L)$, choose a representative with strictly smaller integrated Jacobian. Its continuous Jacobian admits a smooth strictly positive strict majorant $u$ with $\int u\,dV_g=\operatorname{Vol}_g(L)$ by uniform approximation and adding a constant. The volume-form argument of Moser gives a diffeomorphism isotopic to the identity pulling $u\,dV_g$ back to $dV_g$. For densities on a nonorientable source the same argument uses a solution of $\Delta w=1-u$ and the time-dependent vector field $\nabla w/(1-t+tu)$ along the path $(1-t+tu)dV_g$. Precomposition gives the required strict pointwise bound.

## 4. Exact duality and the two limiting slopes

In the negative class above, use the metric $h$ for all expressions below. Define

$$
\mathcal E_\alpha(v)=\inf_{\eta\in C^\infty(L)}
       \int v^2|\alpha+d\eta|^2 .
$$

For $v>0$ this is the squared minimum $L^2$ norm in the conformal metric $v^{4/p}h$ modulo exact forms. Then

$$
\mathcal F(s)=
\sup_{\substack{v\in C^\infty,\ v>0\\ \|v\|_{2n/p}=1}}
\left\{\int (Cv^2-A|dv|^2)+bs\,\mathcal E_\alpha(v)\right\}. \tag{8}
$$

In particular $\mathcal F$ is nondecreasing and convex in $s$, and

$$
\mathcal F'(0+)=bV^{-p/n}\int|\xi|^2,\qquad
\lim_{s\to\infty}\frac{\mathcal F(s)}s
=b\inf_{\eta\in C^\infty(L)}\|\alpha+d\eta\|_n^2. \tag{9}
$$

The slopes agree exactly when $|\xi|$ is constant, in which case (6) is an identity. Formula (8) also shows that changing the sign of the entire drift class preserves the optimum, even though the divergence changes sign.

**Proof of duality.** Let $P$ be the weakly compact convex set of nonnegative $\rho\in L^{n/p}$ of norm at most one. For smooth $\theta\in\sqrt{s}\alpha+dC^\infty(L)$ put

$$
B(\rho,\theta)=\int\rho(C-2\operatorname{div}\theta^\sharp+b|\theta|^2).
$$

Maximizing first in $\rho$ gives exactly the negative-part norm by duality. The pairing is weakly continuous affine in $\rho$ and continuous convex in $\theta$ with its smooth topology. Sion's minimax theorem gives $\mathcal F(s)=\sup_{\rho\in P}\inf_\theta B(\rho,\theta)$.

We justify restricting the supremum to positive smooth densities. Write $P_t$ for scalar heat flow and $U_t$ for Hodge heat flow on one-forms. These commute with exterior derivative and codifferential in the corresponding degrees, by the identities for the Hodge Laplacian. The Bochner formula gives $(\partial_t-\Delta)|U_t\theta|^2\le c|U_t\theta|^2$ for some $c\ge0$ by a lower Ricci bound. Thus $|U_t\theta|^2\le e^{ct}P_t|\theta|^2$ by comparison. Take $D>c+2$ and put

$$
\theta_t=e^{-Dt}U_t\theta+\sqrt{s}(\alpha-e^{-Dt}U_t\alpha).
$$

This belongs to the same affine class. The last term is $O(t)$ in $C^1$ for fixed $s,\alpha$. The inequality $|x+y|^2\le(1+t)|x|^2+(1+1/t)|y|^2$ implies

$$
e^{Dt}|\theta_t|^2\le P_t|\theta|^2+O(t),\qquad
e^{Dt}\operatorname{div}\theta_t^\sharp=P_t\operatorname{div}\theta^\sharp+O(t).
$$

All errors are uniform in $\theta$. Since $P_t$ is self-adjoint, preserves constants and contracts $L^{n/p}$,

$$
B(P_t\rho,\theta)\ge e^{Dt}B(\rho,\theta_t)-O(t)
\ge e^{Dt}\inf_\zeta B(\rho,\zeta)-O(t)
$$

uniformly for $\rho\in P$, by the uniform $L^1$ bound. Heat flow makes any nonzero such $\rho$ smooth and positive. Taking infima and letting $t\downarrow0$ proves the restriction, since $\mathcal F(s)>0$ by (6). Positive values can only increase under normalization to norm one.

For $\rho=v^2$ integrate by parts and complete the square to obtain

$$
B(v^2,\theta)=\int(Cv^2-A|dv|^2)
+b\int v^2\left|\theta+2b^{-1}d\log v\right|^2.
$$

The shift is exact. The remaining infimum gives (8), also for $s=0$.

**Proof of the limiting slopes.** The first is already in (6). For the second, $\int(Cv^2-A|dv|^2)\le CV^{2/n}$ on the normalized class. Dividing (8) by $s$ and testing each fixed $v$ gives the limit $b\sup_v\mathcal E_\alpha(v)$. Apply the same minimax argument to $\int\rho|\alpha+d\eta|^2$. The square estimate for $\theta_t$ with $s=1$ alone proves the smooth-density restriction when the supremum is positive, and if zero it is automatic by nonnegativity. Maximizing first in $\rho$ now yields $\|\alpha+d\eta\|_n^2$, proving (9).

Finally $\|\alpha+d\eta\|_n^2\ge V^{-p/n}\|\alpha+d\eta\|_2^2\ge V^{-p/n}\|\xi\|_2^2$. If the slopes agree, an $L^n$ minimizing sequence of forms converges in $L^2$ to $\xi$ by orthogonality and has a weakly convergent subsequence in $L^n$ with the same limit. Lower semicontinuity forces equality in Hölder for $\xi$, hence constant length. The converse follows directly from (6).

## 5. Local attainment and the first strict improvement

Write $\langle u\rangle=V^{-1}\int u$, $q=2n/p$, $w=|\xi|^2-\langle|\xi|^2\rangle$, and $T=-A\Delta+C(q-2)$. For all sufficiently small $s\ge0$ both variational problems in (8) and the definition of $\mathcal F$ have smooth optimizers. Moreover

$$
V^{-2/n}\mathcal F(s)
=C+bs\langle|\xi|^2\rangle+b^2s^2\langle wT^{-1}w\rangle+O(s^3).
$$

Consequently if $|\xi|$ is nonconstant, the lower bound in (6) is strict for **every** $s>0$, by positivity of $T$ and convexity.

To prove the formula, solve near $(u,\eta,\lambda,s)=(1,0,C,0)$ with $\langle\eta\rangle=0$ and $\zeta=\xi+d\eta$ the system

$$
A\Delta u+Cu+bsu|\zeta|^2=\lambda u^{q-1},\qquad
\operatorname{div}(u^2\zeta^\sharp)=0,\qquad
\langle u^q\rangle=1 .
$$

The derivative in $(u,\eta,\lambda)$ of the left sides minus right sides sends $(z,y,\mu)$ to

$$
(-Tz-\mu,\ \Delta y+2\xi^\sharp(z),\ q\langle z\rangle).
$$

This is an isomorphism from two $C^{2,\delta}$ functions (the second of mean zero) and a scalar onto two $C^{0,\delta}$ functions (the second of mean zero) and a scalar, $0<\delta<1$. The last output fixes the constant part of $z$, then the first determines $\mu$ and the remaining part of $z$, then the second determines $y$ by Poisson inversion. The implicit function theorem and elliptic regularity give a smooth branch with $u,\lambda>0$.

The divergence equation makes $\zeta$ minimizing for the weight $u^2$ by orthogonality. Multiplying the first equation by $u$ and integrating gives the value $V^{2/n}\lambda$ in (8) at $v=V^{-1/q}u$. For the opposite inequality take $\theta=\sqrt{s}\zeta-2b^{-1}d\log u$ in the original infimum in $h$. The divergence equation cancels the mixed terms and gives

$$
-R_\theta=C+A\Delta u/u+bs|\zeta|^2=\lambda u^{q-2}.
$$

Since $(q-2)n/2=q$, its norm is exactly $V^{2/n}\lambda$. Thus these are global optimizers. Differentiating $\lambda=\langle Cu^2-A|du|^2+bsu^2|\zeta|^2\rangle$ along the branch gives $\lambda'=b\langle u^2|\zeta|^2\rangle$, as the terms with derivatives of $u,\eta$ vanish by the equations and normalization. At zero, $u'=bT^{-1}w$ by the linearized equation, and $\langle \xi,d\eta'\rangle_{L^2}=0$ by co-closedness. This proves the expansion.

