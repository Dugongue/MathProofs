# The range of volume mass on each punctured manifold

The lower bounds in Stephen McCormick's [*Scalar Curvature, Volume Comparison and Renormalised Volume*](https://arxiv.org/abs/2612.12750), Theorems A and B, give the **exact lower endpoints on every fixed orientable three-dimensional topology**. Every value strictly above the endpoint occurs, even with strict scalar curvature inequality. The construction also measures the negative part of the closed Yamabe invariant using shrinking round boundaries in higher dimensions.

All manifolds here are smooth and connected. Mean curvature is the trace with respect to the outward normal. Write $X^\circ$ for a closed oriented $X^n$ with an open coordinate ball removed, retaining its boundary. Use the standard coordinate identification of the boundary in gluing.

## 1. Two exact ranges

Let $X$ be any closed oriented three-manifold. Write $v_3$ for the volume of the regular ideal hyperbolic tetrahedron of curvature $-1$ and $\|X\|$ for simplicial volume.

**Compact case.** Fix $\kappa>0$ and any smooth compact convex domain $D$ in hyperbolic three-space of curvature $-\kappa^2$ whose boundary has positive principal curvatures. On $X^\circ$ take all metrics inducing the boundary metric of $D$, with $H>0$ and $R\ge-6\kappa^2$. Put

$$
m_V=2\int_{\partial D}(H_D-H)\,dA+
4\kappa^2(\operatorname{Vol}_g X^\circ-\operatorname{Vol}D).
$$

The range of $m_V$ is the open ray above $4v_3\|X\|/\kappa$, with its endpoint added exactly when $X$ is diffeomorphic to $S^3$.

**Complete case.** On $X\setminus\{p\}$ take the asymptotically hyperbolic metrics of McCormick's Theorem B, of order $\tau>1$, with $R\ge-6$ and $R+6$ integrable. The range of the volume-renormalised mass $m_{VR}$ is the open ray above $4v_3\|X\|$, with its endpoint added exactly for $S^3$. The same range is already obtained at order $\tau>2$, where the mass is four times the renormalised volume relative to hyperbolic space.

The interiors of these rays are precisely the ranges with the scalar inequality strict everywhere. In the compact case the boundary mean curvature in a realisation of any interior value can be taken arbitrarily close in every fixed smooth norm to $H_D$. In the complete case the end can be chosen rotationally symmetric.

The lower bounds and endpoint restrictions follow directly from McCormick's theorems and their rigidity statements. The reference metrics attain the endpoints for $S^3$. In particular, zero simplicial volume alone does not ensure attainment. The rest of the proof constructs every interior value.

## 2. The closed volume cost

For $n\ge3$, $c=n(n-1)\kappa^2$, define

$$
L_c(X)=\left(\frac{\max(0,-\sigma(X))}{c}\right)^{n/2},
$$

where $\sigma$ is the supremum of Yamabe constants of conformal classes. This is the infimum of volume on $X$ subject to $R>-c$, unchanged if one uses $R\ge-c$. Indeed the Yamabe quotient and Hölder give $Y([g])\ge-\|R^-\|_{n/2}\ge-c\operatorname{Vol}(g)^{2/n}$. Conversely take unit-volume Yamabe metrics with scalar curvature tending to $\sigma$, and rescale to just above the permitted lower bound if their curvature is negative. Nonnegative constant scalar curvature permits arbitrarily small volume.

In dimension three the closed formula is

$$
L_{6\kappa^2}(X)=\kappa^{-3}v_3\|X\|.
$$

Here we use [Perelman's surgery and geometrisation formula, §8](https://arxiv.org/abs/math/0303109), the [identification of the nonpositive Perelman and Yamabe invariants by Akutagawa, Ishida and LeBrun](https://arxiv.org/abs/math/0610130), and the simplicial volume formula for hyperbolic pieces, as in [McCormick, §4](https://arxiv.org/pdf/2612.12750). The hyperbolic volume in Perelman's curvature $-1/4$ normalisation is eight times the curvature $-1$ volume. Thus in the negative case $(-\sigma/6)^{3/2}$ is the sum of curvature $-1$ volumes. The remaining spherical, handle and graph manifold contributions vanish.

## 3. A small neck preserving a strict scalar lower bound

Suppose two metrics satisfy $R>-c$ near selected interior points. They can be joined there by an ordinary connected sum keeping $R>-c$ in the modified regions, leaving the metrics unchanged outside fixed arbitrarily small balls, and with volume change relative to the two original pieces tending to zero. This holds continuously and uniformly for a compact interval of smooth metric rescalings. For a noncompact summand the change is measured only in the modified balls.

Use geodesic normal coordinates on both sides. Write $k=n-2$, fix $0<\alpha<1$, and let $d$ tend to zero. First interpolate the base metric $h$ from Euclidean on $r\le4d$ to the given metric for $r\ge5d$ using a fixed smooth cutoff at scale $d$. The estimates $h-\delta=O(r^2)$, $\partial h=O(r)$, $\partial^2h=O(1)$ are uniform, so $R_h$ is bounded even in the interpolation annulus.

Choose a smooth nondecreasing $\theta$ equal to zero on $[0,2]$ and one on $[3,\infty)$. Set

$$
P_d(r)=(k-\alpha)\int_r^\infty \theta(t/d)t^{-k+\alpha-1}\,dt.
$$

It equals $r^{-k+\alpha}$ above $3d$ and a constant $C_d=O(d^{-k+\alpha})$ below $2d$. It is Euclidean superharmonic since $r^{n-1}P_d'$ is nonincreasing. Put

$$
U=1+d^k\zeta(r)(r^{-k}+P_d(r)),\qquad \widetilde h=U^{4/k}h,
$$

with $\zeta$ a smooth cutoff equal to one below a small fixed $\rho$ and zero above $2\rho$, between zero and one. Use identical choices on both sides. With $\Delta=\operatorname{div}\nabla$ the required inequality is

$$
-\frac{4(n-1)}{k}\Delta_h U+R_h U+cU^{1+4/k}>0.
$$

Inside $4d$ this follows from flatness and superharmonicity. On $4d\le r\le\rho$,

$$
-\Delta_h U=d^k\big[\alpha(k-\alpha)r^{-n+\alpha}+O(r^{-k})\big].
$$

Indeed the normal coordinate errors on radial functions are bounded by a constant times $r^2|U''|+r|U'|$. Taking $\rho$ small gives positivity, and on $[4d,5d]$ the leading term grows like $d^{-2+\alpha}$ while $R_h U$ is bounded. Above $5d$ where the cutoff is still one, use $R_h>-c$ and $U\ge1$. On the fixed outer transition annulus $U\to1$ in $C^2$, so strictness there suffices.

In the inner flat part $U=A_d+d^k r^{-k}$ with $A_d=1+d^kC_d$. Cut at $r_*=dA_d^{-1/k}$ and identify the two round sections by an orientation-reversing orthogonal map. In $t=\log(r/r_*)$ the metric is

$$
\left[A_d r_*^{k/2}(e^{kt/2}+e^{-kt/2})\right]^{4/k}
(dt^2+g_{S^{n-1}}).
$$

It extends smoothly by reflection. On the retained pieces $r_*\sim d$, $U$ is uniformly bounded, and away from the points the metrics converge to the original ones. Dominated convergence gives the volume assertion. For a compact interval of scale factors all normal-coordinate and strictness estimates on the chosen balls are uniform, and one can use rescaled frames varying smoothly in the parameter. Cutting off a small fixed neighbourhood first also gives uniform convergence of the volume error.

## 4. Inserting a closed manifold

Use the same mass formula in dimension $n$ with $4\kappa^2$ replaced by $2(n-1)\kappa^2$. For a hyperbolic ball or a smooth strictly convex hyperbolic domain $D$ the following upper construction works in every dimension.

First create strict scalar slack on $D$ without varying its boundary metric. Put $A=4(n-1)/(n-2)$, $p=(n+2)/(n-2)$, and solve

$$
(-A\Delta_b+c(p-1))w=1,\qquad w|_{\partial D}=0
$$

in the reference metric $b$. The operator is coercive, and $w$ is smooth by elliptic regularity. For $U=1+\epsilon w$, the scalar inequality for $U^{4/(n-2)}b$ has left side $-A\Delta_b U-cU+cU^p=\epsilon+O(\epsilon^2)$. Its volume and mean curvature converge smoothly in the metric parameter to the reference data, with positive boundary mean curvature preserved.

For the complete case take $\kappa=1$ and use the full hyperbolic space, with

$$
U=1+\epsilon f,\qquad f=(\cosh r)^{-n}.
$$

Here $\Delta_b f=(n-n(n+1)\operatorname{sech}^2 r)f$ and $c(p-1)=An$. By convexity the same scalar expression is at least $\epsilon An(n+1)\operatorname{sech}^2 r\,f>0$. This metric has order $n$, integrable scalar excess and volume difference $O(\epsilon)$ since $f$ is integrable. In the volume-renormalised mass definition the flux at infinity vanishes by the $O(e^{-nr})$ decay through first derivatives against area $O(e^{(n-1)r})$. The mass is therefore $2(n-1)$ times the relative volume in this chart, also after any compact interior surgery.

In either case choose a closed metric on $X$ with $R>-c$ and volume $V$ as close to $L_c(X)$ as desired. Join it to the strictly perturbed reference by §3. The resulting manifold is $X^\circ$ or $X\setminus\{p\}$ respectively. As the neck shrinks, the new mass tends to

$$
m_{\rm ref,\epsilon}+2(n-1)\kappa^2 V,
$$

where the first term denotes the mass of the perturbed reference and tends to zero. For any target strictly above $2(n-1)\kappa^2 L_c(X)$ choose $V$ and $\epsilon$ to put this expression strictly below the target. Scale the closed metric up on a compact interval until the expression is strictly above it. Scaling up preserves $R>-c$. One sufficiently small neck works for the whole interval and the intermediate value theorem gives the target exactly. This proves §1. In higher dimensions this construction alone makes no lower-bound assertion for general fill-ins.

## 5. Recovering a smooth invariant at a small round boundary

Let the intrinsic round boundary radius be $s>0$, and $D_s$ the hyperbolic ball with this boundary. Let $W_s(X)$ denote the infimum of volume on $X^\circ$ at this prescribed boundary metric, $H>0$, $R\ge-c$. Let $M_s(X)$ denote the infimum of $m_V$ with the same data. Then

$$
L_c(X)\le W_s(X)\le L_c(X)+\operatorname{Vol}D_s.
$$

For **spin** $X$ we also have

$$
2(n-1)\kappa^2\big(L_c(X)-\operatorname{Vol}D_s\big)
\le M_s(X)\le 2(n-1)\kappa^2 L_c(X).
$$

In particular the latter limit as $s\downarrow0$ is $2(n-1)\kappa^2 L_c(X)$ with error $O(s^n)$. Both upper bounds follow by the compact insertion above.

For the first lower bound cap by a Euclidean ball of radius $s$. The sum of outward mean curvatures is positive. Here is a smoothing argument that only needs control of the negative part of scalar curvature. In signed distance coordinates write the continuous metric as $dt^2+h(t)$ with $t$ increasing from the fill-in into the cap. The jump $J=h'(0+)-h'(0-)$ satisfies $\operatorname{tr}_{h(0)}J=-2(H+(n-1)/s)<0$. Convolve $h$ in $t$ with a nonnegative smooth even mollifier of width $\delta$, patching to $h$ by a fixed cutoff away from the seam. First derivatives and tangential derivatives through order two stay bounded. Near the seam $h_\delta''=J\varphi_\delta+O(1)$ where $\varphi_\delta$ is the mollifier. The only possibly unbounded term in scalar curvature is $-\operatorname{tr}_{h_\delta}h_\delta''$, whose singular contribution is nonnegative for small $\delta$. This follows also by substituting $H_t=\frac12\operatorname{tr}_{h_\delta}h_\delta'$ in the Gaussian scalar formula. The negative parts are uniformly bounded and converge off the seam. The closed Yamabe quotient estimate of §2 gives

$$
\max(0,-\sigma(X))^{n/2}
\le \int_{X^\circ}(R_g^-)^{n/2}\,dV_g
\le c^{n/2}\operatorname{Vol}_g X^\circ .
$$

For the mass lower bound apply [Kwong, Theorem 0.2](https://arxiv.org/abs/1207.7333) to the spin fill-in. The round sphere has its unique convex hyperbolic embedding up to isometry, and in the centred embedding the time component of the weight is a positive constant. Hence $\int(H_{D_s}-H)\ge0$, giving the claim.

**Example in dimension four.** For the homotopy sphere $E$ of [OpenAI, *The exact Yamabe invariant of an exotic four-sphere*](https://github.com/openai/math/tree/main/preprints/The-exact-Yamabe-invariant-of-an-exotic-four-sphere-December-4-2026), use the manuscript's value $\sigma(E)=-8\sqrt2\,\pi$. The sphere is spin since $H^2(E;\mathbb Z/2)=0$. At $R\ge-12\kappa^2$ the limits are

$$
\lim_{s\downarrow0}W_s(E)=\frac{8\pi^2}{9\kappa^4},
\qquad
\lim_{s\downarrow0}M_s(E)=\frac{16\pi^2}{3\kappa^2}.
$$

Both limits vanish for the standard sphere. Whenever $\operatorname{Vol}D_s<8\pi^2/(9\kappa^4)$ this gives strict positive volume mass for every such fill-in on $E^\circ$, with no symmetry assumption. This specific example uses the cited written Yamabe theorem. The general range and limit formulas are independent of it.
