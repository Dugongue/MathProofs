# Spherical Hanner inequalities on tracial two-planes

Let \((\mathcal M,\tau)\) be a finite von Neumann algebra with faithful normal trace. Let \(A_1,\ldots,A_n\) be bounded self-adjoint elements in a common real vector space of dimension at most two. For \(d\ge 2\), let \(U_1,\ldots,U_n\) be independent uniform vectors on \(S^{d-1}\), set \(\xi_i=e_1\cdot U_i\), and write \(\kappa_{p,d}=\mathbb E|\xi_1|^p\). Define \(\|A\|_p=(\tau|A|^p)^{1/p}\) for every \(p>0\).

**Theorem.** The inequality
\[
\mathbb E\tau\left|\sum_i \xi_i A_i\right|^p
\ \ge\ \kappa_{p,d}\,\mathbb E\left|\sum_i \|A_i\|_p U_i\right|^p
\]
holds for \(0<p<2\), and reverses for \(p>2\). At \(p=2\) it is always an equality. For \(p\ne2\), equality holds exactly when the nonzero normalized operators \(B_i=A_i/\|A_i\|_p\) pairwise commute and all have the same square. This includes a family with at most one nonzero operator.

The same assertion holds for arbitrary bounded \(A_i\) in a common real two-plane, upon imposing the equality conditions on the normalized self-adjoint block matrices
\[
\mathcal D(B_i)=\begin{pmatrix}0&B_i\\ B_i^*&0\end{pmatrix}.
\]
In particular, the equality conditions are finite operator identities valid equally for matrices and finite tracial von Neumann algebras.

## Curvature of the scalar spherical moment

For \(x_i\ge0\) define
\[
F_{p,d}(x)=\mathbb E\left|\sum_i x_i^{1/p}U_i\right|^p.
\]
It is convex for \(0<p<2\), concave for \(p>2\), and has strict curvature off rays on the relative interior of each nonzero face. Here is a derivation. At positive coordinates, set \(a_i=x_i^{1/p}\), \(S=\sum_i a_i U_i\), \(s=|S|^2\), \(u_i=U_i\cdot S\), \(C_{ij}=U_i\cdot U_j\), \(G=sC-uu^{\mathsf T}\), and \(D=\operatorname{diag}(a_i^{p-1})\). The matrices \(C\) and \(G\) are positive semidefinite, since \(b^{\mathsf T}Gb=|S\wedge\sum_i b_i U_i|^2\).

For \(F_f(x)=\mathbb E f(s)\) and a smooth \(f\), integrate the divergence of \(f'(s)Y_{ij}\) on the \(j\)-th sphere, where \(Y_{ij}=C_{ij}S-u_jU_i\). This vector is tangent and satisfies \(\nabla_{U_j}s\cdot Y_{ij}=2a_jG_{ij}\). Writing \(S=R+a_j U_j\) with \(R\) independent of \(U_j\), one sees for \(i\ne j\) that \(Y_{ij}\) is the sum of the skew rotation \(C_{ij}R-(U_j\cdot R)U_i\) and the negative spherical gradient of \(a_j C_{ij}\). Its divergence is \((d-1)a_j C_{ij}\). For \(i=j\), \(Y_{ii}\) is the gradient of \(U_i\cdot R\), with divergence \(-(d-1)(u_i-a_i)\). Consequently
\[
\mathbb E f'(s)C_{ij}=-\frac2{d-1}\mathbb E f''(s)G_{ij}\quad (i\ne j),
\qquad
\mathbb E f'(s)u_i/a_i=\mathbb E f'(s)+\frac2{d-1}\mathbb E f''(s)G_{ii}.
\]
Differentiating under the integral and then using these identities gives
\[
\begin{aligned}
p^2D\nabla^2 F_f D
&=\mathbb E\big[2 f'(s)C+4 f''(s)uu^{\mathsf T}
-2(p-1)f'(s)\operatorname{diag}(u_i/a_i)\big]\\
&=\mathbb E\Big[\big(2(2-p)f'(s)+4sf''(s)\big)C
-\frac{4(d+p-2)}{d-1}f''(s)G\Big].
\end{aligned}
\]
For \(f(s)=(s+\varepsilon)^{p/2}\) this becomes
\[
D\nabla^2 F_fD
=\frac{2-p}{p}\,\mathbb E\left[(s+\varepsilon)^{(p-4)/2}
  \left(\varepsilon C+\frac{d+p-2}{d-1}G\right)\right].
\]
Bounded convergence proves the weak curvature as \(\varepsilon\downarrow0\), and continuity extends it to the closed orthant. To see strictness along an interior segment in a direction \(h\) not proportional to \(x\), the vector \(b=D^{-1}h\) is not proportional to \(a\). If all sphere points are \(e_1\) except \(U_j=e_2\), the wedge vanishes precisely when \(b_j\sum_i a_i=a_j\sum_i b_i\). At least one choice of \(j\) violates this equality. A neighborhood of that configuration has positive product measure and gives a positive lower bound for the signed second derivative uniformly for small \(\varepsilon\) and a sufficiently short interval about the chosen \(x\). This forces strict curvature on the entire segment in the limit. The argument applies within any face by removing coordinates that vanish identically. In particular \(F_{p,d}\) restricted to the unit simplex is strictly convex or strictly concave for \(p\ne2\), including for segments entering a face interior from its boundary.

## Transfer through the planar spectral measure

Take a self-adjoint spanning pair \(X,Y\) and write \(A_i=\alpha_i X+\beta_i Y\), with \(l_i(a,b)=\alpha_i a+\beta_i b\). For finite matrices use [Heinävaara's planar spectral measure theorem](https://doi.org/10.1007/s00222-024-01309-6). For finite tracial algebras use [Chen, Theorem 1.1](https://hexagonmath.org/pdf/2611.01228v1). The theorem yields a positive measure \(\mu\) carrying all these linear forms simultaneously, with
\[
\tau\left|\sum_i s_i A_i\right|^q
=q(q+1)\int\left|\sum_i s_i l_i\right|^q\,d\mu
\qquad(s_i\in\mathbb R,\ q>0).
\]
The factor is the reciprocal of \(\int_0^1(1-r)r^{q-1}\,dr\).

Rotational invariance gives \(\mathbb E|\sum_i \xi_i l_i|^p=\kappa_{p,d}F_{p,d}((|l_i|^p)_i)\). The signs of the \(l_i\) can be absorbed into the independent symmetric sphere vectors. Thus the left side of the theorem is \(p(p+1)\kappa_{p,d}\int F_{p,d}(Z)\,d\mu\), where \(Z_i=|l_i|^p\). The right side is \(p(p+1)\kappa_{p,d} F_{p,d}(\int Z\,d\mu)\) by homogeneity. Set \(W=\sum_i Z_i\). If \(W\) is not zero almost everywhere, use the probability measure \(W\,d\mu/\int W\,d\mu\) and apply Jensen on the unit simplex to \(Z/W\). The curvature proves the assertion and for \(p\ne2\) gives equality precisely when \(Z/W\) is constant almost everywhere for that probability measure. Integrating each coordinate identifies the constant as \((\|A_i\|_p^p/\sum_j\|A_j\|_p^p)_i\). Equivalently, the squares of the linear forms for nonzero \(B_i=A_i/\|A_i\|_p\) coincide \(\mu\)-almost everywhere, since on \(W=0\) every form vanishes. If \(W=0\) almost everywhere, faithfulness implies every \(A_i=0\).

## Recovering the equality conditions in the algebra

Let \(B,C\) belong to the same plane and write \(b,c\) for their linear forms. The fourth moment identity gives
\[
20\int(b^2-c^2)^2\,d\mu
=\tau\big((B^2-C^2)^2\big)
    +\frac13\tau\big([B,C]^*[B,C]\big).
\]
Indeed compare the \(s^2t^2\) coefficients in \(20\int(sb+tc)^4\,d\mu=\tau(sB+tC)^4\). Cyclicity gives \(20\int b^2c^2\,d\mu=(2\tau(B^2C^2)+\tau(BCBC))/3\). Use the pure fourth coefficients and \(\tau([B,C]^*[B,C])=2\tau(B^2C^2)-2\tau(BCBC)\) to obtain the displayed identity. Both summands on the right are nonnegative, with zero trace only when the respective squares or commutators vanish. Apply this identity to each normalized pair. Conversely, those operator equalities force equality of the normalized forms, so equality in Jensen follows.

For arbitrary \(A_i\), the map \(\mathcal D\) is real-linear. With the normalized matrix trace on \(M_2(\mathcal M)\), its absolute \(p\)-moment equals that of \(A_i\) because \(\tau|A_i^*|^p=\tau|A_i|^p\). Real scalar coefficients \(\xi_i\) commute with the map, so the self-adjoint case proves the stated general form.

For the ordinary two-sign Hanner inequality with \(1<p<\infty\), \(p\ne2\), the classical scalar equality condition is proportionality of the two absolute values. Applying it to the same planar measure and then using the quartic identity gives the same operator equality condition for bounded pairs in a finite tracial algebra. Heinävaara's thesis, Theorem 27, established commutation for equality in the Hermitian matrix case \(p>2\) by using the support of the planar measure. The spherical result applies to arbitrary finite length. The Lean file QuarticTrace.lean verifies the trace algebra in the displayed quartic identity. The analytic transfer and the equality argument are written proofs. [Hanner's original theorem](https://doi.org/10.1007/BF02589410) · [Heinävaara's thesis, Theorem 27](https://www.its.caltech.edu/~oeh/thesis_final.pdf#page=52)


## Arbitrary operator spans at even exponents

The upper bound and equality characterization hold for any finite family of bounded operators, with no dimension restriction on its real span, at every even exponent \(p=2m\ge4\). In fact the comparison in this section holds for any independent symmetric real coefficients with finite positive \(p\)-th absolute moments, against the same coefficients applied to the scalar norms. For the sphere coefficients, the scalar comparison equals the quantity in the main theorem by rotational invariance.

First suppose all the operators are self-adjoint. Expand \(\mathbb E\tau(\sum_i \xi_i A_i)^{2m}\) in words. Each surviving word has even multiplicities, with strictly positive expectation of its coefficient product. Tracial Hölder bounds the real part of every word's trace by the product of the respective \(2m\)-norms. Summing recovers the scalar expansion and the upper bound. Terms with a zero operator can be discarded. Equality implies, for the normalized operators, that every even-multiplicity word has real trace one.

For normalized \(B,C\), one such word is \(B^{2m-2}C^2\). Set \(X=B^2\) and \(Y=C^2\). Left multiplication by \(X\) and right multiplication by \(Y\) are commuting positive bounded operators on \(L^2(\mathcal M,\tau)\). Their joint spectral distribution at the vector \(1\) is a finite positive measure \(\nu\) on \([0,\infty)^2\). Its moments satisfy
\[
\int x^m\,d\nu=\int y^m\,d\nu=1,\qquad
\int x^{m-1}y\,d\nu=\tau(B^{2m-2}C^2)=1 .
\]
The scalar Young inequality \(x^{m-1}y\le (m-1)x^m/m+y^m/m\) is strict except at \(x=y\). Equality of the integrals therefore implies \(\tau((X-Y)^2)=\int(x-y)^2\,d\nu=0\). Thus \(X=Y=:P\). The projection onto the kernel of \(P\) annihilates both \(B,C\), and \(P\) commutes with both. The word \(B^{2m-4}BCBC\) gives \(\tau(P^{m-2}BCBC)=1\), where the trace is real by cyclicity and centrality of \(P\) in the algebra generated by \(B,C\). Hence
\[
\tau\big(P^{m-2}[B,C]^*[B,C]\big)
=2\tau(P^m)-2\tau(P^{m-2}BCBC)=0.
\]
For \(m=2\) this immediately gives commutation, and for \(m>2\) faithfulness gives \(P^{(m-2)/2}[B,C]=0\). The commutator is supported on the support projection of \(P\), where \(P^{(m-2)/2}\) has trivial kernel. Thus it vanishes there as well. Conversely, commuting normalized operators with common square \(P\) have every even-multiplicity word equal to \(P^m\) after rearranging, giving equality. The block dilation proves the arbitrary bounded operator version.

At \(p=4\), the same expansion gives an exact formula. For \(B_i=A_i/\|A_i\|_4\) on the nonzero indices and \(m_2=\mathbb E\xi_i^2\) for identically distributed coefficients, the scalar moment minus the operator moment equals
\[
3m_2^2
\sum_{i<j}\|A_i\|_4^2\|A_j\|_4^2
\left[\tau((B_i^2-B_j^2)^2)+\frac13\tau([B_i,B_j]^*[B_i,B_j])\right].
\]
Indeed the mixed coefficient for a pair is \(4\tau(B_i^2 B_j^2)+2\tau(B_iB_jB_iB_j)\) on the operator side and \(6\) on the scalar side. This identity also applies to arbitrary operators after block dilation.


## Complex Steinhaus coefficients at even exponents

The same approach gives a different equality law for full complex phases, without a restriction on the operator span. Suppose \(\zeta_i\) are independent and uniform on the complex unit circle, \(m\ge2\) is an integer, and \(A_i\) are arbitrary bounded operators in a finite tracial algebra. Then
\[
\mathbb E\tau\left|\sum_i \zeta_i A_i\right|^{2m}
\le \mathbb E\left|\sum_i\zeta_i\|A_i\|_{2m}\right|^{2m}.
\tag{1}
\]
Discard zero operators and set \(B_i=A_i/\|A_i\|_{2m}\). At \(m=2\), equality holds exactly when the \(B_i\)'s have common initial and final Grams,
\[
B_i^*B_i=P,\qquad B_iB_i^*=Q \quad\text{for every }i.
\tag{2}
\]
For \(m\ge3\), equality holds exactly when (2) holds and the relative polar factors commute. More explicitly, if \(B_i=U_iP^{1/2}\) are the polar decompositions and \(r\) is any reference index, then all \(U_r^*U_i\) must commute on the support projection of \(P\). All these conditions are vacuous on an empty set of nonzero indices. At \(m=1\) identity (1) is always an equality.

To prove the upper bound expand the trace of \((Z^*Z)^m\) for \(Z=\sum_i\zeta_i A_i\). A word is retained precisely when each index occurs equally often in starred and unstarred positions. All retained scalar phase expectations equal one. Tracial Hölder bounds the real part of each retained word by the product of its factor norms. These products are exactly the terms of the scalar moment. Equality forces real trace one for each retained normalized word.

For any two indices, use the retained word \((B_i^*B_i)^{m-1}B_j^*B_j\). The spectral Young argument above proves \(B_i^*B_i=B_j^*B_j\). Applying the expansion to \((ZZ^*)^m\) likewise proves the equality of the final Grams. This gives (2). The polar factors now have common initial projection \(e\) and final projection \(f\), the supports of \(P,Q\). In the corner \(e\mathcal M e\), \(V_i=U_r^*U_i\) are unitaries, \(V_r=e\), and each \(V_i\) commutes with \(P\) because \(U_iPU_i^*=Q=U_rPU_r^*\). Writing \(B_i=U_rV_iP^{1/2}\) reduces the trace of any retained normalized word to \(\tau(P^m W)\), with \(W\) the same alternating word in the \(V_i^*,V_i\). The trace \(\rho(T)=\tau(P^mT)\) on the algebra in the corner generated by the \(V_i\) is faithful and satisfies \(\rho(e)=1\). For any such unitary word, \(\operatorname{Re}\rho(W)=1\) implies \(W=e\) by applying faithfulness to \((W-e)^*(W-e)\).

When \(m=2\), each retained unitary word is the identity by consecutive cancellation, since the multisets in the two starred and two unstarred positions coincide. When \(m\ge3\), the retained word
\[
V_i^* V_j V_r^* V_i V_j^* V_r
\]
padded with \(V_r^*V_r\) as needed forces \(V_i^*V_jV_iV_j^*=e\). These identities are exactly pairwise commutation. Conversely, unitary factors that commute can be reordered in every word, and balanced occurrences then cancel. This proves the complete equality classification.

The fourth-moment difference also has a direct formula. For \(P_i=B_i^*B_i\), \(Q_i=B_iB_i^*\), the right side of (1) minus the left equals
\[
\sum_{i<j}\|A_i\|_4^2\|A_j\|_4^2
  \left[\tau((P_i-P_j)^2)+\tau((Q_i-Q_j)^2)\right].
\]
For a pair, its four mixed retained words have total trace \(2\tau(P_iP_j)+2\tau(Q_iQ_j)\), whereas the scalar total is four. The formula follows from \(\tau(P_i^2)=\tau(Q_i^2)=1\).

For example, use \(A_1=I\), \(A_2=\left(\begin{smallmatrix}0&1\\1&0\end{smallmatrix}\right)\), and \(A_3=\left(\begin{smallmatrix}1&0\\0&-1\end{smallmatrix}\right)\), with normalized matrix trace. The fourth moments are equal. The scalar sixth moment is \(93\). Among the \(36\) words with one starred and one unstarred occurrence from each of the three indices, exactly six have alternating occurrences of indices two and three after deleting the identity, and contribute \(-1\). The remaining \(30\) contribute \(1\), and all sixth words involving at most two indices contribute \(1\), so the operator sixth moment is \(81\). Thus the distinction between the two equality laws is visible within dimension two.

