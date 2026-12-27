# Infinitely many negative directions at infinity

Let $C=C_{\rm LO}$, $\alpha=4C/3$, and $b=C/(9\pi)$. Take a limiting microscopic profile $u$ of Euclidean fixed-count optimizers as in [Microscopic limits](MicroscopicLimits.md). For almost every such profile the form

$$
\mathfrak q_u(h)=b\int|\nabla h|^2-\int u^2 h^2
$$

has a strictly negative direction in $C_c^\infty$ outside **every** ball. In particular its negative index is infinite, even when $F=\int u^4$ is finite. In that finite case the conditional law has infinitely many linearly independent deterministic sums of absolutely summable point statistics.

The corresponding negative indices for the original finite optimizers tend to infinity as the counts grow. The same holds for the dimensions of their deterministic-statistic spaces. These informal conclusions restrict the possible tails. They do not prove that $u$ is constant.

## What exterior stability would imply

Write $\rho=u^3$. Use the distributional inequality

$$
-\Delta u\le k u^3,\qquad k=4\pi/\alpha,\qquad kb=1/3
$$

from [Gradient moments](GradientMoments.md), which passes to the limit by local uniform convergence. The profile is locally Lipschitz, and $\int\rho=\infty$. Suppose for a contradiction that

$$
\int u^2 h^2\le b\int|\nabla h|^2
\tag{1}
$$

outside a fixed ball centered at zero. This extends to compactly supported Lipschitz tests in that exterior by approximation. For such a cutoff $\eta$, testing the subsolution inequality with $\eta^2 u$ and applying (1) to $\eta u$ gives

$$
\int|\nabla(\eta u)|^2
\le k\int\eta^2u^4+\int u^2|\nabla\eta|^2
\le\tfrac13\int|\nabla(\eta u)|^2+\int u^2|\nabla\eta|^2.
\tag{2}
$$

Testing (1) by a scaled annular cutoff first shows $\int_{L<|x|<2L}u^2=O(L)$ as $L\to\infty$. With $r=|x|$, choose a fixed smooth cutoff $0\le\chi\le1$ vanishing on a neighborhood of the excluded ball and equal to one beyond a larger fixed ball. Use

$$
\eta_R=\chi\min((r/R)^{2/3},1),\qquad
\varphi_R=\chi\begin{cases}
(r/R)^{-1/3}&r\le R,\\
R/r&r>R.
\end{cases}
$$

These tests in (2) and (1) respectively are justified by outer cutoffs at radius $L\to\infty$ for fixed large $R$. The outer cutoff contribution to $\int u^2|\nabla\eta_R|^2$ is $O(1/L)$ by the annular bound. For $\varphi_R$ the change in Dirichlet energy is $O(R^2/L)$. Fatou suffices on the left sides.

Radial integration gives

$$
\int|\nabla\varphi_R|^2=4\pi R(1+1/3)+O(R^{2/3}).
$$

Outside the fixed transition of $\chi$ the gradient of $\eta_R$ has size at most $2\varphi_R/(3R)$. The fixed transition contributes $O(R^{-4/3})$ to its weighted energy. Thus (1) and (2) give

$$
E_R=\frac R{4\pi}\int|\nabla(\eta_R u)|^2\le\frac{8b}{9}+o(1),\qquad
X_R=\frac R{4\pi}\int\eta_R^2 u^4\le\frac{8b^2}{9}+o(1).
\tag{3}
$$

In particular the fourth-power integral is finite, since $\eta_R=1$ outside $B_R$ for large $R$.

## A bound on the exterior charge seen from a sphere

Use the upper bound $C<1.451$ from [Pálsson, Theorem 1](https://arxiv.org/abs/2612.12980). For all sufficiently large $R$, (3) yields

$$
E_R<.0457,\qquad X_R<.00235,\qquad \alpha<1.935.
$$

Write $d\omega$ for probability measure on the unit sphere. Put

$$
U_R=R\int u(R\omega)\,d\omega,\quad
Y_R=\int_{|x|>R}\frac R{|x|}\rho(x)\,dx,\qquad
X_R^+=\frac R{4\pi}\int_{|x|>R}u^4.
$$

By Hölder, $Y_R\le4\pi(X_R^+)^{3/4}$. Define
$w(s)=R\int(\eta_Ru)(Rs\omega)\,d\omega$.
Jensen gives $\int_0^\infty s^2 |w'(s)|^2ds\le E_R$. We have $w(1)=U_R$ and $w(\infty)=0$ by finite fourth-power integral and Cauchy–Schwarz on the derivative at infinity. The energy on $[1,\infty)$ is therefore at least $U_R^2$. Thus $U_R<.214$, and for $0<s<1$

$$
w(s)\ge U_R-\sqrt{E_R-U_R^2}\sqrt{1/s-1}.
$$

If $U_R>.205$, the first square root is below $.061$. On $[.6,1]$ the cutoff equals $s^{2/3}$, so Jensen gives

$$
\begin{aligned}
X_R-X_R^+
&\ge\int_{.6}^1 s^{2/3}w(s)^4\,ds\\
&\ge .2\left[.71(.205-.061\cdot.817)^4+
.86(.205-.061\cdot.5)^4\right]>.00023 .
\end{aligned}
$$

The second line splits at $.8$. It follows that in both cases

$$
\boxed{\frac{\alpha U_R}{.64}+\frac{Y_R}{.36}<1.}
\tag{4}
$$

Indeed the left side is at most $1.935\cdot.205/.64+4\pi(.00235)^{3/4}/.36<.993$ if $U_R\le.205$. Otherwise it is at most $1.935\cdot.214/.64+4\pi(.00212)^{3/4}/.36<.993$.

## The integer obstruction

By [Tail forces](TailForces.md), finite $F$ gives the absolute potential comparison

$$
\sum_{a\in\xi}\frac1{|y-a|}+\alpha u(y)\ge
\int\frac{\rho(x)}{|y-x|}\,dx
$$

for almost every conditional configuration, simultaneously away from its points. Average on the sphere of radius $R$ and multiply by $R$. Newton's theorem gives

$$
n_R+Z_R\ge m_R+Y_R-\alpha U_R,\quad
n_R=\xi(\overline B_R),\quad
m_R=\int_{B_R}\rho,\quad
Z_R=\sum_{|a|>R}\frac R{|a|}.
$$

All terms are finite almost surely for fixed $R$. Conditional intensity gives $\mathbb E n_R=m_R$ and $\mathbb E Z_R=Y_R$. The deterministic right side is continuous in $R$ and tends to infinity because $m_R\to\infty$ while $U_R$ is bounded. Therefore there are arbitrarily large radii with right side $j-.64$ for an integer $j$.

At any such radius integrality forces $Z_R\ge .36(j-n_R)$, since each positive integer $l$ satisfies $l-.64\ge .36l$. Taking expectations gives $Y_R\ge .36(j-m_R)$. Substitution of $m_R=j-.64-Y_R+\alpha U_R$ yields

$$
\frac{\alpha U_R}{.64}+\frac{Y_R}{.36}\ge1,
$$

contradicting (4). This excludes (1). Successively choosing negative tests outside balls containing the previous supports yields an infinite sequence with disjoint supports. Every nonzero finite linear combination has negative form.

## Deterministic sums in the finite-$F$ case

Assume now $F<\infty$. In $L^2(u^2dx)$ let $\mathcal D$ consist of functions $\psi$ with $\sum_{a\in\xi}\psi(a)$ deterministic under the conditional law. The sum is absolutely convergent almost surely, since its expected absolute sum is at most $\sqrt F\|\psi\|_{L^2(u^2dx)}$. This also makes $\mathcal D$ closed.

For bounded mean-zero row weights $b_0$ set $s\,dx=\mathbb E[b_0\,d\xi]$. The functions $s/u^2$ belong to $L^2(u^2dx)$ since $|s|\le\|b_0\|_\infty\rho$. Their closed span is $\mathcal D^\perp$ by testing the sum against all such weights. With the ball measure $d\lambda$ of [Tail forces](TailForces.md), the second variation there gives

$$
\int\left(\int_B s\right)^2 d\lambda\le\frac{2C}{9}\int s^2/u^2.
$$

The Coulomb pairing inequality therefore gives for every smooth compactly supported $h$

$$
\left|\int hs\right|^2\le
\frac1{2\pi}\int|\nabla h|^2\int\left(\int_Bs\right)^2 d\lambda
\le b\int|\nabla h|^2\int s^2/u^2 .
$$

For justification in this infinite system first replace $s$ by $1_{A_j}s$ on the expanding windows of [Tail forces](TailForces.md). The ball integrals converge strongly in $L^2(d\lambda)$ by Cauchy–Schwarz against the strongly convergent centered counts on $\{m\ge1\}$ there and by domination by $\|b_0\|_\infty m$ on $\{m<1\}$. The ordinary compact-support Coulomb pairing then passes to the limit. By Hilbert space duality,

$$
\operatorname{dist}_{L^2(u^2dx)}(h,\mathcal D)^2\le b\int|\nabla h|^2.
$$

Projection into $\mathcal D$ is injective on the negative subspace constructed above. Hence $\mathcal D$ is infinite dimensional. No nonzero constant function belongs to this space because $u$ is bounded and $\int u^3=\infty$.

## Return to finite optimizers

For the original finite optimizers take the analogous form with $b_N=C_N/(9\pi)$ and $u$ replaced by their cube-root density. Translation and the microscopic rescaling preserve the sign of this form on correspondingly transformed tests. If its negative index stayed bounded along a subsequence, pass to a convergent profile law using [Microscopic limits](MicroscopicLimits.md) and couple the profiles with almost sure local uniform convergence as in [Gradient moments](GradientMoments.md). For almost every limit take more disjoint negative tests than the asserted bound. All remain negative eventually by convergence on their fixed compact supports and $C_N\to C$, a contradiction. The finite deterministic-statistic dimension bound in [Deterministic statistics](DeterministicStatistics.md) now gives the stated divergence.
