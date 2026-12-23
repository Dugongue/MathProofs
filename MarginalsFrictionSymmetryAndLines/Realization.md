# Gaussian realization of entire Langevin covariance profiles

Suppose one knows the long-time covariance of a finite list of position observables for **every** positive scalar friction. Can these data distinguish a nonlinear system on a curved space from a Gaussian system with observables of degree at most two?

We give an exact Gaussian realization of every such profile under the hypotheses below, allowing a continuous spectrum of stiffnesses. We also determine the sharp cost in equal-time covariance and give a uniform approximation theorem by ordinary finite-dimensional Gaussian systems.

## 1. The class and the conclusions

Write $H(z)$ for the matrix such that for each real column $u$,

$$
u^\top H(z)u=\lim_{T\to\infty}\frac{1}{2T}
\mathbb E\left(\int_0^T u^\top f(X_t)\,dt\right)^2,
$$

where $f$ is a finite vector of centered position observables, equilibrium initial data are used and $z>0$ is the friction. Consider the class

$$
H(z)=zA+\int_{[0,\infty)}\frac{z}{z^2+t}\,d\Sigma(t),
\qquad A\succ0,\qquad M=\Sigma([0,\infty))<\infty . \tag{1}
$$

Here $A$ is real symmetric positive definite and $\Sigma$ is a finite positive semidefinite matrix measure. The representation is unique. Test with $u$, recover the slope at infinity, then the mass from the coefficient of $1/z$. Differentiating the Stieltjes transform in $z^2$ at one recovers all positive moments of $(1+t)^{-1}$. Polynomial approximation and polarization finish the argument.

**Theorem.** The profiles (1) are exactly those of linearly independent centered position observables of degree at most two in the Gaussian systems of Section 2. In addition,

1. The equal-time covariance $C=\mathbb E[ff^\top]$ in this Gaussian class always satisfies $C\succeq2M$. **Every** $C\succ2M$ can be prescribed in advance with the same profile. Thus $2M$ is the greatest lower bound in the positive semidefinite order.
2. Equality $C=2M$ is attainable precisely when $M$ is positive definite and $\Sigma$ is supported at zero.
3. Bounded support of $\Sigma$ permits bounded stiffnesses. In the scalar case with nonzero boundedly supported measure, a product of two independent Gaussian linear forms suffices if $C$ is free.
4. Every profile admits finite-dimensional approximations with the same $A,M,\Sigma(\{0\})$ and with $\sup_{z>0}z\|H_{\rm approx}(z)-H(z)\|$ arbitrarily small. Any fixed $C\succ2M$ can be preserved as well.

The theorem is about the covariance of time integrals as a function of friction. It does not identify the path laws or the covariance functions at individual time lags.

**Application to manifolds.** Take the complete connected oriented Riemannian manifold without boundary of [Ye, Wang and Zhang](https://arxiv.org/abs/2611.40263), with smooth bounded-below potential $U$, integrable $e^{-U}$, a uniform lower bound on $\mathrm{Ric}+\nabla^2 U$ and a Poincaré inequality for the position law. By the [Stieltjes representation, Theorem 4](Friction.md), each centered square-integrable position observable has a scalar representation (1), with strictly positive slope unless it vanishes. Hence every linearly independent finite list has a simultaneous Gaussian realization. Indeed apply that theorem to each linear combination. Polarizing on basis vectors gives candidate matrix entries by signed measures. Uniqueness for signed measures follows by the same moment argument, so every quadratic form in the matrix measure agrees with the corresponding positive scalar measure. This proves positivity and the assertion. Linear dependencies may be restored after choosing a basis.

For example the fractional powers and logarithmic behavior of [odd observables on round spheres](Spectral.md) can all occur in this Gaussian class. The equal-time covariance restriction concerns the Gaussian realization and need not hold for the original observables.

## 2. Gaussian systems with a stiffness operator

Let $\mathcal H$ be a separable real Hilbert space and let the stiffness operator be self-adjoint and bounded below by $\ell I$, $\ell>0$. In its spectral representation $\mathcal H=L^2(S,\rho)$ it is multiplication by a measurable function $m(s)\ge\ell$, using disjoint copies for multiplicity. Positions are standardized so their equilibrium covariance is the identity. A Gaussian position at time $t$ is a linear isometry $a\mapsto Q_t(a)$ into centered Gaussian random variables. This is a cylindrical process. We do not require a random vector of finite Hilbert norm.

For each stiffness $m$ use the usual standardized equilibrium oscillator

$$
dQ=\sqrt m V\,dt,\qquad
dV=-\sqrt m Q\,dt-zV\,dt+\sqrt{2z}\,dW.
$$

Take the centered jointly Gaussian family of position and velocity variables indexed by time and vectors of $\mathcal H$ whose pair covariances are the corresponding scalar oscillator covariances integrated against $a(s)b(s)\,d\rho(s)$. Existence follows because every finite covariance form is the integral of positive semidefinite forms. The scalar phase transition matrices have the semigroup property and are contractions in standardized coordinates. Multiplication by these matrices thus gives the Gaussian Markov transition on phase space, by Gaussian conditional expectation onto the past. In particular the stiffness and the observables below are fixed as $z$ varies. The time integrals exist in mean square by continuity of covariances.

Denote the scalar position autocorrelation by $r_m(t)$, suppressing $z$. For $t\ge0$ it satisfies $r_m''+zr_m'+mr_m=0$ with data $(1,0)$. Thus

$$
|r_m(t)|\le\min\left(1,(1+zt/2)e^{-(z/2-\sqrt{\max(z^2/4-\ell,0)})t}\right).
$$

Indeed after removing $e^{-zt/2}$ the solution is $\cosh(\kappa t)+(z/2)\sinh(\kappa t)/\kappa$ with $\kappa^2=z^2/4-m$, interpreted continuously at zero. This bound is integrable at each fixed friction. Two scalar identities will be used, with $m,n>0$,

$$
\begin{aligned}
\int_0^\infty r_m(t)\,dt&=z/m,\\
\int_0^\infty r_m(t)r_n(t)\,dt
&=\frac z{m+n}+b(m,n)\frac{z}{z^2+\tau(m,n)},\\
b(m,n)&=\frac{2mn}{(m+n)^2},\qquad
\tau(m,n)=\frac{(m-n)^2}{2(m+n)} .
\end{aligned} \tag{2}
$$

The first follows by integrating the differential equation. For the second take independent oscillators and their product observable, whose autocorrelation is the product on the left. The two-coordinate Poisson equation in [the inverse theorem, equation (6)](InfiniteFriction.md) proves the identity.

## 3. The forward bound

A centered scalar polynomial of degree at most two means an element of the first two Gaussian chaoses. Write it as a linear term $Q(a)$ plus a quadratic term $J(K)$ for a symmetric kernel $K\in L^2(S^2,\rho^2)$. Normalize by

$$
J(u\otimes u)=(Q(u)^2-\|u\|^2)/\sqrt2
$$

and extend linearly and by isometry. For the latter assertion the Gaussian fourth moment identity gives the inner product $\langle u,v\rangle^2$ for two such tensors. Their span is dense by polarization. The mixed linear and quadratic correlations vanish by centered Gaussian symmetry. The same fourth moment formula at two times gives autocovariance

$$
\int_S a(s)^2 r_{m(s)}(t)\,d\rho(s)
+\int_{S^2}K(s,s')^2 r_{m(s)}(t)r_{m(s')}(t)\,d\rho^2 .
$$

The integrable bound gives the half-variance by integrating over positive time. By (2) the slope is strictly positive for nonzero observables and the measure is the pushforward of $b(m,n)K^2\,d\rho^2$ under $\tau$, where $m=m(s), n=m(s')$. Its mass is at most $\|K\|_2^2/2$, since $b\le1/2$. Equality to half the full variance forces $a=0$ and $K$ supported on pairs of equal stiffness. Applying this argument to all linear combinations proves the forward assertion and the necessity in the equality case. In particular a bounded stiffness spectrum forces bounded support of the measure.

## 4. A common Gaussian realization

Let $\sigma=\operatorname{tr}\Sigma$. Write $d\Sigma=R(t)R(t)^\top d\sigma(t)$ by taking the positive square root of the matrix density, which is positive semidefinite almost everywhere by testing rational vectors. Let $p$ be the output dimension. Partition $[0,\infty)$ into $I_j=[j,j+1)$, $j\ge0$. Fix a scale $L>1$ and on each band set

$$
m_j=L(j+1),\qquad n(t)=m_j+t+\sqrt{4m_jt+t^2}.
$$

Then $\tau(m_j,n(t))=t$. Moreover $1\le n(t)/m_j\le1+1/L+\sqrt{4/L+1/L^2}$ uniformly.

Use an independent Gaussian system per band. It consists of one standardized scalar coordinate $Q_j$ of stiffness $m_j$ and an independent family $Y_j$ on $L^2(I_j,\sigma;\mathbb R^p)$ with stiffness multiplication by $n(t)$. Take the vector observable with components

$$
f_i^{(2)}=\sum_j Q_j\,Y_j\left(R_{i,\cdot}(t)/\sqrt{b(m_j,n(t))}\right).
$$

This converges in $L^2$ since $b$ is bounded away from zero and $\sigma$ is finite. Covariances between bands vanish at all lags. Equations (2) now give exactly the measure $\Sigma$ and the slope and equal-time covariance

$$
A_L=\frac12\int(1/m_j+1/n(t))\,d\Sigma(t),
\qquad
C_L=\int b(m_j,n(t))^{-1}\,d\Sigma(t),
$$

where the index is taken from the band containing $t$. As $L\to\infty$, $A_L\to0$ and $C_L\to2M$ in matrix norm by the uniform ratio bound. For any prescribed $C\succ2M$ we can therefore ensure $A-A_L\succ0$ and $C-C_L\succ0$.

For any positive definite matrices $B,D$ one can supply slope $B$ and covariance $D$ by a linear observation of fresh coordinates. Diagonalize

$$
D^{-1/2}BD^{-1/2}=O\operatorname{diag}(1/\lambda_i)O^\top .
$$

Take the vector of independent standardized positions of stiffnesses $\lambda_i$ and multiply it by $D^{1/2}O$. The first identity in (2) gives the claim. Use $B=A-A_L$, $D=C-C_L$. This completes the realization, including the case $\Sigma=0$. For bounded support only finitely many bands are needed, hence the stiffnesses used are bounded.

For equality $C=2M$ with $\Sigma$ supported at zero and $M\succ0$, use independent products of two standardized coordinates of the same stiffness $\lambda_i$ per pair, and multiply the product vector by $C^{1/2}O$. Each product has variance one, mass $1/2$ at zero and slope $1/(2\lambda_i)$. Choose $O,\lambda_i$ by diagonalizing $C^{-1/2}AC^{-1/2}$ with these slopes as eigenvalues. This proves sufficiency.

For a scalar nonzero compactly supported measure with covariance free, take a single band covering the support and a single common stiffness $m$ in place of $m_j$. With the same $n(t)$ formula, $\tfrac12\int(1/m+1/n(t))\,d\Sigma(t)$ decreases continuously from infinity to zero as $m$ increases. Choose it equal to $A$. The quadratic product alone then suffices.

## 5. Uniform approximation at every friction

Keep the atom at zero. Put the mass below a small positive cutoff, excluding zero, at one positive point and similarly collect the tail above a large cutoff. Their combined trace can be made arbitrarily small. On the remaining compact subinterval of $(0,\infty)$ partition into intervals of logarithmic length at most $\delta$, moving each interval's mass to one of its points. These operations preserve $M$ and $\Sigma(\{0\})$.

For $k_z(t)=z^2/(z^2+t)$ one has $0\le k_z\le1$ and $|d k_z/d\log t|\le1/4$ uniformly. Thus the error in $zH(z)$ with $A$ unchanged is bounded in norm by the combined discarded-region trace plus $\delta\,\operatorname{tr} M/4$. The new measure has finite support, so Section 4 uses only finitely many coordinates, including for any fixed $C\succ2M$.

## Scope

The covariance cost is specific to Gaussian degree at most two. For example a unit-variance third Hermite polynomial in one unit-stiffness coordinate has mass $2/3$ by [the Hermite formula (10)](InfiniteFriction.md), exceeding half its variance. The oscillator construction gives an exact realization of the integrated response across frictions. Even its linear and quadratic pieces can have quite different instantaneous statistics from the original system.
