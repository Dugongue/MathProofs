# Quadratic rank divisors glued to transpose duality

Fix an even finite field \(k=\mathbb F_q\) with \(q>2\). Let a concise three-tensor have balanced side \(n=2r\), with \(r\ge4\). Write its pencil \(M_T(x)\) in one label orientation. For a transporter \((C,P,R)\) the convention is
\[
 M_B(x)=P M_A(C^{\mathsf T}x) R^{\mathsf T}.
\]
We prescribe the three determinants in these covariant coordinates.

**Theorem.** Prescribed-determinant comparison against an arbitrary target has a deterministic polynomial-time many-one reduction to ordinary TI over \(k\), on the following source family.

1. The slice determinant is a nonzero scalar times \(\ell^{2(r-2)}Q^2\), where \(\ell\) is a linear form over \(k\) and the quadratic form \(Q\) has nonsingular polar form.
2. The pencil and its termwise transpose are strictly isomorphic, with the label map fixed to identity.
3. Every strict stabilizer has \(\det P/\det R=1\).

These are conditions on a raw source, without a supplied frame. The matrix determinants need not be independently adjustable. The proof uses the rank divisor to read their product and transpose duality to read their ratio on the same full transporters. It uses only the single displayed orientation. [Earlier rank-divisor method](https://github.com/Dugongue/MathProofs/blob/9e2aa9c29aacef459deeff10f3b9ce33216a9f16/SLQuadraticPencilCharacters/Proof.md) · [Earlier transpose cancellation](https://github.com/Dugongue/MathProofs/blob/9e2aa9c29aacef459deeff10f3b9ce33216a9f16/WideTensorDeterminantCancellation/Results.md)

## 1. Extract the two factor lines

The nondegenerate polar implies that \(Q\) is absolutely irreducible: the polar of a product of two linear forms in characteristic two has rank at most two. Fix an explicit extension \(E/k\) of fixed cardinality greater than five and a further quadratic extension for univariate root enumeration. For the fixed field these cardinalities are constants.

Choose \(a\in E^n\) with \(\ell(a)Q(a)\ne0\) by trying vectors supported on at most three coordinates. The product polynomial is nonzero and of degree three, so it has a nonzero restriction to one of these coordinate supports, by selecting a nonzero coefficient monomial. A polynomial over a field of larger size than its degree is nonzero on some point of its grid. The test for \(a\) itself is a matrix determinant evaluation.

For a good probe vector \(b\), the univariate determinant of \(M_T(b-ta)\) has exactly three distinct roots in the quadratic extension. The root \(\ell(b)/\ell(a)\) has multiplicity \(2(r-2)>2\); the two quadratic roots each have multiplicity two. The bad set of probes is contained in the zero set of the product of the nonzero linear polynomial \(B_Q(a,b)\) and the nonzero quadratic \(Q(b-a\ell(b)/\ell(a))\). The first condition excludes double quadratic roots. The second excludes coincidences with the linear root. The quadratic is nonzero because its argument ranges over the hyperplane \(\ker\ell\), where the restriction of \(Q\) cannot be zero. Otherwise that hyperplane would be totally isotropic for the nonsingular polar form, and its dimension \(n-1\) exceeds \(n/2\). Thus a good \(b\) is found by the same small-support search. Candidate univariate determinants are computed over the fixed field extension, and roots are read by enumeration and exact division. The determinant circuit can be the standard division-free construction, or univariate polynomial arithmetic with sufficiently many evaluations in another extension of polynomial size.

For each coordinate probe \(b+s e_j\), at most three scalars \(s\in E\) are bad because the bad-polynomial restriction has degree at most three and is nonzero at \(s=0\). Comparing the large-multiplicity roots at two good values recovers \(\ell(e_j)/\ell(a)\) by subtraction and division by their parameter difference. Normalize the recovered coefficient vector by one nonzero entry. The result is over \(k\). Rescale \(Q\), uniquely in characteristic two, so that
\[
 f_T=\det M_T=\ell_T^{2(r-2)} Q_T^2
\]
exactly. For \(x\) with \(\ell_T(x)\ne0\), its value is the unique square root of \(f_T(x)/\ell_T(x)^{2(r-2)}\). For \(\ell_T(x)=0\), evaluate along \(x+t a\) at three distinct nonzero values of \(t\) and interpolate back to zero using degree two. Recover the quadratic coefficients by evaluating at the standard basis vectors and their pair sums. Everything takes polynomial time and gives rational factor lines in the original coordinates.

On an arbitrary target, run the same bounded procedures. Reject failed checks on format, recovery and nonsingularity. If an ordinary transporter exists, it sends the factorization in the source to one of precisely the required form and the procedure succeeds. If no ordinary transporter exists, the original tensor relation in the final comparison precludes acceptance even if some candidate data were returned.

## 2. Enforce all three determinants

For an ordinary transporter write
\[
 C\ell_A=\lambda\ell_B,\qquad C Q_A=\eta Q_B
\]
in the natural action on homogeneous forms on the label dual. The polar of the second equality and Pfaffian covariance give
\[
 \det C\ \operatorname{pf}(B_{Q_A})=\eta^r\operatorname{pf}(B_{Q_B}).
\]
Rank-divisor covariance and the exact normalizations also give
\[
 (\det P\det R)\lambda^{2(r-2)}\eta^2=1.
\]
The Pfaffian congruence identity holds over any field, including characteristic two, by its integral polynomial identity.

To compute the ratio, find a strict isomorphism \(s_A:A\to A^{\mathsf T}\) and similarly \(s_B\) by constructive module isomorphism for the ordered slice tuples. If the target lacks such an isomorphism it is ordinarily inequivalent to the promised source. For a transporter \(g\), let \(g^\vee\) be its transpose-dual, which exchanges the two matrix-mode maps and preserves the label map. The composite \(s_B^{-1}g^\vee s_A\) has the same label map as \(g\). They differ by a strict source stabilizer. With \(\rho=\det P/\det R\), this gives
\[
 \rho(g)^2=\rho(s_A)/\rho(s_B).
\]
The square map on \(k^\times\) is bijective, so this fixes the actual ratio of every ordinary transporter. Test that it equals the requested ratio. [Constructive module isomorphism](https://ix.cs.uoregon.edu/~luks/ModIso.pdf)

In one tensor system attach the actual line spanned by \(\ell_T\) and the line spanned by \(Q_T\) in \(\operatorname{Sym}^2(U)\). The degree-one product maps force the latter action: their images span the symmetric square in every characteristic. Pin the displayed powers of \(\eta\) and \(\lambda\) to specify the label determinant and the matrix determinant product. The exponents can be reduced modulo \(q-1\), so a fixed number of scalar multiplication relations suffice at fixed \(q\). Retain the original tensor relation on the same three modes. This is a fixed-size list of tensors of order at most three in polynomial-dimensional spaces and compiles to one ordinary TI instance. A prescribed-determinant transporter extends to every mark. In reverse, the label determinant and the matrix product are correct by construction, and the ratio test fixes the same transporter ratio by the strict-duality argument. Product and ratio determine the two determinants because squaring is bijective. [Tensor-system compiler](https://arxiv.org/html/2306.03135v2#S4)

## 3. Explicit growing family for which the two original full tests stall

Let \(r\ge4\) grow through multiples of \(q-1\), and let the \(2r\) label coordinates be \(a,\ell,u_1,\ldots,u_{r-1},v_1,\ldots,v_{r-1}\). Set
\[
 H(x)=\begin{pmatrix} a&u^{\mathsf T}\\v&\ell I_{r-1}\end{pmatrix},
 \qquad
 M(x)=\begin{pmatrix}0&H(x)\\H(x)^{\mathsf T}&0\end{pmatrix}.
\]
The slice determinant is \(\ell^{2(r-2)}(a\ell+u\cdot v)^2\), and the quadratic has nonsingular polar. The pencil compactly represents the direct sum of \(H\) and \(H^{\mathsf T}\) as strict modules, by exchanging the target blocks. Both have identity slice at \(a=\ell=1,u=v=0\). Their normalized slices generate the full matrix algebra since they include \(E_{11}\), the off-diagonal units touching index 1, and hence their products give every other matrix unit. Each is strictly indecomposable with scalar endomorphisms. They are distinct strict types: a conjugating map for transposition must commute with \(E_{11}\), so cannot send a nonzero map from its complementary subspace to its image into a map in the opposite direction. Consequently the strict stabilizer on the combined pencil has pair determinants \(((st)^r,(st)^{-r})\), with \(s,t\in k^\times\). Both are one. Its two matrix modes are always concise by the identity slice, and its label mode is concise by the linear independence of the displayed coefficient slices.

The original linear-factor rank-divisor theorem cannot read this quadratic and the strict determinant group does not supply the reciprocal repairs it requires. The other two label orientations have identically zero slice determinant: if a vector \(w\) is fixed on one matrix mode, the corresponding map from the original label space sends \(x\) to \(M(x)w\), whose image lies in the annihilator of \(w\), by alternation of \(M(x)\). This includes every nonzero such label. In the displayed orientation the determinant is not a \((q-1)\)-st power up to scalar because the absolute quadratic has multiplicity two. Therefore the original two-ratio method with a full power-pencil observer has no such observer here, and no original mode has logarithmic dimension. The new joint test uses a single ratio instead.

There are actual ordinary-equivalent, SL-inequivalent pairs in this family. Every ordinary automorphism has label determinant \(\eta^r=1\), by Pfaffian covariance and \(q-1\mid r\). Applying a basis twist of determinant other than one on the label mode alone gives such a pair in every dimension of this family. Arbitrary independent changes of basis preserve the hypotheses and the reduction.
