# Causal communication in vacuum collapse and the acceleration needed to reach null infinity

Consider a foliation by observer worldlines in a globally hyperbolic spacetime. Can every observer eventually send signals only to observers with arbitrarily nearby spatial labels? In the asymptotically flat collapse basins described in [Vacuum V](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Vacuum-gravitational-collapse-V-Stable-attractors-and-curvature-growth-in-vacuum-collapse-December-30-2026/paper.pdf), the answer is negative for **every** such choice of worldlines. There is also an exact local integral test for the accumulated acceleration needed to escape to ordinary null infinity.

The application to vacuum collapse is conditional on the cited preprint results. The proofs below are informal. The causal statement addresses one all-points interpretation of asymptotic silence relevant to [ProofAtlas problem 19](https://www.proofatlas.ai/open-problems/) and [Coley, Problem P14](https://arxiv.org/abs/1710.02105). It does not settle the dynamics near a singularity assumed in advance to be spacelike, an almost-everywhere version of BKL locality, or convergence to Mixmaster dynamics.

## 1. A common future for arbitrarily late signals

Let $M$ be a globally hyperbolic spacetime with Cauchy surface $\Sigma$. A threading here is a homeomorphism $\mathbb R\times\Sigma\to M$ whose increasing time lines are future-directed timelike curves and whose restriction at time zero identifies the given Cauchy surface. Write $\pi$ for the projection to the label in $\Sigma$ and $I^+(p)$ for the chronological future of $p$ **inside** $M$. Say that a label $x$ has causal silence if for each neighborhood $U$ of $x$ there is a point $p$ on its line such that

$$
\pi(I^+(p))\subset U.
$$

This property places no uniformity requirement on the time at which a given neighborhood suffices.

**Theorem 1.** In the asymptotically flat basins of Vacuum V, Theorems A and B and Proposition 4.5, every threading has a label $x$ with the following property. For every $p$ on the line of $x$ and every $q\in M$,

$$
I^+(p)\cap I^+(q)\ne\varnothing.
$$

Consequently causal silence cannot hold at all labels. If it holds at $x$, it fails at every other label.

**Proof.** We use the following features of the construction.

1. On the marked null emitter there are events $z_j$ to the future of $\Sigma$ with unbounded curvature scalar in absolute value, chosen so that $|R_{abcd}R^{abcd}(z_j)|\to\infty$. These events lie in the interior cylinder, away from its overlap with the exterior. Every past-directed timelike curve from such an event back to $\Sigma$ meets $\Sigma$ in a fixed compact ball. Indeed at the overlap $r=t+\tau$ with both $t$ and $\tau$ temporal and increasing to the future, so a past-directed curve cannot pass out through the overlap. The interior initial face lies in the data ball. See Vacuum V, Theorem A, §§3.1–3.3, pp. 19–21, Lemma 4.1 and the exhaustion argument in Proposition 4.5, p. 35.
2. Each $z_j$ has timelike access to every generator of ordinary future null infinity, and every $q\in M$ has timelike access to at least one generator. Here ordinary infinity ends before the last cut. See Vacuum V, Theorem B and the visibility argument on p. 36.

For each $j$ and $q$, take the generator accessible from $q$ and choose a point on it later than both arrivals and still before the last cut. By [Vacuum II](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Vacuum-gravitational-collapse-II-Gravitational-radiation-and-the-endpoints-of-null-infinity-December-30-2026/paper.pdf), Lemma 2.3, pp. 11–12, each path followed by the generator segment can be replaced by a timelike path interior until arrival. The proof there gives a strictly timelike final chord for each path. Move the shared endpoint a sufficiently small distance into the interior. Both final chords remain timelike by continuity and remain inside the collar in boundary coordinates. Thus

$$
I^+(z_j)\cap I^+(q)\ne\varnothing .
$$

By compactness, after passage to a subsequence $\pi(z_j)\to x$. The threading times of the $z_j$ tend to $+\infty$ since they are positive, their labels stay in a compact set, and the curvature scalar is bounded on compact subsets of $M$. Given $p$ on the line of $x$, choose any strictly later threading time on that line. At that same time the points on the lines of $\pi(z_j)$ are eventually in $I^+(p)$ by openness, and precede $z_j$. Hence $p\ll z_j$ for all sufficiently large $j$. The intersection statement follows. If both $x$ and a distinct $y$ had causal silence, applying the definition to disjoint label neighborhoods would give disjoint chronological futures, a contradiction. $\square$

## 2. A sharp acceleration budget

Here is a local result independent of the collapse construction. Use signature $(-,+,+,+)$. In an optical chart let $g$ be physical, $h=\Omega^2g$ with $\Omega=y/c$, $c>0$ constant, and $y>0$ in the interior. Let $h$ be $C^2$ inside and continuous and nondegenerate up to $y=0$. The coordinate functions $u,y$ have null gradients, with $du\ge0$ and $dy\le0$ on future causal vectors, and $u-y$ is temporal up to the boundary. Set $N=\operatorname{grad}_h y$, future null. Use a Euclidean auxiliary norm in the chart. Assume on compact subcharts for each future causal Euclidean unit vector $P$ and $a=-dy(P)$ that

$$
|\operatorname{Hess}_h y(P,P)|\le C a(1+a/\sqrt y),\qquad
\Gamma_h(N,\cdot)=O(1),\qquad
\operatorname{Hess}_h y=\psi\,dy\otimes dy+O(\sqrt y).
$$

These are among the optical estimates of Vacuum II, §2.1, p. 9, equations (2.1)–(2.3), derived there from Theorem 14.1 and Lemma 14.5. Vacuum V uses this collar in Propositions 4.4–4.5. In the existence statement below use an ordinary open piece of the boundary, away from the last cut.

For a future $C^2$ timelike trajectory parametrized by physical proper time $\tau$, put $T=dx/d\tau$, $R=1/y$, and let

$$
A(\tau)=\int_{\tau_0}^{\tau}|\nabla^g_T T|_g\,d\tau .
$$

The integrand is a spatial norm in the rest frame. Since $R$ strictly increases, we also write $A(R)$.

**Theorem 2.** For any nondecreasing $C^1$ function $B$ defined for all sufficiently large $R$, a trajectory ending at ordinary null infinity in the chart with $A(R)\le B(R)+O(1)$ exists if and only if

$$
\int^\infty e^{-2B(R)}\,dR<\infty .
$$

When the integral is finite, the trajectory can be chosen with $A(R)=B(R)+O(1)$.

**Necessity.** Write $s$ for Euclidean arclength on the final segment and $P=dx/ds$. Its length is finite since $d(u-y)(P)$ has a positive lower bound on a compact subchart containing the tail. Put

$$
E=-g(N,T)=c^2\frac{dR}{d\tau}>0,\qquad n=N/E-T.
$$

Then $n$ is a spatial unit vector in the rest frame. As $Ny=0$, the Lie derivative satisfies $\mathcal L_Ng=2\Omega^{-2}\operatorname{Hess}_h y$. Differentiating $E$ gives

$$
\frac{dE}{d\tau}
=-\Omega^{-2}\operatorname{Hess}_h y(T,T)-g(N,\nabla^g_T T).
$$

Dividing by $E=\Omega^{-2}a\,ds/d\tau$ yields

$$
\left|d\log E+g(n,\nabla^g_T T)\,d\tau\right|
\le C(1+a/\sqrt y)\,ds .
$$

The right side is integrable since $\int a\,ds/\sqrt y$ is twice the decrease of $\sqrt y$. Thus $E\le C e^A$. As in the geodesic argument of Vacuum II, Theorem 2.1, p. 10, a bounded null frame with one leg $N$ gives

$$
\Omega^2=-h(T,T)\le C|T|_{\rm aux}(-Ty)
=C|T|_{\rm aux}\Omega^2 E .
$$

Indeed the squared timelike length is at most twice the product of the null coefficients, one of which is $-Ty$. It follows that

$$
\int^\infty e^{-2A(R)}\,dR\le C\int\frac{d\tau}{E}\le C\int ds<\infty .
$$

The assumed upper bound on $A$ implies the required condition on $B$.

**Sufficiency.** Let $L=-\operatorname{grad}_h u/du(N)$. The denominator is bounded away from zero locally since $u-y$ is temporal. The future null vectors $L,N$ satisfy $h(L,N)=-1$. Prescribe

$$
T=\Omega^2 e^{B(R)}L+\tfrac12 e^{-B(R)}N .
$$

This has $g(T,T)=-1$ and $E=e^B$. In the parameter $R$ the trajectory solves

$$
\frac{dx}{dR}=R^{-2}L+\frac{c^2}{2}e^{-2B(R)}N .
$$

The $y$ component is $-R^{-2}$, consistent with $y=1/R$. The right side has an integrable uniform bound on the chart. Start above an interior point of the ordinary boundary patch with $R$ so large that the remaining integral is smaller than the margin in the tangential coordinates. Interior ODE continuation then gives a path for every larger $R$, converging to the patch.

The differential estimate from necessity shows that the $n$ component of the acceleration is $-dB/d\tau$ up to an error integrable in proper time. It remains to control the component in the two-dimensional space orthogonal to $N,L$, called the screen. The two null gradients are geodesic vector fields for $h$ before normalization. Derivatives of the scalar coefficients and the conformal change of connection contribute only in the span of $N,L$ since $\operatorname{grad}_h\Omega=N/c$. Thus the screen projection of $\nabla^g_T T$ is

$$
\tfrac12\Omega^2\big(\nabla^h_N L+\nabla^h_L N\big)_{\rm screen}.
$$

For an $h$-unit screen vector $Z$,

$$
h(\nabla^h_N L,Z)=-\operatorname{Hess}_h u(N,Z)/du(N)=O(1),\qquad
h(\nabla^h_L N,Z)=\operatorname{Hess}_h y(L,Z)=O(\sqrt y).
$$

Here the first estimate uses the coordinate function $u$ and the bound on $\Gamma_h(N,\cdot)$. In the second the $dy\otimes dy$ term vanishes. The frame stays bounded because the null pair extends continuously and remains nondegenerate. The physical screen norm of the acceleration is consequently $O(\Omega)$, integrable since

$$
\int\Omega\,d\tau=c\int^\infty R^{-1}e^{-B(R)}\,dR<\infty
$$

by Cauchy–Schwarz. The acceleration therefore differs from $-(dB/d\tau)n$ by a vector of integrable physical norm. Since $B$ is nondecreasing, the reverse triangle inequality and integration give $A(R)=B(R)+O(1)$. $\square$

For example, $B(R)=\tfrac12\log R+b\log\log R$ works precisely for $b>\tfrac12$. The integral criterion detects the borderline left open by a logarithmic leading term alone.
