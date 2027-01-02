# A sharp Penrose inequality for volume-renormalised mass

A slow asymptotic tail can carry a nonzero flux at infinity. We replace that tail by a rapidly decaying conformal perturbation whose volume records the flux. The replacement leaves an arbitrarily large prescribed compact region unchanged up to constant scaling. This preserves finite segments of weak inverse mean curvature flow and gives a defect estimate and rigidity.

The question comes from [Stephen McCormick, *V-Static Metrics and the Volume-Renormalised Mass*, Remark 5.5](https://doi.org/10.1007/s12220-025-01939-z). The comparison under rapid decay is due to [Brendle and Chodosh](https://arxiv.org/abs/1305.6628), abbreviated BC. The construction here draws on the volume correction in [McCormick, *Scalar Curvature, Volume Comparison and Renormalised Volume*, §4](https://arxiv.org/abs/2612.12750). We use the mass of [Dahl, Kröncke and McCormick](https://arxiv.org/abs/2307.06196), in the normalisation of McCormick's Definition 2.2.

## 1. Statement

Let $(M,g)$ be a smooth connected oriented Riemannian three-manifold complete up to its smooth compact connected minimal boundary of area $4\pi a^2$, $a>0$. Assume there is no closed embedded minimal surface in its interior. Assume that every closed connected two-sided embedded surface in the interior separates $M$, as holds for $H^1(M;\mathbb Z)=0$ and in particular for a ball exterior. Let the only end be identified outside a compact set with the exterior of a ball in hyperbolic space, with

$$
b=dr^2+\sinh^2 r\,\gamma,\qquad
g=b+e,\qquad
\sum_{j=0}^2|(\nabla^b)^j e|_b=O(e^{-\tau r}),\quad \tau>1,
$$

where $\gamma$ is the unit round metric on $S^2$. Assume

$$
R_g\ge-6,\qquad R_g+6\in L^1(M,dV_g).
$$

Write $S_R=\{r=R\}$, $\Omega_R$ for the portion of $M$ inside it, $B_R$ for the hyperbolic ball and $F(e)=\operatorname{div}_b e-d\operatorname{tr}_b e$. Use the mass in this end chart,

$$
m_{VR}(g)=\lim_{R\to\infty}\left[
\int_{S_R} F(e)(\partial_r)\,dA_b+
4\left(\operatorname{Vol}_g\Omega_R-\operatorname{Vol}_b B_R\right)
\right].
$$

The limit exists already by scalar linearisation as detailed below. Where chart independence is used one may impose the regularity at conformal infinity of the cited mass theory. The inequality holds directly in each chart as above.

Put $\mu_a=a(1+a^2)/2$, $f_a(s)=1+s^2-2\mu_a/s$. The Schwarzschild–anti-de Sitter model, in area radius $s$, is

$$
g_a=\frac{ds^2}{f_a(s)}+s^2\gamma,\qquad s\ge a.
$$

Use its smooth completion at $a$ and the chart $s=\sinh r$ on the end. Write

$$
W_a(t)=4\pi\int_a^{ae^{t/2}}\frac{s^2\,ds}{\sqrt{f_a(s)}},\qquad
V_a=\lim_{L\to\infty}4\pi\left(
\int_a^L\frac{s^2\,ds}{\sqrt{f_a(s)}}-
\int_0^L\frac{s^2\,ds}{\sqrt{1+s^2}}
\right).
$$

The simple horizon zero is integrable, and the difference of integrands is $O(s^{-2})$ at infinity. Thus $m_{VR}(g_a)=4V_a$.

**Theorem.** For the proper weak inverse mean curvature flow from the boundary, let $W(t)$ denote the volume swept up to time $t$, using the open sublevel set and counting only the portion in $M$. Then

$$
0\le W(t)-W_a(t)\le \frac{m_{VR}(g)}4-V_a
\qquad (t>0).
\tag{1}
$$

The left-hand difference is nondecreasing in time. In particular $m_{VR}(g)\ge 4V_a$, with equality forcing the model exterior. The model attains equality. At every fixed $a$, every strictly larger value occurs even with a prescribed exact Schwarzschild–anti-de Sitter end of any mass parameter $\mu>\mu_a$. Thus fixing the mass parameter of that end above $\mu_a$ gives an open ray of volume-renormalised masses with the same lower endpoint.

The theorem requires neither a smooth flow nor a chart aligned with its leaves. The distinction from the usual asymptotically hyperbolic energy is important for the last assertion.

## 2. The volume excess along weak flow

We use [Huisken and Ilmanen, *The inverse mean curvature flow and the Riemannian Penrose inequality*](https://math.jhu.edu/~js/Math646/huisken-ilmanen.pdf), abbreviated HI. Fill the compact boundary smoothly on the other side, taking that fill as the initial set. All flow estimates below use only the exterior. The initial set is strictly outward minimising. Indeed, a larger minimising hull would give a minimal boundary, smooth by the obstacle regularity and minimality of the obstacle, with any touching component coinciding by the maximum principle. A new disjoint component is excluded. Large coordinate spheres are strict mean-convex barriers. See HI §1 on the strictly minimising hull.

The end admits a proper subsolution $r-r_b$ outside a sufficiently large fixed $S_{r_b}$, since the outward sphere mean curvature tends to two and $|\nabla r|$ tends to one. HI Theorems 3.1 and 2.2 furnish the proper weak flow and comparison. Its leaves $\Sigma_t$ have area $4\pi a^2e^t$. They are connected by the argument in HI §4. Indeed at nonjump levels the inside is connected by connectedness of the initial set and absence of bounded islands, and the outside is connected by one-endedness and the same absence of islands. Two boundary components would give a loop crossing one component transversally just once, contradicting separation. The one-sided limits give the other levels. For $H^1(M;\mathbb Z)=0$ the separation condition itself follows by the same intersection argument, since a loop crossing an oriented two-sided surface once yields a nonzero integral cohomology class by intersection.

Writing $s=ae^{t/2}$, the hyperbolic Hawking mass

$$
h(t)=\frac{s}{2}\left(1+s^2-\frac1{16\pi}\int_{\Sigma_t} H^2\,dA\right)
$$

is nondecreasing, starting at $\mu_a$. This is the weak Geroch inequality of HI §5 as used in BC §2. Adding $s^3/2$ to the ordinary Hawking mass adds $3s^3/4$ to its time derivative, changing the scalar term from $R_g$ to $R_g+6$ because $6s|\Sigma_t|/(32\pi)=3s^3/4$. The Euler characteristic term has the required sign by connectedness. In particular the root-mean-square mean curvature is at most $2\sqrt{f_a(s)}/s$.

As in BC Proposition 3, the coarea inequality on any time interval and Hölder give

$$
W(t_2)-W(t_1)
\ \ge\ \int_{t_1}^{t_2}\int_{\Sigma_t} H^{-1}\,dA\,dt
\ \ge\ \int_{t_1}^{t_2}\frac{4\pi s^2}{2\sqrt{f_a(s)}/s}\,dt
=W_a(t_2)-W_a(t_1).
\tag{2}
$$

The first inequality allows volume at critical levels. On almost every leaf $H$ is positive almost everywhere. This proves nonnegativity and monotonicity of the excess.

### The upper bound at rapid decay

Suppose first that the metric and first derivative errors are $O(e^{-\lambda r})$ for some $\lambda>2$. BC use $O((\sinh r)^{-2-4\delta})$ for the metric and $o(1)$ for its first derivative, with $0<\delta<1/4$. Our rapid approximants meet those rates. We give the comparison directly, so only the end needs a hyperbolic chart.

For any small $\eta>0$ the leaves eventually satisfy $r\ge(1-\eta)t/2-C_\eta$. Indeed a large coordinate sphere moving with radial speed $(1-\eta)/2$ has normal speed strictly below $1/H$ by the end estimates. Start it inside a sufficiently late flow set and apply weak comparison, as in BC Proposition 2. Choose $\lambda(1-\eta)>2$. Since the area grows like $e^t$, the areas measured in $b$ and $g$ differ by $o(1)$. For large nonjump times fill the inside of the end-chart domain in hyperbolic space to get a bounded region $D_t$ with boundary $\Sigma_t$. These sets exhaust hyperbolic space. Absolute integrability of the difference of volume forms and vanishing flux give

$$
W(t)-\operatorname{Vol}_b D_t\longrightarrow m_{VR}(g)/4.
$$

Hyperbolic isoperimetry bounds $\operatorname{Vol}_b D_t$ above by the volume of the ball of area $4\pi s^2+o(1)$. Its volume differs from that of the ball of area $4\pi s^2$ by $o(1)$, since the derivative of ball volume with respect to area is at most $1/2$. By definition $W_a(t)$ minus the latter ball volume tends to $V_a$. This bounds the limsup of the excess by the right side of (1), and monotonicity gives (1) at every finite time.

## 3. Replacing a slow end while retaining its mass

Fix any sufficiently large $r_0$. We construct metrics $g_R$ for $R\to\infty$ agreeing with a constant multiple of $g$ inside $S_{r_0}$, with the constant tending to one. They satisfy $R_{g_R}\ge-6$, retain the horizon and have rapid decay, with $m_{VR}(g_R)\to m_{VR}(g)$.

### The cutoff and its linear defect

Use a smooth cutoff $\chi$ equal to one through $R$, zero from $R+1$ onwards, with fixed transition shape. Set $h=g$ inside $S_R$, $h=b+\chi e$ on the outer end, and

$$
\psi=R_h+6-\chi(R_g+6),\qquad \epsilon=e^{-\tau R}.
$$

Then $\psi$ is supported on the unit annulus with $|\psi|\le C_0\epsilon$. For a small tensor $k$ Taylor expansion at curvature $-1$ gives

$$
R_{b+k}+6=\operatorname{div}_b F(k)+2\operatorname{tr}_b k+
O(|k|^2+|\nabla k|^2+|k|\,|\nabla^2 k|),
\qquad
dV_{b+k}=(1+\tfrac12\operatorname{tr}_b k+O(|k|^2))dV_b.
$$

The curvature formula follows from the scalar linearisation and $\operatorname{Ric}_b=-2b$ by expanding the inverse metric and connection. For $k=e$ the errors are integrable, so the difference of the defining mass expressions at two large radii is bounded in absolute value by the integral of $|R_g+6|$ plus integrable errors on the intervening annulus. This proves existence.

Write $V(h)$ for the renormalised volume relative to $b$ using the chart, which here is an ordinary compact volume difference. Integrating with $k=\chi e$ on the transition annulus gives

$$
\int_M\psi\,dV_h=
-\int_{S_R} F(e)(\partial_r)\,dA_b+
2\int_{R<r<R+1}\chi\operatorname{tr}_b e\,dV_b+o(1).
$$

The inner normal of the annulus gives the minus sign, the omitted scalar tail is integrable, and replacing $dV_h$ by $dV_b$ in the defect costs $O(\epsilon^2 e^{2R})=o(1)$. The volume expansion therefore gives

$$
4V(h)-\int_M\psi\,dV_h\longrightarrow m_{VR}(g).
\tag{3}
$$

Neither of the two terms on the left needs to have a separate finite limit.

### A linear solve with a positive correction

Put $L_h=-8\Delta_h+24$ with $\Delta=\operatorname{div}\nabla$. Choose a smooth cutoff $0\le\zeta\le1$ supported on $[R-1,R+2]$ and equal to one on $[R,R+1]$. On $r>r_0$ solve

$$
L_h v=-\psi+D\epsilon^2\zeta,\qquad
v|_{r=r_0}=0,\qquad v\to0\ \text{at infinity}.
\tag{4}
$$

The fixed constant $D$ will be chosen below. For $D\epsilon\le1$ we have $|v|\le C_1\epsilon$ with $C_1=(C_0+1)/24$. To see this, solve with zero data at a finite outer radius and use the constant maximum principle barriers. Beyond $R+2$ where $h=b$, the function $C_1\epsilon\exp[-\lambda(r-R-2)]$, $\lambda=5/2$, is an upper barrier for both signs since $3+2\lambda\coth r-\lambda^2>0$. Passing to the limit by interior elliptic estimates gives (4). Local gradient estimates on balls of fixed radius give $|dv|_h=O(\epsilon)$ away from the inner boundary and the same exponential tail as for $v$ beyond $R+3$. For example, use interior $W^{2,p}$ estimates with $p>3$ and Sobolev embedding in uniformly controlled hyperbolic charts. The assumed bounds through two derivatives are sufficient. In the exact hyperbolic tail all fixed higher derivatives have the same decay.

Choose a fixed smooth cutoff $\beta$ zero up to $r_0+1$ and one from $r_0+2$ onwards. Extend $\beta v$ by zero. The commutator $[L_h,\beta]v$ is $O(\epsilon)$ on its fixed compact support. We compensate by a positive radial function $\phi$, one up to $r_0+3$, with $(\log\phi)'=-p(r)$ where $p$ increases smoothly from zero to $\lambda$ on $[r_0+3,r_0+4]$ and then stays constant. Thus $L_h\phi\ge c_1\phi>0$ for all sufficiently large $r_0$, uniformly in $R$. Indeed, in the region of variation,

$$
\frac{L_h\phi}{8\phi}
=3+(p'-p^2)|dr|_h^2+p\Delta_h r,
$$

with $|dr|_h^2$ close to one, $\Delta_h r$ close to two, and $3+2p-p^2$ strictly positive throughout the interval of slopes.

Set $U=1+w$ with $w=\beta v+B\epsilon\phi$. Choose $B$ sufficiently large to absorb the commutator, independently of $D$ when $D\epsilon\le1$. Choose $D>C_0(C_1+B)$, then take $R$ large. We have $U>0$ and

$$
\begin{aligned}
-8\Delta_h U+R_h U+6U^5
&=\chi(R_g+6)U+\psi U+L_h w+6(U^5-1-5w)\\
&\ge \psi w+D\epsilon^2\zeta\ge0 .
\end{aligned}
$$

Here convexity gives the first inequality together with the commutator bound, and $\zeta=1$ on the support of $\psi$ gives the second. The metric $g_R=U^4h$ has the desired scalar bound. It equals $(1+B\epsilon)^4g$ inside $S_{r_0}$ and decays at order $\lambda>2$ for each fixed $R$. Spheres at $r\ge r_0$ have strictly positive mean curvature in $g_R$ by uniform first derivative control. Any new closed minimal surface reaching this region is impossible at a maximum of $r$. Inside it, constant scaling leaves minimality unchanged.

### Volume accounting

The bounds above give

$$
\int_M w^2\,dV_h=O(\epsilon^2 e^{2R})=o(1).
$$

Indeed, the bound is uniform through $R+3$ and the outer tail is exponentially integrable. Each $w$ is integrable, $\int\Delta_h w=0$ by constancy near the inner boundary and rapid decay, and $\int\phi\,dV_h$ stays bounded for fixed $r_0$. Integrating (4) after the cutoff gives

$$
24\int_M w\,dV_h=-\int_M\psi\,dV_h+o(1).
$$

The commutator and $\phi$ terms cost $O(\epsilon)$ and the $\zeta$ term costs $O(\epsilon^2e^{2R})$. Consequently, by (3),

$$
m_{VR}(g_R)=4V(h)+4\int_M(U^6-1)\,dV_h
=4V(h)-\int_M\psi\,dV_h+o(1)
\longrightarrow m_{VR}(g).
\tag{5}
$$

## 4. Passing the finite-time estimate and proving rigidity

Fix $T>0$. Take $r_b$ sufficiently large that $H>|\nabla r|$ on spheres beyond $r_b$ for $g$, with a uniform positive margin. Choose $r_0>r_b+T+2$ also large enough for §3. For all sufficiently large $R$ the same barrier inequality holds for $g_R$ beyond $r_b$, by uniform first derivative control. The weak comparison principle applied to the proper subsolution $r-r_b$ on the exterior of $S_{r_b}$ gives containment of both flows in the interior of $S_{r_0}$ through time $T+1$. Equivalently, the expanding spheres $r=r_b+t$ are outer barriers. This is the subsolution comparison used in HI Theorem 3.1.

The metrics on this common open portion are proportional by a constant. Weak inverse mean curvature flow is invariant under such scaling, since the perimeter and the volume integral of the level function's gradient in the variational principle scale alike. Restrict the two solutions to that portion with identical initial set. By HI Theorem 2.2(ii), applied in both directions while the swept sets are precompact there, their sets agree through $T$. This use of local uniqueness does not require completeness of the restricted region.

Thus $W_{g_R}(T)=(1+B\epsilon)^6 W_g(T)$ and $a_R=(1+B\epsilon)^2 a$. Both $W_{a_R}(T)$ and $V_{a_R}$ are continuous in $a_R>0$ by removing the simple square-root singularity with $s=a_R+x^2$ and using the uniform integrable tail for $V_{a_R}$. The rapid estimate and (5) give (1). The choice of the fixed inner cutoff can depend on $T$.

If equality holds in the mass inequality then (2) is exact on every interval. In particular the hyperbolic Hawking mass is constant, since any strict increase would make the bound using the root-mean-square curvature strict on a subsequent interval. There are no jumps of positive swept volume. For clarity, the rigidity argument of HI §8, step 2, used in BC §2, applies with the following changes. All growth terms in the weak Geroch inequality vanish, now with $R_g+6$ replacing $R_g$. The leaves at almost all times are umbilic and have constant mean curvature, and $R_g=-6$ on them. One-sided $C^1$ limits and the weak mean curvature equation give constant mean curvature at every positive time on both one-sided limits. In fact the constant at regular times is $2\sqrt{f_a(s)}/s$, continuous and positive for $t>0$. Passing the first variation identity to these limits gives the same constant. Elliptic regularity and the smooth continuation argument of HI §8 therefore give a smooth flow for $t>0$. A jump would also contradict the continuity of $W=W_a$.

In orthogonal flow coordinates the induced metric now evolves by $\partial_t g_{\Sigma_t}=g_{\Sigma_t}$. Consequently $g=f_a(s)^{-1}ds^2+s^2\gamma_0$ for a fixed metric $\gamma_0$ of area $4\pi$. Its scalar curvature is $(2K_{\gamma_0}-2f_a-2sf_a')/s^2$. Equality to $-6$ gives $K_{\gamma_0}=1$, hence the round sphere. Taking metric completions at the horizon proves rigidity.

## 5. The entire open ray at fixed end parameter

Fix $\mu>\mu_a$ and write $P(s)=s(1+s^2)/2$. For a smooth nondecreasing function $q$ equal to $\mu_a$ near $a$ and to $\mu$ near infinity, with $q(s)<P(s)$ for $s>a$, use

$$
g_q=\frac{ds^2}{1+s^2-2q(s)/s}+s^2\gamma .
$$

The preceding scalar formula gives $R_{g_q}+6=4q'(s)/s^2$. The interior coordinate spheres are strictly mean convex, and the metric agrees with $g_a$ at the horizon. Its volume-renormalised mass is four times the relative volume, since the end has order three.

Moving the transition from $\mu_a$ to $\mu$ out to $[L,2L]$ gives $m_{VR}(g_q)\to4V_a$. Indeed the excess volume integrand on $s\ge L$ is bounded by $C(\mu-\mu_a)/s^2$ for large $L$. In the opposite direction fix $a<c<d<P^{-1}(\mu)$. One can take $q=P-\delta$ on $[c,d]$ for arbitrarily small $\delta>0$. To see this use a smooth increasing step to interpolate from $\mu_a$ to $P-\delta$ inside $(a,c)$ where $P-\delta>\mu_a$. Hold the latter profile through $d$ and flatten it just afterwards by reducing its derivative smoothly from $P'$ to zero before $P$ reaches $\mu$. This leaves a constant strictly below $\mu$. Raise it to $\mu$ by another increasing step beyond $P^{-1}(\mu)$. The metric's volume on $[c,d]$ grows as a positive constant times $\delta^{-1/2}$ because the radial denominator there is $2\delta/s$. Everywhere else the volume density is at least the model density.

Convex interpolation between two such profiles, one on each side of a desired mass, preserves all the hypotheses. The profiles agree near both endpoints and the volume varies continuously on the remaining compact interval. This proves attainment of every intermediate value. Equality at the lower endpoint is impossible for this prescribed end, by rigidity. Indeed the model parameter is intrinsic even locally on a Schwarzschild–anti-de Sitter end. The repeated Ricci eigenvalue is $-2+\mu/s^3$, the simple eigenvalue is $-2-2\mu/s^3$, and the level spheres of the repeated eigenvalue have intrinsic curvature $1/s^2$. These determine $\mu$.

## 6. A higher-dimensional version with a smooth foliation

There is a direct variant in every dimension $n=m+1\ge3$ when one assumes a smooth foliation adapted to the end chart. Use

$$
g=u^2 ds^2+s^2\gamma_s,\qquad
dA_{\gamma_s}=dA_\gamma,\qquad s>a,
$$

with $\gamma$ the round unit metric on $S^m$, $u>0$ allowed to depend on angle, a smooth minimal starting boundary with $u^{-1}\to0$ uniformly at $a$, and the same end estimates in $r=\operatorname{arsinh}s$ with $\tau>m/2$. Assume $R_g+nm$ integrable. Write $E$ for the normalised spherical integral. Impose only the leafwise bounds

$$
E R_g\ge-nm,\qquad E R_{\gamma_s}\le m(m-1).
$$

The second is automatic when $m=2$. With the coefficient $4$ in the mass definition replaced by $2m$, the mass is at least that of the model with $\gamma_s=\gamma$ and $u=f^{-1/2}$, where

$$
f=1+s^2-a^{m-1}(1+a^2)s^{1-m}.
$$

Equality forces the model. In fact the volume of every shell dominates that of the model shell with the same two area radii, and the mass difference dominates $2m$ times the excess volume of any such shell.

To prove this let $J(s)=s^{m-1}(1+s^2-Eu^{-2})/2$. The slices have mean curvature $m/(su)$ and trace-free second fundamental form of squared norm $|\partial_s\gamma_s|_{\gamma_s}^2/(4u^2)$. The Gauss and mean curvature variation equations give

$$
R_g=s^{-2}R_{\gamma_s}-\frac{m(m-1)}{s^2u^2}
+\frac{2m u_s}{s u^3}-\frac{|\partial_s\gamma_s|_{\gamma_s}^2}{4u^2}
-\frac{2\Delta_{\gamma_s}u}{s^2u}.
$$

After integration by parts this yields

$$
J'=\frac{s^m}{2m}\left[
E(R_g+nm)+\frac{m(m-1)-E R_{\gamma_s}}{s^2}
+E\left(\frac{|\partial_s\gamma_s|_{\gamma_s}^2}{4u^2}
+\frac{2|\nabla_{\gamma_s}\log u|^2}{s^2}\right)\right]\ge0.
$$

Hence $Eu^{-2}\le f$ by the initial value of $J$. Jensen gives $Eu\ge(Eu^{-2})^{-1/2}\ge f^{-1/2}$, proving shell comparison.

Finally put $A=(1+s^2)u^2-1$, $T=\operatorname{tr}_\gamma(\gamma_s-\gamma)$. The integrand in the flux is
$m\coth(r)A-\coth(r)T-\partial_r T$
by the warped product connection. The determinant constraint and the end estimates give $T,\partial_rT=O(e^{-2\tau r})$ by expanding the logarithm of the determinant and differentiating. Thus their integrated contribution tends to zero. Since $EA\ge(1+s^2)/f-1\ge0$, the limiting lower bound for the flux is zero. The model flux vanishes by its order $m+1$. The mass limits exist by the linearisation in §3 with $2\operatorname{tr}_b k$ replaced by $m\operatorname{tr}_b k$. This proves the advertised estimate. Equality forces equality on every shell, hence angularly constant $u=f^{-1/2}$ and constant $J$. The formula for $J'$ then forces $\partial_s\gamma_s=0$ and the end fixes $\gamma_s=\gamma$.

