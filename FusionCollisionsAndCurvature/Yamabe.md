# Scalar curvature from the acceleration of critical Tsallis entropy

## The pointwise formula

Let \(M\) be a closed smooth Riemannian manifold of dimension \(d\ge2\). Use the heat equation \(\partial_t f=\Delta_g f\), where \(\Delta_g=\operatorname{div}\nabla\). Put
\[
q=\frac{2(d-1)^2}{2d^2+1},\qquad
S_q(f)=\frac{\int_M f^q\,dV_g-1}{1-q}.
\]
For each \(p\in M\), choose a smooth \(\phi_p\) equal to \(\operatorname{dist}_g(p,\cdot)^2\) near \(p\) and strictly positive elsewhere. A smooth cutoff in a normal ball, extended by a positive constant, gives such a function. Let \(f_\varepsilon\) be the probability density proportional to \((\varepsilon^2+\phi_p)^{-2(d-1)/q}\). Write \(S_\varepsilon(t)=S_q(e^{t\Delta_g}f_\varepsilon)\).

**Theorem 1.** For every \(g\) and \(p\), the initial entropy derivatives satisfy
\[
H_g(p):=\lim_{\varepsilon\downarrow0}
\frac{S_\varepsilon''(0)}{S_\varepsilon'(0)}
=-\frac{2}{d-1}\operatorname{Scal}_g(p).
\]
The limit is independent of the extension of \(\phi_p\). In particular, negative scalar curvature at even one point supplies smooth positive initial densities whose entropy is strictly convex for a short interval of positive times at this critical order.

**Proof.** All integrals below use the metric volume. At any time set \(u=f^{q/2}\), \(\delta=2/q-1\), \(P=\nabla^2u\), \(Q=du\otimes du/u\), \(a=\Delta u\), \(b=|\nabla u|^2/u\). Write
\[
G=\int|\nabla u|^2,\quad D=\int a^2,\quad A=\int ab,\quad
B=\int b^2,\quad C=\int\operatorname{Ric}(\nabla u,\nabla u).
\]
The heat equation gives \(u_t=a+\delta b\). Differentiating and integrating by parts yields
\[
S_q'=2(1+\delta)G,\qquad S_q''=-4(1+\delta)(D+\delta A).
\]
In fact \((\int u^2)'=2(\delta-1)G\) and \(G'=-2(D+\delta A)\). Smoothness, strict positivity and compactness justify these differentiations at the initial time.

Denote trace-free parts by a subscript 0. Integrated Bochner gives \(\int |P_0|^2=(d-1)D/d-C\). The rank-one form of \(Q\) gives \(\int|Q_0|^2=(d-1)B/d\). Integrating the divergence of \(b\nabla u\) gives \(A+2\int P:Q-B=0\), hence \(\int P_0:Q_0=B/2-(d+2)A/(2d)\). Expanding a square gives
\[
A+\frac{(d-1)^2}{d(d+2)}D
=\frac{d-1}{d+2}\left(
\int\left|P_0-\frac d{d-1}Q_0\right|^2+C\right).
\]
At the specified \(q\), \(\delta=d(d+2)/(d-1)^2\). The \(D\) term cancels and, for nonconstant \(u\),
\[
\frac{S_q''}{S_q'}=
-\frac{2d}{d-1}
\frac{\int |P_0-dQ_0/(d-1)|^2+C}{G}.
\tag{1}
\]

The ratio is unchanged by constant rescaling of \(u\). Take \(u=v^{-(d-1)}\) with \(v=\varepsilon^2+\phi_p\). Direct differentiation shows
\[
P_0-\frac d{d-1}Q_0=-(d-1)v^{-d}(\nabla^2\phi_p)_0.
\]
Near \(p\) write \(r=\operatorname{dist}_g(p,\cdot)\). There \((\nabla^2r^2)_0=O(r^2)\) and \(|\nabla r^2|=2r\). In a fixed normal ball the square integral is bounded by a constant times
\(\int_0^{r_0} r^{d+3}(\varepsilon^2+r^2)^{-2d}\,dr=O(\varepsilon^{4-3d})\).
Outside the ball its contribution is bounded independently of \(\varepsilon\). Meanwhile \(G\) is comparable to \(\varepsilon^{2-3d}\), by the same radial substitution with numerator \(r^{d+1}\). Thus the square divided by \(G\) is \(O(\varepsilon^2)\).

The energy-weighted angular distribution of \(\nabla u\) tends to uniform spherical measure at \(p\). Indeed, in polar normal coordinates the radial energy factor is proportional to \(r^{d+1}(\varepsilon^2+r^2)^{-2d}\); the volume distortion tends uniformly to one as \(r\to0\), and the fraction of energy outside each fixed smaller ball tends to zero. Radial parallel transport identifies its unit gradient with the outward or inward radial direction. Continuity of Ricci and \(\int\theta_i\theta_j\,d\theta/\int d\theta=\delta_{ij}/d\) give \(C/G\to\operatorname{Scal}_g(p)/d\). Substitution in (1) proves the formula. The positive-time assertion follows by continuity of \(S_\varepsilon''\) for sufficiently small fixed \(\varepsilon\).

## Exact concavity criterion on closed surfaces

**Corollary.** On every closed connected Riemannian surface, write \(K\) for the Gaussian curvature and take \(q=2/9\). For each smooth positive nonconstant probability density \(f\), put \(S_f(t)=S_q(e^{t\Delta_g}f)\). Then
\[
\sup_f\frac{S_f''(0)}{S_f'(0)}
=-4\min_M K=-2\min_M\operatorname{Scal}_g .
\]
Consequently \(S_q\) is concave along every such heat flow if and only if \(K\ge0\) everywhere. The constant density also gives a concave trajectory, with both derivatives zero.

**Proof.** In dimension two \(\operatorname{Ric}=Kg\). Write \(u=f^{1/9}\) and \(G=\int|\nabla u|^2>0\). Subtracting the ratio in (1) from \(-4\min K\) gives
\[
\frac4G\left(\int|P_0-2Q_0|^2+
\int (K-\min K)|\nabla u|^2\right)\ge0 .
\]
Theorem 1 at a minimum point of \(K\) gives smooth positive nonconstant densities whose ratios tend to \(-4\min K\). For a fixed nonconstant density equality holds exactly when \((\nabla^2 f^{-1/9})_0=0\) everywhere and \(K=\min K\) on the support of \(\nabla f\). Indeed, writing \(v=1/u\) gives \(P_0-2Q_0=-v^{-2}(\nabla^2v)_0\); the second integral vanishes precisely under the stated curvature condition. If \(K\ge0\), apply the bound to the heat density at each time, with a constant density contributing zero second derivative. If \(\min K<0\), one of the localized initial densities has \(S_f''(0)>0\), and continuity gives an interval of strict convexity.

## A minimax formula and the exotic sphere

**Theorem 2.** On a closed connected manifold of dimension \(d\ge3\) with smooth Yamabe invariant \(Y(M)\le0\),
\[
\inf_{\operatorname{Vol}(g)=1}\ \max_{p\in M}H_g(p)
=-\frac{2}{d-1}Y(M).
\]
The infimum is attained precisely when a conformal class realizes \(Y(M)\).

**Proof.** Every unit-volume \(g\) has \(\min R_g\le0\), since a metric of strictly positive scalar curvature would give a positive Yamabe constant. The Yamabe quotient and Hölder give \(Y(M,[g])\ge\min R_g\): for a test function \(w\), its nonnegative Dirichlet term can be dropped, and \((\min R_g)\int w^2\ge(\min R_g)\|w\|_{2d/(d-2)}^2\). Conversely, the unit-volume Yamabe metric in any conformal class has constant scalar curvature equal to the class's Yamabe constant. Taking the supremum over metrics therefore recovers \(Y(M)\). Theorem 1 proves the claim including the attainment criterion.

For the specific smooth homotopy four-sphere \(E\) in OpenAI's Yamabe companion, \(q=6/11\) and \(f_\varepsilon\) is proportional to \((\varepsilon^2+\phi_p)^{-11}\). Theorem 1.1 of that companion gives
\[
\inf_{\operatorname{Vol}(g)=1}\max_p H_g(p)=\frac{16\sqrt2\,\pi}{3},
\qquad \max_p H_g(p)>\frac{16\sqrt2\,\pi}{3}\quad\text{for every such }g.
\]
In particular every metric on \(E\) has a positive acceleration probe. On the standard sphere the round metric has strictly negative acceleration at every center. This conclusion for \(E\) uses the companion's specified smooth structure. [OpenAI, Theorem 1.1, pinned manuscript](https://github.com/openai/math/blob/14ea6cac63e09eabec378c78c21b8c106640cc33/preprints/The-exact-Yamabe-invariant-of-an-exotic-four-sphere-December-4-2026/paper.pdf)

There is also a sharp integrated bound without any volume normalization. Proposition 3.1 proves \(\int (R^-)^2>128\pi^2\) on \(E\). Proposition 11.1 supplies metrics attaining that value in the limit, equal on expanding truncations to a complete Kähler–Einstein metric with \(\operatorname{Ric}=-g\), of volume \(8\pi^2\), with uniformly bounded sectional curvature on the collapsing complement. Therefore
\[
\inf_g\int_E (\max\{H_g,0\})^2\,dV_g=\frac{512\pi^2}{9},
\]
again unattained. On the indicated truncations \(H_g=8/3\) identically. [Strict bound, Proposition 3.1](https://github.com/openai/math/blob/14ea6cac63e09eabec378c78c21b8c106640cc33/preprints/The-exact-Yamabe-invariant-of-an-exotic-four-sphere-December-4-2026/build/E-curvature.tex) · [Geometric recovery, Proposition 11.1](https://github.com/openai/math/blob/14ea6cac63e09eabec378c78c21b8c106640cc33/preprints/The-exact-Yamabe-invariant-of-an-exotic-four-sphere-December-4-2026/build/E-degeneration.tex)

The calculation uses a power-law initial profile in smooth fixed-metric linear heat flow. Earlier entropy expansions for point-source heat kernels also recover scalar curvature. The critical second-derivative quotient above follows from the displayed trace-free Hessian identity and its radial equality profile. The proofs here are written arguments. [Menkovski, Portegies and Ravelonanosy, small-time heat-kernel entropy](https://arxiv.org/abs/2209.11509)
