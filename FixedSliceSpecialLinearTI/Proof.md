# Exact special-linear tensor isomorphism with a fixed slice dimension

Fix a positive integer \(m\). Given Gaussian-rational tensors of format \(a\times b\times m\), exact equivalence under \(\mathrm{SL}_a(\mathbb C)\times\mathrm{SL}_b(\mathbb C)\times\mathrm{SL}_m(\mathbb C)\) is decidable in deterministic polynomial bit time. Both \(a\) and \(b\) can grow. This includes singular inputs and tensors with nonclosed orbits. In particular, on this complex format special-linear TI has a deterministic polynomial-time many-one reduction to ordinary TI, since the decision algorithm can output a fixed ordinary yes-instance or no-instance.

The algorithm adapts the bounded-variable space of polynomial constraints and the prescribed consecutive blowup sizes from the fixed-slice orbit-closure proof. Exact orbit equality uses a different test in the two large modes. The rank of a trace pairing measures common indecomposable summands, and a character of the endomorphism algebra measures the remaining determinant condition. The proof uses standard Krull–Schmidt theory, characteristic zero, and complex solutions for the changes of basis. [Fixed-slice orbit-closure proof, §§1 and 4](https://github.com/Dugongue/MathProofs/blob/bba4cd5018dd35452c56e414a7f0dcc5bf19f694/TensorIsomorphismFrontiers/OrbitClosure.md) · [Previous orbit-closure algorithm](https://doi.org/10.4230/LIPIcs.CCC.2026.32)

## 1. Remove the large general-linear variables

Write a tensor as a tuple \(X=(X_1,\ldots,X_m)\) of maps \(\mathbb C^b\to\mathbb C^a\). For a possible third-mode change \(R\in\mathrm{SL}_m(\mathbb C)\), let \(Y(R)_i=\sum_j R_{ij}Y_j\). Between these two tuples use the space

\[
H_R=\{(P,Q):P X_i=Y(R)_i Q\quad(1\le i\le m)\}.
\]

Use \(J_R\) for the reverse space. These are the two Hom spaces for representations of the quiver with two vertices and \(m\) parallel arrows. Invertible pairs in \(H_R\) give the left-right change \(X_i\mapsto PX_iQ^{-1}\). The tensor convention using transpose on the second mode instead replaces the corresponding second matrix by its inverse transpose and preserves the determinant-one condition. Mixing \(Y\) by an invertible \(R\) leaves its endomorphism space unchanged as an algebra.

For two representations \(U,V\), let \(\tau(U,V)\) be the rank of the bilinear pairing

\[
\operatorname{Hom}(U,V)\times\operatorname{Hom}(V,U)\longrightarrow\mathbb C,\qquad (h,j)\longmapsto\operatorname{tr}_{U}(jh),
\]

where the trace on \(U\) is the sum of the matrix traces at the two vertices. If \(u_I,v_I\) are the multiplicities of each indecomposable type \(I\), then

\[
\tau(U,V)=\sum_I u_Iv_I.
\]

Indeed, in \(E=\operatorname{End}(U\oplus V)\) the semisimple quotient by the Jacobson radical is \(\prod_I M_{u_I+v_I}(\mathbb C)\), by Krull–Schmidt and the locality of indecomposable endomorphism algebras. The division quotients are \(\mathbb C\). The trace on \(U\oplus V\) vanishes on the radical, as each element there is nilpotent. On the quotient, trace vanishes on off-diagonal matrix units, and each diagonal unit has trace equal to the total dimension of one copy of \(I\). This weight is nonzero. The two Hom spaces are opposite corners of \(E\). They map onto the corresponding opposite corners of the quotient. In each factor, the restricted pairing is the ordinary perfect trace pairing between opposite rectangular blocks multiplied by this nonzero weight. The pairing with the trace on \(U\) is the same one, since \(jh\) is supported on the \(U\) corner.

It follows that

\[
X\cong Y(R)\quad\Longleftrightarrow\quad
 2\tau(X,Y(R))=\tau(X,X)+\tau(Y,Y).
\]

The difference between the right and left sides is the squared Euclidean distance between the two multiplicity vectors. This test retains multiplicities of nonsimple summands, even in nonclosed orbits.

### Polynomial rank conditions in the entries of \(R\)

Split the entries of \(R\) into \(2m^2\) real variables. Use linear coefficient matrices \(M(R),M'(R)\) for the two Hom equations in the \(a^2+b^2\) entries of each pair. Enumerate all pairs of their possible ranks. On the rank-\(r\) stratum of either coefficient matrix \(M\), set \(G=M^*M\). Let \(e_j(G)\) be the \(j\)th elementary symmetric function of its eigenvalues, computed as a characteristic-polynomial coefficient, with \(e_0=1\). The rank condition is \(e_r(G)>0\) and \(e_{r+1}(G)=0\), taking the latter coefficient to be zero beyond the matrix size. The polynomial matrix

\[
K_r(G)=\sum_{j=0}^r(-1)^j e_{r-j}(G)G^j
\]

is \(e_r(G)\) times the orthogonal projection onto the Hom space on this stratum. On the zero eigenspace this follows from the constant coefficient. On every positive eigenspace it follows by evaluating the product over all \(r\) positive eigenvalues. This includes the rank-zero stratum, with \(K_0=I\).

Use the columns of the two polynomial matrices \(K_r(G)\) to form a trace-pairing matrix by taking the trace of the composition of each pair of columns, interpreted as Hom elements. Each set of columns spans its Hom space, so the rank of this matrix is \(\tau(X,Y(R))\). Its rank is tested by the same characteristic-coefficient rule on its Hermitian Gram matrix. The constants \(\tau(X,X),\tau(Y,Y)\) come from ordinary linear algebra in the input field. The equations \(\det R=1\) and these rank tests define exactly the ordinary isomorphism locus of \(R\) on the stratum. There are polynomially many strata, and the number of real variables is fixed. All tests have polynomial degrees, coefficient bit lengths and explicit descriptions.

## 2. Identify the determinant character

Let \(g=\gcd(a,b)\), \(u=b/g\), \(v=a/g\). On invertible pairs define

\[
\chi(P,Q)=\frac{(\det P)^u}{(\det Q)^v}.
\]

The kernel of this character on the pair of determinant scalars is the image of \(c\mapsto(c^a,c^b)\) for \(c\in\mathbb C^\times\). To see this, given \(s^u=t^v\), use integers \(i,j\) with \(iv+ju=1\) and put \(z=s^it^j\). Then \(z^v=s\), \(z^u=t\), and a \(g\)th root of \(z\) gives \(c\). Common scalar changes of this kind are automorphisms of every tuple. Consequently, \(\chi=1\) on a transporter is enough to turn it into one with both determinants equal to one.

On the units of the linear algebra \(\operatorname{End}(X)\), compute whether the linear functional

\[
(P,Q)\longmapsto u\operatorname{tr}(P)-v\operatorname{tr}(Q)
\]

vanishes. If it does, \(\chi\) is identically one on that unit group. For any unit \((I+S,I+T)\), restrict \(\chi\) to \((I+xS,I+xT)\) and use the derivative of the determinant. The logarithmic derivative is the same trace functional evaluated at \(((I+xS)^{-1}S,(I+xT)^{-1}T)\), which lies in the endomorphism algebra wherever both inverses exist. This derivative vanishes, so in characteristic zero the rational function is the constant one. If the trace functional is nonzero, one such line yields a nonconstant rational function. Its image contains a cofinite subset of \(\mathbb C^\times\), and the image of the full unit group is a subgroup. A cofinite subgroup equals \(\mathbb C^\times\).

If the image is all of \(\mathbb C^\times\), every point of the ordinary locus can be corrected. In the trivial case the value of \(\chi\) is shared by all invertible maps in \(H_R\). The same triviality holds on automorphisms of \(X^{\oplus d}\) using the exponents \(u,v\), since the trace functional there is the sum of the same functionals on the diagonal blocks.

## 3. Test equality of the character using consecutive blowups

In the trivial character case, work separately on each ordinary isomorphism locus from §1. Use deterministic real algebraic feasibility in a fixed number of variables to obtain a sample point or prove emptiness. The real and imaginary coordinates of a sample lie in a number field of polynomial degree and bit description. Operations on a sample, including combining its fixed number of coordinates and \(i\) into a common number field, have polynomial bit cost. [Fixed-dimensional sampling and bounds in the orbit-closure proof, §4](https://github.com/Dugongue/MathProofs/blob/bba4cd5018dd35452c56e414a7f0dcc5bf19f694/TensorIsomorphismFrontiers/OrbitClosure.md#4-bounded-search-and-constraint-refinement-for-the-slice-group)

Write \((P_i(R),Q_i(R))\) for the spanning columns of the forward Hom polynomial matrix, and form \(C_i(R)=\operatorname{diag}(P_i(R),Q_i(R))\), of side \(B=a+b\). At the sample the span contains an invertible Hom, so its noncommutative rank is \(B\). The prescribed-size blowup lemma of the orbit-closure proof constructs full-rank blowups for \(d=B+2\) and \(d=B+3\), with individual coefficient entries in \(\{0,\ldots,Bd\}\). For each of these two sizes, retain those small integer coefficient matrices \(L_i\) as constants and form polynomial matrices for all \(R\) on this stratum,

\[
\widehat P(R)=\sum_i L_i\otimes P_i(R),\qquad
\widehat Q(R)=\sum_i L_i\otimes Q_i(R).
\]

This is a Hom between the corresponding \(d\)-fold direct sums on the whole stratum. At the sample it is invertible. If an ordinary map at the sample has character value \(\lambda\), its \(d\)-fold direct sum has character \(\lambda^d\). All invertible blowup maps have that same value, since each differs from the repeated map by an automorphism of \(X^{\oplus d}\). Consecutive powers can both equal one only when \(\lambda=1\). Therefore, if at the sample both blowups satisfy

\[
(\det\widehat P(R))^u-(\det\widehat Q(R))^v=0,
\]

the sample supplies a positive decision. If one of these equations fails, append its real and imaginary parts to the constraints and sample again. Every genuine signed solution satisfies this equation for every choice of the coefficient matrices. Indeed, its repeated signed map has character one, all invertible blowup maps have the same value, and invertible Hom elements are a nonempty Zariski-open dense subset of the linear Hom space. The polynomial equation therefore holds on the entire space, including the chosen blowup if it is singular there.

Each unsuccessful sample violates at least one of the real or imaginary equations appended in that round, so that polynomial is linearly independent over \(\mathbb Q\) of the previously appended equations. Their degrees are polynomially bounded uniformly in the number of rounds. This follows from the degrees in the Gram projector, the polynomial blowup sizes, and the bounds \(u,v\leq B\). Their rational coefficient bit lengths are uniformly polynomial as well, since the coefficient matrices used in each blowup are small integers. The polynomials can be expanded by multivariate interpolation in the fixed number of variables using exact determinant and characteristic-coefficient evaluations. The bounded-degree rational polynomial space has polynomial dimension because the number of variables is fixed. Thus each stratum terminates after polynomially many samples. Its answer is exact, and testing all strata gives the claimed deterministic bit-time bound.

The same proof allows a fixed number of small modes of fixed sizes. Use the product of their special linear groups in the parameter space and multilinear expressions in their changes of basis for the mixing of \(Y\). The number of parameters and the degrees of those expressions remain bounded. The fixed-field, growing-cube case of Chen–Grochow–Qiao–Tang–Zhang Open Question 1.9 remains open in this work. [Open Question 1.9](https://arxiv.org/html/2306.03135v2)

## A test pair where the orbit closures intersect

In format \(6\times6\times2\), let the first pencil be diagonal with entries

\[
x,\ x,\ x,\ y,\ y-x,\ y-3x.
\]

For the second pencil, negate the first entry by multiplying one row by \(-1\). They are ordinarily equivalent. Their determinant forms are \(f=x^3y(y-x)(y-3x)\) and \(-f\). A slice change sending \(f\) to \(-f\) must preserve the unique triple root \(x=0\), and so act affinely on \(y/x\). An affine map permuting the real set \(\{0,1,3\}\) is real and either increasing or decreasing. The increasing case fixes the ordered set and is the identity. The decreasing case would send \(1\) to \(2\). Thus the projective change is the identity, whose two \(\mathrm{SL}_2\) lifts both act trivially on degree six. Every determinant-one endpoint change also preserves the determinant form. This proves exact special-linear inequivalence.

Substitute \((x,y)\mapsto (tx,t^{-1}y)\) in both pencils and premultiply by the determinant-one diagonal matrix with entries \(t^{-1},t^{-1},t^{-1},t,t,t\). At \(t=0\) the resulting polynomial pencils limit to diagonal pencils with entries \((x,x,x,y,y,y)\) and \((-x,x,x,y,y,y)\). These limits are special-linearly equivalent. The slice substitution \((x,y)\mapsto(y,-x)\) and a simultaneous swap of the two blocks of size three give the entries \((-x,-x,-x,y,y,y)\). The block swap can be normalized to determinant one on both endpoints by a common scalar, which cancels in left-right action. Negating the second and third rows then gives the second limit and has determinant one. Hence ordinary decision and the orbit-closure comparison both return yes on this pair, while exact special-linear decision returns no.

## What the random stabilizer theorem gives over finite fields

For a source cubic tensor with scalar ordinary stabilizer over \(k=\mathbb F_q\), any one ordinary transporter with determinants \((s,t,w)\) can be corrected to a special-linear transporter exactly if \(stw=1\) and \(s,t\in(k^\times)^n\). The scalar triples of product one change determinants by \((\alpha^n,\beta^n,(\alpha\beta)^{-n})\), giving both directions. The random stabilizer theorem makes this criterion applicable on a \(1-q^{-n^2+O(n)}\) fraction of uniform cubic sources. It also gives an exact count \((q-1)\gcd(n,q-1)^2\) of special-linear orbits inside each such ordinary orbit. This arithmetic description was already present in the project. Recovering the determinant class from ordinary decision queries without a transporter remains open for the fixed-field square format. [Random stabilizers and determinant constraints](https://github.com/Dugongue/MathProofs/blob/bba4cd5018dd35452c56e414a7f0dcc5bf19f694/LatticeProofTransfers/TensorStabilizers.md) · [Fixed-field scope](https://github.com/Dugongue/MathProofs/blob/bba4cd5018dd35452c56e414a7f0dcc5bf19f694/AverageSpecialLinearTensorIso/README.md)
