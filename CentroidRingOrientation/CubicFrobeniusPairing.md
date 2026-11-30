# Signed isomorphism from the cubic Frobenius pairing in socle degree four

Let \(F=\mathbb F_3\). Let \(D\) be a finite, commutative, local unital \(F\)-algebra with scalar residue. It is supplied by a multiplication table in an ordered \(F\)-basis. Put \(A_i=\mathfrak m^i/\mathfrak m^{i+1}\), with \(A_0=F\). Assume \(A=\bigoplus_{i=0}^4 A_i\) is Gorenstein of socle degree four. In particular \(S=A_4\) is a line and multiplication gives perfect pairings \(A_i\times A_{4-i}\to S\). Define
\[
 V=A_1,\qquad n=\dim_F V,\qquad R=\ker(\operatorname{Sym}^2_F V\to A_2)
\]
and the alternating \(S\)-valued form
\[
 \Omega(x,y)=x^3y-y^3x,\qquad T=\operatorname{rad}\Omega.
\]
The map \(\Omega\) is \(F\)-bilinear because cubing on a commutative algebra in characteristic three is additive and the ground field is \(F\). Let \(2q=\dim(V/T)\).

**Theorem.** On this class there is a deterministic polynomial-time many-one reduction from specified-sign ring isomorphism to ordinary ternary TI over \(F\), provided \(\dim R=O(\log M)\) and either \(n\) is odd or \(\dim T=O(\log M)\), where \(M\) is the input size. The reduction works on undecorated multiplication tables. It applies in particular to the even-length centroid inputs, and solves both odd self-automorphism and promised relative orientation there. The same proof works whether or not \(D\) itself is graded.

To prove the theorem, a ring isomorphism \(g:D\to D'\) induces a graded isomorphism on \(A\). Choose a frame on the line \(S\) and let \(s\in F^\times\) be the scalar of the induced socle map in the endpoint frames. Choose a basis of \(V\) containing a basis of \(T\) followed by lifts of a symplectic basis of \(V/T\) relative to the \(S\) frame. Use the dual basis of \(A_3\) relative to the same line frame. The contribution to the determinant from \(A_0,A_1,A_3,A_4\) in these frames is \(s^{n+1}\): the graded map on \(A_3\) has determinant \(s^n/\det(g|_V)\). For \(A_2\), choose a basis of \(R\) and complete it by lifts of a chosen \(A_2\) basis. Let \(d_D\) be the determinant of this concatenated basis relative to the symmetric-square monomial basis coming from \(V\). The symmetric-square determinant formula and exact sequence give
\[
 \det(g|_{A_2})=\frac{d_D}{d_{D'}}\,\frac{\det(g|_V)^{n+1}}{\det(g|_R)} .
\]
The induced map on \(V/T\) has symplectic similitude multiplier \(s\), and its determinant in the chosen symplectic frames is \(s^q\). This follows from the Pfaffian congruence identity \(\operatorname{Pf}(P^TJP)=\det(P)\operatorname{Pf}(J)\) for a standard symplectic matrix \(J\). The identity follows over characteristic zero by the top exterior power and holds over \(F\) by its polynomial identity over the integers, without dividing by a potentially vanishing factorial in \(F\). Thus \(\det(g|_V)=s^q\det(g|_T)\). If \(\Delta_D\) is the determinant of the raw-basis expansion of the chosen graded frame lifted to \(D\) and \(\beta_D=\Delta_D/d_D\), the full equality is
\[
 \det_F g
  =\frac{\beta_{D'}}{\beta_D}\,
    s^{(1+q)(n+1)}\,\det(g|_T)^{n+1}\,\det(g|_R)^{-1}.
\]
When \(n\) is odd, the contributions of \(T\) and \(S\) disappear since every sign has square one. Otherwise all sign factors in the formula are carried by \(R,T\), and possibly the line \(S\).

To compile a prescribed sign, keep the original ring multiplication and link the radical powers and their graded quotients by canonical inclusions and projections. Only degrees \(0,\ldots,4\) occur. Attach the balanced symmetric square, its relation kernel, and the radical \(T\) using the induced linear and bilinear maps. For each needed factor on \(R\) or \(T\), attach its exterior algebra with the degree-one inclusion and the top-line inclusion. These have polynomial dimension by the logarithmic hypotheses. They force the determinant action on the top lines. Include the socle line if its exponent is odd. Combine at most three lines by bilinear tensor-product maps and mark the chosen product volume at the source and the required volume, including the endpoint calibration, at the target. Over \(F\) inverse signs equal signs. Each original isomorphism induces all these maps and extends through the marked volume exactly at the requested sign. The system has a fixed number of tensors of order at most three and compiles to one ordinary TI instance by [Grochow, Qiao, Tang, and Zhang, Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4). Gaussian elimination computes the radical, the spaces, their bases, the perfectness and width checks, and the calibration. A mismatch of compatible dimensions is an ordinary negative instance.

## Unbounded scalar-residue examples outside complete intersections

Let \(n\) be a positive multiple of \(12\). Let \(x_1,\ldots,x_n\) be a basis of \(V\). On the polynomial space \(\operatorname{Sym}^4_F V\) define \(\lambda\) by the following monomial values:
\[
 \lambda(x_i^2x_j^2)=1\ (i<j),\qquad
 \lambda(x_{2k-1}^3x_{2k})=1,\qquad
 \lambda(x_i^4)=
 \begin{cases}0&i\text{ odd},\\2&i\text{ even}.\end{cases}
\]
All other monomial values are zero. Define \(D\) as the polynomial algebra modulo the homogeneous ideal whose degree-\(i\) component, for \(0\le i\le4\), is the annihilator under \((a,b)\mapsto\lambda(ab)\) against degree \(4-i\), and which contains all degrees above four. It is an ideal because multiplication by a homogeneous element can be moved into the complementary argument. The quotient pairings are perfect by construction and the degree-four quotient has dimension one. Every nonzero positive-degree class below degree four pairs nontrivially with some positive-degree class. Thus the socle is exactly the degree-four line.

In degree two use the ordered quadratic monomials, separating the squares and the mixed monomials. The matrix on the mixed monomials is the identity. Its coupling to the square block has one entry \(1\) in each odd square row, in the distinct column \(x_{2k-1}x_{2k}\), and nothing in the even square rows. The square block has off-diagonal entries \(1\) and diagonals \(0\) or \(2\) by parity of the index. Its Schur complement after removing the mixed identity block is \(I_n+J_n\), with \(J_n\) the all-ones matrix. This is invertible because \(n=0\) in \(F\). Thus \(R=0\). In the chosen degree-four frame the pairing \(\Omega\) on the degree-one generators is the direct sum of nonsingular alternating planes, so those generators are independent in \(A_1\) and \(T=0\). The Hilbert vector is
\[
 (1,n,n(n+1)/2,n,1).
\]
The length is even since \(4\mid n\). A standard-graded complete intersection on \(n\) generators has last degree at least \(n\), so these examples are outside the complete-intersection theorem. For this family \(q=n/2\) is even and the formula reduces in calibrated frames to the socle sign. This gives one ordinary TI query with only a marked intrinsic line even though the middle has quadratic dimension.

The example can also be made sign-rigid. Set \(\lambda(x_1^4)=2\), changing only that diagonal coefficient. The Schur complement changes from \(M=I_n+J_n\) to \(M+2e_1e_1^T\). Here \(M^{-1}=I_n-J_n\) has first diagonal entry zero, so the determinant is unchanged by the rank-one update. The alternating pairing is unchanged. Put \(C(x,y)=x^3y\) with values in \(S\). The symmetric \(S\)-valued form \(C+C^T\) has rank \(n-1\): each unchanged two-dimensional pair has matrix \(\begin{pmatrix}0&1\\1&1\end{pmatrix}\) in the chosen socle frame, and the first pair has the all-ones matrix of rank one. Any automorphism induces a similitude with multiplier \(s\) on this form and on its nonsingular quotient. Comparing determinants on that quotient gives \(1=s^{n-1}\) over \(F\), since the square of any nonzero determinant is one. Hence \(s=1\) in every self-map and the full algebra is sign-rigid. Reflecting one raw input basis gives an ordinarily isomorphic pair with relative sign \(-1\). This variant shows that the reduction can distinguish a genuine relative-orientation obstruction in the stated large scalar-residue class.

These are written proofs. Publication priority is unverified.
