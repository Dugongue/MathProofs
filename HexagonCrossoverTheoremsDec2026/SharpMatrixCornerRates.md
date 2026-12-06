# Sharp Matrix-Putinar degree at transverse eigenvalue corners

At a transverse simple eigenvalue corner, a tensor product of matrix constraints has an exact certificate degree exponent. The exponent is set by the size of the first omitted tensor product of constraints. For two constraints, ordinary Matrix-Putinar certificates require and suffice with degree of order \(\varepsilon^{-1/4}\). This holds for coupled affine pencils on a curved lens, with the pencil entries and target degree held fixed as the margin goes to zero.

Goel's Hexagon preprint proves a scalar lens lower bound in the margin and a matrix degree lower bound in the number of factors of a product spectrahedron. Here the number of factors stays fixed, the constraints can share all variables, and the exact degree order follows from matching upper and lower bounds in the margin. Huang's general matrix result gives polynomial dependence on condition parameters. [Goel, Theorems 1.2–1.3](https://hexagonmath.org/2612.00320v2) · [Huang](https://arxiv.org/abs/2406.13980)

## Statement

Let \(G_1,\ldots,G_k\) be real symmetric polynomial matrices in \(z\in\mathbb R^n\) of sizes \(m_i\), with \(k\ge 2\). Assume for each \(i\) that \(M_iI_{m_i}-G_i=H_i^{\mathsf T}H_i\) for a constant \(M_i>0\) and a rectangular polynomial matrix \(H_i\). For \(S\subseteq[k]\), write \(G_S=\bigotimes_{i\in S}G_i\) in increasing order. Put \(G_\varnothing=1\) and \(N=\prod_i m_i\).

Let \(\mathcal F\subsetneq 2^{[k]}\) be closed under subsets and contain every singleton. The certificate system consists of expressions \(\sum_{S\in\mathcal F,\nu}P_{S,\nu}^{\mathsf T}G_SP_{S,\nu}\), where \(P_{S,\nu}\) has \(\prod_{i\in S}m_i\) rows and \(N\) columns. Its degree is the largest \(\deg G_S+2\deg P_{S,\nu}\) among nonzero summands. The empty product includes matrix sums of squares. When \(\mathcal F\) contains only the empty set and the singletons, this is the ordinary Matrix-Putinar system. Let \(r\) be the minimum cardinality of an omitted set.

**Theorem.** The target \(G_{[k]}+\varepsilon I_N\) always has a certificate of degree \(O(\varepsilon^{-1/(2r)})\) for \(0<\varepsilon\le 1\). Suppose some omitted set \(L\) of cardinality \(r\) has a point \(p\) at which every \(G_i\) for \(i\in L\) is positive semidefinite with a one-dimensional kernel, and every \(G_i\) for \(i\notin L\) is positive definite. Let \(\lambda_i\) denote the local eigenvalue branch through zero for \(i\in L\), and suppose \((d\lambda_i(p))_{i\in L}\) is linearly independent. Then the least certificate degree is \(\Theta(\varepsilon^{-1/(2r)})\) as \(\varepsilon\downarrow0\), and the target at \(\varepsilon=0\) has no certificate. The proof of the lower bound uses only the corner hypotheses.

## Upper bound

Rescale each \(G_i\) by \(M_i\). Positive constant factors do not change certificate degrees, and the target margin is rescaled by the fixed factor \((\prod_i M_i)^{-1}\). It suffices to work with \(M_i=1\).

Fix an odd positive integer \(q\) and set \(\delta=q^{-2}\). Define
\[
p(t)=\frac{U_{q-1}(\sqrt{1-t})}{q},\qquad b(t)=tp(t)^2,\qquad a(t)=t-b(t),\qquad s(t)=b(t)/\delta,
\]
where \(U_j\) is the Chebyshev polynomial of the second kind. The even parity of \(U_{q-1}\) makes \(p\) a polynomial. The defining recurrence gives \(U_{q-1}(\cos\theta)=\sin(q\theta)/\sin\theta\) and its hyperbolic counterpart. For \(0\le t\le1\), the inequality \(|\sin(q\theta)|\le q|\sin\theta|\) gives \(a\ge0\). For \(t<0\), the inequality \(\sinh(qu)\ge q\sinh u\) gives \(p(t)\ge1\) and again \(a\ge0\). Thus \(a\) is nonnegative on \(( -\infty,1]\). Every real polynomial nonnegative on that half-line is a sum of squares plus \((1-t)\) times a sum of squares, with degree at most its own. To see this, factor it into real linear and irreducible quadratic factors. Roots in the interior have even multiplicity. A real root \(c\ge1\) gives a nonnegative factor \(c-t=(c-1)+(1-t)\). A monic irreducible quadratic is a sum of squares by completing its square. A positive leading scalar after these sign choices follows by evaluating at an interior nonroot. Products preserve membership and the degree bound by absorbing each even power of \(1-t\) into a square.

The Chebyshev polynomial \(T_q\) of the first kind also gives
\[
1-s(t)=T_q(\sqrt{1-t})^2=(1-t)R(t)^2
\]
for a polynomial \(R\). This follows by the trigonometric identities for \(U_{q-1}\) and \(T_q\) on \([0,1]\) and hence holds identically. Consequently \(1-s^2=(1-t)R^2(1+q^2tp^2)\), and \(1-a=(1-t)+b\).

Evaluate in factor \(i\) at \(G_i\). A scalar polynomial square becomes a matrix square, a term \(tf(t)^2\) becomes \(f(G_i)^{\mathsf T}G_if(G_i)\), and a term \((1-t)f(t)^2\) becomes \((H_if(G_i))^{\mathsf T}(H_if(G_i))\). For the mixed term in \(1-s^2\), use
\[
t(1-t)=t(1-t)^2+(1-t)t^2.
\]
Multiply this identity by \((qRp)^2\) before evaluation. The first term is a \(t\)-weighted square. The second becomes an ordinary matrix sum of squares using \(H_i\). Thus \(1-s(G_i)^2\) has a certificate with only \(G_i\) and ordinary squares. The same applies to \(1-a(G_i)\) directly and to \(b(G_i)\) by its defining expression. The matrices \(a(G_i)\) are ordinary matrix sums of squares. All these budgets are \(O(q)\) for the fixed matrices, including the degree of the fixed \(H_i\).

Embed each evaluated polynomial in its designated tensor factor and write \(a_i,b_i,s_i\) for the resulting \(N\times N\) matrices. Use a subset subscript for the product across a set of factors. All these matrices commute across distinct factors. Expand \(G_{[k]}=\sum_{S\subseteq[k]} b_Sa_{[k]\setminus S}\). For \(S\in\mathcal F\) the summand already has the desired certificate, by tensoring its factorwise certificates.

For \(S\notin\mathcal F\), partition \(S=J\sqcup K\) into two nonempty sets. Commutativity gives
\[
I_N+s_Js_K=\tfrac12(s_J+s_K)^2+\tfrac12(I_N-s_J^2)+\tfrac12(I_N-s_K^2).
\]
In any ordering of \(J\), the telescoping expression for \(I_N-s_J^2\) contains terms \((I_N-s_i^2)\prod_{j\text{ before }i}s_j^2\). They use at most a single generator. The same holds for \(K\). Scale by \(\delta^{|S|}\) and tensor with the Gram certificate for \(a_{[k]\setminus S}\). This certifies \((b_S+\delta^{|S|}I_N)a_{[k]\setminus S}\). Finally \(I_N-a_T\) for any \(T\) has a telescoping certificate with at most a single generator per term, using \(I_N-a_i\) and preceding ordinary Gram factors. The remaining budget is certified by
\[
\varepsilon I_N-\sum_{S\notin\mathcal F}\delta^{|S|}a_{[k]\setminus S}
=\bigl(\varepsilon-\sum_{S\notin\mathcal F}\delta^{|S|}\bigr)I_N
+\sum_{S\notin\mathcal F}\delta^{|S|}(I_N-a_{[k]\setminus S}).
\]
Choose an odd \(q\) with \(2^kq^{-2r}\le\varepsilon\) and \(q=O(\varepsilon^{-1/(2r)})\). All budgets above are \(O(q)\) because the number of factors is fixed. Tensor products of polynomial Gram terms have the required form since \((P^{\mathsf T}AP)\otimes(Q^{\mathsf T}BQ)=(P\otimes Q)^{\mathsf T}(A\otimes B)(P\otimes Q)\).

## Lower bound

Work on a real affine \(r\)-plane through \(p\) on which the eigenvalue derivatives remain independent. A simple zero eigenvalue admits a real-analytic unit eigenvector and an analytic orthogonal frame of its complement locally. One proof solves \(G_iv_i=\lambda_i v_i\) and \(v_i^{\mathsf T}v_i=1\) by the analytic implicit function theorem. The derivative in \((v_i,\lambda_i)\) is invertible because \(G_i\) is positive definite on the kernel complement. Extend the eigenvector using analytic Gram–Schmidt with fixed vectors. In the resulting frame the matrix is \(\operatorname{diag}(\lambda_i,B_i)\), where \(B_i(p)\) is positive definite. All positive definite blocks have analytic Gram factors near \(p\) by Cholesky factorization. Every analytic map used here extends holomorphically after shrinking the neighborhood.

Contract the certificate against the tensor product of the small-eigenvalue unit vectors for \(i\in L\) and any fixed unit vectors in the remaining factors. The left side becomes \(a(z)\prod_{i\in L}\lambda_i(z)+\varepsilon\), with \(a\) analytic and \(a(p)>0\). Take analytic coordinates \(g_i=\lambda_i\) for \(i\in L\) except one index, where \(g_i=a\lambda_i\). Their derivative is invertible on the chosen plane. Let \(\phi\) be the analytic inverse from a neighborhood of zero to the plane. Analytic block diagonalization and Cholesky turn the right side into a sum of squares weighted by \(\prod_{i\in S'}g_i\), with \(S'\subseteq S\cap L\) for each original generator \(G_S\). Absorb every positive analytic factor into its squares by an analytic square root. Since \(L\notin\mathcal F\) and \(\mathcal F\) is closed under subsets, all such \(S'\) are proper subsets of \(L\).

Substitute \(z=\phi(u_1^2,\ldots,u_r^2)\), with \(L\) relabeled as \([r]\), and incorporate each weight by multiplying the associated square-root tuple by \(\prod_{i\in S'}u_i\). On a fixed small real cube the identity is
\[
U(u)^2+\varepsilon=\sum_{S'}\|F_{S'}(u)\|^2,\qquad U(u)=u_1\cdots u_r.
\]
The tuple \(F_{S'}\) is odd in precisely the coordinates in \(S'\) and even in the others. Its length may depend on the certificate, but the number of possible \(S'\) is fixed. The tuples are made from polynomial certificate matrices of degree at most \(D\), fixed analytic matrices, and the fixed coordinate change.

Here is the degree control. In the chosen affine plane take a fixed closed real box with nonempty interior in the region where every \(G_i\) is positive definite and near \(p\). This is possible by taking all new coordinates small and positive. On that box the trace of the matrix identity bounds the sum of squared Frobenius norms of all the \(P_{S,\nu}\) uniformly for \(0<\varepsilon\le1\), since each \(G_S\) has a fixed positive eigenvalue lower bound. Regard all matrix entries together as a vector. Its Chebyshev expansion on the box has coefficient vector norms bounded by a fixed constant, by the coefficient integral. The recurrence bounds each basis product on a fixed bounded complex region by \(e^{O(D)}\), and the polynomial number of coefficients changes only that exponential's constant. Thus on a fixed complex polydisk in \(u\) the concatenated analytic tuples satisfy a uniform \(e^{O(D)}\) bound. Cauchy estimates and truncation to individual degrees \(J\) now give polynomial tuples \(A_{S'}\) with the same parity and
\[
\sup\|A_{S'}-F_{S'}\|\le\sqrt\varepsilon,\qquad J=O(D+1+\log(1/\varepsilon)),
\]
on a fixed smaller real cube \([-b,b]^r\). Indeed, at radius one fourth of the original polydisk the Taylor tail is bounded by \(Ce^{C'D}4^{-J}\). Take \(J\ge2\). Truncation preserves the coefficient of \(u_1^2\cdots u_r^2\) in the sum of squares. That coefficient is \(1\). Each \(A=A_{S'}\) satisfies \(\|A(u)\|\le |U(u)|+2e\), where \(e=\sqrt\varepsilon\).

The interior Bernstein inequality on an interval gives, on a fixed smaller concentric interval, a derivative bound \(O(J)\) times the sup norm on the original interval. By duality this holds for vector polynomials. Applying the bound successively on nested cubes gives each fixed Taylor coefficient of multi-index \(\alpha\) a bound of \(O(J^{|\alpha|})\) times the sup norm. If any \(\alpha_i=0\), setting that coordinate to zero leaves the coefficient unchanged and gives \(\|[u^\alpha]A\|=O(J^{|\alpha|}e)\).

For coefficients positive in every coordinate, let \(\Delta A\) be obtained by applying \(A\mapsto A-A|_{u_i=0}\) in every coordinate and set \(V=\Delta A/U\). For \(|u_i|\ge b/(16J)\) in all coordinates, inclusion–exclusion and the face bounds imply \(\|V\|=O(1+J^re)\). This bound extends to the whole cube with a fixed factor. In one coordinate, if a maximizer is in the omitted middle interval, compare to the closer endpoint. The interior Bernstein bound there is at most \(2J/b\) times the maximum over the full interval, so the loss is at most one eighth of that maximum. Iterate over coordinates. Therefore \(\|[u^\alpha]A\|=O(J^{|\alpha|-r}(1+J^re))\) when every \(\alpha_i>0\), by applying the coefficient bound to \(V\).

In the coefficient of \(u_1^2\cdots u_r^2\) of \(\sum_{S'}\|A_{S'}\|^2\), the sole possible pair of indices both strictly positive is \((\mathbf 1,\mathbf 1)\), which vanishes because \(S'\) is proper. The bounds for the other pairs give \(1\le C(J^re+J^{2r}e^2)\), with a fixed \(C\). This forces \(J\ge c\varepsilon^{-1/(2r)}\). The logarithmic term in the bound on \(J\) is asymptotically smaller, so \(D\ge c'\varepsilon^{-1/(2r)}\). A certificate at zero would add a constant square to give uniformly bounded degree at every positive margin, contradicting this lower bound.

## Affine pencils and the two-ball example

Take affine rectangular matrices \(A_i(z)\) and the affine pencils
\[
L_i=\begin{pmatrix}I&A_i\\ A_i^{\mathsf T}&I\end{pmatrix},\qquad
T_i=\begin{pmatrix}I&A_i\\0&I\end{pmatrix},\qquad
K_i=\operatorname{diag}(I,I-A_i^{\mathsf T}A_i).
\]
Then \(L_i=T_i^{\mathsf T}K_iT_i\). In particular \(I-K_i\) is a polynomial matrix Gram square. The inverses of \(T_i\) are polynomial of degree at most one. A certificate for \(\bigotimes_i K_i+\eta I\) pulls back under congruence by \(T=\bigotimes_i T_i\) to one for \(\bigotimes_i L_i+\eta T^{\mathsf T}T\), with the same allowed subsets and an additive constant in degree. Each summand transforms by multiplying its polynomial multiplier by \((\bigotimes_{i\in S}T_i)^{-1}\) on the left and \(T\) on the right. The identity
\[
3I-T_i^{\mathsf T}T_i=\operatorname{diag}(I,0)+[I,-A_i]^{\mathsf T}[I,-A_i]+2\operatorname{diag}(0,I-A_i^{\mathsf T}A_i)
\]
gives a bounded-degree certificate using only \(L_i\) and matrix Gram squares. Tensor telescoping gives a bounded-degree certificate for \(3^kI-T^{\mathsf T}T\) using only singleton pencils, since all the other factors in each summand are constant identities or polynomial Gram squares. Set \(\eta=3^{-k}\varepsilon\) and add the last certificate with weight \(\eta\). This proves the same upper bound for the affine pencils \(L_i\). The lower proof applies directly to these pencils at any corner described in the theorem.

For an explicit compact spectrahedron use \(k=2\), \(A_1(x,y)=(1-x,\ y)\), and \(A_2(x,y)=(x,\ 1-y)\). The feasible region is the intersection of the two unit disks centered at \((1,0)\) and \((0,1)\), with transverse boundary at the origin. Each \(L_i\) is \(3\times3\), and its eigenvalue branch through zero is \(1-\|A_i\|\), with gradient \((1,0)\) or \((0,1)\) there. The pencils do not commute, as is seen already at the origin from their respective nonzero off-diagonal entries in positions \((1,2)\) and \((1,3)\). The \(9\times9\) target \(L_1\otimes L_2+\varepsilon I\) has exact ordinary Matrix-Putinar degree order \(\varepsilon^{-1/4}\). With the two-factor product generator included, the degree is exactly two for every \(\varepsilon\ge0\), from the generator representation and the degree-two entries of \(L_1\otimes L_2\).

For any corner satisfying the theorem, the degree-\(D\) semidefinite relaxation tests the certificate for the target after a shift by \(\varepsilon I\). The true minimum eigenvalue is zero because the target is positive semidefinite on the feasible set and singular at \(p\). The infimum of feasible shifts is \(\Theta(D^{-2r})\) as \(D\to\infty\), by inverting the matching degree bounds. The ordinary Matrix-Putinar hierarchy on the explicit lens therefore has a sharp fourth-power error in the relaxation degree.
