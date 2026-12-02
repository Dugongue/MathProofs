# Deterministic affine determinant recovery from a nonsingular basepoint

**Theorem.** Let \(k=\mathbb F_q\) be explicitly presented, with characteristic \(p\). Given \(n,N\) and extension-evaluation access to a formal polynomial \(f\in k[x_1,\ldots,x_N]\) of degree at most \(n\), there is a deterministic polynomial-time Turing reduction to formal black-box PIT that decides whether
\[
 f(x)=\det_n(Lx+B)
\]
with \(L:k^N\to M_n(k)\) surjective and \(B\in M_n(k)\). On acceptance it recovers \(L,B\) over \(k\). The time outside PIT is polynomial in \(n,N,\log q,p\), and hence polynomial in the fixed-characteristic model. The theorem includes \(p\mid n\).

Only the search for a point \(a\) with \(f(a)\ne0\) and the final identity test use PIT. If a nonsingular evaluation point over a presented extension of polynomial encoding size is supplied, the candidate is constructed deterministically by evaluations and field arithmetic alone, with one final PIT call. On a promised positive instance the candidate is already correct. The method recovers the minor quadrics from the coefficients \([t^2]f(a+t x)\) at varying basepoints, using only a second-order neighborhood of one nonsingular point. [Previous homogeneous black-box and sparse affine algorithms](https://github.com/Dugongue/MathProofs/blob/b02bc488e1ae0b5316d74496f3c35cbc1a10d9f8/TensorSpectraDeterminantsGroupLifts/DeterminantRecognition.md) · [Garg–Gupta–Kayal–Saha](https://doi.org/10.4230/LIPIcs.ICALP.2019.62)

## 1. Second-order coefficients of complementary minors

Let \(V\) be an \(n\)-dimensional vector space over any field. For \(n\ge2\) put \(r=n-2\) and define \(\rho(A)=\Lambda^r A\), a polynomial map on \(\operatorname{End}(V)\). If \(A_*\) is invertible, the coefficient matrices in the Taylor expansion of \(\rho(A_*+H)\) of degrees zero, one and two in \(H\) span \(\operatorname{End}(\Lambda^r V)\).

It suffices to work at the identity, since \(\rho(A_*+H)=\rho(A_*)\rho(I+A_*^{-1}H)\) and both transformations here are invertible. Index the basis wedges by their \(r\)-element subset \(J\). Use the standard matrix units \(E_{j i}\).

- For diagonal entries, the constant term is the identity. The coefficient of the perturbation at \(E_{ii}\) projects onto subsets containing \(i\), and the mixed coefficient at \(E_{ii}\) and \(E_{jj}\) projects onto those containing both. Subtract the two first-order projectors from the identity and add their mixed coefficient. This isolates the diagonal matrix unit at the subset missing exactly \(i,j\).
- To change a subset by replacing \(i\) with \(j\), the coefficient at \(E_{ji}\) acts with sign \(\pm1\) on every subset containing \(i\) and missing \(j\). Fix the second missing index \(h\), different from \(i,j\). The mixed coefficient at \(E_{ji}\) and \(E_{hh}\) has the same values on those subsets that contain \(h\), and zero elsewhere. Their difference isolates the desired matrix unit, up to sign.
- To make two exchanges \(i_1\mapsto j_1\) and \(i_2\mapsto j_2\) between disjoint index pairs, the mixed coefficient at \(E_{j_1 i_1},E_{j_2 i_2}\) is nonzero only on the subset missing precisely \(j_1,j_2\). It gives the desired matrix unit, up to sign.

Every two subsets of size \(n-2\) differ by at most two exchanges. The coefficients used are ordinary polynomial coefficients and the argument applies in characteristic two. For \(r=0\) the constant coefficient suffices.

## 2. Extract the minor quadrics

Choose a presented extension \(E/k\) with at least \(n+1\) elements, using \(k\) if it has that many. When an extension is needed, use the least degree \(d\) for which \(q^d>n\). Enumerating monic degree-\(d\) polynomials and testing irreducibility costs polynomial time since \(q^d\le q(n+1)\) in this case. A supplied basepoint may instead be used in its own field or an extension of that field large enough for interpolation.

Without a supplied point, reject if \(f=0\) by PIT. Fix the variables successively in \(E\), at each step trying \(n+1\) different values and using PIT to keep a nonzero specialization. This is possible since some nonzero coefficient polynomial in the next variable has degree at most \(n\). The resulting \(a_*\) has \(f(a_*)\ne0\).

For \(n\ge2\) define \(Q_a(x)=[t^2]f(a+t x)\). For a fixed \(a\) it is a homogeneous quadratic form in \(x\). Its coefficients are obtained by interpolating in \(t\) at \(n+1\) points for each \(x=e_i\) and \(x=e_i+e_j\). The diagonal coefficients are \(Q_a(e_i)\) and the \(ij\) coefficient is \(Q_a(e_i+e_j)-Q_a(e_i)-Q_a(e_j)\). This procedure uses no division by two.

Now regard \(a=a_*+s u\). Use the directions \(u=e_i\) and \(u=e_i+e_j\) and univariate interpolation in \(s\) to extract the constant, linear and quadratic coefficients of \(Q_{a_*+s u}(x)\). The coefficients of the full degree-zero, degree-one and degree-two polynomials in the basepoint displacement \(h\) are obtained by the same subtraction rule. Take the span of all these coefficient quadrics over \(E\).

On a positive input write \(A(a)=La+B\), \(X=Lx\). Laplace expansion gives
\[
 Q_a(x)=
 \sum_{|I|=|J|=2}
 (-1)^{\sum I+\sum J}\det A(a)_{I^c,J^c}\,\det X_{I,J}.
\]
It follows by choosing the two columns contributed by \(tX\), then expanding in the corresponding two rows. The complementary minors of \(A(a)\) are exactly the matrix entries of \(\rho(A(a))\). The map \(h\mapsto Lh\) is surjective and \(A(a_*)\) is invertible. Hence the coefficient matrices in the first two degrees, together with the constant, have the same span as those of the full matrix-space expansion from Section 1. Indeed, substituting the linear map cannot enlarge the span, and substituting a linear right inverse gives the reverse inclusion. The recovered span is therefore precisely the span of all pulled-back \(2\times2\) minors. This span descends to \(k\). Compute a reduced row echelon basis over \(E\) and test that its coefficients lie in \(k\). The RREF of a subspace defined over \(k\) is the same before and after extension, so this step cannot reject a positive input.

## 3. Recover the linear coordinates and translation

Let \(Q\) be the descended quadratic space. Compute the common polar kernel
\[
 K=\{v:Q'(v+x)-Q'(v)-Q'(x)=0\text{ for every }x\text{ and }Q'\in Q\}.
\]
For the genuine minor space \(K=\ker L\). If \(Lv\) has a nonzero \(ij\) entry, choose a different row \(i'\) and column \(j'\), and \(x\) with \(Lx=E_{i'j'}\). The polarization of that minor at \(v,x\) detects this entry up to sign. The reverse inclusion is immediate from dependence on \(Lx\). Choose a coordinate complement \(W\) of \(K\), and require \(\dim W=n^2\).

For \(n\ge3\) run the minor-space coordinate algorithm of the earlier sparse proof on \(W\). Its required input is just the explicit quadratic basis. Specifically, compute the infinitesimal stabilizer of \(Q|_W\) by linear equations, take its derived Lie algebra, and factor its center out. In genuine matrix coordinates the resulting algebra is the sum of two absolutely simple \(\mathfrak{sl}_n/Z(\mathfrak{sl}_n)\) factors. Their centroid is the split algebra \(k^2\). The full unital associative algebra generated by a lifted centroid summand is one of the two matrix algebras acting on the matrix coordinate space. The earlier proof establishes these identities in all characteristics, including \(p\mid n\). The finite-algebra structure algorithm supplies matrix units in deterministic time polynomial in the dimensions, \(\log q\), and \(p\). Compute a basis for the image of the first diagonal unit and transport it using the matrix units. This gives a coordinate map \(L_0:W\to M_n(k)\). On positive inputs \(L_0\) differs from \(L|_W\) by invertible row and column maps and possibly transposition. On arbitrary inputs reject malformed algebra candidates and require an invertible coordinate map. Extend each candidate by zero on \(K\). [Minor-space coordinate algorithm](https://github.com/Dugongue/MathProofs/blob/b02bc488e1ae0b5316d74496f3c35cbc1a10d9f8/TensorSpectraDeterminantsGroupLifts/DeterminantRecognition.md#2-recovering-matrix-coordinates) · [Ivanyos–Qiao, Theorem 18](https://arxiv.org/abs/1708.03495)

For \(n=2\), \(Q|_W\) has dimension one on a positive input and its generator is a nonzero multiple of the split determinant quadratic form. Construct a hyperbolic basis as in Section 4, testing that \(Q|_W\) is one-dimensional and split. On a positive input the normalized top form is thus \(\det(L_0x)\) up to a nonzero scalar, which is the only property of the coordinates required below. For \(n=1\), the evaluations at zero and the basis vectors directly give the affine linear coefficients, and surjectivity means that some linear coefficient is nonzero.

For \(n\ge2\) and each candidate \(L_0\), let \(f_j\) denote the degree-\(j\) homogeneous coefficient of \(f\). Evaluate \(f_n(x_I)\) where \(L_0 x_I=I_n\), using \([t^n]f(tx_I)\), to recover a scalar \(c\). Reject if \(c=0\). On a positive input the coordinate guarantee gives an unknown \(C\in M_n(k)\) with
\[
 f(x)=c\det(L_0x+C),\qquad
 f_{n-1}(x)=c\,D_C\det(L_0x).
\]
For \(n\ge3\) the first identity follows by applying the row and column coordinate changes, and transposition when needed, to the unknown translated matrix. For \(n=2\), both coordinate maps induce linearly equivalent quadratic forms differing by \(c\), so that for the unknown shift one can first write \(B=Lb\) by surjectivity, then \(f(x)=f_2(x+b)=c\det(L_0x+L_0b)\).

For each \(i,j\), let \(P_{ij}\) be a partial permutation matrix matching all rows other than \(i\) to all columns other than \(j\), with row \(i\) and column \(j\) zero. All its cofactors vanish except at \(ij\), where the coefficient is a known sign. Thus \(C_{ij}\) is \(c^{-1}f_{n-1}(x_{ij})\) times that sign for any \(x_{ij}\) with \(L_0x_{ij}=P_{ij}\). Interpolate \(f(t x_{ij})\) at the same extension grid to evaluate this coefficient. Scale the first row of the affine map \(L_0x+C\) by \(c\). Check the resulting candidate by formal PIT on the difference. The check ensures that only actual determinant presentations are accepted, including inputs with Frobenius terms or hidden dependence on \(K\). All computations have polynomial size. One may take just one extracted coordinate system on the positive branch. If a choice of a verified split matrix algebra was made for \(n\ge3\), it gives the correct answer on every genuine minor-space input.

## 4. The quadratic case over a presented field

For completeness a split nonsingular four-variable quadratic form has a constructive split test in time polynomial in \(p,\log q\). In odd characteristic diagonalize by the polar form and divide the four coordinates into two nondegenerate binary planes. If either binary plane is isotropic, solve its degree-two equation by deterministic finite-field factoring. If both are anisotropic, write the planes as \(a(x^2-dy^2)\), \(b(z^2-d'w^2)\), where \(d,d'\) are nonsquares. In the quadratic field \(k(\sqrt{d'})\) find an element of norm \(-a/b\) and use it with \((x,y)=(1,0)\). To find such an element, if the desired norm is square use an element of \(k\). Otherwise find a nonsquare in the quadratic field, take its norm, and scale by a square root of the ratio of the desired norm to this norm. The norm of a nonsquare is nonsquare because the norm takes a generator of the cyclic multiplicative group to a generator of \(k^\times\). A nonsquare can be obtained without finding a generator. Start with \(-1\) and repeatedly take a square root while one exists. The order is initially two and doubles at every step. The chain terminates at a nonsquare in at most the bit length of the field order. The roots and all failing tests are handled by deterministic polynomial factoring in time polynomial in \(p,\log q\). [Finite-field structure and factoring bounds](https://arxiv.org/abs/1708.03495)

In characteristic two, split the polar form into two symplectic planes by linear algebra. On a plane in symplectic coordinates the quadratic is \(a x^2+xy+b y^2\). The cases \(a=0\) or \(b=0\) give a coordinate isotropic vector. Otherwise isotropy is equivalent to \(z^2+z=ab\) after scaling the coordinate ratio, and that equation is linear over \(\mathbb F_2\). If neither plane is isotropic, take any nonzero vector from both and scale one by a square root so that their quadratic values agree. Their sum is isotropic. In either characteristic, split off a hyperbolic pair using a vector paired to one with the isotropic vector and adjusting its quadratic value to zero. The orthogonal complement is a binary plane. Test it for isotropy by the same binary algorithm, and split it if successful. If it fails the form cannot be split. Indeed, in a four-dimensional split space every isotropic line lies in a totally isotropic two-space, by Witt extension (or by the two line families on the rank-one \(2\times2\) cone). The projection of an independent vector in that two-space to the complementary plane would give an isotropic vector. Two hyperbolic planes have the form \(x_1x_2+x_3x_4\), an explicit \(2\times2\) determinant after a sign change.

The argument is a written proof. The finite-field replay exercises the spanning identity and the translations at partial permutation matrices.
