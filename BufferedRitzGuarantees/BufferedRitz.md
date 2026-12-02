# Buffered Ritz values with defective targets and two-sided subspace information

[Problem 3.4 of the Simons workshop list](https://arxiv.org/html/2602.05394v3#S3.SS3) asks for conditions ensuring that a Rayleigh–Ritz compression to an approximate invariant subspace plus a buffer retains the target eigenvalues. The following theorem allows every finite complex matrix, every invariant target subspace, and every buffer orientation. The rate distinguishes defective targets and improves when the trial space also captures a left invariant subspace. The [peripheral disk theorem](Peripheral.md) and [sharp spectral defect bounds](Sharpness.md) give additional finite-angle conclusions.

## Statements

Let \(A\in\mathbb C^{n\times n}\), let \(\mathcal V\) be a \(d\)-dimensional invariant subspace, and let \(\mathcal Q\) be any trial subspace of dimension \(d+r\) containing \(\widehat{\mathcal V}\). Put
\[
 \eta_R=\|(I-P_{\mathcal Q})P_{\mathcal V}\| .
\]
This is the largest principal-angle sine from \(\mathcal V\) to the whole trial space. It is at most the corresponding sine for \(\widehat{\mathcal V}\). Write \(L=A|_{\mathcal V}\), and for each distinct \(\lambda\in\sigma(L)\) let \(m_\lambda\) be the largest Jordan block size and \(d_\lambda\) its algebraic multiplicity in \(L\).

**Arbitrary-buffer theorem.** For sufficiently small \(\eta_R\), there are at least \(d_\lambda\) Ritz values, with algebraic multiplicities, in
\[
 |z-\lambda|\le C_\lambda\,\eta_R^{1/(m_\lambda+r)} .
\]
If \(\mathcal V\) reduces \(A\), the numerator in the exponent is \(2\). Constants and the sufficiently small threshold may depend on the fixed matrix, its restriction, and the buffer dimension. They are uniform over the orientation of the buffer. The disks belonging to distinct target eigenvalues can be made disjoint. The stated powers are sharp for every \(m_\lambda\ge1\) and \(r\ge0\) over the respective classes.

**Two-sided improvement.** Suppose also that \(\mathcal U\) is a \(d\)-dimensional invariant subspace for \(A^*\), with nondegenerate natural pairing with \(\mathcal V\). Put \(\eta_L=\|(I-P_{\mathcal Q})P_{\mathcal U}\|\). The same conclusion holds with radius
\[
                    C_\lambda(\eta_R\eta_L)^{1/(m_\lambda+r)} .
\]
In particular, inclusion of either exact subspace in \(\mathcal Q\) gives the target eigenvalues exactly, without any proximity requirement on the other subspace. The product-power bound is sharp over this class even when the two subspaces coincide. When the trial space captures both at the same rate, the improvement applies to nonreducing \(A\) and defective \(L\).

## Counting from a block defect

Use any basis of the trial space in which its compression has the block form
\[
  M=\begin{pmatrix} L+E&B\\C&D\end{pmatrix}
\]
with \(D\) of size \(r\) and \(\|D\|\) bounded. Let \(\Gamma\) be a simple closed contour avoiding the spectra of \(L\) and \(D\). If at every \(z\in\Gamma\)
\[
  \|(zI-L)^{-1}\|
       \left(\|E\|+\|B\|\,\|(zI-D)^{-1}\|\,\|C\|\right)<1,
\]
the Ritz count inside \(\Gamma\) equals the eigenvalue count of \(L\oplus D\) there. Indeed apply the Schur complement to the matrix with \(E,C\) multiplied by a real parameter \(\tau\in[0,1]\). Its upper complement differs from \(zI-L\) by \(-\tau(E+B(zI-D)^{-1}C)\). The inverse exists on the contour by a Neumann series, uniformly along the interpolation. At \(\tau=0\) the matrix is block upper triangular. The argument principle for its characteristic polynomial preserves the count. Poles of the lower block may be inside the contour. When \(r=0\), omit the term involving \(D\).

Suppose \(\|E\|+\|B\|\|C\|\le K\varepsilon\) with uniform \(K\). For a target \(\lambda\), the Jordan expansion gives \(\|(zI-L)^{-1}\|\le K_\lambda\rho^{-m_\lambda}\) on circles about \(\lambda\) of radii in \([\rho,2\rho]\) for all small \(\rho>0\). There is a radius in this interval at distance at least \(\rho/(4(r+1))\) from the \(r\) numbers \(|\lambda-\nu|\), \(\nu\in\sigma(D)\), since the excluded intervals have total length less than \(\rho\). On the resulting circle,
\[
  |{\det}(zI-D)|\ \ge\ \bigl(\rho/(4(r+1))\bigr)^r .
\]
The largest \(r-1\) singular values of \(zI-D\) are bounded using \(|z|+\|D\|\). Consequently its inverse has norm at most \(K_D\rho^{-r}\), uniformly in orientation. Choose \(\rho=L_\lambda\varepsilon^{1/(m_\lambda+r)}\) for a sufficiently large constant \(L_\lambda\). The contour inequality holds and gives the required count within \(2\rho\). If the chosen \(D\) is fixed while the tilt vanishes, the same proof replaces \(r\) in the exponent by its largest Jordan block size at \(\lambda\), or by zero when \(\lambda\notin\sigma(D)\). For this last statement choose \(\rho\) below the distance to other distinct eigenvalues of \(D\), and use its Jordan resolvent bound on the whole circle.

## One-sided principal vectors

In principal-vector bases the first \(d\) orthonormal vectors of the trial space can be written \(v_i c_i+z_i s_i\), with \(v_i\) orthonormal in \(\mathcal V\), \(\{z_i:s_i>0\}\) orthonormal in \(\mathcal V^\perp\), \(c_i=(1-s_i^2)^{1/2}\), and \(0\le s_i\le\eta_R\). The remaining \(r\) trial vectors lie in \(\mathcal V^\perp\). Invariance gives a zero block from \(\mathcal V\) to \(\mathcal V^\perp\). Hence \(\|C\|\le\|A\|\eta_R\), \(\|B\|\le\|A\|\), and \(\|D\|\le\|A\|\). The top-left block differs from \(L\) by at most \(\|A\|(\eta_R+3\eta_R^2)\). In detail, the two diagonal cosine factors on \(L\) cost at most \(2\|A\|\eta_R^2\). The complement contribution costs at most \(\|A\|\eta_R^2\), and the block from \(\mathcal V^\perp\) into \(\mathcal V\) contributes at most \(\|A\|\eta_R\). If \(\mathcal V\) reduces \(A\), the last contribution vanishes and \(\|B\|\le\|A\|\eta_R\). Apply the block count with \(\varepsilon=\eta_R\) or \(\eta_R^2\) respectively. When \(\eta_R=0\), inclusion and invariance already give exact Ritz values.

## Oblique decomposition using a left invariant subspace

Take a right frame \(V\) with orthonormal columns and a left frame \(U\) chosen so that \(U^*V=I\). Then \(AV=VL\) and \(U^*A=LU^*\), the latter since the row space of \(U^*\) is invariant and the coefficients can be computed on \(V\). Set \(P=P_{\mathcal Q}\), \(X=PV\), \(Y=PU\), \(R=(I-P)V\), \(S=(I-P)U\), and
\[
       G=Y^*X=I-S^*R.
\]
We have \(\|R\|\le\eta_R\), \(\|S\|\le\|U\|\eta_L\). If their product is below \(1/2\), \(G\) is invertible with norm of its inverse at most \(2\). The compressed operator on \(\mathcal Q\) splits by the oblique projection \(\Pi=XG^{-1}Y^*\). Its range is the span of \(X\), its complementary space is \(\mathcal Q\cap\ker Y^*\), and \(\|I-\Pi\|\le1+2\|U\|\). Let \(Z\) be an orthonormal frame of the complementary space inside the trial space. In the basis \([X,Z]\) the blocks are
\[
 \begin{split}
 E &= G^{-1}(S^* A R-LS^*R),\\
 B &= -G^{-1}S^*AZ,\\
 C &= -Z^*(I-\Pi)P A R,\\
 D &= Z^*(I-\Pi)P A Z.
 \end{split}
\]
For the top block, expand \(Y^* AX=U^*PAPV\) and use \(AV=VL,\ U^*A=LU^*\) to obtain \(Y^*AX-GL=S^*AR-LS^*R\). On \(Z\) one has \(U^*Z=0\), which gives the second identity. On \(X\) the compression defect before splitting is \(PAX-XL=-PAR\), giving the third. The last is the definition of the complementary block. Thus both \(\|E\|\) and \(\|B\|\|C\|\) are bounded by a constant times \(\eta_R\eta_L\), and \(D\) is uniformly bounded. No orthogonality between \(X\) and \(Z\) is required. Its change-of-basis matrix is invertible by the oblique splitting.

If \(\eta_R=0\), right invariance gives exact inclusion. If \(\eta_L=0\), the same argument applies to the adjoint compression and its invariant subspace \(\mathcal U\), whose target eigenvalues are the conjugates of those of \(L\). This handles the zero products without dividing by a vanishing scale.

## Sharpness for defective targets

For the invariant exponent, put \(m=m_\lambda\), take \(\lambda=0\), and use a fixed nilpotent chain on orthonormal vectors ordered as
\[
       f,\ b_1,\ldots,b_r,\ e_1,\ldots,e_m .
\]
The matrix sends each vector to its successor and sends the last to zero. The target is the span of \(e_1,\ldots,e_m\). Replace \(e_m\) in the trial frame by \(q=c e_m+t f\), with \(c=(1-t^2)^{1/2}\), and add the buffer \(b_1,\ldots,b_r\). The compression is a weighted cycle of length \(m+r\), with product of weights \(ct\). This includes the one-dimensional case. Every Ritz modulus is \((ct)^{1/(m+r)}\).

For a reducing target and \(m\ge2\), take the direct sum of the target nilpotent chain \(e_1\to\cdots\to e_m\to0\) and one exterior nilpotent chain \(f_0\to b_1\to\cdots\to b_r\to f_1\to0\). Replace \(e_1\) by \(c e_1+t f_1\), and \(e_m\) by \(c e_m+t f_0\), with the same buffer. The compression is again a weighted cycle, with product \(c^2t^2\). Thus every Ritz modulus is \((c^2t^2)^{1/(m+r)}\). This also gives sharpness of the two-sided product exponent since \(\mathcal U=\mathcal V\).

For \(m=1\), use \(A=0\oplus S_{r+1}\), where \(S_{r+1}\) is a cyclic unitary shift. Tilt the zero eigenvector by \(t\) into the one shift coordinate omitted from the buffer. The two ends of the retained shift path acquire weight \(t\), and the characteristic polynomial is \(z^{r+1}-t^2\). For \(r=0\) it is \(z-t^2\). This model is normal and has a target eigenvalue at ambient distance one from the exterior eigenvalues. The simple-target models and normal block estimate already occur in the earlier [buffered Ritz note](https://github.com/Dugongue/MathProofs/blob/main/GrochowEightFifth/buffered-ritz.md). The defective and oblique two-sided estimates are the extensions here.
