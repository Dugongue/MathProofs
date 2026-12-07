# Ramification profiles of tensor certificates

Fix a prime \(p\) and a finite field \(k\) of characteristic \(p\). Let \(O=W(k)\), the ring of integers of the unramified extension \(F/\mathbb Q_p\) with residue field \(k\). A finite extension \(K/F\) with residue field \(k\) is equipped with its normalized valuation \(v_K\), so \(v_K(K^\times)=\mathbb Z\) and \(e(K/F)=v_K(p)\). If \(\pi\) is a uniformizer, write \(\operatorname{ac}_\pi(a)=\overline{a\pi^{-v_K(a)}}\) for \(a\ne0\).

The geometric input is the following strict log resolution statement. For every integral finite-type \(O\)-scheme \(X\) and nowhere dense closed subset \(B\supseteq\operatorname{Sing}(X)\), there is a proper modification \(Y\to X\), an isomorphism away from \(B\), such that \(Y\) is regular and the reduced inverse image of \(B\) is a strict normal crossings divisor. It is the \(W(k)\) case of the announced strict log resolution theorem. The hypotheses in the exposition are that \(X\) is reduced, Noetherian, and quasi-excellent and that the points of \(B\) have F-finite residue fields. Here \(O\) is excellent as a complete DVR, finite type over it preserves excellence, and characteristic-\(p\) residue fields are finitely generated over the finite field \(k\). A finitely generated extension of a perfect field is F-finite in characteristic \(p\). [Resolutions, Section 2, Theorems A and C](https://www.math.ias.edu/~bhatt/resolutions/overview.pdf#page=17)

## 1. All ramification indices and simultaneous valuation profiles

Let \(U\) be a regular quasi-projective \(F\)-scheme of finite type, and let \(f_1,\ldots,f_s\in\Gamma(U,\mathcal O_U^\times)\). Under the geometric input above, there are finitely many integer matrices \(M_\lambda\), each with a nonnegative first row, such that
\[
 \left\{(e(K/F),v_K(f_1(P)),\ldots,v_K(f_s(P))) :
       K/F\ {\rm finite},\ \kappa_K=k,\ P\in U(K)\right\}
     = \bigcup_\lambda M_\lambda\,\mathbb Z_{>0}^{\,r_\lambda}.            \tag{1}
\]
Every first row has some positive entry. In particular the spectrum is a finite union of translates of finitely generated additive monoids in \(\mathbb Z^{1+s}\). The matrices are the orders of \(p,f_1,\ldots,f_s\) along the components of the resolved boundary, taken at the strata with a \(k\)-point.

**Compactification and resolution.** Regularity implies that the finitely many irreducible components of \(U\) are open and closed, so it is enough to treat one integral component. Choose a locally closed embedding into projective space over \(F\). In the product with \((\mathbb P^1_F)^s\), take the reduced closure of the graph of the \(f_j\). This is projective over \(F\), contains the graph over \(U\) as a dense open and carries all the projections to \(\mathbb P^1_F\). Take its reduced scheme-theoretic closure \(X\) inside the corresponding product of projective spaces over \(O\). This is integral and projective over \(O\) and carries those projections. The generic fiber is open in \(X\) because it is the locus \(p\ne0\), so \(U\) is open in \(X\). Thus \(B=X\setminus U\) is nowhere dense and contains the singular locus. Resolve \((X,B)\), and write \(D=(Y\setminus U)_{\rm red}\).

For a point \(y\in Y(k)\), let \(D_1,\ldots,D_r\) be the components of \(D\) through \(y\). Their local equations \(x_1,\ldots,x_r\) extend to a regular system of parameters \(x_1,\ldots,x_d\) of \(R=\mathcal O_{Y,y}\). Since \(R\) is factorial and \(p,f_1,\ldots,f_s\) have zeros and poles supported in \(D\), in \(\operatorname{Frac}R\) we can write
\[
 p=u_0\prod_{i=1}^r x_i^{m_i},\qquad
 f_j=u_j\prod_{i=1}^r x_i^{b_{ji}},\qquad
 u_j\in R^\times,\quad m_i\ge0,\quad b_{ji}\in\mathbb Z.                 \tag{2}
\]
Here \(y\) is in the special fiber, so some \(m_i>0\). The \(f_j\) extend as morphisms to \(\mathbb P^1_O\), so at each \(y\) a fixed row has all \(b_{ji}\ge0\), or all \(b_{ji}\le0\). Indeed the pullback of the affine coordinate is regular near \(y\) if its value is finite, and its reciprocal is regular near \(y\) if its value is infinite. The column indexed by \(D_i\) is \((m_i,b_{1i},\ldots,b_{si})^\mathsf{T}\). The finitely many incidence sets of global boundary components give finitely many matrices, and each component has a fixed order for each rational function.

**Forward implication.** Properness of \(Y/O\) extends \(P\in U(K)\) to an \(O\)-morphism \(\operatorname{Spec}\mathcal O_K\to Y\). Its closed point is a \(k\)-point \(y\). Each \(x_i\) with \(i\le r\) is nonzero at the generic point and reduces to zero, so \(a_i=v_K(x_i)\) is a positive integer. The \(u_j\) map to units. Equations (2) give precisely \(M_y a\).

**Converse and construction.** Apply the coefficient-ring form of Cohen's structure theorem to \(\widehat R\), using the given \(O\)-map and its induced isomorphism of residue fields. The continuous map \(O[[X_1,\ldots,X_d]]\to\widehat R,\ X_i\mapsto x_i\), is surjective since the \(x_i\) generate the maximal ideal and \(O\to k\) is surjective. Lifting \(u_0\) to a unit \(U_0\) gives
\[
 \widehat R
  \cong O[[X_1,\ldots,X_d]]/
       \left(p-U_0(X_1,\ldots,X_d)\prod_{i=1}^r X_i^{m_i}\right).        \tag{3}
\]
Indeed the displayed relation has the nonzero \(p\)-coefficient in the cotangent space of the power series ring, so the quotient is regular local of dimension \(d\). That quotient surjects onto the \(d\)-dimensional regular local domain \(\widehat R\), so the map is injective as well. [Cohen structure theorem and regular complete local rings](https://stacks.math.columbia.edu/tag/0323)

Given any positive integers \(a_1,\ldots,a_r\), put \(a_i=1\) for \(r<i\le d\) and \(e=\sum_{i=1}^r m_i a_i\). Substitute \(X_i=T^{a_i}\) and set
\[
 A=O[[T]]/\big(p-U_0(T^{a_1},\ldots,T^{a_d})T^e\big).
\]
The same cotangent-space argument makes \(A\) a complete regular local ring of dimension one. Its maximal ideal is \((T)\), its residue field is \(k\), and \(p\) is a unit times \(T^e\) with \(T\ne0\). The quotient \(A/pA\) has \(k\)-basis \(1,T,\ldots,T^{e-1}\). The \(p\)-adic and \(T\)-adic topologies agree, so successively lifting modulo powers of \(p\) expresses every element of \(A\) as an \(O\)-linear combination of these \(e\) elements. Thus \(A\) is a finite torsion-free \(O\)-algebra, a DVR with fraction field \(K\) totally ramified of degree \(e\). The composite \(R\to\widehat R\to A\) defines an arc centered at \(y\). Its generic point lies in \(U\), since the boundary equations \(x_1,\ldots,x_r\) map to nonzero elements, and its profile is \(M_y a\).

## 2. A specified tame field and prescribed leading residues

Let \(K/F\) be specified with residue field \(k\), uniformizer \(\pi\), and \(e=v_K(p)\). Fix a \(k\)-point \(y\), positive boundary contacts \(a_i\), and proposed angular components \(d_j\in k^\times\) for the \(f_j\). Assume some \(m_i\) at \(y\) is prime to \(p\). This condition holds for every profile with \(e\) prime to \(p\), since \(e=\sum m_i a_i\). There is a point \(P\in U(K)\) specializing to \(y\) with these contacts and angular components if and only if
\[
 \sum_i m_i a_i=e,\qquad
 \operatorname{ac}_\pi(p)=\overline{u_0}(y)\prod_i c_i^{m_i},\qquad
 d_j=\overline{u_j}(y)\prod_i c_i^{b_{ji}}\quad(1\le j\le s)             \tag{4}
\]
for some \(c_1,\ldots,c_r\in k^\times\). The values of the \(f_j\) have orders \(\sum_i b_{ji}a_i\).

For necessity, reduce (2) after dividing each factor by the appropriate power of \(\pi\), and take \(c_i=\overline{x_i/\pi^{a_i}}\). For sufficiency choose \(i_0\) with \(p\nmid m_{i_0}\). For \(i\ne i_0,\ i\le r\) put \(X_i=\widetilde c_i\pi^{a_i}\) for any unit lift \(\widetilde c_i\), put \(X_i=0\) for \(i>r\), and put \(X_{i_0}=z\pi^{a_{i_0}}\) with unknown \(z\) reducing to \(c_{i_0}\). After dividing the equality in (3) by \(\pi^e\), its right-hand side is a convergent power series in \(z\). Its reduction is \(\overline{u_0}(y)\prod_{i\ne i_0}c_i^{m_i}\,z^{m_{i_0}}\), because all substituted \(X_i\) are in the maximal ideal. The derivative there is nonzero at \(c_{i_0}\). By Hensel's lemma the \(p\)-equation has a solution with this residue, giving a continuous map \(\widehat R\to\mathcal O_K\) and the required arc. Formula (4) is independent of the choice of local parameters as a feasibility condition, since it is equivalent to existence of that arc.

The same argument allows any selected \(X_i\) with \(m_i=0\) to be set to zero. For every \(f_j\) whose exponents on those coordinates vanish, its order and angular component are preserved. Any regular function of the form (2) with a positive exponent on one of the newly zero coordinates becomes zero. The resulting generic point can lie on the horizontal boundary, so the valuations and angular components asserted in this variant concern the functions whose monomial expressions remain defined there.

## 3. Tensor restrictions, Smith data and multiplication budgets

Fix tensors \(S,T\) over \(F\) and over each factor choose bases. The variables for a restriction witness are the matrices \(A_1,\ldots,A_d\) of factor maps with the appropriate rectangular sizes. Form the coordinate polynomials of
\[
 E(A_1,\ldots,A_d)=(A_1\otimes\cdots\otimes A_d)S-T .
\]
For rank-\(r\) bilinear matrix multiplication certificates, take \(S=\sum_{j=1}^r e_j\otimes e_j\otimes e_j\) and let \(T\) be the ordinary multiplication tensor. The equation \(E=0\) says exactly that the columns of the three factor matrices give the \(r\) summands of the target. The same construction covers a tensor isomorphism by requiring nonzero determinants of the square factor maps.

For any fixed \(S,T\) and product cap, include in a finite list \(f\) every coefficient of \(E\) and every matrix entry or minor whose order is to be monitored. To include exact equations and zeros, partition the witness space by the zero/nonzero pattern of the list. Each piece is a reduced locally closed finite-type scheme over \(F\), and each nonzero monitor is a unit on that piece. Partition it further into finitely many regular quasi-projective pieces by taking the regular locus and repeating on the reduced complement. The regular locus is open over the characteristic-zero field \(F\), contains each generic point, and the complement has smaller dimension. These operations preserve field-valued points. The preceding results then apply to every nonempty piece. Zero monitors have order \(+\infty\) on their piece, and one only prescribes angular components on nonzero coordinates.

For a matrix \(A_i\) over \(K\), let \(\sigma_1\le\cdots\le\sigma_\rho\) be its finite Smith exponents over \(\mathcal O_K\), allowing negative exponents. Clearing all poles by scaling with a power of \(\pi\) admits Smith normal form over the DVR, and then subtracting that common power gives the exponents for the original matrix. Row and column operations by integral invertible matrices preserve the fractional ideal generated by the \(h\)-minors, by Cauchy–Binet in both directions. The diagonal form gives
\[
 \min_{I,J \colon |I|=|J|=h} v_K(\det (A_i)_{I,J})
   = \sigma_1+\cdots+\sigma_h\qquad(1\le h\le\rho).
\]
Orders of larger minors are \(+\infty\). Thus an exact Smith profile, coefficient pole caps, any collection of coefficientwise target-precision bounds and exact output equations can be imposed simultaneously. An inequality for a minimum over minors is expressed by finitely many cases specifying a minimizing minor and inequalities comparing it to the others. In each case the constraints become integer linear conditions on \(a\) in (1). This also applies to computations over all extensions with specified \(e\), and to minimizing \(e\) subject to feasible integral constraints. Given the model and its strata, the problem is a finite collection of integer linear feasibility or minimization problems. For a specified tame field, the residue equations (4) select precisely the admissible strata and angular data before the same integer linear calculations.

The certificate concerns fixed target tensors and exact or approximate arithmetic over local fields. The theorem's model can depend on the tensors, product cap, list of monitors and residue characteristic. The theorem gives no effective size bound for that model and does not determine rational or integral matrix multiplication ranks.

## 4. A normalized rank-one example

For \(p\) odd, the affine slice
\[
 A(x)=\begin{pmatrix}1&x\\x&p\end{pmatrix}
\]
has rank one exactly when \(x^2=p\). Its upper-left pivot is a unit, so the extended Smith exponents are \((0,v_K(p-x^2))\) whenever \(x\) is integral, with \(+\infty\) denoting exact rank one. For a field of ramification \(e\), exact rank one requires \(e\) even and
\[
 \operatorname{ac}_\pi(p)\in(k^\times)^2 .
\]
These conditions suffice by Hensel applied to \(z^2=p/\pi^e\), taking \(x=\pi^{e/2}z\). Over residue field \(\mathbb F_p\), choose a unit \(u\) with nonsquare residue. The fields \(\mathbb Q_p(\sqrt p)\) and \(\mathbb Q_p(\sqrt{up})\) both have ramification \(2\) and residue field \(\mathbb F_p\). The first realizes rank one. In the second, with uniformizer \(\sqrt{up}\), \(p/\pi^2=u^{-1}\) has nonsquare residue. Even a determinant order strictly greater than \(2\) would force \(v_K(x)=1\) and its normalized square to match that residue, so no such order occurs. This exhibits a fixed-field distinction that depends on a leading residue even when the ramification and residue field agree.

## 5. Simultaneously varying residue degree and ramification

For tensor and witness data defined over \(\mathbb Q_p\), one model gives a finite semilinear description of the joint tuples
\[
 \bigl([\kappa_K \colon \mathbb F_p], e(K/\mathbb Q_p),
                v_K(f_1(P)),\ldots,v_K(f_s(P))\bigr),
 \qquad K/\mathbb Q_p\ {\rm finite}.
\]
Indeed, make the compactification and the resolution over \(\mathbb Z_p\). For each stratum \(S_\lambda\) in the special fiber with matrix \(M_\lambda\), its contribution is
\[
 \{f\ge1:S_\lambda(\mathbb F_{p^f})\ne\varnothing\}
          \ \times\ M_\lambda\mathbb Z_{>0}^{\,r_\lambda}.
\]
This follows from the proof of (1) after the finite étale base change to \(W(\mathbb F_{p^f})\). That base change preserves regularity and local strict normal crossings equations, and the pullback of each regular divisor has disjoint irreducible components. At a given point one gets the same matrix of orders. A lift from the base-changed model produces a finite extension of \(\mathbb Q_p\) with precisely that residue degree and the specified ramification.

For any finite-type scheme \(S/\mathbb F_p\) the set of \(f\ge1\) with \(S(\mathbb F_{p^f})\ne\varnothing\) is ultimately periodic. To see this, take the reduced geometric irreducible components over \(\overline{\mathbb F}_p\) and remove their pairwise intersections. Their resulting dense opens are disjoint. Repeat on the closed locus of intersections, which has smaller dimension. This gives finitely many Frobenius orbits of geometrically irreducible locally closed pieces. A representative with orbit length \(d\) is defined over \(\mathbb F_{p^d}\). A point over \(\mathbb F_{p^f}\) in that orbit must lie in a piece fixed by the \(f\)-fold Frobenius, so \(d\mid f\). If \(f\) is a sufficiently large multiple of \(d\), that piece has a point over \(\mathbb F_{p^f}\) by Lang–Weil. A finite union of the resulting degree conditions is ultimately periodic. Products and finite unions of the displayed semilinear sets are semilinear. [Lang–Weil](https://doi.org/10.2307/2372655)

## Related results and verification

Gabber, Liu and Lorenzini compute the index from a regular proper model. Creutz and Viray compute the full degree set of the generic fiber from a model with strict normal crossings special fiber in Theorem 1.1. Their Lemma 2.3 already gives exact total ramification at a rational normal-crossing point by positive combinations of component multiplicities. Formula (1) keeps separate ramification and a fixed residue field and simultaneously records arbitrary rational-function orders, including horizontal poles and errors. Formula (4) adds a fixed-field lifting criterion with finite residue equations. The piecewise integral-linear behavior of rational-function orders on skeletons was developed by Gubler, Rabinoff and Werner. [Gabber–Liu–Lorenzini](https://arxiv.org/abs/1209.2828) · [Creutz–Viray](https://arxiv.org/abs/2306.01267) · [Gubler–Rabinoff–Werner](https://arxiv.org/abs/1404.7044)

Equations (1)–(4) and the tensor applications have a written proof conditional on the stated log resolution input. They have not been checked in Lean. The linked anonymous release announces the needed result under the name strictLogResolutionTheorem. Bhatt and Kollár report that its project compiled on their machine and flag the PDF exposition as model-generated. Direct archive requests in the independent source intake returned a Cloudflare HTTP 403, so the declaration and its transitive axioms were not confirmed from the archive. [Original release and verification scope](https://www.math.ias.edu/~bhatt/resolutions/index.html)
