# Determinant orientation from a rank-completed pencil

Let \(F=\mathbb F_q\) be a fixed finite field of characteristic two. For three tensors of equal raw side size \(n\), write the matrix pencil in one label orientation and express ordinary transport by
\[
 M_B(fx)=P M_A(x)R^{\mathsf T}.
\]
The three raw determinants are \((\det(f)^{-1},\det P,\det R)\). The previous bounded-factor reduction used \(\det M(x)\) as a determinant observer and therefore required this polynomial to be nonzero. A formal rank completion gives the same character when every original slice is singular, using additional variables whose actions are forced by the same original transporter.

## A one-query theorem for generically singular pencils

**Theorem.** Fix constants \(D,b\). Suppose that the square label pencil has generic corank \(k\), and use independent auxiliary \(n\)-by-\(k\) matrices \(Z,W\) to form
\[
 F_T(x,Z,W)=\det\big(M_T(x)+ZW^{\mathsf T}\big).
\]
Suppose its nonzero polynomial has at most \(b\) distinct geometric factors, each of degree at most \(D\), with arbitrary multiplicities. Among its \(F\)-rational factors depending only on \(x\), assume there is exactly one quadratic with nondegenerate polar form on the whole label space. Suppose further that strict source automorphisms supply every reciprocal pair of raw matrix-mode determinants. Then prescribed-determinant TI admits a deterministic polynomial-time many-one reduction to ordinary TI over the same field. Only the source requires the promise.

The hypothesis on the factor count can instead use separate finite coefficient fields and logarithmic-width groups of equal degree, multiplicity, and coefficient degree, through the grouped Frobenius-norm compiler for bounded-degree rank divisors. The proof of the theorem below uses the fixed factor-count version and needs no common coefficient-field construction of growing degree. The width is recovered by testing a degree-bounded hitting set on successive homogeneous parts as detailed below. Those tests do not call an unrestricted generic-rank algorithm.

### Read the completed polynomial

Over \(F(x)\), the unperturbed matrix has rank \(n-k\). In the determinant expansion, a nonzero term must select exactly \(k\) columns from \(ZW^{\mathsf T}\): fewer leave too many columns from the deficient matrix, and more leave too many from an update of rank at most \(k\). Hence \(F_T\) is homogeneous of degree \(n+k\) under ordinary scalar degree on the label and auxiliary variables. It is nonzero, since a rank-\(k\) correction over \(F(x)\) can make a rank-\(n-k\) matrix invertible. For any ordinary transporter,
\[
 F_B(fx,PZ,RW)=\det P\det R\,F_A(x,Z,W).
\]
The three auxiliary maps in this polynomial equation are the actual label map and copies of the original matrix-mode maps. No transport decisions on independent comparison problems are being combined.

For completeness one can identify the width without making unsupported zero tests at smaller widths. At width \(j\), take the homogeneous degree \(n+j\) part of the corresponding completed determinant, computable by univariate interpolation on a global scaling parameter. It equals the term selecting precisely \(j\) correction columns. For \(j<k\) it is zero, whereas for \(j=k\) it is the desired nonzero polynomial. To find the true \(k\), test widths from zero upwards using the bounded-degree good-line hitting set from bounded-degree factor recovery, evaluating this homogeneous part. Smaller widths are zero everywhere and the actual width cannot be missed on the promise. At larger widths no claim about factor degree or PIT is necessary because the search has already stopped. On a target one can use the source width, which ordinary equivalence preserves. All interpolation and determinant evaluations have degree at most \(2n\).

Find the factors by the bounded-degree determinant-circuit procedure. Here are the details required for this application. Monically normalize the geometric factors, so their coefficient fields lie in the common extension of degree dividing \(\operatorname{lcm}(1,\ldots,b)\). Use a polynomial-cardinality extension of that fixed field and a curve of lines detecting the nonzero leading coefficients, discriminants, and pairwise resultants of bounded-degree factors. Such a curve is obtained by giving input coordinates separated integer monomial weights through a fixed degree. A full-degree line with the maximum number of distinct roots separates every geometric factor and all its roots. The roots split in a further extension of degree dividing \(\operatorname{lcm}(1,\ldots,D)\). For each root of multiplicity \(r=p^j r'\), lift its coprime factor at transverse directional probes to precision \(p^jD+1\). The coefficient of \(t^{r-p^j}\) in its lifted monic factor is \(-r'\) times the \(p^j\)-power of its underlying simple root series. Inverse Frobenius and interpolation recover jets of each simple root. Multiply the jets in subsets of at most \(D\) roots, interpolate the bounded-degree candidate factors, test divisibility along the good-line curve and keep minimal surviving root subsets. A coprime candidate fails a line test by the bounded-degree resultant argument. A candidate sharing a true factor contains that factor's good-line root subset, and the true subset itself occurs. This recovers every true factor, with multiplicities and a scalar calibration from one nonzero evaluation. The number of variables here can be as large as \(O(n^2)\), which changes only the polynomial bound. [Earlier bounded-degree factor recovery](https://github.com/Dugongue/MathProofs/blob/main/SLQuadraticPencilCharacters/Proof.md)

### Impose both determinant observations on one transporter

Write the recovered normalizations as \(F_T=c_T\prod_i H_{T,i}^{m_i}\). Branch over the bounded number of factor bijections preserving multiplicities and multidegrees, including the unique marked rational quadratic. Extend scalars to the fixed common coefficient field, whose multiplication and basis maps are marked. Attach the bounded-degree symmetric powers of the dual label and auxiliary spaces, tying each auxiliary matrix variable to the corresponding original matrix mode. A compatible map sends every marked factor line to the matched factor line and acts on it by its actual scalar \(b_i\), using the convention \(H_{B,i}(fx,PZ,RW)=b_i H_{A,i}(x,Z,W)\) with matched indices. Fix the required matrix determinant product by pinning the product line scalar \(\prod_i b_i^{m_i}\) to \(c_A\delta_2\delta_3/c_B\). The covariance of \(F_T\) gives exactly this value. One can reduce powers in the fixed coefficient field or use a polynomial-size chain of one-dimensional multiplication maps.

If \(Q_T\) is the marked quadratic and \(B_T\) its polar matrix, the actual line scalar \(b_Q\) gives \(f^{\mathsf T} B_B f=b_Q B_A\). Hence
\[
 (\det f)^2=b_Q^n\det B_A/\det B_B .
\]
Since squaring is injective in \(F^\times\), a pin on \(b_Q^n\) enforces the required raw first-mode determinant. Every original prescribed transporter induces the marked maps. Conversely marked maps include the original tensor equation and have the prescribed label determinant and matrix determinant product. Right-composition with an actual reciprocal source stabilizer achieves the two individual matrix targets. Nothing changes on the label under this correction. The relations have polynomial-dimensional spaces and order at most three. Compile the bounded disjunction of tensor systems into one ordinary TI pair. A target outside the source promise can fail extraction, which is safe because a genuine ordinary match inherits the promises. If an invalid target yields partial data, the retained original tensor equation still precludes a false positive. [Mixed tensor systems](https://arxiv.org/html/2306.03135v2#S4)

The older maximal-minor approaches recover line or factor supports to make finite fitting searches, and the singular Koszul approach compares small kernel and cokernel determinant lines of one fixed linear flattening. Here the rank completion is a scalar polynomial in the label and variable frame directions. Its character is the full matrix determinant product even when the normal kernels move with the labels. [Earlier maximal-minor profiles](https://github.com/Dugongue/MathProofs/blob/main/RectangularPencilDeterminantProfiles/Proof.md) · [Earlier low-corank flattening determinant method](https://github.com/Dugongue/MathProofs/blob/main/DeterminantCodeAndTensorRoutes/Koszul.md)

## A raw balanced family with all three contraction determinants zero

Work over \(\mathbb F_4\) and take \(m\ge6\) through multiples of three. The common side is \(n=2m\), with label variables \(a,\ell,u_1,\ldots,u_{m-1},v_1,\ldots,v_{m-1}\). Put \(b=u_1\). In hidden bases use the diagonal blocks
\[
 H=\begin{pmatrix}a&u^{\mathsf T}\\v&\ell I_{m-1}\end{pmatrix},
 \qquad \ell I_{m-4},\qquad [\ell+b],
 \qquad S=\begin{pmatrix}\ell&a&b\\0&0&\ell\\0&0&a\end{pmatrix}.
\]
The determinant of \(H\) is \(\ell^{m-2}Q\), with \(Q=a\ell+u^{\mathsf T}v\). The label mode is concise because the coefficients of \(H\) detect every coordinate. Its matrix supports are full since \(H\) has an identity slice, and the remaining blocks have neither a common source kernel nor a common annihilator on their images. The block \(S\) has generic corank one. Its right and left generic null vectors in the displayed coordinates are \((a,\ell,0)^{\mathsf T}\) and \((0,a,\ell)^{\mathsf T}\), and its adjugate is their outer product. This follows directly from the maximal minors or expansion by the first row. Therefore the full pencil has generic corank one. Its rank-one completion factors as
\[
  \ell^{2m-6}(\ell+b)Q\,
  (a w_1+\ell w_2)(a z_2+\ell z_3),
\]
where the auxiliary coordinates in the two last factors refer to the three wide coordinates of the \(S\) block. In the expansion for rank-one update this is exactly the cofactor expression \(w^{\mathsf T}\operatorname{adj}(M)z\). The two mixed factors are irreducible over the algebraic closure: each has relatively prime linear coefficients when viewed as a linear form in its own auxiliary coordinates. The full polar of \(Q\) has rank \(2m\), so \(Q\) is irreducible and satisfies the unique pure-label quadratic condition. All factors have degree at most two, and the count is five. A rank-one scalar spectator from \(\ell I_{m-4}\) gives every reciprocal determinant pair.

In the other contraction orientations a fixed matrix-mode vector gives an image of dimension at most \(m+3\): the \(H\) part has image in an \(m\)-space and every other output depends only on \(\ell,a,b\). Thus all three ordinary square slice determinants vanish identically. Strict transpose cancellation also leaves the full growing \(H\) type in the displayed direction. Its normalized ordered slices include the row and column units through the head, hence generate the full matrix algebra. At its identity slice any strict dual equivalence would be by conjugation. It would commute with the head idempotent and exchange a nonzero row unit from the complement to the head with a column unit from the head to the complement. These are distinct invariant corners for such a conjugation, yielding a contradiction. The type occurs once and has larger side size than all the other strict indecomposables. In particular the original linear-factor and logarithmic transpose-remainder tests do not establish the new positive comparison.

### The matrix product is an actual obstruction in these examples

The full source strict stabilizer has raw matrix determinant product one. For the \(H\) block its strict endomorphisms are scalar as just proved, and on the repeated rank-one spectators their two actions are inverse dual. On \(S\), solving \(L S_j=S_j G\) for the three coefficient slices yields
\[
 L=\begin{pmatrix}d&r&s\\0&d&0\\0&0&d\end{pmatrix},
 \qquad G=\begin{pmatrix}d&0&r\\0&d&s\\0&0&d\end{pmatrix}.
\]
Indeed the \(b\)-slice forces the first column of \(L\) and last row of \(G\) to be scalar, and the \(\ell,a\)-slices then give the remaining entries. This end algebra has scalar quotient and square-zero radical. It proves that \(S\) is indecomposable and that its two strict unit determinants agree before inverse transposing the domain. Krull–Schmidt and the nilpotent radical of the full end algebra account for mixing the inequivalent summands and do not change the product. Thus for any fixed admissible label map the determinant product can be computed on any blockwise realization.

For an ordinary automorphism the unique high-multiplicity factor \(\ell\) and the unique other pure-label linear factor \(\ell+b\) are preserved as lines. Write \(\ell(fx)=\alpha\ell(x)\). The unique strict types of sizes \(m\) and three imply that \(f\) carries the \(H\) pencil to itself up to row and column maps, and likewise for \(S\). In the \(H\) block, on \(\ker\ell\) the rank-one locus consists of the row and column components \(v=0\) and \(u=0\). They cannot be exchanged by separate row and column maps, since their total column supports have dimensions one and \(m\). The associated head lines are invariant. Write the head scalars of the two matrix maps as \(p,q\) and the tail matrices as \(P_1,R_1\). The bottom-right block requires \(P_1R_1^{\mathsf T}=\alpha I\), so the determinant product on \(H\) is \(pq\alpha^{m-1}\). The \(S\) block pins \(\operatorname{span}(\ell,a)\): its rank-one locus is \(\ell=a=0\), hence its head output line and head input line are preserved and its first-row and last-column tails encode that same span. Preservation of \(\operatorname{span}(\ell,a)\) forces both head shears in the \(H\) block to vanish, since they would introduce independent \(u,v\) terms into \(a(fx)\). Consequently \(a(fx)=pq,a(x)\) and \(b(fx)=\gamma b(x)\) for a nonzero \(\gamma\), the latter because \(H\) acts linearly within the \(u\) coordinates and \(\ell+b\) is preserved. In particular the line \(\ell+b\) forces \(\gamma=\alpha\).

On \(S\), the shared two-dimensional map on \((\ell,a)\) has determinant \(\alpha pq\). Each of the two tail maps is that common map, or its transpose, divided by the opposite head scalar. The head scalar product is \(\gamma\), as read on the \(b\)-coefficient. The determinant product on \(S\) is therefore \((\alpha pq)^2/\gamma\). The scalar spectators contribute \(\alpha^{m-3}\). Across the three parts the raw matrix determinant product is
\[
 (pq)^3\alpha^{2m-2}/\gamma=1,
\]
since \(\gamma=\alpha\), \(3\mid m\) and \(|F^\times|=3\). Also the unique quadratic implies the label determinant is one for any automorphism: its square is a \(2m\)-th power in \(F^\times\). Thus a determinant twist other than one on just one raw matrix mode gives an ordinarily equivalent pair with no SL transporter, even though the raw label is left untouched. This establishes a genuine matrix orientation distinction. All conclusions and the reduction work in arbitrary raw bases. The proof is written.

An exact arithmetic control tested the vanishing unperturbed determinant and the completed determinant factorization over \(\mathbb F_4\) at 360 points across side sizes 12, 18 and 24. Of these, 79 had nonzero completed determinant. The controls test the displayed computation; the generic-rank and transporter assertions follow from the proofs.
