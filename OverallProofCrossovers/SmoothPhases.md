# The reverse Hanner inequality under smooth angular perturbations

**Theorem.** Fix \(1<p<2\) and \(M<\infty\). There exists \(\tau_{p,M}>0\) with the following property, uniformly in \(n\). For independent centered random unit phases \(Z_i\), assume that the angular densities with respect to normalized circle measure have \(C^1\) norm at most \(M\). Suppose each \(Z_i\) couples to a Haar phase \(U_i\) within distance \(\tau_{p,M}\) almost surely. Then
\[
F_Z(x)=\mathbb E\left|\sum_i x_i^{1/p}Z_i\right|^p
\]
is convex on the nonnegative orthant. Its Jensen deficit is bounded above and below by positive multiples, depending on \(p,M\) alone, of the deficit of \(\Psi(x)=(\sum_i x_i^{2/p})^{p/2}\). In particular the reverse Hanner comparison is exact for nonnegative \(L^p\) functions for all such laws, and for complex functions whose individual pointwise phases preserve the corresponding laws. Equality of nonzero magnitude profiles is exactly equality along a common ray.

This result allows nonidentical smooth anisotropic laws. For example one can use angular densities \(1+\varepsilon_i\cos(m_i\theta)\) with \(m_i\ge2\), uniformly bounded \(C^1\) norms, and sufficiently small \(\sup_i|\varepsilon_i|\). They are centered by Fourier orthogonality. The monotone angular quantile coupling has distance \(O(|\varepsilon_i|)\) from Haar, and all \(m_i\)-th roots preserve the \(i\)-th law.

## A uniform small-ball bound

There is a constant depending only on \(M\) such that any independent list of these phases, allowing Haar laws for some entries, satisfies
\[
\mathbb P\left(\left|\sum_i c_i Z_i-v\right|\le r\|c\|_2\right)
\le C_M r
\qquad(r>0,\ v\in\mathbb C,\ c\ne0).
\tag{1}
\]
Normalize \(\|c\|_2=1\). For a single phase, let \(\varphi(t)\) be its characteristic function on \(\mathbb R^2\). Uniformly in the admissible laws and directions \(t/|t|\), for any fixed \(0<s_0<1/4\) there is \(c_0>0\) such that
\[
|\varphi(t)|\le (1+c_0|t|^2)^{-s_0}.
\tag{2}
\]
Near zero this follows from the uniform positive lower bound on coordinate variances and boundedness. One way to see the variance bound is to take the compact closure of the admissible densities in the uniform norm, using the shared Lipschitz bound. Every density in the closure is nonnegative, continuous, and has integral one, so it is positive on an open arc. Projection onto any direction is nonconstant on that arc. Thus each variance is positive and compactness gives a positive minimum. Applying the quadratic Taylor bound to the characteristic function of the difference of two independent copies then gives \(1-|\varphi(t)|^2\gtrsim_M |t|^2\) near zero. On compact annuli, the same compactness gives a uniform bound strictly below one. An open arc of positive density rules out the projection being constant modulo a fixed nonzero period.

At infinity \(|\varphi(t)|\le C_M|t|^{-1/2}\). Write the integral as an angular integral against \(e^{i|t|\cos\theta}\), shifting the density for the direction of \(t\). Exclude arcs of total length \(O(|t|^{-1/2})\) around \(0,\pi\). Their integral is of that order. Integrating by parts elsewhere with the derivative \(-i|t|\sin\theta\), the boundary terms are \(O_M(|t|^{-1/2})\). The absolute integrals of the derivatives of \(\rho(\theta)/\sin\theta\) on the remaining arcs are \(O_M(|t|^{1/2})\), using the \(C^1\) bound and the integral of \(|\sin\theta|^{-2}\) outside the small arcs. Dividing by \(|t|\) gives the claimed decay. Combining these three ranges proves (2), by choosing \(c_0\) sufficiently small.

If \(|c_i|\ge\sqrt{\varepsilon_0}\) for any \(i\), condition on the other phases and bound the probability by the angular measure of a chordal cap of radius \(2r/|c_i|\), times the uniform density bound. This is \(O_{M,\varepsilon_0}(r)\). Otherwise write \(w_i=|c_i|^2\le\varepsilon_0\). From concavity of \(\log(1+c_0w|t|^2)\) in \(w\) and (2), the characteristic function of the sum is bounded by
\[
(1+c_0\varepsilon_0 |t|^2)^{-s_0/\varepsilon_0}.
\]
Choose \(0<\varepsilon_0<s_0\). This bound is integrable on \(\mathbb R^2\) and Fourier inversion gives a uniformly bounded density, implying the stronger \(O_M(r^2)\) estimate for \(0<r<1\) in this case. This proves (1).

## Comparing singular Hessians

Let \(f(z)=|z|^p\) and \(\beta=2-p\in(0,1)\). On \(z\ne0\), its real Hessian \(H(z)\) obeys \(\|H(z)\|\le C_p|z|^{-\beta}\) and \(\|\nabla H(z)\|\le C_p|z|^{-\beta-1}\). Choose \(u>1\) with \(\beta u<1\). For normalized coefficients \(\|c\|_2=1\), either circle sum \(S=\sum_i c_i Z_i\) or \(S=\sum_i c_iU_i\) satisfies
\[
\|H(S)\|_{L^u}\le C_{p,M,u},\qquad
\|H(S)\mathbf1_{\{|S|\le\delta\}}\|_{L^u}
 \le C_{p,M,u}\delta^{1/u-\beta}\quad(0<\delta<1).
\tag{3}
\]
This follows by integrating (1), which also shows every such sum is nonzero almost surely. Let \(H_\delta\) be the Hessian multiplied by a smooth radial cutoff, zero on \(|z|\le\delta/2\) and unchanged on \(|z|\ge\delta\). It is Lipschitz with constant \(O_p(\delta^{-\beta-1})\). The independent coupled differences \((Z_i-U_i)\) are centered and bounded by \(\tau\). Their normalized sum has \(L^u\) norm \(O_u(\tau)\), by a bounded-variable exponential moment bound in each real coordinate. Cutting off both Hessians and using (3) now gives
\[
\|H(\textstyle\sum c_i Z_i)-H(\textstyle\sum c_iU_i)\|_{L^u}
\le C_{p,M,u}(\delta^{1/u-\beta}+\tau\delta^{-\beta-1}).
\]
Taking \(\delta=\tau^{1/(2(\beta+1))}\) gives a bound \(\omega_{p,M}(\tau)\to0\). For general nonzero coefficients, homogeneity multiplies these \(L^u\) estimates by \(\|c\|_2^{p-2}\).

Use the centered Hessian identity (4) of [Analysis.md](Analysis.md), first for the smooth regularizations \(f_\epsilon(z)=(|z|^2+\epsilon)^{p/2}\). The same identity holds for \(f\) on the positive coefficient orthant. To justify this, the regularized Hessian is dominated by \(C_p|z|^{-\beta}\) off zero. Estimates (3) give uniform \(L^u\) convergence on compact interior sets by first removing a uniform neighborhood of zero. In each diagonal integral the coefficient list \(c(t)\) has entries \(a_j\) for \(j\ne i\) and \(ta_i\) for \(j=i\), where \(a_j=x_j^{1/p}\) and \(A=\sum a_j^2\). It satisfies
\[
\|c(t)\|_2^{p-2}\le t^{p-2} A^{(p-2)/2}\qquad(t>0).
\]
The right side is integrable in \(t\) since \(p>1\). Split the diagonal integrals at any small positive \(t\), using this majorant on the initial interval and the uniform convergence above on the rest. This gives local uniform convergence of Hessians, along with local uniform convergence of the regularized functions. Integration on short coordinate segments gives the claimed Hessian identity for \(F_Z\) and for the Haar case.

In the first term of the identity, apply Hölder with \(u,u/(u-1)\) to the Hessian difference and the products of the two copies of \(B=\sum_i b_i Z_i\), with \(b_i=a_i^{1-p}h_i\). The bounded-variable moment inequalities control every needed moment of \(B\) and its counterpart for \(U_i\), and give an additional factor \(O_p(\tau)\) when taking their difference. In each diagonal term, use the preceding singular-Hessian perturbation estimate with \(c(t)\), multiply by \(b_i^2\), and integrate the same \(t^{p-2}\) bound. Taking the norm of \(Z_i\) and \(U_i\) equal to 1 controls their occurrence in the two Hessian arguments. Consequently
\[
|\partial_h^2(F_Z-\Phi)(x)|
\le C_{p,M}\big(\omega_{p,M}(\tau)+\tau\big)
        A^{(p-2)/2}\|b_\perp\|_2^2 ,
\]
where \(\Phi\) is the Haar moment and \(b_\perp\) is the projection to \(a^\perp\). Homogeneity permits replacement of \(b\) by \(b_\perp\), as in [Analysis.md](Analysis.md).

The scalar circle Hessian comparison gives
\[
c_p A^{(p-2)/2}\|b_\perp\|_2^2
 \le \partial_h^2\Phi(x)
 \le C_p A^{(p-2)/2}\|b_\perp\|_2^2 .
\]
Choose \(\tau_{p,M}\) so that the perturbation coefficient is smaller than \(c_p/2\). The inequalities then persist with positive constants for \(F_Z\). Integration along segments, continuity at the boundary, and homogeneity give the two-sided Jensen deficit comparison for all integrable nonnegative profiles. The strict rays and the stated reverse Hanner inequalities follow as in [Analysis.md](Analysis.md). [Scalar circle deficit comparison](../Top50Crossovers/SphericalHannerDeficits.md)

This theorem has an informal proof.
