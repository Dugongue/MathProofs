# Buffered Ritz approximation with unrestricted buffers

This gives quantitative conditions and sharp worst-case exponents for [Simons Workshop Problem 3.4](https://arxiv.org/html/2602.05394v3#S3.SS3). All norms are Euclidean operator norms. All eigenvalue counts use algebraic multiplicity.

## A canonical graph over the target subspace

Let \(V\) be an invariant subspace of \(A\) of dimension \(d\), and let \(\mathcal Q\) be any trial subspace of dimension \(d+r\) for which
\[
 s=\|(I-P_{\mathcal Q})P_V\|<1 .
\]
If \(\mathcal Q\) contains a given \(d\)-dimensional approximate subspace \(\widehat V\), then \(s\leq\|(I-P_{\widehat V})P_V\|\). Let \(\mathcal W=\mathcal Q\cap V^\perp\) and \(\mathcal L=\mathcal Q\ominus\mathcal W\). The latter is the range of \(P_{\mathcal Q}|_V\), and orthogonal projection of \(\mathcal L\) onto \(V\) is an isomorphism. Thus \(\mathcal L\) is the graph of \(T:V\to V^\perp\), with range orthogonal to \(\mathcal W\). Put
\[
 t=\|T\|=\frac{s}{\sqrt{1-s^2}},\qquad S=(I+T^*T)^{-1/2}.
\]
The equality follows from the singular values of projection onto a graph. Write \(U:\mathbb C^r\to V^\perp\) for an isometry onto \(\mathcal W\), and use the orthogonal splitting \(V\oplus V^\perp\) for
\[
 A=\begin{pmatrix}A_0&F\\0&A_2\end{pmatrix}.
\]
In the isometric coordinates \(((I,T)S,U)\) on \(\mathcal Q\), its compression is
\[
 B=\begin{pmatrix}
 S(A_0+FT+T^*A_2T)S&S(FU+T^*A_2U)\\
 U^*A_2TS&D
 \end{pmatrix},\qquad D=U^*A_2U .
\]

## The exact contour criterion

For \(z\notin \sigma(D)\), set
\[
 L_z=T+U(z-D)^{-1}U^*A_2T,\qquad
 E(z)=F L_z+T^*(A_2-z)L_z .
\]
Let \(\Gamma\) be a positively oriented simple closed contour avoiding the spectra of \(A_0,D\). If
\[
 \sup_{z\in\Gamma}\|(z-A_0)^{-1}E(z)\|<1,
\]
then \(B\) has exactly as many eigenvalues inside \(\Gamma\) as \(A_0\oplus D\). In particular the count includes the target multiplicity even if \(\Gamma\) encloses buffer eigenvalues. A family of disjoint contours gives a simultaneous allocation of distinct Ritz eigenvalues to all enclosed target clusters.

Indeed \(U^*T=0\). Congruence of \(z-B\) by \(\operatorname{diag}(S^{-1},I)\) gives
\[
 \begin{pmatrix}
 z-A_0-(FT+T^*(A_2-z)T)&-(FU+T^*A_2U)\\
 -U^*A_2T&z-D
 \end{pmatrix}.
\]
The Schur complement of \(z-D\) is \(z-A_0-E(z)\). To count zeros, scale the entire top-left perturbation and bottom-left block of this pencil by \(\tau\in[0,1]\). Its determinant is a polynomial throughout the homotopy, including when the contour interior contains poles of \((z-D)^{-1}\). On the contour its Schur complement is \(z-A_0-\tau E(z)\), invertible by the geometric series. The argument principle gives identical counts at \(\tau=0\) and \(\tau=1\).

An elementary sufficient bound on the left-hand norm follows from
\[
 \begin{split}
 \|L_z\|&\leq t\sqrt{1+\|(z-D)^{-1}\|^2
                  \|U^*A_2(I-UU^*)\|^2},\\
 \|E(z)\|&\leq(\|F\|+t\|A_2-z\|)\|L_z\|.
 \end{split}
\]
The first inequality uses the orthogonality of the two terms in \(L_z\). One can also use the exact product without separate worst-case norms. On contours uniformly separated from the numerical range \(W(A_2)\), the buffer resolvent is bounded uniformly over all choices of \(\mathcal W\). Indeed \(W(D)\subseteq W(A_2)\), and \(\|(z-D)v\|\geq|\langle v,(z-D)v\rangle|\) for any unit \(v\). Near an isolated target eigenvalue with largest Jordan block \(m\), such a bound yields rate \(O(t^{1/m})\) in general and \(O(t^{2/m})\) when \(F=0\), provided the numerical-range separation is positive on a neighborhood of that eigenvalue.

## Sharp power laws for arbitrary buffers

Fix \(A,V\) and the buffer dimension \(r\). For each distinct target eigenvalue \(\lambda\in\sigma(A_0)\), let \(m=m_\lambda\) be its largest Jordan-block size. Uniformly over all \(\mathcal Q\) with the stated dimension and \(t\) sufficiently small, at least the target multiplicity of \(\lambda\) occurs within distance
\[
 O(t^{1/(m+r)})
\]
of \(\lambda\). If \(V\) reduces \(A\), the rate improves to \(O(t^{2/(m+r)})\). The constants can depend on \(A,V,r,\lambda\). The selected eigenvalues for different \(\lambda\) can be taken distinct for small enough \(t\).

For \(r\geq1\) and small \(\rho>0\), choose \(R\in[\rho,2\rho]\) outside open intervals of radius \(\rho/(4(r+1))\) around the numbers \(|\mu-\lambda|\), for \(\mu\in\sigma(D)\). These intervals have total length less than \(\rho/2\). On \(|z-\lambda|=R\) the adjugate bound gives
\[
 \|(z-D)^{-1}\|\leq
 \frac{(|z|+\|A\|)^{r-1}}{\prod_{\mu\in\sigma(D)}|z-\mu|}
 \leq C\rho^{-r}.
\]
The first inequality follows directly by multiplying the largest \(r-1\) singular values of \(z-D\) and dividing by the determinant magnitude. The Laurent expansion of \((z-A_0)^{-1}\) has a pole of order \(m\) at \(\lambda\), so its norm is \(O(\rho^{-m})\). The exact criterion now follows with \(\rho\) a sufficiently large fixed multiple of \(t^{1/(m+r)}\), or of \(t^{2/(m+r)}\) when \(F=0\). For \(r=0\) the same proof uses \(L_z=T\) and no buffer factor. The case \(t=0\) is exact by block triangularity.

The powers are sharp. Let \(J_j\) have unit superdiagonal and zero other entries.

- For the first exponent, take \(A=J_{m+r+1}\), \(V\) its first \(m\) coordinate axes, and \(\mathcal Q\) spanned by the first \(m+r\) axes after replacing \(e_1\) by \(\cos\theta\,e_1+\sin\theta\,e_{m+r+1}\). If \(m+r\geq2\), the compression is a weighted cycle of length \(m+r\). Every eigenvalue has modulus \((\cos\theta\sin\theta)^{1/(m+r)}\). If \(m+r=1\), the compression has that same scalar eigenvalue.
- For the reducing exponent when \(m\geq2\), use \(A=J_m\oplus J_{r+2}\). Label the complement basis, in its standard order, \(f_m,w_1,\ldots,w_r,f_1\). Tilt \(e_1\) towards \(f_1\) and \(e_m\) towards \(f_m\) by the same angle \(\theta\). The trial space uses these tilted vectors, all remaining target axes, and the \(w\) axes. The resulting cycle product is \(\cos^2\theta\,\sin^2\theta\), including for \(r=0\). Every Ritz eigenvalue has the advertised root modulus.
- For \(m=1\) in the reducing case, take \(A=0\oplus C\) with \(C\) the cyclic unitary permutation of \(w_1,\ldots,w_r,f\) following \(f\mapsto w_r\mapsto\cdots\mapsto w_1\mapsto f\). Tilt the target axis towards \(f\). The cycle product is \(\sin^2\theta\), including \(r=0\) when \(C=1\). Thus a normal \(A\) can realize the sharp reducing exponent even though the distance of the target eigenvalue from the full complement spectrum is one.
- For \(m=1\) and \(r\geq1\), the nonreducing sharp rate can also occur for a diagonalizable matrix with fixed spectral gap and bounded eigenbasis condition number. Use the preceding unitary complement and add the upper block \(F\) that sends \(w_1\) to the target unit vector and vanishes on the other complement basis vectors. The cycle product becomes \(\sin\theta(\cos\theta+\sin\theta)\). A block shear with off-diagonal block \(FC^{-1}\) conjugates \(0\oplus C\) to this matrix, with both shear and inverse of norm at most two.

## Hermitian indexwise bounds for arbitrary buffers

Suppose \(A\) is Hermitian. Write the compression as
\[
 B=\begin{pmatrix}H&E^*\\E&D\end{pmatrix}
\]
in its canonical graph and buffer splitting. Here \(E=U^*A_2TS\). Order the eigenvalues of \(H\) increasingly as \(h_1,\ldots,h_d\). For each \(i\), partition the eigenspaces of \(D\) at \(h_i\), assigning the tied eigenspace in either direction or splitting it between the two sides, with the same choice whenever \(h_i\) repeats. Let \(D_{-,i}\), \(D_{+,i}\) be the two restrictions, with associated components \(E_{-,i},E_{+,i}\). Set
\[
 k_i=i+\dim D_{-,i},\qquad
 g_{-,i}=h_i-\max\sigma(D_{-,i}),\qquad
 g_{+,i}=\min\sigma(D_{+,i})-h_i,
 \qquad
 \psi(g,e)=\frac{\sqrt{g^2+4e^2}-g}{2}.
\]
Fix any ordered orthonormal eigenbasis of \(H\), and let \(P_{\leq i}^H\), \(P_{\geq i}^H\) project onto its first \(i\) and last \(d-i+1\) vectors. Define the corresponding restricted norms by \(e_{-,i}=\|E_{-,i}P_{\leq i}^H\|\) and \(e_{+,i}=\|E_{+,i}P_{\geq i}^H\|\). An empty side contributes error zero. Then \(k_1<\cdots<k_d\), and the ordered Ritz eigenvalues satisfy
\[
 h_i-\psi(g_{+,i},e_{+,i})
 \ \leq\lambda_{k_i}(B)\ \leq\
 h_i+\psi(g_{-,i},e_{-,i}).
\]
The formula allows a zero gap. Its two directions are attained separately in dimension two.

For the upper bound, interlace after deleting \(D_{+,i}\). The resulting principal block has its \(k_i\)-th eigenvalue at least as large as that of \(B\). If the lower side is empty, this already gives the bound \(h_i\). Otherwise, put \(z=h_i+\psi(g_{-,i},e_{-,i})+\epsilon\) for \(\epsilon>0\). In the retained block, \(D_{-,i}-z\) is negative definite. Its Schur complement is
\[
 H-z+E_{-,i}^*(z-D_{-,i})^{-1}E_{-,i}.
\]
Restricted as a quadratic form to the first \(i\) eigenvectors of \(H\), the last term has norm at most \(e_{-,i}^2/(z-h_i+g_{-,i})<z-h_i\) when the numerator is positive, and it is zero otherwise. This gives an \(i\)-dimensional negative subspace for the Schur complement. Sylvester inertia gives the desired bound as \(\epsilon\downarrow0\). For the lower bound delete \(D_{-,i}\) and apply the same argument to the negative matrix with order reversed. Interlacing puts \(\lambda_{k_i}(B)\) above the \(i\)-th eigenvalue of the retained principal block. The two-by-two case follows by the quadratic formula. The square-root perturbation shape is classical. The present proof uses separate spectral cuts and separate off-block norms at every index. [Li–Li](https://www.sciencedirect.com/science/article/pii/S0024379504003817)

Write \(\lambda_i=\lambda_i(A_0)\) in increasing order and \(a_-=\lambda_{\min}(A_2)\), \(a_+=\lambda_{\max}(A_2)\) when the complement is nonzero. Min–max on the graph gives
\[
 \lambda_i-s^2(\lambda_i-a_-)_{+}
 \leq h_i \leq
 \lambda_i+s^2(a_+-\lambda_i)_{+}.
\]
For the upper bound, use the graph over the first \(i\) target eigenvectors as the trial subspace. The Rayleigh quotient is a convex combination of the two block quotients, with complement weight at most \(s^2\). For the lower bound use the graph over the last \(d-i+1\) target eigenvectors. This is consistent with the known invariant-subspace Rayleigh–Ritz angle bounds. [Argentati–Knyazev–Paige–Panayotov](https://arxiv.org/abs/math/0610498)

Finally,
\[
 \|E\|\leq s\|U^* A_2(I-UU^*)\|\leq \frac{s}{2}(a_+-a_-).
\]
For the first inequality use \(U^*T=0\) and \(\|TS\|=s\). For the second subtract the scalar midpoint of the complement spectrum. Thus every Hermitian target has simultaneous linear-angle accuracy regardless of buffer. The estimate is quadratic on each side with a fixed positive gap on that side. When the buffer off-block is \(O(s)\), both sides are quadratic even when the buffer hits the target.

The universal linear order is sharp for Hermitian matrices. Take \(A=\operatorname{diag}(0,1,-1)\) and tilt the target axis \(e_1\) towards \((e_2-e_3)/\sqrt2\). Use the other buffer axis \((e_2+e_3)/\sqrt2\). The compression has two eigenvalues \(\pm\sin\theta\).

### First-order law at exact resonance

Fix \(\mathcal W\) and a graph direction \(T_0\) with \(U^*T_0=0\). Put \(T=\epsilon T_0\) for \(\epsilon\geq0\), and let \(E_0=U^*A_2T_0\). Let \(\lambda\) have multiplicity \(m\) in \(A_0\) and \(p\) in \(D\). Define the resonant coupling
\[
 C_\lambda=P_{\ker(D-\lambda I)}E_0|_{\ker(A_0-\lambda I)} .
\]
There are \(m+p\) Ritz eigenvalues near \(\lambda\) for small \(\epsilon\). Their first-order shifts form the multiset of \(\pm \sigma_j(C_\lambda)\) for nonzero singular values, together with \(m+p-2\operatorname{rank}(C_\lambda)\) zeros. Each branch has error \(O(\epsilon^2)\) from its first-order expression. In particular, at least \(m-\operatorname{rank}(C_\lambda)\) Ritz eigenvalues have quadratic accuracy at this resonance.

Indeed \(B(\epsilon)=B(0)+\epsilon B_1+O(\epsilon^2)\) in operator norm with \(B(0)=A_0\oplus D\) and \(B_1=\left(\begin{smallmatrix}0&E_0^*\\E_0&0\end{smallmatrix}\right)\). Separate the \(\lambda\)-eigenspace of \(B(0)\) from its orthogonal complement. Write \(B_{\rm rest}\) for the restriction to that complement, and take a skew-Hermitian matrix \(K\) with zero diagonal blocks and lower off-block \(- (B_{\rm rest}-\lambda I)^{-1}(B_1)_{21}\) in this splitting. The unitary conjugation by \(e^{\epsilon K}\) gives first-order term \(B_1+[B(0),K]\), whose off-blocks vanish. The first-order diagonal block on the cluster is \(\left(\begin{smallmatrix}0&C_\lambda^*\\C_\lambda&0\end{smallmatrix}\right)\). Its eigenvalues follow from a singular value decomposition. The other block stays separated from the cluster, and Weyl's inequality bounds the effect of the remaining \(O(\epsilon^2)\) matrix error.

## Angle of the selected Hermitian Ritz cluster

If the whole spectrum of \(D\) lies above \(H\) with gap \(g>0\), let \(\mathcal R\) be the bottom \(d\)-dimensional invariant subspace of \(B\). Then
\[
 \sin\angle(\mathcal R,\mathcal L)\leq
 \sin\!\left(\frac12\arctan\frac{2\|E\|}{g}\right).
\]
The top-cluster result for \(D\) below \(H\) follows by negation. This is the one-sided off-diagonal \(\tan 2\Theta\) estimate. [Kostrykin–Makarov–Motovilov](https://arxiv.org/abs/math/0302020)

For a direct proof, interlacing shows that every Rayleigh quotient on \(\mathcal R\) is at most \(\max\sigma(H)<\min\sigma(D)\). Therefore projection onto \(\mathcal L\) is injective on \(\mathcal R\), making it a graph \(K:\mathcal L\to\mathcal W\). For the homotopy replacing \(E\) by \(\tau E\), the selected subspace and \(K\) are continuous. Interlacing gives the same positive gap throughout. The Riccati identity is
\[
 \tau E+DK=KH+\tau KE^*K .
\]
For top singular vectors \(u,v\) of \(K\) with singular value \(k\), apply \(v^*(\cdot)u\) to this identity. Writing \(a=\tau v^*Eu\), one finds
\[
 k(v^*Dv-u^*Hu)=k^2\bar a-a .
\]
At \(k=1\) the right side has zero real part, contrary to \(g>0\). Since \(K=0\) initially, \(k<1\) throughout. Taking real parts now gives \(kg\leq(1-k^2)\|E\|\). Solving this scalar inequality proves the result, with equality possible in dimension two. In the original coordinates the projector triangle inequality gives \(\sin\angle(V,\mathcal R)\leq s+\sin\angle(\mathcal R,\mathcal L)\).

For an interior cluster, suppose \(D=D_-\oplus D_+\) and all \(h_i\) lie in a common gap between the two buffer spectra. Let \(e=\|E\|\) and assume it is smaller than half the distance of this interval's endpoints from the corresponding buffer spectrum. Weyl's inequality along the block homotopy selects exactly \(d\) Ritz eigenvalues in that gap. Denote the minimum distance from that Ritz cluster to \(D_-\) and \(D_+\) by \(\delta_-\) and \(\delta_+\), respectively. If \(\binom{X}{Z}\) is an orthonormal basis of the cluster and \(\Lambda\) its ordered eigenvalue diagonal, the lower block identity gives \(D_\pm Z_\pm-Z_\pm\Lambda=-E_\pm X\). The two spectra in each Sylvester equation are ordered, so each inverse has operator norm at most \(1/\delta_\pm\). For example below the cluster the integral \(-\int_0^\infty e^{tD_-}Y e^{-t\Lambda}\,dt\) solves \(D_- Z-Z\Lambda=Y\) with the stated norm after shifting both exponents by any common scalar. Hence
\[
 \sin\angle(\mathcal R,\mathcal L)=\|Z\|
 \leq \sqrt{(\|E_-\|/\delta_-)^2+(\|E_+\|/\delta_+)^2}.
\]
Empty sides drop out. The result has no gap condition between individual target eigenvalues.
