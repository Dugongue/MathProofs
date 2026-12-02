# A quadratic-versus-linear dichotomy at a boundary eigenvalue

Let \(\lambda\in\partial W(A)\) be an eigenvalue of a finite complex matrix, and set \(E=\ker(A-\lambda I)\). Let \(\mathcal V\) be any \(d\)-dimensional subspace of \(E\). The entire eigenspace \(E\) reduces \(A\). In fact, rotate \(B=A-\lambda I\) so that \(H=\operatorname{Re}B\succeq0\), using a supporting line at zero. If \(Bv=0\), then \(v^*Hv=0\) and therefore \(Hv=0\), giving \(B^*v=0\). Rotation does not affect this conclusion.

**Theorem.** The following conditions are equivalent when \(E^\perp\ne0\).

1. There is a center \(c\ne\lambda\) for which \(\|A-cI\|_2\le|\lambda-c|\).
2. \(\lambda\notin W(A|_{E^\perp})\).
3. For every fixed buffer dimension, the \(d\)-th closest Ritz value to \(\lambda\) has a uniform quadratic error bound over all trial orientations as the largest principal-angle sine from \(\mathcal V\) tends to zero.

In condition 3, the constants may depend on the fixed \(A,\lambda,\mathcal V\) and the fixed buffer dimension. If condition 2 fails, a buffer of dimension one already has a linear error along an explicit graph ray. When \(E^\perp=0\) every trial is exact.

## The norm disk

Write \(B=A-\lambda I\), \(c-\lambda=R e^{i\theta}\). Squaring the norm inequality in condition 1 gives exactly
\[
       B^*B\preceq 2R\,\operatorname{Re}(e^{-i\theta}B).
\]
On \(E^\perp\) the left side is positive definite, since \(E^\perp\) reduces \(B\) and \(B\) has no kernel there. Hence the numerical range of \(B|_{E^\perp}\) is contained in a strictly positive half-plane after rotation, so excludes zero. Conversely, if this compact convex numerical range excludes zero, strict separation gives a rotation for which \(H=\operatorname{Re}(e^{-i\theta}B)\) satisfies \(H|_{E^\perp}\succeq \delta I\) for some \(\delta>0\). With \(R=\|B\|^2/(2\delta)\), the displayed inequality holds on \(E^\perp\), and it is equality on \(E\). This constructs the norm disk. The [peripheral disk theorem](Peripheral.md) gives the quadratic bound under condition 1, including every buffer orientation.

## Linear splitting when separation fails

Rotate and translate so that \(\lambda=0\) and \(H=\operatorname{Re}B\succeq0\). If \(0\in W(B|_{E^\perp})\), choose a unit \(w\in E^\perp\) with \(w^*Bw=0\). Then \(Hw=0\) and \(B^*w=-Bw\). Set \(g=\|Bw\|>0\) and \(e=Bw/g\). The vectors \(w,e\) are orthonormal in \(E^\perp\). Take a unit target vector \(v\in\mathcal V\), tilt it to \(q=\sqrt{1-t^2}v+t e\), keep an orthonormal basis of \(\mathcal V\ominus\mathbb C v\) exactly, and use \(w\) as the one-dimensional buffer. The two-dimensional shifted Ritz block in the \(q,w\) coordinates is
\[
      \begin{pmatrix} t^2 e^* B e & tg\\ -tg&0\end{pmatrix}.
\]
The other \(d-1\) Ritz values are exactly zero. After division by \(t\), the displayed block has distinct limits \(\pm i g\), so its two Ritz values are \(\pm i g t+O(t^2)\). Thus the \(d\)-th closest Ritz value has error \(g t+O(t^2)\), excluding a uniform quadratic guarantee even with buffer dimension one.

## Two consequences

**A tangent disk for the numerical range can still allow linear error.** Take
\[
     A=0\oplus\begin{pmatrix}0&i\\i&1\end{pmatrix},
     \qquad \lambda=0,\qquad \mathcal V=\mathbb C e_0 .
\]
For a unit vector with exterior coordinates \(u,v\), its Rayleigh quotient is \(z=|v|^2+2i\operatorname{Re}(\bar u v)\). Hence \(|z|^2\le4|v|^2=4\operatorname{Re}z\), so the whole numerical range lies in the disk centered at \(2\) with radius \(2\). The line \(\operatorname{Re}z=0\) meets the numerical range only at zero, so zero is exposed. Yet the exterior first coordinate supplies \(w^*Aw=0\) and \(Aw\ne0\). With the second exterior coordinate as the tilt and the first as buffer the Ritz polynomial is \(z^2-t^2z+t^2\). Both distances are exactly \(t\) for \(0<t\le1\).

**For normal matrices the criterion is a convex-hull test for every eigenvalue.** If \(\lambda\) lies outside the convex hull of the *other distinct* eigenvalues, condition 1 follows by strict separation and the same norm-disk calculation. If it lies in that convex hull, take an exterior unit vector \(w\) realizing zero as a Rayleigh quotient of \(B\). Both \(Bw\) and \(B^*w\) are nonzero and orthogonal to \(w\). Choose a unit \(e\in E^\perp\cap w^\perp\) so that both \(e^*Bw\) and \(w^*Be\) are nonzero. Such \(e\) exists by avoiding the two proper hyperplanes. With the same one-dimensional buffer, the two-dimensional Ritz block divided by \(t\) now tends to the matrix with zero diagonal and those two off-diagonal entries. Its eigenvalues are nonzero, again excluding a uniform quadratic guarantee. When there are no other distinct eigenvalues the normal matrix is scalar.

These are fixed-matrix statements. A one-dimensional buffer is enough to distinguish the two cases. The norm-disk upper bound also gives an exact dimension-dependent constant, as described in the [peripheral theorem](Peripheral.md).
