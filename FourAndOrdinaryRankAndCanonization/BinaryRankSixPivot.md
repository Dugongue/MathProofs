# When generic rank six has no binary rank-six member

**Theorem.** Let \(\mathcal B\) be a binary linear space of alternating forms on a finite-dimensional vector space \(V\). If every binary member has rank at most four and the ordinary generic rank is at least six, there is a fixed six-dimensional subspace \(W\subseteq V^*\) such that \(\mathcal B\subseteq\bigwedge^2 W\). In particular the ordinary generic rank is exactly six. Consequently a quadratic presentation of four independent AND gates with arbitrary auxiliary variables and ordinary generic rank six must contain a binary linear combination of its polar forms of rank six.

## The Pfaffian identity over the binary field

View the alternating forms as elements of \(\bigwedge^2 V^*\). For \(j=2,3\), write \(\gamma_j(F)\in\bigwedge^{2j}V^*\) for the form whose coordinates are the principal \(2j\)-Pfaffians of \(F\). These are the divided powers: in a basis write \(F\) as a sum of its basis two-form terms and sum the wedges of all unordered \(j\)-subsets of those terms. The formula is independent of basis. For example, it holds over the integers after multiplying by \(j!\) and comparing with \(F^{\wedge j}\), so the polynomial identities descend to characteristic two. In particular \(\gamma_2(F)\) is the volume form of the covector support of a binary rank-four form. If the rank is lower, it is zero. These facts also follow by an alternating symplectic basis.

Choose a binary basis \(F_1,\dots,F_k\) of the space. The homogeneous cubic
\[
 \gamma_3\left(\sum_i t_i F_i\right)
\]
is nonzero as a polynomial, since a generic alternating form of rank at least six has a nonzero six-dimensional principal Pfaffian. It vanishes at every binary point. Its \(t_i^3\) coefficients vanish by testing the single directions. For \(i\ne j\), the coefficients of \(t_i^2t_j\) and \(t_it_j^2\) must coincide, since these are all the remaining terms on the pair and testing \(t_i=t_j=1\) gives zero. Every squarefree cubic coefficient vanishes, since the squarefree monomials are independent as functions on the binary cube and the two terms from each pair cancel on that cube. The coefficient of a squarefree cubic term for three distinct forms is their wedge product. It follows by multilinearity that
\[
 A\wedge B\wedge C=0\qquad(A,B,C\in\mathcal B).
\]
In expanding this last identity, repeated basis indices give zero because the wedge square of any two-form vanishes in characteristic two.

As the homogeneous cubic polynomial is nonzero, a pair \(A,B\) of basis members has nonzero equal repeated-index coefficients
\[
 \gamma_2(A)\wedge B=\gamma_2(B)\wedge A\ne0.
\]
Both forms have rank four. Let their covector supports be \(P,Q\), and put \(I=P\cap Q\). Choose complementary spaces to \(I\) in \(P,Q\). In the multigrading by these three spaces the left side of the displayed equality has degrees \((\dim I,4-\dim I,2)\), since the volume of \(P\) kills every term of \(B\) with a factor from \(I\). The degrees of the right side are \((\dim I,2,4-\dim I)\). Nonzero equality forces \(\dim I=2\), and \(W=P+Q\) has dimension six.

## The fixed covector support

Take a binary basis \(i,j\) of \(I\). The projections of \(A,B\) to the exterior squares of \(P/I,Q/I\) are nonzero by the preceding equality. Each of those quotients has dimension two. Choose bases \(u,v\) and \(s,t\) lifting bases of the two quotients, and adjust the lifts by elements of \(I\) to absorb all mixed terms in their respective forms. The remaining contribution in \(\bigwedge^2 I\) is nonzero in both forms, by rank four, and hence equals \(i\wedge j\) in each. This gives
\[
 A=i\wedge j+u\wedge v,\qquad B=i\wedge j+s\wedge t .
\]
Write \(E_1=i\wedge j\), \(E_2=u\wedge v\), \(E_3=s\wedge t\). Then \(A\wedge B=E_1\wedge E_2+E_1\wedge E_3+E_2\wedge E_3\). Wedging with this four-form maps \(W\) bijectively to \(\bigwedge^5W\): each of the six basis vectors maps to the basis five-form missing just its paired basis vector.

Choose a complement \(Z\) of \(W\) in \(V^*\) and decompose a form \(C\) in \(\mathcal B\) by its \(Z\)-degree zero, one, and two. The \(Z\)-degree-one component of \(A\wedge B\wedge C=0\) makes the \(Z\)-degree-one part of \(C\) zero by the wedge bijection just proved. The \(Z\)-degree-two component makes the \(Z\)-degree-two part of \(C\) zero, since multiplication by a fixed nonzero element of \(\bigwedge^4W\) is injective on \(\bigwedge^2Z\). Thus \(C\in\bigwedge^2W\). This proves the theorem.

## Consequence for projected AND graphs

Let \(A_0=\{(x,y,xy):x,y\in\mathbb F_2\}\). Consider any quadratic system whose solution image under a linear map is \(A_0^4\). Write its direction space as \(V=T\oplus H\) where \(H\) is the common polar radical. The equation vector at \(u+h\) has form \(q(u)+Lh\) for a fixed linear map \(L\). The visible projection of \(\ker L\) stabilizes \(A_0^4\) by translation. It is zero, because the four points of \(A_0\) are affinely independent and a nonzero difference identifies at most one unordered pair. Therefore each effective coordinate \(u\in T\) gives at most one visible point. In particular \(\dim T\ge 8\).

If the generic rank is six but no binary member has rank six, the theorem gives \(\operatorname{codim}H\le6\), contradicting \(\dim T\ge8\). The rank-six case therefore admits a binary specialization of full rank, with no assumption on compatibility dimension.
