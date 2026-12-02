# Complete real mutually unbiased bases with one Schmidt spectrum

For every integer \(m\ge 1\), set \(s=2^{2m-1}\). There are \(s+1\) mutually unbiased real orthonormal bases of \(\mathbb R^2\otimes\mathbb R^s\) such that every vector has the squared Schmidt coefficients
\[
\frac{1+\sqrt{2/(s+1)}}2,\qquad \frac{1-\sqrt{2/(s+1)}}2.
\]
The family attains the real bound on the number of mutually unbiased bases, and its common reduced purity \(1/2+1/(s+1)\) is forced for any isoentangled family attaining that bound in this bipartition. An explicit common real orthogonal transformation gives the bases.

## The real bases from binary quadratic phases

Write \(F=\mathbb F_{2^{2m-1}}\) with absolute trace \(\tau\), and index coordinates by \((e,w)\in\mathbb F_2\oplus F\). Use the quadratic forms from the Left to Solve proof of the higher-dimensional variant of Erdős Problem 1066. For \(a\in F\), put
\[
q_a(e,w)=h(aw)+e\tau(aw),\qquad h(w)=\sum_{j=1}^{m-1}\tau(w^{2^j+1}).
\]
The polar form of \(h\) is \(\tau(xy)+\tau(x)\tau(y)\). Indeed, after moving Frobenius powers from one factor to the other under the trace, the polar sum is \(\tau(x\sum_{j=1}^{2m-2}y^{2^j})\). Thus the polar form \(B_a\) of \(q_a\) is
\[
B_a((e,x),(f,y))=\tau(a^2xy)+\tau(ax)\tau(ay)+e\tau(ay)+f\tau(ax).
\]
For \(a\ne b\), write \(\delta=a+b\). A radical vector \((e,x)\) for \(B_a+B_b\) satisfies \(\tau(\delta x)=0\) by pairing with \((1,0)\). Pairing with \((0,y)\) then gives \(\delta^2 x+\delta(\tau(ax)+e)=0\) by nondegeneracy of the field trace pairing. This pairing is nondegenerate since for nonzero \(c\) we have \(\tau(cc^{-1})=\tau(1)=1\). Divide by \(\delta\) and apply \(\tau\), to get \(\tau(ax)+e=0\), then \(x=e=0\).

For each slope \(a\), use the basis of unit vectors with coordinates \((2s)^{-1/2}(-1)^{q_a(e,w)+L(e,w)}\), indexed by linear forms \(L\) on \(\mathbb F_2\oplus F\). A nonzero character has sum zero, giving orthogonality within each slope. For distinct slopes, the squared unnormalized character sum is \(2s\). To see this, square the sum and write the two coordinates as \(x,x+h\). For \(h\ne0\), the resulting sum over \(x\) has a nontrivial linear character because \(B_a+B_b\) is nondegenerate. Only \(h=0\) contributes. This gives squared overlaps \(1/(2s)\). Add the coordinate basis, which has the same unbiasedness by flatness. [Left to Solve proof](https://github.com/lefttosolve2/open-math-agents/blob/1167103595f12c3b1cb03036d8aea0c871919363/proofs/Erdos1066.erdos_1066.variants.higher_dim.lean)

## A common orthogonal transformation

Choose a nonzero \(v\in F\), a linear form \(\ell\) with \(\ell(v)=1\), and a binary quadratic form \(H\) on \(F\) whose polar form has radical \(\langle v\rangle\), with \(H(v)=0\). Such a form is the sum of products of paired coordinates in any complement of \(v\), which has even dimension. The normalized Walsh transform of \((-1)^H\) at a linear form \(\beta\) has square \(2/s\) if \(\beta(v)=0\) and is zero if \(\beta(v)=1\). The zero is cancellation by translation by \(v\). When \(\beta(v)=0\) the sum descends to the complement, where the preceding square-and-translate calculation applies.

First apply the real diagonal sign \(D(e,w)=(-1)^{eH(w)}\) to every vector, mirroring the common diagonal phase step in the harmonic all-purity tight frames. Write a transformed flat vector as \(2^{-1/2}(e_0\otimes u_0+e_1\otimes u_1)\), where both real rows have norm one and
\[
u_0(w)=s^{-1/2}(-1)^{Q(w)+\alpha(w)},\qquad
u_1(w)=(-1)^d u_0(w)(-1)^{H(w)+\beta(w)}.
\]
Here \(Q(w)=h(aw)\), \(\alpha\) is the restriction of \(L\) to \(F\), \(d=L(1,0)\), and \(\beta(w)=\tau(aw)\). The Pauli matrices are \(X=\left(\begin{smallmatrix}0&1\\1&0\end{smallmatrix}\right)\), \(Z=\operatorname{diag}(1,-1)\), and \(Y=\left(\begin{smallmatrix}0&-i\\i&0\end{smallmatrix}\right)\). The qubit reductions of these real vectors have Bloch coordinates \((x,0,0)\) in the \((X,Y,Z)\) axes, with \(x=\langle u_0,u_1\rangle\).

On the second factor define the operator \(K\) by \((Kf)(w)=(-1)^{\ell(w)} f(w+v)\). It is real orthogonal and \(K^2=-I\) since \(\ell(v)=1\). Write \(T=iK\), a Hermitian involution. For \(y'=\langle D\psi,(Y\otimes T)D\psi\rangle\), block multiplication gives \(y'=\langle u_0,Ku_1\rangle\). Expand \(Q(w+v)\) by polarization and use \(H(w+v)=H(w)\). Up to an overall sign this is the same normalized Walsh transform at the linear form
\[
\beta+\ell+B_Q(v,\cdot),
\]
where \(B_Q\) is the polar form of \(Q\). The form evaluates at \(v\) to \(\beta(v)+1\), since \(B_Q(v,v)=0\). Exactly one of \(x,y'\) has square \(2/s\), and the other is zero. [MathProofs harmonic phase construction](https://github.com/Dugongue/MathProofs/blob/97cab48ab2ca92c0ba830a5573041cde985fef27/ETFAllDimensionsAllPurities.lean)

Take a real parameter \(0\le r\le1\). Put \(P=\sqrt{1-r}X+\sqrt r Z\), \(N=-\sqrt r X+\sqrt{1-r}Z\), and let
\[
U=\exp(i\theta P\otimes T)=\cos\theta I-\sin\theta P\otimes K.
\]
This matrix is real orthogonal. Conjugation by \(U\) fixes \(P\otimes I\) and sends \(N\otimes I\), up to the sign convention of the sine term, to \(\cos(2\theta)N\otimes I\pm\sin(2\theta)Y\otimes T\). This follows by expanding the product of \(\cos\theta I\pm i\sin\theta P\otimes T\), using \(PN=-iY\) and \(NP=-PN\). With \(b=\sin^2(2\theta)\), the squared Bloch radius of a flat vector becomes \((2/s)(1-rb)\) when \(x\ne0\), and \((2/s)b\) when \(y'\ne0\). The unmeasured \(Y\) coordinate is zero because the output vector is real.

For a coordinate vector, the input Bloch vector is a unit vector on the \(Z\) axis and \(\langle Y\otimes T\rangle=0\). Its output squared radius is \(r+(1-r)(1-b)=1-b(1-r)\). Choose \(r=1/s\) and \(b=1/(1+r)\). All three radii now equal \(2/(s+1)\). Diagonalizing the reduced qubit matrix gives the claimed coefficients, and the common transformation \(UD\) preserves every overlap.

## Maximality and the forced purity

In dimension \(n=2s\), a real orthonormal basis spans an \((n-1)\)-dimensional subspace of trace-zero real symmetric matrices, using its projector differences from \(I/n\). Distinct mutually unbiased bases give orthogonal subspaces for the trace inner product, because the trace of the product of two distinct-basis projectors is \(1/n\). The dimension of the full trace-zero symmetric space is \((n-1)(n+2)/2\), giving the bound \(s+1\). If equality holds, these subspaces are an orthogonal direct sum of the entire space. For any trace-zero real symmetric matrix \(A\) it follows that \(\sum_{\psi}(\psi^{\mathsf T}A\psi)^2=\operatorname{tr}(A^2)\), where the sum is over all basis vectors, since each basis gives the squared Frobenius norm of its diagonal projection. Taking \(A=X\otimes I\) and \(A=Z\otimes I\) gives average squared Bloch radius \(2/(s+1)\). [Real mutually unbiased bases](https://doi.org/10.1016/j.ejc.2009.11.014)

This is a written proof. The real family attains the real bound on \(\mathbb R^2\otimes\mathbb R^s\). After complexification it has \(s+1\) bases in complex dimension \(2s\). The five complex isoentangled bases of two qubits and the question of full complex families in higher equal local dimensions use the complex bound \(2s+1\). Priority for the real construction remains provisional. [Czartowski, Goyeneche, Grassl and Życzkowski](https://doi.org/10.1103/PhysRevLett.124.090503)
