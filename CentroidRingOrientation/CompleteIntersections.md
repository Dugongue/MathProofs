# Signed isomorphism for local rings with a graded complete intersection

Let \(F=\mathbb F_3\). Let \(D,D'\) be commutative unital local \(F\)-algebras given by multiplication tables in ordered \(F\)-bases. Write \(\mathfrak m\) for the maximal ideal of \(D\), \(K\) for its coefficient field, and \(L=\dim_K D\). Assume \(L\) is even and the associated graded \(K\)-algebra
\[
A=\operatorname{gr}_{\mathfrak m} D=\bigoplus_{j\ge 0}\mathfrak m^j/\mathfrak m^{j+1}
\]
is a complete intersection, with corresponding hypotheses at the second endpoint. There is a deterministic polynomial-time many-one reduction to ordinary ternary tensor isomorphism over \(F\) for deciding whether \(D\) and \(D'\) have a ring isomorphism of a specified determinant in their input bases. This gives both the odd-automorphism test and the relative orientation test on the stated class. The class has no bound on residue degree, Loewy length, or embedding dimension.

## Recognition and intrinsic relation spaces

Set \(V=A_1\), \(e=\dim_K V\), and \(P=\operatorname{Sym}_K(V)\). Multiplication gives the canonical surjection \(P\to A\) with homogeneous kernel \(\mathcal I\). Set \(R_d=(\mathcal I/P_+\mathcal I)_d\), and let \(m_d=\dim_K R_d\). These spaces can be computed without forming large homogeneous pieces of \(P\).

Indeed, the Koszul complex \(C=A\otimes_K\Lambda_K V\), with differential
\[
\partial(a\otimes v_1\wedge\cdots\wedge v_j)
  =\sum_{b=1}^j(-1)^{b-1}(av_b)\otimes
               v_1\wedge\cdots\widehat{v_b}\cdots\wedge v_j,
\]
computes \(\operatorname{Tor}^{P}(A,K)\), because the Koszul complex on the polynomial variables resolves \(K\) over \(P\). Use total internal degree, with \(\Lambda^j V\) in degree \(j\). The long exact sequence for \(\mathcal I\to P\to A\) identifies \(H_1(C)_d\) naturally with \(R_d\). Only homological degrees \(0,1,2\) are needed for this computation, with total \(K\)-dimension \(O(Le^2)\).

The quotient \(A\) has finite dimension, so \(\mathcal I\) has height \(e\). By the graded generation criterion, homogeneous lifts of \(\bigoplus_d R_d\) generate \(\mathcal I\). Thus the complete-intersection condition is equivalent to \(\sum_d m_d=e\). For sufficiency, the \(e\) homogeneous lifts are a homogeneous system of parameters in the polynomial ring, and hence form a regular sequence. One can apply the local Cohen–Macaulay criterion at the homogeneous maximal ideal. Each possible kernel of multiplication in the sequence is graded, and localization at that maximal ideal detects any nonzero positively graded module, so regularity holds before localization as well. [Regular systems of parameters and Koszul resolutions](https://stacks.math.columbia.edu/tag/02JN) · [Regular sequences are Koszul regular](https://stacks.math.columbia.edu/tag/062F)

List the minimal relation degrees with multiplicity as \(d_1,\ldots,d_e\). Each is at least two. The usual Koszul resolution on homogeneous regular-sequence generators of \(\mathcal I\) gives the Hilbert series
\[
H(t)=\sum_{i=0}^h h_i t^i=\prod_{b=1}^e(1+t+\cdots+t^{d_b-1}),\qquad
L=\prod_b d_b,\qquad h=\sum_b(d_b-1).
\]
In particular \(L\ge 2^e\), so once recognized, the entire complex \(C\) has dimension \(L2^e\le L^2\). It may be used for determinant calibration in polynomial time.

The multiplication in \(H_*(C)\) gives a natural graded isomorphism
\[
\Lambda_K\big(\textstyle\bigoplus_d R_d\big)\ \cong\ H_*(C),
\]
where the elements of \(R_d\) have homological degree one and internal degree \(d\). To verify the assertion, resolve \(A\) by the Koszul complex on a regular sequence of generators of \(\mathcal I\), and resolve \(K\) by the Koszul complex on the variables. The double tensor product of these two complexes maps by augmentation to both \(C\) and the tensor product over \(P\) of the first resolution with \(K\). Both maps are quasi-isomorphisms of differential graded algebras, since the complexes are bounded and free over \(P\). In the latter tensor product the differential vanishes and multiplication is exterior on the relation generators. Consequently the natural homology multiplication map from the exterior algebra on \(H_1(C)\) is an isomorphism. This argument does not choose a relation-generator action for an isomorphism \(D\to D'\), so it applies when an isomorphism changes a chosen relation by polynomial multiples of lower-degree relations.

## The determinant formula

Work in a common model of \(K\) at the endpoints. Choose \(K\)-bases on every \(A_i\) and every \(R_d\). For an isomorphism \(\sigma\), let \(P_V,P_{R_d}\) be the coordinate matrices of its semilinear maps on \(V,R_d\), respectively, so the shared scalar action on coordinates is the residue-field isomorphism. Write \(N:K^\times\to F^\times\) for the norm. There is a polynomial-time computable endpoint label \(\beta(D)\in\{+1,-1\}\) such that
\[
\det_F\sigma
=\frac{\beta(D')}{\beta(D)}
 N\!\left(
  (\det_K P_V)^{Lh/2}
  \prod_{d:m_d>0}(\det_K P_{R_d})^{-(L/d)(h-d+1)/2}
 \right).
\]

First calibrate the chosen \(A_i\)-bases to the input basis of \(D\) by lifting them in radical order, expanding over the common \(F\)-basis of \(K\), and taking the determinant of the result. The determinant of the semilinear field part disappears on the whole ring, because it occurs \(L\) times and \(L\) is even. Thus in the expanded basis the determinant on \(D\) is the norm of the product of the coordinate determinants on all \(A_i\). The remaining endpoint calibration relates those determinants to the ones on \(V,R_d\).

Use additive notation in \(K^\times/(K^\times)^2\simeq\mathbb Z/2\), or equivalently use the sign via \(N\). Let \(x_i,v,r_d\) be the classes of the coordinate determinants on \(A_i,V,R_d\), and \(X(t)=\sum_i x_i t^i\). For each internal degree, the alternating product of chain-space determinants equals the alternating product of homology determinants up to an endpoint factor. To compute that factor, use the product basis of \(A_{i-j}\otimes\Lambda^j V\) in chain degree \(j\) and internal degree \(i\). Also construct a basis with three blocks. These consist of a basis of the boundaries, lifts of the homology basis from exterior products of the chosen \(R_d\)-bases, and lifts of the basis of the preceding boundaries. In these bases the change matrix induced by a transporter is block triangular. Boundary determinants cancel in the alternating product. The alternating sum of the norm-classes of the endpoint basis-change determinants is an explicitly computable coefficient \(c_i(D)\). Semilinearity on the coefficients does not change their norm.

For the chain-space sum use
\[
\det(A_0\otimes B_0)=(\det A_0)^{\dim B_0}(\det B_0)^{\dim A_0},
\qquad
\det(\Lambda^j A_0)=(\det A_0)^{\binom{\dim A_0-1}{j-1}}
\]
for the pertinent linear operators. The latter identity follows by multiplying their exterior eigenvalues after extending the field and triangularizing, with exponent zero at \(j=0\). Summing in the internal degree gives
\[
(1-t)^e X(t)-t(1-t)^{e-1}H(t)v.
\]
For the homology use the exterior-algebra identification just proved. The contribution of \(r_d\) is
\[
-t^d(1-t^d)^{m_d-1}\prod_{\ell\ne d}(1-t^\ell)^{m_\ell}r_d
   =-H(t)(1-t)^e\,\frac{t^d}{1-t^d}r_d .
\]
Consequently
\[
X(t)
 =H(t)\frac{t}{1-t}v
  -H(t)\sum_d\frac{t^d}{1-t^d}r_d
  +\frac{\sum_i\big(c_i(D')-c_i(D)\big)t^i}{(1-t)^e}.
\]
All of these formal-series operations for calibration can be truncated at \(h\), since only the coefficients through \(h\) are used. In particular the sum of the coefficients of the last term is the difference of two polynomial-time endpoint calculations. Combining these endpoint signs with the earlier raw basis adjustment defines \(\beta\).

The sum through degree \(h\) of the coefficients of \(H(t)t/(1-t)\) is \(\sum_i h_i(h-i)\), which equals \(Lh/2\) by the symmetry of \(H\). The analogous sum for \(H(t)t^d/(1-t^d)\) is \(\sum_i h_i\lfloor(h-i)/d\rfloor\). Symmetry replaces \(h-i\) by \(i\). The multiset with \(h_i\) copies of \(i\) is uniform modulo \(d\), since \(H\) has a factor \(1+t+\cdots+t^{d-1}\). The mean remainder is \((d-1)/2\), so the sum equals \((L/d)(h-d+1)/2\). This proves the determinant formula, including its endpoint calibration.

## Using the formula with one ordinary tensor comparison

The number of even \(d_b\) is positive because \(L\) is even. The three cases are as follows.

- If at least three \(d_b\) are even, every displayed exponent is even. In fact \(8\mid L\), and \(4\mid L/d\) for each relation degree \(d\). All isomorphisms have sign \(\beta(D')/\beta(D)\), so ask the ordinary ring-isomorphism query exactly when the endpoint signs agree with the requested determinant.
- If exactly two \(d_b\) are even, \(4\mid L\). The exponent for \(V\) and all exponents for odd \(d\) are even. The only possible contributions come from the even relation degrees, with total \(K\)-dimension at most two. Let \(X\) be the sum of the \(R_d\) with odd exponent. If it is nonzero, form the \(K\)-line \(B=\bigwedge_K^{\dim_K X}X\). Its semilinear coordinate scalar is the determinant on \(X\). After the raw calibration, imposing sign \(\varepsilon\) on that determinant is equivalent to requiring a square root of \(a/v\), where \(a\) is the scalar on \(B\) and \(v\in K^\times\) has norm \(\varepsilon\) at the target. This is encoded by attaching a \(K\)-line \(U\) and a bilinear map \(U\times U\to B\) with endpoint coefficients \(1,v\). If \(X=0\) there is only the endpoint sign.
- If exactly one \(d_b\) is even, \(h\) is odd. The highest Koszul homology of \(A\otimes\Lambda V\) is its socle tensored with \(\Lambda^e V\). The exterior-algebra computation of that homology shows that the socle of \(A\) is one-dimensional of degree \(h\). A nonzero element of the socle of \(D\) has initial form in the socle of \(A\), so the socle of \(D\) is also one-dimensional. Then \(\mathfrak m^{(h+1)/2}\) is a self-annihilating ideal by the Hilbert symmetry and the Frobenius pairing. The [annihilator cancellation theorem](Gorenstein.md) reduces the sign condition to the norm of the scalar on the socle or to an endpoint label, with one ordinary tensor comparison.

Here are implementation details for the second case and the ordinary guard in the first. The role for \(D\) includes its multiplication. Its coefficient field, all indicated quotient maps, and scalar actions are included as linear or bilinear maps. To attach the full associated graded with a bounded number of tensors, take the tag algebra \(F^{h+1}\) with primitive idempotents indexed by \(0,\ldots,h\) and a linear successor map from the \(i\)-th to the \((i+1)\)-st idempotent, with the last sent to zero. The only tag-algebra automorphism preserving this directed path is the identity. Use the tags as projections on \(\bigoplus_i\mathfrak m^i\) and \(\bigoplus_i A_i\). Include the direct sum of the quotient maps and the sum of the inclusions into \(D\). Since the tag action fixes each summand and the latter map is injective on each summand, the induced action on \(A\) is exactly \(\operatorname{gr}\sigma\). Every ring isomorphism supplies these induced maps.

Use the inclusion \(V=A_1\hookrightarrow A\) and attach the first three Koszul chain terms using exterior multiplication and tensor-product maps. Include their two differentials, a role for the kernel and the image defining \(H_1\), and the quotient. At most two designated internal-degree subquotients are needed. Their inclusions or restrictions and projections are ordinary linear maps. In particular the induced maps on the attached \(R_d\) agree exactly with those used in the determinant calculation. The exterior product for \(B\) uses at most a bilinear tensor, since the total \(K\)-dimension is at most two. Nonsquares and field identifications are computed as in the [Gorenstein test](Gorenstein.md). These constructions specify a bounded number of named tensors of order at most three over \(F\), with polynomial dimensions. The [Grochow–Qiao–Tang–Zhang tensor-system compiler](https://arxiv.org/html/2306.03135v2#S4) converts the system to ordinary ternary tensor isomorphism. The two directions of lifting follow from the maps being induced on the tagged subquotients and the final scalar square condition.

These are written proofs. Publication priority has not been determined.
