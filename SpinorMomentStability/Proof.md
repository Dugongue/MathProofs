# Sharp stability for the four-doublet spinor moment

Let \(U_i=\mathbb C^2\) for \(0\le i\le3\), with the standard quaternionic conjugations. For \(1\le r\le4\), let \(V_r\) be the fixed real form of \(U_0\otimes U_1\otimes U_2\otimes U_3\otimes\mathbb C^r\) under the product of these conjugations and ordinary conjugation on \(\mathbb C^r\). On the unit sphere in \(V_r\) use the moment map \(\mu_r\) coupling factor zero to the three other doublets and to the \(SO(r)\) factor, in OpenAI's Clifford normalization. Write \(\mathcal M_r\) for its set of norm-minimizing unit spinors and \(e_r(\psi)=|\mu_r(\psi)|^2-\frac18(4/r-1)\). Distance is Euclidean in the fixed real form.

**Theorem.** Every unit spinor at \(r=1\) is minimizing. At \(r=2,3\) there is a constant \(K_r\) such that
\[
\operatorname{dist}(\psi,\mathcal M_r)\le K_r e_r(\psi)^{1/4},
\]
and the exponent \(1/4\) is sharp. At \(r=4\) the sharp exponent is \(1/2\). Sharpness means no larger exponent admits a uniform constant even in a neighborhood of the minimizing set. All four statements are finite-dimensional and hold independently of gauge theory or the existence of an exotic sphere.

The source calculates the sharp minimum and the equality locus. The estimates and sharp transition below are new consequences from that identity, which we re-derive here. The proof uses spectral clustering in fixed size, including preservation of a prescribed orthogonal involution. The [rank-four tail estimate](RankFourTail.md) gives a uniform statement when the last factor has arbitrary dimension. [OpenAI moment calculation](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/Polynomial-monopole-degrees-and-infinitely-many-exotic-four-spheres-December-4-2026/build/D-purity.tex) · [Friis–Rørdam on almost commuting self-adjoints](https://web.math.ku.dk/~rordam/manus/short.pdf) · [Loring–Sørensen on real and self-dual variants](https://arxiv.org/abs/1012.3494)

## Moment identity and a matrix defect

Let \(\sigma_h\), \(h=1,2,3\), be the Hermitian Pauli matrices, and \(Z_{ab}=2i(E_{ab}-E_{ba})\) be the imaginary Hermitian generators on \(\mathbb C^r\). Their squared Hilbert–Schmidt norms are \(2\) and \(8\). Write
\[
t_{ij}=\sum_{h,k}\langle\psi,\sigma_h^{(i)}\sigma_k^{(j)}\psi\rangle^2,
\quad
d_i=\sum_{h,a<b}\langle\psi,\sigma_h^{(i)}Z_{ab}\psi\rangle^2,
\quad p=\operatorname{tr}(\rho_D^2)
\]
for the Pauli pair correlations, the doublet–last-factor correlations, and the purity of the last factor. The brackets are real. A unit self-dual Clifford form acts on the spin doublet by \(\sqrt2\,i\sigma_h\) up to orthogonal basis conventions. The moment pairing is one quarter of the real expectation of the Clifford action times the skew gauge action. Therefore
\[
8|\mu_r|^2=t_{01}+t_{02}+t_{03}+d_0 .
\]

The three doublets complementary to \(U_i\otimes\mathbb C^r\) have a reduced density operator even under their quaternionic symmetry. Conjugation changes the sign of each Pauli matrix, so only the identity and products of two Pauli matrices survive in the three-doublet expansion. Their squared Hilbert–Schmidt norms are \(8\). On \(U_i\otimes\mathbb C^r\), symmetry permits \(I_2\otimes\rho_D/2\) and each Pauli coupled to an imaginary antisymmetric Hermitian matrix, with the latter product basis of squared norm \(16\). Equality of the complementary purities yields
\[
 \frac{1+\sum_{j<k,\;j,k\ne i}t_{jk}}8
       =\frac p2+\frac{d_i}{16}.
\]
Adding the equations for \(i=1,2,3\) and subtracting that for \(i=0\) gives
\[
8 e_r= 4\|\rho_D-I_r/r\|_{\mathrm{HS}}^2+
       \frac14(3d_0+d_1+d_2+d_3).
\tag{1}
\]

The real form of two standard doublets is Euclidean four-space, with the two \(SU(2)\) factors acting through \(\operatorname{Spin}(4)\to SO(4)\). Pairing \((U_0,U_1)\) and \((U_2,U_3)\) identifies a real spinor with a tuple \(X=(X_a)_{a=1}^r\) of real \(4\times4\) matrices of total squared Frobenius norm one. The last-factor density is their Gram matrix \(G_X\). The six single-doublet skew generators from either pair span \(\mathfrak{so}(4)\) acting on \(M_4(\mathbb R)\) on one side. For every \(a,b\) the \(Z_{ab}\) tests are the real pairings \(\langle X_a,T X_b\rangle_F\), up to fixed nonzero normalization constants. On the left these tests recover the skew part of \(X_bX_a^\top\), and on the right they recover the skew part of \(X_a^\top X_b\). Equivalence of norms for the fixed bases gives two-sided comparability
\[
e_r\asymp
  \|G_X-I_r/r\|_F^2+
  \sum_{a<b}\left(
    \|X_aX_b^\top-X_bX_a^\top\|_F^2+
    \|X_a^\top X_b-X_b^\top X_a\|_F^2
  \right) .
\tag{2}
\]
The implied constants are absolute in these fixed dimensions. In particular the right hand side is zero exactly at the minimum, which is attained by \(X_a=E_{aa}/\sqrt r\). When \(r=1\), the Gram is automatically \(I_1\) and the pairs are absent. Thus every unit spinor minimizes.

## A finite-dimensional rounding lemma with involution

Let \(A_1,\ldots,A_m\) be real symmetric contractions on \(\mathbb R^N\) with \(\|[A_i,A_j]\|_F\le\epsilon\). In the graded version also require \(\Gamma A_i\Gamma=-A_i\) for a fixed orthogonal involution \(\Gamma\). There are commuting real symmetric contractions \(B_i\), satisfying the same grading when prescribed, with \(\|A_i-B_i\|_F\le C_{N,m}\sqrt\epsilon\). The ungraded and graded versions are proved simultaneously.

For \(\epsilon=0\) or \(m=1\) use the given matrices. For \(\epsilon\ge1\) use zero. Otherwise put \(\delta=\sqrt\epsilon\) and cluster the ordered eigenvalues of \(A_1\) by joining consecutive gaps at most \(\delta\). Round \(A_1\) to one value per cluster within its interval, so \(\|B_1-A_1\|_F\le N^{3/2}\delta\). In the graded version the cluster partition is symmetric under sign. Use opposite values in paired clusters and zero in the sign-invariant cluster if it exists. Then \(B_1\) is graded and is scalar on each cluster.

Compress every remaining \(A_i\) to this block decomposition. Their off-block Frobenius norm is at most \(\epsilon/\delta=\sqrt\epsilon\) by the entrywise commutator with \(A_1\) in an eigenbasis. On each cluster projection \(P\), the commutator of \(P A_iP\) and \(P A_jP\) differs from \(P[A_i,A_j]P\) by
\[
-PA_i(I-P)A_jP+PA_j(I-P)A_iP .
\]
Each product has Frobenius norm at most \(\epsilon\). Thus the compressed tuple's defect on each block is at most \(3\epsilon\). The induction hypothesis rounds the \(m-1\) compressions within each block at cost \(O_{N,m}(\sqrt\epsilon)\). In the graded case use the ungraded rounding on a representative of each pair of blocks and copy with \(-\Gamma(\cdot)\Gamma\) to the partner. Use the graded induction on the sign-invariant block. The assembled tuple has the promised exact commutation, grade and norm bounds.

Apply this with
\[
 A_a=\begin{pmatrix}0&X_a\\ X_a^\top&0\end{pmatrix},\qquad
 \Gamma=\operatorname{diag}(I_4,-I_4).
\]
The two commutator blocks of \(A_a,A_b\) are exactly the two defects in (2). Thus for \(\epsilon=O(\sqrt{e_r})\) the rounded tuple gives matrices \(Y_a\) at distance \(O(e_r^{1/4})\) with both cross-product symmetries exact. These matrices are diagonal in common orthogonal left and right frames. To see this, simultaneously diagonalize the commuting symmetric dilations. The involution exchanges each nonzero joint eigenvalue vector \(\lambda\) with \(-\lambda\). For a unit joint eigenvector \(v\) of eigenvalue vector \(\lambda\), \((v\pm\Gamma v)/\sqrt2\) lie in the opposite grading spaces and are coupled by the \(a\)-th dilation with signed value \(\lambda_a\). The common kernel has the same dimensions in both grading signs because the total signs have equal ranks and all nonzero pairs consume them equally. Choose any remaining orthonormal frames there. Frame determinants can be made positive by signs.

For small \(e_r\) the Gram \(G_Y\) is invertible and within \(O(e_r^{1/4})\) of \(I_r/r\). Change the tuple by the coefficient matrix \(r^{-1/2}G_Y^{-1/2}\). The new Gram is \(I_r/r\) and the common diagonalization persists under coefficient mixing. The cost is \(O(e_r^{1/4})\) by spectral calculus near a positive scalar matrix. This reaches the minimizing set. For \(e_r\) bounded away from zero the unit-sphere diameter gives the same form of estimate.

## The better estimate at full rank

For \(r=4\), choose an exact minimizing frame \(Y\) within the coarse estimate. The \(2Y_a\) are an orthonormal basis of the four-dimensional common diagonal space. In its left and right frames, choose a unit coefficient vector \(u\) such that
\[
 \sum_a u_aY_a=\frac{\operatorname{diag}(1,2,3,4)}{2\sqrt{30}} .
\]
The symmetric dilation \(A=\sum_a u_a A_a\) of the corresponding \(X\) combination is \(O(e_4^{1/4})\)-close to the dilation of this diagonal matrix in those frames. The latter has eight simple, nonzero, positively separated eigenvalues. For all sufficiently small \(e_4\), Weyl's inequalities give uniform positive separation for \(A\). Every \(\|[A,A_a]\|_F\) is \(O(\sqrt{e_4})\) by (2) and \(\|u\|_2=1\).

Project every \(A_a\) onto the diagonal in a spectral basis of \(A\). The off-diagonal Frobenius norm is bounded by the commutator norm divided by the minimum gap, giving error \(O(\sqrt{e_4})\). This projection preserves the grading because \(\Gamma\) permutes the simple eigenlines of \(A\) in opposite-sign pairs. The projected dilations commute. The Gram correction above now costs \(O(\sqrt{e_4})\) by (2). This proves the exponent \(1/2\), and again the diameter handles larger errors.

## Sharpness

Take
\[
 P=\begin{pmatrix}0&1\\1&0\end{pmatrix},\qquad
 Q=\begin{pmatrix}1&0\\0&-1\end{pmatrix}.
\]
These are symmetric, traceless and orthogonal in Frobenius norm, have squared norm two, and satisfy \([P,Q]\ne0\).

For \(r=2\) let \(c_t=(2(1+2t^2))^{-1/2}\) and put
\[
 X_1(t)=c_t\,\operatorname{diag}(I_2/\sqrt2+tP,0,0),\qquad
 X_2(t)=c_t\,\operatorname{diag}(tQ,1,0).
\]
Their Gram is exactly \(I_2/2\). Both commutator blocks in (2) are supported on the upper \(2\times2\) block, where they equal \(c_t^2t^2[P,Q]\). Hence \(e_2\asymp t^4\). Suppose along a sequence \(t\to0\) an exact minimizer differed by \(o(t)\) from each matrix. In the upper \(2\times2\) blocks of the sum of its left and right cross-commutators, the scalar baseline \(c_t I_2/\sqrt2\) cancels identically against every second block \(V\):
\[
(c_t/\sqrt2)(V^\top-V+V-V^\top)=0.
\]
The leading remaining term is \(2c_t^2t^2[P,Q]+o(t^2)\); products from entries outside that block are \(o(t^2)\) since the corresponding off-diagonal blocks of the starting tuple vanish. This contradicts exact commutation. Therefore the distance is bounded below by a positive constant times \(t\) for small positive \(t\).

For \(r=3\) use
\[
 X_1(t)=\frac1{\sqrt6}\operatorname{diag}(I_2,0,0),\quad
 X_2(t)=\frac{\operatorname{diag}(tP,1,0)}{\sqrt{3(1+2t^2)}},\quad
 X_3(t)=\frac{\operatorname{diag}(tQ,0,1)}{\sqrt{3(1+2t^2)}} .
\]
The Gram is \(I_3/3\); the first matrix has zero defect with the other two, while the second and third give nonzero commutator \(t^2[P,Q]/(3(1+2t^2))\) in both blocks. Thus \(e_3\asymp t^4\). In a putative exact minimizer differing by \(o(t)\), the upper \(2\times2\) block of the left cross-commutator of the second and third matrices has the same nonzero leading coefficient. The two baseline blocks are zero there, and the off-block terms are again \(o(t^2)\). This proves the claimed lower bound on distance.

For \(r=4\) use \(X_1(t)=(E_{11}+tE_{12})/(2\sqrt{1+t^2})\) and \(X_a=E_{aa}/2\) for \(a=2,3,4\). The Gram is \(I_4/4\), and the left commutator with \(X_2\) has Frobenius norm proportional to \(t/\sqrt{1+t^2}\). All defects are \(O(t)\), so \(e_4\asymp t^2\). The cross-commutator is uniformly Lipschitz on bounded tuples and vanishes on all minimizers. It follows that the distance is \(\Omega(t)\). In all three examples the equality set is closed, so absence of any \(o(t)\)-approximation implies a constant lower bound on the distance divided by \(t\). The exponents are sharp.
