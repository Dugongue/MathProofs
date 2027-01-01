# An inviscid limit test outside the viscous sublayer

Let $\Omega\subset\mathbb R^d$ be smooth and bounded, $d=2$ or $3$, and $\Gamma=\partial\Omega$. Write $v=v^\nu$ for any unforced no-slip Leray–Hopf solution with viscosity $\nu$. Let $u$ be the smooth Euler solution on $[0,T]$ with the same smooth initial velocity and $u\cdot n=0$. We assume the initial velocity vanishes on $\Gamma$.

We give a criterion using only a velocity correlation in a band of tangential frequencies. Both the observation region and the observed wavelengths may be separated from the viscosity scale by factors tending to infinity. A second criterion uses only tangential velocity and allows growth in its integrated half-derivative norm.

These are conditional convergence results for [ProofAtlas problem 82](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). They leave open whether all families in the question converge. For the boundary corrector method see [Kato](https://doi.org/10.1007/978-1-4612-1110-5_6), for tangential derivative criteria see [Wang](https://doi.org/10.1512/iumj.2001.50.2098), and for localization in Stokes modes in the disk see [Kelliher](https://arxiv.org/abs/math-ph/0612027). Here the frequencies are those of the scalar boundary Laplacian on a general domain. We adapt the method of choosing the observation scale and summing over a logarithmic window from [OpenAI, *Robust blowup in unforced 3D Navier–Stokes IV*, Corollary 1.2](https://raw.githubusercontent.com/openai/math/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Robust-blowup-in-unforced-3D-Navier-Stokes-IV-Stability-of-a-self-sustaining-cascade-December-28-2026/paper.pdf). Our estimates do not assume the blowup construction.

## 1. Observations and results

Use inward distance $r$ in a fixed tubular neighborhood,

$$
 x=F(y,r)=y-rn(y),\quad y\in\Gamma,\qquad
 dx=J(y,r)\,dS(y)\,dr .
$$

Write $v(F(y,r),t)=D_yF\,v^\top(y,r,t)-n(y)v^r(y,r,t)$, where $v^\top$ is a tangent vector to $\Gamma$. Define the following fields on $\Gamma$ at each distance and time,

$$
 U=Jv^\top,\qquad N=Jv^r,\qquad
 E(y,t)=u(y,t),\qquad M=E\cdot U.
$$

In particular only the component of $U$ along the Euler trace enters $M$. The divergence equation gives

$$
 \partial_r N=-\operatorname{div}_\Gamma U,\qquad N|_{r=0}=0.
 \tag{1}
$$

Let $-\Delta_\Gamma\varphi_j=k_j^2\varphi_j$ with an orthonormal real eigenbasis in $L^2(\Gamma)$. For

$$
 2\le L\le\nu^{-1/5}
$$

let $P$ project onto the band

$$
 \frac{1}{\nu L^5}\le k_j\le\frac{1}{\nu L^{1/4}}.
 \tag{2}
$$

Take $\nu$ sufficiently small that the entire observation region is in the collar. Define

$$
 \mathcal C_\nu(L)=
 \int_0^T\int_{\nu L/2}^{\nu L^2}
 |\langle PN,PM\rangle_{L^2(\Gamma)}|\,\frac{dr}{r}\,dt ,
$$

$$
 \mathcal D_\nu=\nu\int_0^T\|\nabla v\|_2^2\,dt,\qquad
 \mathcal R_\nu=\|v-u\|_{L^\infty_tL^2_x}^2+\mathcal D_\nu .
$$

**Theorem 1.** With a constant independent of the Leray–Hopf solution, $L$ and $\nu$,

$$
 \mathcal R_\nu\le C\left(L^{-1/2}
                  +\frac{\mathcal C_\nu(L)}{\log L}\right),
 \qquad
 \mathcal C_\nu(L)\le C L^2\mathcal D_\nu .
 \tag{3}
$$

Consequently the energy norm inviscid limit holds if and only if for some $L=L_\nu\to\infty$ in the stated range,

$$
 \mathcal C_\nu(L_\nu)=o(\log L_\nu).
 \tag{4}
$$

At every observation distance the test sums the signed products of the two sets of Fourier coefficients before taking absolute values. The criterion also works with the larger quantity obtained by integrating $\|PN\|_2^2+\|PM\|_2^2$ in place of the absolute pairing. For the particular choice $L=\nu^{-1/10}$ the distances range from $\nu^{9/10}/2$ to $\nu^{4/5}$, and the tangential frequencies from $\nu^{-1/2}$ to $\nu^{-39/40}$.

**Theorem 2.** For $k_j>0$ write

$$
 A_j=\left\langle U,\nabla_\Gamma\varphi_j/k_j\right\rangle,\qquad
 B_j=\langle M,\varphi_j\rangle .
$$

Let $I$ consist of indices in (2). Set

$$
 \mathcal A=\int_0^T\int_0^{\nu L^2}\sum_{j\in I} k_j|A_j|^2\,dr\,dt,
 \qquad
 \mathcal B=\int_0^T\int_0^{\nu L^2}\sum_{j\in I} k_j|B_j|^2\,dr\,dt .
$$

Then $\mathcal C_\nu(L)\le 2\sqrt{\mathcal A\mathcal B}$. Condition (4) remains equivalent to convergence with $\mathcal C_\nu$ replaced by $\mathcal A+\mathcal B$ or by $\sqrt{\mathcal A\mathcal B}$. These versions use tangential velocity alone, including the interval down to the wall.

In particular, convergence follows if

$$
 \int_0^T\int_0^{\nu^{4/5}}\|U(\cdot,r,t)\|_{H^{1/2}(\Gamma)}^2\,dr\,dt
 =o(\log(1/\nu)).
 \tag{5}
$$

A bounded left side gives $\mathcal R_\nu=O(1/\log(1/\nu))$.

## 2. Comparison at one thickness

For $h\in[\nu L,\nu L^2]$ choose the following solenoidal correction $z_h$. Take a fixed smooth function $\chi$ on the half-line, equal to one on $[0,1/2]$, vanishing near and beyond $1$, and with $\int_0^1\chi=0$. Such a function is obtained by adding a negative bump in the transition interval. Write $\chi_h(r)=\chi(r/h)$. In the coordinates above take

$$
 Jz_h^\top=\chi_h E,\qquad
 Jz_h^r=-\left(\int_0^r\chi_h(s)\,ds\right)\operatorname{div}_\Gamma E
$$

and extend by zero. This has trace $E$ since $J(y,0)=1$. Its divergence vanishes by the same formula as (1). The normal component has size $O(h)$, and

$$
 \|z_h\|_2+\|\partial_t z_h\|_2\le C\sqrt h,\qquad
 \|\nabla z_h\|_2\le C h^{-1/2}
 \tag{6}
$$

uniformly in time. The only potentially large spatial derivative comes from differentiating $\chi_h$ in the tangential component.

In space-time on the collar of width $h$ the no-slip condition yields

$$
 \int_0^T\int_{r<h}|v|^2\,dx\,dt
 \le C h^2 \mathcal D_\nu/\nu .
 \tag{7}
$$

Indeed integrate $v$ from its zero trace along normal segments and use Cauchy–Schwarz. The energy inequality bounds $\mathcal D_\nu$ and $\|v\|_{L^\infty_t L^2_x}$ uniformly. By smoothness of the coordinates, (7) also holds for $U,N,M$ with measure $dS\,dr\,dt$. Moreover,

$$
 \int_0^T\int_0^{h}\int_\Gamma
 \big(|\nabla_\Gamma U|^2+|\nabla_\Gamma N|^2+|\nabla_\Gamma M|^2\big)
 \,dS\,dr\,dt\le C\mathcal D_\nu/\nu .
 \tag{8}
$$

This follows by differentiating the coordinate expressions, using the fixed smooth coefficients and (7).

Put $D(t)=\tfrac12\|v(t)-u(t)\|_2^2$. Testing the weak equation with $u-z_h$ and using energy comparison gives, for almost every $\tau$,

$$
 D(\tau)+\nu\int_0^\tau\|\nabla v\|_2^2\,dt
 \le C\int_0^\tau D(t)\,dt
 +C\left(\sqrt h+\sqrt\nu+\sqrt{\nu/h}\right)
 +\int_0^\tau\int_\Omega (v\cdot\nabla)z_h\cdot v\,dx\,dt.
 \tag{9}
$$

To detail the comparison, subtract the tested identity from the sum of the two kinetic energies, using Euler energy conservation. The terms with $u$ in the time and transport pairings reduce to the integral of
$-((v-u)\cdot\nabla)u\cdot(v-u)$
by the Euler equation and orthogonality of $v$ and $v-u$ to gradients. Terms involving the initial and final values of $z_h$ and its time derivative are $O(\sqrt h)$ by (6). The viscosity pairing costs at most $\sqrt{\mathcal D_\nu}\sqrt\nu\,\|\nabla(u-z_h)\|_{L^2_{t,x}}$, giving the remaining errors.

The final integral in (9) differs from

$$
 \int_0^\tau\int_{h/2}^{h}\chi_h'(r)\langle N,M\rangle\,dr\,dt
 \tag{10}
$$

by at most $Ch^2/\nu$. In fact the derivative of $\chi_h$ produces, after including the Jacobian, the integrand
$\chi_h' v^r (D_yF E)\cdot D_yF v^\top$.
Replacing the metric coefficients by the reference metric and including the two factors $J$ in $NM$ changes this by $O(r|\chi_h'|\,|v|^2)$. All other derivative terms are bounded by $C|v|^2$. Apply (7).

## 3. Localization and logarithmic averaging

Write $k_-=(\nu L^5)^{-1}$ and $k_+=(\nu L^{1/4})^{-1}$. Orthogonality splits (10) into three pieces using the same low, middle or high projection in both factors. We show that only the middle piece is needed.

For the low projection $P_-$ to $k_j<k_-$, (1) gives

$$
 \|P_-N(\cdot,r,t)\|_2
 \le k_-\int_0^r\|U(\cdot,s,t)\|_2\,ds .
$$

Indeed the zero modes of $N$ vanish, and the normalized gradients in Theorem 2 are orthonormal by integration by parts. Consequently the space-time $L^2$ norm in the collar of $P_-N$ is at most $k_-h$ times that of $U$. By (7) and $|\chi_h'|\le C/h$, the low contribution is bounded by

$$
 C k_-h^2/\nu\le C/L .
$$

At frequencies above $k_+$ use (8) for both projected factors. The high contribution is at most

$$
 C/(\nu h k_+^2)\le C L^{-1/2}.
$$

Both estimates are uniform in $\tau$. Also $h^2/\nu\le\nu L^4\le L^{-1}$ and the errors in (9) are $O(L^{-1/2})$.

The comparison thus holds with the last term replaced by
$C h^{-1}\int_0^T\int_{h/2}^h|\langle PN,PM\rangle|\,dr\,dt$
and total error $CL^{-1/2}$. Average in $h$ with probability measure $dh/(h\log L)$ over $[\nu L,\nu L^2]$. For fixed $r$ the inner integral of $dh/h^2$ is over a subset of $[r,2r]$, giving the bound $C/r$. The comparison is valid after averaging by Fubini, or by first taking a countable dense family of thicknesses and using continuity in $h$. Thus

$$
 D(\tau)+\nu\int_0^\tau\|\nabla v\|_2^2\,dt
 \le C\int_0^\tau D(t)\,dt+
 C\left(L^{-1/2}+\frac{\mathcal C_\nu(L)}{\log L}\right).
$$

Gronwall and passage to the final time from below prove the first estimate in (3).

For the second, use orthogonality, the product inequality and
$\int_0^a |v(F(y,r),t)|^2\,dr/r \le a\int_0^a|\partial_r v(F(y,r),t)|^2\,dr$
from the zero trace. Taking $a=\nu L^2$ proves the bound even with the sum of squared norms in place of the pairing.

## 4. Equivalent tests using only tangential velocity

For $k_j>0$ equation (1) gives
$\langle N,\varphi_j\rangle=k_j\int_0^r A_j(s,t)\,ds$.
Cauchy–Schwarz in the frequency index, distance and time, followed by the one-dimensional Hardy inequality, yields

$$
 \begin{aligned}
 \mathcal C_\nu(L)
 &\le\left(
 \int_0^T\int_0^{\nu L^2}\sum_{j\in I}
 k_j\left|r^{-1}\int_0^r A_j(s,t)\,ds\right|^2\,dr\,dt
 \right)^{1/2}\sqrt{\mathcal B}\\
 &\le 2\sqrt{\mathcal A\mathcal B}.
 \end{aligned}
$$

The opposite control needed for equivalence follows from $k_j\le k_j^2/k_-$ in the band. In fact
$\sum k_j^2|A_j|^2\le\|\operatorname{div}_\Gamma U\|_2^2$
by integration by parts and Parseval, and $\sum k_j^2|B_j|^2=\|\nabla_\Gamma M\|_2^2$. Thus by (8),

$$
 \mathcal A+\mathcal B\le C L^5\mathcal D_\nu .
 \tag{11}
$$

If the energy norm limit holds, conservation of Euler energy and the Leray–Hopf energy inequality imply $\mathcal D_\nu\to0$, by taking regular times tending up to $T$ for each $\nu$. Choose $L_\nu\to\infty$ sufficiently slowly that $L_\nu^5\mathcal D_\nu\to0$ and $L_\nu\le\nu^{-1/5}$. This proves necessity for all versions of (4). Sufficiency follows from (3).

At each distance and time the maps from $U$ to the sequences $(A_j)$ and $(B_j)$ are bounded from $L^2$ to $\ell^2$ by orthogonality and smoothness of $E$. Their $H^1$ to weighted $\ell^2$ bounds with weights $1+k_j^2$ were just proved. Interpolation gives the $H^{1/2}$ bounds with weights $k_j$ uniformly. Choosing $L=\nu^{-1/10}$ proves (5) and the stated rate.

## 5. Why a logarithm occurs

A kinematic example shows that the logarithmic size in the pairing need not improve using only the energy bounds, solenoidality and no slip. Work on the unit disk for a unit time interval. For this example alone let the test vector $E$ be the positively oriented unit tangent on the circle. Take $L=\nu^{-1/10}$ and the integer dyadic frequencies $k=2^m$ with
$2/(\nu L^2)\le k\le 1/(\nu L)$.
For small viscosity they belong to (2), and there are order $\log L$ of them.

Fix a nonzero real $\rho\in C_c^\infty((1,2))$, write $F_1(s)+iF_2(s)=\rho(s)e^{is}$, and in the band $1<kr<2$ use

$$
 U=\big(F_1'(kr)\cos(k\theta)+F_2'(kr)\sin(k\theta)\big)E,\qquad
 N=F_1(kr)\sin(k\theta)-F_2(kr)\cos(k\theta).
$$

Use zero elsewhere. The disjoint bands define smooth fields for each $\nu$, vanishing near the wall and satisfying (1), so they give a solenoidal no-slip velocity by the inverse coordinate formulas. Each band costs $O(k^{-1})$ in squared $L^2$ norm and $O(\nu k)$ in viscous dissipation, giving uniform bounds by geometric summation. Yet

$$
 \langle N,E\cdot U\rangle
 =\pi(F_1 F_2'-F_2 F_1')(kr)=\pi\rho(kr)^2 .
$$

Each band therefore contributes the same positive constant to $\mathcal C_\nu(L)$, while the integrated squared tangential half-derivative norm is also of order $\log L$. This construction is only a sharpness test for the correlation estimate. It satisfies no asserted evolution equation and gives no counterexample to the inviscid limit.
