# Bernoulli dissipation and a weak Laplacian criterion for stationary flow

Consider a smooth real solution on $\mathbb R^3$ of

$$
 -\Delta u+(u\cdot\nabla)u+\nabla p=0,\qquad
 \operatorname{div}u=0,\qquad
 u(x)\longrightarrow0,\qquad
 E=\int_{\mathbb R^3}|\nabla u|^2<\infty .
$$

**Theorem.** Each of the following conditions implies $u=0$.

1. Along some sequence of radii tending to infinity,

$$
 \|\Delta u\|_{L^{6/5,\infty}(B_R)}
 =O\big(\sqrt{\log R}\big).
 \tag{1}
$$

2. For all sufficiently large radii,

$$
 \|\Delta u\|_{L^{6/5,\infty}(B_R)}
 =O\big(\sqrt{\log R\log\log R}\big).
 \tag{2}
$$

3. For all sufficiently large radii,

$$
 \|\Delta u\|_{L^{6/5,\infty}(\{R<|x|<2R\})}
 =O\big(\sqrt{\log\log R}\big).
 \tag{3}
$$

In particular a global weak $L^{6/5}$ bound suffices. In the hypotheses all balls are centered at zero. We use the weak norm $\sup_{\lambda>0}\lambda|\{|f|>\lambda\}|^{1/p}$ at exponent $p$. Section 4 also gives a version permitting exceptional annuli.

These are sufficient conditions for the [ProofAtlas stationary Liouville problem, rank 295](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). The unrestricted finite Dirichlet integral problem remains open in this argument. [Chae's theorem](https://doi.org/10.1007/s00220-013-1868-x) treats strong $L^{6/5}$ control of the Laplacian. For related criteria see also [Chae on head pressure](https://doi.org/10.1007/s00220-026-05555-y) and [Zhang on vorticity at exponent $15/8$](https://arxiv.org/abs/2612.41376).

The proof adapts the choice of a scale-dependent observation window used in [OpenAI, *Robust blowup in unforced 3D Navier–Stokes IV*, Corollary 1.2](https://raw.githubusercontent.com/openai/math/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Robust-blowup-in-unforced-3D-Navier-Stokes-IV-Stability-of-a-self-sustaining-cascade-December-28-2026/paper.pdf). Here the window consists of Bernoulli heights from $R^{-2/3}$ to $1$. We prove its logarithmic lower bound directly from the stationary equation. No blowup theorem is assumed.

## 1. Normalization

We use $u\in L^6$ by homogeneous Sobolev embedding and decay. For example apply the Sobolev inequality to $(|u|-a)_+$ with $a>0$, then let $a$ decrease to zero. Normalize $p$ by taking the double Riesz transform of $u_i u_j$ summed over the indices. This gives $p\in L^3$ and changes only an additive constant. Indeed the gradient of the difference is harmonic and tempered by the equation, hence polynomial. Against translates of a compact test function it tends to zero by the integrability of $\nabla u$, $u\cdot\nabla u$ and the chosen pressure, so the polynomial vanishes.

The velocity is bounded. Thus $u\cdot\nabla u\in L^2$ and the projection formula gives $\nabla p,\Delta u\in L^2$. More explicitly the pressure gradient is the order-zero gradient projection applied to $-u\cdot\nabla u$, with any harmonic ambiguity eliminated as above. Fourier multiplier estimates then give $\nabla^2 u\in L^2$ and $\nabla u\in L^6$. In particular

$$
 g=|\nabla u|^2\in L^1\cap L^3.
$$

Put $b=-p-|u|^2/2$ and $\omega=\nabla\times u$. We have $b\in L^3$ and

$$
 u\cdot\nabla b=\Delta b+|\omega|^2=-u\cdot\Delta u,\qquad
 \int|\omega|^2=E.
 \tag{4}
$$

The first identities follow by taking the scalar product of the equation with $u$ and using the pressure Poisson equation. The last is the solenoidal Dirichlet identity, also immediate in Fourier variables. The pressure tends to zero since its $L^3$ norm and the $L^2$ norm of the forcing of its Poisson equation tend to zero on unit balls escaping to infinity. Use the interior $W^{2,2}$ estimate and Sobolev embedding. Consequently $b$ tends to zero, and (4) and the strong minimum principle give $b>0$ unless $u=0$. We assume henceforth that $E>0$.

## 2. A logarithmic lower bound

We claim that

$$
 \liminf_{R\to\infty}\frac{1}{\log R}
 \int_{B_R}\frac{|\nabla b|^2}{b}\,dx\ \ge\ \frac23 E.
 \tag{5}
$$

Choose a smooth cutoff $0\le\eta_R\le1$ equal to one on $B_R$ and supported in $B_{2R}$, by dilation of a fixed cutoff. Equation (4) gives

$$
 -\int b u\cdot\nabla\eta_R
 =\int b\Delta\eta_R+\int\eta_R|\omega|^2=E+o(1).
$$

The Laplacian term is $o(1)$ by the $L^3$ tail of $b$. Let $\delta=R^{-2/3}$, $L=\log(1/\delta)$ and

$$
 F(s)=\int_\delta^1 \min(s,\lambda)\,\frac{d\lambda}{\lambda},
 \qquad s\ge0 .
$$

For $A_R=B_{2R}\setminus B_R$ and $\lambda\ge\delta$,

$$
 \frac1R\int_{A_R\cap\{b>\lambda\}} b|u|
 \le \frac{\lambda^{-3/2}}R
 \|u\|_{L^6(A_R)}\|b\|_{L^3(A_R)}^{5/2}=o(1)
$$

uniformly. Hence $-\int F(b)u\cdot\nabla\eta_R=L(E+o(1))$. By the chain rule and (4) this integral equals

$$
 \int F(b)\Delta\eta_R+\int\eta_R F'(b)|\omega|^2
 +\int_{\delta<b<1}\eta_R\frac{|\nabla b|^2}{b}.
$$

The chain rule holds for this $C^{1,1}$ function by approximation. The first term is $o(L)$ since $0\le F(b)\le Lb$. The second is $o(L)$ by dominated convergence, using $0\le F'/L\le1$ and $F'(s)/L\to0$ at every fixed $s>0$. Replacing $2R$ by the observation radius proves (5).

## 3. Recovering a gradient estimate from signed averages

For $x\ne0$ let $M_*f(x)$ denote the centered maximal average of $|f|$ over balls of radius at most $|x|/4$. We prove the pointwise bound

$$
 \frac{|\nabla b(x)|^2}{b(x)}
 \le C\left(\frac{b(x)}{|x|^2}+M_*g(x)+|u(x)|M_*(\Delta u)(x)\right).
 \tag{6}
$$

It matters here that the Laplacian of $b$ will be tested against smooth kernels before taking absolute values. Taking a maximal function of the absolute value of the whole product $u\cdot\Delta u$ would lose a cancellation.

For a smooth kernel $\psi$ supported in the unit ball with bounded $C^1$ norm, write $\psi_s(y)=s^{-3}\psi(y/s)$. For $0<s\le |x|/4$, (4) gives

$$
 |(\psi_s*\Delta b)(x)|\le C_\psi H(x),\qquad
 H=M_*g+|u|M_*(\Delta u).
 \tag{7}
$$

Indeed split the factor $u(y)$ in $u(y)\cdot\Delta u(y)$ into $u(x)$ and $u(y)-u(x)$. Integrating the latter term by parts leaves the bound

$$
 C_\psi\left(
 \operatorname{Avg}_{B_s(x)}g+
 s^{-1}\left(\operatorname{Avg}_{B_s(x)}|u(y)-u(x)|^2\,dy\right)^{1/2}
 \left(\operatorname{Avg}_{B_s(x)}g\right)^{1/2}
 \right).
$$

Here $\operatorname{Avg}$ means the average. The square root involving the velocity difference is bounded by $Cs(M_*g)^{1/2}$, using Poincaré about the ball mean and telescoping the means over successively halved balls down to $x$. This proves (7).

Choose a radial nonnegative smooth unit-mass kernel $\rho$ supported in the unit ball and strictly positive on the half ball. Then $\rho-\rho_{1/2}=\Delta\psi$ for a smooth kernel supported in the unit ball. Indeed its Newtonian potential vanishes outside the ball by radial symmetry and zero total mass. At scale $s$ we have $\rho_s-\rho_{s/2}=s^2\Delta\psi_s$. Applying (7) to $\psi$ and its first derivatives, and summing the successive differences, gives

$$
 |b(x)-(\rho_s*b)(x)|\le Cs^2H(x),\qquad
 |\nabla b(x)-\nabla(\rho_s*b)(x)|\le CsH(x).
$$

Since $|\nabla\rho_s|\le C s^{-1}\rho_{2s}$ and $b\ge0$, for $s\le |x|/8$ we obtain

$$
 |\nabla b(x)|\le C\left(b(x)/s+sH(x)\right).
$$

Take $s$ equal to the smaller of $|x|/8$ and $\sqrt{b(x)/H(x)}$, taking the first choice if $H(x)=0$. This proves (6).

The first two terms in (6) contribute $o(\log R)$ on $1<|x|<R$. For the first this follows by Hölder with $b\in L^3$ and the $L^{3/2}$ norm of $|x|^{-2}$ on that region. For the second, fix $A>1$. On $|x|>2A$ the local maximal function sees only $g_A=g\,1_{\{|x|>A\}}$. The ordinary maximal function $Mg_A$ has weak $L^1$ norm at most $C\|g_A\|_1$ and $L^3$ norm at most $C\|g\|_3$. Integrating its distribution on $B_R$ up to height $R^{-3}$, from there to one, and above one gives the bound

$$
 C+C\|g_A\|_1\log R+C\|g\|_3^3.
$$

The fixed inner region contributes a finite amount. Divide by $\log R$, then let $A$ tend to infinity. By (5) and (6) there is consequently a constant $c>0$ such that for all large $R$,

$$
 \int_{1<|x|<R}|u|M_*(\Delta u)\,dx\ \ge\ c E\log R .
 \tag{8}
$$

## 4. Summation and the endpoint

We detail the norms needed to apply (8). For a measurable field $h$ let $h^*$ be the decreasing rearrangement of its magnitude, and use
$\|h\|_{p,2}^2=\int_0^\infty (t^{1/p}h^*(t))^2\,dt/t$.
The rearrangement inequality and Cauchy–Schwarz bound the integral of a product by the product of the $L^{6,2}$ and $L^{6/5,2}$ norms. We use

$$
 \|w\|_{6,2}\le C\|\nabla w\|_2
$$

for smooth compactly supported $w$. Indeed the left side squared is comparable to $\sum_{k\in\mathbb Z}2^{2k}|\{|w|>2^k\}|^{1/3}$. Apply the ordinary Sobolev inequality to $\min((|w|-2^{k-1})_+,2^{k-1})$ and sum the disjoint gradient costs.

Let $D$ be contained in $B_R$ for $R\ge 2$, and $D'$ contain every averaging ball used in $M_*$ on $D$. Write $K=\|\Delta u\|_{L^{6/5,\infty}(D')}$. The ordinary maximal operator acting on the restriction to $D'$ is bounded on weak $L^{6/5}$ and on $L^2$. The weak bound follows also by splitting the input at half the output threshold and applying the weak $(1,1)$ inequality to the upper part. Thus

$$
 \|1_D M_*(\Delta u)\|_{6/5,2}
 \le C\left(\|\Delta u\|_2+K\sqrt{\log(2R)}\right).
 \tag{9}
$$

In fact use the rearrangement bound $C\|\Delta u\|_2 t^{-1/2}$ for $0<t<1$, and $CKt^{-5/6}$ from one to $|B_R|$.

For the velocity on a shell $D=\{a<|x|<b_1\}$, $1\le a<b_1$, put $D'=\{a/2<|x|<2b_1\}$. Multiplying by radial cutoffs and applying the preceding Sobolev bound gives

$$
 \|1_D u\|_{6,2}\le C d(D'),\qquad
 d(D')^2=\int_{D'}\left(|\nabla u|^2+|u|^2/|x|^2\right).
 \tag{10}
$$

The density is integrable by Hardy's inequality. Its use here only requires $u\in L^6$ and $\nabla u\in L^2$, since compact cutoffs at large radius converge in the homogeneous gradient norm by Hölder on the cutoff annuli.

Under (1) take $b_1=R/2$ on the given sequence, keeping $a$ fixed. By (9) and (10) the contribution of $D$ to (8) is at most $C d(D')\log R$. The inner part is bounded for fixed $a$. Divide by $\log R$ and let $a$ tend to infinity to contradict (8).

For (2) take $R_j=\exp(2^j)$ and $D_j=\{R_{j-1}<|x|<R_j\}$ for $j\ge2$. With $D'_j$ enlarged as in (10), the numbers $d_j=d(D'_j)$ are square summable by bounded overlap. Equations (9) and (10) bound the integral on $D_j$ by $C2^j\sqrt j\,d_j$. Summing up to $J$ and applying (8) at $R_J$ yields for all sufficiently large $J$

$$
 \frac{c E}{\sqrt J}\ \le\ C\sum_{j=2}^J 2^{j-J}d_j .
 \tag{11}
$$

The fixed inner contribution has been absorbed on the left. The right side is square summable in $J$ by convolution with the summable geometric sequence. The left side is not square summable. This proves (2).

For (3) the same reasoning gives a more flexible sufficient condition. Put

$$
 K_k=\|\Delta u\|_{L^{6/5,\infty}(\{2^{k-1}<|x|<2^{k+2}\})}.
$$

It suffices that for all large $j$,

$$
 \sum_{2^{j-1}\le k<2^j} (1+k) K_k^2 \ \le\ C j\,4^j .
 \tag{12}
$$

Indeed apply (9) and (10) separately on $2^k<|x|<2^{k+1}$. By Cauchy–Schwarz and (12) the total contribution of this block to (8) is at most $C2^j\sqrt j\,d_j$, now with $d_j^2$ the sum of the squared quantities in (10) for its enlarged annuli. These $d_j$ are still square summable. Taking $R=2^{2^J}$ in (8) again gives (11). Finally (3) implies (12) by covering each enlarged annulus by three consecutive annuli. This proves the theorem.
