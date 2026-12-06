# Heat integrals on spherical quotients and isoparametric leaves

Written proofs, December 5, 2026. The results use classical heat-kernel and Cartan–Münzner theory. The proofs have received no Lean kernel check or external review.

## Spherical quotients and the fixed-time inverse problem

Use the heat kernel \(k_t\) of \(e^{t\Delta}\), with respect to Riemannian volume. For a unit-speed primitive closed geodesic \(G\) of length \(L\) based at \(x\), the datum is
\[
I_t(G,x)=\int_0^L k_t(x,G(s))\,ds.
\]
The record is the set of values over all primitive closed geodesics and basepoints. This is the unnormalized period in [Mohades, §6](https://arxiv.org/html/2611.29403v1#S6).

**Theorem.** Fix \(n\ge 2\) and \(t>0\). Among round spherical space forms of dimension \(n\), the record is a singleton precisely for a sphere or real projective space. In these cases its value determines the radius. A sphere and real projective space with the same radius give the same record for every \(t>0\), even if iterated geodesics are included. This answers the general invertibility question in Mohades Open Problem 6.3 negatively and its round sphere scale question positively.

**Quotients.** Write \(M=S_R^n/\Gamma\), where \(\Gamma\le O(n+1)\) is finite and acts freely. For a great circle \(C\) and \(x\in C\), put \(H=\operatorname{Stab}_\Gamma(C)\). Its free action on \(C\) is faithful and by rotations. The least period of the projected geodesic is \(2\pi R/|H|\). Closure with matching velocity requires a deck transformation sending the initial position and velocity to the lifted final position and velocity. Such a transformation preserves \(C\), and the rotations in \(H\) realize exactly the stated period. Summing the heat kernel over deck transformations gives
\[
I_t(\pi C,\pi x)=\frac{A_t(C,x)}{|H|},\qquad
A_t(C,x)=\sum_{g\in\Gamma}\int_C k_t^{S_R^n}(x,gy)\,ds_y.
\]
The sum in the integrand is \(H\)-invariant in \(y\), so each fundamental arc contributes \(1/|H|\). The covering heat-kernel formula follows from heat equation uniqueness after summing the lifted fundamental solution. The numerator is positive and continuous on the space of pointed great circles.

Set \(Z=\Gamma\cap\{I,-I\}\). For \(g\notin Z\), the \(g\)-invariant two-planes form a proper closed real-analytic subset of the connected Grassmannian. If \(g\) preserved every two-plane, intersecting two planes would show that \(g\) preserves every line and hence is scalar. The finite union of these closed sets has empty interior. Thus generic circles have stabilizer \(Z\). A noncentral \(g\in\Gamma\) has a real invariant two-plane by orthogonal spectral decomposition, since if it had only real eigenvalues, freeness would force them all to be \(-1\). Its circle has \(|H|>|Z|\). Approximating the chosen pointed circle by generic pointed circles gives readings tending to \(A_t(C,x)/|Z|\), strictly greater than the reading at \(C\). The record has at least two values. When \(\Gamma\subseteq\{I,-I\}\), every deck transformation preserves every great circle, so each integral in \(A_t\) equals the covering sphere integral and \(|H|=|\Gamma|\). Sphere symmetries give one common value. Iterating a geodesic multiplies its primitive reading by the iteration number.

**Scale.** The comparison works for every proper great subsphere \(P=S^a\subset S^{a+b+1}\) on a unit sphere with \(a,b\ge 0\). Put
\[
U(s,x)=\int_P k_s(x,y)\,d\operatorname{vol}_P(y),\qquad r=d(x,P)\in[0,\pi/2].
\]
Orthogonal symmetry makes \(U\) radial. The parametrization \((\cos r\,u,\sin r\,v)\), with \(u\in S^a\), \(v\in S^b\), gives radial volume density proportional to \(w(r)=\sin^b r\cos^a r\). The radial generator is \(\partial_r^2+(w'/w)\partial_r\).

For a scaling factor \(s>0\), let \(F_s(\tau,x)\) be the cumulative probability of \(r/\sqrt{s}\le x\) at time \(s\tau\). Its endpoint values are \(0\) and \(1\), and in the interior its equation is
\[
\partial_\tau F_s=\partial_x^2F_s-B_s(x)\partial_xF_s,\qquad
B_s(x)=b\sqrt{s}\cot(\sqrt{s}x)-a\sqrt{s}\tan(\sqrt{s}x).
\]
Indeed, radial probability density \(\rho\) obeys \(\rho_t=(\rho'-(w'/w)\rho)'\). The flux at \(0\) vanishes because \(\rho\) is a constant times \(w u\) for a smooth radial heat density \(u\), and \(u'\) vanishes at \(0\) by evenness.

Fix \(s_2>s_1\). Since \(z\cot z\) decreases and \(z\tan z\) increases on \(0<z<\pi/2\), one has \(B_{s_2}\le B_{s_1}\) on the common domain. Give both scaled radial variables the same smooth initial density compactly supported in the common open interval. This is realized by smooth radial densities on the sphere, by dividing the rescaled law by the positive volume density in the interior. The difference \(W=F_{s_2}-F_{s_1}\) satisfies
\[
(\partial_\tau-\partial_x^2+B_{s_2}\partial_x)W
=(B_{s_1}-B_{s_2})\partial_x F_{s_1}\ge 0.
\]
It has zero initial values and nonnegative values at both ends of the common closed interval. Applying the interior minimum argument to \(W+\varepsilon\tau\), then sending \(\varepsilon\) to zero, gives \(W\ge0\). A negative minimum must lie in the interior in space, so the divergent endpoint coefficients cause no difficulty. Let the common initial scaled laws concentrate at \(0\). Normal coordinates give weak convergence of the initial measures to normalized volume on \(P\). Heat evolution preserves weak convergence, and at positive time all tube boundaries have measure zero, so the same CDF comparison holds with that initial measure.

As \(x\downarrow0\), the mass \(F_s(1,x)\) has leading term a positive constant independent of \(s\) times \(s^{(b+1)/2}U(s,P)x^{b+1}\), where \(U(s,P)\) denotes the value on \(P\). Indeed, \(w(r)\sim r^b\), and the heat density at \(r=0\) is \(U(s,P)/\operatorname{vol}(P)\). This proves that \(s^{(b+1)/2}U(s,P)\) is nondecreasing. It is analytic for \(s>0\) by the spherical spectral expansion. It grows unboundedly since \(U(s,P)\to\operatorname{vol}(P)/\operatorname{vol}(S^{a+b+1})>0\). Hence it is strictly increasing. On the sphere of radius \(R\), the heat integral at time \(t\) is
\[
R^{-(b+1)}U(t/R^2,P)=t^{-(b+1)/2}(t/R^2)^{(b+1)/2}U(t/R^2,P).
\]
This is strictly decreasing in \(R\). Take \(a=1,b=n-2\) for the geodesic result.

## Spherical focal manifolds with identical heat data and different homotopy types

**Theorem.** Consider two Cartan–Münzner isoparametric foliations on unit spheres of the same dimension with the same number \(g\) of principal curvatures and the same ordered focal multiplicities \(m_+,m_-\). Put \(P_y=F^{-1}(y)\), where \(F\) is the Cartan–Münzner coordinate with range \([-1,1]\), and write \(P'_y\) for the second foliation. For all \(t>0\), \(y,q\in[-1,1]\) and \(x\in P_q,x'\in P'_q\),
\[
\int_{P_y} k_t(x,z)\,d\operatorname{vol}_{P_y}(z)=
\int_{P'_y} k_t(x',z')\,d\operatorname{vol}_{P'_y}(z').
\]
Each integral uses the target leaf's induced Riemannian volume, with no division by leaf volume. Equality is indexed by the source and target leaf parameters \((q,y)\) and implies equality of the raw sets of values. The process obtained by observing spherical Brownian motion only through \(F\) has identical path laws at corresponding starting points.

The definite and indefinite FKM cases with multiplicities \((4,3)\) on the unit \(S^{15}\) have identical data above. Their positive focal manifolds are diffeomorphic to \(Sp(2)\) and \(S^3\times S^7\), respectively, and are not homotopy equivalent. Qian–Tang–Yan identify the definite case with \(Sp(2)\) in the proof of Theorem 2.5. Their Theorem 2.3 and its proof establish the product and the homotopy distinction. [Primary FKM construction](https://arxiv.org/abs/1112.2780) · [Qian–Tang–Yan, §2](https://arxiv.org/html/2103.15605#S2)

**Proof.** The spherical restrictions of the Cartan–Münzner equations are
\[
|\nabla F|^2=g^2(1-F^2),\qquad
\Delta F=\tfrac{g^2}{2}(m_--m_+)-g(g+n-1)F.
\]
They follow from the Euclidean homogeneous equations by polar coordinates. [Cecil, Theorem 15](https://doi.org/10.3390/axioms14010056)

The chain rule gives \(\Delta(h\circ F)=(Bh)\circ F\) where
\[
Bh(y)=g^2(1-y^2)h''(y)+(\tfrac{g^2}{2}(m_--m_+)-g(g+n-1)y)h'(y).
\]
This operator preserves the space of polynomials of degree at most \(d\) for each \(d\). Heat equation uniqueness applied to the finite-dimensional evolution gives \(e^{t\Delta}(h\circ F)(x)=(e^{tB}h)(F(x))\). Polynomial approximation on \([-1,1]\) then gives equality of the pushforward probability measures \(F_*(k_t(x,z)\,d\operatorname{vol}(z))\) for corresponding starting points. With a time factor of \(1/2\) for Brownian motion generated by \(\Delta/2\), the conditional transition law of the projected process depends only on its current \(F\) value. The ambient Markov property thus yields equality of all projected finite-dimensional distributions, hence of the laws of the continuous paths.

For interior \(y\), coarea gives pushforward density equal to the target integral divided by \(g\sqrt{1-y^2}\). It is continuous on the interior by local smooth trivialization of the regular level sets. Equality of measures therefore gives equality pointwise. At the positive endpoint \(r=\arccos(F)/g\) is distance from \(P_1\), and \(\pi/g-r\) is distance from \(P_{-1}\), by the standard normal-segment description of the foliation. Divide the mass of \(r\le\varepsilon\) by the volume of a Euclidean ball of radius \(\varepsilon\) in dimension \(m_++1\). The limit as \(\varepsilon\downarrow0\) is the integral on \(P_1\) by normal tubular coordinates and heat kernel continuity. The negative endpoint uses \(m_-+1\). [Savo, §1.4](https://link.springer.com/article/10.1007/s00526-021-02033-2)

### Scale for spherical focal leaves

For fixed \((g,m_+,m_-)\) and an endpoint, one fixed-time heat integral over the corresponding focal leaf, evaluated at a point on that leaf, also determines the radius. In the coordinate \(r\) just used, the radial generator has drift
\[
b(r)=\frac{g}{2}\bigl(m_+\cot(gr/2)-m_-\tan(gr/2)\bigr).
\]
This follows by the chain rule from the two equations and \(n-1=g(m_++m_-)/2\). The radial volume density is proportional to \(\sin^{m_+}(gr/2)\cos^{m_-}(gr/2)\), because on the regular interval \(|\nabla r|=1\) and the Jacobian of the normal flow satisfies \(w'=(\Delta r)w\). The CDF argument for the sphere applies with \(gr/2\) in place of \(r\) and exponent \(m_+\) in place of \(b\). Radial heat is preserved by the polynomial semigroup argument and uniform approximation. Tubular coordinates again give the initial weak limit and the coefficient at small radius. The long-time and analyticity argument gives strict monotonicity of \(s^{(m_++1)/2}\) times the unit-sphere integral. Scaling changes the integral by \(R^{-(m_++1)}\) and time by \(R^{-2}\). The negative endpoint follows by exchanging the multiplicities.