# Extension degrees for fixed-slice tensor isomorphism

Fix a positive integer \(m\). Let \(X,Y\) be ordinary \(a\times b\times m\) tensors over a presented finite field \(k=\mathbb F_q\). There is a deterministic algorithm, polynomial in the dense input bit length for fixed \(m\), that returns a list of positive integers \(L\) such that
\[
 X\simeq_{\mathbb F_{q^e}}Y
 \quad\Longleftrightarrow\quad
 \text{some } \ell\in L \text{ divides } e
 \qquad(e\ge 1).
\]
The list is empty when the tensors are geometrically nonisomorphic. Each listed number is bounded by a polynomial in the input length. In particular the exact test at a binary-specified degree takes deterministic polynomial time in the input length and \(\log(e+1)\). This holds across characteristics for three slices, including rectangular tensors, dependent slices and singular matrix spaces. It therefore covers the cyclic slice-ratio case and the arbitrary fixed-slice problem.

The proof uses a small slice transporter, a polynomial that records the incidence of its components with linear subspaces, and a deterministic algorithm for the degrees of irreducible factors over the base field.

## 1. Project to the fixed slice group

Let \(G=\mathrm{GL}_a\times\mathrm{GL}_b\times\mathrm{GL}_m\) act by endpoint row and column changes and invertible slice mixing. Regard these operations as actions of the three factors, using an inverse or transpose in the column convention as needed. Let \(S_X\subseteq G\) be the reduced stabilizer of \(X\), and \(T^*\subseteq G\) the reduced transporter from \(X\) to \(Y\). Take images under projection to \(\mathrm{GL}_m\), and denote the resulting sets of geometric points by \(H\) and \(T\). Both are defined over \(k\) as reduced varieties. Indeed, a constructible subgroup of an algebraic group is closed. To see this, its closure is a subgroup, and constructibility gives an open dense subset of that closure contained in the subgroup. That subset and each of its translates in the closure meet, so every point of the closure is in the subgroup. Thus \(H\) is closed in \(\mathrm{GL}_m\), and when \(T^*\) is nonempty, \(T\) is a translate \(R_*H\), also closed in \(\mathrm{GL}_m\). It is stable under \(q\)-Frobenius because \(X\) and \(Y\) are defined over \(k\).

The kernel of projection \(S_X\to H\) is the invertible group of the finite-dimensional associative \(k\)-algebra
\[
 A_X=\{(P,Q): P X_i=X_i Q\ \text{for all }i\}.
\]
Indeed, at slice change \(I_m\), the invertible pairs solving these equations are precisely the stabilizers. This group \(A_X^\times\) is a nonempty open subset of the underlying linear space, so it is geometrically irreducible and connected. For \(k_e=\mathbb F_{q^e}\), any \(R\in T(k_e)\) has a geometric endpoint lift. Its geometric fiber is a coset homogeneous under \(A_X^\times\). Lang's theorem over \(k_e\) therefore gives a rational lift. In particular \(X\simeq_{k_e}Y\) if and only if \(T(k_e)\ne\varnothing\).

The reduced algebraic group \(H\) is smooth over the perfect field \(k\). Its geometric connected components are irreducible, all translates of its identity component \(H^\circ\). Each component of \(T\) is a coset under \(H^\circ\). A \(k_e\)-point of \(T\) lies on a component fixed by \(q^e\)-Frobenius. Conversely, a component fixed by that Frobenius has a point over \(k_e\) by Lang's theorem for \(H^\circ\). Explicitly, choosing a geometric point \(x\) of that component gives \(F_e(x)=x h\) with \(h\in H^\circ(\overline k)\). Surjectivity of the Lang map supplies \(g\) with \(gF_e(g)^{-1}=h\), and then \(xg\) is fixed. The same argument works in each nonempty rational fiber of the endpoint projection. Thus \(L\) can be taken as the set of lengths of the Frobenius cycles on the geometric components of \(T\). [Lang, Algebraic Groups over Finite Fields](https://doi.org/10.2307/2372673) · [Earlier description by full transporter components](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/GroupTensorFrontier/FiniteFieldDescent.md)

## 2. Cover the projection by polynomially many affine charts over \(k\)

We give the rank construction so all chart equations have coefficients in the original field, including when \(q\) is smaller than their degree. Let \(R\) be an \(m\times m\) variable matrix. Use the homogeneous linear system for a Hom pair \(h=(P,Q)\) from the \(R\)-mixed tuple \(X(R)\) to \(Y\), and also the reverse system. Such a Hom pair is an endpoint equivalence precisely when both maps are invertible. These are the morphisms of representations of the \(m\)-arrow Kronecker quiver, with arrows from a \(b\)-space to an \(a\)-space. Invertible slice mixing leaves the endpoint endomorphism algebra unchanged in the supplied coordinates. The argument below uses only \(R\) with \(\det R\ne0\).

Here is the rank test used for each of the coefficient matrices. If \(M\) is an \(A\times B\) polynomial matrix, put
\[
 G_M(t)=D_C(t)M^{\mathsf T}D_R(t)M,\qquad
 (D_C)_{jj}=t^j,\quad(D_R)_{ii}=t^{Ci},\quad
 C>B(B+1)/2.
\]
If \(e_j\) is the \(j\)-th characteristic coefficient with its alternating sign omitted, Cauchy–Binet gives
\[
 e_j(G_M(t))=\sum_{|I|=|J|=j}
  t^{C\sum I+\sum J}\det(M[I,J])^2.
\]
For any specialization of the parameters, this polynomial in \(t\) is nonzero exactly when \(\operatorname{rank} M\ge j\). If the rank is at least \(j\), choose the minimum-weight independent \(j\)-set of rows with weights equal to the row indices. It is unique by the greedy basis theorem on the rank-\(j\) truncation of the row matroid. For that row set, the minimum-weight column basis is unique by the same theorem. Separation by \(C\) shows that the corresponding minor is the sole nonzero term of lowest exponent. Its square is nonzero in every characteristic. Use \(e_0=1\), and take \(e_{j}=0\) beyond the matrix size.

On exact rank \(r\), work over the rational function field in \(t\) after any parameter specialization. The ranks and kernels of \(G_M(t)\) and \(M\) agree, since \(G_M(t)\) has rank at most \(r\) and \(e_r(G_M(t))\ne0\). The latter coefficient also shows that zero has algebraic multiplicity exactly \(B-r\), the kernel dimension. The matrix
\[
 K_r(t)=\sum_{j=0}^r (-1)^j e_{r-j}(G_M(t))G_M(t)^j
\]
therefore kills the nonzero primary spaces and acts on the common kernel by \(e_r(G_M(t))\). Each coefficient matrix \([t^u]K_r(t)\) has image in \(\ker M\), by polynomial comparison in \(M K_r(t)=0\). If the coefficient \([t^u]e_r(G_M(t))\) is nonzero, that coefficient matrix acts by a nonzero scalar on the whole kernel. Its columns then span \(\ker M\). This gives polynomially many kernel charts over the original field, by taking \(t\)-coefficients. No evaluation at elements of a larger field is needed. The degrees in \(t\) and the slice parameters are polynomial in the matrix dimensions and entry degrees. The coefficients can be computed by a division-free characteristic-polynomial algorithm in a polynomial ring on a fixed number of variables.

To identify the feasible charts, compute the algebras \(A_X,A_Y\) by linear algebra and their Jacobson radicals \(J_X,J_Y\) by deterministic finite-field radical computation. The semilinear equations in the latter algorithm reduce to linear algebra using inverse Frobenius in the presented field. The radicals commute with scalar extension to \(\overline k\), since their quotients are finite-field semisimple algebras and hence separable. If either the endomorphism dimensions or the quotient dimensions differ, \(T\) is empty. Otherwise, let \(r=a^2+b^2-\dim A_X\) be the common required rank of the forward and reverse Hom coefficient matrices, and put \(s=\dim A_X/J_X\). At any point of \(T\) the ranks must be \(r,r\).

On a pair of rank-\(r\) charts compute the polynomial matrix of the pairing
\[
 h\longmapsto \bigl(g\longmapsto [gh]\bigr),
 \qquad h\in\operatorname{Hom}(X(R),Y),\quad
 g\in\operatorname{Hom}(Y,X(R)),\quad [gh]\in A_X/J_X.
\]
Compose the kernel spanning columns pairwise and project the outputs to the quotient by a fixed linear map on the ambient endpoint matrices that restricts to the quotient map. Dependencies among the spanning columns leave the tested rank equal to that of the displayed map. Over \(\overline k\), if the two representations have multiplicities \(u_I,v_I\) for indecomposable classes \(I\), the semisimple quotient of the endomorphism algebra of the direct sum is \(\prod_I M_{u_I+v_I}(\overline k)\). The two Hom spaces surject onto its opposite corners. The induced pairing detects every nonzero class of the forward corner, by multiplication with a suitable elementary matrix of the reverse corner. Thus its rank is \(\sum_I u_Iv_I\). The two quotient dimensions are \(\sum_I u_I^2\) and \(\sum_I v_I^2\). With both equal to \(s\), rank \(s\) is equivalent to \(u_I=v_I\) for every \(I\), hence to an endpoint equivalence. This is an equality of integer dimensions, valid even in characteristic two.

Enforce exact rank of the composition matrix using the coefficients of \(e_{s+1}\) and a nonzero coefficient of \(e_s\). For each choice of three nonzero coefficients, one for each of the forward, reverse and composition matrices, take the chart consisting of the rank equations, the three nonvanishing tests and \(\det R\ne0\). The rank tests and the equations make each chart exactly the subset of \(T\) where the chosen coefficients are nonzero. Even the chosen composition coefficient, computed from a particular pair of kernel charts, is a polynomial on the full parameter space. In particular each chart is open in \(T\). Write its product of nonvanishing polynomials as \(D(R)\). For elimination, use a single new variable \(w\) and the equation \(wD(R)=1\), so the chart is a closed affine variety in \(m^2+1\) variables and its projection on \(R\) is an isomorphism onto the open chart. The total number and sizes of all chart equations are polynomial for fixed \(m\). [Previous geometric exact rank criterion](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/FiniteTensorOrbitsAndGraphFamilies/ExactFinite.md) · [Cohen–Ivanyos–Wales radical computation](https://doi.org/10.1016/S0022-4049(97)00010-8)

## 3. Encode each chart's components by a Chow form

For each nonempty chart compute its dimension \(d\). It is the dimension of \(H^\circ\), since each chart is open in some of the components of \(T\) and all components have the same dimension. When \(T\ne\varnothing\), its geometric components and those of \(H\) have the same degree \(\Delta\) after projective closure in \(\mathbb P^{m^2}\), using affine coordinates \((1,R)\). In fact, they are left translates of \(H^\circ\) by invertible matrices, and left multiplication extends to an invertible linear transformation of the projective coordinates. For any chart, its image in the \(R\)-coordinates meets each component it represents in a dense open set. Thus its projective closure is the union of the projective closures of exactly those components. Two different components have different projective closures, as each is closed in \(\mathrm{GL}_m\).

Use \(d+1\) generic hyperplanes, with coefficient blocks \(U_0,\ldots,U_d\) of size \(m^2+1\). Add the equations
\[
 U_{i0}+\sum_{j=1}^{m^2} U_{ij}R_j=0
 \qquad(0\le i\le d)
\]
to the affine chart equations. Eliminate \(R,w\). Over \(\overline k\), the resulting zero set in the \(U\)-space is the Zariski closure of the projection of the incidence variety. This statement follows from the affine elimination theorem and the fact that Gröbner bases over \(k\) remain Gröbner bases under extension.

For each geometric chart component \(C\), this closure equals the full hyperplane incidence image for its projective closure \(\overline C\). Indeed the incidence space over \(\overline C\), with coefficient vectors allowed to be zero, is a vector bundle since each equation in a coefficient block is a nonzero linear constraint on that block. The restriction over the chart part of \(C\) is dense. The image of the full incidence space is closed by projectivity. Its irreducible reduced equation is the Chow form of \(\overline C\), of degree \(\Delta\) in each of the \(d+1\) coefficient blocks, and it determines \(\overline C\). These facts follow from the projective Chow form theorem, with the degree read by fixing \(d\) generic hyperplanes and varying the last one through the resulting \(\Delta\) points. In particular distinct components contribute different irreducible factors. [Chow forms and incidence projection](https://arxiv.org/abs/math/0210009)

There is no need for an algorithm for primary decomposition. Compute generators of the elimination ideal and take their polynomial gcd over \(k\). Its irreducible factors over \(\overline k\) are exactly the geometric component Chow forms. In one direction each Chow form divides all the generators, since they vanish on its hypersurface. In the other, any common irreducible divisor gives a hypersurface in the union of the Chow hypersurfaces and hence equals one of them. We only use the distinct irreducible factors of the gcd, which can be accounted for by squarefree decomposition over the finite, hence perfect, coefficient field. Coefficient-wise Frobenius permutes those geometric factors just as it permutes the chart's geometric components. All of the geometric factors have the same total degree
\[
 D_0=(d+1)\Delta .
\]

All linear algebra, dimension and elimination steps take deterministic polynomial bit time for fixed \(m\). To justify the elimination complexity, the total number of variables is at most
\[
 m^2+1+(m^2+1)^2 .
\]
With a fixed variable count, the Gröbner-degree and ideal-membership degree bounds are polynomial in the input degree. The usual bounded Macaulay linear algebra computes the ideal's polynomials up to the Gröbner bound, using ideal-membership bounds on multiplier degrees. Row reduction ordered by the elimination term order then gives a Gröbner basis up to the bound, whose leading monomials include the minimal leading generators of the full ideal. The same procedure without hyperplane parameters gives emptiness and dimension of each chart. All coefficient arithmetic is in \(k\). Dense lengths, including those of the elimination gcds, are polynomial because the variable count is fixed. [Dubé degree bound](https://doi.org/10.1137/0219043) · [Kühnle–Mayr bounded linear-algebra construction](https://wwwmayr.in.tum.de/publikationen/1996/tum-i9606.oorp.pdf)

## 4. Read cycle lengths from total degrees

Use deterministic dense multivariate distinct-degree factorization over \(k\), in the sense of Gao, Kaltofen and Lauder. This computes the total degrees occurring among the irreducible factors over \(k\) without having to split a product of factors of the same degree. In our case a geometric Chow factor is normalized by making its first nonzero coefficient in a fixed monomial order equal to one. Frobenius acts on such normalized factors by applying the \(q\)-power to their coefficients. Each orbit gives one irreducible factor over \(k\), namely the product over that orbit. This is the finite-field Galois correspondence for polynomial factors, or follows directly because a factor over \(k\) must be a union of orbits after passing to \(\overline k\). Consequently each total degree found by distinct-degree factorization is \(D_0\) times a cycle length. [Gao–Kaltofen–Lauder, deterministic distinct-degree factorization](https://doi.org/10.1016/j.jsc.2004.05.004) · [Dense multivariate extension in Section 4](https://www.math.clemson.edu/~sgao/papers/GKL01.pdf)

To recover \(D_0\), repeat the chart and Chow construction with \(Y=X\). The resulting projection is \(H\). Its identity component is fixed by Frobenius, and at least one open chart meets it. The Chow polynomial of that chart thus has an irreducible factor over \(k\) of degree \(D_0\). Every other factor in every nonempty stabilizer chart has degree at least \(D_0\), being a product of positive numbers of geometric factors of equal degree. Hence \(D_0\) is the smallest factor degree that occurs across the stabilizer charts. The common dimension and degree calculation shows that this is the divisor to use for transporter chart degrees as well.

If there is no nonempty transporter chart, return the empty list. Otherwise divide each distinct total factor degree from a transporter chart by \(D_0\), and take the union of the integers obtained. Every chart is \(k\)-defined so represents a Frobenius-stable subset of the geometric components. Since the charts cover the transporter, all cycles are represented somewhere. This proves the claimed exact list. The factor degrees are polynomially bounded, and checking divisibility by them works directly on the binary integer \(e\), without constructing \(\mathbb F_{q^e}\). The algorithm also computes the minimum accepting degree, with infinity in the geometrically negative case.

## Verification scope

This is a written proof. The companion finite-field replay checks the rank chart coefficient construction and the component-cycle and degree mechanism on split versus nonsplit diagonal three-slice spaces. It checks exact identities over finite fields and does not implement the full elimination algorithm.
