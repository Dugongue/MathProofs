# An exact Clifford–Hanner deficit and tight-frame extremizers

## Theorems

A real Clifford system is a real-linear map \(\Gamma:\mathbb R^d\to M_q(\mathbb C)_{\rm sa}\) satisfying
\[
  \Gamma(x)\Gamma(y)+\Gamma(y)\Gamma(x)=2\langle x,y\rangle I_q .
\]
Use the normalized trace \(\tau=q^{-1}\operatorname{Tr}\) and Schatten norm \(\|X\|_{S_p}^p=\tau|X|^p\). Let \(\xi_1,\ldots,\xi_n\) be independent uniform unit complex phases. For arbitrary \(v_1,\ldots,v_n\in\mathbb R^d\) with Gram matrix \(G\),
\[
  \mathbb E\Big|\sum_i\xi_i\|v_i\|\Big|^6
  -\mathbb E\,\tau\Big|\sum_i\xi_i\Gamma(v_i)\Big|^6
  =12\sum_{\substack{J\subseteq[n]\\|J|=3}}\det G_{J,J}.
\tag{1}
\]
The fourth-moment gap is identically zero. In fact the scalar and Clifford moments coincide at every finite positive exponent for every family lying in a real plane. The sixth-moment gap vanishes exactly when the family lies in a real subspace of dimension at most two.

If \(f_i\colon\Omega\to\mathbb R^d\) are measurable with \(\int\|f_i\|^6<\infty\), let \(F_i=\Gamma(f_i)\) on any measure space. Then
\[
 \mathbb E\Big\|\sum_i\xi_i F_i\Big\|_{L^6(S_6)}^6
 \le
 \mathbb E\Big|\sum_i\xi_i\|F_i\|_{L^6(S_6)}\Big|^6 .
\tag{2}
\]
For the nonzero-norm inputs, equality holds exactly when their pointwise sixth-power norm profiles divided by their respective integrals agree almost everywhere and the pointwise real span has dimension at most two almost everywhere. The deficit is exactly the scalar profile deficit plus the integrated right side of (1).

For \(n\) unit vectors in \(\mathbb R^d\), put \(r=\min(n,d)\). When \(r\ge3\), the maximum of the deficit in (1) is
\[
 12\binom r3(n/r)^3 .
\tag{3}
\]
It is achieved exactly by unit-norm tight frames on subspaces of dimension \(r\); when \(r=n\) this means orthonormal vectors. Thus a single normalized sixth moment characterizes tightness within this Clifford class, even when the number of unit observables exceeds the number of independent Clifford directions.

## Singular-value moments

Extend \(\Gamma\) complex-linearly, and set
\[
 z=\sum_i \xi_i v_i=x+iy,\qquad
 A=\|x\|^2+\|y\|^2,\qquad B=z\cdot z.
\]
Then \(\Gamma(z)^\ast\Gamma(z)=AI+H\), where \(H=i[\Gamma(x),\Gamma(y)]\) is Hermitian of trace zero. To compute its square, take perpendicular \(x,y_\perp\) by subtracting the component of \(y\) parallel to \(x\). Their Clifford images anticommute, and each squares to its vector norm squared. Hence
\[
 H^2=4\big(\|x\|^2\|y\|^2-\langle x,y\rangle^2\big)I
     =(A^2-|B|^2)I .
\]
Thus the two possible squared singular values are \(A\pm\sqrt{A^2-|B|^2}\), in equal multiplicities when distinct. When they coincide the same averaged formula holds. The cubic moment in the squared singular values is \(4A^3-3A|B|^2\).

If all \(v_i\) belong to a real plane, use two real orthonormal coordinates \(z_1,z_2\) in that plane. The two possible squared singular values equal \(|z_1+iz_2|^2\) and \(|z_1-iz_2|^2\), since their mean is \(A\) and their squared difference is \(4(A^2-|B|^2)\). The coefficient of \(\xi_i\) in each complex linear expression has modulus \(\|v_i\|\). Independence and circle invariance therefore give equality of the averaged scalar and Clifford moments at all finite positive exponents. Families on a real line are included by zero-padding the second coordinate.

## The sixth-moment expansion

Temporarily scale the vectors by real variables \(t_i\). In each averaged polynomial of total degree six, independence of the phases forces each index to occur equally often with conjugated and unconjugated phases. Thus every monomial has each \(t_i\) to an even power. All coefficients supported on one or two indices agree between the scalar and Clifford terms, by the real-plane case. At degree four this already settles the whole claim. At degree six the only other monomials have exponents \(2,2,2\).

For such a triple write \(a_i=G_{ii}\) and \(g_{ij}=G_{ij}\), restricting to indices \(1,2,3\). Here \(A=\sum_{ij}g_{ij}t_it_j\overline{\xi_i}\xi_j\) and \(B=\sum_{ij}g_{ij}t_it_j\xi_i\xi_j\). In \(\mathbb EA^3\), the coefficient of \(t_1^2t_2^2t_3^2\) is
\[
 6a_1a_2a_3+6\sum_{i} a_i g_{jk}^2 +12g_{12}g_{13}g_{23},
 \qquad \{i,j,k\}=\{1,2,3\}.
\]
The terms come from three diagonal factors, a diagonal and two reversed off-diagonal factors, and the two directed three-cycles. In \(\mathbb EA|B|^2\) the coefficient is
\[
 4\sum_i a_i g_{jk}^2 +24g_{12}g_{13}g_{23}.
\]
For a diagonal term of \(A\), both quadratic factors are on the other two indices, in either order. For an off-diagonal term of \(A\), each quadratic factor uses the remaining index and one endpoint of the off-diagonal term, again in either order. There are six directed off-diagonal choices and four order choices for each. The scalar coefficient at that monomial is \((3!)^2a_1a_2a_3\), directly from the two multinomial expansions of the scalar sum and its conjugate.

Subtracting the coefficient of \(4\mathbb EA^3-3\mathbb EA|B|^2\) from the scalar coefficient gives
\[
 12\big(a_1a_2a_3-\sum_i a_i g_{jk}^2+2g_{12}g_{13}g_{23}\big)
   =12\det G_{\{1,2,3\},\{1,2,3\}}.
\]
Summing the triple coefficients and taking all \(t_i=1\) proves (1). The principal determinants are squared Euclidean three-volumes, so all are nonnegative. Their sum is zero exactly when no triple is linearly independent.

## Profile equality and the frame optimum

Put \(a_i(s)=\|f_i(s)\|^6\) and \(A_i=\int a_i\). The scalar moment function at a nonnegative profile \(a\) is
\[
 \Phi(a)=
  \sum_{\substack{k_1+\cdots+k_n=3\\k_i\ge0}}
    \binom{3}{k_1,\ldots,k_n}^{\!2}\prod_i a_i^{k_i/3}.
\]
An unused factor with \(k_i=0\) is one. Hölder gives \(\int\Phi(a(s))\le\Phi(A)\) term by term, including when some \(A_i=0\). Applying (1) pointwise and integrating yields the exact decomposition of the deficit in (2) claimed above. Each triple determinant is integrable because it is bounded above by the product of the three squared magnitudes and Hölder applies to that product. For any two nonzero-norm inputs, the terms of multi-index having a 2 at one and a 1 at the other give equality only when \(a_i(s)/A_i=a_j(s)/A_j\) almost everywhere, by equality in Hölder. Conversely a shared normalized profile gives equality in every scalar term. With (1) this proves the equality classification for (2).

For unit vector configurations, the sum of the \(3\)-by-\(3\) principal minors is the third elementary symmetric polynomial of the nonzero Gram eigenvalues, padded by zeros to \(r\) entries. Their sum is \(n\). The third Maclaurin inequality gives the upper bound \(\binom r3(n/r)^3\), and for \(r\ge3\) equality requires that the \(r\) eigenvalues are all \(n/r\). Equivalently the frame operator is \((n/r)I\) on an \(r\)-dimensional span. To see attainability for every \(r\le n\), take \(r\) orthonormal rows of the real discrete Fourier system on \(n\) points, keeping each sine-cosine pair together and using the constant row for odd \(r\). Each such pair contributes \(2/n\) to each squared column norm and the constant row contributes \(1/n\). The only case when these pairs and constant row are insufficient is \(r=n\) for even \(n\), in which case take the full orthogonal system including the alternating row. Rescaling columns by \(\sqrt{n/r}\) gives unit vectors with the required property. Embed that span in \(\mathbb R^d\). This proves (3).

## Relation to the portfolio and primary literature

This combines the portfolio's many-function complex Hanner comparison with the real Clifford observables used in its incompatibility estimates. The scalar comparison controls profile variation, whereas the exact residual in this operator setting measures the squared volumes of real triples and distinguishes tight and nontight Gram spectra. For two real directions all phases use a planar representation and the deficit is zero at every exponent. The positive tracial joint spectral measure theorem of Heinävaara concerns two-dimensional real operator pencils and supplies a broad two-matrix Hanner result. The calculation here deals with independently phased families in a spin factor and gives the sixth-order residual explicitly. This is a written proof, and external priority remains provisional. [Jenkins–Tkocz, complex Hanner](https://par.nsf.gov/servlets/purl/10414688) · [Heinävaara, tracial joint spectral measures](https://arxiv.org/abs/2310.03227) · [Designolle–Farkas, higher-order measurements](https://arxiv.org/abs/2609.20728)
