# A growing neighborhood of uniform flows for Leray's flux problem

Let $\Omega$ be a smooth connected bounded domain in $\mathbb R^3$, with any finite number of boundary components. Prescribe $a\in H^{1/2}(\partial\Omega)^3$ with $\int_{\partial\Omega}a\cdot n=0$. Adding a constant to $a$ preserves the flux through **each** component, by the divergence theorem on the region it encloses.

**Theorem 1.** There exist $T_0\ge1$ and $c,C>0$ depending only on $\Omega$ with the following property. Let $e$ be any unit vector, $T\ge T_0$ and $f\in H^{-1}(\Omega)^3$. If

$$
 K=\|a\|_{H^{1/2}(\partial\Omega)}+T^{-1/2}\|f\|_{H^{-1}(\Omega)}
 \le c T^{1/4},
 \tag{1}
$$

then there is a weak solution of

$$
 -\Delta u+(u\cdot\nabla)u+\nabla p=f,\qquad
 \operatorname{div}u=0,\qquad u|_{\partial\Omega}=Te+a
$$

satisfying

$$
 \|u-Te\|_2+T^{-1/2}\|\nabla u\|_2\le C K .
 \tag{2}
$$

Thus for every fixed compatible trace and force, all sufficiently large constant shifts work in every direction. Arbitrarily large component fluxes with zero sum are allowed. For example, on each component take $a$ to be the unit normal times the prescribed flux divided by area, then add any trace with zero flux on each component.

This gives a sufficient condition for the [ProofAtlas problem at rank 314](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). The shift changes the boundary values. We do not prove existence for arbitrary unshifted data or claim uniqueness. See [Korobkov, Pileckas and Russo](https://annals.math.princeton.edu/2015/181-2/p07) for the planar and axisymmetric results and [On the existence of steady-state solutions to the Navier–Stokes system for large fluxes](https://www.numdam.org/item/ASNSP_2008_5_7_1_171_0/) for existence near harmonic gradients with possible exceptions. Here the trace radius grows with the speed, without exceptional large speeds.

For the standard divergence right inverse and the Dirichlet Stokes estimates used below see [Galdi, *An Introduction to the Mathematical Theory of the Navier–Stokes Equations*, second edition, Chapters III–IV](https://link.springer.com/book/10.1007/978-0-387-09620-9).

## 1. A directional multiplier with zero trace

Let $V$ consist of solenoidal fields in $H_0^1(\Omega)^3$. For $w\in V$ put $X=\|\nabla w\|_2$, $Y=\|w\|_2$. Constants below can depend on the domain. Set $\ell(x)=e\cdot x$ and solve

$$
 \Delta h=e\cdot w,\qquad \partial_n h=0,\qquad \int_\Omega h=0.
$$

Compatibility follows by integrating $\operatorname{div}(\ell w)$. By Neumann regularity $\psi=\nabla h$ satisfies $\|\psi\|_{H^1}\le CY$. Hence $\ell w-\psi$ is solenoidal with zero normal trace, and

$$
 \int_\Omega \partial_e w\cdot\psi
 =-\int_\Omega w\cdot\nabla\partial_e h=0.
$$

We correct the tangential trace on the scale $\delta=T^{-1}$, taken smaller than the tubular radius. Choose a smooth cutoff $\chi$ of distance to the boundary equal to one on the boundary, zero beyond distance $\delta$, with $|\nabla\chi|\le C/\delta$. Denote the collar of width $\delta$ by $D$ and set $g=\operatorname{div}(\chi\psi)$. Then

$$
 \int_\Omega g=0,\qquad \|\chi\psi\|_2\le C\sqrt\delta\,Y,\qquad \|g\|_2\le CY.
 \tag{3}
$$

The second bound uses the uniform $L^2$ trace bound on parallel surfaces for $H^1$ functions. For the third, only the normal component enters $\nabla\chi\cdot\psi$. Its $L^2$ norm on the collar is at most $C\delta\|\psi\|_{H^1}$ by integrating from the zero trace along normal segments.

Take $b\in H_0^1(\Omega)^3$ with $\operatorname{div}b=g$ and $\int\nabla b: \nabla v=0$ for every $v\in V$. A bounded right inverse of divergence followed by orthogonal projection off $V$ in the gradient norm gives $\|\nabla b\|_2\le CY$. We also have

$$
 \|b\|_2\le C\sqrt\delta\,Y .
 \tag{4}
$$

Indeed, for $F\in L^2$ solve $-\Delta v+\nabla\pi=F$, $v\in V$, with the Dirichlet Stokes regularity bound $\|\nabla\pi\|_2\le C\|F\|_2$. Then $\int F\cdot b=-\int\pi g=\int\nabla\pi\cdot\chi\psi$ by the zero normal trace. Apply (3).

The corrected test field is

$$
 \phi=\ell w-\psi+\chi\psi-b\in V.
$$

Estimates (3) and (4), Sobolev embedding and Poincaré give

$$
 \|\phi\|_2\le CY,\qquad
 \|\nabla\phi\|_2\le C(X+\sqrt T\,Y),\qquad
 \|\phi\|_3\le C\sqrt{XY}.
 \tag{5}
$$

For the last bound interpolate $w$ between $L^2$ and $L^6$ and use $\|\psi\|_6+\|b\|_6\le CY$. The drift satisfies

$$
 \left|T\int\partial_e w\cdot\phi+\frac T2Y^2\right|\le C\sqrt T\,XY .
 \tag{6}
$$

In fact $\int\partial_e w\cdot(\ell w)=-Y^2/2$, the gradient pairing vanishes and the correction has $L^2$ norm $O(T^{-1/2}Y)$.

## 2. Transport estimates

Write $B(v,z,h)=\int_\Omega(v\cdot\nabla)z\cdot h$. The important estimate for the multiplier is

$$
 |B(w,w,\phi)|\le C\left(X^{3/2}Y^{3/2}+T^{-1/2}X^2Y\right).
 \tag{7}
$$

Indeed, integration by parts yields
$B(w,w,\ell w)=-\tfrac12\int (e\cdot w)|w|^2$.
This is bounded by $C\|w\|_3^3\le C X^{3/2}Y^{3/2}$. In the terms with $\psi$ and $b$ move the derivative to the test field. Their sum in absolute values is bounded by $CY\|w\|_4^2\le CX^{3/2}Y^{3/2}$. For $\chi\psi$ retain the derivative on $w$. The zero trace gives $\|w\|_{L^2(D)}\le C\delta X$, so

$$
 |B(w,w,\chi\psi)|\le \|w\|_{L^3(D)} X\|\psi\|_6
 \le C\sqrt\delta\,X^2Y .
$$

This proves (7). The estimates hold for $H^1$ fields by continuity.

Choose a solenoidal $H^1$ lift $A$ of $a$ with $\|A\|_{H^1}\le C K$. Indeed start from any bounded trace extension and remove its divergence by a zero-trace right inverse. The only compatibility used is zero total flux. If $v=w$ or $v=\phi$, then $\|v\|_3\le C\sqrt{XY}$ and Hölder gives

$$
 |B(w+A,w+A,v)-B(w,w,v)|
 \le CK(X+K)\sqrt{XY}.
 \tag{8}
$$

Here the three factors in each mixed product use $L^6,L^2,L^3$ respectively.

## 3. A bound on the small branch

With $0\le\lambda\le1$, consider the equation for $w\in V$ tested against every $v\in V$,

$$
 \int\nabla w: \nabla v+T\int\partial_e w\cdot v
 =\lambda\left(\langle f,v\rangle-\int\nabla A: \nabla v
 -T\int\partial_e A\cdot v-B(w+A,w+A,v)\right).
 \tag{9}
$$

At $\lambda=1$ it gives the desired equation with $u=Te+A+w$. Put

$$
 Z=T^{-1/2}X,\qquad W=Z+Y.
$$

We can assume $K\le T^{1/4}$. Testing (9) with $w$, using skewness of the drift and $B(w,w,w)=0$, and dividing by $T$ gives

$$
 Z^2\le C\big(KW+KT^{-1/4}W^2\big).
 \tag{10}
$$

Indeed the three linear terms on the right before division are bounded in sum by $C(\sqrt T K X+TKY)$. After division the bound (8) becomes at most
$C(KT^{-1/4}W^2+K^2T^{-3/4}W)$.

Now test (9) with $\phi$ and use (5)–(8). After division by $T$, the drift error is at most $CZY$, and the viscous term is bounded by $C(Z^2+ZY)$. The force and both linear terms involving $A$ cost at most $CKW$. The mixed products have the same bound as before, and (7) contributes at most $C(T^{-1/4}+T^{-1/2})W^3$. Therefore

$$
 Y^2\le C\left(Z^2+ZY+KW+KT^{-1/4}W^2+T^{-1/4}W^3\right).
$$

Absorb the mixed quadratic term by Young's inequality and apply (10). There is a domain constant $C_0\ge1$ such that every solution of (9) satisfies

$$
 W^2\le C_0\left(KW+KT^{-1/4}W^2+T^{-1/4}W^3\right).
 \tag{11}
$$

Take $\rho=1/(8C_0)$ and $c=\rho/(4C_0)$. For $W\le\rho T^{1/4}$ and $K\le cT^{1/4}$, (11) gives $W\le2C_0K\le\rho T^{1/4}/2$. In particular the boundary of this ball is free of solutions throughout the homotopy.

For each fixed $T$, $W$ defines an equivalent Hilbert-space topology on $V$. The left side of (9) defines an invertible operator $V\to V^*$ by coercivity. Composing its inverse with the right side at $\lambda=1$ gives a continuous compact map. Indeed bounded sequences in $V$ have strongly $L^4$ convergent subsequences, and in the nonlinear term the derivative can be put on $v$ by solenoidality and its zero trace. Leray–Schauder degree on $W<\rho T^{1/4}$ is consequently one for identity minus this map, by homotopy to the identity. This gives a solution with $W\le 2C_0K$. The lift estimate gives (2), and pressure in $L^2$ modulo constants follows by the divergence right inverse.

Only the solution inside the indicated ball is required for this argument. For viscosity $\nu>0$, divide the velocity by $\nu$ and the pressure and force by $\nu^2$ to use Theorem 1.

## 4. Preparing solvable traces across viscosities

This application alone takes as input [OpenAI, *Robust blowup in unforced 3D Navier–Stokes V*, Theorem 1.1 and Corollary 6.1](https://raw.githubusercontent.com/openai/math/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Robust-blowup-in-unforced-3D-Navier-Stokes-V-Returning-profiles-and-control-across-viscosities-December-28-2026/paper.pdf). We use the regular preparation assertion of that preprint without certifying its proof.

Let $I$ be a compact subinterval of positive viscosities. Suppose $g_\nu$ is a continuous family of $H^{1/2}$ traces with zero total flux and fixed individual component fluxes. Assume that $g_\nu=T_\nu e_\nu+a_\nu$, where the parameters vary continuously, $|e_\nu|=1$ and

$$
 T_\nu/\nu>T_0,\qquad
 \|a_\nu\|_{H^{1/2}}< c\nu (T_\nu/\nu)^{1/4}.
$$

Fix any trace $g_*$ with the same component fluxes. Then $g_\nu$ can be approximated uniformly in $H^{1/2}$ by traces

$$
 \widetilde g_\nu=g_*+\operatorname{Tr}_{\partial\Omega}U_\nu(\delta),
$$

where $U_\nu$ is the unforced whole-space evolution from **one** smooth compactly supported solenoidal datum independent of $\nu$. For every accuracy, all sufficiently small prescribed times $\delta>0$ are allowed. One may match any finite list of bounded linear observations of the trace curve exactly. Every approximating trace can be taken to have the prescribed component fluxes and admit a stationary solution with zero body force at its viscosity.

To prove this, the difference $g_\nu-g_*$ extends by a bounded linear map to a compactly supported solenoidal $H^1(\mathbb R^3)$ field. Use a trace lifting inside $\Omega$ and in each complementary region inside a large ball, with zero trace on the outer sphere. Correct the divergence separately in each region as in Section 2, possible by the zero individual fluxes. The lifts glue by matching traces. Mollification gives smooth compactly supported solenoidal approximations uniformly on the compact family.

Thus traces of continuous $H^4$ solenoidal curves are dense among continuous trace curves with zero individual fluxes. The image under the given observations is a linear subspace of a finite-dimensional space, hence closed. Choose finitely many smooth-in-space lifting curves whose observed values form a basis of that image. Adding small linear combinations corrects the observation errors exactly while keeping the approximation arbitrarily close. Change variable to $1/\nu$ and extend the resulting target to inverse viscosity zero by linear interpolation to zero. Apply the cited preparation corollary with the observations composed with restriction, change of variable and trace. The trace map is bounded, and solenoidality across every enclosed region preserves the component fluxes. Finally compactness of $I$ gives uniform room in both strict inequalities, so Theorem 1 applies to the approximating traces after scaling by viscosity.
