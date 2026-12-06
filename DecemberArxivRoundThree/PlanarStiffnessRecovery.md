# Exact recovery and sharp geometric stability for planar stiffness tensors

For every positive-definite planar stiffness tensor, the complete quasi-pressure sheet has a fully classified inverse fiber. If its squared speed is nonquadratic, it determines the full slowness polynomial and hence the stiffness tensor up to an explicit fiber of at most two positive-definite tensors. Pointwise recovery from that sheet is locally Lipschitz in Hausdorff distance, including at coefficient-map critical points. If the squared speed is quadratic, the fiber is an explicit continuous family, with no locally unique point. For the full slowness surface, the optimal pointwise inverse Hölder exponent is one, except at coefficient-map critical tensors with quadratic quasi-pressure speed, where it is exactly one-half.

Cocan, de Hoop, Ilmavirta, Lassas and Várilly-Alvarado determine the closure of the nonuniqueness locus and the Jacobian rank-deficiency locus, and ask about stability for a geometric distance. The generic recovery theorem of de Hoop, Ilmavirta, Lassas and Várilly-Alvarado uses data on an open part of one sheet. The statements here classify the exceptional positive-definite cases for the full single sheet, give all coefficient fibers over both the reals and the complexes, and use Hausdorff distance directly. [December 4 stiffness paper, Theorems 1.5 and 1.6](https://arxiv.org/html/2612.06146v1) · [Generic recovery from partial data](https://arxiv.org/abs/2307.03312)

## Coefficient coordinates and their fibers

Write the density-normalized Voigt matrix as
\[
a=\begin{pmatrix} A&D&E\\D&B&F\\E&F&C\end{pmatrix},
\qquad
\Gamma_a(x,y)=
\begin{pmatrix}
Ax^2+2Exy+Cy^2 & Ex^2+(D+C)xy+Fy^2\\
Ex^2+(D+C)xy+Fy^2 & Cx^2+2Fxy+By^2
\end{pmatrix}.
\]
The full slowness polynomial is \(P_a=1-T_a+\Delta_a\), where \(T_a=\operatorname{tr}\Gamma_a\) and \(\Delta_a=\det\Gamma_a\). Let \(z=x+iy,w=x-iy\) and put
\[
p=(A+B+2D)/8,\quad
q=(A-B)/4+i(E+F)/2,\quad
r=(A+B-2D-4C)/8+i(E-F)/2,\quad
t=(A+B+2C)/2.
\]
These are invertible real-linear coordinates. Put \(U=(\Gamma_{11}-\Gamma_{22})/2+i\Gamma_{12}\). Direct expansion gives
\[
T=tzw+\overline q\,z^2+q\,w^2,\qquad
U=pz^2+qzw+rw^2,\qquad
T^2/4-\Delta=U\overline U.
\]
The trace formula uses the indicated coefficients of \(z^2,w^2\) once expanded in \(x,y\). The conjugation of \(U\) exchanges \(z,w\). Thus \(P_a\) is equivalent to the data \(t,q\) and
\[
J=p\overline r,\qquad K=p\overline q+q\overline r,\qquad N=p^2+|r|^2.
\tag{1}
\]
These are the coefficients of \(z^4,z^3w,z^2w^2\) in \(U\overline U\), with the known \(|q|^2\) subtracted from the last. A rotation of physical coordinates through angle \(\theta\) preserves \(p,t\) and multiplies \(q,r\) by \(e^{-2i\theta},e^{-4i\theta}\), respectively. [Polar coordinates in the December paper, equation (19)](https://arxiv.org/html/2612.06146v1#S2.SS1)

For a real tensor with \(q\ne0\), put \(u=(q/\overline q)\overline r\). The data give
\[
p+u=K/\overline q,\qquad pu=(q/\overline q)J.
\]
The ordered pair \(p,u\) is therefore fixed up to transposition. It is realizable exactly when \(p\) is real, and the known \(p^2+|u|^2\) imposes no restriction on a transposition of two real roots. There is a second distinct real tensor exactly when \(u\) is real and \(u\ne p\). Its coordinates are obtained by interchanging \(p,u\).

When \(q=0\) and \(J\ne0\), take the nonzero real roots of \(p^4-Np^2+|J|^2=0\) and use \(\overline r=J/p\). This gives four real tensors when the roots in \(p^2\) are distinct and two when they coincide. When \(q=J=0\) and \(N>0\), the fiber consists of the circle \(p=0,\ |r|^2=N\) and the two points \(p=\pm\sqrt N,\ r=0\). When \(q=J=N=0\), the fiber is the single point \(p=r=0\).

Here are the positive-definite fibers in explicit form. Positive definiteness forces \(p>0\) by testing \((1,1,0)\) on \(a\). If \(q\ne0\), rotate so that \(q\) is real positive. A possible companion exists only if \(r\) is real in this frame and \(p\ne r\), and it is the interchange \(p,r\). In this frame \(E=F=0\), \(C=t/2-p-r\) and the restriction to the first two coordinate entries, in the unit basis proportional to \((1,1),(1,-1)\), has matrix
\[
\begin{pmatrix}4p&2q\\2q&t-2p+2r\end{pmatrix}.
\]
Since \(C>0\) is preserved by the interchange, the companion is positive-definite exactly when \(r>0\) and \(r(t-2r+2p)>q^2\). If \(q=0,\ r\ne0\), rotate so that \(r>0\) is real. Then \(t>2(p+r)\), which ensures positive definiteness after the interchange. This gives a second tensor precisely when \(p\ne |r|\). The case \(q=r=0\) is unique in the positive-definite fiber. Thus every positive-definite coefficient fiber has size one or two.

For completeness, over \(\mathbb C\) use independent variables \(q_+,q_-\) in place of \(q,\overline q\), and \(r_+,r_-\) in place of \(r,\overline r\). The trace fixes \(t,q_\pm\). The remaining data are \(p r_\pm\), \(B_+=p q_-+q_+r_-\), \(B_-=p q_++q_-r_+\), and \(p^2+r_+r_-\). If \(q_+q_-\ne0\), put \(u_+=(q_+/q_-)r_-\) and \(u_-=(q_-/q_+)r_+\). The two unordered pairs \(\{p,u_+\}\) and \(\{p,u_-\}\) are determined by their sums and products. There is a second solution exactly when \(u_+=u_-\ne p\), by swapping their common value with \(p\). If \(q_+\ne0=q_-\), the data \(B_\pm\) fix \(p,r_-\). The remaining \(r_+\) is fixed unless \(p=r_-=0\), in which case the fiber is an affine line. The other one-zero case is symmetric. If \(q_\pm=0\), write \(J_\pm=p r_\pm\) and \(N=p^2+r_+r_-\). When some \(J_\pm\ne0\), take the nonzero complex roots of \(p^4-Np^2+J_+J_-=0\), and recover \(r_\pm=J_\pm/p\). When both vanish, take the locus \(p=0,\ r_+r_-=N\) together with the points \(r_+=r_-=0,\ p^2=N\). This describes every geometric coefficient fiber.

## What the complete quasi-pressure sheet determines

For \(a>0\) let \(f=\lambda_+(\Gamma_a)\) be the larger Christoffel eigenvalue as a homogeneous function of degree two. The quasi-pressure sheet has radius \(f(\xi)^{-1/2}\) in direction \(\xi\) on the unit circle. The smaller eigenvalue has the outer radius. Both eigenvalues are positive for every nonzero input, since the Christoffel quadratic form is the stiffness energy on symmetrized products of the input and polarization.

For any continuous homogeneous \(f\) obtained this way, consider the real finite-dimensional linear map
\[
L_f(S,W)=Sf-W
\]
from homogeneous binary quadratics \(S\) and quartics \(W\) to functions on the unit circle. If it has a nonzero kernel, then \(S\ne0\) and \(f=W/S\) on the dense set where \(S\ne0\). Because \(f^2-Tf+\Delta=0\), the rational function \(W/S\) is integral over \(\mathbb R[x,y]\), hence a polynomial by unique factorization. By continuity and homogeneity it agrees everywhere with a quadratic form. Conversely every quadratic \(f\) makes \(L_f\) singular. Thus for nonquadratic \(f\) the two unknown polynomials \(T,\Delta\) are determined by the equation \(L_f(T,\Delta)=f^2\). The coefficient formulas above then give all compatible stiffness tensors.

The same reconstruction uses eight direction samples whenever \(f\) is nonquadratic. Since \(L_f\) is injective and the domain has dimension eight, there are eight direction evaluations for which the coefficient matrix is nonsingular. They can be selected by testing rank while enumerating a dense sequence of directions. Continuity guarantees termination for each such \(f\).

## Exact fibers of quadratic quasi-pressure speed

For each quadratic \(f\), work in an orthonormal eigenbasis of \(f\), so
\[
f(x,y)=u x^2+v y^2,\qquad u\ge v>0.
\]
If \(u>v\), all compatible positive-definite tensors are exactly the union of the following families, with \(E=F=0\).

- \(A=u,\ C=v,\ D=-v,\ v^2/u<B\le v\).
- \(A=u,\ B=v,\ 0<C\le v,\ D=-C\pm\sqrt{(u-C)(v-C)}\).

The curves meet at \(B=C=v,\ D=-v\). If \(u=v\), the fiber consists exactly of the isotropic tensors \(A=B=u,\ 0<C<u,\ D=u-2C,\ E=F=0\).

To prove completeness, the matrix \(fI-\Gamma_a\) is positive semidefinite with determinant zero everywhere. It factors as \(g\,\ell\ell^{\mathsf T}\), where \(g\) is a homogeneous polynomial and \(\ell\) is a primitive homogeneous polynomial two-vector. Indeed, if the first diagonal entry is nonzero, express the ratio of the off-diagonal entry to it as \(R/S\) in coprime homogeneous polynomials. The zero determinant forces its other diagonal entry to be the first entry times \(R^2/S^2\); divisibility gives the factorization with \(\ell=(S,R)\). If the first diagonal entry is identically zero the off-diagonal entry is zero, and the vector can be a coordinate vector. The identically zero matrix would give \(\Gamma_a=fI\), forcing an isotropic \(f=u(x^2+y^2)\) and \(A=B=C=u,\ D=-u,\ E=F=0\), which is singular as a stiffness matrix. Otherwise homogeneity forces \(\deg\ell=0\) or \(1\), and in the latter case \(g\) is a positive constant that can be absorbed in \(\ell\).

For constant \(\ell\), rotate so its orthogonal complement is the first coordinate axis. The off-diagonal of \(\Gamma_a\) vanishes identically, giving \(E=F=0,\ D=-C\). The larger eigenvalue must then be \(A x^2+C y^2\) everywhere because the first coordinate is a larger eigenvector. Its domination of \(C x^2+B y^2\) is exactly \(A\ge C\ge B\). Positive definiteness imposes \(AB>C^2\), so \(A>C\). This forces the chosen frame to be an eigenbasis of \(f\) with larger axis first and gives the first family.

For linear \(\ell\), write its components in an orthonormal eigenbasis of \(f\) as \(m x+l y,\ k x+h y\). Comparing the off-diagonal \(x^2,y^2\) coefficients of
\(\Gamma_a=fI-\ell\ell^{\mathsf T}\) with the corresponding half cross-coefficients of its diagonal entries gives
\[
m(l-k)=h(l-k)=0.
\]
Equality of the first \(y^2\) and second \(x^2\) diagonal coefficients gives \(v-l^2=u-k^2\). If \(u>v\) these imply \(k\ne l\) and \(m=h=0\). This yields \(A=u,B=v,C=v-l^2=u-k^2,D=-kl-C\). For \(0<C\le v\), positivity follows from
\[
C+\sqrt{(u-C)(v-C)}<\sqrt{uv},
\]
by strict Cauchy–Schwarz. Both signs are realized and the endpoint with a rank-one linear map is already in the first family.

If \(u=v\) and \(k=l\), the matrix of the map \((x,y)\mapsto\ell(x,y)\) is symmetric. A simultaneous orthogonal change diagonalizes it while preserving \(f\). For a diagonal map with entries \(m,h\), the upper \(2\times2\) stiffness block has determinant
\((u-m^2)(u-h^2)-(u+mh)^2=-u(m+h)^2\).
This excludes positive definiteness. If \(u=v\) and \(k\ne l\), the comparisons give \(m=h=0,k=-l\); the asserted isotropic family follows. Each listed family is positive-definite and has the required larger eigenvalue by substitution. Every element of each quadratic fiber is a limit of other elements of the same fiber.

## Sharp inverse estimates in the Hausdorff metric

The estimates are pointwise at a fixed positive-definite reference tensor \(a\). The measured distance is the Hausdorff distance in the plane between either the two complete quasi-pressure sheets, or the two complete full slowness surfaces. Tensor distances are Euclidean in any fixed linear coordinates. In particular, a Lipschitz estimate at \(a\) means that it bounds the distance from \(a\) to all sufficiently close \(b\).

First consider polynomial coefficient distance \(\epsilon_{\mathrm{coef}}=\|\phi(b)-\phi(a)\|\), where \(\phi=(T,\Delta)\). Near a positive-definite reference \(p_0>0\), the coordinates \(t,q,J,K,N\) vary by \(O(\epsilon_{\mathrm{coef}})\). If \(q_0\ne0\), use the polynomial \(X^2-(K/\overline q)X+(q/\overline q)J\) whose root is \(p\). For \(b\) near \(a\), evaluation of the reference polynomial at \(p_b\) is \(O(\epsilon_{\mathrm{coef}})\). Its roots are \(p_0,u_0\). If they differ, the factor \(p_b-u_0\) stays bounded away from zero and \(|p_b-p_0|=O(\epsilon_{\mathrm{coef}})\). If they coincide this gives \(|p_b-p_0|=O(\sqrt{\epsilon_{\mathrm{coef}}})\). If \(q_0=0\), use the polynomial \(X^2-N X+|J|^2\) whose root is \(p_b^2\). Its reference roots are \(p_0^2,|r_0|^2\) and the same argument applies, since \(p_0>0\). In all cases \(r_b=\overline{J_b}/p_b\) recovers \(r_b\) at the same rate.

The differential of \(\phi\) is injective in the distinct-root cases. Indeed its kernel has fixed \(t,q,J,K,N\) to first order. The simple root then forces \(\delta p=0\) and \(J\) forces \(\delta r=0\). In a repeated-root case, rotate the reference coordinates so \(q_0=q\ge0,\ r_0=p_0=p>0\) are real. This is possible from the repeated-root conditions, choosing the phase of \(q\) first when it is nonzero and that of \(r\) otherwise. The differential kernel is precisely the line \((\delta p,\delta r)=(h,-h)\) with \(h\) real and fixed \(t,q\). To see this, \(\delta J=0\) gives \(\delta r=-\delta p\), and this cancels the first-order terms of \(K,N\). Following this line makes \(J\) change by \(-h^2\), \(N\) by \(2h^2\), and \(K\) constant. The tensor stays positive-definite for small \(h\), establishing that exponent \(1/2\) is sharp in coefficient distance at every repeated root.

Next compare radial data with Hausdorff data. On a sufficiently small closed neighborhood of \(a\) in the positive cone, both eigenvalues on the unit circle stay between positive constants and have uniformly bounded Lipschitz constants. The latter follows from the uniform Lipschitz bound on the Christoffel matrix and the variational characterization of its eigenvalues. The two radii therefore have uniform positive bounds and uniform Lipschitz constants. In particular, for a single radial sheet, every point of the first sheet has a nearest point on the second whose distance is at most the Hausdorff distance \(\delta\). Their lengths differ by at most \(\delta\), and their directions differ by at most \(2\delta\) divided by the common positive lower bound on radius. The angular Lipschitz estimate gives a bound \(O(\delta)\) on the difference of the two radii at the same direction.

For the full union, apply this nearest-point comparison to the inner radius on the first surface, then bound the inner radius of the second surface by the radius of whichever sheet contains that nearest point. This gives an upper bound on the second inner radius minus the first, and interchanging the surfaces gives the opposite bound. For the outer radius, use the reverse comparison, bounding whichever second-sheet radius occurs by its outer radius. Thus the full-surface Hausdorff distance controls both directional radii by \(O(\delta)\). Conversely their maximal directional difference bounds Hausdorff distance from above by comparing points with the same direction. Taking reciprocal squares yields the same estimates for the two eigenvalue functions. In particular
\[
\epsilon_{\mathrm{coef}}=O\bigl(d_H(\Sigma_a,\Sigma_b)\bigr)
\tag{2}
\]
because trace and determinant are the sum and product of these functions and are polynomials in fixed finite-dimensional spaces.

For a nonquadratic reference \(f=\lambda_+(\Gamma_a)\), the single-sheet distance likewise controls \(\epsilon_{\mathrm{coef}}\). Indeed \(L_f\) is injective, so finite-dimensional norm equivalence bounds the coefficients of \((S,W)\) by a constant times \(\|L_f(S,W)\|_\infty\). With \(f_b=\lambda_+(\Gamma_b)\), subtraction of the characteristic identities gives
\[
L_f(T_b-T_a,\Delta_b-\Delta_a)
=-(f-f_b)(f+f_b-T_b).
\]
The second factor is bounded locally, and \(\|f-f_b\|_\infty=O(\delta)\) for the single-sheet Hausdorff distance \(\delta\).

This already gives the Lipschitz estimate from the single sheet at any nonquadratic reference where the coefficient differential is injective. At a critical reference, use the above coordinates \(r=p>0,\ q\ge0\). On the unit circle the real \(U_a\) is \(H(x,y)=2p(x^2-y^2)+q\). The larger eigenvalue is \(T_a/2+|H|\) there. It is nonquadratic precisely when \(q<2p\): in that case \(H\) has both signs, and a quadratic agreeing with \(|H|\) on the positive open sector would have to agree with \(H\) everywhere, contradicting the negative sector. Hence there is a unit direction \(\xi\) with \(H(\xi)=0\) and \(xy\ne0\).

Decompose the tensor perturbation \(b-a\) into its component \(k\) along the one-dimensional coefficient kernel and its remaining component \(v\) in a fixed complement. The coefficient map is quadratic, with differential at \(a\) bounded below on the complement, so
\[
\|v\|\le C\bigl(\epsilon_{\mathrm{coef}}+\|b-a\|^2\bigr).
\]
The evaluation of \(U\) at \(\xi\) on the kernel is \(h(z^2-w^2)=4ihxy\), nonzero for \(h\ne0\). On the other hand
\[
|U_b(\xi)|=f_b(\xi)-T_b(\xi)/2
\le \|f_b-f\|_\infty+\tfrac12\|T_b-T_a\|_\infty=O(\delta),
\]
since \(U_a(\xi)=0\). Thus \(\|k\|=O(\delta+\|v\|)\). Combining the inequalities and taking \(b\) sufficiently close absorbs the quadratic error and gives \(\|b-a\|\le C'\delta\). This establishes pointwise Lipschitz stability for the single sheet throughout the nonquadratic locus, including its crossing directions. When \(f\) is quadratic the explicit fibers above have no isolated point, so no estimate by single-sheet distance holds there.

For the full surface, (2) gives the coefficient-based exponents in all cases. The preceding kernel argument improves the exponent to one whenever the reference \(f\) is nonquadratic, since the full-surface distance also controls the difference of the inner eigenvalue functions. It remains to see that the exponent one-half is sharp at critical tensors with quadratic \(f\). In the critical coordinates these have \(q\ge2p\). Along the perturbation \(p+h,r=p-h\) with fixed \(t,q\), the real \(H\) remains fixed and \(U_b=H+4ihxy\). If \(q>2p\), then \(H\) is bounded below by a positive constant on the unit circle, so
\[
\sqrt{H^2+16h^2x^2y^2}-H=O(h^2)
\]
uniformly. If \(q=2p\), then \(H=4px^2\) there. For \(x\ne0\) the same difference is at most \(16h^2x^2y^2/H=4h^2y^2/p\), and at \(x=0\) it vanishes. Both ordered eigenvalue functions therefore change by \(O(h^2)\) uniformly, so the two full surfaces have Hausdorff distance \(O(h^2)\) although the tensor distance is proportional to \(|h|\). This proves sharpness, including at tangency. The exponent one is maximal in the Lipschitz cases because the forward eigenvalue and radial maps are locally Lipschitz in the tensor entries.

This is a pointwise result in the fixed physical coordinates, using complete sheets at a single point of a homogeneous medium. The neighborhood estimate is always relative to the stated reference tensor. [Geometric stability question in the December paper, equation (11)](https://arxiv.org/html/2612.06146v1#S1.SS1) · [Cocan et al., crossing and tangency classification](https://arxiv.org/abs/2606.28527)
