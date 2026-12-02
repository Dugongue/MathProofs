# Sharp buffered Ritz bounds for a single target eigenspace

Let \(A\) be a complex matrix, let \(\lambda\) be an eigenvalue, and let \(V\subseteq\ker(A-\lambda I)\) have dimension \(d\ge1\). Let \(Q\) be an orthonormal basis of an arbitrary \(k=d+r\) dimensional trial space, with \(r\ge0\). Its principal angles to \(V\) have sines \(t_1\ge\cdots\ge t_d\). Write \(B=A-\lambda I\), \(M=\|B\|_2\), and choose a coupling budget \(0\le\eta\le1\) with \(\|P_VB\|_2\le M\eta\). The case \(M=0\) is immediate. In the notation of the Simons problem, these are the angles to \(\mathcal Q=\widehat{\mathcal V}+\mathcal W\). The largest sine is bounded by the sine of the largest angle to \(\widehat{\mathcal V}\). [Amsel et al., Problem 3.4](https://arxiv.org/html/2602.05394v3#S3.SS3)

Put \(c(t)=\sqrt{1-t^2}\), \(a(t)=\min\{\eta,c(t)\}\), and
\[
  \phi(\eta,t)=c(t)a(t)+t\sqrt{1-a(t)^2}.
\]
Thus \(\phi(0,t)=t\). For \(\eta\ge c(t)\), one has \(\phi(\eta,t)=1\). For \(\eta<c(t)\), the value is \(c(t)\eta+t\sqrt{1-\eta^2}\).

## Exact minimax theorem with an angle profile

Order the Ritz distances by modulus in decreasing order, \(\rho_1\ge\cdots\ge\rho_k\). For every \(1\le j\le d\),
\[
  \prod_{i=1}^{r+j}\rho_i
  \ \le\ M^{r+j}\prod_{\ell=1}^j t_\ell\phi(\eta,t_\ell).
\]
In particular, at least \(d-j+1\) Ritz values, counted with algebraic multiplicity, lie in the closed disk about \(\lambda\) of radius
\[
  R_j=M\left(\prod_{\ell=1}^j t_\ell\phi(\eta,t_\ell)\right)^{1/(r+j)}.
\]
For each \(j\) independently, both inequalities are sharp for every angle profile and coupling budget over a sufficiently large ambient dimension. The sharp examples can have \(\lambda\) of algebraic and geometric multiplicity exactly \(d\). When \(\eta=0\), they can have normal \(A\) and spectral gap \(M\) from the remaining eigenvalues. For the bound on all \(d\) desired values, sharpness holds in dimension \(d+r+1\) if the specified profile has one nonzero angle and \(d-1\) zero angles.

### Upper bound

Choose principal coordinates for \(V\) and the trial space. In \(Q\), take \(d\) principal columns \(q_i\) and \(r\) remaining columns spanning a space \(U\subset V^\perp\). The singular values of \(P_{V^\perp}Q\) are \(r\) copies of one followed by the \(d\) values \(t_i\). For \(1\le j\le d\), let \(Y_j\) be the span of \(q_j,\ldots,q_d\). Every unit vector \(y\in Y_j\) has \(p=\|P_{V^\perp}y\|_2\le t_j\).

For each unit \(w\), let \(\alpha=\|P_VBw\|_2/M\). Orthogonality of \(V\) and \(V^\perp\) gives
\[
 \frac{|y^*Bw|}{M}
 \le \sqrt{1-p^2}\,\alpha+p\sqrt{1-\alpha^2},
 \qquad 0\le p\le t_j,\quad 0\le\alpha\le\eta.
\]
The maximum on this rectangle is \(\phi(\eta,t_j)\). In fact set \(p=\sin u\) and \(\alpha=\sin v\) with \(u,v\in[0,\pi/2]\). The expression equals \(\sin(u+v)\). If \(\arcsin t_j+\arcsin\eta\le\pi/2\), the maximum occurs at the upper endpoints. Otherwise the maximum is one and can be attained at \(p=t_j,\alpha=c(t_j)\).

In the \(Q\) coordinates, subtract from \(Q^*B\) its projection onto the \(r+j-1\) rows orthogonal to \(Y_j\). The residual norm is the norm of the rows corresponding to \(Y_j\), at most \(M\phi(\eta,t_j)\). The singular-value min–max principle therefore gives
\[
 s_{r+j}(Q^*B)\le M\phi(\eta,t_j).
\]
Because \(BV=0\), the shifted Ritz matrix is
\[
 Q^*BQ=(Q^*B)(P_{V^\perp}Q).
\]
For \(m=r+j\), the operator norm of the \(m\)-th exterior power of either factor is the product of its \(m\) largest singular values. The first \(r\) singular values of \(Q^*B\) are each at most \(M\). The \(m\)-th exterior power of the product has norm bounded by the product of the exterior-power norms of the factors. Its spectral radius is \(\prod_{i=1}^m\rho_i\), by triangularizing \(Q^*BQ\) over \(\mathbb C\) and taking exterior powers. Combining these facts proves the product inequality. Finally, \(\rho_m^m\le\prod_{i=1}^m\rho_i\), giving the claimed count.

### Sharp examples

Take \(M=1\) and \(\lambda=0\). Use orthonormal target vectors \(v_i\), exterior vectors \(f_i\), and buffer vectors \(u_1,\ldots,u_r\). Put \(q_i=c(t_i)v_i+t_i f_i\), and use the \(q_i\) and \(u_l\) as the trial basis. Make \(A v_i=0\). Choose the first \(j\) target directions active. On the ordered active source basis consisting of \(f_1,\ldots,f_j,u_1,\ldots,u_r\), send each basis vector to the output indexed by its successor in a single cycle. An output indexed by \(f_i\) is
\[
 a(t_i)v_i+\sqrt{1-a(t_i)^2}\,f_i
\]
and an output indexed by \(u_l\) is \(u_l\). When an active \(t_i=0\), one may choose the output \(f_i\) instead. The outputs are orthonormal, so this restriction has norm one and its projection to \(V\) has norm at most \(\eta\). For every inactive direction \(i>j\), give the ambient space a fresh exterior basis vector \(h_i\) orthogonal to the trial space and exchange \(f_i,h_i\) by a unitary two-cycle. Inactive Ritz values are exactly zero.

The active Ritz block is a weighted cyclic shift. Each input \(q_i\) supplies the factor \(t_i\) and each row corresponding to \(q_i\) supplies \(\phi(\eta,t_i)\) when \(t_i>0\). The product of the active weights is exactly \(\prod_{i=1}^j t_i\phi(\eta,t_i)\), including the case of an active zero angle. Its characteristic polynomial is \(z^{r+j}-\prod_{i=1}^j t_i\phi(\eta,t_i)\). Consequently all active eigenvalues have modulus \(R_j\). In the ambient matrix the compression to \(V^\perp\) is invertible. For an active positive angle \(a(t_i)\le c(t_i)<1\), so every weight of the active exterior cycle is nonzero. The zero-angle output choice and the inactive unitary cycles are also invertible. Thus zero has algebraic and geometric multiplicity exactly \(d\). If \(\eta=0\), the entire exterior is unitary, giving the asserted gap and normality. For the one-angle \(j=1\) example the zero-angle inactive directions can be included exactly in the trial space and require no auxiliary exterior vectors. Scaling and shifting give arbitrary \(M>0,\lambda\).

The upper and lower radii here are exact for the indicated parameter class. When \(j=1\), they give the sharp uniform small-angle exponents \(1/(r+1)\) for fixed positive coupling budget and \(2/(r+1)\) for reducing \(V\). In particular, allowing buffer dimension to grow prevents a uniform angle-only rate even for normal \(A\) of bounded norm with a fixed ambient spectral gap. For instance \(t=e^{-(r+1)}\) in the normal construction gives nearest active Ritz distance \(e^{-2}\). For a nonreducing fixed-matrix sequence with \(d=1\), take the same cycle but fix the last output \(\alpha v+\sqrt{1-\alpha^2}f\) with \(0<\alpha<1\), and send the angle to zero. Its ambient exterior gap is \((1-\alpha^2)^{1/(2(r+1))}\) and the active Ritz modulus is asymptotic to \((\alpha t)^{1/(r+1)}\). For a fixed dimension all estimates hold across every buffer orientation.

## Exact orientation dependence away from buffer resonance

For a general invariant subspace \(V\), write \(A\) relative to \(V\oplus V^\perp\) as
\[
  A=\begin{pmatrix}A_0&C\\0&D\end{pmatrix}.
\]
When the largest angle to the trial space is less than \(\pi/2\), let \(U\) now denote an isometry onto the intersection of the trial space with \(V^\perp\). The orthogonal complement of that intersection within the trial space is the graph of a map \(X:V\to V^\perp\cap\operatorname{ran}(U)^\perp\). Put \(D_U=U^*DU\) and, for \(z\notin\sigma(D_U)\), define
\[
 P_z=I-U(D_U-zI)^{-1}U^*(D-zI).
\]
This is the projection onto \(\ker U^*(D-zI)\) along \(\operatorname{ran}(U)\). In the orthonormal graph basis \(\binom{I}{X}(I+X^*X)^{-1/2}\), followed by the buffer basis, block elimination gives the exact determinant factorization
\[
 \det(Q^*AQ-zI)=
 \frac{\det(D_U-zI)}{\det(I+X^*X)}
 \det\!\left[A_0-zI+(C+X^*(D-zI))P_zX\right].
\]
To check it, the unnormalized Gram matrix is \(\operatorname{diag}(I+X^*X,I)\). The graph block of the shifted pencil is \(A_0-zI+CX+X^*(D-zI)X\). Its two off-diagonal blocks are \((C+X^*(D-zI))U\) and \(U^*(D-zI)X\), so subtracting their buffer Schur product gives the displayed factor.

For \(d=1\), fix a unit exterior direction \(e\perp\operatorname{ran}(U)\), put \(X=\tau e\) for real \(\tau\to0\), and assume \(\lambda=A_0\notin\sigma(D_U)\). Set \(f_1(z)=CP_z e\) and \(f_2(z)=e^*(D-zI)P_z e\). The unique local Ritz branch satisfies
\[
 z(\tau)=\lambda+\tau f_1(\lambda)+
 \tau^2\bigl(f_2(\lambda)+f_1'(\lambda)f_1(\lambda)\bigr)+O(\tau^3).
\]
This follows by applying the implicit function theorem to \(\lambda-z+\tau f_1(z)+\tau^2f_2(z)=0\) and equating the coefficients of the first two powers of \(\tau\). Thus the exact local order is one when \(f_1(\lambda)\ne0\), two when \(f_1(\lambda)=0\ne f_2(\lambda)\), and the Ritz value equals \(\lambda\) at every \(\tau\) when both coefficients vanish. The last assertion follows by substitution into the exact determinant identity. It also explains how a nonreducing ambient operator can have quadratic or exact Ritz accuracy in selected orientations.

For equal angle and equal ambient spectrum, the buffer alone can change the order. Take \(A=\operatorname{diag}(0,1,-1,2)\), \(V=\operatorname{span}(e_0)\), and graph direction \(e=(e_1+e_2)/\sqrt2\). With buffer \(e_3\), zero is exact. With buffer \((e_1-e_2)/\sqrt2\), the shifted Ritz matrix in the normalized graph coordinate and the buffer is \(\left(\begin{smallmatrix}0&t\\t&0\end{smallmatrix}\right)\), giving Ritz values \(\pm t\) for the very same \(t=\sin\angle(V,\mathcal Q)\).

These are written proofs for the exact-arithmetic extraction problem. Jia and Stewart previously proved unconditional Ritz-value convergence for a simple target and, using a small compression perturbation and spectral variation, multiplicity-respecting convergence for a general invariant target block in fixed trial dimension. The results here give exact minimax radii for a single target eigenspace with its multiplicities counted and describe the effect of the actual buffer by an exact transfer formula. Exterior-power bounds of this kind use the classical eigenvalue–singular-value product inequality. [Jia and Stewart, simple target](https://drum.lib.umd.edu/items/de68ca82-5bad-4207-96ae-be3428a2b397) · [Jia and Stewart, invariant target block, Corollary 4.2](https://drum.lib.umd.edu/items/f9aa89fd-443e-4886-acd1-63af454bf601) · [Embree, Ritz-value localization](https://doi.org/10.1137/120872693)
