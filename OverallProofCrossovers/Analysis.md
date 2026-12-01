# Spectral and discrete extensions of complex Hanner curvature

## 1. A Gram-matrix stability theorem for Hilbert-valued functions

**Theorem 1.** Let \(1<p<\infty\), \(p\ne2\), and let \(f_1,\ldots,f_n\) be functions in \(L^p(\mu;H)\) for a complex Hilbert space \(H\). Write \(\xi_i\) for independent uniform unit phases. Define
\[
\sigma=\operatorname{sgn}(2-p),\qquad
X_i(s)=\|f_i(s)\|^p,\qquad \Psi(x)=\left(\sum_i x_i^{2/p}\right)^{p/2},
\]
\[
 A(s)=\sum_i\|f_i(s)\|^2,\qquad
 Q(s)=\sum_{i<j}\left(\|f_i(s)\|^2\|f_j(s)\|^2-
                        |\langle f_i(s),f_j(s)\rangle|^2\right).
\]
An integrand \(A^{p/2-2}Q\) is taken to be zero when \(A=0\). Put
\[
 \mathcal D_\Psi=\sigma\left(\int\Psi(X(s))\,d\mu(s)
                   -\Psi\left(\int X(s)\,d\mu(s)\right)\right).
\]
There are positive constants \(c_p,C_p\), independent of \(n,H,\mu\), such that the signed Hanner deficit
\[
\mathcal D=\sigma\left(
 \mathbb E_\xi\left\|\sum_i\xi_i f_i\right\|_{L^p(\mu;H)}^p
 -\mathbb E_\xi\left|\sum_i\xi_i\|f_i\|_{L^p(\mu;H)}\right|^p
\right)
\]
satisfies
\[
 c_p\left(\mathcal D_\Psi+\int A(s)^{p/2-2}Q(s)\,d\mu(s)\right)
 \le \mathcal D
 \le C_p\left(\mathcal D_\Psi+\int A(s)^{p/2-2}Q(s)\,d\mu(s)\right).
\tag{1}
\]
The lower estimate also holds for \(p=1\). All-zero inputs give equality. When some input is nonzero, for \(1\le p<\infty\), \(p\ne2\), equality in the Hanner comparison requires and is implied by \(f_i(s)=\omega_i(s)\|f_i\|_{L^p(\mu;H)}v(s)\) almost everywhere for all nonzero inputs, for a common unit \(L^p\) function \(v\) and measurable unit phases \(\omega_i\). At \(p=2\) the deficit vanishes for every input. At \(p=1\) the pointwise angular gap has a universal upper estimate of order \(A^{1/2}(Q/A^2)\log(eA^2/Q)\), interpreted as zero when \(Q=0\). This logarithmic factor is sharp for two constant unit vectors.

### Proof

Write \(\Phi(x)=\mathbb E_\xi|\sum_i x_i^{1/p}\xi_i|^p\). We use the portfolio's scalar circle deficit comparison. It bounds the signed Jensen gap of \(\Phi\) above and below by \(p\)-dependent positive constants times the gap of \(\Psi\) when \(p>1\), and gives the lower bound at \(p=1\). For integrals over arbitrary measure spaces these comparisons follow from the probability version by using probability density proportional to \(\sum_i X_i(s)\) and dividing \(X\) by that density. Both functions are homogeneous of degree one, and all terms are finite for a finite family. The same scalar result supplies strictness of the \(\Psi\)-gap away from a single ray. [Spherical Hanner deficits](../Top50Crossovers/SphericalHannerDeficits.md)

First take fixed vectors \(v_i\in H\) and restrict to their finite-dimensional span. Let \(g\) be a standard complex Gaussian there, normalized so that each unit complex coordinate has squared absolute value of mean 1, and put \(Y_i=|\langle v_i,g\rangle|^p\). With \(c=\mathbb E|g_1|^p=\Gamma(1+p/2)\), Gaussian projection and phase invariance give
\[
\mathbb E_g\Phi(Y)=c\,\mathbb E_\xi\left\|\sum_i\xi_i v_i\right\|^p,\qquad
\Phi(\mathbb E_gY)=c\,\mathbb E_\xi\left|\sum_i\xi_i\|v_i\|\right|^p.
\]
If \(\lambda_j\) are the nonzero eigenvalues of \(M=\sum_i v_i v_i^*\), and \(E_j\) are independent mean-one exponentials, then
\[
\mathbb E_g\Psi(Y)=\mathbb E\left(\sum_j\lambda_j E_j\right)^\alpha,\qquad
\Psi(\mathbb E_gY)=c A^\alpha,\qquad
\alpha=p/2,\quad A=\operatorname{tr}M.
\]
Thus the angular Hanner deficit is comparable to the deviation of this exponential moment from its rank-one benchmark. The lower comparison remains valid at \(p=1\).

Here is a dimension-independent estimate for that deviation. Divide the \(\lambda_j\) by \(A>0\) and denote the resulting weights by \(t_j\). For \(f(u)=-\sigma u^\alpha\), a strictly convex function, let \(Y=\sum_jt_jE_j\). The exponential deviation divided by \(A^\alpha\) is \(\mathbb E[\sum_jt_j f(E_j)-f(Y)]\). By applying Jensen to the weighted mean of \((E_i+E_j)/2\), this is at least
\[
\sum_{i,j}t_i t_j\,
  \mathbb E\left[\frac{f(E_i)+f(E_j)}2-f\left(\frac{E_i+E_j}2\right)\right]
 = c_\alpha\left(1-\sum_jt_j^2\right),
\]
where \(c_\alpha>0\) is the two-independent-exponential comparison.

For the upper bound, if \(t_1=\max_jt_j\le1/2\), then \(1-\sum_jt_j^2\ge1/2\). The absolute moment deviation is bounded by a constant since both exponential moments lie between the rank-one moment and the moment at the mean 1. If \(t_1>1/2\), put \(\delta=1-t_1\) and write \(Y=(1-\delta)E_1+\delta Z\), where \(Z\) is an independent normalized exponential average of mean 1. The pure rank-one case \(\delta=0\) has zero deviation. When \(0<\alpha<1\), the mean value bound for the concave power gives
\[
 |Y^\alpha-E_1^\alpha|
 \le \alpha\,2^{1-\alpha}\delta\, E_1^{\alpha-1}(Z+E_1).
\]
This has expectation \(O_\alpha(\delta)\), since \(\alpha>0\) and \(Z\) is independent of \(E_1\). For \(\alpha>1\), the same bound with the larger endpoint derivative gives
\(\alpha\delta(Z+E_1)^\alpha\), whose expectation is \(O_\alpha(\delta)\) by Jensen for \(Z^\alpha\). Since \(\delta\le1-\sum_jt_j^2\), the upper bound follows. Finally
\[
A^2\left(1-\sum_jt_j^2\right)=A^2-\operatorname{tr}(M^2)=2Q
\]
for the \(Q\) of the fixed vectors. This gives both pointwise angular estimates when the scalar deficit comparison is two-sided.

Add and subtract \(\int\Phi(X(s))\,d\mu(s)\) in \(\mathcal D\). The first summand is the integral of the pointwise angular gap just bounded, and the second is the scalar profile gap \(\sigma(\int\Phi(X)-\Phi(\int X))\). This proves (1). Since \(Q\) is a sum of nonnegative Gram determinants, the angular term vanishes exactly when all nonzero vectors in each fiber are on the same complex line. The magnitude gap vanishes exactly when the nonzero magnitude vectors are on a single ray. Taken together these force the claimed representation, using any nonzero normalized input as \(v\). The phases are measurable by taking normalized inner products with \(v(s)\) where it is nonzero, and can be set to 1 elsewhere. Conversely the representation gives zero gap by pointwise phase invariance.

### The sharp logarithmic angular upper bound at \(p=1\)

For fixed vectors \(v_i\), normalize \(A=1\) and choose a unit principal eigenvector \(e\) of \(M=\sum_i v_i v_i^*\). Write \(v_i=a_ie+w_i\) with \(w_i\perp e\), and put \(\delta=\sum_i\|w_i\|^2=1-\max_j t_j\). If \(\delta=0\) the angular gap is zero. Also \(\delta\le 2Q\le2\delta\) by the bounds \(t_1^2\le\sum t_j^2\le t_1\) for \(t_1=\max_j t_j\). For \(\delta>1/2\) the gap is at most 1, by Cauchy–Schwarz and the unit second moment, so the asserted estimate follows. Assume \(0<\delta\le1/2\), and set \(R=|\sum_i a_i\xi_i|\) and \(W=\sum_i w_i\xi_i\). The scalar expected absolute sum is coordinatewise nondecreasing in the nonnegative amplitudes. For fixed other phases this is convex and even in a single amplitude, after taking expectation in that phase. Replacing \(|a_i|\) by the larger \(\|v_i\|\) therefore increases the scalar benchmark. The angular gap is consequently at most
\[
\mathbb E\left(\sqrt{R^2+\|W\|^2}-R\right)
\le \mathbb E\min(\|W\|,\|W\|^2/R).
\]

The center-uniform circle small-ball bound from the scalar deficit comparison gives \(\mathbb P(R\le r)\le C r\), since \(\sum_i|a_i|^2=1-\delta\ge1/2\). We also have
\[
\mathbb E\big[\|W\|^2\mathbf1_{\{R\le r\}}\big]\le C\delta r .
\tag{2}
\]
If one squared amplitude is at least \(1/8\), condition on the other phases and apply the circle cap bound to that term. Use \(\|W\|^2\le2(\|W_{-i}\|^2+\|w_i\|^2)\), whose right side is fixed under that conditioning and has expectation \(2\delta\). Otherwise split the indices into two groups each with amplitude energy at least \(1/8\), by accumulating the first group up to \(1/8\) with overshoot less than \(1/8\). Bound \(\|W\|^2\) by twice the sum of its two group contributions in squared norm. For each contribution condition on that group's phases, and apply the center-uniform small-ball bound to the other group. The expected squared norms of the two group contributions sum to \(\delta\), proving (2) in this case as well.

For \(R\le\sqrt\delta\), Cauchy–Schwarz using (2) and the unweighted bound gives \(\mathbb E[\|W\|\mathbf1_{\{R\le\sqrt\delta\}}]\le C\delta\). On each dyadic shell from \(\sqrt\delta\) to 1 the expectation of \(\|W\|^2/R\) is at most \(C\delta\) by (2), and above 1 it is at most \(\mathbb E\|W\|^2=\delta\). The sum is at most \(C\delta\log(e/\delta)\), as claimed after restoring scale and using \(2Q\asymp\delta\) in the normalization \(A=1\).

For sharpness choose constant unit vectors \(u,v\) with real inner product \(\rho\uparrow1\). Then \(\mathcal D_\Psi=0\) and \(Q=1-\rho^2\). Writing \(\delta=1-\rho\) and taking the relative phase near opposite alignment, the angular gap is
\[
\frac1{2\pi}\int_{-\pi}^{\pi}
  \left[\sqrt{2(1-(1-\delta)\cos t)}
          -\sqrt{2(1-\cos t)}\right]\,dt .
\]
For \(\sqrt{\delta}\le |t|\le1/2\), rationalizing the difference bounds it above and below by positive constants times \(\delta/|t|\), using \(1-\cos t\asymp t^2\). The contribution from \(|t|\le\sqrt{\delta}\) is \(O(\delta)\), by the bound \(O(\sqrt{\delta})\) on the integrand, and the part with \(|t|\ge1/2\) contributes \(O(\delta)\). Thus the gap has order \(\delta\log(1/\delta)\) while the proposed upper comparison is of order \(\delta\).

## 2. Exact Hanner concavity for sufficiently fine finite phase laws

**Theorem 2.** Fix \(p>2\). There is a number \(\eta_p>0\) such that the following holds for all \(n\). Let \(\zeta_i\) be independent centered complex random variables, each admitting a coupling to a uniform unit phase \(\xi_i\) with \(|\zeta_i-\xi_i|\le\eta_p\) almost surely. Put
\[
 F_\zeta(x)=\mathbb E\left|\sum_i x_i^{1/p}\zeta_i\right|^p
 \quad\text{on }[0,\infty)^n .
\]
The function \(F_\zeta\) is concave, with equality on a segment only when its nonzero endpoints are proportional. Its signed Jensen gap is comparable above and below to that of \(\Psi\) in Theorem 1, with constants depending only on \(p\). In particular this gives the exact Hanner direction for independent uniform \(m\)-th roots of unity when \(m\) is sufficiently large as a function of \(p\), for arbitrary numbers of functions whose pointwise phases belong to that cyclic group. Nonnegative functions are included for every such \(m\).

This assertion quantifies over all positive coefficient scales, including coefficients tending to zero and sums near cancellation. The phase directions of individual functions in the finite-law corollary are taken in its symmetry group so their pointwise phases can be absorbed into the random variables.

For \(p\ge3\), concavity for independent centrally symmetric complex laws already follows from Schechtman's Rademacher \(p\)-concavity. Average the absolute \(p\)-th powers of real projections over directions, and condition on the magnitudes of those projections to apply the sign inequality. The quantitative comparison here uses closeness to Haar, and the exact finite-root result also covers \(2<p<3\) and odd orders large enough. [Schechtman, Two Remarks on 1-Unconditional Basic Sequences](https://doi.org/10.1007/978-3-0348-9090-8_21)

### Proof

Let the independent coupling pairs satisfy \(|\zeta_i-\xi_i|\le\tau\le1\), and write \(f(z)=|z|^p\) on \(\mathbb C=\mathbb R^2\), with real Hessian \(H_f(z)\). It is continuous for \(p>2\). Set \(\gamma=\min(1,p-2)\). Homogeneity and differentiation away from zero give
\[
\|H_f(u)-H_f(v)\|
\le C_p|u-v|^\gamma(|u|+|v|)^{p-2-\gamma}.
\tag{3}
\]
Indeed, if the distance is at least one quarter of the summed lengths, use \(\|H_f(w)\|\le C_p|w|^{p-2}\) on each endpoint. Otherwise the segment between the points stays at a distance comparable to \(|u|+|v|\) from zero and the derivative is bounded by \(C_p(|u|+|v|)^{p-3}\). This also proves (3) for \(2<p<3\), since then \(|u-v|\le|u|+|v|\) allows the exponent \(p-2\).

For any coefficient list \(c\), sums of these centered independent bounded random vectors have \(L^s\) norms at most \(C_s\|c\|_2\) for \(s\ge1\). The sum of the coupled differences has norm at most \(C_s\tau\|c\|_2\), since the differences are also centered, independent, and bounded by \(\tau\). To justify these estimates apply the bounded-variable exponential moment bound to each real coordinate and integrate the resulting Gaussian tail. From (3) and Hölder, for \(S_z=\sum_i c_i\zeta_i\) and \(S_u=\sum_i c_i\xi_i\) one obtains
\[
\|H_f(S_z)-H_f(S_u)\|_{L^s}\le C_{p,s}\tau^\gamma\|c\|_2^{p-2},
\qquad
\|H_f(S_z)\|_{L^s}+\|H_f(S_u)\|_{L^s}\le C_{p,s}\|c\|_2^{p-2}.
\tag{3a}
\]

At an interior \(x\) and direction \(h\), write \(a_i=x_i^{1/p}\), \(b_i=a_i^{1-p}h_i\), and \(A=\|a\|_2^2\). For either random list \(Z\) put \(S=\sum_i a_i Z_i\), \(B=\sum_i b_i Z_i\) and \(S_{-i}=S-a_iZ_i\). Direct differentiation gives
\[
p^2\partial_h^2F_Z
=\mathbb E H_f(S)[B,B]
 -(p-1)\sum_i b_i^2
     \int_0^1 \mathbb E H_f(S_{-i}+t a_iZ_i)[Z_i,Z_i]\,dt .
\tag{4}
\]
For the integral term, the second derivative of \(a_i\) initially gives
\(-(p-1)b_i^2\mathbb E(\nabla f(S)\cdot Z_i)/a_i\).
Subtract \(\nabla f(S_{-i})\), whose expectation against \(Z_i\) vanishes by independence and centering. Integrate the gradient along the segment of length \(a_i Z_i\). This yields (4), including a uniform estimate when \(a_i\) is small.

For the first term in (4), (3a) controls the change in \(H_f(S)\) and the moment bounds control the change in the two copies of \(B\). For example, use \(L^2\) of the Hessian difference and \(L^4\) of each \(B\), and then \(L^2\) of \(H_f\), \(L^4\) of a difference of \(B\)'s, and \(L^4\) of the other \(B\). The result is bounded in absolute value by \(C_p\tau^\gamma A^{(p-2)/2}\|b\|_2^2\). For the integral term apply (3a) with \(c_j=a_j\) for \(j\ne i\) and \(c_i=ta_i\), so \(\|c\|_2^2\le A\). The two vectors in the bracket are bounded by 2 and their coupled change by \(\tau\). The same estimate follows after multiplying by \(b_i^2\), integrating, and summing. Hence
\[
|\partial_h^2(F_\zeta-\Phi)(x)|
 \le C_p\tau^\gamma A^{(p-2)/2}\|b_\perp\|_2^2,
\tag{5}
\]
where \(b_\perp\) is the projection of \(b\) on \(a^\perp\). This refinement holds because both functions in the difference are \(1\)-homogeneous in \(x\). Their Hessians vanish when paired with the radial vector \(x\), and replacing \(h_i\) by \(h_i-\lambda x_i\) replaces \(b_i\) by \(b_i-\lambda a_i\).

The circle Hessian bound already gives
\[
 c_p' A^{(p-2)/2}\|b_\perp\|_2^2
 \le -\partial_h^2\Phi(x)
 \le C_p' A^{(p-2)/2}\|b_\perp\|_2^2 .
\tag{6}
\]
This is the prior scalar deficit comparison differentiated at an interior point, since
\(-\partial_h^2\Psi=((p-2)/p)A^{(p-2)/2}\|b_\perp\|_2^2\).
Choose \(\eta_p\) so that the right side of (5) has coefficient at most \(c_p'/2\). The upper and lower bounds in (6) persist for \(F_\zeta\). Integrate the inequalities along a segment with the nonnegative Jensen kernel, then pass by continuity to the boundary. Equivalently the required differences with suitable multiples of \(\Psi\) have their asserted curvature. This proves the gap bounds for arbitrary integrable nonnegative vectors by Jensen, and strictness between nonzero nonproportional profiles follows from the strict \(\Psi\)-gap.

For a uniform \(m\)-th root, couple by rounding a uniform phase to its nearest root. The root law is centered for \(m\ge2\), the error is at most \(\pi/m\), and the pairs for different \(i\) are independent. For functions with phases in the same cyclic group, absorb their phases by invariance of the independent root laws, use \(x_i=|f_i|^p\), and apply the proved Jensen comparison. Thus a finite family of allowed phases gives an exact inequality, including arbitrarily close to equality.

These theorems have informal proofs. The scalar Hanner curvature and its Gaussian-profile comparison are inputs from the preceding work. [Jenkins and Tkocz, Complex Hanner's inequality for many functions](https://arxiv.org/abs/2207.09122) · [Spherical Hanner deficits](../Top50Crossovers/SphericalHannerDeficits.md)
