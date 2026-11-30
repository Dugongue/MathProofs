# Three arrows suffice over every field

Let \(K_s\) have two vertices and \(s\) arrows from the first to the second. There is a uniform, polynomial-size reduction from a dense representation \(M=(W,V;\phi_1,\ldots,\phi_s)\) of \(K_s\) and a dimension vector \((a,b)\) to a representation \(F(M)\) of \(K_3\) and a balanced dimension vector \((r,r)\). Over every field, this reduction induces an isomorphism of quiver Grassmannian schemes. The same construction gives an exact fully faithful encoding on representations when the padding parameter is fixed.

## Proof

Assume the requested ranks satisfy \(0\le a\le\dim W\) and \(0\le b\le\dim V\). An out-of-range rank gives an empty Grassmannian and can be sent to a fixed empty instance. Choose \(m\ge\max(1,s,\dim W+1)\), pad the list of arrows with zeros, and set \(r=mb+a\). On \(X=K^m\), let \(Je_i=e_{i-1}\) for \(i>1\) and \(Je_1=0\). Let \(Be_1=e_m\) and \(Be_i=0\) for \(i>1\). On \(H=(X\otimes V)\oplus W\), the three arrows of \(F(M)\), with both vertices equal to \(H\), are

\[
I_H,\quad
A=\begin{pmatrix}(I_X+J)\otimes I_V&0\\0&0\end{pmatrix},
\quad
C=\begin{pmatrix} B\otimes I_V & \Phi\\0&0\end{pmatrix},
\qquad
\Phi(w)=\sum_{i=1}^m e_i\otimes\phi_i(w).
\]

For any commutative \(K\)-algebra \(R\), points of the quiver Grassmannian over \(R\) are tuples of subbundles stable under the stated arrows. Here a subbundle is a locally free submodule with locally free quotient. The first arrow implies that a balanced point is given by a single rank-\(r\) subbundle \(U\subset H_R\) stable under \(A\) and \(C\). Indeed both original vertex subbundles inject into the ambient bundle on every residue field. Their inclusion is a map of equal-rank bundles and becomes an isomorphism on each residue field, hence is an isomorphism.

The polynomial \(1-(1-t)^m\) evaluated at \(A\) gives the projection \(P\) onto \(X_R\otimes_R V_R\). Both \(P\) and \(1-P\) preserve \(U\). Thus \(U=U_X\oplus U_W\) with \(U_X=P U\) and \(U_W=(1-P)U\). Each summand is locally free, with locally free quotient in its ambient summand, as follows by applying the same idempotents on \(H_R/U\). The projected operator \(PCP\) is \(B\otimes I_V\) on the first summand. Also \(A-P\) restricts there to \(J\otimes I_V\). The identities

\[
J^{m-i} B J^{j-1}=E_{ij}\qquad(1\le i,j\le m)
\]

show that \(U_X\) is stable under all coordinate matrix units. They imply \(U_X=X_R\otimes_R V'\) for the subbundle \(V'\subset V_R\) obtained from \(E_{11}U_X\). More explicitly, the diagonal units split \(U_X\) and its quotient into coordinate pieces, and the off-diagonal units identify every piece with the first one by mutually inverse maps. Write \(W'=U_W\). Stability under \(C\) becomes the conditions \(\phi_i(W')\subset V'\) for all \(i\), by reading the coordinates of \(\Phi\).

At each point of \(\operatorname{Spec}R\), the ranks \(a'\) and \(b'\) of \(W'\) and \(V'\) satisfy \(mb'+a'=r=mb+a\), where \(0\le a',a<m\). Thus \(a'=a\) and \(b'=b\) pointwise, including on disconnected bases. Conversely, a subrepresentation \((W',V')\) of the prescribed dimensions gives \(U=(X_R\otimes_R V')\oplus W'\). The two constructions are inverse and commute with arbitrary base change because all projections are split and all stated formulas are polynomial. The isomorphism of the represented functors proves the scheme isomorphism.

For two input representations and the same \(m\), the arrow \(I\) makes any output morphism a single linear map \(T\). The intertwining equation for \(A\) also intertwines the polynomial projections \(P\) and \(1-P\), so \(T\) splits along the displayed blocks. Intertwining the two compressed operators on the first block means intertwining all \(E_{ij}\), hence its first-block map is \(I_X\otimes g\). Write its second-block map as \(f\). The remaining condition on \(C\) is exactly \(g\phi_i=\phi'_i f\) for all \(i\). This furnishes the inverse on each Hom space. Exactness follows from the tensor-and-direct-sum formula on the vertex spaces. The encoding has vertex dimension \(m\dim V+\dim W\), with matrices constructible in polynomial time in the dense input size over every field where the coefficient model permits copying and the constants \(0,1\).

## Decision, counting, and projective schemes

Take a list of homogeneous quadrics \(q_\ell\) in \(d\) coordinates, and form a subspace \(W\) of the symmetric \(d\) by \(d\) matrices cut out by the corresponding linear equations in entries \(y_{ij}\), using \(i\le j\) and each quadratic coefficient exactly once. Let \(V=K^d\), and let the \(d\) arrows extract the columns. The quiver Grassmannian in dimension \((1,1)\) is isomorphic to the projective subscheme of common zeros of the quadrics. In detail, write \(L\) for the selected line subbundle of \(V_R\). All columns of the selected matrix line \(S\subset W_R\) lie in \(L\) precisely when \(S\subset L\otimes_R V_R\). Symmetry then gives \(S\subset V_R\otimes_R L\), whose intersection with \(L\otimes_R V_R\) is \(L\otimes_R L\) by a local splitting of \(L\). The inclusion \(S\subset L\otimes_R L\) is an equality because it is a map between line subbundles that remain embedded in the ambient matrix space in every fibre. Conversely, \(L\otimes_R L\) is a line subbundle of the symmetric matrices and lies in \(W_R\) exactly when the quadrics vanish on \(L\). It is also a subbundle of \(W_R\), since its local retraction from the symmetric matrices restricts to a retraction from \(W_R\). These arguments use the tensor-factor swap, so they also hold in characteristic two.

In particular, any projective \(K\)-scheme admits such a realization after a Veronese reembedding. For a homogeneous ideal with generator degrees at most \(d_0\), take the \(d_0\)-th Veronese of the ambient projective space. The equations in the Veronese coordinates are linear, from the degree-\(d_0\) part of the ideal, together with the quadratic Veronese relations. Indeed each monomial multiple of an original generator in degree \(k d_0\) can be factored into a degree-\((k-1)d_0\) monomial times a multiple of that generator in degree \(d_0\). Linear equations may be eliminated over \(K\). This existence statement for arbitrary ideals does not assert a polynomial bound for that reembedding.

The decision and counting hardness reductions only need quadrics of polynomial total description size. Over a fixed finite field, encode a Boolean variable by the homogeneous equation \(x_i^2=x_0 x_i\). For a clause with literal values \(\ell_1,\ell_2,\ell_3\), add a Boolean auxiliary \(z\) and the two equations
\[
x_0 z=(x_0-\ell_1)(x_0-\ell_2),\qquad z(x_0-\ell_3)=0,
\]
where a negated literal \(x_i\) is written \(x_0-x_i\). There are no projective solutions with \(x_0=0\), as all coordinate squares would vanish. On the chart \(x_0=1\), all variables are Boolean, and each auxiliary is uniquely determined. Thus satisfying assignments correspond one-to-one to field-rational points over every field. In fact this correspondence gives a reduced projective scheme consisting of one copy of \(\operatorname{Spec}K\) per satisfying assignment: on the chart the Boolean quotient is the product of copies of \(K\) indexed by assignments, and each further equation kills an entire factor or vanishes on it. The complement of the chart has no points over any residue field and is empty as a scheme.

Apply the three-arrow construction after the column representation. Gaussian elimination constructs the subspace \(W\), and all matrices and dimensions have size polynomial in the SAT instance. This proves NP-hardness over every field in the displayed input family. For each fixed finite field, balanced three-arrow subrepresentation existence is NP-complete, and counting is parsimoniously #P-complete. Membership of counting in #P uses one unique RREF matrix per subspace and one fixed binary code per field element. The reduction also gives a finite-field-complete embedding problem for \(K_3\) from matrix-space nonsingularity. For an \(n\) by \(n\) space \(\sum_{\ell=1}^u x_\ell C_\ell\), form the \(K_n\) representation with source \(K^u\) and sink \(K^n\) whose \(i\)-th arrow sends \(x\) to column \(i\) of that matrix. A map from the source projective of \(K_n\), of dimension vector \((1,n)\), is determined by \(x\), and is a monomorphism exactly when the matrix is nonsingular. The exact fully faithful encoding preserves and reflects monomorphisms. At a fixed finite field \(K\), the source problem can be taken as NONSING of an affine pencil \(M_0+\sum_i x_iM_i\), NP-complete already for literal \(0,1\) and repeated variable entries. The homogeneous pencil \(\operatorname{diag}(t,tM_0+\sum_i x_iM_i)\) has an invertible specialization exactly when the affine pencil does, because the leading entry forces \(t\ne0\) and the lower block can then be divided by \(t\). This gives NP-completeness of the specified-module embedding problem, whose NP witness is an injective vertexwise morphism. Over infinite fields symbolic determinant nonvanishing reduces in the same way and the converse checks nonsingularity of a matrix in the Hom space, using two vertex blocks. The standard randomized bound applies in coefficient models permitting efficient sampling from sufficiently large finite subsets. [Buss–Frandsen–Shallit, Corollary 10 of BRICS RS-96-33](https://tidsskrift.dk/brics/article/download/20013/17646) · [Journal version](https://doi.org/10.1006/jcss.1998.1608). This reduction is separate from the parsimonious dimension-only counting theorem.


## Geometric degeneration reduces to triples

For two \(K_s\)-representations \(M,N\) of the same dimension vector, use one shared \(m\) and let \(\mathcal O_M\) denote the left–right orbit over an algebraic closure. Then
\[
N\in\overline{\mathcal O_M}
\quad\Longleftrightarrow\quad
F(N)\in\overline{\mathcal O_{F(M)}}.
\]
In particular, geometric orbit-closure containment for tuples of matrices of arbitrary length reduces in polynomial time to the same problem for triples over every coefficient field.

Forward containment follows from the polynomial encoding, which sends \(\mathcal O_M\) into \(\mathcal O_{F(M)}\). To prove the converse, work in a Zariski-open chart about \(F(N)\). Normalize the first arrow to the identity by multiplying the remaining arrows by its inverse on the left. Denote the resulting pair by \(A',C'\), and set \(P'=1-(1-A')^m\) and \(Q'=1-P'\). For each \(1\le i\le m\), put
\[
D_i=(A'-P')^{m-i}P'C'P'.
\]
Construct the square matrix \(S\) with the columns \(D_i e_{1,a}\) for the first block, ordered by \(i\) and then \(a\) for the standard basis \(e_{1,a}\) of the first copy of \(V\), followed by the columns \(Q'e_{W,b}\) for the standard basis of \(W\). At \(F(N)\) these are the original standard basis vectors, so \(S\) is invertible on an open chart. Reading the \(s\) components of the \(X\)-by-\(W\) block of \(S^{-1}C'S\) is a regular map \(\rho\) on this chart, and \(\rho(F(N))=N\).

For a point in the orbit of \(F(M)\) lying in the chart, the normalized pair \((A',C')\) is a simultaneous conjugate of the pair \((A,C)\) for \(M\). In a conjugated block basis the operators \(D_i\) are \(E_{i1}\otimes I_V\) on \(X\otimes V\) and zero on \(W\). Thus the first \(m\dim V\) columns of \(S\) have the form \(e_i\otimes g_a\) in that basis, with the same \(g_a\) at each \(i\). Their independence says exactly that the \(g_a\) are a basis of \(V\). The remaining columns form a basis of \(W\). It follows that \(\rho\) sends every orbit point in the chart to \(\mathcal O_M\). If \(F(N)\) lies in the orbit closure, it lies in the relative closure of those orbit points in the open chart. Continuity of \(\rho\) gives \(N\in\overline{\mathcal O_M}\). The construction takes place after passage to an algebraic closure solely to interpret geometric orbits. Its polynomial-size output uses the input coefficient field, including fixed finite fields.

## Scope and source

Anthropic's paper 3, *A converse of the dual attack, and a quantum equivalence of SIVP and LWE at small noise rates*, organizes an observable map by specifying exactly which quotient can be recovered. The transfer here gives two polynomial projectors and an explicit basis of matrix-unit observables. They recover the entire subrepresentation, including families over nonreduced base rings. The proof also borrows the orthogonal-brick architecture of Ringel's universality argument and the column-rank realization of projective quadrics. [Anthropic, paper 3, Theorem 5.1 and §§7–10](https://github.com/anthropics/formal-math/blob/487d55985d80f85f6b749248c513ec43eae38336/lattices/papers/03-converse-of-the-dual-attack.pdf) · [Ringel, *Every Projective Variety Is a Quiver Grassmannian*, Case 2](https://arxiv.org/abs/1703.08782) · [Reineke, *Every Projective Variety Is a Quiver Grassmannian*](https://arxiv.org/abs/1204.5730).

The prior local hardness proof explicitly left the two-vertex case open over fixed finite fields because the distinct scalar labels in its source construction cannot be chosen over fields of bounded size. This construction uses a single nilpotent shift and works over a fixed \(\mathbb F_2\). Ordinary universality over algebraically closed fields is prior art, as is varying-arrow-count hardness. The proposed advance is a uniform finite-field construction with exact witness counts and a base-change-compatible scheme isomorphism. Suggested placement is a top-20 candidate as a substantial upgrade to current item 29, subject to independent review and priority checking. The arguments are written, and the scope of Lean checking is recorded separately.
