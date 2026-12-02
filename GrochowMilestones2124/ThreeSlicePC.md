# Sparse PC+INV for regular three-slice tensors with finite determinant stabilizer

**Theorem.** Let \(F\) be a characteristic-zero field and \(A,B\) be square three-slice tensors of side \(n\) over \(F\). Put \(A(t)=\sum_i t_iA_i\), \(B(t)=\sum_i t_iB_i\), \(f_A=\det A(t)\), and \(f_B=\det B(t)\). Suppose \(f_A\ne0\) and the stabilizer of \([f_A]\) in \(\mathrm{PGL}_3(\overline F)\) is finite. If the tensors are nonisomorphic over \(\overline F\), the literal isomorphism equations with named inverse entries admit a polynomial-size expanded sparse PC refutation over \(F\) with both inverse directions, or a PC+INV refutation with either inverse direction per witness. The bound includes monomial occurrences, exponent bits, inversion matrices, and scalar premise references. Repeated determinant factors are allowed.

Finiteness of the stabilizer can equivalently be imposed on the support of the determinant hypersurface. The subgroup of the reduced-support stabilizer fixing each irreducible component has finite index and preserves their individual multiplicities. The theorem covers the characteristic-zero case of the first milestone for Open100 #23. The argument is a written proof. Its size bound counts field elements as coefficients. [Galesi, Grochow, Pitassi and She, polynomial inversion](https://arxiv.org/html/2305.19320#S2.SS3) · [Prior sparse two-slice theorem](https://github.com/Dugongue/MathProofs/blob/2d45e8fec4eb4eee8a88fef54e3548df311a0091/GrochowUniverseSecondRound/AllMatrixPencils.md) · [Prior three-slice extension-field theorem](https://github.com/Dugongue/MathProofs/blob/2d45e8fec4eb4eee8a88fef54e3548df311a0091/TensorExtensionAndGroupFactors/ThreeSlice.md)

## Literal equations and size

Write the witnesses as \(X,Y,Z\), with inverses \(X',Y',W\). The transported pencil equations used below are \(B(Zt)X=YA(t)\). For raw equations \(B_i=\sum_j C_{ij}P A_jQ^{\mathsf T}\), take \(Z=(C^{-1})^{\mathsf T}\), \(X=(Q^{-1})^{\mathsf T}\), and \(Y=P\). Take the linear combination of the raw equations with coefficients \(Zt\) and multiply by \(X\) on the right, using the named inverse equations. Each resulting scalar derivation has polynomially many terms and bounded degree. Applying INV once per witness makes both inverse directions available.

The small variables are the \(18\) original entries of \(Z,W\). Expanded polynomials of small-variable degree \(n^{O(1)}\) and bounded degree in the \(4n^2\) endpoint entries have polynomially many monomials. To multiply a known zero line by an expanded polynomial, use ordinary PC monomial multiplication and linear combination. This costs polynomial size whenever the individual products have these degree bounds. We also use Hermann's effective ideal membership bound for a fixed number of variables. Polynomially many generators and a target of degree \(n^{O(1)}\) allow multipliers of degree \(n^{O(1)}\) whenever membership holds, so these ideal membership identities yield polynomial-size ordinary PC derivations in the small variables. [Aschenbrenner, Theorem 3.4](https://www.ams.org/jams/2004-17-02/S0894-0347-04-00451-5/S0894-0347-04-00451-5.pdf)

## Exact determinant transport

Let \(N=\binom{n+2}{2}\). Choose \(N\) points \(t_1,\ldots,t_N\) of \(F^3\) with \(f_A(t_j)\ne0\) whose evaluations form a basis of the dual space of degree-\(n\) homogeneous ternary forms. These evaluations span because the \(F\)-points of the nonempty principal open \(f_A\ne0\) are Zariski dense over the infinite field \(F\). Write \(A_j=A(t_j)\), \(B_j=B(Zt_j)\), \(c_j=\det A_j\), and \(\delta_j=\det B_j\).

If \(f_B=0\), every \(B(t_j)\) has a nonzero constant kernel vector \(v_j\). Starting from the slice equations, take their linear combination with \(t=Wt_j\) and use \(ZW=I\) to obtain \(B(t_j)X=YA(Wt_j)\). Multiply by \(Y'\) on the left, by \(X'\) on the right, and apply to \(v_j\). It follows that \(A(Wt_j)X'v_j=0\). Multiply by \(\operatorname{adj} A(Wt_j)\), then by \(X\), and take a nonzero coordinate of \(v_j\) to derive \(\det A(Wt_j)=0\). The adjugate uses only the small variables and degree at most \(n\). All the other multiplications have bounded endpoint degree. The resulting \(N\) equations together with \(ZW=WZ=I\) have no common zero over \(\overline F\), since an invertible \(W\) cannot make the nonzero form \(f_A(Wt)\) vanish at all basis evaluations. The fixed-variable effective ideal membership bound gives the refutation. We henceforth take \(f_B\ne0\).

For each \(j,k\), set \(M=\operatorname{adj}(B_j)B_k\) and \(D=A_j^{-1}A_k\). Combine \(B_kX=YA_k\) and \(B_jX=YA_j\), multiplying by the small-variable adjugate and the constant \(A_j^{-1}\), to derive \(MX-\delta_jXD=0\). For \(1\le u\le n\) derive \(M^uX-\delta_j^uXD^u=0\) using
\[
 M^uX-\delta_j^uXD^u
 = M^{u-1}(MX-\delta_j XD)+\delta_j(M^{u-1}X-\delta_j^{u-1}XD^{u-1})D .
\]
The degrees of \(M^u,\delta_j^u\) are at most \(un\) in the small variables. Endpoint degree is one. Multiply on the right by \(X'\) and take traces. Subtract the appropriate linear combinations of the entries of \(XX'-I\) and \(X'X-I\), using the polynomial identity \(\operatorname{tr}(XD^uX')=\operatorname{tr}(D^uX'X)\), to derive
\[
              \operatorname{tr}(M^u)-\delta_j^u\operatorname{tr}(D^u)=0.
\]
This step has endpoint degree at most two throughout.

Write \(e_r(U)\) for the \(r\)-th elementary characteristic coefficient of \(U\), with \(e_0=1\). The Newton identities
\[
     r e_r(U)=\sum_{i=1}^r(-1)^{i-1} e_{r-i}(U)\operatorname{tr}(U^i)
\]
give \(e_r(M)-\delta_j^r e_r(D)=0\) inductively. After subtraction each product difference is a sum of a multiple of the corresponding trace difference and a multiple of the earlier characteristic coefficient difference. Division by \(r\) is valid in \(F\); all products have degree at most \(n^2\) in the small variables and endpoint degree zero. At \(r=n\), the polynomial identities \(\det M=\delta_j^{n-1}\delta_k\) and \(\det D=c_k/c_j\) identify the resulting small-variable polynomial with
\[
                      \delta_j^{n-1}(\delta_k-\delta_j c_k/c_j).
\]
No determinant of an endpoint witness is expanded.

Combining these equations at \(k\) and \(1\) gives \(\delta_j^{n-1}(c_1\delta_k-c_k\delta_1)=0\) for every \(j\). At an invertible \(Z\) the \(\delta_j\) cannot all vanish since \(f_B(Zt)\ne0\) and the evaluations form a basis. Thus \(1\) belongs to the ideal generated in the small variables by the \(\delta_j^{n-1}\) and the entries of \(ZW-I,WZ-I\). Multiply a bounded-degree ideal membership certificate for this unit by \(c_1\delta_k-c_k\delta_1\) and use the derived equations to cancel each summand. If \(n=1\) the generator \(\delta_j^0\) is \(1\). Evaluation-basis inversion yields the coefficients of \(f_B(Zt)-(\delta_1/c_1)f_A(t)\). This gives exact proportionality, including multiplicities.

## Finite projective branches

Let \(I\subset F[Z,W]\) be generated by the inverse-product entries and the coefficients of the proportionality equation. Its base change to \(\overline F\) is the scheme of linear lifts of projective transporters between \([f_A]\) and \([f_B]\). Indeed over any coefficient ring with \(ZW=WZ=I\), the coefficient vector of \(f_B(Zt)\) is unimodular since substitution by \(Z\) is invertible on the coefficient space. The proportionality equation therefore makes its scalar factor a unit. If there is a transporter over \(\overline F\), translation identifies the scheme with the preimage of the projective stabilizer under \(\mathrm{GL}_3\to\mathrm{PGL}_3\). Cartier's theorem makes the finite stabilizer smooth in characteristic zero. The preimage is consequently reduced and the affine variety is a disjoint union of branches
\[
              (Z,W)=(\gamma C_j,\gamma^{-1}C_j^{-1}),\qquad \gamma\ne0.
\]
If the variety is empty, fixed-variable ideal membership gives \(1\in I\). Otherwise its number \(s\) of components is polynomial by the affine Bézout bound in \(18\) variables since the generators have degree at most \(\max(2,n)\). [Cartier's theorem](https://stacks.math.columbia.edu/tag/047N)

The tensor \(Z\otimes W\) is constant on each branch and distinguishes branches since equality of two nonzero decomposable tensors makes the first factors proportional. Choose an \(F\)-linear functional \(h\) of these tensor entries taking distinct values \(\lambda_j\). The forbidden functionals are a finite union of proper linear conditions and \(F\) is infinite. Put \(m(T)=\prod_j(T-\lambda_j)\in F[T]\) by Galois invariance. Take \(C_j\) over its projective coordinate field \(E_j\) by setting a nonzero entry equal to one. Then \([E_j:F]\le s\) because the field is separable and its embeddings give distinct conjugate projective points. Put
\[
 e_j=\left.\frac{m(T)}{(T-\lambda_j)m'(\lambda_j)}\right|_{T=h(Z\otimes W)}
\]
in \(E_j[Z,W]\), doing the exact division by \(T-\lambda_j\) before evaluation. This polynomial of degree at most \(2(s-1)\) agrees with the indicator of branch \(j\). For constant linear forms \(\ell_j,r_j\) satisfying \(\ell_j(C_j)=r_j(C_j^{-1})=1\), we have
\[
 e_j^2-e_j,\qquad e_j(Z-\ell_j(Z)C_j),\qquad e_j(\ell_j(Z)r_j(W)-1)
             \quad\in I E_j[Z,W].
\]
These polynomials vanish on the variety over \(\overline F\), where the ideal is radical. Faithfully flat descent gives membership over \(E_j\). Effective ideal membership derives all these equations in polynomial expanded size.

## Refuting one branch

Work over \(E_j\) with the temporary equations \(Z=\alpha C_j,\ \alpha\beta=1\), where \(\alpha=\ell_j(Z)\) and \(\beta=r_j(W)\). The three-arrow Kronecker representations \(A(t)\) and \(B(C_jt)\) are nonisomorphic over \(\overline F\), since their isomorphism would yield a tensor isomorphism with slice witness \(C_j\). The endpoint witnesses would give opposite intertwiners \((\alpha X,Y)\) and \((\beta X',Y')\), with both compositions equal to the corresponding identity. The reverse arrow equations follow by multiplying the forward ones by their named inverses.

For any fixed two representations \(U,V\), the equations for \(\operatorname{Hom}(U,V)\) and \(\operatorname{Hom}(V,U)\) are linear in the candidate maps. Project each candidate onto the corresponding constant Hom space. Constant row combinations of the defining equations derive the difference between a candidate and its projection. The projected maps remain linear in endpoint entries with coefficients in the small variables. Their composition equations have endpoint degree at most two.

Embed the projected maps as off-diagonal blocks of \(\mathcal E=\operatorname{End}(U\oplus V)\). By Krull–Schmidt, the semisimple quotient of \(\mathcal E\) has a block \(M_{a+b}(D)\) for each indecomposable class occurring with multiplicities \(a,b\) in \(U,V\), for a division algebra \(D\) over \(E_j\). The two object idempotents are the corresponding diagonal block projectors. One class has \(a\ne b\) as \(U,V\) are nonisomorphic. The fixed linear quotient map sends the composition equations to \(LR=I_a,\ RL=I_b\) for matrices of dimensions \(a\times b,b\times a\) over \(D\). Applying the regular representation of \(D\) gives the same two equations over \(E_j\) with dimensions multiplied by \(\dim_{E_j}D\). The dimensions are polynomial since \(\dim_{E_j}\mathcal E\le8n^2\). Take the difference of traces and use \(\operatorname{tr}(LR)=\operatorname{tr}(RL)\) for rectangular matrices over a commutative ring. This yields \((a-b)\dim_{E_j}D=0\) in ordinary PC, and the scalar is nonzero in characteristic zero. Empty rectangular matrices are allowed when one multiplicity is zero.

To discharge the temporary equations, replace every branch line \(f=0\) by \(e_j f=0\). The multiplied temporary premises were derived above. Multiply the other premises, including the available two-sided inverse equations, by \(e_j\) in PC. Ordinary PC rules commute with multiplying by \(e_j\), which uses only the small variables and degree \(n^{O(1)}\). The multiplied branch contradiction derives \(e_j=0\) over \(E_j\).

## Descent

A PC proof over \(E_j\) from equations over \(F\) descends coefficientwise. Treat the initial two-sided inverse lines as already derived over \(F\) if INV was needed. Expand each later PC line in an \(F\)-basis of \(E_j\) containing \(1\) and simulate each linear combination using constant structure coefficients. This descends every coordinate of \(e_j=0\) with polynomial overhead and hence derives \(\operatorname{Tr}_{E_j/F}(e_j)=0\). The trace is the sum of the indicator polynomials for the conjugate branches since their formulas use \(m\) and \(h\) over \(F\). Run the argument for one branch in each Galois orbit and sum the traces. The resulting sum of all indicators is the constant polynomial \(1\) by Lagrange interpolation.

The construction uses only the original witness variables. The bound on algebraic proof size makes no claim of a deterministic bit-polynomial proof generation algorithm over arbitrary presented fields.

## Semisimple regular pairs

**Further theorem.** The same refutation bounds hold with no requirement on the determinant stabilizer when both regular matrix spaces have geometrically semisimple normalized slice actions. Here the normalized action for a regular space \(S(t)\) is the action on \(\overline F^n\) of the unital algebra generated by the matrices \(S(t_0)^{-1}S(u)\), where \(S(t_0)\) is invertible and \(u\) ranges over the slice space. This property is independent of the choice of \(t_0\). Indeed the normalization at another invertible \(S(t_1)\) left-multiplies the old generators by the inverse of \(S(t_0)^{-1}S(t_1)\). That inverse belongs to the old algebra by Cayley–Hamilton, so one inclusion follows. Reversing \(t_0,t_1\) gives equality. Mixing slice coordinates preserves the span used to define the algebra. If exactly one of the matrix spaces is regular, the singular-target proof above already yields the bounds with no semisimplicity requirement, after reversing the isomorphism if needed.

For each of the \(N\) choices \(t_j\), complete \(t_j\) to a constant slice basis \(t_j,u_1,u_2\). Set \(M_i=\operatorname{adj}(B_j)B(Zu_i)\) and \(D_i=A_j^{-1}A(u_i)\), with \(i=1,2\). Derive \(M_iX=\delta_jXD_i\) as before. For any word \(w\) in the two generators, the same telescoping gives
\[
 \operatorname{tr}(M_w)-\delta_j^{|w|}\operatorname{tr}(D_w)=0 .
\]
Indeed for a concatenation \(wi\) use \(M_w(M_iX-\delta_jXD_i)+\delta_j(M_wX-\delta_j^{|w|}XD_w)D_i\) to advance the intertwining identity. Then multiply by \(X'\) and take traces as before. Words of length at most \(4n^2\) give polynomial small-variable degree and endpoint degree at most two.

For each \(j\) choose a basis of the \(F\)-span of these discrepancy polynomials for words of length at most \(4n^2\). Its size is polynomial since the degree is polynomial in only the nine entries of \(Z\). A basis of words can also be found by extending the spans of the block diagonal polynomial matrices \(\operatorname{diag}(M_w,\delta_j^{|w|}D_w)\) one length at a time, taking products of the current basis matrices by the two generators and using linear algebra on their expanded coefficients. It suffices to derive the trace discrepancies for the resulting basis matrices.

The discrepancy polynomials and named slice inverse equations have no common zero over \(\overline F\) for geometrically nonisomorphic semisimple regular inputs. At a putative zero, choose \(j\) with \(\delta_j\ne0\) using the evaluation-basis argument. The two normalized pairs \(D_i\) and \(\delta_j^{-1}M_i\) then have equal traces of all words of length at most \(4n^2\). Words up to this length span their joint block diagonal algebra, because the dimension is at most \(4n^2\) and equality of two consecutive word filtrations implies stabilization. The two semisimple representations of this finite-dimensional algebra have equal characters. To see that their simple multiplicities agree, take traces of the central projectors of the semisimple quotient. Each trace is a multiplicity times the corresponding simple dimension, and the latter is nonzero in characteristic zero. Thus the normalized pairs are simultaneously similar. An intertwiner \(X\) for them gives \(Y=B_j X A_j^{-1}\) and satisfies \(B(Zt)X=YA(t)\) throughout the slice basis, yielding the prohibited tensor isomorphism. Fixed-variable ideal membership now gives a polynomial-size sparse refutation from the discrepancy polynomials and the named slice inverse equations.
