# Sparse power certificates for dense matrix conjugacy

Let \(A,B\) be \(n\times n\) matrices over a field \(K\), in their displayed coordinates. Use the raw ordinary Polynomial Calculus (PC) inputs
\[
 XA-BX=0,\qquad XY-I=0,\qquad YX-I=0.
\]
Proof size counts expanded nonzero monomial occurrences over all used lines. The linear-combination rule has two premises, and multiplication is by one original entry variable. No assumptions on support or coordinates of \(A,B\) are needed.

**Theorem.** Suppose a univariate polynomial \(f\) has unequal ranks at \(A,B\), and let \(k\) be the smaller rank. If the rank difference is nonzero in \(K\), and \(f\) has a scalar arithmetic circuit with \(s\) gates using \(t\) and constants, there is an original-coordinate refutation of degree at most three and size \(O((s+k+1)n^4\log(2n))\). Over every field, including when the rank difference is zero in \(K\), the system has a refutation of degree at most \(k+2\) and size \(O((s+1)n^4\log(2n)+n^{k+2}\log(2n))\) for \(k\le2\).

For distinct nilpotence indices of \(A-\lambda I\) and \(B-\lambda I\), with \(\lambda\in K\), the theorem gives a degree-two refutation of size \(O(n^4\log^2(2n))\). In characteristic zero it gives the same size bound and degree at most three whenever a shifted power has a strict rank gap and its smaller rank is bounded. Pairs with different single eigenvalues in characteristic zero have the earlier cubic-up-to-logarithm trace bound. These statements handle dense primary matrices at the quartic exponent in the indicated cases. The unrestricted case with equal nilpotence indices and large ranks at all discrepant powers remains open. [Published Question 7.3](https://arxiv.org/html/2305.19320#S7.SS3) · [Earlier general quintic bound](https://github.com/Dugongue/MathProofs/blob/375e8384793094a5ccdf39ac172edf0b0a964c09/SparseMatrixProofBounds/QuinticUpper.md) · [Earlier bounded-row-support result](https://github.com/Dugongue/MathProofs/blob/375e8384793094a5ccdf39ac172edf0b0a964c09/SparseMatrixProofBounds/CubicConjugacy.md)

## 1. Polynomial circuits for intertwining relations

For a scalar polynomial \(g\) put \(H_g=Xg(A)-g(B)X\). Each expanded entry has at most \(2n\) monomials because it uses entries from a single row and a single column of \(X\). For any \(u,v\in K[t]\),
\[
 H_{u+v}=H_u+H_v,\qquad
 H_{uv}=H_u\,v(A)+u(B)H_v.
\tag{1}
\]
The first identity is immediate. In the second, the two terms \(u(B)Xv(A)\) cancel. All matrices multiplying \(H_u,H_v\) are constant over \(K\). Thus each entry for one product gate is a combination of at most \(2n\) available lines of sparsity at most \(2n\). Use a balanced binary combination tree. At every level the total number of monomials in its lines is bounded by the sum of the leaf sizes, by subadditivity of support. The cost per output is \(O(n^2\log(2n))\), and after combination its actual size is again at most \(2n\). All \(n^2\) output entries cost \(O(n^4\log(2n))\). Sums are cheaper, \(H_t\) is an original input, and \(H_c=0\) for a constant \(c\). Induction through the circuit proves the bound for preparing \(H_f\), using degree one throughout.

A power \((t-\lambda)^d\) has \(O(\log(d+1))\) gates by binary powering. The exact same PC construction works after either swapping matrices or transposing both, as explained in the rank comparison below. At this stage the original polynomial symbols always remain the entries of \(X,Y\).

## 2. A bounded rectangular core in the original entries

Let \(D=f(A)\), \(E=f(B)\). First assume \(\operatorname{rank}D>k=\operatorname{rank}E\). Pick \(k+1\) distinct original column indices such that the corresponding columns of \(D\) are independent. Let \(S\) be the column selector consisting of the relevant \(k+1\) standard unit vectors, and write \(U=DS\). Factor \(E=C V\) over the field with \(C\) of size \(n\times k\), \(V\) of size \(k\times n\). Choose a \((k+1)\)-row selector \(R\) so that \(T=RU\) is invertible. Define
\[
 P=T^{-1}RYC,\qquad Q=VXS .
\]
The shapes are \((k+1)\times k\) and \(k\times(k+1)\). These are explicit linear forms in the original variables. An entry of \(Q\) uses at most \(n\) variables, since \(S\) selects an actual original column. An entry of \(P\) uses at most \((k+1)n\), since \(R\) selects actual original rows.

The selected columns of \(H_f\) are \(XU-CQ=0\), each of sparsity at most \(2n\). Derive \(T^{-1}RY(XU-CQ)=0\) by multiplying each selected intertwining entry by one original \(Y\) variable, then contracting as indicated. There are \(O_k(n)\) terms per output, each of sparsity \(O(n)\). Separately contract the relevant inputs in \(T^{-1}R(YX-I)U=0\) by constant coefficients. Subtract the two equations to obtain \(PQ-I_{k+1}=0\), in size \(O_k(n^2\log(2n))\) for all entries and degree at most two.

If \(\operatorname{rank}E>\operatorname{rank}D\), apply the same argument to the transposed relation \(X^{\mathsf T}B^{\mathsf T}-A^{\mathsf T}X^{\mathsf T}=0\). Its entries are the negatives of the transposed raw inputs. The inverse variables are \(Y^{\mathsf T}\), and the needed inverse \(Y^{\mathsf T}X^{\mathsf T}=I\) is the transpose of \(XY=I\). This changes neither line degree nor support.

## 3. Finish the rectangular contradiction

Write \(M=Q^{\mathsf T}\), \(N=P^{\mathsf T}\). Thus \(M\) has \(k+1\) rows and \(k\) columns and \(MN-I_{k+1}=0\) is available. For \(k=0\) this already gives one. For \(k=1,2\), use downward cofactor descent. Suppose all \((j+1)\)-minors of \(M\) vanish, with this hypothesis vacuous for \(j=k\). On any \(j+1\) rows and \(j\) columns form the row \(c\) of signed \(j\)-minors omitting one of the chosen rows, extended by zero to the other rows. Each entry of \(cM\) is zero identically from a repeated column or is a known \((j+1)\)-minor up to sign, by cofactor expansion. Hence the identity
\[
 (cM)N-c(MN-I_{k+1})=c
\tag{2}
\]
derives the vanishing of every entry of \(c\). Every \(j\)-minor can occur, since there is a spare row. Descend through \(j=0\), when the empty minor is one.

For the size accounting, a \(j\)-minor in the chosen low dimensions expands to \(O_k(n^j)\) monomials in the original variables. An inverse line has \(O_k(n^2)\) terms. To simulate multiplication of a known zero line \(F\) by a polynomial with \(a\) monomials of bounded degree, form the \(a\) monomial multiples of \(F\) by individual variable multiplications and add with a balanced tree. The cost is \(O(a|\operatorname{supp}F|\log(2a))\). In (2) the first term uses one linear entry multiplying a \((j+1)\)-minor. The second uses a \(j\)-minor multiplying an inverse line. The maximum of these costs across the finitely many minors and outputs is \(O_k(n^{k+2}\log(2n))\). All actual line degrees are at most \(k+2\). Adding preparation gives the claimed quartic-up-to-logarithms bound when \(k\le2\).

For the single-primary corollary in characteristic zero, a matrix with one geometric eigenvalue \(\lambda\) has \(\lambda=\operatorname{tr}(A)/n\) in the original field. If the eigenvalue agrees and the indices differ, take \(d\) equal to the smaller index and \(f(t)=(t-\lambda)^d\); the smaller rank is zero. If a rank gap of any shifted power has smaller rank at most two, use that power instead. All required exponents can be taken at most \(n\) because the shifts are nilpotent. Thus no polynomial degree factor beyond the logarithmic circuit size is needed even for long Jordan chains.

## 4. A trace proof with reverse equations only in \(k\) columns

Let \(D=f(A), E=f(B)\) and arrange \(\operatorname{rank}E=k<\operatorname{rank}D\) by transposition as above. Put \(H_f=XD-EX\) and \(G_f=DY-YE\). Choose a generalized inverse \(D^\dagger\) with \(DD^\dagger D=D\). Write \(P_A=DD^\dagger\), a projection onto \(\operatorname{im}D\). Let \(C\) consist of \(k\) independent original columns of \(E\), choose a left inverse \(V\) of \(C\), and put \(P_B=CV\). Both \(P_A,P_B\) are constant projectors. If \(k=0\), this argument gives the claimed size and in fact never needs reverse entries.

For each of the selected columns \(j\) of \(E\), prepare the \(j\)-th column of \(G_f\) using the identity
\[
 G_f=YH_fY+(I-YX)DY+YE(XY-I).
\tag{3}
\]
For one fixed output entry in this column, each of the three terms contains at most \(n^2\) monomial multiples of previously available entries. Entries of \(H_f\) and of the two raw inverse families have \(O(n)\) monomials. All multipliers have degree at most two, so each output costs \(O(n^3\log(2n))\) in degree three. The whole selected column costs \(O(n^4\log(2n))\). The result consists of linear entries of sparsity at most \(2n\). Contract that column by \(I-P_A\); since \((I-P_A)D=0\), it gives the column of \(-(I-P_A)YC\) corresponding to \(j\). The extra contractions cost \(O(n^3\log(2n))\) per selected column. Their entries have support at most \(n^2\).

Consider the quadratic polynomial
\[
 \mathcal T=\operatorname{tr}(P_A YX)-\operatorname{tr}(P_B XY).
\]
By cyclic invariance of trace and \((I-P_B)H_f D^\dagger=(I-P_B)X P_A\), it is identically
\[
 \mathcal T
 =\operatorname{tr}(YH_fD^\dagger)
 -\operatorname{tr}(YP_BH_fD^\dagger)
 -\operatorname{tr}((I-P_A)YCVX).
\tag{4}
\]
For the first trace, there are at most \(n^3\) single-variable multiples of \(H_f\) entries, of support \(O(n)\) each. The resulting sum costs \(O(n^4\log(2n))\). For the second trace, write \(P_B=\sum_{i=1}^k c_i v_i\) in its columns and rows. For each \(i\), prepare the row \(v_i H_f\) by constant contraction, and then the row \(v_i H_f D^\dagger\). The latter contraction combines \(n\) lines of support at most \(n^2\) for each of \(n\) entries, costing \(O(n^4\log(2n))\) for the row. Multiply its entries by the corresponding entries of \(Yc_i\) and sum. Each multiplier has support at most \(n\) and each given line has support at most \(n^2\), so this costs \(O(n^4\log(2n))\) per \(i\). For the third trace the known zero matrix is \((I-P_A)YC\); its entries have the same \(n^2\) support bound. The row entries of \(VX\) have support at most \(n\). The \(nk\) products and their sum again cost \(O(k n^4\log(2n))\).

Equation (4) therefore derives \(\mathcal T=0\). The original inverse equations independently derive \(\mathcal T-\operatorname{rank}D+\operatorname{rank}E=0\) by constant contractions of trace. The traces of projectors are their ranks as field elements. Their difference is nonzero by hypothesis. Subtraction and rescaling complete the refutation. All sums can use the same balanced accounting as (1), including the final sum across the \(k\) contributions, where \(\log(2k)\le\log(2n)\). This proves the first bound with no dependence on the ranks of the projectors beyond the factor \(k\) and no use of auxiliary variables.

This is a written proof. The companion replay verifies polynomial power gates, the trace assembly and the cofactor identities in the expanded calculation.
