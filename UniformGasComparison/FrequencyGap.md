# A Fourier gap criterion for bounded microscopic profiles

Let $C=C_{\rm LO}$ and $U=-e_{\rm UEG}$. Take a profile $u$ and its conditional point law $Q_u$ satisfying the conclusions of [Expanding windows](ExpandingWindows.md), including (1) there for almost every window shape. The intensity is $\rho=u^3$. Assume $L=\|u\|_\infty<\infty$. The profile is continuous and $u(0)=1$ by [Gradient moments](GradientMoments.md).

**Theorem.** Suppose that for some $m>0$ and $\lambda>0$ the distributional Fourier transform of $f=\rho-m$ vanishes on the open ball $|q|<\lambda$. Frequencies are in cycles per length. Then

$$
\boxed{\lambda\ge \frac{3L}{\sqrt{4\pi U}}\quad\Longrightarrow\quad C=U.}
$$

In particular $\lambda\ge 0.706 L$ suffices by the [BCC lower bound](BCCTranslations.md) $U>1.44$. Neither the profile nor the rows need be periodic. This informal criterion leaves open profiles with low frequencies and profiles without a global bound.

## A bounded field with a local energy estimate

Use the Fourier convention with phase $-2\pi i q\cdot x$. Fix $0<\lambda'<\lambda''<\lambda$. Choose a smooth radial $\chi$ with values in $[0,1]$, zero on $|q|\le\lambda'$ and one on $|q|\ge\lambda''$. Let $T$ have vector multiplier

$$
\frac{iq}{2\pi|q|^2}\chi(q),\qquad A=Tf.
$$

The convolution kernel $k$ is integrable with finite first absolute moment. Indeed, use a smooth partition in dyadic annuli away from zero, obtained by differencing nested radial cutoffs. For all sufficiently large $j$ the kernel of the piece at scale $2^j$ is $2^{2j}k_0(2^j x)$ for a fixed Schwartz function $k_0$, by homogeneity of the multiplier there. Its $L^1$ norm is $O(2^{-j})$ and its first absolute moment $O(2^{-2j})$. Only finitely many lower pieces are nonzero and each is Schwartz. Thus $A$ is bounded. The multiplier identity gives $-\operatorname{div}A=f$ in distributions since $1-\chi$ is supported strictly inside the gap. Equivalently one may pass to the limit in the smooth annular sums against Schwartz tests.

Let $Q$ be the unit cube centered at zero and $Q_R=RQ$. We have

$$
\int_{Q_R} f=O(R^2),\qquad
\int_{Q_R}|A|^2\le
\frac{1}{4\pi^2\lambda'^2}\int_{Q_R}f^2+O(R^2). \tag{1}
$$

For the first assertion test the divergence against a smooth approximation of the cube indicator with gradient $L^1$ norm at most its surface area. In particular $m\le L^3$. For the second, the difference $1_{Q_R}A-T(1_{Q_R}f)$ is uniformly bounded and its $L^1$ norm is at most

$$
\|f\|_\infty\int |k(z)|\,|Q_R\mathbin{\triangle}(Q_R+z)|\,dz
\le cR^2\|f\|_\infty\int |z|\,|k(z)|\,dz .
$$

Both fields being compared are bounded, so their squared norms have integrals differing by $O(R^2)$. Plancherel bounds the second field's $L^2$ norm by $\|1_{Q_R}f\|_2/(2\pi\lambda')$.

## Filling the boundary

Fix $0<\delta<1/2$. As in [Expanding windows](ExpandingWindows.md), choose a polytope $P$ satisfying the window conclusion and

$$
(1-\delta)Q\subset P\subset (1-\delta/2)Q.
$$

This event has positive probability by excluding planes hitting the inner cube and requiring planes in small neighborhoods of the faces of the intermediate cube $(1-3\delta/4)Q$. With $R=2^j$ put $B=RP$. The restricted law on $B$ has bounded count for each $R$ by the local separation bounds in [Conditional insertion](ConditionalInsertion.md).

For fixed $b>0$, choose a smooth cutoff $\zeta$ compactly supported in $Q_R$, equal to one on $(1-\delta/2)Q_R$, between zero and one and with gradient bounded by $c/(\delta R)$. Prescribe the augmented intensity on $Q_R$ to be

$$
\sigma=m+b-\operatorname{div}(\zeta A)
=(1-\zeta)m+\zeta\rho+b-A\cdot\nabla\zeta .
$$

For all sufficiently large $R$ this is nonnegative because $\|A\|_\infty\|\nabla\zeta\|_\infty\le b$. On $B$ it equals $\rho+b$. The small positive addition on the whole cube avoids any need for a lower bound on $\rho$ in the transition region. The average of $\sigma$ is $m+b$.

Add an independent law of intensity $\sigma-1_B\rho$. It can have nonnegative gain. Round the total added mass to adjacent integers with the prescribed mean, then sample that many independent points with the normalized added density. The count variance is at most the mean, so the expected pair cost is at most the Hartree energy of the added density. Independent gains add. The field $\zeta A$ has zero normal flux and negative divergence $\sigma-(m+b)$. Thus the [Neumann comparison](DensityBounds.md) and (1) give

$$
H_B(Q_u)\le U(m+b)^{4/3}R^3+2\pi\int_{Q_R}|\zeta A|^2
\le U(m+b)^{4/3}R^3+\frac{1}{2\pi\lambda'^2}\int_{Q_R} f^2+O(R^2).
$$

The window conclusion gives $H_B(Q_u)=C\int_B u^4+o(R^3)$ since $u$ is bounded. Replacing $B$ by $Q_R$ in that integral costs at most $3\delta L^4R^3$. Consequently

$$
\limsup_{j\to\infty}\frac{1}{R^3}\int_{Q_R}
\left(Cu^4-\frac{f^2}{2\pi\lambda'^2}\right)
\le U(m+b)^{4/3}+3C\delta L^4,\qquad R=2^j.
$$

Send $b,\delta$ to zero and then $\lambda'$ up to $\lambda$. This last passage is uniform in $R$ by boundedness of $f$.

## The threshold

On $[0,L^3]$ the second derivative of $t^{4/3}$ is at least $4/(9L^2)$ in the interior. Hence

$$
u^4\ge m^{4/3}+\tfrac43m^{1/3}f+\frac{2}{9L^2}f^2 .
$$

The linear term has vanishing average by (1). Under the stated frequency hypothesis,
$1/(2\pi\lambda^2)\le 2U/(9L^2)\le 2C/(9L^2)$.
The limiting upper bound therefore implies $C m^{4/3}\le U m^{4/3}$. Since $m>0$ and $U\le C$, equality follows.
