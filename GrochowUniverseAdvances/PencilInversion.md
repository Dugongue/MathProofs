# Polynomial sparse PC+INV for regular pencils with a semisimple member

Let \(F\) be any field and let \(A,B\) be two \(n\times n\times2\) tensors, treated as square matrix pencils. Suppose the two pencils are regular, so each has an invertible slice direction over the algebraic closure. Suppose one is semisimple after normalizing its invertible slice to the identity. In other words, its second matrix in that normalization is diagonalizable over the algebraic closure. This condition is unchanged by another choice of invertible slice, since the new second matrix is a fractional linear function of the old one, up to similarity.

**Theorem.** If \(A,B\) are geometrically nonisomorphic, the literal cubic tensor action equations and the three pairs of named matrix inverse equations have a PC+INV refutation of sparse size \(n^{O(1)}\) over \(F\), with no field equations. Size counts expanded monomials on all lines, all explicitly displayed entries of substitution matrices, and all premise references of the Inversion Rule. The bound also holds if either direction alone of each named matrix inverse is supplied. The missing directions follow by one block-diagonal Inversion Rule substitution before the proof below. The result strengthens the existing circuit IPS and ordinary-PC degree bounds for the indicated pencil class. [Original encoding and rule, Galesi–Grochow–Pitassi–She](https://arxiv.org/html/2305.19320#S2.SS3) · [Earlier pencil degree theorem](https://github.com/Dugongue/MathProofs/blob/main/TensorPCRankBounds/MatrixPencils.md)

## Sparse proof operations

Multiplication of an available zero line by a displayed polynomial is performed termwise by PC variable multiplications and binary sums. All such operations below involve polynomially many terms of polynomial degree, and intermediate lines stay polynomially sparse. We track a stronger condition. There are only eight small variables, the entries of \(Z,Z'\), the third-mode matrix and its inverse. Each polynomial has degree \(n^{O(1)}\) in these eight entries and degree \(O(1)\) in all large matrix entries combined. Since the number of large variables is \(O(n^2)\), this maintains polynomial support even after products by a fixed number of polynomials. Each step applying an explicitly described polynomial identity can be replayed by multiplying its available zero lines by their displayed coefficient polynomials and summing. We specify the identities used below.

**Idempotent gating.** Suppose \(e^2-e=0\) and \(e f=0\) are derived for each extra assumption \(f=0\) of a branch. Replay that branch with each line \(p\) replaced by \(ep\). Input lines and ordinary PC rules have immediate simulations. For an inversion step from \(UV=I\), instantiate
\[
\widetilde U=I+e(U-I),\qquad \widetilde V=I+e(V-I).
\]
The identity
\[
\widetilde U\widetilde V-I=e(UV-I)+(e^2-e)(U-I)(V-I)
\]
derives its premises. Invert and use the reversed identity to get \(e(VU-I)\). Thus a branch refutation derives \(e=0\). The gated matrices, premise lists, and derivations have polynomial size if \(e\) is polynomially sparse in the small variables and the branch has the same degree and sparsity bounds as above.

**Coefficient descent.** For a finite extension \(E/K\) of degree \(D\), expand each line into its \(D\) coordinate polynomials using a basis starting with \(1\). Ordinary PC steps are simulated by componentwise multiplication and linear combinations. Replace a displayed inversion matrix entry \(a\in E[x]\) by its \(D\times D\) block of regular multiplication on the basis of \(E\). Block substitution respects products and the identity, so each block premise is a linear combination of the already derived coefficient lines. The resulting inversion concludes the reversed block product. Its identity-element columns give the coefficient lines of the original conclusion. Hence a refutation, or a derivation of all components of a polynomial, descends with overhead polynomial in \(D\), the old size and the displayed matrix dimensions. The algebra maps are defined over any finite extension, including inseparable ones. Each block entry uses only the existing monomial support, and the matrices and premise references are charged within the polynomial overhead.

**Fixed-pencil comparison.** For two fixed lists of rectangular matrices, left-right nonisomorphism has a constant-degree polynomial-size PC+INV proof in the forward intertwiner and two inverse equations, with linear substitution entries. This is the directed-quiver case of the previously proved inversion theorem. Briefly, project the named maps and their inverses onto the linear Hom spaces and telescope both inverse identities. In the endomorphism algebra of the sum of the two fixed representations, pass to the semisimple quotient. If the two objects are inequivalent, their summand idempotents have unequal corner ranks in some simple factor, since equal ranks lift opposite-corner inverses through the radical. Represent that factor on its column module over the input field. The linear image of the prepared inverse identities now gives a one-sided rectangular identity with more rows than columns. Zero-padding the rectangular pair to a square gives a reverse diagonal entry \(-1\) by one INV. All matrices have dimensions polynomial in the fixed representation dimensions. This argument uses inequivalence over the coefficient field and hence applies in particular to geometric nonisomorphism. [Prior proof, matrix and mixed-graph nonisomorphism](https://github.com/Dugongue/MathProofs/blob/main/MatrixInverseAxioms/InversionRule.md)

## Literal normalization and the eigenvalue equation

Orient the semisimple pencil as the target. If necessary derive the reverse cubic action in constant degree by multiplying by the three named inverses, then rename the two sets of variables. Choose an invertible slice of each regular pencil. Over an infinite field, its homogeneous determinant polynomial has a nonzero rational evaluation. Over a finite field extend by degree \(O(\log(n+2))\) so a projective line over the new field has more points than the degree of either determinant. Constant pencil and row bases put the pencils into the form \((I,D_A)\) and \((I,D_B)\). These basis changes transform the original witness matrices and inverse matrices by fixed invertible linear substitutions. Descent recovers the input field at the end. Let
\[
Z=\begin{pmatrix}a&b\\c&d\end{pmatrix},\qquad
G=aI+bD_A,\qquad H=cI+dD_A.
\]
In the normalized convention the literal equations give \(PGQ=I\) and \(PHQ=D_B\), where \(Q\) is the right multiplying matrix, namely the transpose of the original second mode matrix. The two inverse pairs are preserved by transposition and orientation. From the first action equation multiply by \(Q'\) on the right, use \(QQ'=I\), and obtain \(PG=Q'\). From the second obtain \(PH=D_B Q'\) in the same way. Combining gives
\[
D_B PG=PH.
\tag{1}
\]
Each of these matrix manipulations means entrywise telescoping using the displayed inverse equations and takes polynomial sparse size.

Choose up to three distinct eigenvalues \(\lambda\) of \(D_A\), all of them if there are at most three, and adjoin them to the prepared coefficient field. Each individual algebraic degree is at most \(n\). Write \(K\) for the resulting field. For each selected eigenvalue choose a fixed nonzero eigenvector \(w\) and set \(v=a+b\lambda\), \(u=c+d\lambda\). Then (1) applied to \(w\) gives
\[
vD_BPw=uPw .
\]
Let \(m_B(T)=\sum_{j=0}^{m}c_jT^j\), \(c_m=1\), be the minimal polynomial of \(D_B\). It has distinct roots over the algebraic closure. Derive \(v^j D_B^j P w=u^j P w\) for \(j\le m\) by multiplying the previous relation by \(v D_B\) and adding a scalar multiple of the first relation. Multiplying the \(j\)-th relation by \(c_j v^{m-j}\) and summing gives
\[
M(u,v) P w=0,\qquad M(u,v)=\sum_j c_j u^jv^{m-j},
\]
using \(m_B(D_B)=0\). Apply \(P'\) and the inverse equation \(P'P=I\), then a fixed row taking \(w\) to \(1\), to derive \(M(u,v)=0\). Each expansion uses only one or two large variable factors.

The identity \(Z'Z=I\) gives a scalar combination \(su+tv=1\) with \(s,t\) linear in \(Z'\). Write \(M=u^m+vM_1\) and \((su+tv)^m=s^m u^m+vM_2\), and set \(\nu=M_2-s^mM_1\). The identity
\[
v\nu-1=(su+tv)^m-1-s^m M
\]
gives \(v\nu=1\) in polynomial sparse size, telescoping the first power difference. Thus \(m_B(\nu u)=0\): multiply \(M\) by \(\nu^m\) and replace each \((\nu v)^j\) by \(1\) using the geometric sum. All certificates for this scalar step live in the eight small entries.

## Branch only on projective eigenvalue images

For a root \(\mu\) of \(m_B\) define
\[
e_{\lambda,\mu}=L_\mu(\nu u),\qquad
L_\mu(T)=\frac{m_B(T)/(T-\mu)}{m'_B(\mu)} .
\]
The indicated quotient is taken as an exact polynomial over \(K(\mu)\). By squarefreeness, \(L_\mu^2-L_\mu\) and \((T-\mu)L_\mu\) are divisible by \(m_B(T)\). Their quotients have degree \(O(n)\). Substitution and the preceding scalar relation derive
\[
e_{\lambda,\mu}^2=e_{\lambda,\mu},\qquad
e_{\lambda,\mu}(u-\mu v)=0 .
\]
The latter uses \(v\nu=1\). Also \(\sum_\mu L_\mu(T)=1\) is an exact polynomial identity over the algebraic closure. A branch chooses a target \(\mu_i\) for each selected \(\lambda_i\). Its product selector \(e=\prod_i e_{\lambda_i,\mu_i}\) is idempotent modulo the input and annihilates the corresponding linear branch equations. To verify idempotence telescope \(\prod_i e_i^2-\prod_i e_i\) one factor at a time. There are at most \(n^3\) branches, each over a field obtained by adjoining at most three individual roots to \(K\), of degree at most \(n^3\) over \(K\).

Repeated target roots are impossible on a branch. Indeed \((-\mu,1)Z\) would vanish on two distinct source lines spanned by \((1,\lambda_i)\), hence on the whole two-dimensional space. Multiplying on the right by \(Z'\) gives a nonzero constant row equal to zero. The branch proof has bounded degree.

If there are three distinct anchors and three distinct chosen targets, the three line-pair equations constrain \(Z\) to the scalar line through a fixed invertible \(Z_0\). In the bases given by the first two source and target lines, \(Z\) is diagonal and the third line prescribes a fixed nonzero ratio. The equations therefore derive \(Z=\gamma Z_0\) by linear combinations, with \(\gamma\) linear in the small entries. An entry of \(ZZ'=I\) gives \(\gamma\eta=1\) for a linear \(\eta\) in the inverse small entries. Replace \(P\) by \(\gamma P\) and \(P'\) by \(\eta P'\). Then the literal action and inverse equations imply fixed left-right equivalence of the coefficient lists of \(A(Z_0^\mathsf{T}z)\) and \(B(z)\), with the second factor represented by \(Q,Q'\). In detail, the two fixed action equations become fixed intertwiner equations after multiplying by \(Q'\). The two products of the new first factor and its inverse reduce by \(\gamma\eta=1\) and the named inverse equations. The fixed comparison is geometrically negative by the hypothesis on the pencils. Replay the fixed-pencil PC+INV proof with these substitutions. Each large variable is replaced by a polynomial with large-entry degree one and bounded small-entry degree.

With at most two source eigenvalues and a branch \(\lambda\mapsto\mu\), let \(U\) be a fixed basis matrix of the generalized \(\lambda\)-eigenspace and let \(D_A U=U(\lambda I+N)\) with \(N^n=0\). Then \(G U=U(vI+bN)\); its inner square factor has the certified polynomial inverse
\[
R=\nu\sum_{j=0}^{n-1}(-b\nu N)^j
\]
by finite geometric summation and \(v\nu=1\). The branch equation gives \(H U-\mu G U=(d-\mu b)U N\). Put \(t_0=d-\mu b\). The equality \((-\mu,1)Z=t_0(-\lambda,1)\), multiplied by \(Z'\), gives a polynomial scalar inverse for \(t_0\) on the branch. Equation (1) yields
\[
(D_B-\mu I)P U=P U\,(t_0 N R).
\]
Iterating as in the eigenvalue calculation gives \((D_B-\mu I)^n P U=0\), since \((t_0 N R)^n=0\) identically. The iteration involves only small-variable factors and one large-matrix factor. Since \(D_B\) is semisimple, \(\ker(D_B-\mu I)^n=\ker(D_B-\mu I)\); a fixed linear combination therefore gives \((D_B-\mu I)P U=0\). Going back to (1) then gives \(t_0 P U N=0\). Multiply by the scalar inverse and \(P'\), and use a constant left inverse for \(U\) to derive \(N=0\). If any source generalized eigenspace is nonsemisimple, the branch is refuted this way.

Otherwise both pencils are semisimple. For a selected pair \(\lambda,\mu\), the preceding calculation gives \(P(E_\lambda)\subseteq E_\mu\) in the sense of the entrywise zero off-block equations. Conversely, take a fixed projection \(L\) to \(E_\mu\) along \(\operatorname{im}(D_B-\mu I)\). Then \(LD_B=\mu L\), and (1) and the branch equation give \(t_0 LP(D_A-\lambda I)=0\). Cancel \(t_0\) as above. This derives the other zero off-block of \(P\) in the decompositions by the selected eigenspaces and their invariant complements. Consequently the selected rectangular block of \(P\) and the transposed-corner block of \(P'\) satisfy both rectangular inverse identities, by projecting \(PP'=P'P=I\) and dropping the certified zero terms. If the selected multiplicities differ, zero-pad the inverse rectangle for its larger identity and invoke INV, deriving \(-1=0\).

If all selected multiplicities match, their sum equals \(n\) and accounts for the whole target spectrum. With one or two distinct source points there is a projective transformation sending exactly the selected lines to their distinct targets. The transformed regular first slice acts as a nonzero scalar on each source eigenspace, since every target line is represented by \((1,\mu)\). After row normalization the transformed second slice has eigenvalues \(\mu\) with the prescribed multiplicities. The two fixed lists are therefore equivalent over the algebraic closure, contrary to the hypothesis. Thus every branch is refuted.

## Recombine over the input field

Gate each branch proof by its product selector, deriving \(e=0\) over that branch's small extension. Coefficient descent gives all coordinate polynomials of that selector as zero lines over \(K\). The sum of the selectors over the finite set of branch choices is identically \(1\), since each anchor has an exact Lagrange partition of unity. The coordinate polynomials of all selectors therefore have \(1\) in their \(K\)-linear span. To see this, regard the sum identity in the algebraic closure and apply any \(K\)-linear functional taking \(1\) to \(1\) on the finite-dimensional span of their finitely many coefficient-field bases and \(1\). This proves the span assertion without a proof calculation over a global splitting field. A \(K\)-linear combination of the derived coordinate lines now refutes the literal input.

The degree in small entries remains polynomial. For example \(\deg\nu=O(n)\), the powers occurring in selector certificates have small degree \(O(n^2)\), and powers of the nilpotent-block expressions have small degree \(O(n^3)\). All large degrees stay bounded by an absolute constant, including in the gated inversion annotations. Every matrix product is entrywise a sum of polynomially many products. There are polynomially many branches and rule applications. Restriction of scalars multiplies the annotated matrix sides by at most \(n^3\) per branch, by at most \(n^3\) at the anchor step, and by \(O(\log(n+2))\) for the invertible slice choices. The number of scalar premise references for a side \(s\) is \(s^2\) per consequent, and even deriving a full reversed matrix costs only polynomially many such references. Pulling back the constant base changes by linear substitutions maintains the small degree and bounded large degree. The polynomial sparse bound includes each multiplication replay, each annotated matrix, and each premise reference. This is a written algebraic proof without a Lean verification claim.
