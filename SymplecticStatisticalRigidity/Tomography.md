# Identification and finite estimation in kime-phase tomography

Dinov’s Problem 4.11 asks which covariance-based symplectic diagnostics can be estimated from kime-phase tomography. Problem 3.18 specifies the relative-phase matrix $R_{jk}=\mathbb E e^{i(\Theta_j-\Theta_k)}$, the mean actions, and a multivariate calibrated convolution. These are distinct data models. The summary $R$ plus mean actions is insufficient even for arbitrarily angle-concentrated nonsingular Gaussian states. The complete joint phase law plus mean actions identifies every nonsingular Gaussian. If actions are synchronized with the angle measurements, a finite set of Fourier modes gives an exact identification criterion and finite-sample guarantees for general states. [Dinov, Problems 3.18 and 4.11](https://arxiv.org/html/2607.07851v1#S4.SS4) · [SOCR description of kime-phase tomography](https://www.socr.umich.edu/TCIU/HTMLs/TCIU_SK_Appendix03_KPT.html) · [Shen, Tao, Bakalov and Dinov’s APS contribution](https://meetings-archive.aps.org/smt/2026/mar-j45/6/)

Write $X_j=(p_j,q_j)$, $Z_j=p_j+iq_j=\sqrt{2J_j}\,e^{i\Theta_j}$, and $\Sigma=\operatorname{Cov}(X_1,\ldots,X_n)$. For a positive-definite covariance, the diagnostics are $u_j=\sqrt{\det\Sigma_{jj}}$, covariance-ellipsoid capacity $\pi\min_j\nu_j$, and the whole Williamson spectrum $\nu$. The ordering of the two coordinates in every block only changes the common orientation convention for the skew matrix and leaves these diagnostics unchanged. Independent rotations of the phase coordinates act by determinant-one orthogonal transformations on the two-planes, so all three diagnostics are rotation-gauge invariant.

## Gaussian states with identical relative-phase summaries

Fix $0<r<1$ and mean action $A>0$. For each $k>0$, take $X=s_k(b_k+G_1,kG_2)$ with independent standard Gaussian variables. The map
$$
 b\longmapsto
 \mathbb E\frac{b+G_1}{\sqrt{(b+G_1)^2+k^2G_2^2}}
$$
is continuous, strictly increasing, zero at $b=0$, and tends to 1 as $b\to+\infty$. The underlying integrand is strictly increasing whenever $G_2\ne0$, and bounded convergence gives the limits. Therefore a unique $b_k>0$ makes this mean equal to $r$. The sine moment is zero by reflection in the second coordinate. Choose
$$
 s_k^2=\frac{2A}{b_k^2+1+k^2}.
$$
The whole first phase moment is $r$, the mean action is $A$, and the within-mode uncertainty is $s_k^2 k$. This is positive for $k=1$ and tends to zero as $k\downarrow0$, by the upper bound $2Ak$. The phase can be arbitrarily concentrated in the circular sense, since $r$ is any prescribed number close to 1 and
$$
 \mathbb P(|\Theta|\ge\epsilon)\le \frac{1-r}{1-\cos\epsilon}
$$
on the principal angle interval. Independently pad with other Gaussian modes having fixed mean actions and first phase moments. Independence makes every off-diagonal $R_{jl}$ the product of the two first phase moments, one conjugated. All summaries are unchanged when $k$ varies. The covariance is block diagonal, so its Williamson eigenvalues are precisely the $u_j$. Choose the other blocks large enough that the varying mode sets the capacity for the two compared values of $k$. Thus all three diagnostics can separate two instances with the same summary.

Even the complete joint phase law and the complete separate action marginal can fail to identify the diagnostics for non-Gaussian states. Let $\Theta,\Theta'$ be independent uniform angles and let $U>0$ have mean 1 and a smooth positive density. Compare $J=U(1+\epsilon\cos2\Theta)$ with $J=U(1+\epsilon\cos2\Theta')$, with $0<\epsilon<1$. Both have the same separate angle and action laws. Both Cartesian means vanish by the half-turn symmetry, but the first Cartesian covariance is $\operatorname{diag}(1+\epsilon/2,1-\epsilon/2)$, and the second is $I$. Independent modes preserve the example in any dimension.

## Identification from complete phase data in the Gaussian model

For a nonsingular two-dimensional Gaussian $X_j$ of mean $\mu_j$, covariance $A_j$, and angle $\Theta_j$, the phase law yields every half-plane probability $\mathbb P(v^\top X_j>0)$. Its inverse standard-normal quantile is
$$
 h(v)=\frac{v^\top\mu_j}{\sqrt{v^\top A_jv}}\quad(v\ne0).
$$
When $\mu_j\ne0$, the zeros of $h$ give its orthogonal line, and the signs of $h$ give its oriented direction $m_j=\mu_j/\|\mu_j\|$. Away from the zero line, the shape $A_j/\|\mu_j\|^2$ follows from the quadratic form $(v^\top m_j/h(v))^2$. The mean action fixes the remaining scale by $2\mathbb E J_j=\|\mu_j\|^2+\operatorname{tr} A_j$.

When $\mu_j=0$, set $U_j=X_j/\|X_j\|$. The angular second moment $B_j=\mathbb E U_jU_j^\top$ obeys
$$
 B_j=\frac{A_j^{1/2}}{\operatorname{tr}A_j^{1/2}},
 \qquad A_j=2\mathbb E J_j\,\frac{B_j^2}{\operatorname{tr}B_j^2}.
$$
To check the first identity, diagonalize $A_j$ with standard deviations $a,b>0$. In that basis the off-diagonal angular moment vanishes by reflection, and the first diagonal moment is
$$
 \frac{2}{\pi}\int_0^\infty \frac{a^2}{(a^2+b^2t^2)(1+t^2)}\,dt
 =\frac{a}{a+b},
$$
by partial fractions, with the equal case obtained by continuity.

For Cartesian coordinate $a$ in mode $i$ and coordinate $b$ in mode $j$, their joint positive-sign probability is also measurable from the joint phase law. Given the standardized marginal means $h_a,h_b$, the latter probability is the bivariate standard normal CDF at $(h_a,h_b)$ with correlation $\rho$. It increases strictly with $\rho\in(-1,1)$, since its derivative is the positive bivariate density at $(h_a,h_b)$. The derivative identity follows by differentiating the density with respect to $\rho$ and observing that this is its mixed spatial derivative, then integrating over the lower rectangle. Thus every cross-mode Cartesian covariance is recovered. [Plackett’s normal-integral formula](https://doi.org/10.1093/biomet/41.3-4.351)

For local recovery it in fact suffices to take the half-plane probabilities at five fixed distinct projective directions, together with the angular second moment and mean action. If two nonzero means and two positive-definite forms give the same five quantiles, cross-multiplying their squares gives a homogeneous quartic vanishing at five distinct projective points. It vanishes identically. A real linear form cannot divide a positive-definite binary quadratic. Comparing the two squared linear factors therefore shows that the means are proportional, and the covariance forms have the square of that scaling. The signs make the proportionality positive, and the actions make it one. A centered mean is detected by all five quantiles being zero.

## A finite low-frequency experiment for centered Gaussians

Only the $2e_j$ and $e_j\pm e_k$ angular Fourier coefficients and mean actions are needed in the centered model. The former determine the local angular second moments above. The latter determine each matrix $T_{jk}=\mathbb E U_jU_k^\top$. For fixed local covariance blocks, let $K=\mathbb E X_jX_k^\top$ and consider $F(K)=\mathbb E\|X_j\|\|X_k\|$. Gaussian differentiation in the cross-covariance parameter gives $\nabla F=T_{jk}$. In two dimensions,
$$
 D^2F(K)[L,L]
 =\mathbb E\frac{(U_j^\perp{}^\top L U_k^\perp)^2}{\|X_j\|\|X_k\|}.
$$
Indeed the norm Hessian at nonzero $x$ is $u^\perp(u^\perp)^\top/\|x\|$, giving this identity by two differentiations. These weak second derivatives are locally integrable in dimension two, with no point mass at the origin. They can also be obtained by smoothing the norm and passing to the limit dominated by constants times $1/\|x\|$. A nonsingular joint Gaussian has positive density, so the displayed expectation is positive whenever the $2\times2$ matrix $L\ne0$. The admissible cross blocks form a convex domain, and integration along a segment proves injectivity. [Voigtlaender’s form of Price’s theorem](https://arxiv.org/abs/1710.03576)

On a fixed class $aI\preceq\Sigma\preceq bI$, with $0<a\le b$, this inverse is uniformly Lipschitz. The density on a Cartesian product of the two annuli $1\le\|x\|,\|y\|\le2$ is uniformly bounded below. In polar coordinates on those annuli the square of the bilinear form averages to $\|L\|_F^2/4$ over the two independent uniform angular variables. This gives a common positive Hessian lower bound. To compare different local blocks as well, interpolate all covariance blocks along the straight segment between the two covariance matrices. The cross-block contribution to $T_{jk}$, paired with their difference, retains that same positive lower bound along the segment. The local-block derivatives of $T_{jk}$ are bounded uniformly, by differentiating the Gaussian density and using uniform Gaussian tails. The local formula for $A_j$ is Lipschitz on trace-one positive semidefinite $B_j$, since $\operatorname{tr}(B_j^2)\ge1/2$. These facts give a common inverse Lipschitz constant for the entire moment map into the finite collection of $T_{jk},B_j,\mathbb E J_j$.

Consequently, if the calibrated torus-noise Fourier coefficients at those finite frequencies are nonzero, bounded empirical Fourier averages divided by their noise multipliers give $N^{-1/2}$ rates in each angle statistic. Mean actions have finite variance in the Gaussian class, so median-of-means gives the same order with logarithmic confidence factors. A minimum-discrepancy fit over the compact Gaussian class, or optimization to the same accuracy on an increasingly fine finite grid, gives a covariance estimate with the same rate for fixed dimension and calibrated multipliers. No Gaussian phase-density reconstruction is required. The finite collection of five half-plane statistics above also yields consistent estimates for noncentered laws on compact nonsingular Gaussian classes. For example, under convolution with all coefficients nonzero, approximate each half-plane indicator by a finite Fejér polynomial and estimate its Fourier coefficients. The bias tends to zero uniformly on the compact class because its angle densities are uniformly bounded. A cutoff increasing sufficiently slowly with sample size, using the known multipliers, makes the stochastic error tend to zero. Compactness and injectivity of the fixed finite statistic map give uniform consistency.

## Exactly which synchronized measurements suffice for arbitrary laws

Now suppose a repetition reports the action vector $J$ together with phased observations
$$
 Y_\ell=\Theta+\phi_\ell(J)+\varepsilon_\ell\pmod {2\pi},
 \qquad 1\le \ell\le K,
$$
where the shifts $\phi_\ell$ are known and the additive noises are independent of $(J,\Theta)$ and independent across times within a repetition. This includes known deterministic action-dependent rotations with actions constant along the observation window. Repetitions are independent. Define $\psi_\ell(k)=\mathbb E e^{ik\cdot\varepsilon_\ell}$, $S_\ell=\{k: \psi_\ell(k)\ne0\}$, and $S=S_1+\cdots+S_K$. This calibration is a concrete submodel of the torus convolution requested in Problem 3.18.

The relevant conditional phase Fourier moment at frequency $k$ can be recovered exactly when $k\in S$ over the class of arbitrary phase laws. If $k=\sum_\ell k_\ell$ with $k_\ell\in S_\ell$, use the conditional unbiased proxy
$$
 G_k=\prod_{\ell=1}^K
       \frac{e^{ik_\ell\cdot(Y_\ell-\phi_\ell(J))}}{\psi_\ell(k_\ell)}.
$$
Its conditional expectation given $(J,\Theta)$ is $e^{ik\cdot\Theta}$. If $k\notin S$, two latent phase densities $1$ and $1+\epsilon\cos(k\cdot\theta)$ relative to torus Haar measure induce the same observation law at any fixed action vector. Every observed joint Fourier coefficient agrees, by the frequency addition identity, and Fourier coefficients determine probability measures on the torus. The same counterexamples work with independent continuously distributed actions, because conditional observation laws agree. If noises are correlated with known joint law, use the support of their full joint Fourier coefficient instead of the criterion demanding a representation by individual nonzero multipliers. If the samples across times are unpaired, only the union of the individual supports is available from their marginal laws.

The necessary frequencies for general covariance recovery, up to signs and the always available zero frequency, are
$$
 {\cal K}_{\rm all}
 =\{ e_j,2e_j:1\le j\le n\}\ \cup\
   \{e_j-e_k,e_j+e_k:1\le j<k\le n\}.
$$
In fact
$$
 \mathbb E Z_j=\mathbb E[\sqrt{2J_j}\,e^{i\Theta_j}],\quad
 \mathbb E Z_j\overline Z_k
   =\mathbb E[2\sqrt{J_jJ_k}\,e^{i(\Theta_j-\Theta_k)}],\quad
 \mathbb E Z_j Z_k
   =\mathbb E[2\sqrt{J_jJ_k}\,e^{i(\Theta_j+\Theta_k)}].
$$
Applying the proxy to the three weights, then converting to real coordinates and subtracting products of means, reconstructs the covariance.

In the same model the exact universal identification criterion for all $u_j$ is availability of the local frequencies $e_j,2e_j$. The exact criterion for capacity or for the full symplectic spectrum is availability of all of ${\cal K}_{\rm all}$. To prove necessity, use the cosine counterexamples for each missing frequency and take independent common-scale actions, initially constant if desired. Under uniform phases the covariance is a scalar matrix. A perturbation at $e_j$ changes one coordinate mean without changing its uncentered second moments. A perturbation at $2e_j$ makes the two diagonal variances in that mode unequal while preserving their sum. Both change $u_j$ and the smallest symplectic eigenvalue. Perturbation at $e_j-e_k$ produces a cross block $cI_2$, so the two affected symplectic eigenvalues from baseline $bI_4$ become $b+c,b-c$. Perturbation at $e_j+e_k$ gives $c\operatorname{diag}(1,-1)$, so the two become $\sqrt{b^2-c^2},\sqrt{b^2-c^2}$, as seen by squaring the symplectic pencil or by a symplectic change of coordinates. In all examples the amplitude is small enough to keep the covariance strictly positive definite. Replacing constant actions by independent positive bounded random variables with the same mean leaves the pertinent covariance perturbations nonzero and leaves the equality of observation laws exact.

For finite samples choose one representation of each needed frequency and let $\gamma>0$ be the minimum over them of the modulus of the product of its noise multipliers. If $0\le J_j\le L$, every weighted proxy has modulus bounded by $\max(\sqrt{2L},2L)/\gamma$. Apply Hoeffding to the real and imaginary parts and a union bound to the $O(n^2)$ estimates. With probability at least $1-\delta$ all raw moment errors are at most a universal constant times
$$
 \frac{\max(\sqrt{2L},2L)}{\gamma}
 \sqrt{\frac{\log((n+1)/\delta)}{N}}.
$$
Multiplying the two estimated mean factors in the covariance costs at most a further factor depending only on $L$, for small enough error, and $\|D\|_2\le2n\max_{ab}|D_{ab}|$ for a covariance error matrix $D$. If only second moments of the weights are bounded, coordinate-wise median-of-means gives the analogous bound with those moment bounds instead of boundedness. Pairing can be essential. For example a noise density $1+\alpha\cos\theta$, $0<|\alpha|<1$, has no second harmonic. Two paired observations of a common angle recover the second harmonic through frequency $1+1$, while arbitrary many unpaired repeats do not.

## Error propagation and limits of an unspecified observation channel

For covariances $A,B\succ0$, their symplectic eigenvalues are the positive eigenvalues of the Hermitian matrices $iA^{1/2}\Omega A^{1/2}$ and $iB^{1/2}\Omega B^{1/2}$. The square-root difference solves $A^{1/2}X+XB^{1/2}=A-B$; the exponential integral for this Sylvester equation bounds $\|X\|$ by $\|A-B\|/(\sqrt{\lambda_{\min}A}+\sqrt{\lambda_{\min}B})$. Taking the difference of the Hermitian products and using Weyl's theorem gives
$$
 \max_j|\nu_j(A)-\nu_j(B)|
 \le
 \frac{\sqrt{\|A\|}+\sqrt{\|B\|}}
 {\sqrt{\lambda_{\min}A}+\sqrt{\lambda_{\min}B}}\|A-B\|.
$$
The same bound applied to each $2\times2$ covariance block controls $u_j$, and multiplying by $\pi$ controls capacity. One can ensure positive definiteness of the estimator by projecting onto a known spectrally bounded covariance class, or work on the event where the covariance error is smaller than half the minimum eigenvalue. [Bhatia and Jain on Williamson eigenvalues](https://arxiv.org/abs/1803.04647)

In the separate linear Gaussian trajectory model $Y_\ell=H_\ell X_0+\varepsilon_\ell$, a known deterministic linear evolution can be absorbed into $H_\ell$. With known joint noise covariance and independent noise, stack the time records from each repeat. The stacked observation matrix $H$ determines the covariance exactly if it has full column rank, since a left inverse undoes $H\Sigma H^\top$ after noise subtraction. If it has a nonzero kernel vector $v$, centered Gaussian covariances $I$ and $I+t vv^\top$ give identical trajectory laws. For $t>0$ their Williamson spectra differ since their determinants differ. Finite covariance estimation under full rank follows by applying the known left inverse to observations and using the same covariance perturbation inequalities, with constants including the inverse design strength.

No conclusion about identifiability follows from allowing an unspecified response ${\cal S}(t,\Theta)$ in an additive-noise model. For example a calibrated response that observes only the cosines of the phases is unchanged by reflecting the sign of one phase, even with synchronized actions. Reflecting one mode of a centered Gaussian covariance with two-mode cross block $cI_2$ changes it to $c\operatorname{diag}(1,-1)$. The distinct spectra computed above show that such a channel can hide capacity and the full spectrum even within the Gaussian class. Independent phase rotations cause the allowed gauge; independent reflections need extra calibration.

These are identification and finite estimation results for the stated statistical experiments. They make no assumption that a nonlinear evolution transports covariances by linear symplectic congruence.
