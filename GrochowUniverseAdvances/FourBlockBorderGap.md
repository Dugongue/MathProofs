# An unbounded gap between ordinary and border ranks for four-block forms

For every field \(K\) and integer \(m\geq 1\), the explicit four-block form below satisfies
\[
\operatorname{str}(T_m)=\operatorname{pr}(T_m)=4m,
\qquad
\underline{\operatorname{str}}(T_m)=\underline{\operatorname{pr}}(T_m)=3m.
\]
Strength counts products of positive-degree homogeneous polynomials. Partition rank restricts those products to complementary nonempty blocks. The two border ranks use Zariski closure over an algebraic closure of \(K\). Each block has dimension \(m(3N+2)\) with \(N=300m^2+10m\).

Baily–Danelon exhibit a four-block degeneration from partition rank three to partition rank four and extend nonclosedness by suspension. The construction below uses their degree-four Plücker deformation and proves an exactly growing gap at order four, in every characteristic. It also computes the ordinary and border strengths for the same tensors. [Baily–Danelon, §4.2](https://arxiv.org/html/2610.28792v1#S4.SS2)

## The form and the decompositions

In copy \(c\) of block \(i\) put scalars \(x_{ic},y_{ic}\), and an independent vector \(z_{ij,c}\in K^N\) for each \(j\ne i\). All coordinates for different copies are disjoint. For \(i<j\), let
\[
u_{ij,c}=x_{ic}y_{jc}-x_{jc}y_{ic},\qquad
p_{ij,c}=z_{ij,c}\cdot z_{ji,c}.
\]
For a list \(a\) of six entries indexed by pairs in \(\{1,2,3,4\}\), set
\[
P(a)=a_{12}a_{34}-a_{13}a_{24}+a_{14}a_{23}.
\]
The form \(T_m\) is the sum, over \(c\), of the coefficient of \(t\) in \(P(u_c+t p_c)\). The Plücker identity \(P(u_c)=0\) holds integrally. Each monomial of \(T_m\) uses all four blocks and exactly one of the \(x_{ic}\). Grouping by that variable gives a \(4m\)-slice decomposition. For \(t\ne0\), the form \(\sum_c t^{-1}P(u_c+t p_c)\) has a \(3m\)-term partition decomposition and specializes to \(T_m\). These arguments give \(\operatorname{pr}(T_m)\le4m\) and \(\underline{\operatorname{pr}}(T_m)\le3m\).

## Quadratic forms on a large linear subspace

Work over an algebraic closure \(k\) of \(K\) for the lower bounds. For a quadratic form \(q\) in any characteristic, its polar form is \(b_q(v,w)=q(v+w)-q(v)-q(w)\). Its rank drops by at most \(2c\) upon restriction to a subspace of codimension \(c\), by first deleting \(c\) rows and then \(c\) columns in a basis adapted to that subspace.

**Lemma.** Given a span of at most \(\ell\) homogeneous quadratics on a finite-dimensional \(k\)-space, there is a subspace of codimension at most \(\ell^2\) on which every nonzero combination in the restricted span has polar rank at least \(\ell\). Every basis of the restricted span is algebraically independent.

If a nonzero form in the current span has polar rank less than \(\ell\), restrict to its polar radical. In odd characteristic it vanishes there, because \(2q(v)=b_q(v,v)\). In characteristic two it is a square of a linear form there, because \(k\) is perfect, so impose that additional linear equation. Each elimination costs at most \(\ell\) dimensions and decreases the dimension of the span. This gives the first claim.

For a basis \(q_1,\dots,q_b\) of the resulting span on a space of dimension \(D\), the incidence \(([\lambda],v)\) with \(b_{\sum\lambda_iq_i}(v,-)=0\) has dimension at most \(b-1+D-\ell<D\), since \(b\leq\ell\). Thus the Jacobian has full row rank at a point and hence generically. To see independence in positive characteristic as well, take a polynomial relation of least positive total degree if one exists. Some partial derivative is nonzero as a polynomial. Otherwise the relation is a \(p\)-th power in characteristic \(p\), giving a smaller relation. A nonzero partial derivative cannot vanish after substitution, by minimality. Differentiating the original relation now contradicts full generic row rank. The empty basis needs no argument.

## Exact ordinary strength

Suppose a strength decomposition over \(k\) uses \(r<4m\) products. Let \(s\) have a linear factor, and let \(q=r-s\) be the number of quadratic products. Call the \(8m\) scalar coordinates collectively \(L\), and call the pairing coordinates collectively \(H\). Restrict \(L\) to the common kernel \(L_0\) of the low-coordinate parts of the \(s\) linear factors. This costs at most \(s\) dimensions. Restrict \(H\) to the kernel of their high-coordinate parts and to the common kernel of the mixed coefficient maps of the \(2q\) quadratic factors against \(L_0\). The cost on \(H\) is at most \(s+16mq\). The linear terms vanish and each remaining quadratic factor is a sum of a quadratic in \(L_0\) and a quadratic in the restricted \(H\).

Apply the lemma on \(H\) to the span of the \(6m\) pairing quadratics \(p_{ij,c}\) together with the \(2q\) high parts of the remaining factors, with \(\ell=6m+2q\). The total cost on \(H\) is bounded by
\[
s+16mq+\ell^2\le4m+64m^2+196m^2<N.
\]
A nonzero combination of the \(6m\) pairing quadratics initially has polar rank at least \(2N\), because its nonzero pairing blocks involve disjoint pairs of vector spaces. The restriction costs less than \(N\), so these quadratics remain linearly independent. Extend them to a basis of the surviving span. This entire basis is algebraically independent by the lemma, so the identity after both restrictions is a polynomial identity in formal high quadratic coordinates and the actual coordinates on \(L_0\). Indeed, expansion in the independent low variables reduces injectivity to the high-coordinate algebraic independence.

Write the \(2q\) quadratic factors as a vector \(E(z)+B(l)\), where \(E\) is linear in the formal high coordinates and \(B\) is quadratic on \(L_0\). The sum of products is the split quadratic form \(Q=\sum_{a=1}^q v_a v_{q+a}\) evaluated on this vector. The target contains no terms quadratic in the formal high coordinates, so \(Q(E(z))=0\) identically. The image of \(E\) is totally isotropic for the nondegenerate polar form of \(Q\), hence has dimension at most \(q\), also in characteristic two. Coefficients of the linear high terms in \(Q(E(z)+B(l))\) therefore span a space of dimension at most \(q\). The corresponding coefficient space on the target side is the span of the \(6m\) restricted quadratics \(u_{ij,c}|_{L_0}\), since the complementary pair and signs give a permutation of those coefficients.

We bound the kernel of restriction on these \(6m\) quadratics. A combination is specified by alternating \(4\times4\) matrices \(A_c\), with quadratic form \(\sum_c x_c^{\mathsf T}A_c y_c\) and polar rank \(2\sum_c\operatorname{rank}A_c\). If it vanishes on \(L_0\), that polar rank is at most \(2s\). Let \(W_0\) be the kernel of restriction on the combinations, and let \(\rho_c\) be the maximum rank in its projection to the \(c\)-th matrix. All these maxima occur simultaneously at some point of \(W_0\), since each maximum holds on a nonempty Zariski open set of the affine space \(W_0\). Thus \(\sum_c\rho_c\le s\). A space of alternating \(4\times4\) matrices of rank at most two has dimension at most three. It is contained in the zero locus of the Pfaffian \(P\), whose polar form is a nondegenerate split form on the six matrix coordinates. The rank-zero and rank-four bounds are respectively zero and six. Hence
\[
\dim W_0\le \sum_c \tfrac32\rho_c\le\tfrac32s .
\]
The target coefficient span has dimension at least \(6m-\tfrac32s\). We obtain
\[
r=s+q\ge6m-\tfrac12s\ge6m-\tfrac12r,
\]
so \(r\ge4m\). This contradicts the assumed decomposition and proves \(\operatorname{str}(T_m)=\operatorname{pr}(T_m)=4m\).

## An exact strength formula for separated quadratics

Let \(L,H\) be finite-dimensional spaces over an algebraically closed field. Let \(w_1,\ldots,w_t\) be quadratics on \(L\) and \(p_1,\ldots,p_t\) quadratics on \(H\). Put \(R=\min(t,\dim L)\) and \(D=R+2R\dim L+(t+2R)^2\). Suppose every combination of the \(p_i\) with nonzero coefficient vector has polar rank greater than \(2D\). Then
\[
\operatorname{str}\!\left(\sum_{i=1}^t p_i(h)w_i(l)\right)
=\min_{L_0\le L}\left(\operatorname{codim}_L L_0+
                   \dim\operatorname{span}\{w_i|_{L_0}:1\le i\le t\}\right).
\]
For the upper bound, express the restriction to \(L_0\times H\) in a basis of its restricted quadratic coefficients and lift that basis to \(L\). The remaining quartic is in the ideal generated by \(\operatorname{codim}L_0\) independent linear forms, and gives that many linear times cubic products. For the lower bound, a minimum decomposition has at most \(R\) terms by the original quadratic decomposition and the low-coordinate linear decomposition. If \(s\) terms have a linear factor and \(q\) are quadratic products, use the preceding restriction argument. Killing the linear and mixed parts costs at most \(s+2q\dim L\) dimensions on \(H\). The quadratic-span lemma costs at most \((t+2q)^2\) more. The \(p_i\) survive independently, so the split quadratic form argument gives \(q\ge\dim\operatorname{span}\{w_i|_{L_0}\}\) with \(\operatorname{codim}L_0\le s\). This proves the formula.

## Exact border strength

Use the common derivative-zero locus in the affine space of a homogeneous form. The zero set of all \(2r\) factors in a strength-\(r\) decomposition is contained in this locus, with codimension at most \(2r\) by the height theorem. This codimension inequality remains valid under specialization of forms. For the dimensions at issue, projectivize the derivative-zero cone and apply upper semicontinuity of fiber dimension to its closed incidence with the projective space of input points. Consequently it suffices to compute derivative-zero codimension \(6m\) for \(T_m\).

For one copy, first work on the open set where no unordered pair has both high endpoint vectors zero. The high derivatives force every \(u_{ij}\) to vanish. The two-by-four low matrix with rows \(x,y\) then has rank at most one. At rank one, the low stratum has dimension five. Write the two rows as multiples of a fixed nonzero vector \(v\). The low derivatives require \(A(p)v=0\), where \(A(p)\) is an alternating four-by-four matrix whose six entries are the signed complementary permutation of the six \(p\) values. Prescribing \(A(p)v=0\) gives three independent linear conditions on \(p\), as a change of coordinates can take \(v\) to the first basis vector. The six pairing maps on disjoint high coordinates have fibers of dimension \(6(2N-1)\) on this open set for every prescribed \(p\). Each dot-product fiber is a nonempty hypersurface of dimension \(2N-1\) and its open subset excluding the pair of zero vectors has that same dimension. The rank-one part of the derivative-zero locus therefore has dimension \(5+3+6(2N-1)\), giving codimension six in ambient dimension \(8+12N\). The low rank-zero locus has codimension at least eight. Outside the high open set there is a pair with both \(N\)-vectors zero, which has codimension \(2N>6\). This proves exact codimension six in one copy.

The derivative-zero locus of the sum is the product of the loci in all \(m\) copies, since their coordinates are disjoint. Its codimension is \(6m\), so \(\underline{\operatorname{str}}(T_m)\ge3m\). Together with \(\underline{\operatorname{str}}\le\underline{\operatorname{pr}}\le3m\), this proves both border formulas.

The rank proofs above are written algebraic arguments. Lean 4.33.0 checked the Plücker identity, the deformation identity over an arbitrary commutative ring, and the numerical assembly of the coefficient-span lower bound. [Lean source](RankIdentities.lean)
