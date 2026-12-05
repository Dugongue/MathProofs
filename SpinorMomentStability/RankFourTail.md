# A dimension-independent stability test for rank-four spinor minimizers

Use the real spinor moment \(\mu_r\) of the December 4 monopole manuscript. Pair the first two and last two doublets. The real space then identifies isometrically with \(M_4(\mathbb R)\otimes\mathbb R^r\). For a unit spinor \(X\), write \(T_X\colon \mathbb R^r\to M_4(\mathbb R)\) for the associated coefficient operator, so that \(\rho_D=T_X^*T_X\). Define
\[
t_4(X)=\sum_{j>4}\lambda_j(\rho_D),
\]
where the eigenvalues are in decreasing order and an empty sum is zero. Let \(\mathcal Z_{r,4}\) be the unit spinors with \(\mu_r=0\) and \(\operatorname{rank}\rho_D\le4\). Its elements all have rank exactly four. [OpenAI’s algebraic moment calculation](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/Polynomial-monopole-degrees-and-infinitely-many-exotic-four-spheres-December-4-2026/build/D-purity.tex)

**Theorem.** There are absolute constants \(c,C>0\) such that for all \(r\ge4\) and all unit \(X\),
\[
c\bigl(\|\mu_r(X)\|+\sqrt{t_4(X)}\bigr)
   \ \le\ \operatorname{dist}(X,\mathcal Z_{r,4})\
   \le\ C\bigl(\|\mu_r(X)\|+\sqrt{t_4(X)}\bigr).
\]
In particular approximate marginal rank four and small moment jointly give a dimension-independent distance certificate for the rank-four zero family. This theorem uses only the finite-dimensional moment identity and the [rank-four matrix estimate](Proof.md). It is independent of the geometric construction of an exotic sphere.

To identify the family, restrict to the actual support of \(\rho_D\) and use an orthonormal basis there. Terms of the \(SO(r)\) moment involving any zero column vanish. The source identity on the restricted support of size \(s\le4\) says that \(8\|\mu_s\|^2=4\operatorname{tr}(\rho_D^2)-1+\frac14(3d_0+d_1+d_2+d_3)\), with all \(d_i\ge0\). Cauchy–Schwarz gives \(\operatorname{tr}(\rho_D^2)\ge1/s\). Thus a zero moment has \(s=4\) and is an exact rank-four frame in its support. Conversely, extending an exact rank-four frame by zero columns gives an element of \(\mathcal Z_{r,4}\).

For the upper estimate suppose first that \(t=t_4(X)\le1/2\). Choose a leading four-dimensional spectral subspace of \(\rho_D\) and write \(X=P+R\) for the resulting orthogonal split on the last factor. Its squared norms are \(1-t\) and \(t\). The three doublet-gauge moment components act as the identity on the last factor. Their cross terms between \(P\) and \(R\) vanish. The contribution of \(R\) to these finitely many components has norm at most \(C_0 t\) by a fixed operator-norm bound for the defining matrices. For the \(SO(r)\) gauge component, restriction to the orthogonal subalgebra \(\mathfrak{so}(4)\) of the retained coordinates exactly keeps the entries of the moment of \(P\). The prescribed generator normalization agrees on that subalgebra. Consequently
\[
\|\mu_4(P/\sqrt{1-t})\|\le
     \frac{\|\mu_r(X)\|+C_0t}{1-t}.
\]
The rank-four stability estimate gives distance at most \(C_1\|\mu_4(P/\sqrt{1-t})\|\) from a unit rank-four minimizer in those coordinates. The distance from \(X\) to \(P/\sqrt{1-t}\) has square \(2-2\sqrt{1-t}\le2t\). Adding the distances gives the upper bound. For \(t>1/2\), the distance is at most \(2\) since the target family contains a unit frame.

For the lower estimate, any comparison spinor in \(\mathcal Z_{r,4}\) has coefficient operator of rank four. The distance from \(T_X\) to the rank-at-most-four operators in Hilbert–Schmidt norm is \(\sqrt t\), by Eckart–Young. Also the quadratic moment is Lipschitz on the unit sphere with a Lipschitz constant independent of \(r\). For the doublet-gauge components use the same fixed operator-norm bound. For the \(SO(r)\) components, in the real model their arrays for the three orthonormal self-dual directions are constant multiples of the skew entries of \(T_X^*A_iT_X\), where \(A_i\) are fixed skew operators on the real four-doublet space. For two coefficient operators \(T_X,T_Y\),
\[
\|T_X^*A_iT_X-T_Y^*A_iT_Y\|_{\rm HS}
\le \|A_i\|_{\rm op}(\|T_X\|_{\rm HS}+\|T_Y\|_{\rm HS})\|T_X-T_Y\|_{\rm HS}.
\]
The number of these arrays is three, irrespective of \(r\). Thus \(\|\mu_r(X)\|\le C_2\|X-Y\|\) when \(Y\) is in the zero family. Combine this estimate with the singular-value lower bound and take the infimum over \(Y\).


## Exact distance from a fixed-size marginal

Let \(A=T_XT_X^*\), an operator on the fixed sixteen-dimensional space \(M_4(\mathbb R)\). For \(U,V\in O(4)\), let \(J_{U,V}:\mathbb R^4\to M_4(\mathbb R)\) be the isometry taking \(e_i\) to \(Ue_i(Ve_i)^\top\). Then
\[
\operatorname{dist}(X,\mathcal Z_{r,4})^2
 = 2-\max_{U,V\in O(4)}\operatorname{tr}\sqrt{J_{U,V}^* A J_{U,V}}.
\]
Thus the distance depends only on the fixed-size marginal \(A\). In the standard real matrix coordinates, for a rational unit tensor given by explicit entries, its exact squared distance is computable in deterministic polynomial bit time as a real algebraic number of uniformly bounded degree.

Every member of \(\mathcal Z_{r,4}\) has coefficient operator \(\tfrac12 J_{U,V}W^*\) for some isometry \(W\colon \mathbb R^4\to\mathbb R^r\). Indeed, in an orthonormal basis of the four-dimensional support the four coefficient matrices have Gram \(I_4/4\) and admit common left and right singular frames by the rank-four proof. They give an orthonormal basis of the full common diagonal space after scaling by two. The remaining orthogonal change of basis is absorbed into \(W\). Conversely such an operator has Gram equal to \(1/4\) times a rank-four projection, and gives zero moment by the rank-four equality conditions. At fixed \(U,V\), maximize the Frobenius inner product with \(T_X\) over \(W\). A singular value decomposition of \(T_X^*J_{U,V}\) shows the maximum is half its nuclear norm. In the case of zero singular values, complete the orthonormal frame arbitrarily since \(r\ge4\). The two unit norms give the displayed squared-distance formula.

The entries of \(A\) have polynomial bit length in the explicit input and can be computed in polynomial time. Encode admissible \(U,V\) by the two orthogonal matrix equations and the positive semidefinite square root \(B\) by symmetry, nonnegative principal minors, and \(B^2=J_{U,V}^*AJ_{U,V}\). These constraints have a fixed number of real variables, fixed degrees, and rational coefficients. The possible values of \(\operatorname{tr}B\) form a compact semialgebraic subset of the real line. Fixed-size real quantifier elimination yields a formula of constant size and degree bounds in time polynomial in the bit lengths of the coefficients, and univariate real root isolation selects its largest member. The square-root and optimization constraints involve no variable dimension. [Renegar's quantifier-elimination theorem](https://www.sciencedirect.com/science/article/pii/S0747717110800057)

As a normalization check, if \(T_X=u\otimes w^*\) has rank one and \(u,w\) are unit, the maximum reduces to \(\max_{U,V}\|J_{U,V}^*u\|_2=1\) by a singular value decomposition of \(u\). Its squared distance is one. Every rank-four zero moment has maximum two, by taking its own frames and using the Frobenius Cauchy–Schwarz inequality for the reverse bound.
