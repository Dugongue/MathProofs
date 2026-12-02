# Polynomial sparse PC+INV for all regular pencils

**Theorem.** Over every field, geometrically nonisomorphic regular \(n\times n\) pencils have polynomial-size sparse PC+INV refutations in the literal \(n\times n\times2\) tensor equations and named inverse equations. All expanded lines, annotation matrices, and inversion premise references are counted. Either inverse direction at each mode is sufficient. The omitted products can be derived by one block-diagonal inversion. There is no restriction on the Jordan blocks or the characteristic.

The new step extracts the exact rank of a constant matrix from an equivalent nilpotent perturbation. It uses a generalized inverse and annihilates the perturbation by descending scalar powers. It avoids expanding powers of any polynomial matrix with large witness variables.

## A nilpotent rank extraction lemma

Work in an ordinary PC derivation with the line \(\epsilon^h=0\), where \(\epsilon\) is a polynomial in a fixed number of small variables. Let \(S=S_0+\epsilon S_1\) be a matrix in only those variables, with \(S_0\) constant of rank \(b\). Suppose the entries of \(SWS-S=0\) have been derived, with \(W\) of bounded degree in all other variables. Then one can derive \(USV=J_b\), where \(J_b=\operatorname{diag}(I_b,0)\) has the format of \(S\). The matrices \(U,V\) have certified inverses and use only the small variables.

In fact, apply known constant row and column bases to put \(S_0\) in rank normal form. Now write
\[
 S=\begin{pmatrix}M&\epsilon B\\ \epsilon C&\epsilon D\end{pmatrix},
 \qquad M=I_b+\epsilon A,\qquad M'=\sum_{i=0}^{h-1}(-\epsilon A)^i.
\]
The finite sum certifies both inverse identities for \(M,M'\) using \(\epsilon^h=0\). Multiply on the left by the product of \(\operatorname{diag}(M',I)\) and the unit lower block matrix with off-diagonal block \(-\epsilon C M'\). Multiply on the right by the unit upper block matrix with off-diagonal block \(-M'\epsilon B\). These matrices and their inverses yield the prepared equation
\[
 USV=\operatorname{diag}(I_b,K),\qquad
 K=\epsilon D-\epsilon^2 CM'B=\epsilon L .
\]
All identities follow by multiplying the displayed blocks and using \(MM'=M'M=I_b\). The formulas also apply when the pivot or residual has size zero.

Put \(W'=V^{-1} W U^{-1}\). From \(SWS=S\) and the prepared equation, the lower diagonal block gives \(K W'_{22} K=K\). The identity \(K=\epsilon L\) gives \(\epsilon^{h-1}K=0\). For \(i=h-2,\ldots,0\), multiply the lower-block equation by \(\epsilon^i\). Its product term is \(L W'_{22}(\epsilon^{i+1}K)\), already zero by entrywise multiplication of the preceding lines. This derives \(\epsilon^iK=0\), and finally \(K=0\). If \(h\), the matrix sides and all small-variable degrees are polynomially bounded, these derivations have polynomial sparse size. In each step the large factor \(W'\) is used once.

## Literal equations and primary selectors

Apply fixed pencil and row bases to put both leading slices at \(I\). A rational invertible direction exists over an infinite field. Over a finite field one of extension degree \(O(\log(n+2))\) suffices by the degree bound on the determinant. Write the transformed equations as \(PGQ=I\) and \(PHQ=D_B\), where \(G=aI+bD_A,\ H=cI+dD_A\) and \(Z=\left(\begin{smallmatrix}a&b\\c&d\end{smallmatrix}\right)\). The large right multiplier \(Q\) is the transpose of the corresponding tensor mode. The named inverse equations give \(PG=Q'\) and \(PH=D_BQ'\), by multiplying both cubic equations on the right by \(Q'\). Hence \(D_B PG=PH\) entrywise.

For any chosen eigenvalue \(\lambda\) of \(D_A\), put \(v=a+b\lambda,\ u=c+d\lambda\). Applying \(D_B PG=PH\) to a nonzero constant eigenvector \(w\) gives \(vD_BPw=uPw\). Iterate up to the degree \(m\) of the minimal polynomial \(f_B\) of \(D_B\) and apply its homogenized coefficients. This gives \(f_B^{\rm hom}(u,v)Pw=0\). Multiply by \(P'\), use \(P'P=I\), and apply a constant row taking \(w\) to \(1\), to derive \(f_B^{\rm hom}(u,v)=0\). Also \(Z'Z=I\) gives \(su+tv=1\) with coefficients linear in \(Z'\). Write \(f_B^{\rm hom}=u^m+vE\) and \((su+tv)^m=s^m u^m+vF_0\). Then \(\nu=F_0-s^mE\) satisfies \(v\nu=1\) by the two proved equations and telescoping the first power difference. Multiply the homogeneous minimal polynomial by \(\nu^m\) and use this inverse to derive \(f_B(\nu u)=0\). These scalar identities use only the eight small entries of \(Z,Z'\).

Select at most three distinct source roots \(\lambda_i\), all when there are at most three. For each possible target root \(\mu_i\) of \(f_B\) let \(h_i\) be its multiplicity in \(f_B\). The Chinese remainder selector \(L_{\mu_i}(T)\) has degree less than \(m\), is \(1\) modulo \((T-\mu_i)^{h_i}\), and is zero modulo \(f_B(T)/(T-\mu_i)^{h_i}\). It is defined over the field adjoining this one root. Evaluating at \(\nu_i u_i\) gives \(e_i^2=e_i\) and \(e_i\ell_i^{h_i}=0\), where \(\ell_i=u_i-\mu_i v_i\). Indeed the corresponding univariate products are multiples of \(f_B\), and \(v_i(\nu_i u_i-\mu_i)=\ell_i\) modulo \(v_i\nu_i=1\). The selector \(e=\prod_i e_i\) is idempotent by product telescoping. It annihilates all extra branch equations \(\ell_i^{h_i}=0\). Across all branches the selectors sum identically to \(1\), by the univariate Chinese remainder partition of unity. A branch uses no more than three newly adjoined target roots.

## Test a selected spectral correspondence on a branch

Suppose we have a chosen \(\lambda\), a scalar \(\mu\), and a proved line \(\ell^h=0\) for \(\ell=u-\mu v\). The scalar \(\mu\) need not be an eigenvalue of \(D_B\). Put \(t_0=d-\mu b\). The second coordinate of \((-\mu,1)Z Z'=(-\mu,1)\) yields \(t_0\eta+\ell\zeta=1\) with \(\eta,\zeta\) linear in \(Z'\), since \((-\mu,1)Z=t_0(-\lambda,1)+(\ell,0)\). Thus \(t_0^{-1}=\eta\sum_{i<h}(\ell\zeta)^i\) is a certified polynomial inverse.

Use the generalized \(\lambda\) and \(\mu\) spaces and invariant complements, obtained by constant kernels and images of \(n\)-th powers. On the \(\lambda\) space, \(D_A=\lambda I+N_A\) with \(N_A^n=0\). The restriction of \(G\) has certified inverse \(R=\nu\sum_{i<n}(-b\nu N_A)^i\). For the columns \(P_\lambda\) on this space,
\[
(D_B-\mu I)P_\lambda=P_\lambda(\ell I+t_0N_A)R .
\]
Iterate \(h+n\) times and use the commuting binomial expansion, \(N_A^n=0\), and \(\ell^h=0\). This kills the projection of \(P_\lambda\) onto the target complement where \(D_B-\mu I\) is invertible. If there is no target generalized space, the resulting zero columns and \(P'P=I\) already give a contradiction.

For the other off-block \(K_0\), from the source complement to the generalized \(\mu\) space, the prepared equation gives
\[
 N_B K_0 G_C=K_0(\ell I+t_0N_C).
\]
Here \(N_B=D_B-\mu I\) on the generalized space has \(N_B^n=0\), and \(N_C=D_A-\lambda I\) on the source complement is invertible. The right factor has certified inverse \(t_0^{-1}N_C^{-1}\sum_{i<h}(-\ell t_0^{-1}N_C^{-1})^i\). Multiplication gives \(K_0=N_B K_0 M_0\), with \(M_0\) in only the small variables. Iterating \(n\) times gives \(K_0=0\). Each step uses a polynomial small-variable product and one large-variable factor.

Thus the two opposite selected blocks \(P_0,P'_0\) have both rectangular inverse relations, by projecting the original inverse equations and eliminating the zero terms. If their sides differ, pad the rectangular identity on the larger side by zero columns and rows and invert. A reverse diagonal entry is \(-1\), refuting the branch.

Assume the generalized dimensions now agree. Put \(\epsilon=\nu\ell\) and \(T_0=t_0R\). We have \(\epsilon^h=0\), \(T_0^{-1}=t_0^{-1}G_\lambda\) for the restriction \(G_\lambda=vI+bN_A\), and
\[
(N_B-\epsilon I)P_0=P_0N_A T_0.
\]
For \(1\le j\le n\), obtain \(S P_0=P_0 U_A\) with \(S=(N_B-\epsilon I)^j\) and \(U_A=N_A^j T_0^j\). The factors on the source side commute. There is a constant matrix \(J\) with \(N_A^j J N_A^j=N_A^j\), by elementary rank normal form. Therefore \(U_A T_0^{-j}J U_A=U_A\). Conjugate this identity with the certified \(P_0,P'_0\) to obtain \(SWS=S\) for \(W=P_0 T_0^{-j}J P'_0\). The preceding rank extraction lemma produces \(USV=\operatorname{diag}(I_b,0)\) with \(b=\operatorname{rank}N_B^j\), and with certified inverses for \(U,V\).

If \(a=\operatorname{rank}N_A^j<b\), use a constant rectangular factorization of \(N_A^j\) of inner side \(a\) in \(USV=UP_0N_A^j T_0^j P'_0V\). Its top \(b\)-square block gives a rank-principle rectangle with product \(I_b\). If \(a>b\), instead express \(N_A^j=P'_0U^{-1}(USV)V^{-1}P_0 T_0^{-j}\), factor its middle rank-\(b\) constant matrix, and apply fixed rank-normalizing rows and columns for \(N_A^j\) to get a factorization of \(I_a\) through side \(b\). One padded inversion refutes either mismatch. This tests every Jordan rank, using just one mismatching power in a branch proof.

## Closing branches without removing nilpotents by trace

In a branch with \(s\le3\) anchors, the ideal generated by \(\ell_1,\ldots,\ell_s\) is nilpotent under the branch axioms, with exponent \(H_0=1+\sum_i(h_i-1)\le3n\). For any polynomial \(g=\sum_i c_i\ell_i\) in only the small variables with displayed coefficients \(c_i\), its \(H_0\)-th power expands as a sum of polynomial multiples of the branch axioms. The multinomial expansion here has a bounded number of summand types in the base expression and polynomially many terms. Repeated target roots refute immediately. In fact, if two distinct source lines have the same target \(\mu\), the row \((-\mu,1)Z\) takes values \(\ell_i,\ell_j\) on two independent constant vectors. Its two entries therefore lie in the nilpotent ideal. Multiplying by \(Z'\) makes the second coordinate \(1\) lie there, giving a contradiction by its \(H_0\)-th power.

If there are one or two source eigenvalues, all their generalized spaces were selected. Apply the preceding spectral test to one discrepancy if a selected generalized dimension or Jordan type differs. If no discrepancy exists, the chosen distinct target roots account for the entire target spectrum. A projective map carrying these one or two source lines to the specified targets exists over the algebraic closure. The normalized transformation on each corresponding Jordan block is a fractional linear function whose denominator is invertible there and whose derivative numerator is nonzero. The shifted nilpotent equals \(N_A\) times an invertible polynomial in \(N_A\), so the ranks of all its powers remain the same. The matching Jordan data then give an actual geometric isomorphism, contrary to the fixed negative instance. Thus a discrepancy exists in every branch.

If there are three anchors with distinct targets, their linear equations \(\ell_i=0\) cut out exactly the one-dimensional space of scalar multiples of a fixed invertible \(Z_0\). Indeed, the first two line pairs make such a map diagonal in the given source and target bases, and the third pair fixes a nonzero ratio. Elementary constant linear algebra gives an exact polynomial identity
\[
 Z=\gamma Z_0+\sum_{i=1}^3 C_i\ell_i
\]
with constant matrices \(C_i\) and \(\gamma\) linear in \(Z\). Examine the fixed projective map \(Z_0\) on the entire source spectrum, solely to choose one witness for this branch. At an eigenvalue \(\lambda\) sent to infinity, \(v=a+b\lambda\) is in the branch ideal by the displayed identity. The earlier eigenvector calculation gives a certified inverse \(\nu\) for \(v\), contradicting \(v^{H_0}=0\). If its image is finite, denote it by \(\mu\). Then \(\ell=u-\mu v\) is in the branch ideal, even if this \(\lambda\) was not selected as an anchor. Derive \(\ell^{H_0}=0\) and run the same spectral test. If this happens to be a missing target root, its generalized space is zero, already covered by the test. If no source root is sent to infinity and every resulting generalized Jordan type agrees, all target dimensions are accounted for, and \(Z_0\) gives an actual geometric isomorphism by the ranks-of-powers argument above. Hence at least one witness defeats the branch. Adjoining this one further source eigenvalue costs degree at most \(n\), and its finite target value is already in that extension.

## Sparse assembly over the original field

To gate a branch, multiply its ordinary PC lines by \(e\). Its added assumptions are already available multiplied by \(e\). For an inversion from \(AB=I\), use \(\widetilde A=I+e(A-I)\) and \(\widetilde B=I+e(B-I)\). Their product minus \(I\) equals
\[
e(AB-I)+(e^2-e)(A-I)(B-I).
\]
The premises are available by PC. The reversed product and the corresponding identity give \(e(BA-I)\). This yields an \(e=0\) derivation from each branch.

A finite coefficient extension \(E/K\) of degree \(d\) descends by expanding ordinary lines into their \(d\) coordinate polynomials. For an inversion, replace every annotated entry by its \(d\)-by-\(d\) regular multiplication matrix over \(K\). This respects products. Each premise of the larger inversion follows by a linear combination of the available coordinates, and the reversed entries recover the conclusion coordinates by applying the multiplication matrices to \(1\). This applies to inseparable extensions as well. Use one common field \(K\) adjoining the at most three source anchors and the invertible slice choices. Each branch field over \(K\) has degree at most \(n^4\). Descend the gated proof to derive every selector coordinate over \(K\). These coordinates span \(1\) over \(K\). Indeed, apply a \(K\)-linear functional taking \(1\) to \(1\) to the exact identity that the selectors sum to \(1\) in the algebraic closure. This uses only the finite span of the listed coefficient bases and \(1\). Derive \(1=0\) by the corresponding linear combination and descend once more to the input field.

There are at most \(n^3\) branches. All products, inverse sums and iterations use polynomially many matrix operations with small-variable degree \(O(n^3)\), in eight variables. Large-entry degree stays bounded by an absolute constant, including the nilpotent rank extraction and the gated inversion annotations. Each polynomial product in the displayed derivations can thus be replayed by monomial multiplications and balanced binary sums in polynomial sparse size. The base rectangular inversion matrices have side at most \(n\), the regular multiplication descent increases their sides only by polynomial factors, and a consequent at side \(s\) has at most \(s^2\) premise references. Constant basis changes and the final coordinate recombination preserve polynomial support. This proves the stated bound without assuming that a common splitting field has polynomial degree. The argument uses no circuit or extension variables.

The earlier characteristic-zero and large-characteristic argument recovered exact branch equations by dividing a trace by a generalized multiplicity. The rank extraction above works while the branch errors are nilpotent, including when that multiplicity vanishes in the field. This is a written algebraic proof. [Galesi–Grochow–Pitassi–She, literal encoding and INV](https://arxiv.org/html/2305.19320#S2.SS3)
