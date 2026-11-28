# Sharp Gaussian comparison for spherical Hanner deficits

Let \(d\ge2\), let \(U_1,\ldots,U_n\) be independent and uniform on \(S^{d-1}\), and set
\[
\Phi(x)=\mathbb E\left|\sum_i x_i^{1/p}U_i\right|^p,\qquad
\Psi(x)=\left(\sum_i x_i^{2/p}\right)^{p/2}.
\]
Take \(x\in(0,\infty)^n\) and
\[
p\in\big((0,\infty)\setminus\{2\}\big)\ \cup\ (2-d,0).
\]
For a real-valued function \(F\) on this domain, a finitely supported random vector \(X\) in the domain, and \(\sigma=\operatorname{sgn}((2-p)/p)\), write
\[
\Delta_F(X)=\sigma\big(\mathbb E F(X)-F(\mathbb EX)\big).
\]

**Theorem.** There is \(c_{p,d}>0\), independent of \(n\), such that \(\Delta_\Phi(X)\ge c_{p,d}\Delta_\Psi(X)\) for every \(X\). There is also a finite \(C_{p,d}\), independent of \(n\), such that
\[
c_{p,d}\Delta_\Psi(X)\ \le\ \Delta_\Phi(X)\ \le\ C_{p,d}\Delta_\Psi(X)
\tag{1}
\]
for every \(X\) if and only if \(p>3-d\). Failure at \(p\le3-d\) occurs for \(n=2\) with \(X\) an equal mixture of two points converging to \((1,1)\). When \(p>0\), these comparisons extend to nonnegative integrable \(X\).

The function \(\Psi\), up to the constant \(\mathbb E|G|^p\), is the same moment with \(U_i\) replaced by independent copies of the standard \(d\)-dimensional Gaussian \(G\). Thus (1) compares the two **deficits**, including arbitrarily near equality, and the constants do not degrade with the number of summands. In the complex case (\(d=2\)), the two-sided comparison holds for every \(p>1\), with both deficits identically zero when \(p=2\). The positive circle range below \(p=1\) admits the lower comparison and a genuinely different local behavior at cancellation.

**Sharp upper constant.** Let \(G_d\sim N(0,I_d/d)\). The optimal \(C_{p,d}\) in (1), taking the supremum over \(n\) and \(X\), is exactly \(\mathbb E|G_d|^p\) for \(p=4\) and for every \(p>4\) satisfying
\[
(p-4)^2+d(p-4)+2d-8\ge0.
\tag{9}
\]
In particular this holds for all \(d\ge4,\ p\ge4\).

## Proof

### 1. The normalized small-ball estimate

For \(Y=\sum_i \alpha_i U_i\), put \(A=\sum_i\alpha_i^2>0\). For every \(z\in\mathbb R^d\) and \(r>0\),
\[
\mathbb P\{|Y-z|\le r\sqrt A\}\le K_d r^{d-1}.
\tag{2}
\]
Normalize \(A=1\). Fix \(s_0\in(0,(d-1)/4)\). The radial characteristic function of \(U_1\), written \(\varphi_d(t)\) for \(t\ge0\), satisfies
\[
|\varphi_d(t)|\le (1+c_dt^2)^{-s_0}
\tag{3}
\]
for a sufficiently small \(c_d>0\). Indeed \(\varphi_d(t)=1-t^2/(2d)+O_d(t^4)\) near zero, \(|\varphi_d(t)|<1\) for all \(t>0\) because a coordinate of \(U_1\) has an interval of support, and \(|\varphi_d(t)|=O_d(t^{-(d-1)/2})\) at infinity by the Bessel formula for the sphere characteristic function. For the last step in combining these estimates, choose the large-\(t\) cutoff using the bound in (3) with \(c_d=1\), then decrease \(c_d\) to handle the compact region and zero.

Fix \(0<\eta<2s_0/d\). If some \(|\alpha_i|\ge\sqrt{\eta}\), condition on all other vectors. The corresponding event is contained in a chordal cap of radius at most \(2r/|\alpha_i|\) around any one point in its intersection with the sphere. Normalized cap area is at most \(C_d(r/|\alpha_i|)^{d-1}\), increased to a trivial bound for large \(r/|\alpha_i|\). If all \(w_i=\alpha_i^2\) are at most \(\eta\), concavity of \(w\mapsto\log(1+c_dw|t|^2)\) gives
\[
\left|\prod_i\varphi_d(|\alpha_i||t|)\right|
\le (1+c_d\eta |t|^2)^{-s_0/\eta}.
\]
The right side is integrable on \(\mathbb R^d\), so Fourier inversion bounds the density by a constant independent of the coefficients. This gives the stronger \(O_d(r^d)\) bound in this case for \(r\le1\), proving (2).

By integration of (2), for \(0<q<d-1\),
\[
\mathbb E|Y|^{-q}\le K_{q,d}A^{-q/2}.
\tag{4}
\]
For each \(q>0\), the standard positive moment bound \(\mathbb E|Y|^q\le K'_{q,d}A^{q/2}\) follows from a coordinate union bound and the exponential moment inequality \(\mathbb E e^{t\alpha_i U_{ij}}\le e^{t^2\alpha_i^2/2}\). The latter follows from symmetry, \(|U_{ij}|\le1\), and \(\cosh u\le e^{u^2/2}\). These arguments also allow arbitrary signs in the coefficients.

### 2. The wedge Hessian

At an interior point \(x\) and for a direction \(h\), use
\[
a_i=x_i^{1/p},\quad b_i=a_i^{1-p}h_i,\quad S=\sum_i a_iU_i,\quad
B=\sum_i b_iU_i,\quad A=|a|^2,\quad s=|S|^2,\quad Z=|S\wedge B|^2,
\qquad \beta=\frac{p-4}{2}.
\]
For \(\Phi_\epsilon(x)=\mathbb E(s+\epsilon)^{p/2}\), the spherical Hanner identity is
\[
\partial_h^2\Phi_\epsilon(x)=\frac{2-p}{p}\mathbb E
\left[(s+\epsilon)^\beta\left(\frac{p+d-2}{d-1}Z+\epsilon|B|^2\right)\right].
\tag{5}
\]
Here is a derivation. Put \(u_i=U_i\cdot S\), \(C_{ij}=U_i\cdot U_j\), \(G_{ij}=sC_{ij}-u_i u_j\), and \(D=\operatorname{diag}(a_i^{p-1})\). For a smooth radial potential \(f(s)\), differentiation gives
\[
p^2(D\nabla^2\mathbb E f(s)D)_{ij}
=\mathbb E[2f'(s)C_{ij}+4f''(s)u_iu_j
-2(p-1)\delta_{ij} f'(s)u_i/a_i].
\]
In the \(j\)th sphere, the tangential vector field \(C_{ij}S-u_jU_i\) has divergence \(a_j(d-1)C_{ij}\) for \(i\ne j\) and \(-(d-1)(u_j-a_j)\) for \(i=j\). To see this, write \(S=R+a_jU_j\). In the off-diagonal case the \(R\) term is a rotation field and the remaining term is \(-a_j\) times the gradient of \(C_{ij}\). In the diagonal case the field is the gradient of \(U_j\cdot R\). Its inner product with the spherical gradient of \(s\) is \(2a_jG_{ij}\) in both cases. Integrating the divergence of the field multiplied by \(f'(s)\) yields
\[
\mathbb E f'(s)C_{ij}=-2\mathbb E f''(s)G_{ij}/(d-1) \quad(i\ne j),
\qquad
\mathbb E f'(s)u_i/a_i=\mathbb E f'(s)+2\mathbb E f''(s)G_{ii}/(d-1).
\]
Using these identities and \(u_i u_j=s C_{ij}-G_{ij}\), the rescaled Hessian becomes
\[
\mathbb E\left[(2(2-p)f'+4sf'')C-\frac{4(d+p-2)}{d-1}f''G\right].
\]
Substituting \(f(s)=(s+\epsilon)^{p/2}\) and contracting with \(b\) gives (5), since \(b^{\mathsf T}Gb=Z\).

Direct differentiation of the Euclidean comparison function gives
\[
\partial_h^2\Psi(x)=\frac{2-p}{p} A^\beta Q,\qquad
Q=|a|^2|b|^2-(a\cdot b)^2.
\tag{6}
\]
Indeed, along the line in direction \(h\) one has \(A'=2(a\cdot b)/p\) and \(A''=2(2-p)|b|^2/p^2\) at the evaluation point.

### 3. Comparison of the curvature terms

Subtract the projection of \(b\) onto \(a\) to obtain \(b_\perp\), and write \(B_\perp=\sum_i(b_\perp)_i U_i\). Then \(Z=|S\wedge B_\perp|^2\le s|B_\perp|^2\). Expansion in the wedge pairs, independence and sign symmetry give
\[
\mathbb E Z=\frac{d-1}{d}Q,\qquad Q=A|b_\perp|^2.
\]
Indeed, the distinct wedge pairs have zero cross expectation, and \(\mathbb E|U_i\wedge U_j|^2=1-1/d\) for \(i\ne j\). When \(Q=0\), the wedge vanishes identically.

For an upper bound, use \(\mathbb E s^\beta Z\le \mathbb E s^{\beta+1}|B_\perp|^2\). If \(p\ge2\), positive moment bounds and Cauchy–Schwarz yield
\[
\mathbb E s^\beta Z\le K_{p,d} A^\beta Q.
\tag{7}
\]
If \(p<2\) and \(p>3-d\), choose \(r>1\) so that \(r(2-p)<d-1\), and let \(r'\) be its conjugate exponent. Apply Hölder with \(\mathbb E |S|^{-r(2-p)}\) from (4) and the \(2r'\)-moment of \(B_\perp\). This again gives (7).

For a lower bound, suppose \(Q>0\) and use the probability measure \(\nu\) with density \(Z/\mathbb EZ\). If \(\beta<0\), then
\[
\mathbb E[Zs]\le\mathbb E[s^2|B_\perp|^2]
\le (\mathbb E|S|^8)^{1/2}(\mathbb E|B_\perp|^4)^{1/2}\le K_d A Q .
\]
Jensen for \(u\mapsto u^\beta\) under \(\nu\) gives \(\mathbb E s^\beta Z\ge k_{p,d} A^\beta Q\), with the inequality valid also for an infinite left side. For \(\beta\ge0\), let \(k=(d-1)/(2d)\). Since
\[
\mathbb E[Z\mathbf1_{\{s\le kA\}}]\le kA\,\mathbb E|B_\perp|^2
=\tfrac12\mathbb EZ ,
\]
we have \(\mathbb E s^\beta Z\ge(kA)^\beta\mathbb EZ/2\). This proves
\[
\mathbb E s^\beta Z\ge k_{p,d} A^\beta Q
\tag{8}
\]
in all the stated ranges, including \(p>4\).

### 4. Jensen comparison and removal of the regularization

At a pair of positive inputs \(x,y\), the restriction of \(F\) to their line has Jensen deficit given by integrating its signed second derivative against a nonnegative piecewise linear kernel. More explicitly, for \(u(t)=F((1-t)x+ty)\) the kernel for \((1-\lambda)u(0)+\lambda u(1)-u(\lambda)\) is \(t(1-\lambda)\) on \([0,\lambda]\) and \(\lambda(1-t)\) on \([\lambda,1]\).

On such a segment \(\Phi_\epsilon\to\Phi\) pointwise. This follows from bounded convergence if \(p>0\), and monotone convergence and (4) if \(p<0\). For the lower comparison, apply Fatou to the nonnegative signed integrand from (5), dropping the term with \(\epsilon\), and then use (8) and (6). In this argument \(p+d-2>0\).

If \(p>3-d\), the segment has positive minimum of \(A\) and bounded deterministic coefficient norms. When \(p<2\), \(s^{\beta+1}\) times a constant dominates both \((s+\epsilon)^\beta Z\) and \(\epsilon(s+\epsilon)^\beta|B|^2\), since \(Z\le s|B|^2\) and \(\epsilon\le s+\epsilon\). This is integrable over the segment times the probability space by (4) with \(q=2-p\). When \(p\ge2\), both integrands are bounded on that product for \(0<\epsilon\le1\). The event \(s=0\) has probability zero at each segment point by (2). Dominated convergence therefore removes the regularization and sends the \(\epsilon\) term to zero. The upper curvature bound (7) and (6) give the upper Jensen comparison.

The two-point inequalities establish convexity of \(\sigma(\Phi-c_{p,d}\Psi)\) and, in the two-sided range, of \(\sigma(C_{p,d}\Psi-\Phi)\). This yields the inequalities for finitely supported \(X\). When \(p>0\), both functions extend continuously to the closed orthant and are positively homogeneous of degree one. They are bounded there by a constant times \(\sum_i x_i\) for fixed \(n,p,d\), by continuity on the simplex. Jensen for these convex combinations thus extends the inequalities to arbitrary integrable nonnegative \(X\).

### Sharp Gaussian bound by convexity in squared radii

Set \(q=p-4\). In the expectation \(\mathbb E[s^\beta Z]\), replace the directions with \(G_i\sim N(0,I_d/d)\) one at a time. For a particular \(i\), condition on all the other vectors and write \(S=R+a_i z\), \(B=T+b_i z\). The conditional integrand is
\[
f(R+a_i z),\qquad f(w)=|w|^q|w\wedge V|^2,\qquad V=T-\frac{b_i}{a_i}R.
\]
This rewriting uses \(B-\frac{b_i}{a_i}S=V\) and \(a_i>0\).

Put \(L(w)=|w\wedge V|^2\) and \(r=|w|\). The identities \(\Delta L=2(d-1)|V|^2\) and \(w\cdot\nabla L=2L\) give
\[
\Delta(r^q L)=q(q+d+2)r^{q-2}L+2(d-1)|V|^2 r^q,
\]
and a second differentiation yields
\[
\Delta^2 f=q(q+d)r^{q-2}
\left[(q+d+2)(q-2)\frac{L}{r^2}+4(d-1)|V|^2\right].
\]
This is nonnegative for \(q\ge2\). For \(0<q<2\), use \(L/r^2\le |V|^2\) and (9). The formulas extend distributionally across zero for \(q>0\). In the two integrations by parts \(f\) and \(\Delta f\) have respective orders \(O(r^{q+2})\) and \(O(r^q)\) and their gradients have one order less. Boundary contributions vanish since \(d+q-2>0\). For \(q=0\) the quadratic \(f=L\) has \(\Delta^2 f=0\).

For any smooth \(f\) with \(\Delta^2f\ge0\), its mean \(m_f(\rho)\) on a sphere of radius \(\rho\) centered at \(R\) is a convex function of \(\rho^2\). Indeed,
\[
\frac{m_f'(\rho)}{\rho}=\int_0^1 t^{d-1} m_{\Delta f}(t\rho)\,dt,
\]
by the divergence theorem, and \(m_{\Delta f}\) is nondecreasing by subharmonicity of \(\Delta f\). For the continuous \(f\) used here, apply the smooth argument after convolution with a nonnegative smooth approximate identity and pass to the pointwise limit of the sphere means. Its convexity in \(\rho^2\) therefore still holds.

Conditionally in the replacement step, \(G_i\) has law \(R_i U_i\) for an independent radial factor with \(\mathbb E R_i^2=1\). Jensen in the squared radius of \(R+a_iR_iU_i\) shows this replacement increases the expectation, with all expectations finite by the polynomial growth of \(f\). After replacing every direction, the Gaussian coefficient sums \(S_G=\sum_i a_iG_i\) and \(B_{G,\perp}=\sum_i (b_\perp)_i G_i\) are independent, because \(a\cdot b_\perp=0\). Conditionally on \(S_G\), the mean of \(|S_G\wedge B_{G,\perp}|^2\) is \(\frac{d-1}{d}|b_\perp|^2|S_G|^2\). Thus
\[
\mathbb E[s^\beta Z]\le \frac{d-1}{d}A^\beta Q\,\mathbb E|G_d|^{p-2}.
\]
The moment recursion \(\mathbb E|G_d|^p=(p+d-2)\mathbb E|G_d|^{p-2}/d\) and equations (5) and (6) give \(C_{p,d}=\mathbb E|G_d|^p\).

For optimality, take an even \(n\), \(a_i=n^{-1/2}\) for all \(i\), and \(b_i=n^{-1/2}\) on the first \(n/2\) indices and \(-n^{-1/2}\) on the rest. Then \(A=Q=1\). The joint distribution of \((S,B)\) tends to that of two independent copies of \(G_d\), by applying the multivariate central limit theorem to the two independent half-sums and taking their sum and difference. The positive moment bounds in Section 1 give uniform integrability for the continuous integrand \(s^\beta Z\). For each \(n\), Hessian ratios can be approached by symmetric two-point deficits at \(x_i=a_i^p\) in direction \(h_i=a_i^{p-1}b_i\). The unregularized Hessians exist here because \(p\ge4\) and \(w\mapsto |w|^p\) is twice continuously differentiable. The limiting ratio as \(n\to\infty\) is \(\mathbb E|G_d|^p\).

### 5. Sharpness at the cancellation threshold

Assume \(p\le3-d\) is in the stated ranges. Take \(n=2\), \(x_0=(1,1)\) and \(h=(1,-1)\). At the midpoint \(x_0\), \(a=(1,1)\), \(b=h\), and for \(v=U_1\cdot U_2\) we have
\[
s=2(1+v),\qquad Z=4(1-v^2).
\]
The density of \(v\) is proportional to \((1-v^2)^{(d-3)/2}\). Consequently \(\mathbb E[s^\beta Z]\) diverges precisely when the local integral of \((1+v)^{(p+d-5)/2}\) diverges, i.e. when \(p\le3-d\).

Let \(X_t\) put probability \(1/2\) on each of \(x_0+th\) and \(x_0-th\). The same segment formula with signs, followed by Fatou in \(\epsilon\), gives
\[
\frac{\Delta_\Phi(X_t)}{t^2}\ge
\frac{|2-p|(p+d-2)}{2|p|(d-1)}
\int_{-1}^{1}(1-|u|)\,\mathbb E[s^\beta Z]_{x_0+tu h}\,du .
\]
Now take \(t\downarrow0\). For almost every pair of directions the unregularized wedge integrand converges to its value at \(x_0\), because \(s(x_0)>0\) almost surely. Fatou on directions and \(u\) proves that the right side tends to infinity. By (6), \(\Delta_\Psi(X_t)/t^2\) tends to a finite strictly positive limit. This proves the claimed failure even arbitrarily close to equality.

## Consequences and status

For \(p>0\), the lower comparison gives a complete equality criterion for the many-function Hanner inequality on a probability space. For \(X=(|f_i|^p)_i\) the deficit vanishes exactly when the nonzero vectors \(X\) lie almost surely on a single ray. To see this, (6) shows that the Euclidean comparison is strict between any two nonproportional nonnegative points, using the union of their supports. For an independent copy \(X'\), the Euclidean Jensen gap dominates its expected two-point gap at \(X,X'\), by applying Jensen to \((X+X')/2\). Thus equality forces normalized nonzero vectors \(X/\sum_i X_i\) to be almost surely constant, and the converse follows from homogeneity. At \(p=4\), fourth-moment expansion gives the exact ratio \(1+2/d\) for all deficits.

Complete informal proof. The spherical wedge identity and the one-sided bound for \(p\le4\) were already present in the portfolio's spherical Riesz work. This argument adds the uniform upper bound and sharp threshold, the exact Gaussian constant in (9), and the lower bound for \(p>4\). The underlying Fourier estimates for sphere directions and the mean convexity implication of bisubharmonicity are classical. The closest located public works concern the sign of the Hanner inequality, the deficit from a Gaussian extremal moment at fixed coefficient norm, and bisubharmonic comparison for vector sums. Priority for the Jensen comparison remains provisional.

- [Jenkins and Tkocz, Complex Hanner’s inequality for many functions](https://par.nsf.gov/servlets/purl/10414688)
- [Khinchin inequalities for uniforms on spheres with a deficit](https://doi.org/10.1007/s00209-026-04016-5)
- [On a concentration inequality for sums of independent isotropic vectors](https://www.maths.tcd.ie/EMIS/journals/EJP-ECP/article/download/2063/2063-10572-1-PB.pdf)
- [Baernstein and Culverhouse, Majorization of sequences, sharp vector Khinchin inequalities, and bisubharmonic functions](https://doi.org/10.4064/sm152-3-3)
