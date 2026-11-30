# A sign-preserving level-algebra normal form

Work over \(F=\mathbb F_3\). For raw ordered multiplication tables of scalar-residue commutative local algebras of even dimension with radical cube zero, ask if an isomorphism has prescribed determinant \(\epsilon\in\{+1,-1\}\). Comparing a table with itself at \(-1\) tests for odd automorphisms. Comparing ordinarily isomorphic tables at \(+1\) tests relative orientation when all automorphisms are even.

**Theorem.** The signed comparison reduces deterministically in polynomial time to the signed comparison of standard graded, scalar-residue, commutative local level algebras with socle degree three and socle dimension two, given by their unmarked raw multiplication tables. The explicit image family retains the two attainable signs exactly. In the nontrivial even tangent-dimension case, every output isomorphism yields an input isomorphism with the same sign, and every input isomorphism lifts with the requested sign. In the odd tangent-dimension case the construction recovers the attainable sign sets. The proof fixes the change of raw frames at each endpoint independently of any witness.

Thus an ordinary-TI test for the signed comparison on the explicit image family would settle the unrestricted cube-zero problem. This theorem supplies the forward reduction into that family and an explicit reverse recovery on its constructed inputs. It leaves the ordinary-TI test for that family open.

## Relation signs and rank padding

Let \(D\) be the input ring, \(J\) its radical, \(V=J/J^2\), and \(W=J^2\). Choosing a linear section writes \(D=F1\oplus V\oplus W\), and the multiplication is a surjection \(\operatorname{Sym}^2 V\to W\) with kernel \(H\). Any compatible graded map lifts, and arbitrary changes of section are determinant-one shears. Write \(n=\dim V\), and first assume \(n\) is even. Choose bases on \(V,H,W\), and choose lifts of the \(W\)-basis into \(\operatorname{Sym}^2 V\). Let \(d_D\) be the determinant of the concatenated \(H\)-basis and lifted \(W\)-basis in the symmetric monomial basis, and let \(\Delta_D\) be the determinant of the adapted frame \(1,V,W\) in the raw coordinates. For a transporter with induced maps \(P:V\to V'\) and \(P_H:H\to H'\),
\[
\det_F(g)=
 \frac{\Delta_{D'}/d_{D'}}{\Delta_D/d_D}
 \,(\det P)^{n+2}(\det P_H)^{-1}.
\]
Indeed the determinant of \(\operatorname{Sym}^2 P\) is \((\det P)^{n+1}\), and its determinant in the endpoint concatenated frames is the product of its determinants on \(H,W\). Since \(n+2\) is even, the factor from \(P\) is one.

Pad \(V\) to \(U=V\oplus Z\) of even dimension \(N\), choosing \(N\) to be one of \(2n+2,2n+4\). Regard \(H\) as a subspace of \(\operatorname{Sym}^2 U\), put \(B=\operatorname{Sym}^2 U/H\), and make the padded cube-zero ring \(C=F1\oplus U\oplus B\). Pick the value of \(N\) so that \(\dim_F C\) is even. This is possible because the two values give opposite parities to \(N(N+1)/2\), and hence to \(\dim B=N(N+1)/2-\dim H\). The same formula transfers the determinant of \(C\)-maps to the same \(H\), now with the padded endpoint calibration.

For each nonzero \(u\in U\) the linear map \(\mu_u:U\to B\) given by multiplication with \(u\) has rank at least \(\dim Z>N/2\). If \(u\in V\), the products \(uZ\) are linearly independent modulo \(\operatorname{Sym}^2 V\). Otherwise choose the first \(Z\)-basis vector to be the \(Z\)-component of \(u\). If \(ux\) lies in \(\operatorname{Sym}^2 V\), its \(Z^2\) coefficients first give \(x_Z=0\), and its \(ZV\) coefficients then give \(x_V=0\). Thus \(\mu_u\) is injective in the latter case.

Padding preserves more than the two signs. In the forward direction, extend each map on \(V\) along any isomorphism of the \(Z\)'s. In the reverse direction, the smallest supporting subspace of \(H\) lies in \(V\) and is carried to that of \(H'\) by every padded isomorphism. The supporting subspace exists because \(\operatorname{Sym}^2 E\cap\operatorname{Sym}^2 E'=\operatorname{Sym}^2(E\cap E')\), by taking a basis adapted to the intersection. Restrict a padded isomorphism to this support and extend it to a linear map \(V\to V'\). Its action on \(H\) is unchanged, so it induces the required original quotient map on \(W\). The calibrations above recover its original raw sign.

If \(n\) is odd, both signs occur for every ordinarily isomorphic pair, since negating \(V\) and fixing \(W\) is an odd automorphism. First adjoin one square-zero tangent line that annihilates the radical. The enlarged tangent dimension is even and ordinary isomorphism is preserved exactly. In fact the original common radical of \(b:V\times V\to W\) is intrinsic, and the bimap factors through its quotient. Adjoining the line increases only the common radical dimension by one. Ordinary equality of the quotients and of these dimensions therefore gives ordinary equality before adjoining the line. Negating the new line gives both signs on all ordinarily isomorphic enlarged pairs. The remaining construction applies to the enlarged even tangent dimension. Input format mismatches are rejected before construction and can be mapped to fixed pairs of different output dimensions.

## Two dual copies and the intrinsic quotient

Take \(S=F^2\) and form the idealization
\[
 A=C\ltimes(C^*\otimes_F S),\qquad
 (c,m)(c',m')=(cc',\,cm'+c'm),
\]
where \(C\) acts by the dual of multiplication and the second summand has zero self-product. This is a commutative associative local algebra of dimension \(3\dim C\). Give the two dual copies the reversed degree shifted by three, and put
\[
 A_0=F,\qquad
 A_1=U\oplus Y,\quad Y=B^*\otimes S,\qquad
 A_2=B\oplus T,\quad T=U^*\otimes S,\qquad
 A_3=S .
\]
Surjectivity of the padded multiplication generates \(B\) in degree two. Its zero common radical ensures that products \(U Y\) span \(T\): a vector of \(U\) annihilated by all contractions from \(Y\) would have zero multiplication with every vector of \(U\). Products of \(B\) with \(Y\) generate \(S\) by evaluation. Hence these are the radical grades. The socle is exactly \(A_3\). Indeed any element annihilating the radical must have zero component in \(C\), because \(C\) acts faithfully on its full dual and that dual is in the radical. Within the idealization summand, annihilation by the radical of \(C\) means the dual functional factors through \(C/J_C\). This proves the asserted level type.

All the data used below are recoverable under arbitrary ordinary ring isomorphisms, even when the maps do not preserve the displayed grading. Work on the characteristic associated graded ring. For \(\ell=u+y\in A_1\) with \(u\ne0\), multiplication \(A_1\to A_2\) has rank at least \(3\operatorname{rank}\mu_u\). Its image projected to \(B\) has rank \(\operatorname{rank}\mu_u\), and the two dual copies of \(\mu_u^*\) from the \(Y\)-input produce another \(2\operatorname{rank}\mu_u\) inside \(T\). In particular the rank exceeds \(N\). If \(u=0\), multiplication from \(Y\) is zero and only the \(N\)-dimensional \(U\)-input contributes. Thus
\[
 Y=\{\ell\in A_1:\operatorname{rank}(\ell\cdot:A_1\to A_2)\le N\}.
\]
The span \(T\) is the annihilator of \(Y\) in \(A_2\) under multiplication to \(S\), by the full evaluation \(Y\times B\to S\). Multiplication on \(A_1/Y\) with output in \(A_2/T\) recovers the padded bimap \(U\times U\to B\). The rank threshold is itself intrinsic on the image family. The two radical dimensions give \(N=(2\dim A_2-\dim A_1)/3\) as an integer equality. It is not necessary to enumerate the rank locus to construct the output tables.

## Sign calculation on the same transporter

Let an arbitrary ring isomorphism \(A\to A'\) induce \(P,Q,F_S\) on \(U,B,S\), respectively, in the displayed frames. Multiplication gives the full evaluation identifications
\[
 Y=\operatorname{Hom}_F(B,S),\qquad T=\operatorname{Hom}_F(U,S).
\]
Their actual maps are forced to be \(y\mapsto F_S y Q^{-1}\) and \(t\mapsto F_S t P^{-1}\). Thus the product of the determinants on the radical grades is
\[
 \det P\,\det Q\;
 (\det Q)^{-2}(\det F_S)^{\dim B}\;
 (\det P)^{-2}(\det F_S)^{N}\;
 \det F_S
 =\det P\,\det Q .
\]
The square factors disappear over \(F\), and the exponent \(N+\dim B+1\) of the socle determinant is even by construction. The determinant of an ungraded isomorphism agrees with that on its associated graded because the radical filtration makes its matrix block triangular. Conversely every isomorphism of \(C\) extends contragrediently on both dual copies and can use the identity on \(S\). The displayed equality proves that it has the same sign on \(A\).

For explicit raw calibration, compute the endpoint labels \(\beta_D=\Delta_D/d_D\) and \(\beta_C=\Delta_C/d_C\) using the chosen original and padded raw bases. Choose the output frame of \(A\) to differ from its displayed frame by determinant \(\beta_D/\beta_C\), for example by multiplying one basis vector by this sign. The sign of every output witness then equals the sign of the recovered original witness. Apply the same rule to the enlarged input in the odd tangent-dimension case. All matrices, bases and structure constants have polynomial dimension and are obtained by elementary linear algebra.

## An equivalent two-form presentation of the remaining problem

An algebra in the image is generated by \(L=A_1\). Its triple multiplication \(L^3\to S\) is a pair of symmetric trilinear forms with a shared change of variables and a two-dimensional output basis change. This statement refers to multilinear maps, so no polarization division is needed in characteristic three. The associated linear map \(\operatorname{Sym}^2 L\to \operatorname{Hom}_F(L,S)\) sends \(xy\) to \(z\mapsto xyz\). It has image canonically equal to \(A_2\): a degree-two element killed by all of \(L\) would lie in the socle, and the socle is entirely in degree three. The degree-three output and the image of this map therefore reconstruct all multiplication. Consequently the signed normal form can be stated as equivalence of these two forms with the determinant on \(L\), the image and \(S\) multiplied out. The image family has the additional rank separator above. Every choice of the socle map \(F_S\in\mathrm{GL}_2(F)\) extends together with a padded isomorphism, and its determinant disappears in the formula. Thus specifying only a socle determinant supplies no sign test on this family.

## Prior ingredients and scope

The prior project proof *GorensteinCarrier* already uses one dual copy and a rank threshold to retain ordinary isomorphism. Its single dual copy cancels the original determinant. Here two copies keep the original determinant, and the even length of the padded ring kills the new socle determinant. The construction is a use of classical commutative idealization. Standard ordinary algebra-isomorphism compilers may retain the multiplication table, but the equality above concerns its signed comparison. [Fossum on trivial extensions](https://doi.org/10.1090/S0002-9939-1973-0318139-1) · [Grochow and Qiao on ordinary TI and algebra isomorphism](https://arxiv.org/abs/1907.00309)

This is a written proof of an exact normal form. Neither an unrestricted ordinary-TI algorithm nor publication priority is asserted.
