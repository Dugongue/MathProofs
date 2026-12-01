# Closed endpoint representatives and directed raw tensor lifts

Let \(X=(X_i)_{i=1}^m\) be a tuple of \(a\times b\) matrices, with the endpoint action \(H=\mathrm{SL}_a\times\mathrm{SL}_b\) given by \(X_i\mapsto P X_i Q^{-1}\). Put \(K=\mathrm{SL}_m\) for the slice action and \(\pi:V\to V/\!/H\). All closedness and closure statements are geometric. The algorithms use Gaussian-rational input over the complex numbers, or an explicitly presented finite input field whose characteristic and degree can vary.

1. **Endpoint polystability.** One can decide whether \(H X\) is closed and construct a representative of the unique closed endpoint orbit in \(\overline{H X}\) in deterministic polynomial bit time. The representative is defined over the input field. The algorithm returns a single endpoint cocharacter, in explicit endpoint bases, giving this degeneration. Its weights have polynomial magnitude. This result does not require fixing \(m\).
2. **Rectangular regular lifting.** For a Laurent rectangular matrix arc with a regular left-right quotient limit that is nonzero, one attaining balanced determinant chart constructs Laurent endpoint changes making the matrix arc integral. After a polynomial ramification the endpoint changes can both have determinant one, and the residue tuple represents the desired quotient limit.
3. **Raw directed closure with closed endpoint target.** For fixed \(m\), when \(Y\) has closed endpoint orbit, one can decide whether \(Y\in\overline{(H\times K)X}\) in deterministic polynomial bit time. On success one can construct a Laurent polynomial arc of actual endpoint and slice changes taking \(X\) to \(Y\) in the limit. In finite characteristic the coefficient field may be represented by a nonzero finite étale algebra.
4. **Geometric endpoint stabilizer scheme.** In every nonzero quotient fiber, one can compute the endpoint orbit dimension, the exact cyclic component-group order, and whether the special-linear stabilizer is smooth. The algorithm also gives the integer invariant factors determining the stabilizer scheme as an affine-space factor, determinant-one group factors, and a torus kernel. It works uniformly in the two endpoint dimensions, the number of slices, and finite characteristic.

The directed quotient membership test and its Laurent arc output are used for the third result. [Complex directed quotient test](../GrochowDirectionalAndGraphClosures/Directional.md) · [Finite-field directed quotient test](../FiniteTensorOrbitsAndGraphFamilies/DirectionFinite.md)

## 1. Balanced charts and subspaces

Put \(g=\gcd(a,b)\), \(a'=a/g\), \(b'=b/g\), and \(N=ab/g\). A balanced chart of scale \(d\) is

\[
M_T(X)=\sum_i T_i\otimes X_i,\qquad
T_i\in\operatorname{Mat}_{db',da'},\qquad
f_T(X)=\det M_T(X).
\]

It is square of side \(dN\). These determinants span the endpoint invariant ring. They can be evaluated and witnessed by applying the square construction to the tuple with slices \(X_i\otimes E_{\alpha\beta}\), where \(E_{\alpha\beta}\) runs through the \(b'\)-by-\(a'\) matrix units. Coefficient reindexing in a square blowup gives all balanced charts, up to a fixed determinant sign. The zero quotient point is detected by deficient noncommutative rank of this padded square tuple. Otherwise an invertible chart can be computed with polynomially bounded scale. Over a number field use the prescribed-size blowups with rational entries. Over a finite input field these witnesses can also be kept over that field: construct one over a polynomial extension when necessary, then replace the coefficient entries by their multiplication matrices over the input field. This multiplies the scale and rank by the same extension degree. [Rectangular determinant embedding](../FixedSliceClosureCrossovers/QuiverQuotients.md#rectangular-tensors) · [Uniform noncommutative rank and blowups](../GrochowDirectionalAndGraphClosures/UniformFiniteFields.md)

Fix an invertible chart and write \(D=M_T(X)^{-1}\), with blocks \(D_{\alpha\beta}\) of size \(b\times a\). The normalized chart letters on the output space are \(B_{i,\alpha,\beta}=X_i D_{\alpha\beta}\). They transform by simultaneous conjugation under an arbitrary invertible left-right endpoint change, with the conjugator the left endpoint map.

For a subspace \(W\) of the output space invariant under all chart letters, set

\[
W'=\sum_{\alpha,\beta} D_{\alpha\beta}W .
\]

Then \(X_i W'\subset W\) for every \(i\), and

\[
M_T(X)\big((W')^{\oplus da'}\big)=W^{\oplus db'}.
\]

The forward containment follows from the block entries of \(M_T\), while the reverse containment follows by applying its inverse to \(W^{\oplus db'}\). Hence \(a'\dim W'=b'\dim W\). A flag of invariant \(W\)'s gives a matching flag of \(W'\)'s with endpoint block sizes in the same ratio as \(a:b\).

### How a chart records a geometric endpoint orbit

Suppose two tuples \(X,Y\) have invertible matrices in the same chart and their normalized letters are conjugate. After a left endpoint change on \(Y\), assume their chart letters are identical. The vertical stack \(S_X\) of all the \(X_i\) is injective, since a common kernel vector would give a kernel vector of \(M_T(X)\). Its image is the sum of the images of the matrices \(S_X D_{\alpha\beta}\). The reason is that the blocks in any fixed block row of \(D\) together form a surjective map to the input space. The corresponding sum for \(Y\) is the same since the chart letters agree. Thus \(S_Y=S_X Q_0\) for a unique invertible \(Q_0\), found by linear algebra. Reintroducing the left change, there is an ordinary endpoint transporter \(Y_i=P X_i Q^{-1}\).

If \(X,Y\) have the same values of all endpoint invariants, then

\[
\chi=(\det P)^{b'}(\det Q)^{-a'}
\]

satisfies \(\chi^d=1\) for each scale \(d\) with a nonzero determinant chart on \(X\). There are such charts at two consecutive sufficiently large scales by the square blowup theorem. Thus \(\chi=1\) in every characteristic. Choose integers \(c_1,c_2\) with \(a'c_1+b'c_2=1\). The equality of powers implies that \(\eta=(\det P)^{c_1}(\det Q)^{c_2}\) satisfies \(\eta^{a'}=\det P\) and \(\eta^{b'}=\det Q\). Multiplying both endpoint maps by a common \(g\)-th root of \(\eta^{-1}\) corrects each determinant to one. This gives a geometric endpoint transporter. In particular, on a fixed quotient fiber, conjugacy of the normalized chart letters is equivalent to equality of endpoint orbits.

## 2. Construct the closed endpoint representative

In a nonzero quotient fiber choose one invertible chart. Compute the algebra \(A\) spanned by words in its normalized letters, including the identity. An actual word basis of length at most \(a^2\) is obtained by repeated multiplication by the letters and selection of independent columns. Compute its Jacobson radical \(J\). Over a number field one can take the kernel of the form \((u,v)\mapsto\operatorname{tr}(uv)\) on \(A\). Indeed the radical acts trivially on composition factors, and on the semisimple quotient the form is the direct sum of matrix trace forms with coefficients the positive integer multiplicities of these factors. Every simple block appears since the representing module is faithful. After scalar extension this proves the claim and thus proves it over the number field. Over finite fields use deterministic radical computation for a matrix algebra. These radicals commute with scalar extension: the finite-field semisimple quotient is separable, and all number fields are perfect. [Cohen–Ivanyos–Wales, radical of an algebra of linear transformations](https://doi.org/10.1016/S0022-4049(97)00010-8)

Use the flag of the spaces \(J^j k^a\), in ascending order, and its matching input flag from §1. Each positive term strictly shrinks in the descending filtration until it becomes zero, since \(J\) is nilpotent. The flag therefore has length at most \(a\). Each successive quotient is semisimple as a module for \(A\). In bases adapted to both flags, all \(X_i\) are block upper triangular. If the output block dimensions are \(a_j\) and there are \(s\) blocks, take the common weights

\[
w_j=a(s-j)-\sum_\ell a_\ell(s-\ell)
\quad (1\le j\le s).
\]

They sum to zero weighted by the output dimensions. They also sum to zero weighted by the input dimensions, since corresponding block sizes have the same ratio at both endpoints. Using these weights at both endpoints kills all off-diagonal upper blocks, preserves the diagonal blocks, and has determinant one at each endpoint. Conjugate these cocharacters by the two adapted bases to act in the original endpoint coordinates.

Write \(X_0\) for the resulting block diagonal limit. Its chart letters are the associated graded letters for the radical flag: regrouping by the flag in every copy, the matrix \(M_T\) and its inverse are block triangular, and their block diagonals give exactly the chart for \(X_0\). Hence the normalized letters of \(X_0\) form a semisimple module. Its simultaneous conjugation orbit is closed, by the closed-orbit characterization of semisimple matrix tuples. Since \(f_T\) is nonzero and constant on the endpoint closure, every point there is in the open chart, where the normalized chart map is regular. If the letters form a semisimple module, any endpoint closure point maps into that same closed conjugation orbit, and is in the same endpoint quotient fiber. By the chart comparison of §1 it is in the original endpoint orbit. This proves closedness for \(X_0\). It also proves that a nonzero quotient input is endpoint-closed exactly when \(J=0\): when \(J\ne0\), the displayed degeneration changes its chart module from nonsemisimple to semisimple. [Closed conjugation orbits and semisimple modules, Derksen–Makam, Proposition 1.10](https://arxiv.org/html/1801.02043)

For a tuple in the endpoint nullcone, the closed representative is zero. A cocharacter is obtained by finding a shrunk subspace of the padded square slice space. Here is a bounded-degree construction over the coefficient field. Use an attaining blowup whose rank equals its scale times the noncommutative rank. For that blowup space \(\mathcal B\) and its displayed matrix \(M\), the second Wong sequence starts at \(W_0=0\) and uses \(W_{i+1}=\mathcal B(M^{-1}W_i)\). All its spaces lie in \(\operatorname{im} M\). In fact a maximum-deficiency subspace \(U_*\) exists by the noncommutative-rank characterization, with \(\dim U_*-\dim\mathcal B U_*=\dim\ker M\). Comparing the image of \(U_*\) under \(M\) to \(\mathcal B U_*\) forces \(\ker M\subset U_*\) and \(M U_*=\mathcal B U_*\). This inductively bounds the sequence in \(M U_*\). At stabilization \(U=M^{-1}W_\infty\) is an explicit shrunk subspace. To keep bit sizes controlled, use one fixed linear right inverse on \(\operatorname{im} M\), and form the sequence by spans of products of that right inverse followed by matrices in \(\mathcal B\) applied to fixed seed vectors from \(\mathcal B\ker M\). A basis can retain actual word vectors of polynomial length.

To descend through a blowup, take the span of all coefficient projections of its shrunk subspace to the padded input space. Its image under the padded slice space, tensored with the whole blowup coefficient space, is the image of the blowup subspace under \(\mathcal B\). Thus its deficit is at least the blowup deficit divided by the scale. Similarly let \(U\) in the original \(b\)-space be the span of coefficient projections of the resulting padded shrunk subspace, and let \(V_0=\sum_i X_i U\) in the \(a\)-space. If \(u=\dim U\) and \(v=\dim V_0\), the padded input and output dimensions give \(a'u>b'v\). In the output basis adapted to \(V_0\) give weights \(b'(a-v),-b'v\) on the two blocks. In the input basis adapted to \(U\) give weights \(a'(b-u),-a'u\). Each endpoint has total weight zero. The output-complement by input-\(U\) block is zero. Each other block has positive action weight, either \(a'u-b'v\) or \(N+a'u-b'v\). This cocharacter takes \(X\) to zero. [Constructive noncommutative rank and shrunk subspaces, Ivanyos–Qiao–Subrahmanyam](https://arxiv.org/html/1512.03531)

The arithmetic is polynomial. The chart, actual word basis, radical tests, flags, and cocharacter weights all have polynomial descriptions. In characteristic zero use exact arithmetic over the number field. Basis and trace systems take ratios of minors of polynomial-size matrices. The successive flag spans can retain actual products of radical basis elements on original vectors, so their coefficient bit lengths grow only polynomially with the word length. The witness sizes of the nc-rank and shrink procedures remain polynomial also over small finite fields by restriction of scalars of the attaining blowup.

## 3. Lift a regular rectangular arc to the endpoint representation

Let \(X(t)\) have Laurent exponents in \([-c,c]\) and a regular nonzero quotient limit over an explicit coefficient field \(E\). Choose an attaining balanced chart for which \(f_T(X(t))\) has valuation zero, by the two convolution rank tests on the padded square tuple. One may take the chart over \(E\) by coefficient restriction of scalars if a finite extension was used to construct it. Let \(O=E[[t]]\). All characteristic coefficients of words in the unnormalized chart letters

\[
X_i(t)\big(\operatorname{adj}M_T(X(t))\big)_{\alpha\beta}
\]

are endpoint polynomial invariants, hence integral. Construct an output lattice \(L\) preserved by those letters, containing \(O^a\), by the bounded stable-lattice theorem. The normalized letters preserve it since the chart determinant is a unit of \(O\). Put

\[
L'=\sum_{\alpha,\beta}\big(M_T(X(t))^{-1}\big)_{\alpha\beta}L .
\]

The same block argument as for subspaces gives \(X_i(t)L'\subset L\) and

\[
M_T(X(t))\big((L')^{\oplus da'}\big)=L^{\oplus db'}.
\]

It follows that \(L'\) is full. If \(P(t),Q(t)\) are bases of the two lattices, then

\[
b'\operatorname{val}\det P(t)=a'\operatorname{val}\det Q(t),
\]

since the chart determinant is a unit. Choose the bases triangular Laurent polynomial with diagonal entries pure powers of \(t\), as in the stable-lattice construction. Their determinants are therefore \(t^{a'\nu}\) and \(t^{b'\nu}\) for an integer \(\nu\). The tuple \(P(t)^{-1}X(t)Q(t)\) is integral and preserves every balanced chart determinant by the equality of determinant powers. Its residue represents the quotient limit in the original rectangular space.

The basis computations are finite. If \(L\subset t^{-B}O^a\), then the adjugate block columns times \(P\) generate \(L'\), because the determinant is a unit. Thus \(L'\subset t^{-B-(dN-1)c}O^b\). Conversely \(t^c O^b\subset L'\) follows from \(M_T(X(t))(t^c O^{bda'})\subset O^{adb'}\subset L^{\oplus db'}\). The interval between these lattices has polynomial length, and triangular basis construction by leading pure powers takes finite linear algebra. Matrix inversion uses monomial determinants, so the gauge and transformed tuple are explicit Laurent polynomials with polynomial bounds. [Bounded stable lattices](../FixedSliceClosureCrossovers/StableLattices.md) · [Square quotient representative](../GrochowDirectionalAndGraphClosures/Directional.md#2-a-quotient-limit-represented-by-one-integral-pair-of-lattices)

To put both gauges in their special-linear groups, substitute \(t=s^g\) and multiply both \(P(s^g)\) and \(Q(s^g)\) by \(s^{-\nu}\). This gives determinant one at both endpoints because \(a=ga'\) and \(b=gb'\). The common homothety cancels out of the left-right action. It provides a raw Laurent lift in the original endpoint groups with the same regular residue.

## 4. Directed raw closure and its witness

Test whether \(Y\) is endpoint-closed by §2. Under this promise, one has the equivalence

\[
Y\in\overline{(H\times K)X}
\quad\Longleftrightarrow\quad
\pi(Y)\in\overline{K\pi(X)}.
\]

The forward implication uses equivariance and continuity of \(\pi\). For the reverse implication, use the directed quotient test to obtain the Laurent slice arc \(X'(t)\) in the slice orbit of \(X\). When the target quotient point is nonzero, apply §3 and its determinant normalization. Denote the resulting regular raw arc by \(A(s)\), and its residue by \(Z\). Then \(\pi(Z)=\pi(Y)\).

Construct the endpoint cocharacter \(\lambda\) of §2 that sends \(Z\) to its closed endpoint representative \(Z_0\). Let \(L\) be an integer exceeding every absolute weight of this cocharacter on the original rectangular matrix coordinates. The arc

\[
\lambda(v)\cdot A(v^L)
\]

is regular and tends to \(Z_0\). The constant term \(Z\) transforms to the desired endpoint limit. All nonconstant terms of \(A(v^L)\) have valuation at least \(L\), so any negative cocharacter weight still leaves positive valuation. Both special-linear endpoint paths and the slice path remain Laurent polynomial. Their degree bounds are polynomial.

The closed \(Z_0\) and \(Y\) are in the same endpoint orbit. One can explicitly align them in polynomial bit time. Their normalized chart tuples in a common nonzero chart are simultaneously conjugate. Obtain a conjugator by deterministic module isomorphism, applied to the two matrices-of-generators representations of their joint algebra. Over a working field with more than \(a\) elements a geometric conjugator implies a rational one, since invertibility is a nonzero degree-\(a\) polynomial on the linear Hom space. Such a field is already available after the grid construction, or can be formed by a polynomial extension when the original field is small. Over number fields use the polynomial bit-time module isomorphism algorithm, and over finite fields the field-arithmetic module isomorphism algorithm with dynamic evaluation. Recover the other endpoint map by stacking as in §1 and correct the two determinants by one \(g\)-th root. Over a number field this root can be adjoined in polynomial bit time. Over a finite field remove the \(p\)-part of \(g\) by inverse Frobenius on the required scalar, and adjoin the remaining root by its squarefree polynomial. This is a polynomial-degree finite étale algebra and does not require choosing an irreducible factor. Apply the resulting constant change to the arc to obtain limit exactly \(Y\). [Chistov–Ivanyos–Karpinski, module isomorphism over algebraic number fields](https://doi.org/10.1145/258726.258751) · [Brooksbank–Luks, field-arithmetic module isomorphism](https://ix.cs.uoregon.edu/~luks/ModIso.pdf)

If \(\pi(Y)\) is zero, endpoint closedness forces \(Y=0\). If the source is in the endpoint nullcone, the explicit shrunk cocharacter of §2 takes it to zero. Otherwise the slice arc has full generic noncommutative rank and approaches the zero quotient point. Let \(\beta=\alpha-cN\) be its minimum determinant valuation per unit blowup scale from the padded square jets. Here \(\beta>0\): equality would give a nonzero attaining constant. Replace \(X'(t)\) by

\[
X''(u)=u^{-\beta}X'(u^N).
\]

Degree-\(dN\) homogeneity of balanced determinants and the valuation bound show that \(X''\) has a nonzero regular quotient limit. Apply §3 to find endpoint gauges giving a regular matrix lift of \(X''\). The same gauges applied to \(X'(u^N)=u^\beta X''(u)\) give a regular raw arc with zero residue. The determinant normalization uses further ramification and common homothety as before. Therefore the witness uses only actual endpoint and slice transformations of the unscaled original tensor. All exponents and coefficient data have polynomial bounds, which completes the decision and witness proofs.

## 5. Read the geometric endpoint stabilizer scheme

Assume \(\pi(X)\ne0\) and choose a balanced chart over the input field. Let \(C\) be the simultaneous commutant algebra of its normalized letters in \(\operatorname{End}(k^a)\). It is computable by linear equations. This is also the endpoint endomorphism algebra: the map \((P,Q)\mapsto P\) gives an isomorphism from the algebra of pairs satisfying \(P X_i=X_i Q\) for all \(i\) to \(C\). To see this, an endomorphism pair intertwines \(M_T\) by the repeated endpoint maps and consequently commutes with the normalized letters in the output mode. Conversely, if \(P\) commutes with them, the vertical repeated map \(P^{\oplus m}\) preserves \(\operatorname{im} S_X\): that image is spanned by the images of \(S_X D_{\alpha\beta}\), and

\[
P^{\oplus m} S_X D_{\alpha\beta}
= S_X D_{\alpha\beta} P.
\]

Since \(S_X\) is injective, its image gives a unique \(Q\) with \(P^{\oplus m}S_X=S_X Q\). The correspondence and its inverse are linear over the input field. These identities continue to hold after any scalar algebra extension. Units in \(C\) describe the ordinary endpoint stabilizer as a group scheme.

Write \(J_C=\operatorname{rad} C\). Over the algebraic closure put

\[
C/J_C=\prod_{j=1}^s M_{m_j} .
\]

Let the multiplicities of the column modules of the \(j\)-th factor on the associated graded of the \(J_C\)-adic filtrations of the endpoint spaces be \(A_j,B_j\), respectively. Each isogeny exponent can be read from a primitive idempotent. Choose a lift in \(C\) of a matrix-unit idempotent in the \(j\)-th simple factor. An idempotent lifts through a nilpotent ideal: if \(e^2-e\) is nilpotent, find a polynomial that is zero modulo a sufficiently high power of \(t\) and one modulo the same power of \(t-1\), and evaluate it at \(e\). The resulting idempotent has ranks \(A_j,B_j\) at the two endpoints. Indeed it preserves the radical filtrations, and the rank of a filtration-preserving idempotent is the sum of the ranks on successive quotients. Intertwining the balanced chart by the repeated endpoint idempotents implies that their repeated images have equal dimensions. Hence

\[
A_j=a'\nu_j,\qquad B_j=b'\nu_j
\]

for a positive integer \(\nu_j\). Positivity also follows from faithfulness on the output space: a simple factor missing from every graded piece would have a primitive idempotent lifting to an idempotent of rank zero in \(C\), which is impossible.

The units \(1+J_C\) are a smooth connected affine-space group and have determinant one at both endpoints, since their endpoint actions are unipotent. The determinant maps on \(C^\times\) therefore factor through \((C/J_C)^\times\). Each acts on the associated graded by its simple block matrices, so the two characters there are \(\prod_j\det_j^{a'\nu_j}\) and \(\prod_j\det_j^{b'\nu_j}\). As \(a',b'\) are coprime, the endpoint special-linear stabilizer is precisely the preimage of

\[
\prod_j\det_j^{\nu_j}=1
\]

in this product of general linear groups. This is an equality of group schemes, including in characteristics dividing the exponents. More explicitly, a linear section of \(C\to C/J_C\) sends invertibles to invertibles, because \(J_C\) is nilpotent. The map given by multiplying each section value by an element of \(1+J_C\) gives a scheme product presentation of the preimage. Splitting each block determinant by diagonal matrices then gives the scheme product of this affine-space factor, the \(\mathrm{SL}_{m_j}\), and the torus kernel \(\prod_j z_j^{\nu_j}=1\).

Put \(d=\gcd_j\nu_j\). A unimodular integer change of torus characters writes the latter kernel as \(\mu_d\times\mathbb G_m^{s-1}\). In characteristic zero there are \(d\) geometric connected components, forming a cyclic group, and the stabilizer is smooth. In characteristic \(p>0\) the geometric component group is cyclic of order the prime-to-\(p\) part of \(d\). Smoothness is equivalent to \(p\nmid d\). In every case the stabilizer has dimension \(\dim C-1\), since its determinant character has nonzero integer exponents, giving a one-dimensional image. Thus the endpoint orbit has dimension \(a^2+b^2-1-\dim C\).

### Recover the exponents without splitting the semisimple algebra

Compute the radical of \(C\) by the same field-specific algorithms as in §2. Find an input-field basis \(z_1,\ldots,z_\ell\) of the center of \(C/J_C\) by linear equations. Form the central element \(z(x)=\sum_i x^{i-1}z_i\) over \(k(x)\). Its scalar eigenvalues \(\lambda_j(x)\) on the geometric blocks are distinct polynomials, since the center basis spans after scalar extension. Use arbitrary input-field lifts of the \(z_i\) to let \(z(x)\) act on the output space. The characteristic polynomial on that space is

\[
\prod_j(T-\lambda_j(x))^{m_j a'\nu_j}.
\]

The lifts act through the specified central element on each radical graded piece, so the formula follows even when the chosen lift does not lie in the center of \(C\). Compute also the characteristic polynomial of multiplication by \(z(x)\) on \(C/J_C\). It is \(\prod_j(T-\lambda_j(x))^{m_j^2}\).

Compute the squarefree multiplicity partitions of these two explicit polynomials as univariates in \(T\) over \(k(x)\). In characteristic \(p\), each geometric root is in a separable constant extension \(k'(x)\) of \(k(x)\). Therefore every irreducible factor is separable. In the squarefree algorithm, a remaining factor with zero derivative is a \(p\)-th power over \(k(x)\): each of its irreducible factors has multiplicity divisible by \(p\). Its coefficient roots are computable directly on rational functions because \(k\) is perfect and \(k(x)^p=k(x^p)\). For a reduced rational fraction representing a \(p\)-th power, group numerator and denominator exponents by multiples of \(p\) after normalizing the denominator to be monic. The coefficient roots in the finite constant field follow by inverse Frobenius. This handles the imperfect rational function field without factoring.

Use gcds of the squarefree multiplicity pieces from the two polynomials. A nonconstant overlap of a piece of multiplicity \(u\) in the first and \(v\) in the second gives the pair \(u=m_j a'\nu_j\), \(v=m_j^2\) for at least one block. Read \(m_j\) by the integer square root of \(v\) and \(\nu_j\) by exact division of \(u\) by \(m_j a'\). Repeated block pairs do not affect the gcd of the \(\nu_j\). The number of blocks of each pair equals the corresponding overlap degree. This computes \(d\), smoothness and the component order, as well as all determinant block sizes and exponents in the scheme description.

The characteristic polynomials are explicit bivariate polynomials with polynomial degree and coefficient bit length. They can be computed by exact characteristic-polynomial arithmetic or interpolation in \(x\) with a sufficiently large grid, and all subsequent gcds of univariates over \(k(x)\) use bounded-degree subresultants. The squarefree iterations reduce degree and any required Frobenius inversions use polynomially many field operations. Over number fields, finite linear systems, the initial matrix-word bases, and polynomial determinants and subresultants have polynomial bit bounds from their explicit sizes. Over finite fields the arithmetic is uniform in the bit length of the explicit field. Thus no decomposition of the center into its separate field factors is needed.

### Rational determinant correction over a finite field

For a finite input field \(k\), the image of the ordinary rational endpoint stabilizer under its two determinants is exactly

\[
\{(u^{a'd},u^{b'd}):u\in k^\times\}.
\]

Indeed \(C/J_C\) over \(k\) is a product of full matrix algebras over finite extension fields \(k_j\). Over the algebraic closure each such block splits into conjugate simple blocks of the same size and exponent \(\nu_j\). Taking the products of their determinant contributions gives \(\operatorname{N}_{k_j/k}(\det U_j)^{a'\nu_j}\) and \(\operatorname{N}_{k_j/k}(\det U_j)^{b'\nu_j}\) at the two endpoints for the unit \(U_j\) of the block. Each block determinant and each finite-field norm are onto. Units of the semisimple quotient lift to units of \(C\) since the kernel ideal is nilpotent. Therefore exactly the subgroup of \(d\)-th powers occurs in the common character, by the gcd of the \(\nu_j\). This gcd is the same as the geometric gcd because splitting a finite field block just repeats its exponent over the conjugate factors.

Consequently, given an ordinary rational endpoint transporter \((P,Q)\) and keeping the slice matching fixed, one can decide whether it can be corrected by a rational endpoint stabilizer to give a special-linear transporter. First check \((\det P)^{b'}=(\det Q)^{a'}\). On equality form \(\eta=(\det P)^{c_1}(\det Q)^{c_2}\) for the Bézout coefficients of §1. Correction is possible exactly when \(\eta\) is a \(d\)-th power in \(k^\times\), equivalently when

\[
\eta^{(|k|-1)/\gcd(d,|k|-1)}=1 .
\]

These tests use deterministic polynomial bit time. They give the rational correction decision from a supplied ordinary endpoint transporter.
