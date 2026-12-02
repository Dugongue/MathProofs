# Exact Ritz bounds at a peripheral eigenvalue

Let \(A\) be a complex matrix with \(\|A-cI\|_2\le L\), and let \(\lambda\) be an eigenvalue satisfying \(|\lambda-c|=L>0\). Let \(V\) be any \(d\)-dimensional subspace of its eigenspace. Take a \((d+r)\)-dimensional trial space \(\mathcal Q\) whose largest principal-angle sine from \(V\) is at most \(\eta\), with \(0\le\eta\le1\). Thus the hypothesis holds when \(\mathcal Q\) contains a \(d\)-dimensional approximate invariant subspace with that angle bound. Ritz values below include algebraic multiplicities.

**Theorem.** At least \(d\) Ritz values lie in the closed disk with center \(\lambda-\beta(\lambda-c)\) and radius \(L\beta\), where
\[
\beta=\frac{(r+1)\eta^2}{1+r\eta^2}.
\]
In particular at least \(d\) lie within distance \(2L\beta\) of \(\lambda\). The distance guarantee is best possible for every \(r,d,\eta\), already for matrices whose normalization \((A-cI)/(\lambda-c)\) is unitary. For fixed \(r\) the exact radius is quadratic in \(\eta\), including buffers that contain Ritz values arbitrarily close to \(\lambda\).

The [Simons Workshop Problem 3.4](https://arxiv.org/html/2602.05394v3#S3.SS3) asks for conditions under which a buffer does not destroy Ritz accuracy. The operator-norm disk condition above is one such condition. The subsequent numerical-range bound uses the different assumption of a supporting half-plane.

## Proof of the disk guarantee

Normalize to \(\lambda=1,c=0,L=1\). For a contraction \(A\), any \(v\) with \(Av=v\) also satisfies \(A^*v=v\). Indeed \(I-A^*A\) is positive semidefinite and has zero quadratic form on \(v\), so \(A^*Av=v\). Thus \(V\) reduces \(A\).

Use an orthonormal principal basis \(q_i=\sqrt{1-s_i^2}\,v_i+s_i u_i\) for the first \(d\) directions in \(\mathcal Q\), where \(v_i\in V\) and \(s_i\) is the sine of the corresponding principal angle. Directions with \(s_i=0\) are exact Ritz eigenvectors and reduce the compression. Remove them first. If all are exact the result follows, and otherwise this removal leaves \(r\) unchanged. In the remaining space the \(u_i\in V^\perp\) are orthonormal, and the \(r\) remaining orthonormal trial vectors in \(V^\perp\) are orthogonal to them. This follows from the principal-vector orthogonality identities, including when a remaining angle is \(\pi/2\). With \(C\) the compression of \(A|_{V^\perp}\) to these complementary directions, and \(D=\operatorname{diag}(s_1,\ldots,s_d,1,\ldots,1)\), the Ritz compression is
\[
T=I-D(I-C)D,\qquad \|C\|_2\le1.
\]
Here \(d\) denotes the remaining number of target directions. In particular \(D\) is invertible.

For \(0<\epsilon<1\), set \(C_\epsilon=(1-\epsilon)C\), \(T_\epsilon=I-D(I-C_\epsilon)D\), and \(R=(I-T_\epsilon)^{-1}\). For \(R_C=(I-C_\epsilon)^{-1}\), direct multiplication gives
\[
 R_C+R_C^*-I=R_C^*(I-C_\epsilon^*C_\epsilon)R_C\succeq0.
\]
Consequently
\[
 H=\operatorname{Re}R
 =D^{-1}(\operatorname{Re}R_C)D^{-1}
 \succeq \tfrac12 D^{-2}.
\]
In particular \(H\succeq I/2\), and on the first \(d\) coordinates its quadratic form is at least \(1/(2\eta^2)\) times the squared norm.

Order a unitary Schur triangularization of \(R\) by decreasing real part of its diagonal entries. The subspace of its last \(m=r+1\) basis vectors intersects the first \(d\) coordinate subspace in a nonzero vector by dimension. Take that vector to be unit and extend it to an orthonormal basis of the last-\(m\) subspace. The trace of \(H\) on this subspace is at least \((r+\eta^{-2})/2\), because the chosen vector has quadratic form at least \(1/(2\eta^2)\) and each remaining basis vector has quadratic form at least \(1/2\). The same trace is the sum of the real parts of the last \(m\) eigenvalues, each at most the \(d\)-th largest real part. At least \(d\) eigenvalues of \(R\) therefore have real part at least
\[
 b=\frac{r+\eta^{-2}}{2(r+1)}=\frac1{2\beta}.
\]

The corresponding eigenvalues \(\mu\) of \(T_\epsilon\) satisfy \(\operatorname{Re}(1-\mu)^{-1}\ge b\). This is equivalent to \(|\mu-(1-\beta)|\le\beta\) by multiplying the inequality by \(|1-\mu|^2\) and completing the square. Algebraic multiplicities are preserved under the rational transformation. As \(\epsilon\to0\), continuity of the eigenvalue multiset gives the same count in the closed disk for \(T\). The removed exact eigenvalues are also in the disk. Rescale to obtain the theorem.

The same trace argument retains angle-by-angle information. Order the nonzero sines by \(s_1\le\cdots\le s_d\). For \(1\le k\le d\), take the last \(d+r-k+1\) Schur basis vectors and bound the trace below by the sum of the corresponding number of smallest eigenvalues of \(D^{-2}/2\). This yields \(k\) Ritz values in a tangent disk with normalized radius
\[
 \frac{d+r-k+1}{r+\sum_{i=k}^d s_i^{-2}}.
\]
Any exact directions removed before applying this statement can be added back to the count.

## Attainment for every angle and buffer dimension

Let \(m=r+1\). Take the \(m\)-dimensional nilpotent shift \(J\) with ones on its first subdiagonal and put \(u=(1,\ldots,1)^T/\sqrt m\). For \(0<\eta\le1\), define
\[
 a=\frac{\eta^{-2}-1}{m},\qquad
 \mu=\frac{a-1}{a+1},\qquad
 T=(J+\mu I)(I+\mu J)^{-1}.
\]
The matrix \(T\) is triangular with every eigenvalue equal to the real value \(\mu<1\). Its resolvent at 1 is
\[
 R=(I-T)^{-1}=a(I-J)^{-1}-\frac{\mu}{1-\mu}I .
\]
Since \(2\operatorname{Re}(I-J)^{-1}=I+muu^*\), it follows that
\[
 2\operatorname{Re}R=I+am uu^*=D^{-2},
 \qquad D=(I-uu^*)+\eta uu^*.
\]
Put \(C=I-(DRD)^{-1}\). The identity \(2\operatorname{Re}(DRD)=I\), together with the resolvent identity used above, gives \(C^*C=I\), so \(C\) is unitary. It has no eigenvalue 1, because \(I-C\) is invertible.

Take \(A=1\oplus C\) on \(\mathbb C e_0\oplus\mathbb C^m\), with target \(V=\mathbb C e_0\). Use the trial space spanned by \(\sqrt{1-\eta^2}\,e_0+\eta u\) and \(u^\perp\). In the identification of this space with \(\mathbb C^m\) that sends \(u\) to the first trial vector and fixes \(u^\perp\), its compression is \(I-D(I-C)D=T\). All its Ritz values are at distance
\[
 1-\mu=\frac{2m\eta^2}{1+(m-1)\eta^2}
\]
from the target. Thus shrinking either the target-centered radius or the stated tangent disk loses the guarantee. For \(d>1\), add \(d-1\) exact copies of the target eigenvector to both \(V\) and the trial space. The disk still needs to reach \(\mu\) to contain \(d\) Ritz values. The case \(\eta=0\) is exact.

The angle-by-angle disk is also attained for each prescribed rank \(k\) separately, when \(V\) may be a subspace of the full \(\lambda\)-eigenspace. Work in the normalization \(\lambda=1\). If \(s_k=0\), the radius is zero, so assume \(s_k>0\). Choose the first \(k-1\) trial directions to have the prescribed angles to \(V\) by tilting them into additional orthogonal 1-eigenvectors. Those Ritz values are exactly 1. On the remaining \(j=d-k+1\) target directions and the \(r\) buffer directions set
\[
 D=\operatorname{diag}(s_k,\ldots,s_d,1,\ldots,1),\qquad
 H=D^{-2}/2,\qquad b=\frac{\operatorname{tr} H}{j+r}.
\]
A unitary Fourier matrix of size \(j+r\) conjugates \(H\) to a Hermitian matrix \(H'\) with constant diagonal \(b\): every squared modulus of a Fourier entry is \(1/(j+r)\). Take an upper triangular matrix \(R'\) with diagonal \(b\) and strictly upper entries \(2H'_{ij}\). Its Hermitian part is \(H'\), and its eigenvalues are all \(b>0\). Conjugate it back to obtain \(R\), so \(\operatorname{Re}R=H\). As in the preceding construction, \(C=I-(DRD)^{-1}\) is unitary. Use \(I_j\oplus C\) for the ambient operator on this part, tilt the \(j\) target directions with sines \(s_k,\ldots,s_d\) into the first \(j\) coordinates of \(C\), and use its other \(r\) coordinates as the buffer. The compression on this part is \(I-R^{-1}\), with all eigenvalues \(1-b^{-1}\). Hence precisely \(k-1\) Ritz values need lie any closer to 1 than \(b^{-1}\), which is twice the radius of the angle-by-angle tangent disk. This construction realizes the chosen rank for the prescribed angles.

## Optimal order for a supporting half-plane

Suppose instead that \(\lambda\) is an eigenvalue on the boundary of the numerical range of \(A\). With the same trial-space hypothesis and \(r\ge1\), at least \(d\) Ritz values lie within
\[
 \|A-\lambda I\|_2
 \min\{1,\,(2(r+1)(1+\eta)-1)\eta\}
\]
of \(\lambda\). The order \(\min\{1,(r+1)\eta\}\) is optimal up to universal constants, uniformly in \(\eta,r,d\), even for normal \(A\). If \(r=0\), the exact bound is \(\|A-\lambda I\|_2\eta^2\).

Translate, rotate, and scale so that \(\lambda=0\), \(\|A\|_2=1\), and the Hermitian part of \(A\) is positive semidefinite. For \(Av=0\) that Hermitian part kills \(v\), since its quadratic form vanishes on \(v\). It follows that \(A^*v=0\), so \(V\) reduces \(A\). The principal-vector decomposition now gives the compression \(T=DCD\), where \(D=\operatorname{diag}(s_1,\ldots,s_d,1,\ldots,1)\) and \(C\) is an accretive contraction. Exact directions with \(s_i=0\) can be removed first and added back to the final count. For \(r=0\) the entire matrix has norm at most \(\eta^2\), proving its stated bound. The same bound is attained with \(A=0_d\oplus 1\) by tilting one direction through angle sine \(\eta\).

Assume \(\eta>0\) and put \(R=(T+\eta I)^{-1}\), which exists by accretivity. For a unit vector \(x\) in the first \(d\) coordinates, \(\|Tx\|\le\eta\) and \(\operatorname{Re}(x^*Tx)\le\eta^2\), so
\[
 \|(T+\eta I)x\|^2\le 2\eta^2(1+\eta).
\]
Also \(\operatorname{Re}R=R^*\operatorname{Re}(T+\eta I)R\succeq\eta R^*R\). Thus on the image of the target coordinate subspace under \(T+\eta I\), which has dimension \(d\), the Hermitian form of \(R\) is at least \(1/(2\eta(1+\eta))\) times the squared norm. Use a Schur form of \(R\) ordered by decreasing real part. The last \(m=r+1\) coordinate directions in that basis span an \(m\)-space intersecting this high-form subspace, and all other contributions to its Hermitian trace are nonnegative. At least \(d\) eigenvalues of \(R\) therefore have real part at least \(1/(2m\eta(1+\eta))\). Equivalently, at least \(d\) Ritz eigenvalues \(\mu\) lie in the disk of radius \(m\eta(1+\eta)\) centered at \(m\eta(1+\eta)-\eta\). This proves the bound, using \(\|T\|\le1\) for the cap at 1. When \(\eta=0\) the target directions are exact.

For the matching lower bound let \(m=r+1\ge2\) and let \(J\) be the nilpotent shift of order \(m\) as above. Put \(\theta=\pi/(m+1)\), let \(u\) be the real unit vector with coordinates \(\sqrt{2/(m+1)}\sin(j\theta)\) for \(1\le j\le m\), and put
\[
 M=\cos(\theta)I-J,\qquad
 D=(I-uu^*)+\eta uu^*,\qquad
 \tau=\min\{(m+1)\eta,1\},\qquad
 C=\tau D^{-1}M D^{-1}.
\]
The Hermitian part of \(J\) is the symmetric path matrix with off-diagonal entries \(1/2\). Its largest eigenvalue is \(\cos\theta\) with eigenvector \(u\), as is seen by using the \(m\) sine modes \(j\mapsto\sin(kj\theta)\) with distinct eigenvalues \(\cos(k\theta)\). Thus \(M\) and \(C\) are accretive. Also \(u^*Mu=0\), and
\[
 \|Mu\|^2=\|Ju\|^2-\cos^2\theta\le\sin^2\theta,\qquad
 \|M^*u\|^2\le\sin^2\theta.
\]
In the decomposition \(\mathbb C u\oplus u^\perp\), the upper-left block of \(C\) vanishes and each off-diagonal block has norm at most \(\tau\sin(\theta)/\eta\le\pi\). Its lower-right block has norm at most 2. Hence \(\|C\|\le2+2\pi\), uniformly in \(m,\eta\).

Write \(C=H+iK\) with \(H,K\) Hermitian and \(H\succeq0\). The normal accretive matrix \(N=2H\oplus 2iK\) has \(C\) as its compression to the equal-component subspace, via the isometry \(Lx=(x,x)/\sqrt{2}\). Set \(A=0\oplus N\) and \(V=\mathbb C e_0\) in its initial summand. Send \(u\) to \(\sqrt{1-\eta^2}\,e_0+\eta Lu\) and send \(x\in u^\perp\) to \(Lx\) to form the trial space. Its compression is \(DCD=\tau M\), with all eigenvalues equal to \(\tau\cos\theta\ge\tau/2\). As \(\|A\|\le4+4\pi\), normalization loses only a universal factor. If desired, perturb \(H\) by a tiny positive scalar multiple of \(I\) and \(K\) by a tiny real scalar multiple of \(I\) avoiding its finitely many negated eigenvalues. This makes \(N\) invertible while keeping the Ritz values at distance at least \(\tau/4\) from zero by continuity, so zero can be made to have exactly the specified multiplicity. Padding by exact copies of the target gives the example for arbitrary \(d\). All norm and angle constraints are preserved up to the displayed universal norm normalization.
