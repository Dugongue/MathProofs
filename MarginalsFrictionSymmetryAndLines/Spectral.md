# Low friction, Hamiltonian first integrals and a dimension transition on spheres

The small-friction limit of a Langevin variance detects which observables correlate with conserved quantities. When the leading coefficient vanishes, a second question matters. Can one solve the Hamiltonian transport equation with finite velocity energy?

For the round unit sphere $S^d$ with constant potential we obtain the following classification for every nonzero smooth centered position observable $f$. Here $H_f$ is half the asymptotic variance, $z$ is the friction and $z\downarrow0$. The constants in the two-sided bounds are positive and independent of $z$. The [scaling theorem](SpectralScaling.md) sharpens the bounds in dimensions two and three to asymptotic equivalents.

| Observable | Dimension | Low-friction behavior |
| --- | --- | --- |
| Nonzero even part under the antipodal map | $d\ge2$ | $H_f(z)\sim b_f/z$ |
| Odd | $d=2$ | $H_f(z)\asymp z^{1/3}$ |
| Odd | $d=3$ | $H_f(z)\asymp z^{2/3}$ |
| Odd | $d=4$ | $H_f(z)\sim c_f z\log(1/z)$ |
| Odd | $d\ge5$ | $H_f(z)\sim c_f z$ |

In particular a positive minimizing friction exists exactly when the even part is nonzero. We give formulas for the leading coefficients where limits are asserted. A separate criterion applies to asymmetric single wells on the real line.

## 1. A projection onto first integrals

Use the complete connected oriented manifold $M$ and hypotheses of [Ye, Wang and Zhang](https://arxiv.org/abs/2611.40263). There is no boundary, the smooth potential $U$ is bounded below, $e^{-U}$ is integrable, $\mathrm{Ric}+\nabla^2 U\ge-Kg$ for some $K\ge0$ and the probability law $\bar\mu$ proportional to $e^{-U}\,d\mathrm{vol}$ has a Poincaré inequality. Let $\mu$ add standard Gaussian tangent velocities. Work in real $L^2(\mu)$, with

$$
A=\text{Hamiltonian differentiation along } \dot x=v,\quad \nabla_t v=-\nabla U,
\qquad D=\nabla_v,\qquad N=D^*D.
$$

For centered $f\in L^2(\mu)$ write $\phi_z=(zN-A)^{-1}f$ on the centered subspace and $H_f(z)=\langle f,\phi_z\rangle=z\|D\phi_z\|^2$. Exponential decay of the stationary semigroup identifies $2H_f$ with the asymptotic variance by integration of the covariance. Define

$$
V=\{h\in L^2(\mu):Dh\in L^2(\mu)\},\qquad
I=\{h\in V\mid\mu(h)=0,\ Ah=0\}.
$$

The norm in $V$ includes both terms in squares. Transport equations are distributional, tested against smooth compactly supported functions using the skew symmetry of $A$.

**Theorem 1.** There is a unique $u\in I$ such that

$$
\langle Du,Dh\rangle=\langle f,h\rangle\qquad(h\in I).
$$

Then $z\phi_z\to u$ strongly in $V$, and

$$
b_f=\lim_{z\downarrow0}zH_f(z)
=\|Du\|^2=\sup_{h\in I}\big(2\langle f,h\rangle-\|Dh\|^2\big).
\tag{1}
$$

There is a second limit, allowing $+\infty$,

$$
\lim_{z\downarrow0}\frac{H_f(z)-b_f/z}{z}
=\inf\{\|Dw\|^2:w\in V,\ -Aw=f-Nu\}.
\tag{2}
$$

A finite infimum is attained. For a position observable the measure in [the friction profile formula](Friction.md) thus has atom $b_f$ at zero. The right side of (2) equals the overdamped slope plus $\int_{(0,\infty)}t^{-1}\,d\nu_f(t)$ by monotone convergence.

### Domain details

We use the exponential estimate, generator core and energy identity in Ye, Wang and Zhang, Theorems 1–2 and their supporting lemmas. In particular for $0<z\le1$,

$$
\|\phi_z\|\le C z^{-1}\|f\|.
$$

Velocity reversal gives the same estimates and core for the adjoint. For clarity, if $h\in V$ and $Ah\in V^*$, then

$$
\|h-\mu(h)\|\le C\|(N-A)h\|_{V^*}. \tag{3}
$$

Indeed, solve $(N+A)q=g$ for centered $g\in L^2$. The centered solution has $\|q\|_V\le C\|g\|$ by decay and the energy identity. Approximation by the adjoint core converges also in $V$ by that identity. Pairing with $h$ gives (3). Approximating the constant one in the adjoint graph norm gives convergence in $V$ and shows that $(N-A)h$ annihilates constants.

We record why transport remains skew in the dual pairing on $\{h\in V:Ah\in V^*\}$. Approximate $(N-A)h$ in $V^*$ by centered $L^2$ functions $g_j$ using density, and put $h_j=(N-A)^{-1}g_j$ with zero mean. These functions are Cauchy in $V$. In fact (3) controls the $L^2$ differences, and the squared gradient difference is bounded by $\|g_i-g_j\|_{V^*}\|h_i-h_j\|_V$. Their limit is $h-\mu(h)$ by (3), and $Ah_j=Nh_j-g_j$ converges in $V^*$. Generator core approximation gives the same convergence for compact tests at each fixed $j$. Constants can themselves be approximated in the generator graph norm. This proves skew symmetry by passage to the limit.

### Proof of the limits

Set $v_z=z\phi_z$. Decay and $\|Dv_z\|^2=\langle f,v_z\rangle$ bound $v_z$ in $V$. Also $Av_z=z(Nv_z-f)\to0$ in $V^*$. Each weak limit belongs to $I$, and testing against $h\in I$ gives $\langle Dv_z,Dh\rangle=\langle f,h\rangle$. Uniqueness follows from (3) on $I$. Equality of limiting gradient norms gives strong convergence of gradients and (3) gives strong $L^2$ convergence. Completing the square proves (1).

Put $R=f-Nu$ and $\psi_z=\phi_z-u/z$. Then

$$
(zN-A)\psi_z=R,\qquad D\psi_z\perp DI,\qquad
\frac{H_f(z)-b_f/z}{z}=\|D\psi_z\|^2.
$$

If $-Aw=R$ for $w\in V$, skew symmetry gives

$$
z\|D\psi_z\|^2=\langle R,\psi_z\rangle
=\langle A\psi_z,w\rangle=z\langle D\psi_z,Dw\rangle
$$

because $\langle R,w\rangle=0$. This bounds $\|D\psi_z\|$ by every candidate norm. Conversely, along a sequence with bounded gradients, (3) bounds $\psi_z$ in $V$ since $(N-A)\psi_z=(1-z)N\psi_z+R$. A weak limit solves $-Aw=R$. Weak lower semicontinuity along a sequence approaching the lower limit gives (2), including the case with no solution.

## 2. Uniformity on compact manifolds

**Theorem 2.** On a compact base the convergence $z(zN-A)^{-1}f\to u$ is uniform in $L^2$ for centered inputs of norm at most one. In particular

$$
\lim_{z\downarrow0} z\sup_{\substack{f=f(x),\ \bar\mu(f)=0\\ \|f\|=1}}H_f(z)
=\sup_{h\in I,\ \|Dh\|\le1}\|\mathbb E_\mu[h\mid x]\|^2.
$$

The formula follows from (1) by optimizing the scalar multiple of $h$ and interchanging two suprema. The uniform limit requires compactness.

**Proof.** A bounded family in $V$ with $Ah$ bounded in $V^*$ is relatively compact in $L^2$. First, Gaussian integration by parts on each fibre bounds $\||v|h\|$ by $C\|h\|_V$ (apply it to $v_i h^2$ and absorb the cross term). Hence velocity tails are uniformly small. In a chart on bounded velocities the smooth volume density is locally comparable to Lebesgue measure. After a smooth compact cutoff the functions $w$ are bounded in $L^2_x H^1_v$ and $v\cdot\partial_x w$ is bounded in $L^2_x H^{-1}_v$. Indeed the other terms of $A$ there are vertical derivatives with bounded coefficients. Use coordinate components of $v$ and extend in a periodic box in $x$.

For each smooth compact test $\rho(v)$, the averages $\int w(x,v)\rho(v)\,dv$ are compact in $L^2_x$. For a nonzero spatial Fourier mode $\xi$ split smoothly at $|v\cdot\xi|/|\xi|=\delta$. The part in the doubled slab has size at most $C\sqrt\delta\|\widehat w(\xi,\cdot)\|_2$. Off the slab divide the test by $i v\cdot\xi$, whose cutoff quotient has $H^1_v$ norm at most $C_\delta/|\xi|$. Thus the remaining part is bounded by $C_\delta|\xi|^{-1}\|\widehat{v\cdot\partial_x w}(\xi,\cdot)\|_{H^{-1}_v}$. Summing squares first with small $\delta$ and then at high frequencies proves compactness. On a bounded velocity box, finite-dimensional projections onto smooth test functions approximate the $H^1_v$ unit ball uniformly in $L^2_v$ by Rellich compactness and density. This proves the asserted compactness by a finite chart cover.

Now take $f_j\rightharpoonup f$ in the centered unit ball and $z_j\downarrow0$. Both $v_{z_j}(f_j)$ and $u(f_j)$ satisfy those compactness bounds by Section 1. Every subsequential limit of either sequence solves the same first-integral equation for $f$. Uniqueness forces their difference to converge strongly to zero. Weak sequential compactness of the unit ball proves the operator norm claim.

## 3. A transition governed by slow velocities

Take $U$ constant on a compact base of dimension $d\ge2$. Write $r=|v|$, $\theta=v/r$ and let $X$ generate unit-speed geodesic flow on the unit tangent bundle. Then $A=rX$. The measure is normalized Liouville measure $d\lambda(x,\theta)$ times $c_d r^{d-1}e^{-r^2/2}\,dr$ with normalizing constant $c_d$. In polar coordinates the velocity energy density is

$$
|Dh|^2=|\partial_r h|^2+r^{-2}|\nabla_\theta h|^2.
$$

Suppose $f(x)$ is nonzero, smooth and centered. Put $\epsilon=z^{1/3}$ and $J_d(\epsilon)=\int_\epsilon^1 r^{d-5}\,dr$. We first prove

$$
H_f(z)\gtrsim zJ_d(\epsilon)
\quad\text{for every such } f,\qquad
H_f(z)\lesssim zJ_d(\epsilon)
\quad\text{if }-Xg=f\text{ has a smooth solution}.
\tag{4}
$$

Here and below constants may depend on $M$ and $f$. Define $\|q\|_{-1}$ by the supremum of $|\langle q,h\rangle|$ over $h\in V$ with $\|Dh\|\le1$. If $q$ has zero angular average at every $(x,r)$, spherical Poincaré and Cauchy–Schwarz give

$$
\|q\|_{-1}\le C\|rq\|_2. \tag{5}
$$

For the lower bound take $h=f(x)w(r)$ with $w$ equal to $r^{-4}$ on $[2\epsilon,1]$, smoothly cut off to zero outside $[\epsilon,2]$, nonnegative and $|w'|\le C r^{-5}$. Then

$$
\langle f,h\rangle\gtrsim J_d(\epsilon),\quad
z^2\|Dh\|^2\lesssim z^2\int_\epsilon^2 r^{d-11}\,dr\lesssim J_d(\epsilon),
\quad \|Ah\|_{-1}^2\lesssim J_d(\epsilon).
$$

The second estimate uses $z^2=\epsilon^6$, and the last uses (5) since $Ah=rw(r)\langle\theta,\nabla f\rangle$. Testing the Poisson equation gives $\langle f,h\rangle\le\|D\phi_z\|(z\|Dh\|+\|Ah\|_{-1})$, proving the lower bound.

For the upper bound let $-Xg=f$. Choose a smooth radial cutoff $\chi$ zero for $r\le\epsilon$, one for $r\ge2\epsilon$, with $|\chi|\le C$, $|\chi'|\le C/\epsilon$, and

$$
\int_0^\infty (1-\chi)r^{d-1}e^{-r^2/2}\,dr=0.
$$

Start with an ordinary cutoff and add a multiple of a fixed nonnegative nonzero bump in $1<r/\epsilon<2$. Its integral and the initial deficit are both comparable to $\epsilon^d$, so the multiple stays bounded. Put $w=\chi g/r$. Then

$$
\|Dw\|^2\lesssim J_d(\epsilon),\qquad
\|f+Aw\|_{-1}=\|(1-\chi)f\|_{-1}\lesssim\epsilon^{1+d/2}.
$$

For the latter estimate subtract the weighted velocity average of a test function on the ball of radius $2\epsilon$ in each fibre. Poincaré there costs $C\epsilon$ by dilation and uniform comparability with Lebesgue measure. The residual has $L^2$ norm $O(\epsilon^{d/2})$. Testing the equation for $\phi_z-w$ against itself yields

$$
\|D(\phi_z-w)\|\le z^{-1}\|f+Aw\|_{-1}+\|Dw\|.
$$

Since $\epsilon^{d+2}/z^2=\epsilon^{d-4}\lesssim J_d(\epsilon)$, this proves (4).

### The round sphere

On $S^d$ let $\Phi_t$ denote unit-speed geodesic flow. Its period is $2\pi$. The great-circle average of $f$ vanishes identically exactly when $f$ is odd. To see the reverse implication, choose a uniformly random two-plane $P\subset\mathbf R^{d+1}$ and a uniform point $x$ on its unit circle. For each unit vector $a$ and integer $j\ge0$, zero circle averages give

$$
0=\mathbb E\big[f(x)|\operatorname{proj}_{P^\perp}a|^{2j}\big]
=C_{d,j}\mathbb E\big[f(x)(1-(a\cdot x)^2)^j\big].
$$

Indeed, conditional on $x$, the space $P^\perp$ is a uniform $(d-1)$-plane in $x^\perp$, so $C_{d,j}>0$. Expanding successively shows orthogonality to every even power of a linear form. Polarization and polynomial density give vanishing even part.

If some circle average is nonzero, the smooth function given by these averages on the unit tangent bundle, multiplied by a nonnegative nonzero radial bump supported away from zero, belongs to $I$. Its pairing with $f$ is positive by invariance of Liouville measure under the flow. This proves the first row of the table by (1).

If $f$ is odd, lift it to the unit tangent bundle and put

$$
g=-\frac1{2\pi}\int_0^{2\pi}t\, f\circ\Phi_t\,dt.
$$

Integration by parts gives $-Xg=f$. Also $g\circ\Phi_\pi=-g$. We may take its odd part under $\theta\mapsto-\theta$ since velocity reversal anticommutes with $X$ and commutes with $\Phi_\pi$. Equation (4) gives the asserted orders. In dimension $d\ge5$, $g/r$ itself is in $V$ (cut it off near zero to see this), and solves $-A(g/r)=f$. In particular $b_f=0$ by (4). It minimizes the energy in (2), because every invariant is fixed by $(x,v)\mapsto(-x,-v)$ whereas $g/r$ changes sign and that map preserves the energy form. Indeed $Ah=0$ implies flow invariance on almost every speed shell by testing radially and integrating the weak derivative along the flow. Thus $c_f=\|D(g/r)\|^2>0$.

### The logarithmic coefficient in dimension four

Write $\Delta_\theta$ for the nonpositive angular Laplacian and $B=1-\Delta_\theta$. We prove

$$
c_f=\frac{c_4}{3}\int \big(g^2+|\nabla_\theta g|^2\big)\,d\lambda.
\tag{6}
$$

The function $Bg$ still changes sign under $\Phi_\pi$, so there is a smooth solution $X\eta=Bg$ by the same averaging primitive. It can be chosen even under velocity reversal since $Bg$ is odd. Use the preceding cutoff $\chi$ with the additional bound $|\chi''|\le C/\epsilon^2$ supplied by the same construction. Set

$$
w_1=\chi g/r,\quad w_2=z\chi\eta/r^4 .
$$

Then $\|Dw_2\|^2\lesssim z^2\int_\epsilon^\infty r^{-7}e^{-r^2/2}\,dr=O(1)$. The polar expression for $N$ gives $N(g/r)=r^{-3}Bg-g/r$ off zero. Consequently

$$
f-(zN-A)(w_1+w_2)
=(1-\chi)f-z\big(Nw_1-\chi r^{-3}Bg\big)-zNw_2.
$$

This residual has $-1$ norm $O(z)$. The first term was estimated above, and $\|Nw_2\|_{-1}\le\|Dw_2\|$. The bracket is odd in velocity, equals $-g/r$ above $2\epsilon$, vanishes below $\epsilon$ and is $O(\epsilon^{-3})$ in between. Its $-1$ norm is bounded by (5), since $r$ times the bracket has bounded $L^2$ norm in four dimensions. Thus $\|D(\phi_z-w_1-w_2)\|=O(1)$ by the energy identity. All cutoff tests here have square-integrable transport and velocity derivatives at fixed $\epsilon$, so the pairings follow from Section 1.

Finally $\|Dw_1\|^2$ equals $c_4\log(1/\epsilon)\int(g^2+|\nabla_\theta g|^2)\,d\lambda+O(1)$ by radial integration. The bounded error in gradient norm proves (6). This completes the table. For nonzero position observables $H_f$ is continuous, positive and diverges at infinity by the [friction profile formula](Friction.md). Hence the table also proves the minimizing-friction criterion.

## 4. Asymmetric single wells

Let $M=\mathbf R$ with the hypotheses of Section 1. Suppose $U$ is proper, has a nondegenerate minimum $U(0)=0$, and $U'(x)\ne0$ elsewhere. For a nonzero centered $f\in C_c^\infty(\mathbf R)$ there are exactly two alternatives.

* If $f(x)=U'(x)a(U(x))$ for some smooth compactly supported $a$ on $[0,\infty)$, then $H_f(z)\sim c z$ with $0<c<\infty$.
* Otherwise $H_f(z)\sim b_f/z$ with $b_f>0$.

Thus exactly the second class has a positive minimizing friction.

**Proof.** Write $E=U(x)+v^2/2$. If $b_f=0$, (1) gives orthogonality to every smooth compactly supported function of $E$ after centering. Changing variables first in $v$ and then on the two inverse branches $x_\pm(s)$ of $U$ shows that

$$
\int_0^E\frac{F(s)}{\sqrt{E-s}}\,ds=0\quad\text{for almost every } E>0,
\qquad
F(s)=\frac{f(x_+(s))}{|U'(x_+(s))|}
+\frac{f(x_-(s))}{|U'(x_-(s))|}.
$$

Here $x_+(s)>0>x_-(s)$ and the discarded common density is a positive multiple of $e^{-E}$. The function $F$ is locally integrable up to zero by change of variables. Integrate again against $(t-E)^{-1/2}$ on $(0,t)$. Fubini and the beta integral give $\pi\int_0^t F(s)\,ds=0$. Thus $F=0$, so $f/U'$ takes equal values on the two branches. In the smooth Morse coordinate $y=\operatorname{sgn}(x)\sqrt{U(x)}$ near zero, the smooth function $f(x(y))x'(y)$ is odd since its quotient by $2y$ is even off zero. That quotient extends smoothly and evenly, hence is smooth in $y^2$ up to zero by Taylor expansion. This gives the asserted $a$.

Conversely for such $a$ define

$$
w(x,v)=\int_0^v a(E-s^2/2)\,ds .
$$

Since $AE=0$ and $Av=-U'(x)$, we have $-Aw=f$. Both $w$ and its velocity derivative are bounded by polynomials in $|v|$ using the boundedness of $a,a'$, so $w\in V$. Skew symmetry implies $b_f=0$. Every invariant is even in $v$ because every positive energy level is one periodic orbit. More explicitly, in local coordinates of energy and flow time the weak equation says the time derivative is zero, giving constancy on almost every connected orbit by a countable chart cover. Hence the odd $w$ minimizes the energy in (2) by orthogonality. The coefficient $c=\|Dw\|^2$ is positive since $\partial_vw(x,0)=a(U(x))$ is not identically zero. This proves the dichotomy.

## Related work

The analytic input is [X. Ye, Y. Wang and Z. Zhang, *Asymptotic Variance and Quantitative Central Limit Theorem for Underdamped Langevin Dynamics on Riemannian Manifolds*](https://arxiv.org/abs/2611.40263). For optimal friction including one-dimensional examples see [M. Chak, N. Kantas, T. Lelièvre and G. A. Pavliotis](https://arxiv.org/abs/2112.06844). Kernel projections in large irreversible drift limits appear in [A. B. Duncan, T. Lelièvre and G. A. Pavliotis](https://arxiv.org/abs/1506.04934). Small-friction averaging on Hamiltonian energy graphs for the diffusivity of a particle in a periodic potential is studied by [M. Hairer and G. A. Pavliotis](https://www.hairer.org/papers/WeakCoupling.pdf). Here the velocity energy is degenerate on position functions, and the low-speed region of the full Gaussian fibre produces the dimension transition.
