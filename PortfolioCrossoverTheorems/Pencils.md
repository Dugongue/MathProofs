# Exact counting with prescribed determinants for finite-field matrix pencils

**Theorem.** Let \(k=\mathbb F_q\) be given explicitly, let \(m,n\ge1\), and let \(A(v),B(v):k^n\to k^m\) be two matrix pencils linear in \(v\in k^2\). Given nonzero \(p_*,q_*,r_*\in k\), the number of triples
\[
(P,Q,R)\in\mathrm{GL}_m(k)\times\mathrm{GL}_n(k)\times\mathrm{GL}_2(k),
\qquad
P A(Rv)=B(v)Q,\qquad
(\det P,\det Q,\det R)=(p_*,q_*,r_*)
\tag{1}
\]
is computable deterministically in polynomial bit time. This applies in every characteristic and includes rectangular, singular, and zero pencils. In particular, special-linear three-tensor isomorphism with one dimension two has unconditional deterministic polynomial-time decision and exact transporter counting. The algorithm does not need finite-field polynomial factoring, discrete logarithms, or extraction of prescribed-determinant witnesses.

A pencil with a fixed slice map is a representation of the two-arrow Kronecker quiver. The proof combines its ordinary classification with a determinant character on its automorphism group. The main arithmetic step represents the possible rational projectivities in a finite algebra, so it can count them without separating the individual rational roots. [Rational moving-slice predecessors](https://github.com/Dugongue/MathProofs/blob/main/FourIsomorphismResearchBets/PENCILS.md) · [Möbius invariance of the pencil data](https://doi.org/10.1016/j.laa.2015.09.013) · [Constructive simultaneous matrix conjugacy over finite fields](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf)

## 1. The strict data and how to compute it

The strict action fixes the slice map and changes bases in the domain and codomain. The Kronecker classification over \(k\) gives:
- Left and right minimal indices, equivalently the multisets of singular indecomposable sizes \((u,v)\) at the two vertices, with \(|u-v|=1\). Sizes \((0,1)\) and \((1,0)\) are included.
- For each geometric point of the projective line at which the pencil loses rank, the multiset of positive lengths of the regular elementary divisors there. Call this multiset the point's profile. The profiles are invariant under Frobenius and give the regular elementary divisors over \(k\) by taking irreducible Frobenius orbits.

A change \(R\) preserves both minimal-index lists and pulls back each point profile by \(R\) on the projective line. For the minimal indices this follows because homogeneous polynomial kernels are taken isomorphically to homogeneous polynomial kernels of the same degree. For each profile use local Smith form. A projectivity induces a local parameter change by a uniformizer times a unit, and a change of affine chart also multiplies all entries by a unit. Both preserve the local invariant orders. These facts, with the Kronecker classification, make profile preservation plus equality of minimal indices sufficient for strict equivalence. [Kronecker invariants and local elementary divisors](https://eprints.maths.manchester.ac.uk/2131/)

All these data can be computed without irreducible factorization. The dimensions of the homogeneous polynomial right kernels in degrees \(j\) are \(\sum_\ell\max(0,j-\ell+1)\), where \(\ell\) runs through the right minimal indices. Evaluate these dimensions by coefficient linear systems for \(j=0,\ldots,m+n\) and take successive differences. Treat the left indices by transposing. The range includes every index since a size-\(\ell\) indecomposable uses at least \(\ell\) dimensions.

For the affine support, find the generic rank \(r\) and select one nonzero generic \(r\)-minor of \(A(t,1)\) by rational-function elimination. This is polynomial time by fraction-free elimination, since all minors have degrees at most \(\min(m,n)\). Use the squarefree part of that minor as a candidate support algebra \(k[t]/h\), and treat the point at infinity separately by using \(A(1,s)\). The zero pencil has no support. Squarefree parts use polynomial gcds, derivatives and inverse coefficient Frobenius when a residual derivative vanishes. Let \(\alpha\) be the distinguished element \(t\bmod h\). Over each field component of \(k[t]/h\), compute the kernel dimension of the linear map over truncations \(A(\alpha+s,1)\bmod s^j\). If the local positive lengths are \(e_i\), this dimension over the component field is
\[
(n-r)j+\sum_i\min(e_i,j).
\tag{2}
\]
This follows from local Smith form, including the \(n-r\) identically zero domain coordinates. The successive differences after subtracting \((n-r)j\) recover the lengths in \(1\le j\le m+n+1\); their total is bounded by the degree of an applicable nonzero generic maximal minor in the chart. Empty profiles are discarded. This gives the support grouped by profile as squarefree homogeneous binary forms over \(k\) up to nonzero scalar. A rational point at infinity contributes the factor \(Y\) in the chart \([X:Y]=[t:1]\).

Here is the finite-algebra implementation of the preceding componentwise operations, also used below. In a finite étale \(k\)-algebra \(C\) presented by a basis and its multiplication, multiplication by a candidate pivot \(a\) is a \(k\)-linear map. Its kernel is the product of the factors where \(a=0\), and its image is the complementary product where \(a\ne0\). Compute both summands by linear algebra; their units are the projections of 1. Inversion on the second part solves \(ab=1\) there. One can also require equations \(a=0\) or \(a\ne0\) by keeping just the corresponding summand. In Gaussian elimination this gives a branching computation with at most \(\dim_k C\) leaves. The number of nontrivial splits is at most one less, and each branch between splits is an ordinary bounded elimination. The truncated linear systems in (2) are represented by block matrices with coefficients in \(C\); hence this procedure computes their ranks on every component without producing an irreducible factorization. A direct summand of the affine algebra \(k[t]/h\) is represented by the corresponding coprime divisor of \(h\), obtained as the minimal polynomial of its projected generator. This recovers the promised profile forms.

## 2. Strict automorphisms and determinant equations

Let \(G\) be the strict automorphism group of \(A\), and let \(E\) be its endomorphism algebra. The dimension of \(E\) is obtained from the ordinary linear equations in the two matrix unknowns. The Krull–Schmidt description gives
\[
E/\operatorname{rad}E=\prod_i M_{b_i}(\mathbb F_{q^{d_i}}).
\tag{3}
\]
The factors are indexed by the distinct indecomposable types. For a singular block of size \((u,v)\), the residue field is \(k\). Indeed, on the standard bidiagonal pair the two intertwiner equations identify shifted overlapping submatrices, making their entries constant along diagonals, and the two boundary strips force all off-diagonals to be zero. One can also use the basis \(1,t,\ldots,t^{\ell-1}\) at the smaller vertex of a multiplication pencil by \(x+yt\); the identity and \(t\) coefficient equations imply that the image of \(t^j\) is \(t^j\) times the image of 1, which must be constant by its degree bound at \(j=\ell-1\). The transposed and dimension-zero cases give the same residue field. For a regular block at an irreducible point of degree \(d_i\) with length \(\ell\), the residue field is \(\mathbb F_{q^{d_i}}\), from the local cyclic algebra \(k[t]/f^\ell\). Each \(b_i\) is the multiplicity of the indecomposable.

The units of \(E\) surject onto the units in (3), with kernel \(1+\operatorname{rad}E\). Every member of this kernel acts unipotently at each vertex, so both determinants are one. On a regular type, the \(f\)-adic filtration has \(\ell\) successive layers on each vertex. Its determinant pair is therefore \((N(\det U)^\ell,N(\det U)^\ell)\) for the corresponding \(U\in\mathrm{GL}_{b_i}(\mathbb F_{q^{d_i}})\), where \(N\) is the field norm to \(k\). A rational point at infinity is computed by the same argument in the reciprocal chart. A singular type contributes \((z^u,z^v)\) where \(z\) is the determinant of its multiplicity matrix. Since field norms over finite fields are surjective, the strict determinant image is generated by one column \((\ell,\ell)\) per regular type and one column \((u,v)\) per singular type, as a monomial map from a power of \(k^\times\) to \((k^\times)^2\). Equal columns may be represented just once.

The whole group size is
\[
 |G|=q^{\dim E-\sum_i d_i b_i^2}
       \prod_i\prod_{j=0}^{b_i-1}(q^{d_i b_i}-q^{d_i j}).
\tag{4}
\]
For the regular part, compute the number of degree-\(d_i\) irreducible points in each profile group by successive gcds with \(t^{q^{d_i}}-t\), removing smaller-degree factors before each gcd. Divide each new degree by \(d_i\), including the rational infinity point separately. The multiplicity \(b_i\) is the occurrence count of its length in that profile. Formula (4) thus needs no irreducible factorization.

In the following computations let \(L=q-1\), and let \(s\) be the number of retained strict image columns. For an integer exponent matrix \(M\) with \(b\) columns, the equation \(M\cdot z=y\) denotes the corresponding monomial equations on \((k^\times)^b\). Integer unimodular row and column operations convert to Smith form. A row of exponent \(e\ne0\) with target \(w\) has solutions precisely if \(w^{L/\gcd(e,L)}=1\), in which case their number is \(\gcd(e,L)\). A zero row checks that its target is 1, and each free coordinate multiplies the count by \(L\). In our applications there are at most three rows, all input entries have polynomial bit lengths, and Smith form and the multiplier matrices can be computed in polynomial time. Adjusting exponent signs uses inverse units. A strict determinant correction \((u,v)\) receives accounting weight \(|G|/L^s\) per parameter tuple that represents it. Indeed the tuple map is onto the strict determinant image, both its fibers and the automorphism group's determinant fibers are uniform, and the ratio of these fiber cardinalities is \(|G|/L^s\). This prescription counts actual automorphisms even when the weight is expressed as a rational number.

A strict base witness wherever the Kronecker data agree is computed by the deterministic simultaneous conjugacy algorithm of Chistov, Ivanyos and Karpinski. Regard the two rectangular coefficients as off-diagonal endomorphisms on \(k^m\oplus k^n\), and include the fixed vertex projection to force the witness to preserve the vertices. The same construction works simultaneously over an algebra \(C\) presented as a finite-dimensional \(k\)-algebra. Use the vector space \(C^m\oplus C^n\) over \(k\) and add multiplication by every element of a basis of \(C\) to both lists. An invertible \(k\)-linear conjugator for the augmented lists is \(C\)-linear. When \(C\) is a product of copies of \(k\), this returns an ordinary strict witness on each component over \(k\) itself. [Chistov–Ivanyos–Karpinski, Theorem 2](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf)

## 3. Three or more support points

Reject different minimal-index lists or different support cardinalities. Make the two full support algebras \(C_A,C_B\), with the coordinates \((t,1)\) on the affine support and \((1,0)\) on the infinity summand if present. Take \(C_A^{\otimes3}\otimes C_B^{\otimes3}\) over \(k\), whose dimension is at most \(\min(m,n)^6\). Restrict to pairwise distinct points within each ordered triple by requiring that all three pairwise determinants on each side be nonzero. Over \(\bar k\), the surviving components index all pairs of triples of distinct points.

For each such pair there is a unique projective matrix that maps the target triple in order to the source triple. It is given by rational matrix formulas over the restricted algebra. For instance the first two points give a basis, and the third point has two nonzero coordinates there; rescale the two basis columns by those coordinates. The resulting frame takes the three points \(e_1,e_2,e_1+e_2\) to the prescribed triple, and the ratio of source and target frames gives a projectivity. Partition by the first nonzero matrix entry and use it to normalize that entry to 1. Keep only components on which all four normalized entries satisfy \(a^q=a\). The surviving projectivities are exactly those defined over \(k\).

For each normalization part, take the subalgebra \(D\) generated by the four normalized entries. Compute it by starting with \(1\) and closing the linear span under multiplication by the four entries. Because the entries are \(k\)-valued on all geometric components, \(D\cong k^h\) with one component per distinct normalized matrix. To see the latter assertion, any two unequal matrices differ in a coordinate, and multiplying univariate selectors for a finite list of unequal coordinate values realizes the indicator of each distinct matrix. This argument proves the algebra dimension statement without actually listing or factoring the components. Normalization parts cannot share a normalized matrix.

Over \(D\), test that the pullback of each source profile form is a nonzero scalar multiple of the target form with that profile. All such coefficient proportionality conditions are componentwise zero and unit tests. Keep the surviving product, and compute a strict base witness \(P_0,Q_0\) over it for the normalized projective matrix \(R_0\), using Section 2. Its entries and determinants are elements of this product. Every lift of the projectivity is \(R=\lambda R_0\) with \(\lambda\in k^\times\). A strict witness for this lift is \(P_0,\lambda Q_0\), and all other witnesses form a torsor under \(G\). Impose (1) by the combined exponent matrix having the strict image columns augmented by a zero third entry and one extra column \((0,n,2)\) for \(\lambda\). The right-hand side is
\[
(p_*/\det P_0,\ q_*/\det Q_0,\ r_*/\det R_0).
\]
Integer Smith operations and the power-membership tests work identically on this product of copies of \(k\). Restrict to components passing the tests. The number of successful components is the dimension of the remaining algebra, and the solution count per component of the monomial system is constant, since its matrix is fixed. Multiply by \(|G|/L^s\) and sum over normalization parts. Each actual transporter has exactly one projective class and exactly one parameter \(\lambda\) there, so this counts it with the uniform strict multiplicity from Section 2.

## 4. Zero, one, or two support points

In these cases it is convenient to pass to canonical block representatives. For a rational support point choose a vanishing linear form \(l\), a complementary form \(m_0\), and blocks \(l I_\ell+m_0N_\ell\), where \(N_\ell e_i=e_{i-1}\) and \(N_\ell e_1=0\). For a conjugate pair over \(K=\mathbb F_{q^2}\), use the restriction of scalars of \(lI_\ell+\bar lN_\ell\) from \(K\) to \(k\). Its geometric blocks are exactly the specified ones at the two conjugate points, so the classification gives the required rational type. The complementary form and the order of the root blocks are chosen explicitly and held fixed in each comparison. Given any such canonical forms, compute strict base witnesses
\[
 U_A A=A_{\mathrm{can}}V_A,\qquad U_B B=B_{\mathrm{can}}V_B.
\]
A canonical strict witness \(P_c,Q_c\) for a given \(R\) becomes \(U_B^{-1}P_cU_A,\ V_B^{-1}Q_cV_A\). This conversion multiplies the determinants by known units. Where the frames are handled in a product of copies of \(k\), use the same simultaneous conjugacy procedure as above. Singular parts always use the same ordering on both sides, and a proposed root match orders the regular blocks compatibly. Different proposed root correspondences describe disjoint sets of actual \(R\).

For a singular block use multiplication by the vector \(v\) from \(\mathrm{Sym}^{\ell-1}(k^2)\) to \(\mathrm{Sym}^{\ell}(k^2)\), for \(\ell\ge1\), or its transpose. In monomial bases these are the standard bidiagonal singular pencils over every characteristic. Writing \(\rho_j(R)\) for the symmetric-power action, the multiplication block satisfies
\[
 M_{Rv}\rho_{\ell-1}(R)=\rho_\ell(R)M_v.
\]
It admits a strict witness \((\rho_\ell(R)^{-1},\rho_{\ell-1}(R)^{-1})\). The transpose admits the inverse transposed witnesses with their positions swapped. The determinant of \(\rho_j(R)\) is \((\det R)^{j(j+1)/2}\), by triangularizing \(R\) over an algebraic closure and multiplying the diagonal weights. Dimension-zero blocks admit the identity. Thus the determinant factors from all singular blocks depend only on \(\det R\) by explicit powers, including in characteristic two. In what follows incorporate their values at \(r_*\) into the strict targets.

For a regular block suppose \(l\circ R=a l'\) and \(m_0\circ R=b l'+c m'_0\), with \(a,c\ne0\). Let \(U=aI+bN_\ell\), \(N'=cN_\ell U^{-1}\), and \(S=((N')^{\ell-1}e_\ell,\ldots,N'e_\ell,e_\ell)\). Then \(N'S=SN_\ell\), and \(S\) is triangular with determinant \((c/a)^{\ell(\ell-1)/2}\). Taking \(P_c=S^{-1}\), \(Q_c=P_cU\) gives the witness and determinant pair
\[
 ((a/c)^{\ell(\ell-1)/2},\ (a/c)^{\ell(\ell-1)/2}a^\ell).
\tag{5}
\]
These determinants are independent of the shear \(b\).

**No support.** Every \(R\) with determinant \(r_*\) is allowed by the profiles. Section 2 checks and counts the strict corrections after the fixed canonicalizer and singular determinant factors; multiply by \(|\mathrm{SL}_2(k)|=q(q^2-1)\).

**One point.** The point is rational. In the chosen frames with rows \((l,m_0)\) and \((l',m'_0)\), the slice transformations are precisely
\[
 F_A R=\begin{pmatrix}a&0\\ b&c\end{pmatrix}F_B,\quad a,c\in k^\times,\ b\in k.
\]
Impose \(ac=r_*\det F_A/\det F_B\); all \(q\) choices of \(b\) have the same effect on the determinants. Compute the monomial counts using the columns for \(a,c\), from (5) and the product equation, together with the \(s\) strict correction columns. Multiply by \(q|G|/L^s\).

**Two rational points.** Try the two correspondences from a fixed ordering of the source points to the target points. Use the two vanishing forms as each frame with the other row as the complement at each point. The equation becomes \(F_A R=\operatorname{diag}(a,c)F_B\), with the same product equation. The two block sets are governed by (5) with \(a,c\) interchanged in the second. The same monomial count applies, without the factor \(q\). To implement this without square-root extraction in \(k\), work over the split finite étale algebra for all choices of a first root on either side. The second root is the other one, and can be obtained on the affine part using the sum of the roots of a monic quadratic. If infinity occurs, the points are already explicit. Compare profiles, take all compatible ordered choices, compute the two canonicalizers over this split product, and filter by the Smith tests. Every actual \(R\) is counted twice across the surviving components, for the two source orderings, so divide by two as an integer count. On each component the exponent coefficients are determined by the ordered profiles; partition by those profiles before computing the monomial counts.

**Two conjugate points.** Both must be conjugate, since a rational slice map preserves Frobenius. Use the source quadratic algebra as \(K\), and identify the target quadratic field with it via the deterministic finite-field isomorphism algorithm. A base-field linear isomorphism is obtained by composing a prime-field isomorphism with a suitable Frobenius power tested on a base-field basis. Try the two conjugate correspondences. In conjugate frames with rows \(l,\bar l\),
\[
 F_A R=\operatorname{diag}(a,\bar a)F_B,\qquad a\in K^\times.
\]
The ratio \(\det F_A/\det F_B\) is fixed by Frobenius because Frobenius exchanges both pairs of rows. Thus (1) prescribes the norm \(N(a)=r_*\det F_A/\det F_B\). This has exactly \(q+1\) solutions. In (5) the ratio \(a/c\) is \(a/\bar a\), with norm 1. Restriction of scalars therefore gives regular determinant pair \((1,N(a)^{n_{\mathrm{reg}}/2})\), where \(n_{\mathrm{reg}}\) is the regular matrix dimension over \(k\). It is constant for all \(q+1\) choices. Check and count strict corrections, and multiply by \(q+1\). [Lenstra, deterministic isomorphisms of finite fields](https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1991b/art.pdf)

All dimensions of algebras, modules and systems used above are polynomially bounded in \(m+n\). Arithmetic in \(k\) and powering to exponents with polynomial bit length is polynomial in the input bit size. Formula (4) and all actual transporter counts have polynomial bit length. This completes (1).

## 5. A precise distinction for witness recovery

Deterministic construction of a prescribed-determinant witness on this class would give deterministic finite-field square-root extraction on promised squares. Consider the same \(6\times6\) pencil on both sides,
\[
 A(x,y)=\operatorname{diag}\bigl(x,\ yI_2,\ (x+y)I_3\bigr).
\]
The three support profiles consist of one, two, and three blocks of length one, respectively, so any self-projectivity fixes three distinct points and is the identity. Its slice matrix is \(\lambda I_2\). Given any nonzero square \(b\), set \((p_*,q_*,r_*)=(1,b^3,b)\). A witness exists for any \(\lambda^2=b\) by taking \(P=I_6,Q=\lambda I_6,R=\lambda I_2\). Conversely every witness yields \(\lambda^2=b\) from \(R\). This is a reduction for the search problem; the decision and counting algorithm above handles these instances without extraction.

The established pencil orbit classification gives candidate projectivities and local profiles. The previous rational result makes determinant feasibility depend on number-field norm images, and the finite-field irreducible-residue result controls a narrower family of constructive problems. The theorem here treats all finite-field pencils and all three determinant constraints, and uses the candidate algebra and exact group fibers to count transporters. The proof is written. [Prior rational pencils](https://github.com/Dugongue/MathProofs/blob/main/FourIsomorphismResearchBets/PENCILS.md) · [Prior irreducible-residue pencils](https://github.com/Dugongue/MathProofs/blob/main/DeterministicAverageCaseTI/Arithmetic.md)

