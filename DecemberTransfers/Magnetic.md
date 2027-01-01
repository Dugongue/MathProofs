# Magnetic fields at a returning singularity

We give a transfer theorem from a returning Navier–Stokes profile to the three-dimensional viscous resistive Hall-MHD system. The magnetic field can have arbitrarily small supremum, arbitrarily large energy, and a nonzero projected Lorentz force and, for nonzero Hall coefficient, a nonzero Hall term at launch. The field extends continuously through the limiting time in the sense of a terminal trace, even at the velocity singularity.

The external input for the application is the profile existence claim in [OpenAI, *Robust blowup in unforced 3D Navier–Stokes V*, equation (1.6), Theorem 1.5 and equation (9.5)](https://raw.githubusercontent.com/openai/math/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Robust-blowup-in-unforced-3D-Navier-Stokes-V-Returning-profiles-and-control-across-viscosities-December-28-2026/paper.pdf). We take that preprint as an input without certifying its construction. The transfer below only needs the profile specified in Section 1. It adapts the return argument of Section 7 of that work. No spectral stability assumption on either field is needed.

## 1. Statement

On $\mathbb R^3$ consider the unforced equations with viscosity $\nu>0$, resistivity $\eta>0$ and Hall coefficient $d\in\mathbb R$,

$$
\begin{aligned}
 u_t-\nu\Delta u&=-\mathbb P\operatorname{div}(u\otimes u-B\otimes B),\\
 B_t-\eta\Delta B&=\nabla\times(u\times B)
 -d\nabla\times((\nabla\times B)\times B),\\
 \operatorname{div}u&=\operatorname{div}B=0 .
\end{aligned}
$$

Here $\mathbb P$ is the solenoidal projection. Taking $d=0$ gives standard MHD. Write $R\cdot f(x)=Rf(R^{-1}x)$ for a proper rotation. Our input is a nonzero ancient mild solution $v$ of viscosity-one Navier–Stokes on negative times, continuous into $L^4$, with

$$
 W(s,x)=e^{-s}v(-e^{-2s}/2,e^{-s}x),\qquad
 W(s+D)=R\cdot W(s),\qquad D>0,
$$

and $|v(t,x)|\le C/(\sqrt{-t}+|x|)$. For the cited construction the spatial bound is (9.5). It also follows from the bound in Proposition 7.2 there by iterating the return identity towards time zero.

**Transfer theorem.** Given this input, for every choice of the coefficients above, $\epsilon>0$ and $K>0$, there are smooth compactly supported solenoidal data whose classical evolution has first singular time $T=1/(2\nu)$ and a singularity at the origin. For some $\beta\in(0,1)$ it satisfies

$$
 \sup_{t<T}\|B(t)\|_\infty<\epsilon,\qquad
 B\in C^{\beta/2,\beta}([0,T]\times\mathbb R^3),\qquad B(T,0)=0.
$$

Here the value at $T$ denotes the continuous extension only. Both $\|B(0)\|_2$ and $\|u(0)\|_2$ can exceed $K$. At launch $\nabla\times((\nabla\times B)\times B)$ and $\mathbb P\operatorname{div}(B\otimes B)$ are both nonzero. The rescaled velocity converges uniformly to the given motion,

$$
 \left\|\nu^{-1}e^{-s}u\left((1-e^{-2s})/(2\nu),e^{-s}\,\cdot\right)-W(s)\right\|_\infty
 =O(e^{-\beta s}).
$$

Thus the result concerns the full equations with active magnetic terms. The velocity singularity comes from the hydrodynamic profile. There is no claim that the magnetic coupling causes it.

This applies to the global regularity questions for standard MHD and Hall-MHD in the [ProofAtlas Top 500](https://www.proofatlas.ai/open-problems/) at ranks 74 and 259 in the December 23 edition, subject to the stated preprint input. The literal universal questions already allow $B=0$, an invariant subspace giving an immediate reduction to Navier–Stokes. The standard MHD reduction is also recorded by [BlowupZoo](https://lean-dojo.github.io/BlowupZoo/zoo/consequence-mhd-boussinesq-embedding.html). Our contribution is the transfer with nonzero coupling.

## 2. One period and two norms

It suffices to work with $\nu=1$, $\kappa=\eta/\nu$ in place of $\eta$, and the same $d$. Indeed multiplying both normalized fields by $\nu$ and replacing time by $\nu t$ restores the original problem. Set

$$
 r=e^{-D},\qquad b=(1-r^2)/2,\qquad t_j=(1-r^{2j})/2,\qquad
 V(t)=v(t-1/2),\quad 0\le t\le b .
$$

On the $j$th interval take the pair
$(r^j u(t_j+r^{2j}t,r^j\,\cdot),B(t_j+r^{2j}t,r^j\,\cdot))$
and undo $R^j$. Denote it by $(V+w,H)$. The magnetic amplitude has **no** scaling factor. In these variables the coefficient of the Lorentz term is $\lambda_j=r^{2j}$, whereas both terms of the induction equation retain their coefficients. The next initial perturbation is obtained from the endpoint by the map

$$
 \mathcal D(w,H)=R^{-1}\cdot\big(rw(r\,\cdot),H(r\,\cdot)\big),
$$

since the background returns exactly.

Fix $0<\alpha<1/2$. All Hölder seminorms are global spatial seminorms. Let $X$ be the real Banach space of solenoidal pairs with norm

$$
 p(w,H)=\|w\|_{C_b^{1,\alpha}}+|H(0)|+[H]_\alpha+\|\nabla H\|_{C_b^\alpha}.
$$

Only in this norm and similar expressions for spatial fields does $H(0)$ denote evaluation at the spatial origin. Write $q(w,H)=p(w,H)+\|H\|_\infty$, and $X_b$ for the space where $q$ is finite. We use the same norms with a supremum over a time interval for trajectories. In particular $p$ controls $|H(x)|/(1+|x|^\alpha)$.

On the period, $V$ and its first three spatial derivatives are bounded by $C\langle x\rangle^{-5/8}$, where $\langle x\rangle=(1+|x|^2)^{1/2}$. Indeed positive-time smoothing from an earlier slice gives uniform bounded derivatives through order eight, as in Lemma 7.1 of the cited preprint. Interpolation on unit balls with the stated inverse-distance bound gives exponents $-1+k/8$ through order $k=3$. In particular the products of $V$ with either perturbation component have $C_b^{1,\alpha}$ norm at most $Cp$, and their norms on unit balls tend to zero uniformly on the $p$ unit ball as the centers go to infinity. This follows from the ordinary product rule on balls, with differences at distance at least one controlled by the supremum.

We record heat estimates to make explicit the treatment of the second-order term. On intervals of length $a\le1$, time convolution with $\nabla e^{\kappa t\Delta}$ or $\mathbb P\operatorname{div}e^{t\Delta}$ maps bounded-in-time $C_b^{1,\alpha}$ inputs to the same space with norm $C\sqrt a$. Both spatial kernels have $L^1$ norm bounded by $Ct^{-1/2}$. For the projection term this follows by expressing the nonlocal part as the integral from $t$ to infinity of third derivatives of the heat kernel. Both time convolutions also map $C_b^{1,\alpha}$ into $C_b^{1,\alpha'}$ for $\alpha<\alpha'<1$ by interpolation of the kernel bound with the bound $Ct^{-1}$ for its derivative.

For the Hall term we need

$$
 \sup_{t\le a}\left\|\int_0^t\nabla\times e^{\kappa(t-s)\Delta}F(s)\,ds\right\|_{C_b^{1,\alpha}}
 \le C\sup_{s\le a}\|F(s)\|_{C_b^\alpha}.
 \tag{1}
$$

For the gradient use cancellation of differentiated Gaussians,
$\|\nabla^k e^{\kappa\tau\Delta}F\|_\infty\le C\tau^{(\alpha-k)/2}[F]_\alpha$
for $k=2,3$. At separation $h\le1$ integrate the $k=2$ estimate up to $\tau=h^2$ and $h$ times the $k=3$ estimate thereafter. Both bounds are $O(h^\alpha)$. The undifferentiated sup norm costs only $C\sqrt a\sup_s\|F(s)\|_\infty$. This proves (1) with no time Hölder hypothesis.

## 3. Linear return and its finite-dimensional correction

Linearizing about $(V,0)$ gives the ordinary velocity linearization and the induction equation with source $\nabla\times(V\times H)$. They are uncoupled and independent of $j$. The linear trajectories have period norm $p$ at most $Cp$ of the initial pair. Indeed free magnetic heat preserves the seminorm and the gradient bound and changes the value at the origin by at most $Ct^{\alpha/2}[H]_\alpha$. The product estimates and short-interval $C\sqrt a$ bounds then give the assertion by iteration. The same proof gives a bounded solution operator for additive terms in the integral equation on the whole period, by the Volterra series or subdivision into short intervals. For clarity, on each new interval the contributions from earlier intervals are bounded by the full-period kernel integrals times the previously obtained bounds.

Let $M$ denote the linear return including $\mathcal D$, and $A$ the corresponding free heat return. Then

$$
 M=A+K_0,\qquad K_0:X\longrightarrow X\text{ compact},\qquad
 q(K_0x)\le Cp(x).
 \tag{2}
$$

Indeed the products in the linear Duhamel terms have uniform spatial tails tending to zero on the $p$ unit ball. Their convolutions have the same property in supremum norm by the integrable kernel bounds and spatial tightness of the kernels away from time zero. These outputs are bounded in $C_b^{1,\alpha'}$ for $\alpha'>\alpha$. Local compactness, the uniform tails and interpolation give compactness even in $C_b^{1,\alpha}$.

Let $Y$ be the closure in $X$ of smooth compactly supported solenoidal pairs. It contains every solenoidal pair of bounded $C^{1,\alpha'}$ fields tending to zero at infinity. To see this, first mollify, which gives convergence in $C_b^{1,\alpha}$ and smooth fields with all derivatives vanishing at infinity. For each such field $f$ use the potential

$$
 P_f(x)=-x\times\int_0^1 t f(tx)\,dt,\qquad \nabla\times P_f=f .
$$

The potential and every fixed derivative are $o(|x|)$ at infinity by splitting the integral near zero. With a smooth cutoff $\chi$ equal to one on the unit ball and supported in the ball of radius two, $\nabla\times(\chi(x/L)P_f)$ converges to $f$ in $C_b^{1,\alpha}$ by the product rule through order two on the error. Thus $K_0X\subset Y$, $AX\subset X$, $AY\subset Y$ and $(V(0),0)\in Y$. Constant magnetic fields also belong to $Y$ by applying the cutoff to their linear potential, since the error vanishes at zero and its Hölder seminorm and gradient norm are $O(L^{-\alpha})$.

Modulo the constant magnetic subspace, powers of $A$ have norm at most $Cr^{\alpha j}$ at step $j$. In fact $A^j$ is free heat to $t_j$ followed by the indicated dilations and rotation through $R^{-j}$. Subtract its magnetic value at the origin and use contraction of heat on each seminorm. Equivalently $A^j$ differs by a finite-rank map from an operator of norm at most $Cr^{\alpha j}$. By (2) the same holds for $M^j$ with compact error. Hence the essential spectral radius of $M$ is at most $r^\alpha$. For instance, for any $\rho>r^\alpha$ take a large power with remainder norm less than $\rho^j$ and apply analytic Fredholm theory outside that disk to the compact perturbation, then spectral mapping. On complexifying and grouping conjugate eigenvalues this gives the real invariant splitting

$$
 X=S\oplus Z,\qquad \Pi:X\to Z,\qquad
 \|M_S^j\|\le C\theta^j,\qquad
 \|M_Z^{-j}\|\le C(1+j)^m
 \tag{3}
$$

for some $\theta<1$, $m<\infty$. Here $Z$ is the finite-dimensional sum of generalized eigenspaces at modulus at least one. The quotient $X/Y$ sees only $A$ and its powers decay by the same estimate modulo constants. Thus $Z\subset Y$, since the quotient annihilates every generalized eigenvector at modulus at least one. In particular there is a linear lift $L:Z\to X_b$ with smooth compactly supported solenoidal values and $\Pi L=I_Z$, by density and finite dimensionality. All its values are supported in one fixed compact set. This avoids any need for a supremum bound on the magnetic components of the spectral projection itself.

## 4. Uniform nonlinear remainder

Let $\mathcal G_j$ be the return on perturbations over period $j$. For $x\in X_b$ with $q(x)$ sufficiently small it has the form

$$
 \mathcal G_j(x)=Mx+N_j(x),\qquad
 q(N_j(x))\le C\big(p(x)q(x)+r^{2j}q(x)^2\big).
 \tag{4}
$$

The corresponding difference estimate is

$$
 q(N_j(x)-N_j(y))\le C\left[
 (q(x)+q(y))p(x-y)
 +(p(x)+p(y)+r^{2j}(q(x)+q(y)))q(x-y)\right].
 \tag{5}
$$

These bounds hold also for the nonlinear remainder along the period before applying $\mathcal D$.

Here are the details. Solve the linear Volterra equation including $V$ first. Its solution from initial $x$ has trajectory norm $p\le Cp(x)$ and $q\le Cq(x)$, since the departure from free heat is bounded in $q$ by $Cp(x)$. For the nonlinear terms, the velocity products are $w\otimes w$ and $\lambda_j H\otimes H$. The induction products are $w\times H$ and $(\nabla\times H)\times H$. The first three products use $C_b^{1,\alpha}$ and the last uses $C_b^\alpha$ with (1). In every product except the Lorentz term at least one factor is bounded in the required norm by $Cp$ alone. Consequently, after applying the linear Volterra inverse, the quadratic integral term for a trajectory $z$ is bounded in $q$ by
$C(p(z)q(z)+\lambda_j q(z)^2)$,
and bilinear expansion gives the right side of (5) for two trajectories.

In the $q$ norm this is a contraction on a sufficiently small ball about zero for small inputs, uniformly in $j$. One may use bounded space-time fields with the indicated uniform spatial norms and pointwise measurable time dependence, defining the heat integrals by their kernels. Uniform convergence preserves these conditions. The solution $z_x$ has $q(z_x)\le Cq(x)$ and is Lipschitz in $q$. Absorbing the small multiple of $p(z_x)$ in the quadratic estimate gives

$$
 p(z_x)\le C(p(x)+\lambda_j q(x)^2).
$$

Applying the same absorption to the difference gives

$$
 p(z_x-z_y)\le C p(x-y)
 + C\big(p(x)+p(y)+\lambda_j(q(x)+q(y))\big)q(x-y).
$$

Substitution into the bilinear bounds proves (4) and (5).

## 5. Bounded magnetic field at every return

Choose $0<\gamma<\alpha D$ with $e^\gamma\theta<1$. We seek an orbit with small norm

$$
 \|x\|_*=\sup_{j\ge0}e^{\gamma j}p(x_j)+\sup_{j\ge0}q(x_j).
$$

The distinction between the two terms is essential. The free magnetic return contracts spatial differences but allows a far-field supremum to persist.

For a seed perturbation $f\in X_b$ and inhomogeneities $a_j\in X_b$ with
$A_*=\sup_j e^{\gamma j}q(a_j)<\infty$,
solve $y_{j+1}=My_j+a_j$ with $y_0=f+Lz$. Set

$$
 z=-\Pi f-\sum_{k\ge0} M_Z^{-1-k}\Pi a_k,\qquad h=(I-\Pi)(f+Lz)
$$

and

$$
 y_j=M_S^j h+\sum_{0\le k<j}M_S^{j-1-k}(I-\Pi)a_k
             -\sum_{k\ge j}M_Z^{j-1-k}\Pi a_k .
$$

The formula gives the asserted initial condition and recurrence. By (3), $|z|+\sup_j e^{\gamma j}p(y_j)\le C(p(f)+A_*)$, using a fixed norm on $Z$. For the missing global supremum, the initial pair is bounded and the recurrence with $M=A+K_0$ gives

$$
 \|(y_{j+1})_H\|_\infty
 \le \|(y_j)_H\|_\infty+Cp(y_j)+q(a_j)
$$

by free heat contraction and (2). The last two terms are summable. Thus $\|y\|_*\le C(q(f)+A_*)$.

Now take $a_j=N_j(x_j)$. On a ball of radius $\delta$ in the sequence norm, (4) gives $A_*\le C\delta^2$ and (5) gives a Lipschitz bound $C\delta$ into the inhomogeneity norm since $e^\gamma r^2<1$. For small $\delta$ and sufficiently small $q(f)$ the map $x\mapsto y$ is a contraction of this ball into itself. Its fixed point has initial perturbation $f+Lz$ and is an exact orbit. Section 4 gives, throughout each period,

$$
 q(w,H)\le C\delta,\qquad p(w,H)\le C\delta e^{-\gamma j}.
 \tag{6}
$$

In particular, undoing the rescalings produces one mild trajectory on $[0,1/2)$. For $s=jD+\sigma$ with $0\le\sigma\le D$, the further dilation by $e^{-\sigma}$ and the rotation $R^j$ give the velocity estimate in the theorem with $\beta=\gamma/D$.

## 6. Smooth launch and singularity

Approximate $V(0)$ in $C_b^{1,\alpha}$ by a smooth compactly supported solenoidal $a$ as in Section 3. Start with seed $f=(a-V(0),0)$ and add to its two components an arbitrary finite number of disjoint translated small bumps outside the supports of $a$ and of the lift. Use supports mutually separated by at least one. The $q$ size of the addition is bounded by a constant times the individual size independently of the number of bumps, by considering differences at distances below and above one. The actual initial data are $(V(0),0)+f+Lz$, compactly supported and smooth, with all these bumps unchanged. Taking enough copies makes both $L^2$ norms arbitrarily large.

For the magnetic bump use a small nonzero multiple of
$\nabla\times(0,0,\chi_0(x)x_1^2x_2)$
where $\chi_0$ is smooth, compactly supported and one near $(1,1,0)$. There the unmultiplied field is $b_0=(x_1^2,-2x_1x_2,0)$ and the third component of $\nabla\times((b_0\cdot\nabla)b_0)$ equals $4x_1x_2$. Since $(\nabla\times b_0)\times b_0$ differs from $(b_0\cdot\nabla)b_0$ by a gradient, both asserted effects follow. The velocity bumps can be any nonzero compact solenoidal copies.

For completeness the mild trajectory from these data agrees with classical evolution up to every time below $1/2$. Use local Sobolev theory as in [Chae, Degond and Liu, *Well-posedness for Hall-magnetohydrodynamics*](https://arxiv.org/abs/1212.3919). On any single period the smooth solution agrees with the integral construction while it remains in the small perturbation ball, by the same contraction estimates on shortened intervals. Its continuous spatial norms and (6), taken strictly inside this ball, prevent first exit. Bounded $C^1$ norms suffice for continuation on that period. Indeed at integer order $m\ge4$ the top Hall product in the energy pairing is orthogonal to the differentiated curl of $B$. The remaining commutator is bounded by

$$
 C_m |d|\,\|\nabla B\|_\infty\|B\|_{H^m}\|\nabla B\|_{H^m}
$$

by the Leibniz rule and Sobolev product estimates. Absorb the last factor by resistivity and use the ordinary first-order product bounds for the other terms. This gives a Gronwall estimate for both Sobolev norms. The argument applies to any fixed finite number of periods, without requiring uniform physical derivative bounds up to the limiting time.

At $t_j$ the scaled velocity converges after rotation to $W(0)$, which is nonzero by the return and forward uniqueness. A fixed point where $W(0)$ is nonzero therefore gives speeds at least $c r^{-j}$ at points within $C r^j$ of the origin. This forces a singularity there and excludes continuation as a smooth solution.

## 7. Magnetic trace at the limiting time

We retain the same exponent $\beta=\gamma/D$ in the magnetic trace. In the coordinates of period $j$, subtract free heat evolution of the magnetic initial state. The residual has $C_b^1$ norm at most $C\delta e^{-\gamma j}$ by the linear Duhamel estimate in Section 3 and (4) along the period. More generally on any subinterval of length $a$ in that period its departure from free heat at the subinterval start has sup norm at most $C\delta e^{-\gamma j}\sqrt a$. This uses the $L^1$ bound on the heat gradient and (6) in the induction products, including $V\times H$.

In physical coordinates the residual for each completed or partial period thus has supremum bounded by $C\delta r^{\beta j}$ and gradient bounded by $C\delta r^{(\beta-1)j}$. The full field is free heat from time zero plus the sum of these residuals propagated by heat over the remaining time. Heat preserves both bounds. For two spatial points separated by $\ell\le1$, the sum of differences is bounded by

$$
 C\delta\sum_{j\ge0}\min\{r^{\beta j},\ell r^{(\beta-1)j}\}
 \le C'\delta\ell^\beta,
$$

by splitting at $r^j$ comparable to $\ell$. This proves the uniform spatial bound without any loss in exponent. Over a physical time increment $h$ contained in one period, free heat changes a uniformly $C^\beta$ field by at most $Ch^{\beta/2}$ in supremum norm. The residual contributes at most
$C\delta r^{\beta j}\min(1,\sqrt h/r^j)\le C\delta h^{\beta/2}$.
An increment spanning several periods has at most two partial pieces and a geometric string of complete periods. The sum of their lengths raised to $\beta/2$ is at most a constant times the total length raised to $\beta/2$. This proves the joint Hölder extension, and (6) at the spatial origin gives $B(1/2,0)=0$.

Finally choose $\delta$ small enough for the prescribed magnetic supremum after restoring $\nu$. The number of bumps remains unrestricted. This completes the transfer.
