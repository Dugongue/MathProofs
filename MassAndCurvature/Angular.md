# Prescribing a mass aspect tensor and a volume-renormalised mass together

There are two distinct mass measurements at a spherical hyperbolic end. The energy and momentum use growing static potentials, whereas the volume-renormalised mass of Dahl, Kröncke and McCormick uses the constant weight and an interior volume term. Here one can prescribe the first measurement, including infinitely many additional angular data, while keeping the second arbitrarily close to its sharp lower bound in dimension three.

We use the round metric $\gamma$ on $S^{N}$, $N=n-1$, $n\ge3$, with sectional curvature one. Write $\langle\cdot\rangle$ for its normalized integral, $\omega=|S^N|$ and $\theta\in S^N\subset\mathbb R^n$ for the position vector. Work at background sectional curvature $-1$. We use the mass convention of [the hyperbolic comparison](Hyperbolic.md) and the end moments of [Chruściel, Galloway, Nguyen and Paetz, §2](https://www.math.miami.edu/~galloway/papers/MassAspect.pdf), normalized so a Schwarzschild–anti-de Sitter metric of parameter $\mu$ has energy $\mu$. Their deformation of the mass aspect motivates the use of a long transition in the construction below.

## Statement

Prescribe a smooth real function $M$ on $S^N$ and an arbitrary smooth trace-free symmetric tensor $B$ on it. The prescribed end, in area coordinates, is

$$
g=\frac{ds^2}{1+s^2-2q(s,\theta)s^{2-n}}+s^2\gamma_s,
\qquad
q=M+O(s^{-2}),\qquad
\gamma_s=\gamma\exp(s^{-n}\gamma^{-1}B)
\tag{1}
$$

for all sufficiently large $s$, with smooth expansions in $1/s$. In geodesic defining coordinates the prescribed order-$n$ coefficient beyond the hyperbolic model is $B+(2M/n)\gamma$. In particular the normalized energy and momentum are $\langle M\rangle$ and $\langle M\theta\rangle$.

**With a horizon.** Fix radius $a>0$, put $\mu_a=a^{n-2}(1+a^2)/2$, and denote by $m_a$ the volume-renormalised mass of the round Schwarzschild–anti-de Sitter exterior of that parameter. Suppose

$$
\begin{cases}
M>\mu_a\text{ everywhere}, & n=3,\\
\langle M\rangle-\mu_a>|\langle M\theta\rangle|, & n\ge4.
\end{cases}
\tag{2}
$$

For every real $v>m_a$ there exists a smooth exterior of scalar curvature at least $-nN$ with the prescribed end data and volume-renormalised mass **exactly** $v$. It is the round model near the connected minimal boundary of area $\omega a^N$, and every subsequent coordinate sphere is strictly mean convex. In dimension three $v>m_a$ is the exact range in the class of [the comparison theorem](Hyperbolic.md) with these end data. In higher dimensions we claim existence throughout this open ray.

In particular every energy-momentum vector $(e,P)$ with $e-\mu_a>|P|$ can coexist with every $v>m_a$ in every dimension here. In dimension three we choose a positive excess profile with the desired moments. In dimensions at least four even a **sign-changing** profile can be prescribed subject only to the displayed strict moment condition.

**Without a horizon.** Let $X$ be any closed oriented $n$-manifold. Replace $\mu_a$ in (2) by zero. Then on $X\setminus\{\mathrm{point}\}$ one can prescribe (1) and every

$$
v>2N\left(\frac{\max(0,-\sigma(X))}{nN}\right)^{n/2},
\tag{3}
$$

where $\sigma$ is the Yamabe invariant. There is no condition excluding interior minimal surfaces in this second assertion. In dimension three this again gives the exact range for the indicated data, by [McCormick's Theorem B](https://arxiv.org/abs/2612.12750) and the closed three-dimensional Yamabe formula.

## End conventions

With $s=\sinh r$ put $b=dr^2+s^2\gamma$ and $k=g-b$. The static flux for $V=\cosh r$ or $V=\sinh r\,\theta_i$ is the limit of

$$
\frac{1}{2N\omega}\int_{S_r}
\left[V(\operatorname{div}_b k-d\operatorname{tr}_b k)
-k(\nabla^b V,\cdot)+(\operatorname{tr}_b k)dV\right]\!(\partial_r)\,dA_b .
$$

We have $k_{rr}=2Ms^{-n}+O(s^{-n-2})$, no mixed term, and angular trace and radial derivative of that trace $O(s^{-2n})$. Thus the last two terms cancel to leading order, and the first gives the claimed moments by the radial divergence formula in [§6](Hyperbolic.md). For the geodesic expansion start with $y=2e^{-r}$, so $s=y^{-1}(1-y^2/4)$. The geodesic defining function $x$ solves $|d\log x|_g^2=1$ with $x/y\to1$. Substitution gives $x=y(1+My^n/n+O(y^{n+1}))$. Indeed writing $x=y e^w$ reduces the equation to a smooth noncharacteristic first-order equation for $w$ with zero initial value, by subtracting one and dividing by $y$. Its first nonzero possible derivative term is $w_y=My^{n-1}+O(y^n)$. Angular drift of the geodesic normals is $O(y^{n+1})$ per unit $y$, so reparametrising along them changes the compactified tangential metric only at order $n+2$. Multiplication by $(x/y)^2$ gives the stated tensor. By contrast, the unweighted flux in $m_{VR}$ vanishes because $k$ has order $n>N$. Hence $m_{VR}$ is $2N$ times the relative volume.

## A transition from constant to angular data

Start with any fixed constant $\mu$ satisfying (2) in place of $\mu_a$. We will leave the model of parameter $\mu$ unchanged through a large area radius $L$ and replace its tail by (1). The change in volume will be $O(L^{-1})$.

For $n\ge4$ choose a smooth strictly positive $H$ with the same constant and first moments as $M-\mu$. In general a function of prescribed mean $h>0$ and first moment $P$ with $|P|<h$ can be taken proportional to $\exp(\lambda\theta\cdot e)$ with $e=P/|P|$ when $P\ne0$. The component of its normalized barycentre along $e$ increases continuously from zero to one as $\lambda$ increases. Its derivative is the variance of $\theta\cdot e$, and the limit follows by concentration on every neighbourhood of the maximum. Use a constant when $P=0$. For $n=3$ set $H=M-\mu$.

For $n\ge4$ solve for a trace-free symmetric tensor $D$ on the sphere with

$$
\operatorname{div}_\gamma\operatorname{div}_\gamma D=2N(H-M+\mu).
$$

Indeed the double divergence of the trace-free Hessian of $z$ is $(N-1)\Delta(\Delta+N)z/N$ by commuting derivatives, with $\Delta=\operatorname{div}\nabla$. The right side is orthogonal to the kernel of this operator, consisting of constants and first spherical harmonics. Elliptic inversion gives a smooth solution. For $n=3$ set $D=0$.


Write $t=\log(s/L)$. Take $T\ge2$, and let $\chi$ be a smooth increasing step from zero to one over $1\le t\le1+T$, obtained by scaling a fixed step. Dots denote $t$ derivatives. Choose a smooth $b_0\ge0$ vanishing through $t=0$, of integral one, equal to a constant comparable to $1/T$ on $[1,1+T]$ and then decaying comparably to $T^{-1}e^{-2(t-1-T)}$, exactly exponentially from $2+T$ on. This is obtained by joining a constant plateau to two fixed smooth ends and normalizing. Put $l(t)=\int_{-\infty}^t b_0$. Choose $0<\eta<\min H$ and set

$$
\begin{aligned}
q&=\mu+\chi(M-\mu-\eta)+\eta l,\\
C&=s^{2-n}\dot\chi D+s^{-n}\chi B,\qquad
\gamma_s=\gamma\exp(\gamma^{-1}C).
\end{aligned}
$$

This gives the original metric through $L$, and the required tail since $1-l$ is eventually a constant times $s^{-2}$. The volume form of $\gamma_s$ is constant in $s$ pointwise. The function $q$ is bounded independently of $L,T$, and for $L$ large the radial denominator is positive and comparable to $s^2$ throughout the transition and beyond.

Write $u=(1+s^2-2qs^{2-n})^{-1/2}$. The scalar formula of [the hyperbolic comparison, §6](Hyperbolic.md), before angular integration, gives

$$
s^n(R_g+nN)=2N\dot q+s^{n-2}(R_{\gamma_s}-N(N-1))
-\frac{s^{n-2}}{4u^2}|\dot\gamma_s|_{\gamma_s}^2
-2s^{n-2}\frac{\Delta_{\gamma_s}u}{u}.
\tag{4}
$$

As $C$ is trace free, the linearisation of the slice scalar curvature is $\operatorname{div}\operatorname{div} C$ (the trace and Ricci terms vanish). Thus the right side is

$$
2N\big[\dot\chi(H-\eta)+\eta b_0\big]+\mathcal E.
$$

On the transition $1\le t\le1+T$ there is a constant $K$ independent of $L,T$ such that

$$
|\mathcal E|\le K\left(s^{-2}+\mathbf 1_{n\ge4}\,s^{4-n}T^{-2}\right).
$$

In detail, the linear term from $B$ costs $O(s^{-2})$. The Taylor remainder is bounded by $K s^{n-2}\|C\|_{C^2(\gamma)}^2$, and the shear by $K s^n|\dot C|^2$. Both $C$ through two angular derivatives and $\dot C$ in norm are bounded by a constant times $s^{-n}+\mathbf 1_{n\ge4}s^{2-n}/T$. The angular Laplacian ratio is $O(s^{-n})$ by differentiating the lapse with bounded angular derivatives of $q$. For $t<1$ the error is zero by radial symmetry. For $t>1+T$ only the $K s^{-2}$ error remains.

Choose $T$ large first. Even in the borderline case $n=4$ the quadratic $T^{-2}$ term is then absorbed by half of $2N\eta b_0$ on the transition. Now choose $L$ large so the $s^{-2}$ error is absorbed there and on the entire subsequent tail, using the lower bound for $b_0$ and $s^{-2}=L^{-2}e^{-2t}$. This proves the scalar bound. On the final end $R_g+nN=O(s^{-n-2})$, so it is integrable even with weight $s$. Finally the radial volume density is $s^N u$ times the fixed round area element. Its derivative with respect to bounded $q$ is $s^{N+2-n}u^3=O(s^{-2})$. Integrating proves the claimed volume error.

## Tuning the interior independently

For a horizon choose $\mu>\mu_a$ close enough that the strict conditions persist. Join the horizon model to the constant $\mu$ model using a smooth nondecreasing radial mass function $q_0$ from $\mu_a$ to $\mu$, staying below $P(s)=s^{n-2}(1+s^2)/2$ for $s>a$. Equation (4) gives the scalar bound. By moving this first step far out we get as close as desired to $m_a$. In the other direction use $q_0=P-\delta$ on a fixed positive-length subinterval of $(a,P^{-1}(\mu))$. Interpolate from $\mu_a$ with an increasing cutoff where $P-\delta>\mu_a$, reduce the derivative smoothly to zero just after the subinterval before $P$ reaches $\mu$, and take a final increasing step to $\mu$ beyond $P^{-1}(\mu)$. Volume on the subinterval tends to infinity as $\delta\downarrow0$ since the denominator of $u^2$ there is $2\delta s^{2-n}$. The rest of the radial region has volume density at least that of the horizon model.

Thus choose two profiles bracketing the desired value strictly. Make the same angular replacement beyond both at a sufficiently large $L$ to retain the strict bracketing. Convex interpolation of the interior profiles preserves admissibility and continuity of volume, giving the desired mass. The slices have mean curvature $N/(su)>0$, excluding any further closed minimal hypersurface. In dimension three equality at $m_a$ forces the round model by [the comparison theorem](Hyperbolic.md). Its energy-momentum vector has Lorentz norm $\mu_a$ in every round conformal frame by the transformation law of [Chruściel, Galloway, Nguyen and Paetz, §2](https://www.math.miami.edu/~galloway/papers/MassAspect.pdf), whereas (2) gives strictly larger norm.

For a closed $X$ punctured at one point start instead at a smooth centre, with radial $q_0=0$ near zero. Choose a small $\mu>0$ satisfying the required strict conditions in place of $\mu_a$. Raise $q_0$ to $\mu$ by a smooth step on a distant annulus and make the angular replacement still farther out. This complete reference has arbitrarily small relative volume in absolute value by the same density estimate. On an open ball in the first transition $R_g>-nN$ by (4). Insert $X$ there by [the strict scalar curvature neck construction, §§2–4](../GeometricInequalities/Volume.md). Specifically, take a closed metric of scalar curvature strictly above $-nN$ with volume approaching the power in (3). The inserted mass cost approaches $2N$ times that volume, uniformly over a compact interval of rescalings of the closed metric. Choose the reference volume and the initial closed volume small enough for a strict lower bracket, then scale the closed metric up to bracket the target from above. A fixed sufficiently small neck and continuity give (3) with the end unchanged. In dimension three McCormick's equality case would be hyperbolic space, which has zero energy-momentum, impossible here.
