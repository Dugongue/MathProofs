# A charged Penrose inequality by doubling and conformal deformation

The cost of exterior charge can be handled by the ordinary Riemannian Penrose inequality on a two-ended manifold. The two ends carry different limiting conformal factors. A flux identity discards the second end and a folding argument keeps track of the full horizon area, including disconnected horizons.

## 1. Statement

Let $3\le n\le7$, $N=n-1$, $p=n-2$, $\omega=|S^{n-1}|$ and $A=4N/p$. Let $(M,g)$ be a smooth connected oriented Riemannian manifold complete up to its smooth compact nonempty minimal boundary $\Sigma$. Assume $\Sigma$ is outer minimizing, meaning every smooth closed hypersurface enclosing the whole boundary has at least its area. Assume there is just one end, asymptotically flat with $g-\delta_{\rm E}=O_2(r^{-\tau})$ for $\tau>p/2$, and $R_g\in L^1$. Subscripts denote derivative bounds, each derivative costing one power of the coordinate radius. Let $E$ be a smooth field with integrable divergence. Use the ordinary ADM mass $m$ and define

$$
a=\left(\frac{|\Sigma|}{\omega}\right)^{p/N},\qquad
Q=\frac1{\omega}\lim_{r\to\infty}\int_{S_r} E\cdot\nu\,dS .
$$

Here $\nu$ points to infinity and the flux limit exists by the divergence theorem. Thus $a$ is the $p$-th power of the area radius.

**Theorem.** Suppose $0\le\lambda\le1$ and

$$
R_g\ \ge\ Np|E|^2+2N\lambda\,|\operatorname{div}E|. \tag{1}
$$

Then for every $|c|\le\lambda$,

$$
m\ \ge\ cQ+\frac{1-c^2}{2}a. \tag{2}
$$

Equivalently,

$$
m\ge
\begin{cases}
a/2+Q^2/(2a),& |Q|\le\lambda a,\\
(1-\lambda^2)a/2+\lambda |Q|,& |Q|\ge\lambda a.
\end{cases} \tag{3}
$$

There is no flow hypothesis, sign condition on the source, or compact support assumption. Section 7 proves sharpness. For $\lambda=1$, (3) says $m\ge |Q|$ and $a\le m+\sqrt{m^2-Q^2}$. In dimension three this gives the area estimate discussed in [McCormick, §3.3](https://arxiv.org/pdf/1907.07967) under the enhanced energy condition, including noncompact sources. The unrestricted quadratic formula is a different statement and fails when $|Q|>a$. For context see [Khuri, Weinstein and Yamada on multiple horizons](https://arxiv.org/abs/1409.3271) and [their extensions with exterior matter](https://arxiv.org/abs/1410.5027). Our proof uses no charged mass theorem.

For related spacetime results under source-free field hypotheses see the OpenAI manuscripts on [three-dimensional data](https://github.com/openai/math/tree/main/preprints/The-spacetime-Penrose-inequality-with-charge-and-original-data-rigidity-October-5-2026) and [higher-dimensional electric data](https://github.com/openai/math/tree/main/preprints/A-Charged-Reduction-of-the-Spacetime-Penrose-Inequality-in-Spatial-Dimensions-at-Least-Four-October-5-2026). Here the geometry is time symmetric, and the source cost in (1) is part of the hypothesis. The [equality argument](Rigidity.md) treats strict outer minimization, with a spin hypothesis for rigidity in dimensions above three.

We use the [Bray–Lee Riemannian Penrose inequality, Theorem 1.3](https://arxiv.org/pdf/0705.1128) and standard elliptic and minimal hypersurface theory. Section 2 explains the precise uncharged input. Throughout, $\Delta=\operatorname{div}\nabla$.

## 2. Uncharged input with a separator area bound

Suppose $(D,b)$ is a smooth complete two-ended asymptotically flat manifold with the same metric decay as above at both ends, $R_b\ge0$ integrable, and every smooth compact separator of the ends has area at least $B$. Here a separator is the boundary of a region containing one end and disjoint from the other outside a compact set. Then the mass at either end satisfies

$$
m(b)\ge \tfrac12(B/\omega)^{p/N}. \tag{4}
$$

For metrics satisfying the decay assumptions of Bray–Lee, minimize separating perimeter between distant strictly mean-convex coordinate spheres. More explicitly, prescribe the two constant phases beyond the spheres and minimize perimeter in the whole manifold with these constraints. Compactness and lower semicontinuity give a minimizer. Strict mean convexity keeps its boundary off the obstacles by the barrier principle. Interior regularity for perimeter minimizers gives a smooth compact hypersurface since $n\le7$. It is outer minimizing globally, since competitors going farther out may be truncated there without increasing perimeter. Indeed in either end the unit normal to the coordinate spheres has positive divergence, so the area of a cut on a large sphere is at most that of the discarded outer boundary by integration. Thus Bray–Lee applies at the selected end. These arguments use the usual codimension-one existence and regularity theorems, as in the minimal enclosure construction of [Bray–Lee](https://arxiv.org/pdf/0705.1128).

We give details to allow just integrable scalar curvature. A smooth asymptotically flat manifold with finitely many Euclidean ends and no boundary has a Sobolev inequality

$$
\|v\|_{2^*}\le C\|\nabla v\|_2,\qquad 2^*=2n/p,\qquad v\in C_c^\infty .
$$

Indeed on a fixed annulus on one end the $L^2$ norm is controlled by radial integration from infinity and Cauchy–Schwarz with $\int_r^\infty s^{1-n}ds<\infty$. Poincaré with this annulus as anchor handles the compact core, and a partition of unity with the Euclidean inequality handles the ends. Uniform metric equivalence preserves the estimate. Write $\mathcal D$ for the gradient-norm completion of compactly supported smooth functions.

On both ends cut $b$ to the Euclidean metric with a smooth scaled cutoff in $L<r<2L$, obtaining $b_L$. Take $\chi$ equal to zero through $L/2$ and one beyond $L$, between zero and one. The function $V=\chi R_{b_L}/A$ is supported on two annuli, with size $O(L^{-2-\tau})$. Solve

$$
\Delta_{b_L}v=Vv,\qquad v-1\in\mathcal D.
$$

Indeed $\|V\|_{n/2}=O(L^{-\tau})$, so the linear form with potential is coercive by Sobolev and Lax–Milgram gives $\|v-1\|_{2^*}+\|\nabla v\|_2=O(\|V\|_{2n/(n+2)})=O(L^{p/2-\tau})$. Rescaling to annuli of unit size gives $\|v-1\|_\infty=O(L^{-\tau})$ there, by the interior local boundedness estimate for an equation with bounded potential and source. The same holds globally by harmonicity off the annuli and convergence to one at infinity, the latter following from the finite $L^{2^*}$ norm of $v-1$ and interior estimates on dilated annuli. In particular $v>0$. The metric $v^{4/p}b_L$ has nonnegative scalar curvature $v^{-4/p}(1-\chi)R_{b_L}$, scalar flat near infinity, and is uniformly close in relative norm to $b$.

For clarity recall the mass formula on a chosen end. If $v$ tends to one and is harmonic outside a compact set in an asymptotically flat metric $b$, with $v-1\in L^{2^*}$ on the end, then $v-1=O_2(r^{-\alpha})$ for any $p/2<\alpha<p$. Use the positive superharmonic barrier $r^{-\alpha}$ far out and rescaled interior estimates. Expanding the ADM integral, all cross terms tend to zero, giving

$$
m(v^{4/p}b)=m(b)-\frac{2}{p\omega}\lim_{r\to\infty}
\int_{S_r}\partial_{\nu_b}v\,dS_b. \tag{5}
$$

For $b_L$ the first term vanishes. Across a fixed sphere inside the chosen end the flux of $v$ tends to zero as $L\to\infty$ by the preceding norm estimate and local harmonic estimates. The change in flux out to infinity is $\int Vv$ on that end. In this integral replacing $v$ by one costs $O(L^{p-2\tau})$. Moreover,

$$
\int_{\text{chosen end}}\chi R_{b_L}\,dV_{b_L}\longrightarrow -2N\omega m(b).
$$

Indeed the part inside $L$ tends to zero by integrability. On the transition annulus the linearization is $\partial_j(\partial_i b_{L,ij}-\partial_j b_{L,ii})$ with integrated error $O(L^{p-2\tau})$, including the change of volume element. Its outer flux is zero and the inner flux tends to the original ADM integral with a minus sign. Thus (5) gives mass convergence. Separator area lower bounds change by at most a relative $o(1)$ loss. Applying the preceding fast-decay case and passing to the limit proves (4).

## 3. Doubling, folding and smoothing

Double $M$ across $\Sigma$. Denote the resulting two-ended manifold by $D$, the reflected Lipschitz metric by $g_0$, and the reflection interchanging the halves by $\iota$. Extend $E$ to $E_0$ by **negative** reflection on the other half. The normal component agrees across the seam, so the divergence has no surface measure. Tangential jumps are allowed. Equation (1) holds off the seam.

Every smooth compact separator has $g_0$-area at least $|\Sigma|$. To see this, let $f$ be smooth, one near infinity on the original side and zero near infinity on the other. On $M$ the function $f-f\circ\iota$ vanishes on $\Sigma$ and equals one far out. The triangle inequality and coarea, using outer minimization at regular levels in $(0,1)$, give

$$
\int_D|\nabla f|\,dV_{g_0}\ge
\int_M|\nabla(f-f\circ\iota)|\,dV_g\ge|\Sigma|.
$$

Approximate the indicator of either separating region with the prescribed end values by smooth transitions across the separator. Continuity of $g_0$ gives the assertion.

We next construct smooth metrics $\bar g_\epsilon$ on $D$ satisfying the following properties with piecewise smooth fields $\bar E_\epsilon$.

* The metrics converge uniformly in relative norm to $g_0$ and smoothly off the seam on compact sets. The fields converge smoothly there to $E_0$.
* Their masses on the original end tend to $m$, the flux charge there is exactly $Q$, and (1) holds almost everywhere with no singular part of the divergence.
* Scalar curvatures are nonnegative, uniformly bounded and uniformly integrable, with tails tending to zero uniformly in small $\epsilon$.

Here are details of the construction. In Gaussian coordinates $g_0=ds^2+\gamma(|s|)$, convolve the tangential metric in $s$ with an even smooth nonnegative mollifier of radius $\epsilon$ and patch to the original by a smooth cutoff on $\epsilon<|s|<2\epsilon$. Write $g_\epsilon$ for the result. It differs by $O(\epsilon)$ in uniform norm and has uniformly bounded first derivatives. On the patching annuli the convolution error is $O(\epsilon^2)$ with first derivative $O(\epsilon)$ by evenness and one-sided smoothness. Second derivatives there are bounded. In the central region the only potentially large term of scalar curvature is the negative tangential trace of $\partial_s^2\gamma_\epsilon$. The singular part before smoothing is $2\gamma'(0+)$ times the point mass at zero. Its trace against $\gamma(0)$ vanishes by minimality, and changing the inverse metric by $O(\epsilon)$ against a mollifier of height $O(\epsilon^{-1})$ gives a bounded error. This trace formula follows from $R=R_{\gamma_s}-H^2-|K|^2-2\partial_s H$, with $K=\gamma_s'/2$ and $H=\operatorname{tr}K$. Thus $R_{g_\epsilon}$ is uniformly bounded, including at the seam.

Set $E_\epsilon=(dV_{g_0}/dV_{g_\epsilon})E_0$. The divergence scales by the same density ratio in the weak sense. The field and divergence are uniformly bounded near the seam. Choose a smooth $W_\epsilon\ge0$ equal to a sufficiently large fixed constant on $|s|\le2\epsilon$ and zero for $|s|\ge3\epsilon$, bounded by that constant. Then

$$
R_{g_\epsilon}+A W_\epsilon
\ge Np|E_\epsilon|^2+2N\lambda|\operatorname{div}_{g_\epsilon} E_\epsilon|
$$

almost everywhere. Solve $-\Delta_{g_\epsilon}\psi_\epsilon=W_\epsilon\psi_\epsilon$ with $\psi_\epsilon-1\in\mathcal D$. The Sobolev estimate and smallness of $\|W_\epsilon\|_{n/2}$ give coercivity as in Section 2, with

$$
\|\psi_\epsilon-1\|_{2^*}+\|\nabla\psi_\epsilon\|_2
\le C\|W_\epsilon\|_{2n/(n+2)}\longrightarrow0.
$$

Testing with the negative part, then using superharmonicity, gives $\psi_\epsilon\ge1$. The factors converge uniformly to one. Indeed, on fixed compact sets the elliptic coefficients are uniformly Lipschitz and the potentials are bounded. Local boundedness for the equation gives a uniform bound on $\psi_\epsilon$, and interior $W^{2,q}$ estimates for every finite $q>1$ give local $C^1$ compactness. The norm convergence identifies the limit. Outside a fixed compact set use harmonicity and the maximum principle. Smooth convergence off the seam follows from harmonicity there for small $\epsilon$.

Set

$$
\bar g_\epsilon=\psi_\epsilon^{4/p}g_\epsilon,\qquad
\bar E_\epsilon=\psi_\epsilon^{-2n/p}E_\epsilon .
$$

The scalar curvature is $\psi_\epsilon^{-4/p}(R_{g_\epsilon}+AW_\epsilon)$. Squared field norm and divergence scale by $\psi_\epsilon^{-4N/p}$ and $\psi_\epsilon^{-2n/p}$ respectively. Since $\psi_\epsilon\ge1$, (1) holds. The flux form is unchanged, by construction. Scalar curvature times volume on the ends is the old scalar measure multiplied by $\psi_\epsilon^2$. For the mass, the flux of $\psi_\epsilon$ on a fixed sphere tends to zero by smooth convergence and is constant beyond that sphere. Formula (5) applies. These facts prove all three properties.

## 4. The conformal factor with two different end values

It suffices to prove (2) for $0<c<1$, $c\le\lambda$, since reversing $E$ gives negative $c$, the case $c=0$ follows directly from the uncharged inequality, and the endpoint $c=1$ follows by continuity. Put $w=\sqrt{1-c^2}>0$. Temporarily suppress $\epsilon$ and use $\bar g=\bar g_\epsilon$, $\bar E=\bar E_\epsilon$, $\bar R=R_{\bar g}$. Differential operators and measures below use this metric.

Take $\delta>0$ with $w+2\delta<1$. Choose a smooth nondecreasing function $\beta$ valued in $[0,1]$, zero through $w$ and one from $w+\delta$ onwards. Let $\chi_L$ be a smooth spatial cutoff equal to one except on the two ends beyond radius $L$, zero beyond $2L$, with $0\le\chi_L\le1$. Solve

$$
\Delta u=\chi_L\frac{\bar R}{A}u\beta(u),\qquad
u\to1\ \text{on the original end},\qquad
u\to w\ \text{on the reflected end}. \tag{6}
$$

For existence fix a smooth interpolant $u_0\in[w,1]$ constant at the prescribed values near infinity. On $u_0+\mathcal D$ minimize

$$
\int_D\left(\tfrac12|\nabla u|^2+\chi_L\frac{\bar R}{A}F(u)\right)dV,\qquad
F(s)=\int_w^s y\beta(y)\,dy.
$$

The potential is nonnegative and convex. Truncation to $[w,1]$ preserves the class and cannot increase the functional. Weak compactness in $\mathcal D$, local compactness and lower semicontinuity give a minimizer in this interval. Its unrestricted Euler equation is (6). It is smooth by elliptic regularity, and harmonicity outside the cutoff and finite $L^{2^*}$ norm of $u-u_0$ give the claimed limits and the end derivative bounds used in (5).

Comparison to $u_0$ and Section 3 give uniform bounds

$$
w\le u\le1,\qquad
\|\nabla u\|_2+\|u-u_0\|_{2^*}\le C. \tag{7}
$$

They are independent of $\epsilon,\delta,L$. The conformal metric $u^{4/p}\bar g$ is complete with nonnegative integrable scalar curvature $u^{-4/p}(1-\chi_L\beta(u))\bar R$. Its end tending to the multiple $w^{4/p}$ of the asymptotic Euclidean metric is asymptotically flat after a constant coordinate rescaling. Every separator has area at least $(1-o_\epsilon(1))w^{2N/p}|\Sigma|$ by Section 3. Write $I$ for the limiting outward flux of $\nabla u$ on the original end. By (4) and (5),

$$
m(\bar g)-\frac{2I}{p\omega}
\ \ge\ (1-o_\epsilon(1))\,\frac{w^2 a}{2}. \tag{8}
$$

## 5. The flux inequality

Choose $k\in(w+\delta,w+2\delta)$ a regular value of $u$ and its restriction to the seam, and put $d=\sqrt{1-k^2}$. For $u\ge k$ and $0<\eta<d^2$ define

$$
h(u)=\frac{\sqrt{u^2-k^2+\eta}}{d},\qquad
t(u)=\frac{u^2-k^2}{d},\qquad
X=h(u)\nabla u-\frac p2 t(u)\bar E .
$$

Two identities are decisive. First $hh'=u/d^2$ and $t'=2u/d$, giving an exact square. Second $0\le t\le dhu\le chu$ since $u^2-k^2\le d^2u^2$ for $u\le1$ and $d<c$. Write $\rho=\operatorname{div}\bar E$. On $\{u>k\}$ direct differentiation in (6) gives

$$
\begin{aligned}
\operatorname{div}X&=\mathcal P-(1-\chi_L)\frac{hu}{A}\bar R,\\
\mathcal P&=\frac{u}{d^2h}
\left|\nabla u-\frac{pdh}{2}\bar E\right|^2\\
&\quad+\frac{hu}{A}\left(\bar R-Np|\bar E|^2-2Nc|\rho|\right)\\
&\quad+\frac p2\left(chu|\rho|-t\rho\right).
\end{aligned} \tag{9}
$$

All three terms in $\mathcal P$ are nonnegative. There is no seam term because the normal flux matches. The outward flux at the inner boundary $u=k$ is $-h(k)|\nabla u|\le0$ since $t(k)=0$. The region contains the original end and misses the reflected end near infinity.

At original infinity the limiting flux of $X$ along a sequence of coordinate spheres is $h(1)I-pd\omega Q/2$. Indeed both $|\nabla u|^2$ and $|\bar E|^2$ are integrable by (7) and (1). In each large dyadic annulus choose a sphere whose integral of their sum is $o(r^{-1})$ by coarea. The two $L^1$ integrals of norms on that sphere are then $o(r^{p/2})$ by Cauchy–Schwarz. For fixed parameters $|1-u|=O(r^{-\alpha})$ with $\alpha>p/2$, justifying replacement of $h,t$ by their limiting values. Integration of (9) now gives

$$
h(1)I-\frac{pd\omega Q}{2}
\ \ge\ \int_{\{u>k\}}\mathcal P\,dV
-\frac{\sqrt2}{A}\int_D(1-\chi_L)\bar R\,dV . \tag{10}
$$

The last integral tends to zero as $L\to\infty$, uniformly for small $\epsilon$. Let $\epsilon,\delta,\eta\to0$ and $L\to\infty$. Then $d\to c$ and $h(1)\to1$. Combining (8) and (10) proves (2). Maximizing the concave quadratic over $[-\lambda,\lambda]$ gives (3).

## 6. The retained defects

The argument also gives an integral remainder without assuming a foliation. On the fixed double take a subsequential limit $U$ of $u$ in $C^1_{\rm loc}$. This is possible because Section 3 gives uniformly Lipschitz metric coefficients on compact sets, (6) has bounded right side, and interior $W^{2,q}$ estimates apply with $q>n$. By (7), $w\le U\le1$, $\nabla U\in L^2$ and $U-u_0\in L^{2^*}$. On either open half and wherever $U>w$, equation (6) in the limit gives $\Delta_{g_0}U=R_{g_0}U/A$. There is also a uniform limit at each end with the prescribed value. On a rescaled annulus the $L^{2^*}$ norm of $u-u_0$ is $O(r^{-p/2})$ and the rescaled right side is $O(r^{-\tau})$, using $\bar R=\psi_\epsilon^{-4/p}R_{g_0}$ there. The interior local boundedness estimate thus gives uniform convergence to the end values. The metric coefficients on these rescaled annuli are uniformly elliptic, which suffices for this divergence-form estimate.

On $\{U>w\}$ put $h_*=\sqrt{U^2-w^2}/c$, $t_*=(U^2-w^2)/c$. Define $\mathcal P_*$ by the expression in (9) with $U,h_*,t_*,c,g_0,E_0$ in place of $u,h,t,d,\bar g,\bar E$. Fatou's lemma off the seam, which has zero volume, gives

$$
m-cQ-\frac{1-c^2}{2}a
\ \ge\ \frac{2}{p\omega}\int_{\{U>w\}}\mathcal P_*\,dV_{g_0}. \tag{11}
$$

In particular, equality forces, on either open half where $U>w$,

$$
\nabla U=\frac p2\sqrt{U^2-w^2}\,E_0,\qquad
\nabla h_*=\frac{pU}{2c}E_0,\qquad
R_{g_0}=Np|E_0|^2,\qquad \operatorname{div}E_0=0.
$$

Indeed $t_*<ch_* U$ if $w<U<1$, so the last term in (9) forces zero divergence there. In the interior of $U=1$ the field vanishes by the first square. Continuity on the open halves extends the identities to the remaining points with $U>w$.

## 7. Sharpness and simultaneous charges

The argument gives sharp bounds for several smooth fields $E_i$ with integrable divergences. Write $Q$ for their charge vector, $\rho$ for the vector of divergences and let $K$ be a nonempty compact convex origin-symmetric subset of the closed Euclidean unit ball. Put $\sigma_K(y)=\max_{b\in K} b\cdot y$. Suppose

$$
R_g\ge Np\sum_i|E_i|^2+2N\sigma_K(\rho).
$$

Then the **exact infimum at fixed $a,Q$**, over all such exteriors, is

$$
\frac a2+\max_{b\in K}\left(b\cdot Q-\frac a2|b|^2\right)
=\frac a2+\frac{|Q|^2}{2a}-\frac a2\operatorname{dist}(Q/a,K)^2. \tag{12}
$$

For each $b\ne0$ in $K$ apply (2) to $\sum_i b_iE_i/|b|$ with $c=\lambda=|b|$. Cauchy–Schwarz bounds its squared norm, and symmetry gives $|b\cdot\rho|\le\sigma_K(\rho)$. Use the uncharged inequality at zero. Completing the square proves the lower bound.

For sharpness fix any vector $B$ with $|B|<a$. Put $r_0=a^{1/p}$. Use a smooth nondecreasing step $\chi$ from zero to one on $[L,2L]$ with $L>r_0$, and set

$$
\begin{aligned}
q(r)&=B+\chi(r)(Q-B),\\
H(r)&=a/2+\chi(r)\sigma_K(Q-B)
+\int_{r_0}^r\frac{p|q(s)|^2}{2s^{p+1}}\,ds,\\
f(r)&=1-\frac{2H(r)}{r^p},\qquad
g=f^{-1}dr^2+r^2g_{S^N},\qquad
E_i=q_i(r)\sqrt f\,r^{-N}\partial_r .
\end{aligned}
$$

Before the step $f=(1-a/r^p)(1-|B|^2/(ar^p))$ has a simple zero at $r_0$. The coordinate $\sqrt{r-r_0}$ displays a smooth minimal boundary. Since $H$ is bounded independently of $L$, taking $L$ large gives $0<f\le1$ outside the boundary. Round spheres are strictly mean convex there, and radial projection onto the horizon proves outer minimization. The end has ADM mass $H(\infty)$ by the coordinate integral. The warped product scalar formula and the divergence formula give

$$
R_g=\frac{2NH'}{r^N}
=\frac{Np|q|^2}{r^{2N}}+\frac{2N\sigma_K(q')}{r^N},
\qquad \rho=\frac{\sqrt f}{r^N}q'.
$$

Thus the constraint holds with compact sources. The limiting mass as $L\to\infty$ is $a/2+|B|^2/(2a)+\sigma_K(Q-B)$. Let $b_*$ be the projection of $Q/a$ onto $K$ and take $B\to ab_*$ from inside $|B|<a$. The nearest-point property gives $(Q-ab_*)\cdot(b-b_*)\le0$ for all $b\in K$, so the limiting expression is exactly (12). Every strictly greater mass can be realized by taking an example below it and adding the difference times another smooth nondecreasing step to $H$ beyond the sources, where $r^p$ exceeds twice the desired mass. This preserves $0<f\le1$ and the scalar bound.

For one field $K=[-\lambda,\lambda]$ recovers (3). When $\lambda=1$ and $|Q|>a$, the infimum $|Q|$ lies strictly below the quadratic value by $(|Q|-a)^2/(2a)$. Thus the same construction yields counterexamples to the unrestricted quadratic inequality even with a connected horizon and compact sources. This threshold is essential when interpreting [Chen and McCormick, Theorem 2.1](https://doi.org/10.1093/imrn/rnab215).

## 8. A strictly positive mass–charge gap from capacity

Take $\lambda=1$. On the fixed double $(D,g_0)$ of Section 3 define its end-to-end capacity $\mathcal C$ as the infimum of $\int_D|\nabla v|^2$ for locally Lipschitz finite-energy functions with uniform limits one and zero on the original and reflected ends respectively. Set

$$
\mathcal B^2=\frac{p^2}{4}\int_D|E_0|^2\,dV_{g_0}
=\frac{p^2}{2}\int_M|E|^2\,dV_g .
$$

The capacity is finite by a smooth transition and positive by the radial argument of Section 2. Indeed an energy tending to zero forces the functions to tend in $L^2$ to their respective end constants on fixed annuli on each side, by integrating radially from infinity. This contradicts Poincaré on a connected compact core containing both annuli. The field energy is finite by (1).

**Endpoint estimate.** With $[z]_+=\max(z,0)$ one has

$$
m-|Q|\ \ge\
\frac{2}{p\omega}\sup_{s>0}s^2
\left[\mathcal C\,\operatorname{arsinh}^2(1/s)-\mathcal B^2\right]_+
\ >\ 0 . \tag{13}
$$

Reverse $E$ if needed to make $Q\ge0$. Take $c_j\uparrow1$ and the corresponding functions $U_j$ in (11). The bounds in (7) and the local compactness and end estimates of Section 6 are uniform also as $w_j=\sqrt{1-c_j^2}\downarrow0$. Indeed the reference interpolants may all be taken as $w_j+(1-w_j)u_{\rm ref}$ with a fixed smooth transition from zero to one. The functions $F$ in the variational argument are bounded by $1/2$ on $[0,1]$, and the bound on $\Delta U_j$ uses only $0\le U_j\le1$ and the scalar curvature. Thus after a subsequence $U_j\to U$ locally in $C^1$, with $0\le U\le1$, finite energy and the two uniform limits one and zero. This passage occurs after applying (8) for strictly positive $w_j$, so a conformal metric degenerating at an end is never used in the Penrose theorem.

On $\{U>0\}$ the first square in (11) tends to $|\nabla U-UG|^2$, where $G=pE_0/2$. On $\{U=0\}$ the latter square vanishes because $U$ is differentiable and nonnegative. Fatou's lemma therefore gives

$$
m-Q\ge\frac{2}{p\omega}\int_D|\nabla U-UG|^2\,dV_{g_0}.
$$

The function $\operatorname{arsinh}(U/s)$ has end difference $\operatorname{arsinh}(1/s)$. Cauchy–Schwarz gives the pointwise bound

$$
|\nabla\operatorname{arsinh}(U/s)|^2
=\frac{|(\nabla U-UG)+UG|^2}{s^2+U^2}
\le \frac{|\nabla U-UG|^2}{s^2}+|G|^2 .
$$

Integrating and using the capacity proves (13), whose right hand side is positive for sufficiently small fixed $s$. Consequently in the branch $|Q|\ge a$ the infimum $|Q|$ is never attained. A sequence with $m-|Q|\to0$ and uniformly bounded field energy must have end-to-end capacities tending to zero. The same gap estimate applies to the projected field in Section 7 whenever $|b_*|=1$. In that case $b_*\cdot Q\ge a$ by projection against zero and (12) equals $b_*\cdot Q$, so this endpoint too is excluded.
