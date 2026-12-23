# Exact low-friction coefficients in dimensions two and three

The powers $z^{1/3}$ and $z^{2/3}$ in [the sphere estimates](Spectral.md) admit genuine leading coefficients. They are the energies of solutions to a single transport–diffusion equation with Lebesgue measure in velocity. The conclusion extends to every smooth geodesic coboundary on a compact base.

## The limit equation

Let $M$ be a closed connected oriented Riemannian manifold of dimension $d=2$ or $3$, with normalized volume $dx$ and constant potential. Use fibre Lebesgue measure $dw$ on $T_x M$, and write

$$
dm=(2\pi)^{-d/2}\,dx\,dw,\qquad D=\nabla_w,\qquad A=|w|X,
$$

where $X$ generates unit-speed geodesic flow in the variables $(x,w/|w|)$. Thus $A$ is the smooth geodesic transport on the whole tangent bundle. It is skew for $m$ and preserves every radial weight.

**Theorem.** Suppose $f(x)$ is smooth, centered and nonzero, and $-Xg=f$ on the unit tangent bundle for some smooth $g$. Then

$$
(-\Delta_w-A)T=f,\qquad
T\in L^2_{\mathrm{loc}}(dm),\qquad DT\in L^2(dm)
\tag{1}
$$

has a distributional solution unique up to a constant. For the stationary Langevin half-variance $H_f$ of [the companion article](Spectral.md),

$$
\lim_{z\downarrow0} z^{-(d-1)/3}H_f(z)
=\int |DT|^2\,dm\ \in(0,\infty).
\tag{2}
$$

In particular the theorem applies to every smooth nonzero odd $f$ on the round sphere. The primitive there is given by integration over one geodesic period.

## 1. Rescaling

Set $\epsilon=z^{1/3}$ and let $\phi_z$ solve $(zN-A)\phi_z=f$ in the original Gaussian variables, with $N=-\Delta_v+v\cdot\nabla_v$. Define

$$
T_\epsilon(x,w)=\epsilon\phi_z(x,\epsilon w),\quad
dm_\epsilon=e^{-\epsilon^2|w|^2/2}dm,\quad
N_\epsilon=-\Delta_w+\epsilon^2 w\cdot D.
$$

Homogeneity of the geodesic transport, including its vertical Christoffel term, gives

$$
(N_\epsilon-A)T_\epsilon=f,\qquad
z^{-(d-1)/3}H_f(z)=\int|DT_\epsilon|^2\,dm_\epsilon .
\tag{3}
$$

By the upper estimate (4) in [the companion article](Spectral.md) the integrals are bounded for all sufficiently small $\epsilon>0$. Only this upper estimate is needed from the power bounds. The Poisson energy identity and weak skew symmetry used below are those of Section 1 there, transported by the same dilation.

## 2. Controlling means in velocity

We give the local estimate that prevents an undetermined position function from surviving the gradient bound. Let $B$ denote either the unit ball or the annulus $1<|w|<2$ in each tangent space. For $R>0$ write $B_R=RB$. Suppose $W,DW$ are locally square integrable and

$$
(-\Delta_w+\alpha^2 w\cdot D-A)W=F(x)
$$

on this region, with $0\le\alpha R\le1$. Let $b(x)$ be the unweighted fibre average of $W$ over $B_R$, and $\bar b$ its mean over $M$. The following estimate uses unweighted norms on $B_R$ including the base integral.

$$
\|W-\bar b\|_{L^2(B_R)}
\le C(R+R^{-2})\|DW\|_{L^2(B_R)} .
\tag{4}
$$

Indeed $\|W-b\|\le CR\|DW\|$ by Poincaré on the connected ball or annulus. Choose a smooth nonnegative nonzero radial function $\rho$ supported in the interior of $B$ and test the equation against

$$
q(x,w)=\rho(w/R)\langle w,\nabla u(x)\rangle,\qquad
\Delta_M u=b-\bar b,\qquad \int u\,dx=0.
$$

This test is justified by smooth approximation in $H^2(M)$, with $\|u\|_{H^2}\le C\|b-\bar b\|_{L^2(M)}$ by compact elliptic theory. The forcing pairs to zero by oddness. Parallel transport gives $Aq=\rho(w/R)\nabla^2u(w,w)$ and hence

$$
\int b\,Aq\,dm=c_\rho R^{d+2}\|b-\bar b\|_{L^2(M)}^2,\qquad c_\rho>0.
$$

The other transport term is bounded by $\|W-b\|\|Aq\|$, where $\|Aq\|\le C R^{d/2+2}\|b-\bar b\|_{L^2(M)}$. The diffusion and drift terms are bounded together by

$$
\|DW\|(\|Dq\|+2\alpha^2R\|q\|)
\le C R^{d/2}\|DW\|\|b-\bar b\|_{L^2(M)} .
$$

Dividing and converting the base norm to the norm on $B_R$ proves (4).

Normalize each $T_\epsilon$ by subtracting its mean on the unit velocity ball including the base. On every fixed ball of radius $R\ge1$, (3) bounds the unweighted gradient for sufficiently small $\epsilon$. Estimate (4) applies there, and the mean on the larger ball is controlled by restricting the estimate to the unit ball. Thus from any sequence $\epsilon\downarrow0$ one can extract a subsequence converging weakly in local $L^2$ together with its velocity gradients. The limit $T$ solves (1), and weak lower semicontinuity on increasing balls gives finite energy.

## 3. Energy at infinity and uniqueness

Choose a smooth radial cutoff $\chi$ zero on $|w|\le1$ and one on $|w|\ge2$. Set

$$
h=\chi(|w|)\frac{g(x,w/|w|)}{|w|},\qquad
F_0=(1-\chi)f,\qquad S=T-h.
$$

Then $-Ah=\chi f$ and $Dh\in L^2(dm)$ because $\int_2^\infty r^{d-5}\,dr<\infty$. We claim

$$
\int |DS|^2\,dm=\int F_0 S\,dm-\int Dh\cdot DS\,dm .
\tag{5}
$$

To justify testing on bounded velocity sets, one may multiply $S$ by a smooth compact radial function. Its transport derivative is locally in the dual of the velocity Sobolev space by (1), and transport commutes with the radial multiplier. On such a bounded set Gaussian and Lebesgue weights are equivalent, and the density ratio is radial. Thus the weak skew identity of [Section 1](Spectral.md) applies with either weight. In particular for a radial cutoff $\eta_R$ equal to one up to radius $R$, zero beyond $2R$ and with $|D\eta_R|\le C/R$, the transport term tested against $\eta_R^2 S$ vanishes.

The extra diffusion term from differentiating the cutoff is bounded by

$$
C R^{-1}\|DT\|_{L^2(R<|w|<2R)}\|S\|_{L^2(R<|w|<2R)}.
$$

In both dimensions put $a_R$ equal to the mean of $T$ on $R<|w|<2R$ and test the equation for $S$ against $\eta_R^2(S-a_R)$. The transport term still vanishes since $A\eta_R=0$ and $Aa_R=0$. Also $\int\eta_R^2 F_0\,dm=0$ by centering, so the forcing term is unchanged. The extra diffusion term now has $S-a_R$ in place of $S$. By (4) its bound is at most

$$
C\|DT\|_{L^2(R<|w|<2R)}
\left(\|DT\|_{L^2(R<|w|<2R)}+R^{d/2-2}\right),
$$

using $|h|\le C/R$ on the annulus. It tends to zero. Taking $R\to\infty$ in the test therefore gives (5).

For the difference of any two solutions of (1), use the same argument with $f=g=0$. Identity (5) forces zero velocity gradient. A function of position alone annihilated by $A$ has zero weak gradient on the connected base, so it is constant. This proves uniqueness. Also the solution for nonzero $f$ cannot have zero energy, since transport of a position function is odd in velocity.

## 4. Convergence of the entire energy

For $S_\epsilon=T_\epsilon-h$ the Gaussian identity is

$$
\int|DS_\epsilon|^2\,dm_\epsilon
=\int F_0 S_\epsilon\,dm_\epsilon-\int Dh\cdot DS_\epsilon\,dm_\epsilon.
$$

All terms are finite at fixed $\epsilon$. The subtracted normalization constants cause no change because $F_0$ integrates to zero. Along a weakly converging subsequence from Section 2, the first term on the right converges by local weak convergence and compact velocity support. The second converges first on every bounded velocity ball and then globally by Cauchy–Schwarz, since $\|DS_\epsilon\|_{L^2(dm_\epsilon)}$ stays bounded and the unweighted energy tail of $h$ tends to zero. By (5) the limit of the left side is exactly $\int|DS|^2\,dm$. Adding back the cross term and the energy of $h$ gives convergence of the energies in (3) to $\int|DT|^2\,dm$. Uniqueness up to constants makes this limit independent of subsequence, proving (2).
