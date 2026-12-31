# All energy profiles of an exploding Newtonian ensemble

A lifetime histogram can give the sharpest possible energy concentration on one ensemble and miss the complete absence of concentration on another. We characterize every limiting spectral profile at energy scale $h$ by retaining the orbit as well as the remaining lifetime. The characterization is the same for pure and mixed states. It gives a sharp energy variance principle for a prescribed **full phase-space law**.

The dynamical input is OpenAI, [*Newtonian explosions and superlinear escape in the semiclassical limit*](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Newtonian-explosions-and-superlinear-escape-in-the-semiclassical-limit-December-29-2026/paper.pdf), December 29, 2026, Theorem 1.1, Lemma 2.2 and Proposition 2.3. The statements below are conditional on these propagation and local calculus results. They require no phase-volume assertion about the existence of explosions. Corollary 9.1 and Theorem 9.4 of that preprint bound energy concentration by the marginal lifetime law and attain the optimal interval variance on a single orbit.

## Orbit coordinates and theorem

Use laboratory mass coordinates $x_i=\sqrt{m_i}q_i$ for at least two labeled particles in spatial dimension at least two, with positive masses and attractive Newtonian potential. Let

$$
H(x,p)=|p|^2/2+V(x),\qquad
V(x)=-\sum_{i<j}Gm_im_j/|q_i-q_j|,\qquad
H_h=-h^2\Delta/2+V
$$

with $G>0$ and the form realization. Write $\Omega$ for collision-free phase space, $\Phi_t$ for its maximal classical flow and $T_\pm$ for its positive forward and backward lifetimes. Take a probability $\mu$ on $\Omega$ carried by points of a single energy $E$ which explode forward, meaning $T_+<\infty$ and $|x(t)|\to\infty$ at that endpoint. No condition on the past endpoint is needed.

Label each maximal orbit by $\gamma$ and parametrize it by remaining lifetime $s=T_+$. It runs through $I_\gamma=(0,S_\gamma)$, where $S_\gamma=T_++T_-$ may be infinite, and the flow subtracts elapsed time from $s$. These are Borel coordinates. Indeed the flow domain is open, hence the lifetimes are Borel, and explosion is a countable Borel test by continuity along ordinary arcs. Use as label the point of the orbit at the first rational in a fixed enumeration of the positive rationals lying in $I_\gamma$. This point is $\Phi_{s-q}z$ if the selected rational is $q$. The inverse is $\Phi_{q-s}\gamma$. Write $\eta$ for the distribution of the label. Regard $\mu$ in these coordinates as zero outside the indicated intervals.

**Theorem.** Let $E_h\to E$. Consider states whose initial Husimi laws converge weakly to $\mu$. A finite measure $\sigma$ is attainable as a vague limit of their laws of $(H_h-E_h)/h$ exactly when there is a measurable $\ell^2$-valued family $F_\gamma(s)$ with

$$
\begin{aligned}
\|F_\gamma(s)\|^2\,d\eta(\gamma)\,ds &\le d\mu(\gamma,s),\\
d\sigma(\xi)&=\left(\int \|\widehat F_\gamma(\xi)\|^2\,d\eta(\gamma)\right)d\xi ,
\qquad
\widehat F_\gamma(\xi)=(2\pi)^{-1/2}\int e^{is\xi}F_\gamma(s)\,ds .
\end{aligned}
\tag{1}
$$

The Fourier transform is taken in $L^2$ after extension by zero. Every allowed limit is attained by pure states along the full limit $h\downarrow0$. In particular the largest mass that can remain at bounded rescaled energies is exactly the mass of the part of $\mu$ absolutely continuous with respect to $d\eta\,ds$. For a probability limit the first line of (1) must be equality.

## Necessity

Put $A_h=(H_h-E_h)/h$ and $U_h(t)=e^{-itA_h}$. A mixed state can be purified by adjoining a Hilbert space on which all operators act trivially. Use inner products linear in the second argument. We use the following consequences of the cited dynamical input.

* A vector with limiting Husimi law on forward-exploding points has at time $t\ge0$ the ordinary transported law on $\Omega$ and the remaining mass at the point $\star$ where both position and momentum are infinite. We use the compactification $K$ by one point in each of the position and momentum factors.
* A smooth compact phase test $b$ supported on points reached after an ordinary time $t$ has anti-Wick quantization satisfying $U_h(t)^*\operatorname{AW}_h(b)U_h(t)=\operatorname{AW}_h(b\circ\Phi_t)+o(1)$ in operator norm, with the pullback extended by zero.
* For smooth tests compactly supported in $\Omega$, one can replace $\operatorname{AW}_h(b)$ up to $O(h)$ in norm by a position-cutoff Weyl operator $C_h(b)$ with $\|[A_h,C_h(b)]\|=O_b(1)$.

**Removing energy that escapes.** Work on a sequence giving the stated vague limit. Choose $R_h\to\infty$ so slowly that the spectral restriction to $|\xi|\le R_h$ converges weakly with its mass to $\sigma$, while $R_h<|\xi|\le2R_h$ carries $o(1)$ mass. This follows by diagonalization over increasing continuity radii for both cutoffs. Split the initial unit vector into these two pieces and the tail beyond $2R_h$. The inner and outer pieces have vanishing cross terms against each compact test in $\Omega$. Indeed insert a smooth multiplier $\chi(A_h/R_h)$ equal to one on the inner band and zero on the outer band. Its commutator with $C_h(b)$ has norm $O_b(1/R_h)$ by Fourier inversion and the unitary commutator integral. The middle piece has vanishing norm.

Pass to a subsequence of the inner and outer Husimi laws on $K$. Their restrictions to $\Omega$ sum to $\mu$, and their total masses sum to one. Positivity leaves no mass elsewhere. Denote the inner vectors by $v_h$ and their limiting law by $\lambda\le\mu$. It has mass $\sigma(\mathbb R)$. We may assume this mass is positive.

**Translations and the orbit density.** For $a,b\ge0$ form the complex cross Husimi measures of $U_h(a)v_h,U_h(b)v_h$, obtained by polarizing the coherent-state measurement. Along a subsequence they have limits $M_{a,b}$ on $K$ for all nonnegative rational times. They are positive as matrices of measures on each finite time list. The convergence extends to all nonnegative real times and the limiting measures are continuous in total variation in both parameters. In fact the cross measure of two vectors has variation at most the product of their norms. Also

$$
\|(U_h(t)-1)v_h\|^2=\int |e^{-it\xi}-1|^2\,d\sigma_h[v_h](\xi)
$$

tends to zero uniformly in the tail of the sequence as $t\to0$ by tightness of the inner spectral laws. Approximation by rational times now gives the assertion.

The restriction of $M_{a,a}$ to ordinary points is the image of $\lambda$ under $(\gamma,s)\mapsto(\gamma,s-a)$ on $s>a$. Averaging these translates over $0<a<\epsilon$ gives an absolutely continuous measure with respect to $d\eta\,ds$, by Fubini and domination of the label marginal by $\eta$. Total variation convergence at zero yields

$$
d\lambda=g_\gamma(s)^2\,d\eta\,ds,\qquad g_\gamma\ge0,
\qquad \int g_\gamma^2\,ds\le1\quad\text{a.e.}
$$

Extend $g$ by zero. Write $k_t(\gamma,s)$ for the density of $M_{0,t}$ on ordinary points. There is no other mass in this cross measure since its first diagonal is $\lambda$. Matrix positivity gives

$$
|k_t(\gamma,s)|\le g_\gamma(s)g_\gamma(s+t),\qquad k_0=g^2 .
$$

Jointly measurable representatives exist, for example by taking densities of the joint measures with Lebesgue time on bounded intervals and using uniqueness for almost every time. The zero-time density is specified separately.

For $0\le a\le b$ the ordinary density of $M_{a,b}$ at $(\gamma,s)$ is

$$
k_{b-a}(\gamma,s+a)\qquad (s\in I_\gamma).
\tag{2}
$$

Indeed on the open set reachable in time $a$ apply the second propagation identity to the two vectors $v_h,U_h(b-a)v_h$, then use the translation coordinate. Outside this set the first diagonal has no ordinary mass and the right side vanishes. The formula holds for each pair with the corresponding Radon–Nikodym versions, hence almost everywhere in the parameters with the joint versions.

**A positive kernel on each orbit.** For $x<y$ set $K_\gamma(x,y)=k_{y-x}(\gamma,x)$, extend by Hermitian symmetry, and prescribe the diagonal $g_\gamma(x)^2$. Set the kernel to zero off $I_\gamma^2$. For almost every label and almost every finite tuple of points $x_i\in I_\gamma$, the matrix $[K_\gamma(x_i,x_j)]$ is positive semidefinite. To see this, integrate the matrix positivity of the ordinary densities of $M_{a_i,a_j}$ over nonnegative times and $s\in I_\gamma$. Use (2), then change variables to $x_i=s+a_i$. Each tuple in the interval allows a positive length of base points $0<s<\min_i x_i$. Fubini proves the claim simultaneously for all tuple lengths.

This almost-everywhere assertion suffices for a Hilbert space factorization. Fix such a label and suppress it. The kernel is Hilbert–Schmidt because $|K(x,y)|\le g(x)g(y)$. Its integral operator $T$ is positive. For a bounded compactly supported test, sample independently and uniformly on a bounded interval containing the support, evaluate the finite quadratic form with the test values as coefficients, divide by the square of the sample size and integrate. The diagonal contribution tends to zero and the other terms give a positive multiple of the integral quadratic form. Density proves positivity on $L^2$.

For any bounded interval $B$ the compression $1_BT1_B$ has trace at most $\int_B g^2$. Indeed on an orthonormal family of normalized indicators of partition cells the sum of the diagonal entries is at most

$$
\sum_C |C|^{-1}\left(\int_C g\right)^2\le\int_B g^2.
$$

Refine the partitions to a dense sequence of step spaces. Exhausting the line gives trace at most one. Factor through $T^{1/2}$ using a fixed orthonormal basis $(e_j)$ of $L^2(\mathbb R)$. Taking $F_j(x)=\overline{(T^{1/2}e_j)(x)}$ gives

$$
K(x,y)=\langle F(x),F(y)\rangle\quad\text{a.e.},\qquad
\|F(x)\|^2\le g(x)^2\quad\text{a.e.}
$$

The norm estimate follows by applying the trace bound on all rational intervals. These choices can be made jointly measurable in the label, since the kernel gives measurable operator entries, square roots are uniform limits of polynomials on $[0,1]$, and measurable $L^2$ fields admit jointly measurable representatives by simple approximation.

Finally the total mass of $M_{0,t}$ equals $\int e^{-it\xi}\,d\sigma(\xi)$. Thus for almost every $t>0$ it equals

$$
\int\!\int\langle F_\gamma(s),F_\gamma(s+t)\rangle\,ds\,d\eta .
$$

Both functions are continuous, so equality holds at zero too, and at negative times by conjugation. At zero this forces $\|F_\gamma\|^2=g_\gamma^2$ almost everywhere. Plancherel and Fourier uniqueness prove (1).

## Realization by pure states

We give details because averaging over the energy center would not provide one prescribed $E_h$ for all orbits.

**Packets on an ordinary arc.** Fix finitely many smooth compactly supported scalar functions $f_j$ in the remaining-time intervals of specified exploding orbits, allowing repeated orbit labels. Pick one reference point $z$ at time coordinate $s_0$ for each distinct orbit. Its Hamiltonian vector field is nonzero, since an equilibrium cannot explode. Choose $z_{j,h}\to z$ of energy exactly $E_h$. For repeated labels choose the points in a smooth local section transverse to the flow, with distinct displacements of order $h^{1/3}$ in a coordinate along the section's energy level. This is possible by the flow box theorem and $dH\ne0$ there, since the phase dimension is at least four. Their ordinary arcs are defined on every fixed compact subinterval of the original time interval for small $h$.

Let $g_{j,h}$ be the normalized standard coherent state centered at $z_{j,h}$ of width $\sqrt h$, with envelope $\pi^{-\ell/4}e^{-|y|^2/2}$ in $\ell$ configuration dimensions. Define

$$
W_{j,h}(f)=h^{-1/4}\int f(s)U_h(s_0-s)g_{j,h}\,ds .
$$

For a smooth compact phase test $b$ or the identity the following limit holds, with $\gamma_j(s)$ denoting the original phase point,

$$
\langle W_{i,h}(f),\operatorname{AW}_h(b) W_{j,h}(q)\rangle
\longrightarrow
\delta_{ij}\,c_j\int \overline{f(s)}q(s)b(\gamma_j(s))\,ds,\qquad
c_j=\int_{\mathbb R}e^{-u^2|\nabla H(z)|^2/4}\,du .
\tag{3}
$$

Here the right side for distinct indices is understood as zero. We justify the estimates underlying (3).

On any of these compact arcs an evolved coherent state differs in norm by $O(\sqrt h)$ uniformly from a Gaussian centered on the classical flow with width comparable to $\sqrt h$ in both position and momentum. To verify this, write the center as $(X,P)$ and use the ansatz

$$
h^{-\ell/4}e^{i(S+P\cdot(x-X))/h}a(t,(x-X)/\sqrt h),
\quad
\dot S=P\cdot\dot X-H(X,P)+E_h .
$$

Use the initial Gaussian envelope and solve $i\partial_t a=(-\Delta_y+y^TV''(X)y)a/2$. The Gaussian remains uniformly Schwartz on compact times. Indeed, for a Gaussian exponent $iy^T B A^{-1}y/2$ take $\dot A=B$, $\dot B=-V''(X)A$, initially $A=I$, $B=iI$, and the continuous prefactor $(\det A)^{-1/2}$ times the initial constant. The conserved identities $A^TB=B^TA$ and $A^*B-B^*A=2iI$ give invertibility and positive imaginary part $(A^{-1})^*A^{-1}$. Multiply by a smooth position cutoff equal to one near the arcs and supported away from collisions. Differentiation cancels the terms through degree two by Hamilton's equations and the envelope equation. The cubic remainder has norm $O(h^{3/2})$ and cutoff errors decay faster than any power. Duhamel's inequality after division by $h$ proves the claim even when the original uncut packet need not be in the operator domain.

Replacing the packets in $W$ by the uncut Gaussian approximations costs $O(h^{1/4})$ in norm. Their Husimi amplitudes are bounded by $C\exp(-c|z'-\Phi_{s_0-s}z_{j,h}|^2/h)$ by Gaussian integration. Thus the absolute cross matrix element for a bounded test is bounded by a constant times a Gaussian of the phase-center separation on the same scale. Along a single arc the separation is at least $c|s-s'|$, by a nonvanishing tangent and injectivity on a compact interval. Between different orbits it stays positive on the fixed compact arcs. For repeated labels it is at least $c h^{1/3}$, since the flow box map from a small section times the compact time interval is uniformly bi-Lipschitz after shrinking the section. This follows from its invertible differential and injectivity on the central arc, using compactness away from the diagonal. These estimates give bounded norms of the Gaussian averages and vanishing cross terms between different indices.

For a single index put $s'=s+\sqrt h\,u$. For fixed $u$ the test can be replaced by $b(\gamma_j(s))$ with vanishing error by Gaussian localization. For the resulting overlap one may return to the exact packets pointwise and cancel the common unitary. The remaining overlap is that of the original packet with $U_h(-\sqrt h\,u)$ applied to it. It tends to $e^{-u^2|\nabla H(z)|^2/4}$. Indeed after recentering and dilation the generator $(H_h-E_h)/\sqrt h$ acts to leading order as $\nabla_xH(z_{j,h})\cdot y+\nabla_pH(z_{j,h})\cdot(-i\nabla_y)$. On the linearly translated and modulated Gaussian the Taylor error is $O(\sqrt h)$ for bounded $u$, using the same collision cutoff and Duhamel estimate. The overlap for the linear generator follows by completing the square. Dominated convergence using the Gaussian bound in $u$ for the approximating packets proves (3).

**The spectrum of an arc average.** Set $v_{j,h}=c_j^{-1/2}W_{j,h}(f_j)$. For each fixed $t\ge0$,

$$
\lim_h\langle v_{i,h},U_h(t)v_{j,h}\rangle
=\delta_{ij}\int\overline{f_j(s)} f_j(s+t)\,ds .
\tag{4}
$$

First split $f_j$ smoothly into parts supported in $s>t$ and $s<t$, discarding a small neighborhood of $t$ at arbitrarily small limiting norm cost by (3). For the first part the group law gives the same arc average with translated function, so (3) applies. For the second part Theorem 1.1 of the cited preprint puts its evolved limiting Husimi measure entirely at $\star$, while the first vector has ordinary limiting law. Their overlap vanishes by Cauchy–Schwarz on separate neighborhoods and their complements. This proves (4), and conjugation handles negative times.

Consequently the coherent **sum** of the $v_{j,h}$ has limiting phase law given by the sum of $|f_j(s)|^2\,ds$ on their respective orbits, and spectral law $\sum_j|\widehat f_j|^2\,d\xi$ by (4) and characteristic function convergence. Moreover, $A_h W_{j,h}(f)=iW_{j,h}(f')$ by integration by parts in the spectral representation. Thus the second moments converge to $\sum_j\|f_j'\|_2^2$ too.

**General profiles and missing mass.** Approximate $F$ in (1) first by finitely many components, and then by finitely many sampled orbit labels with their scalar profiles approximated by smooth functions compactly supported in their intervals. More explicitly, for any finite list of bounded continuous phase and spectral tests, their component integrals and the squared norms are integrable functions of the label. Their average is approximated by finite convex combinations of their simultaneous values, by simple approximation or the law of large numbers. Absorb the square roots of the weights into the functions. Scalar $L^2$ approximation controls both lists by Cauchy–Schwarz and Plancherel. If the zero extensions are in $H^1$ with integrable squared derivative norms, include these norms in the sampling and approximate in $H^1_0(I_\gamma)$ instead.

Approximate the remaining positive measure $\mu-\|F_\gamma(s)\|^2\,d\eta\,ds$ by finite atomic measures on its full-measure set of regular energy points. Add the corresponding coherent packets with square-root weights, using distinct centers converging to those atoms, adjusted to energy $E_h$. Each packet has vanishing spectral mass in every bounded $A_h$ window. Indeed its law for $\sqrt h A_h$ converges to a nondegenerate Gaussian by the same linear-generator argument, and the window shrinks to a point on this scale. Cross terms on compact spectral tests vanish by Cauchy–Schwarz. Cross terms on phase tests vanish as well, since each distinct atomic law is mutually singular with the other atomic laws and all diffuse arc laws. Repeated atoms may first be combined.

Normalize the sums and diagonalize over countable determining tests, including total initial mass. This constructs pure states giving exactly (1). In the full-mass case with finite derivative cost one may retain convergence of the second moments in this diagonalization.

## A sharp variance formula and a separation

Suppose $\mu=g_\gamma(s)^2\,d\eta\,ds$ and $g\ge0$. Among all families with initial limit $\mu$, the infimum of $\liminf_{h\downarrow0}\Delta H_h/h$ is

$$
\left(\int\!\int_{\mathbb R}|\partial_s g_\gamma(s)|^2\,ds\,d\eta\right)^{1/2}.
\tag{5}
$$

Interpret this as infinity if $\mu$ has any singular part or if the zero extensions fail the indicated Sobolev condition. Indeed a bounded subsequence of scaled standard deviations gives tight spectra centered at the means. Those means tend to $E$. To see this, take a smooth compact test $b$ with nonzero $\mu$ integral. The norm of $H_h C_h(b)$ is bounded by local calculus, so pairing the energy residual with $C_h(b)$ applied to the state first bounds the means, and the principal symbol $Hb$ then forces every limit to equal $E$. Apply (1) on a subsequence with a probability limit. Plancherel, lower semicontinuity of second moments and $|\partial_s\|F\||\le\|\partial_s F\|$ give the lower bound. For the upper bound take $F=g$ in a single component and use the second-moment realization.

Finally fix any forward exploding orbit with an ordinary remaining-time segment $(a,a+L)$, and give $s$ the density $(2/L)\sin^2(\pi(s-a)/L)$ there. On this one orbit (5) gives $\pi/L$. Now translate the entire configuration at each $s$ by $s e_1$, leaving the momenta unchanged. The energy and lifetime histogram are unchanged. Distinct translations label distinct orbits, since at equal remaining time two points on the same orbit must coincide. The new conditional laws are point masses, so (1) permits only the zero vague spectral limit. In fact **every** energy window of width $O(h)$ has vanishing mass uniformly over its center. For centers tending to $E$ this follows by subsequence extraction and (1). For centers bounded away from $E$ the ordinary energy law tends to $\delta_E$. For the latter assertion choose compact smooth $b$ close to one in $L^2(\mu)$, replace the vector by $C_h(b)$ applied to it with correspondingly small norm error, and use the local symbol calculus to get $\|(H_h-E)C_h(b)\psi_h\|^2\to\int |(H-E)b|^2\,d\mu=0$. This also applies to purifications. Two ensembles with identical lifetimes and identical classical energies therefore have opposite concentration behavior at scale $h$.

## Exact concentration in an energy band

Let $D\subset(0,\infty)$ and $B\subset\mathbb R$ be bounded measurable sets of positive length, with $\partial B$ Lebesgue null. Among all the above ensembles with remaining lifetime in $D$ almost surely, the sharp upper bound on

$$
\limsup_{h\downarrow0}\Pr\{H_h\in E_h+hB\}
$$

is $\|1_B\mathcal F1_D\|_{\mathrm{op}}^2$, where $\mathcal F$ is the unitary Fourier transform of (1). Sharpness assumes there is a single exploding orbit of energy $E$ with $D\subset I_\gamma$ up to a null set. Indeed take a vague limit along a subsequence attaining the upper limit. Its density in (1) makes $B$ a continuity set. Apply the operator norm bound componentwise to the profiles supported on $D$ and integrate. Conversely the operator is Hilbert–Schmidt with squared norm $|B||D|/(2\pi)$, so it has a maximizing unit right singular vector supported in $D$. Use this as a single profile on the stated orbit and choose the limiting phase law to be its squared modulus along the orbit. The pure realization gives equality.

The bound is strictly below both one and $|B||D|/(2\pi)$. The Fourier transform of a compactly supported nonzero function cannot vanish on a set of positive length by analyticity. This rules out a maximizing vector with no leakage, and also shows that the operator restricted to $L^2(D)$ is injective, hence has infinite rank. Its largest squared singular value is therefore strictly below the sum. The conclusion applies equally to disconnected lifetime sets and disconnected energy bands.
