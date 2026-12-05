# Raw transpose and diagonal determinant transport in characteristic two

Let \(k=\mathbb F_q\) have characteristic two. Consider raw balanced tensors \(A,B\) of side \(n\), written as square matrix pencils. Use the transporter convention
\[
B(y)=P A(R^{\mathsf T}y)Q^{\mathsf T},
\qquad P,Q,R\in\operatorname{GL}_n(k).
\]
All three determinants here are the determinants of the ordinary tensor action. The construction uses no marked slice, basis flag, or invertibility hypothesis on any individual slice.

For \(A\), solve the linear equations for matrices \(L\) such that \(L A(z)\) is symmetric for every \(z\). Require that the solution space be a line spanned by a nonsingular matrix \(L_A\). Define the diagonal map
\[
D_A:z\longmapsto\operatorname{diag}(L_A A(z)).
\]
Its rank is independent of the chosen nonzero generator. Set \(k_0=n-\operatorname{rank} D_A\), and let \(L\) denote the dense input length when measuring complexity.

**Theorem.** For every fixed constant \(C\), if \(k_0\le C\log(2+L)\), the decision problem asking for one transporter with a prescribed value of \((\det P)(\det Q)(\det R)\) reduces deterministically to one ordinary TI instance over the same field. The target is arbitrary. If \(\gcd(n,q-1)=1\), the same construction decides all three prescribed determinants and hence gives a deterministic same-field many-one reduction of special-linear TI on this raw source class. At \(k_0=0\) it is enough to test one readily computable scalar at each endpoint and then use the unmodified ordinary TI comparison.

The examples below have unbounded balanced dimensions and all three pair adjoints scalar. One family has a nonlinear absolute factor in every contraction determinant. Another has growing diagonal deficiency. Thus the calculation does not require the older all-linear determinant promise or a matched invertible line. [Earlier balanced product-character rule](https://github.com/Dugongue/MathProofs/tree/7ef213a28175aee57c1147319ccfd0c400e19c53/TISLCharacterObservations) · [Ordinary tensor-system compiler](https://arxiv.org/html/2306.03135v2#S4)

## 1. Absolute and relative diagonal readings

Every ordinary transporter takes the symmetrizer line to the symmetrizer line. Indeed, if \(L_B B(y)\) is symmetric, then so is \(Q^{-1}L_B P\,A(R^{\mathsf T}y)\). With chosen generators the uniqueness of the lines gives
\[
L_B P=s\, QL_A
\tag{1}
\]
for some \(s\in k^\times\). Therefore
\[
L_B B(y)=s Q L_A A(R^{\mathsf T}y)Q^{\mathsf T}.
\]
For a symmetric matrix \(M\) in characteristic two, its congruence transform has \(\operatorname{diag}(Q M Q^{\mathsf T})= Q^{[2]}\operatorname{diag}(M)\), where \(Q^{[2]}\) denotes the entrywise square. All off-diagonal terms in the expansion cancel in pairs. In particular
\[
D_B=s Q^{[2]}D_A R^{\mathsf T}.
\tag{2}
\]
An ordinary transporter forces the source and target symmetrizer tests and their diagonal ranks to agree.

When \(D_A\) is invertible, put \(I_A=\det D_A/\det L_A\) and likewise for \(B\). This is independent of multiplying the symmetrizer by a nonzero scalar because the format is balanced. Taking the determinant of (2) and dividing by (1) yields the exact formula
\[
(\det P)(\det Q)(\det R)=I_B/I_A.
\tag{3}
\]

For general defect \(k_0\), write \(\mathcal U_A\) for the label-dual domain of \(D_A\) and \(\mathcal V_A\) for its square-mode codomain. Choose a basis of \(\mathcal U_A\) consisting first of a basis of the kernel and then of lifts of a quotient basis. Choose a basis of \(\mathcal V_A\) consisting first of a basis of the image and then of lifts of a cokernel basis. Write \(\beta_{U,A},\beta_{V,A}\) for the basis determinants in the raw coordinates. The resulting map on the active quotient and image is a square invertible matrix \(J_A\); take its determinant to be one in dimension zero. Define
\[
\kappa_A=(\beta_{V,A}/\beta_{U,A})\det J_A,\qquad
I_A=\kappa_A/\det L_A,
\]
and make the same choices on \(B\). Let \(K_\rho\) be the matrix of \(R^{\mathsf T}\) from the target kernel to the source kernel, and \(C_\theta\) the matrix of \(Q^{[2]}\) from the source cokernel to the target cokernel, measured in the chosen frames. Equation (2) gives
\[
\frac{\kappa_B}{\kappa_A}
  =\frac{s^{\,n-k_0}(\det Q)^2\det R}
         {\det K_\rho\,\det C_\theta}.
\]
For example, the determinant of \(R^{\mathsf T}\) in the adapted domain bases is \((\beta_{U,B}/\beta_{U,A})\det R\). Divide it by the kernel determinant to get its determinant on the active domain quotient. For \(Q^{[2]}\), perform the analogous calculation on the codomain and divide by the cokernel determinant. Taking determinants of the active relation gives the displayed equation after the basis factors cancel. Combined with (1), this gives
\[
(\det P)(\det Q)(\det R)
  =\frac{I_B}{I_A}\,s^{k_0}\det K_\rho\,\det C_\theta .
\tag{4}
\]
The auxiliary actions on the right are on one line and two spaces of dimension \(k_0\).

## 2. One ordinary instance detects the simultaneous product

Keep the original tensor in a typed tensor system. Add the following spaces and tensors at each endpoint.

- The symmetrizer line has its evaluation map into the second matrix role. Concretely \((a,v)\mapsto a L_Av\) with \(v\) in the first matrix role. On an ordinary transporter this line map has multiplier \(s^{-1}\) by (1).
- Force the contragredient label map by its evaluation pairing, and include the kernel into that label-dual space. The induced forward kernel map on any transporter is \(K_\rho^{-1}\).
- Add the ordinary symmetric square of the second matrix role with its symmetric multiplication map. Surjectivity onto that square forces the induced map to be \(\operatorname{Sym}^2 Q\). Include the space spanned by the coordinate squares. In characteristic two this is invariant and its induced map is \(Q^{[2]}\). Attach its quotient by \(\operatorname{im}D_A\), forcing the cokernel map \(C_\theta\).

The original tensor and these attachments have precisely the desired ordinary transporters on the three original modes. Every transporter of the tensor respects the natural lines and subspaces by (1) and (2), and the auxiliary maps on those spaces are forced. Conversely any system transporter preserves the original tensor.

For each kernel and cokernel attach its full exterior algebra with multiplication, its degree-one inclusion, and its top-line inclusion. These require the corresponding determinant on the top line. Use the dual of the kernel top line and the ordinary cokernel top line, giving multipliers \(\det K_\rho,\det C_\theta\). To force \(s^{k_0}\), take the dual of the symmetrizer line, then its truncated polynomial algebra through degree \(k_0\) with multiplication and degree-one and top-line inclusions. Multiplication forces the action on the last degree. At defect zero take the respective scalar lines directly. Ordinary evaluation pairings force all dual actions. A fixed number of one-dimensional multiplications combines the three lines into one final line carrying the product \(s^{k_0}\det K_\rho\det C_\theta\). To test an assigned determinant product \(\delta\), pin its vector \(1\) at the source to the coordinate \(\delta I_A/I_B\) at the target, in the computed line bases. The scalar sort has its field multiplication and is fixed. Formula (4) proves exactness of this pin for every original witness.

Using the full exterior multiplication and the truncated polynomial multiplication keeps the number of tensors constant. The algebras have dimensions at most \(2^{k_0}\) and \(k_0+1\), respectively; all other spaces have polynomial dimensions. All attachments have tensor order at most three. The polynomial time bound for \(k_0=O(\log L)\) and the one-instance result follow from the fixed-component compiler. If \(\gcd(n,q-1)=1\), scalar maps on the three modes with product one realize precisely all determinant triples with product one. Indeed taking the \(n\)-th power on \(k^\times\) is then a bijection. Thus any witness with the desired product can be corrected to the prescribed triple by an actual scalar stabilizer; requiring the desired product suffices.

## 3. A raw balanced family with nonlinear factors in every orientation

Take \(n\ge5\) and choose \(n-2\) pairs \((a_i,b_i)\) among \((1,0),(0,1),(1,1)\), using all three types and letting the first two rows have the first two types. In labels \(z=(x_1,\ldots,x_{n-2},u,v)\), put
\[
M(z)=\operatorname{diag}(z)+(u+v)B,
\]
where \(B\) is symmetric and carries the top index \(i\) to the two bottom indices along \((a_i,b_i)\), with all other entries zero. Its diagonal map is the identity and its slice at all ones is \(I\). The first \(n-2\) slices are diagonal rank-one projectors. A matrix commuting with them is diagonal on their lines and acts by one \(2\times2\) block on the remaining space. Commutation with the remaining slices makes each of the three displayed vectors an eigenvector of that block, with eigenvalue the adjoining top scalar. Three distinct eigenlines force a scalar block; all top entries must agree with it. Since \(I\) is a slice, a symmetrizer of the symmetric pencil must be symmetric and commute with every slice. This proves the symmetrizer line is scalar. The matrix-mode pair adjoint is the same commutant because its two maps agree on \(I\). Each other pair is a matrix idealizer. Any element of a matrix idealizer lies in the slice space by multiplication on \(I\); the fact that its products with slices remain symmetric forces commutation. Hence all three pair adjoints are scalar.

The determinant in the displayed orientation is absolutely irreducible of degree \(n\). In characteristic two the determinant of a symmetric matrix has only involutive permutation terms, since every other permutation cancels with its inverse. An involutive term off the diagonal here can use at most two top-to-bottom edges. Thus the determinant is multiaffine in the top variables, with leading coefficient \(uv\) on their full product. The coefficient obtained by deleting \(x_i\) from that product is \((u+v)^2 (v a_i^2+u b_i^2)\). The coefficient obtained by deleting \(x_i,x_j\) is \((u+v)^4(a_i b_j+a_j b_i)^2\). Work over \(\bar k(u,v)\), divide by \(uv\), and denote the normalized coefficients by \(c_i,c_{ij}\). Then
\[
 c_{ij}-c_i c_j=
 \left(\frac{(u+v)^2}{uv}(v a_i a_j+u b_i b_j)\right)^2.
\]
In any factorization, multiaffinity distributes the top variables among the factors disjointly. Because the full top monomial is present, its coefficient normalizes the top coefficient of each factor as well. If two indices belong to different factors, the coefficient deleting both must be the product of the singleton-deletion coefficients. The graph where the displayed difference is nonzero is connected: the indices of type \((1,1)\) join all three types. So only one factor can depend on any top variable. The polynomial has content one in \(\bar k[u,v]\): the leading coefficient \(uv\) and the singleton deletions from the first two types have no common factor. This proves absolute irreducibility.

In either other orientation a contraction by a vector \(y=(x_1,\ldots,x_{n-2},u,v)\) has matrix \(\operatorname{diag}(y)+By\,\lambda^{\mathsf T}\), up to transpose, where \(\lambda\) has entries one in the bottom two coordinates and zero elsewhere. The determinant formula for a rank-one update gives
\[
\left(\prod_i x_i\right)
\left(uv+v\sum_i a_i x_i+u\sum_i b_i x_i\right).
\]
The two top linear forms are independent, so the quadratic has polar rank four on four independent coordinates. A product of linear forms has polar rank at most two, even over \(\bar k\). Thus this quadratic is an absolute nonlinear factor. Taking \(n\equiv1\pmod{q-1}\) yields growing eligible instances of the full special-linear theorem. A first matrix-mode basis twist of any determinant other than one gives an ordinary-YES, SL-NO pair by (3), with no anchors.

## 4. Growing defect without losing scalar pair adjoints

Let \(h=n-k_0-2\) and assume \(h\ge k_0+3\). Use \(h\) pure projectors \(E_{ii}\) on the first \(h\) coordinates, the identity slice, one slice \(E_{h+1,h+1}+B\), and \(k_0\) independent symmetric zero-diagonal slices supported in the last \(k_0+2\) coordinates. Take \(B\) to couple each of the first \(h\) coordinates to those last coordinates along a nonzero vector, using the \(k_0+2\) standard vectors and their sum at least once each. The \(n\) slices are independent. Their diagonals span a space of dimension \(h+2=n-k_0\). A common commutant acts by individual scalars on the top coordinates, and its last block has the standard lines and their sum as eigenlines. Thus the last block is scalar and so are the top coordinates, with the same scalar. The identity and symmetry give the unique nonsingular symmetrizer and scalar pair adjoints by the argument above. Take \(n\equiv1\pmod{q-1}\) and \(k_0\) growing logarithmically. This supplies raw scalar-adjoint examples to which the exterior construction applies with genuinely growing kernel and cokernel.

The reductions concern symmetric pencils under independent matrix and label changes. The arbitrary weighted triangular algebra instances of the balanced embedding are not presumed to admit this symmetrizer. No class collapse or probabilistic recognition is needed.

The adapted determinant formula (4) was also checked in exact arithmetic on 210 matrix cases over \(\mathbb F_4\), with side sizes two through eight, every possible deficiency, and independently changed bases on the two kernels and cokernels.
