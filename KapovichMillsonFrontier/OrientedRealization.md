# Positive realization at dense unitary characters of closed hyperbolic three-manifolds

Write \(\operatorname{Crit}(F)\) for the scheme cut out by all first derivatives of a polynomial \(F\), with the full Jacobian ideal. The character schemes below are the natural invariant-theoretic quotients of the full representation schemes. In particular they retain nilpotents.

## Exact unmarked critical germs

**Theorem 1.** Every finite product of pointed germs from the following list occurs, up to a smooth factor, at a character with dense \(\mathrm{SU}_2\) image in the natural \(\mathrm{SL}_2(\mathbb C)\) character scheme of a closed orientable hyperbolic three-manifold.

1. \(\operatorname{Crit}(sxy)\).
2. \(\operatorname{Crit}(s^2xy)\).
3. \(\operatorname{Crit}\bigl(s(x_1y_2-x_2y_1)\bigr)\).
4. \(\operatorname{Crit}(\det X)\) for a \(3\times3\) matrix of variables \(X\), namely the scheme of matrices of rank at most one.
5. \(\operatorname{Crit}\bigl(\kappa([T,Y],[T,Y])\bigr)\) for \(T,Y\in\mathfrak{sl}_2(\mathbb C)\), where \(\kappa(X,Y)=\operatorname{tr}(XY)\).

All the pointed critical germs are at their origins. The realizations are analytic isomorphisms of germs and hence give isomorphisms of completed local rings. The fourth germ is reduced and irreducible. The second has a nonreduced structure along the \(x\)- and \(y\)-axes in its reduced support.

### Torus-bundle calculation

For \(A\in\mathrm{SL}_2(\mathbb Z)\), let \(N_A\) be the mapping torus of the torus automorphism inducing \(A\) on the column span of the generators \(a,b\) of \(\mathbb Z^2\). Use time generator \(t\), with conjugation by \(t\) acting by \(A\). At a representation sending \(a,b\) to the identity and \(t\) to \(t_0=\operatorname{diag}(\lambda_0,\lambda_0^{-1})\) with distinct eigenvalues, choose the analytic eigenvalue branch \(\lambda\) near \(\lambda_0\). Conjugation puts \(t=\operatorname{diag}(\lambda,\lambda^{-1})\), with two additional smooth orbit coordinates. This is an analytic coordinate change using the distinct eigenlines. In these coordinates let \(X_1=\log \rho(a)\), \(X_2=\log\rho(b)\). The scheme of commuting pairs near two identities is identified by logarithms with \([X_1,X_2]=0\). Indeed matrices commute precisely when their exponentials commute in these formal or convergent coordinates, since logarithms are power series in the corresponding matrices. The logarithm of a product of commuting exponentials is the sum. These implications also hold in each analytic quotient by the relevant equations, which gives equality of ideals under the change of coordinates.

Write \(C=\operatorname{Ad}(t)\), whose eigenvalues on the upper root line, lower root line, and diagonal line of \(\mathfrak{sl}_2\) are \(\lambda^2,\lambda^{-2},1\). With \(L=(X_1,X_2)\) as the linear map from the column span of \(a,b\) into \(\mathfrak{sl}_2\), the relations are
\[
CL=LA,\qquad [X_1,X_2]=0 .
\tag{1}
\]
This equality describes the germ with its scheme structure. The change of conjugation frame removes precisely the two orbit coordinates, and there is no other local restriction on \(t\) than the choice of its neighborhood.

For the first example choose \(A\) with characteristic polynomial \(z^2-z+1\), and choose \(\lambda_0^2=\zeta\) for a primitive sixth root of unity \(\zeta\). In an eigenbasis \(v_+,v_-\) for eigenvalues \(\zeta,\zeta^{-1}\), the only possible terms of \(L\) are \(L(v_+)=xE_{12}\), \(L(v_-)=yE_{21}\). All unwanted entries vanish by equations with unit coefficients. The conditions on \(x,y\) are \(sx=sy=0\), where \(s=\lambda^2-\zeta\), since \(\lambda^{-2}-\zeta^{-1}\) is an associate of \(s\). Commutativity is equivalent to \(xy=0\) because an invertible change of basis on the two source generators scales their bracket by a unit. The resulting ideal \((sx,sy,xy)\) is the Jacobian ideal of \(sxy\).

For the second example choose
\[
A=\begin{pmatrix}-1&1\\0&-1\end{pmatrix},\qquad \lambda_0=i,\qquad s=\lambda^2+1.
\]
Now \(X_1=(C+I)X_2\) and \((C+I)^2X_2=0\). The diagonal component of \(X_2\) vanishes, so write \(X_2=xE_{12}+yE_{21}\). The second equation gives \(s^2x=s^2y=0\). The bracket equation is \((\lambda^2-\lambda^{-2})xy=0\), since the two coordinates of \(X_1\) are multiplied by \(1+\lambda^2,1+\lambda^{-2}\). The coefficient \(\lambda^2-\lambda^{-2}\) is a unit times \(s\) near \(\lambda=i\). We obtain \((s^2x,s^2y,sxy)\), exactly the Jacobian ideal of \(s^2xy\). On the open where \(x\) is a unit near the branch \(s=y=0\), the residual ideal is \((s^2,sy)\) and \(s\) is a nonzero nilpotent. The same applies with \(y\) a unit.

For the third example take \(A=-I\) and \(\lambda_0=i\). Both logs are off-diagonal. Writing their upper and lower coefficients as \(x_j,y_j\), (1) gives
\[
s x_j=s y_j=0\quad (j=1,2),\qquad x_1y_2-x_2y_1=0.
\]
These are the first derivatives of the claimed potential, up to units and reordering.

For the fourth example use the trivial representation of \(\pi_1(T^3)=\mathbb Z^3\). All three generators are near the identity. Taking logarithms makes the relations the three pairwise Lie brackets. The bracket map \(\bigwedge^2\mathfrak{sl}_2\to\mathfrak{sl}_2\) is an isomorphism. Writing the logs as columns of a \(3\times3\) matrix therefore identifies their pairwise bracket equations with the \(2\times2\) minors. These are the first derivatives of the determinant up to signs. The rank-one determinantal ideal is prime, for example by the standard presentation of the Segre embedding.

For the fifth example take
\[
A=\begin{pmatrix}1&1\\0&1\end{pmatrix}
\]
at the trivial representation and write \(T=\log\rho(t)\), \(Y=\log\rho(b)\). Instead of diagonalizing \(t\), let \(C=\exp(\operatorname{ad}T)\). The equations eliminate \(X_1=(C-I)Y\) and leave
\[
(C-I)^2Y=0,\qquad [(C-I)Y,Y]=0.
\]
The scalar power series \(h(z)=(e^z-1)/z\) has constant term one, so the first equation is equivalent to \((\operatorname{ad}T)^2Y=0\). Modulo this ideal, \((C-I)Y=[T,Y]\). The residual equations are \([T,[T,Y]]=0\) and \([Y,[T,Y]]=0\). Invariance of the trace pairing identifies these with the two gradient components of \(\kappa([T,Y],[T,Y])\), up to signs and a factor of two. All operations are analytic near the origin and work on the full ideals.

### Dense unitary framing and hyperbolicity

Take the oriented connected sum of the chosen torus-bundle factors and two copies of \(L(3,1)\). The fundamental group is the free product. The representation scheme of a free product is exactly the product of the representation schemes of the factors. Choose representations of the two lens-space groups by elements \(P,Q\) of \(\mathrm{SU}_2\) of order three. Regard them as unit quaternions with real part \(-1/2\) and imaginary parts of length \(\sqrt3/2\). Choose their axes to have scalar product \(1/2\). Then \(\operatorname{tr}(PQ)=-1/4\). Consequently \(PQ\) has infinite order because a rational trace of a finite-order matrix is an algebraic integer. A proper infinite closed subgroup of \(\mathrm{SU}_2\) has identity component a circle and lies in its normalizer. Every element of odd order in that normalizer belongs to the circle. The two noncommuting order-three elements therefore generate a dense subgroup of \(\mathrm{SU}_2\). All the designated torus-bundle representations are also unitary, so the full free-product representation has dense compact image.

Each lens-space representation scheme is smooth near the chosen matrix. Indeed locally \(P-I\) is invertible, and \(P^3=I\) is equivalent to \(P^2+P+I=0\), which by Cayley–Hamilton is \(\operatorname{tr}P=-1\). This is the smooth conjugacy class of a regular semisimple matrix. The same holds for \(Q\). The pair of conjugacy classes has dimension four, and its simultaneous conjugation action is free after dividing out the center near \((P,Q)\). The pair is irreducible, with a closed orbit. The quotient map is a principal \(\mathrm{PGL}_2\)-bundle in the étale topology on this irreducible locus. Equivalently one can diagonalize \(P\), then use the remaining diagonal conjugation ratio to pin one nonzero off-diagonal entry of \(Q\). In these coordinates the pair has one invariant smooth parameter. Consequently the natural character germ of the whole free product is exactly the product of the representation germs of the torus factors with this one smooth parameter, using the unique local frame from the pair. This works with nilpotents because the frame is an analytic local section with an analytic inverse.

Use the closed orientable case of the perfect-kernel hyperbolic replacement theorem. Its epimorphism induces an open-and-closed embedding of full characteristic-zero representation schemes, equivariant under conjugation. The open-and-closed factor remains such after taking invariants. The original character germ transfers with every scheme multiplicity, and surjectivity preserves the compact-dense representation image. This proves Theorem 1. [Hyperbolic representation-scheme transfer](https://github.com/Dugongue/MathProofs/blob/main/KapovichMillsonQuestion82/KapovichMillsonQuestion82.md)

## Unbounded transverse orders in natural character schemes

**Theorem 2.** Let \(m_1,\dots,m_b\) be positive integers such that each odd value appears an even number of times. There are a closed orientable hyperbolic three-manifold, a character with dense \(\mathrm{SU}_2\) image, and a smooth analytic curve \(C\) in the natural \(\mathrm{SL}_2(\mathbb C)\) character scheme \(Z\) through that point. For \(s\) a parameter of \(C\) there, the completed restriction of the cotangent sheaf has the exact structure
\[
\left.\Omega_Z\right|_C^\wedge
\ \simeq\
\mathbb C[[s]]^{\,4}
 \oplus
\bigoplus_{j=1}^{b}
\left(\mathbb C[[s]]/(s^{m_j})\right)^{\oplus2}.
\tag{2}
\]
The curve also contains a real analytic arc of characters of dense \(\mathrm{SU}_2\) representations. In the local eigenframe of a specified element the two triangular root subgerms, after removal of three smooth factors, have exact completed local rings
\[
\mathbb C[[s,u_1,\ldots,u_b]]/(s^{m_j}u_j\mid 1\le j\le b).
\tag{3}
\]
In particular the detectable transverse torsion order along the curve is unbounded even at dense unitary points with zero cusps. The rings in (3) describe subgerms of the natural character scheme. Formula (2) concerns the cotangent sheaf of the full natural character scheme, without taking a triangular subgerm.

### Choosing the symplectic monodromy

Construct an integral symplectic unipotent matrix \(U\) with the desired Jordan sizes. For an even size \(2g\), use the ordered basis \(e_1,\ldots,e_g,f_g,\ldots,f_1\) with \(\langle e_i,f_j\rangle=\delta_{ij}\). Multiply the integral symplectic matrices
\[
I+E_{i,i+1}-E_{2g-i,\,2g+1-i}\ (1\le i<g),\qquad I+E_{g,g+1}.
\]
Each preserves the pairing by its action on the displayed basis. The product is upper triangular unipotent and every entry directly above the diagonal is a unit, with value \(1\) or \(-1\). Its nilpotent part thus has a nonzero \((2g-1)\)-st power and a single Jordan block. To realize two blocks of the same odd size \(d\), use \(\operatorname{diag}(J_d,J_d^{-T})\) in the usual basis ordered with the \(e\)'s first and with \(J_d\) a unipotent Jordan block. Both blocks have size \(d\) because inversion multiplies the nilpotent part by an invertible polynomial. Take the symplectic direct sum of these constructions. For the empty list the theorem follows by taking the torus bundle with monodromy \(-I\) and evaluating the argument below at a regular semisimple point off the resonance, or by using a sphere mapping torus for the current construction.

Set \(A=-U\) and realize \(A\) by a mapping class on a closed oriented surface \(\Sigma\) whose genus is half the dimension of \(A\). Here we use surjectivity of the mapping-class action on integral homology onto the integral symplectic group. Basepoint the mapping torus group so that the time generator \(t\) satisfies \(t x t^{-1}=\phi_*(x)\) for the fiber group; a change by an inner automorphism of the fiber leaves the homology action unchanged. [Farb–Margalit, *A Primer on Mapping Class Groups*, Theorem 6.4](https://doi.org/10.1515/9781400839049)

### Cotangent restriction and exact triangular subgerms

Send every fiber generator to \(I\) and send \(t\) to \(\operatorname{diag}(\lambda,\lambda^{-1})\) for \(\lambda\) near \(i\). Keep the two lens characters and their frame as above. This gives the asserted curve in the character scheme of the connected sum, and hyperbolic replacement transports the whole curve germ. Since distinct branches of the eigenvalue are separated near \(i\), \(s=\lambda^2+1\) is a smooth parameter. On \(|\lambda|=1\) every such representation is unitary and already contains the two fixed matrices generating a dense compact subgroup.

Diagonalize \(t\) locally as in (1). The extra frame from the lens pair and the two conjugation coordinates of \(t\) give three free smooth parameters. For the remaining normalized germ write \(J\) for the ideal generated by the logarithms of the \(2g\) fiber-generator matrices, so that the chosen zero-fiber curve is given by \(J=0\). Modulo \(J^2\), the surface relation has no linear term and every fiber word is precisely its abelianization on logarithms. The mapping-torus relations therefore impose exactly
\[
\operatorname{Ad}(t)L=LA
\]
on \(J/J^2\). There are no further relations in this conormal module, since the surface and mapping-torus relators give a finite presentation and their images in this square-zero ideal are just the displayed linear equations. On the Cartan line \(I-A\) is invertible since \(A\) has eigenvalue \(-1\) only. The other two coefficient matrices are \(\lambda^{\pm2}I-A\), with a possible transpose according to the coordinate convention. On a size-\(m\) Jordan block, the relations successively eliminate \(m-1\) coordinates using the constant nonzero adjacent entries and leave \((\lambda^{\pm2}+1)^m u=0\). Both \(\lambda^{\pm2}+1\) are unit multiples of \(s\). This computes \(J/J^2\) as the torsion part of (2).

The normalized complete local ring has an inclusion of \(\mathbb C[[s]]\) splitting the quotient by \(J\), since the eigenvalue parameter is defined in the ambient normalized germ. The universal property for formal differentials, or the linear terms of the same presentation with respect to all coordinates, then identifies the restricted cotangent with \(\mathbb C[[s]]\,ds\oplus J/J^2\). The other three smooth parameters account for the free rank four in (2).

For the upper triangular subgerm set the logarithms of all fiber generators to their upper-root coefficients times \(E_{12}\), while keeping the normalized \(t\). The fiber-generator matrices then belong to one additive unipotent subgroup. Every surface relation is automatic, and the abelianization equations used in the conormal computation now hold exactly because the fiber images commute. Eliminating along each Jordan block yields (3). The lower root direction gives the same result. These subgerms are distinguished by the two eigenlines of the specified noncentral element in its eigenframe. They are exact closed analytic subgerms, so this also describes the entire one-root deformation problem with its nilpotent structure. \(\square\)

## Universality in the fixed locus of orientation reversal

**Theorem 3.** Let \((X,x)\) be a finite-type affine \(\mathbb Q\)-scheme with a rational point. There exist a connected closed orientable hyperbolic three-manifold \(M\), a free orientation-reversing isometric involution \(\iota\) of \(M\), and an \(\iota\)-fixed character \([\sigma]\) with dense \(\mathrm{SU}_2\) image such that the analytic germ at \([\sigma]\) of the scheme-theoretic fixed locus
\[
  \bigl(\operatorname{Hom}(\pi_1M,\mathrm{SL}_2)
      \mathbin{/\mkern-6mu/}\mathrm{SL}_2\bigr)^\iota
\]
is isomorphic to \((X_{\mathbb C},x)\) times a smooth germ. In particular this realizes arbitrary nilpotent structure in the fixed locus of a geometric symmetry.

**Index-two descent at the scheme level.** Let \(\Gamma\) be a finitely presented group, \(H\) an index-two subgroup, and \(\gamma\in\Gamma\setminus H\). Define \(\alpha(h)=\gamma h\gamma^{-1}\) and \(h_0=\gamma^2\), so \(\alpha^2=\operatorname{Inn}(h_0)\). This induces a genuine involution of the character scheme \(X_H\). Suppose \(\rho:\Gamma\to\mathrm{SL}_2(\mathbb C)\) restricts to an irreducible \(\sigma\) on \(H\). The restriction morphism \(X_\Gamma\to X_H^\alpha\) induces an isomorphism of pointed analytic germs at \([\rho]\) and \([\sigma]\).

To prove the assertion including nilpotents, let \(R\) be any local Artin \(\mathbb C\)-algebra with residue field \(\mathbb C\). On the irreducible locus the representation scheme is a principal \(\mathrm{PGL}_2\)-bundle over the character scheme in the étale topology. Its pullback to \(\operatorname{Spec}R\) is trivial, since \(R\) is strictly Henselian, and a representative can be chosen with prescribed residue. We may therefore represent an \(R\)-point of the fixed character germ by \(\sigma_R\) reducing to \(\sigma\). The equality of its character with that of \(\sigma_R\circ\alpha\) is equivalent to a unique \(g\in\mathrm{PGL}_2(R)\) with
\[
 g\,\sigma_R(h)\,g^{-1}=\sigma_R(\alpha(h))\qquad(h\in H).
\]
The action of \(g\) on \(\mathrm{SL}_2\) in this formula is conjugation. The étale double cover \(\mathrm{SL}_2\to\mathrm{PGL}_2\) gives a unique lift \(G\in\mathrm{SL}_2(R)\) reducing to \(\rho(\gamma)\). The square \(G^2\) and \(\sigma_R(h_0)\) act identically on \(\sigma_R(H)\). Hence their ratio has trivial image in \(\mathrm{PGL}_2(R)\), by freeness of the effective action, and is a scalar in \(\mu_2(R)\). Its residue is one, so it is one. The two identities give an extension to \(\Gamma\), by assigning \(G\) to \(\gamma\). Every extension reducing to \(\rho\) has this matrix on \(\gamma\), after fixing its representative on \(H\). Replacing \(\sigma_R\) by a conjugate with the same residue conjugates the constructed \(\Gamma\)-representation by the same \(\mathrm{PGL}_2\) element, by uniqueness of the lift. Thus restriction and this construction are inverse natural maps on all local Artin rings.

Restriction is an algebraic morphism to the scheme-theoretic equalizer since the two restrictions from a \(\Gamma\)-representation are intertwined by its matrix on \(\gamma\). The Artin calculation proves an isomorphism of its completed local rings. The morphism is étale at the indicated closed point by the completion criterion for an étale morphism of finite-type schemes over \(\mathbb C\) with the same residue field. An étale morphism gives an isomorphism of the corresponding pointed analytic germs. [Heusener–Porti, étale slices on the irreducible locus](https://arxiv.org/abs/2210.13888)

**Application to manifolds.** Use the Kapovich–Millson pointed affine realization with dense \(\mathrm{SU}_2\) image. If its closed three-manifold is orientable, take its connected sum with the nonorientable \(S^2\)-bundle over \(S^1\) and send the additional free generator to the identity. This makes the manifold nonorientable and adds only a smooth \(\mathrm{SL}_2\) factor to the character germ. Indeed at a dense character the first factor is locally a principal conjugation bundle and serves as the frame for the new free-generator matrix. Hyperbolic replacement of the same orientability type then gives a nonorientable closed hyperbolic \(N\) retaining the germ and dense image. Let \(M\) be its orientation double cover and \(\iota\) the deck transformation. It is a free orientation-reversing isometry. Restriction of the representation to \(\pi_1M\) remains dense in \(\mathrm{SU}_2\), because its closure has index at most two in the connected compact group \(\mathrm{SU}_2\). The index-two descent just proved identifies the full fixed-locus germ with the desired affine germ, up to the smooth factors already present downstairs. \(\square\)

[Kapovich–Millson universality](https://arxiv.org/abs/1303.2347) · [Hyperbolic representation-scheme transfer](https://github.com/Dugongue/MathProofs/blob/main/KapovichMillsonQuestion82/KapovichMillsonQuestion82.md) · [Ho, orientation-cover fixed loci for surface moduli](https://arxiv.org/abs/math/0312426)

## The odd critical potential upstairs

**Theorem 4.** In Theorem 3 the completed local germ of the ambient character scheme can be presented equivariantly as the critical locus of a holomorphic function germ \(W(u,v)\) on smooth coordinates, with
\[
 \iota(u,v)=(u,-v),\qquad W(u,-v)=-W(u,v).
\tag{4}
\]
In particular, writing \(W(u,v)=\sum_j v_j f_j(u)+O((v)^3)\), the completed fixed-locus germ is defined by \(v=0\) and \(f_j(u)=0\) for every \(j\). The number of even coordinates is \(\dim H^1(N;\operatorname{Ad}\rho)\), and the number of odd coordinates is \(\dim H^2(N;\operatorname{Ad}\rho)\).

**Equivariant Kuranishi chart.** Take the flat \(\mathrm{SU}_2\) bundle on \(M\) pulled back from \(N\), and its complexified adjoint bundle. Its flat differential is \(d\). Choose an \(\iota\)-invariant Riemannian metric. The bundle involution is a flat unitary isometry for the pullback metric, so its pullback \(J\) commutes with \(d,d^*\), the harmonic projection \(\pi\), and the Green operator \(G\). Put \(h=d^*G\), so \(dh+hd=1-\pi\) and \(h^2=0\).

At an irreducible flat connection the formal germ of the character scheme is the flat deformation functor modulo gauge. For completeness, on a local Artin \(\mathbb C\)-algebra this follows by holonomy. On contractible patches a flat deformation has a unique parallel trivialization for any fixed initial value. Conversely the representation produces a flat bundle; its underlying smooth bundle is identified with the old bundle over the Artin ring, compatibly with reduction. The identification exists by inductively trivializing the successive additive nilpotent transition cocycles, which take values in fine sheaves of smooth sections. Change of this identification is gauge. Since \(H^0(M;\operatorname{Ad}\sigma)=0\), the operator \(d^*d\) is invertible on adjoint-valued zero-forms. Inductively in powers of the Artin maximal ideal there is consequently a unique gauge congruent to the identity putting a flat perturbation \(a\) into Coulomb gauge \(d^*a=0\). The residual central stabilizer acts trivially. This construction agrees with the étale character chart at the irreducible point.

For \(x\) in the finite-dimensional harmonic space \(\mathcal H^1\) near zero, solve
\[
 a=x-\tfrac12h[a,a].
\tag{5}
\]
There is a unique formal solution with constant term zero by recursion on degree. It is also convergent as a holomorphic family in Sobolev spaces of order \(k>5/2\). Multiplication at this order is continuous, \(h\) is bounded at this order by elliptic regularity, and the derivative of \(a\mapsto a+\frac12h[a,a]\) at zero is the identity. The holomorphic inverse function theorem therefore gives the solution. In (5) the difference \(a-x\) is coexact, \(d^*a=0\), and \(\pi a=x\). Uniqueness gives \(a(Jx)=Ja(x)\).

Let \(F=da+\frac12[a,a]\) be the curvature. Equation (5) and \(dh+hd=1-\pi\) give \(hF=0\). In particular \(d^*F=0\), since applying the Laplacian to \(d^*GF=0\) gives \(d^*F=0\). The Bianchi identity implies
\[
 F=\pi F+h\,dF=\pi F-h[a,F].
\]
Consequently \(F=0\) is equivalent to \(\pi F=0\) on local Artin rings, by inverting \(1+h[a,-]\) in the nilpotent filtration. Conversely, any flat Coulomb perturbation satisfies (5), by applying \(h\) to its curvature and taking \(x=\pi a\). This proves the scheme-level formal Kuranishi description by \(\pi F=0\).

**A potential with the correct symmetry.** With \(\kappa\) the invariant trace pairing, define
\[
 W(x)=\int_M\left(\tfrac12\kappa(a\wedge da)
                   +\tfrac16\kappa(a\wedge[a,a])\right).
\]
The first variation on a closed manifold is \(\int_M\kappa(\delta a\wedge F)\). For a harmonic variation \(y\) of \(x\), the difference \(\delta a-y\) is coexact by (5). Its pairing with \(F\) integrates to zero because \(d^*F=0\), equivalently \(*F\) is closed. Pairing the remaining harmonic \(y\) with \(F\) depends only on \(\pi F\). The harmonic Poincaré pairing between degrees one and two is perfect. Thus the full first-derivative ideal of \(W\) is the ideal of \(\pi F\), and it presents the completed local character germ with its nilpotent structure.

The map \(J\) on the base of (5) is the deck action on deformations and reverses the fundamental class of \(M\). It follows directly from the integral formula and \(a(Jx)=Ja(x)\) that \(W(Jx)=-W(x)\). Split \(\mathcal H^1\) into its \(J\)-eigenspaces with coordinates \(u,v\), giving (4). The scheme fixed locus imposes \(v=0\), since \(2\) is a unit. At \(v=0\), all \(u\)-derivatives of \(W\) vanish, while the \(v\)-derivatives give \(f_j(u)\). Finally the \(+1\) cohomology in each degree is the cohomology of \(N\), by transfer for a double cover in characteristic zero. The adjoint Poincaré pairing on \(M\) is perfect and changes sign under \(J\), so the \(-1\) part of \(H^1(M;\operatorname{Ad}\sigma)\) is dual to the \(+1\) part of \(H^2(M;\operatorname{Ad}\sigma)\). This proves the two coordinate counts. \(\square\)

[Abouzaid–Manolescu, the critical-locus structure for orientable three-manifold character schemes](https://doi.org/10.4171/jems/994)

## What the constructions add

Nonquadratic character singularities of compact hyperbolic manifolds and nonreduced \(\mathrm{SL}_2\) character schemes are established precedents. Alexander polynomials also control the first-order deformation of fiber-trivial representations. The exact critical germs and prescribed cotangent torsion orders above provide explicit positive examples. Orientation-cover descent gives a second positive theorem for arbitrary affine germs under a geometrically specified involution. The ambient odd potential can have higher odd terms in the transverse variables. Theorems 1 and 2 also leave open the full mapping-torus germs for higher-genus monodromy. General realization of arbitrary critical loci as the full natural character germ remains open. [Kapovich–Millson, *On the deformation theory of representations of fundamental groups of compact hyperbolic 3-manifolds*](https://www.math.ucdavis.edu/~kapovich/EPR/KM_1996.pdf) · [Heusener–Porti, deformations at simple Alexander roots](https://msp.org/agt/2005/5-3/agt-v5-n3-p05-p.pdf) · [Heusener–Porti, *The scheme of characters in \(\mathrm{SL}_2\)*](https://arxiv.org/abs/2210.13888) · [Detcherry, nonreduced small Seifert character schemes](https://arxiv.org/abs/2602.08760)

The proofs are informal. The exact products in Theorem 1 and the relative modules in Theorem 2 are separate conclusions.
