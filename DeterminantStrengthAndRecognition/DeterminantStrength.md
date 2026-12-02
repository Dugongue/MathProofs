# Determinant strength beyond three products

**Theorem 1.** Over every field, the homogeneous strength of \(\det_n\) is at least four for \(n\ge5\). In particular
\[
 4\ \le\ \operatorname{str}(\det_9)\ \le\ 9 .
\]
The upper bound is Laplace expansion. The Chen–Zhao numerical bound at size nine is \(7/3\), which gives integer lower bound three. The exact value at size nine remains open. [Chen–Zhao, Theorem 4.8 and Question 7.2](https://arxiv.org/html/2607.21015v1#S7.SS2)

**Theorem 2.** In any characteristic, if \(\det_n\) is a sum of products of positive-degree homogeneous factors and \(d_i\) is one chosen factor degree from each product, then for every prime \(p\mid n\),
\[
 \sum_i p^{v_p(d_i)}\ \ge\ p^{v_p(n)}.
\]
Thus at size nine a decomposition with \(r\) products, \(b\) of degree type \(3+6\), satisfies \(r+2b\ge9\). In particular the minimum length among decompositions without \(3+6\) products is **exactly nine**, including decompositions whose factors mix all columns.

## A local bound along the rank-\(n-2\) stratum

Work over an algebraic closure \(k\) of the input field. A decomposition over the original field would give one over \(k\). Suppose \(\det_n=\sum_{i=1}^3 a_i b_i\), padding with zero products if needed. Orient each actual product so \(a_i\) has degree at most \(\lfloor n/2\rfloor\). Let \(Z\) be the common zero locus of the six factors. It contains the origin and each of its components has codimension at most six. All derivatives of the determinant vanish on it by the product rule. The determinant's critical locus has rank at most \(n-2\), since its first derivatives are the signed cofactors. The stratum of matrices of rank at most \(n-3\) has codimension nine. Thus there is a point \(x_0\in Z\) of rank \(m=n-2\).

Near \(x_0\) choose a matrix chart with an invertible leading \(m\)-square block \(P\). The four entries of the Schur complement \(S\) are independent local coordinates normal to the rank-\(m\) stratum. In this chart
\[
 \det_n(X)=\det(P)\det_2(S),\qquad
 \{\operatorname{rank}X=m\}=\{S=0\}.
\]
The other coordinates, denoted \(u\), give a smooth chart along the stratum. Write \(R=k[[u-u(x_0)]]\) for the completed local ring of the stratum. On the free \(R\)-module \(R^6\), use the quadratic form \(Q(s,t)=\sum_{i=1}^3 s_i t_i\) and its nondegenerate polar pairing \(\beta\). Let \(g=(a_1,a_2,a_3,b_1,b_2,b_3)\), so \(Q(g)=\det_n\). Write \(g_0=g|_{S=0}\in R^6\), and let \(w_j\in R^6\), \(1\le j\le4\), be the four partial derivatives of \(g\) in the normal coordinates, evaluated at \(S=0\).

The \(4\times4\) matrix \((\beta(w_i,w_j))_{ij}\) is invertible over \(R\). Indeed, its reduction at \(x_0\) is the normal Hessian of the determinant there, because every coordinate of \(g(x_0)\) is zero. That Hessian is the nondegenerate polar matrix of \(\det(P(x_0))\det_2(S)\), also in characteristic two. Hence the span of the \(w_j\) is a nondegenerate rank-four direct summand with an orthogonal rank-two complement. Over a local ring the complement is free. The first derivatives of the determinant in the normal coordinates vanish identically at \(S=0\), so \(\beta(g_0,w_j)=0\) in \(R\). Thus \(g_0\) lies in that rank-two complement and \(Q(g_0)=0\).

The rank-two quadratic form on the complement is split over \(R\). Its reduction over \(k\) has a hyperbolic basis. Lift the first isotropic vector, choose a lift of the second with unit polar pairing, and adjust the first by a multiple of the second to make it isotropic. Hensel's lemma applies to this adjustment since the derivative at the residue solution is a unit. After normalizing the pairing to one, subtract from the second vector its quadratic value times the first. This gives a hyperbolic basis over \(R\). In its coordinates \(Q(g_0)=xy=0\), and \(R\) is a domain. Therefore \(g_0\) lies on one of the two hyperbolic coordinate lines. Its six coordinates generate a principal ideal in \(R\), because the basis is part of a basis of \(R^6\).

Completion preserves the dimension of the quotient local ring. Consequently the common zero locus of the factors on the rank-\(m\) stratum has a component through \(x_0\) of codimension at most one in that stratum. The codimension cannot be zero: a nonzero polynomial of degree at most \(m\) does not vanish identically on the rank-at-most-\(m\) variety. To see this, for each monomial of such a polynomial retain only the matrix entry variables in its support. There are at most \(m\) positions, so every matrix in that coordinate subspace has rank at most \(m\). The monomial coefficient is still detected on the subspace. Since \(\lfloor n/2\rfloor\le m\), any nonzero \(a_i\) rules out codimension zero. We have found an irreducible divisor \(D\) in the rank-\(m\) stratum on which all the \(a_i\) vanish.

## A low-degree divisor on the rank stratum

Parametrize rank-\(m\) matrices by \(X=UV\), where \(U\) is \(n\times m\) of full column rank and \(V\) is \(m\times n\) of full row rank. The fibers of this parametrization are copies of \(\mathrm{GL}_m\) with action \((U,V)\mapsto(Ug,g^{-1}V)\). It is Zariski locally trivial: on a chart with a specified nonzero maximal minor, choose a constant selector for its \(m\) independent columns, take these as \(U\), and solve for the corresponding \(V\) by that minor. Thus the preimage of \(D\) is irreducible of codimension one in the open space of full-rank pairs. Its closure in the affine space of all pairs has an irreducible polynomial equation \(h(U,V)\), since the polynomial ring is factorial.

The divisor \(D\) is conical. Scaling preserves the rank stratum and its common factor-zero locus, and the connected scaling group preserves each of the finitely many irreducible components. Hence \(h\) is homogeneous separately in \(U\) and \(V\). It divides every \(a_i(UV)\). For any nonzero \(a_i\), this pullback is nonzero by the degree observation above, and has bidegree \((\deg a_i,\deg a_i)\). In particular both degrees of \(h\) are at most \(\lfloor n/2\rfloor\).

The hypersurface of \(h\) is invariant under the fiber action. It follows by irreducibility that \(h\) transforms by a scalar character of \(\mathrm{GL}_m\). Such a character is a power of the determinant. For example, it is trivial on the elementary unipotent subgroups and on the diagonal torus it is a Laurent monomial invariant under permutations of the entries. Restricting to scalar matrices gives
\[
 \deg_U h-\deg_V h\in m\mathbb Z.
\]
Here \(\lfloor n/2\rfloor<m\) for \(n\ge5\), so that power is zero. Thus \(h\) and each polynomial quotient \(a_i(UV)/h\) are invariant.

The characteristic-free first fundamental theorem for the vector and covector action of \(\mathrm{GL}_m\) says that these invariants are polynomials in the contractions, which are the entries of \(UV\). In bidegree \((d,d)\) one may take a homogeneous polynomial of degree \(d\) in those entries, by keeping just that bidegree in any representing polynomial. [De Concini–Procesi](https://doi.org/10.1016/B978-0-12-428780-8.50016-7) · [Hashimoto, Theorem 1](https://arxiv.org/abs/math/0408429)

Write \(h(U,V)=h_0(UV)\) and \(a_i(UV)/h(U,V)=q_i(UV)\). Then \(a_i-h_0q_i\) vanishes on all rank-at-most-\(m\) matrices and has degree at most \(\lfloor n/2\rfloor\), so it vanishes identically. Consequently the nonconstant \(h_0\) divides every \(a_i\). This makes it divide \(\det_n\), which is irreducible of degree \(n\), while \(0<\deg h_0<n\). Irreducibility follows from the irreducible rank-\((n-1)\) parametrization and a nonzero cofactor at rank \(n-1\), which shows multiplicity one. This contradiction proves Theorem 1.

## A \(K\)-theoretic refinement of the degree bound

Let \(L\) be the tautological line pulled back from \(\mathbb P^{n-1}\) by the first column line of \(\mathrm{PGL}_n\). It also equals the tautological line of matrix entries, because first-column evaluation is a nonzero linear map on that line at every invertible matrix. Put \(z=1-[L]\) in the Grothendieck ring of vector bundles. The following computation works over any field:
\[
 K_0(\mathrm{PGL}_n)
 =\mathbb Z[z]/\bigl(z^n,\ \tbinom n j z^j\ (1\le j<n)\bigr).
\]
Start over \(\mathbb P^{n-1}\), where the projective bundle formula gives the relation \(z^n=0\). After choosing \(i\) independent columns normalized relative to their first line, the columns give \(i\) independent sections in \(E=L^\vee\otimes k^n\). The first such section is the inclusion of the first line. The next column is a vector of \(E\) outside the trivial subbundle \(F\) spanned by those sections. All spaces in this sequence are smooth. Homotopy invariance and localization for vector bundles identify the next \(K_0\) ring with the current ring modulo \(\lambda_{-1}((E/F)^\vee)\). In detail the pushforward from the removed subbundle multiplies by this Euler class, using the Koszul resolution of its embedding in the total bundle. Localization supplies the quotient.

For \(j=n-i\), the dual quotient has total exterior-power series \((1+[L]t)^n/(1+t)^i\), truncated in degrees above \(j\). Write \(1+[L]t=(1+t)-zt\) and expand. The term with index \(a\le j\) is \(\binom n a (-zt)^a(1+t)^{j-a}\), and terms with \(a>j\) cannot contribute to the truncation. Evaluation at \(t=-1\) leaves just the term \(\binom n j z^j\). This accounts for all the displayed relations as the construction ends at \(\mathrm{PGL}_n\). [Vector-bundle localization and homotopy invariance](https://www.maths.ed.ac.uk/~v1ranick/papers/weibelKbook.pdf)

The chosen factors of degrees \(d_i\) give a nowhere-zero section of the direct sum of the bundles \(L^{-d_i}\) on the determinant complement. Its Koszul complex is exact, so \(\prod_i(1-[L]^{d_i})=0\) in this ring. This is the same bundle used in the Chow group argument, with its full exterior Euler class. [Chen–Zhao, Section 4](https://arxiv.org/html/2607.21015v1#S4)

Reduce the ring modulo any prime \(p\mid n\). The first nonzero binomial coefficient \(\binom n j\bmod p\) for \(j>0\) occurs at \(j=p^{v_p(n)}\), by expanding \((1+t)^n\) using Frobenius. If this index equals \(n\), the \(z^n\) relation already supplies it. Thus the reduced ring is \(\mathbb F_p[z]/(z^{p^{v_p(n)}})\). In it the leading \(z\)-order of \(1-(1-z)^{d_i}\) is \(p^{v_p(d_i)}\), with nonzero leading coefficient. Their product cannot vanish unless the sum of the orders is at least \(p^{v_p(n)}\). At \(n=9\) the available degrees \(1,\ldots,8\) have order three for \(3,6\) and one otherwise. Laplace expansion has nine products of type \(1+8\), giving the exact length under the stated degree restriction.

These are written proofs. The accompanying exact replay checks the integer-series calculation behind the \(K\)-theory relations and the degree profiles at size nine.
