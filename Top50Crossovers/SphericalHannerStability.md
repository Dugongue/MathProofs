# Stability of the sharp Gaussian Hanner comparison

Let \(d\ge2\), \(p>4\), and \(q=p-4\). Suppose
\[
q^2+dq+2d-8>0 .
\tag{1}
\]
This holds for every \(p>4\) in dimensions \(d\ge4\). Let \(U_i\) be independent uniform unit sphere vectors in \(\mathbb R^d\), and let \(G_i\) be independent \(N(0,I_d/d)\) vectors. For \(a_i>0\) and \(b_i\in\mathbb R\) put
\[
A=\sum_i a_i^2,\quad \omega_{ij}=a_i b_j-a_j b_i,\quad
Q=\sum_{i<j}\omega_{ij}^2,\quad
\Lambda=\sum_{i<j}(a_i^2+a_j^2)\omega_{ij}^2.
\]
For a list \(Y=(Y_i)\) of vectors, write
\[
L(Y)=\left|\sum_i a_iY_i\right|^q
\left|\left(\sum_i a_iY_i\right)\wedge\left(\sum_i b_iY_i\right)\right|^2 .
\]

**Theorem.** There are constants \(0<c_{p,d}\le C_{p,d}<\infty\), independent of the number of summands, such that
\[
c_{p,d} A^{(q-2)/2}\Lambda
\ \le\ \mathbb E L(G)-\mathbb E L(U)
\ \le\ C_{p,d} A^{(q-2)/2}\Lambda .
\tag{2}
\]
Consequently, for \(Q>0\), the gap in the normalized sharp Hanner Hessian inequality is comparable to \(\Lambda/(AQ)\). If \(b_\perp\) is the orthogonal projection of \(b\) onto \(a^\perp\), then
\[
\frac{\Lambda}{AQ}
=\frac{\sum_i a_i^4}{A^2}
+\frac{\sum_i a_i^2(b_\perp)_i^2}{A\,|b_\perp|^2}.
\tag{3}
\]
In particular, the normalized spherical Hessian ratio approaches the sharp Gaussian value along a sequence of nonradial directions exactly when \(\max_i a_i^2/A\to0\). Equally weighted lists have gap of order \(1/n\) in every nonradial direction.

## Proof

### Moment estimates for mixed lists

For \(Y=\sum_j c_j Y_j\) with independent sphere or normalized Gaussian vectors, individually chosen from either law, write \(B=\sum_j c_j^2>0\). Then \(\mathbb E|Y|^2=B\), and for every \(r>0\) there is an upper bound \(\mathbb E|Y|^r\le C_{r,d}B^{r/2}\). This follows from the coordinate exponential moment bounds for both laws and a coordinate union bound. The estimates also hold for real coefficients of either sign.

The center-uniform small-ball estimate
\[
\sup_z\mathbb P(|Y-z|\le t\sqrt B)\le C_d t^{d-1}
\qquad(t>0)
\tag{4}
\]
extends from the pure sphere case to the mixed case. Normalize \(B=1\). Both radial characteristic functions admit a bound \((1+c|u|^2)^{-s}\) for some \(c,s>0\) depending only on \(d\), by the sphere characteristic function estimate and the Gaussian formula. If some \(c_j^2\ge\eta\) for a fixed sufficiently small \(\eta>0\), condition on all other summands and use the radius-\(t\) sphere cap bound or the bounded Gaussian density. Otherwise, concavity of \(\log(1+c w|u|^2)\) in \(w\) bounds the entire characteristic function by \((1+c\eta|u|^2)^{-s/\eta}\). With \(\eta<2s/d\), Fourier inversion gives a bounded density. This proves (4); integrating it gives
\[
\sup_z\mathbb E|Y-z|^{-r}\le C_{r,d} B^{-r/2},\qquad 0<r<d-1 .
\tag{5}
\]

### Quantifying one replacement

Telescope \(\mathbb E L(G)-\mathbb E L(U)\) by replacing one vector at a time. Fix the step at index \(i\). All other vectors \(Y_j\) are drawn independently from either of the two laws. Put
\[
R=\sum_{j\ne i}a_jY_j,\quad T=\sum_{j\ne i} b_jY_j,\quad V=T-\frac{b_i}{a_i}R,\quad
B_i=A-a_i^2,\quad C_i=\sum_{j\ne i}\omega_{ij}^2,\quad
\lambda=\frac{q-2}{2}.
\]
For \(f_V(w)=|w|^q|w\wedge V|^2\), put \(H(x)=\mathbb E f_V(R+\sqrt x\,U_i)\) for \(x\ge0\), with expectation over the other variables as well. This is the conditional replacement integrand because subtraction of \((b_i/a_i)(R+\sqrt x\,U_i)\) from the other wedge factor leaves \(V\). Write \(J=|G_i|^2\), sampled independently of all these variables. The replacement gain is \(\mathbb E H(a_i^2 J)-H(a_i^2)\) and \(\mathbb E J=1\).

Let \(r=|w|\) and \(M(w)=|w\wedge V|^2\). The two Laplacians give
\[
\Delta^2 f_V(w)=q(q+d)r^{q-2}
\left[(q+d+2)(q-2)\frac{M(w)}{r^2}+4(d-1)|V|^2\right].
\tag{6}
\]
For instance \(\Delta(r^q M)=q(q+d+2)r^{q-2}M+2(d-1)|V|^2r^q\), from \(\Delta M=2(d-1)|V|^2\) and the homogeneity of \(M\). The formula for the second Laplacian holds distributionally, since the orders of \(f_V,\nabla f_V,\Delta f_V,\nabla\Delta f_V\) at zero are respectively \(q+2,q+1,q,q-1\) and \(d+q-2>0\). Under (1), (6) is bounded above and below by positive constants times \(|V|^2 r^{2\lambda}\). For \(q<2\), the lower bound uses \(M(w)/r^2\le|V|^2\) and \(4(d-1)-(q+d+2)(2-q)=q^2+dq+2d-8\).

To justify differentiation of spherical means, regularize \(f_V\) in \(w\) by convolution with a nonnegative smooth even probability density supported in \(|w|\le\epsilon\), and call the corresponding expectation \(H_\epsilon(x)\). Let \(E_\epsilon\) be independent with that density. For \(x>0\), direct use of the spherical mean identity twice gives
\[
H_\epsilon''(x)=\tfrac14\int_0^1\!\!\int_0^1
t^{d+1}u^{d-1}\,
\mathbb E\big[\Delta^2f_V(R+tu\sqrt{x}\,U_i+E_\epsilon)\big]\,du\,dt .
\tag{7}
\]
For a smooth \(g\), the identity used is \(\frac{d}{dx}\mathbb E g(R+\sqrt x\,U_i)=\frac12\int_0^1 t^{d-1}\mathbb E\Delta g(R+t\sqrt x\,U_i)\,dt\). It follows by the divergence theorem. Differentiation under the other expectations is justified for fixed \(\epsilon>0\) by polynomial growth of the smoothed derivatives and all positive moments of \(R,V\). Equation (7) is nonnegative, so \(H_\epsilon\) is convex and continuous down to \(x=0\).

For \(a_i^2/2\le x\le a_i^2\) and \(\epsilon\le a_i\), the lower bound in (6) and (7) give
\[
H_\epsilon''(x)\ge c_{p,d}\mathbb E\big[|V|^2(|R|^2+a_i^2)^\lambda\big].
\tag{8}
\]
For \(\lambda<0\), condition on \(R,V,E_\epsilon,t,u\) and apply Jensen to the convex decreasing function \(v^\lambda\) of the squared norm. Its mean input is \(|R+E_\epsilon|^2+t^2u^2 x\le3(|R|^2+a_i^2)\). For \(\lambda\ge0\) restrict \(t,u\) to \([1/2,1]\). Symmetry of \(E_\epsilon\) gives probability at least one half that \(|R+E_\epsilon|\ge |R|\), and conditionally on \(R+E_\epsilon\), symmetry of \(U_i\) gives probability at least one half that the squared norm is at least \(|R+E_\epsilon|^2+t^2u^2x\). This yields (8), including \(\lambda=0\).

The expectation on the right of (8) is at least \(c_{p,d} A^\lambda C_i/a_i^2\). For \(C_i=0\) the vector \(V\) vanishes. Otherwise, \(\mathbb E|V|^2=C_i/a_i^2\). When \(\lambda<0\), use Jensen under the probability measure tilted by \(|V|^2/\mathbb E|V|^2\). Cauchy–Schwarz and the fourth-moment bounds show that the tilted mean of \(|R|^2+a_i^2\) is at most a constant times \(A\). When \(\lambda\ge0\) and \(a_i^2\ge A/2\), the lower bound is immediate. In the remaining case \(B_i>A/2\), (4) and Cauchy–Schwarz give
\[
\mathbb E[|V|^2\mathbf 1_{\{|R|^2\le\delta A\}}]
\le C_d (C_i/a_i^2)\delta^{(d-1)/4}.
\]
Choose a fixed sufficiently small \(\delta>0\) to leave at least half the tilted mass outside this event.

On \(J\in[1/2,3/4]\), Taylor's integral formula around \(a_i^2\) shows that the difference from the tangent line is at least the lower bound in (8) times \(a_i^4/32\). Elsewhere, convexity gives a nonnegative difference from that line. The event has strictly positive Gaussian probability and the linear term cancels in expectation since \(\mathbb EJ=1\). This proves a lower bound \(c_{p,d} A^\lambda a_i^2 C_i\) for the replacement step, uniformly in \(\epsilon\le a_i\). The functions \(H_\epsilon\) in the gain converge to \(H\), by the continuity of \(f_V\) and dominated convergence using polynomial growth at the Gaussian \(J\). Summing all steps gives the lower bound in (2), since \(\sum_i a_i^2 C_i=\Lambda\).

### Upper bound for the sum of replacements

If some \(a_i^2\ge A/2\), then \(\Lambda\ge A Q/4\). Indeed, computing \(C_i\) with \(b_\perp\) gives \(C_i=a_i^2|b_\perp|^2+A(b_\perp)_i^2\ge a_i^2 Q/A\). Also \(\mathbb E L(G)\) is a constant depending only on \(p,d\) times \(A^{q/2}Q\), by independence of the Gaussian sums with coefficient vectors \(a\) and \(b_\perp\). Thus the upper bound in (2) follows from \(\mathbb E L(U)\ge0\).

Suppose every \(a_i^2<A/2\). For \(\lambda\ge0\), the upper bound in (6), (7), and the positive moment estimates give
\[
H_\epsilon''(x)\le C_{p,d} (A+x)^\lambda C_i/a_i^2
\quad(x>0,\ \epsilon^2\le A).
\]
Indeed, Cauchy–Schwarz bounds the \(|V|^2\) factor by its fourth moment, and \(R+tu\sqrt x\,U_i\) has coefficients with total squared mass at most \(A+x\). The added convolution noise has norm at most \(\sqrt A\). For \(\lambda<0\), choose \(r>1\) such that \(r(2-q)<d-1\). This is possible under (1), since it is automatic when \(d\ge3\), and (1) implies \(q>\sqrt5-1>1\) when \(d=2\). Hölder and (5) yield
\[
H_\epsilon''(x)\le C_{p,d} A^\lambda C_i/a_i^2 .
\]
To use (5), condition on the shift \(tu\sqrt{x}U_i+E_\epsilon\), which is independent of \(R\), and use \(B_i>A/2\). The conjugate positive moment of \(V\) is bounded using the mixed moment estimate, without requiring independence of \(R\) and \(V\).

Taylor's formula along the interval from \(a_i^2\) to \(a_i^2 J\) now bounds the expected remainder by \(C_{p,d} A^\lambda a_i^2 C_i\). In the case \(\lambda\ge0\), use the finite Gaussian radial moment \(\mathbb E[(J-1)^2(2+J)^\lambda]\) to bound the upper-curvature factor along the whole interval. In the case \(\lambda<0\), use \(\mathbb E(J-1)^2<\infty\). Let \(\epsilon\downarrow0\) as before and add the estimates. This proves (2). The displayed formula for \(C_i\) also proves (3).

## Global Jensen near-extremizers

Define \(\Phi(x)=\mathbb E|\sum_i x_i^{1/p}U_i|^p\) and \(\Psi(x)=(\sum_i x_i^{2/p})^{p/2}\) on the positive orthant. For a finitely supported positive random vector \(X\) write \(\Delta_F=F(\mathbb EX)-\mathbb E F(X)\). Put \(m_{p,d}=\mathbb E|G_1|^p\). For each sample \(X\), evaluate \(a_i=x_i^{1/p}\) and \(b_i=a_i^{1-p}h_i\) along \(x=\mathbb EX+t h\), \(h=X-\mathbb EX\), for \(0\le t\le1\). Assume \(\Delta_\Psi>0\). Let \(\Pi\) be the probability measure on the sample and segment parameter obtained by weighting the product of the sampling measure and \(dt\) by \((1-t) A^{q/2} Q\) and normalizing. Then
\[
m_{p,d}-\frac{\Delta_\Phi}{\Delta_\Psi}
\ \asymp_{p,d}\ \mathbb E_\Pi\frac{\Lambda}{A Q}.
\tag{9}
\]
Here the quotient on \(Q=0\) can be set to zero. Indeed, the spherical Hessian identity gives
\[
-\partial_h^2\Phi=\frac{p-2}{p}\frac{p+d-2}{d-1}\mathbb E L(U),\qquad
-\partial_h^2\Psi=\frac{p-2}{p} A^{q/2}Q .
\]
The corresponding Gaussian wedge expectation is \(\frac{d-1}{p+d-2}m_{p,d}A^{q/2}Q\), by Gaussian independence after projecting \(b\) and the radial moment recursion. Taylor's integral formula centered at \(\mathbb EX\) removes the linear term under expectation, so (9) follows pointwise from (2).

Consequently the global ratio approaches \(m_{p,d}\) along a sequence of nonzero deficits exactly when \(M=\max_i a_i^2/A\) tends to zero in probability under the corresponding measures \(\Pi\). This follows from \(M^2\le\Lambda/(AQ)\le2M\). In particular the upper bound is strict whenever \(\Delta_\Psi>0\) for a finitely supported \(X\). The Gaussian value is attained in the limit by diffuse coefficient sequences, as also follows by applying (2) with equal \(a_i\) and then approximating the Hessian ratio by symmetric two-point deficits.

## The endpoint of the squared-radius condition

The local and global near-extremizer criteria also hold when \(q>0\) and \(q^2+dq+2d-8=0\). In this case the upper bound in (2) still applies, and the lower bound becomes
\[
\mathbb E L(G)-\mathbb E L(U)\ge c_{p,d}A^{(q-4)/2}\Lambda_2,\qquad
\Lambda_2=\sum_{i<j}(a_i^4+a_j^4)\omega_{ij}^2 .
\tag{10}
\]
Indeed, the endpoint has \(0<q<2\), and (6) is a positive constant times \(|w|^{q-4}(w\cdot V)^2\). Its nonnegativity and upper estimate remain valid, as does the negative moment requirement in the upper-bound proof. For the lower bound take \(a_i^2/2\le x\le a_i^2\), \(\epsilon\le a_i\), and \(t,u\in[1/2,1]\). Set \(\rho=tu\sqrt{x}\) and \(w=R+\rho U_i+E_\epsilon\). The bound \(|w|^2\le C(|R|^2+a_i^2)\) bounds the negative power \(|w|^{q-4}\) from below. Conditionally on \(R,V,E_\epsilon\), the mean of \((w\cdot V)^2\) is at least \(\rho^2|V|^2/d\). Thus (7) gives
\[
H_\epsilon''(x)\ge c_{p,d}a_i^2\mathbb E\big[|V|^2(|R|^2+a_i^2)^{(q-4)/2}\big]
\ge c_{p,d}A^{(q-4)/2} C_i .
\]
The second inequality uses Jensen for the negative power under the \(|V|^2\)-tilted measure as before. Taylor's formula on \(J\in[1/2,3/4]\), followed by convergence and summation, gives (10).

Since \(C_i\ge a_i^2 Q/A\), we have \(\Lambda_2/(A^2 Q)\ge M^3\). The normalized gap is therefore between a positive constant times \(M^3\) and a constant times \(M\) at the endpoint. Integrating against \(\Pi\) gives the same global criterion.

## Scope and verification

Complete informal proof. Sharp-order two-sided stability is proved in the strict range (1), with the same near-extremizer classification at its endpoint. The previous sharp upper bound uses the same squared-radius comparison without quantifying its increments. The closest public literature estimates the gap between an individual sphere-sum moment and its Gaussian comparison, at fixed coefficient \(\ell^2\) norm. Priority for the directional and Jensen stability results remains provisional. No Lean verification is claimed.

- [Sharp Gaussian comparison for spherical Hanner deficits](SphericalHannerDeficits.md)
- [Khinchin inequalities for uniforms on spheres with a deficit](https://doi.org/10.1007/s00209-026-04016-5)
- [Baernstein and Culverhouse, Majorization of sequences, sharp vector Khinchin inequalities, and bisubharmonic functions](https://doi.org/10.4064/sm152-3-3)
