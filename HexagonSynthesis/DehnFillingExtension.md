# Undecidable Nil extension along quantum-congruent hyperbolic fillings

There is a compact orientable three-manifold \(E\) with one torus boundary and complete finite-volume hyperbolic interior, a meridian–longitude basis \((\mu,\lambda)\), and a fixed embedded based bouquet of two circles in the interior of \(E\). Fix its map to the closed integer Heisenberg nilmanifold by sending the first circle to the positive central circle generator \(z\) and the second to the constant loop. For \(n\ge 0\), let \(M_n=E(\mu\lambda^n)\). The marked bouquet and the map on it are independent of \(n\).

1. All sufficiently large positive \(M_n\) are closed hyperbolic and their volumes are eventually strictly increasing. Extension of the fixed map over \(M_n\) is computably enumerable complete on the sufficiently large positive members of every arithmetic progression.
2. For every \(D\ge1\) and every \(r\bmod D\), the marked exponent-\(D\) quotients of the groups \(\pi_1(M_n)\) are canonically the same throughout \(n\equiv r\bmod D\). Every complex modular tensor category with ribbon twist of order dividing \(D\) has constant Reshetikhin–Turaev invariant on the same progression.
3. The same prescribed map has a compatible extension in every finite quotient of the integer Heisenberg group for every \(n\), and extends over the rational and real coefficient groups as well. Every relative representation scheme is smooth over \(\mathbb Z\) with nonempty geometrically integral fibers.

In fact, for any affine finitely presented \(S\to\mathbb A^1_{\mathbb Z}\) there is a choice of \(E\) and the two fixed marked values above such that for every \(n\in\mathbb Z\) the relative representation scheme of \(M_n\) is
\[
  \operatorname{SL}_2\times S_n\times\mathbb A^{2+3b}_{\mathbb Z}
\]
for an integer \(b\) depending on the arithmetic circuit. This identification is natural on every commutative coefficient ring. The undecidability theorem uses one family \(S\) of the type constructed below.

## A closed source with two central observables

For a commutative ring \(R\), write
\[
 H(R)=R^3,\qquad (p,q,a)(p',q',a')=(p+p',q+q',a+a'+pq'),
 \qquad Z_R(a)=(0,0,a).
\]
The commutator in this group, with convention \([g,h]=ghg^{-1}h^{-1}\), is \(Z_R(pq'-p'q)\). Use an integral arithmetic circuit for \(S\), with \(m\) wires including the parameter \(T\), fresh gate output wires, and constraints making the final wires zero. Write \(W\) for the free integer module on two anchors \(a,c\) and two labels \(P_i,Q_i\) per wire \(i\). For horizontal rows \(u,v\), put \(D_{ij}=u_i v_j-u_j v_i\). Impose, as alternating forms on \(W\), the three tests
\[
 D_{aP_i},\quad D_{Q_ic},\quad D_{P_ic}-D_{aQ_i}.
\]
In a frame with columns \(a=(1,0)\) and \(c=(0,1)\), they force \(P_i=(s_i,0)\), \(Q_i=(0,s_i)\). A sum with output \(k\) uses \(D_{P_ic}+D_{P_jc}-D_{P_kc}\), and a product uses \(D_{P_iQ_j}-D_{P_kc}\). A constant wire \(k=C\) uses \(D_{P_kc}-C D_{ac}\), and an output-zero test uses \(D_{P_kc}\). Call the resulting \(b\) forms \(\beta_j\). They impose precisely the input affine scheme because output coordinates are uniquely determined by their gates over any ring.

Use Sullivan's realization theorem to obtain a closed orientable connected three-manifold \(P\) with free integral first homology whose triple cup form on \(V=W\oplus\bigoplus_{j=1}^b\mathbb Zr_j\) is \(\sum_j\beta_j\wedge r_j^*\). For an explicit realization start with connected sums of one \(S^1\times S^2\) for each label and one signed \(T^3\) for each unit coefficient of the desired alternating form on basis triples. Perform integral surgeries along disjoint loops identifying the three axis classes of each torus with the corresponding original labels. Those relations are independent and primitive together because each contains its own new axis with coefficient one. The integral duals to these primitive independent relations give 2-classes meeting the corresponding surgery circles algebraically with intersection matrix the identity. In the pair sequence for the exterior, the map from ambient degree-two homology onto the relative transverse-disc classes is thus onto. The meridians vanish in the first homology of the exterior, and filling imposes exactly the desired relations. The outgoing degree-one cohomology classes extend to the surgery trace. The two oriented boundary fundamental classes agree in its homology, so their triple products agree. On the incoming end the only contributions are the signed torus forms restricted to the identified coordinates. [Sullivan, On the intersection ring of compact three manifolds](https://www.math.stonybrook.edu/~dennis/publications/PDF/DS-pub-0019.pdf).

Choose based loops \(g_i\) in \(P\) whose integral homology classes are dual to the labels, and set \(w=[g_a,g_c]\), \(v_T=[g_{P_T},g_c]\). The obstruction for two additive characters \(u,v\) of \(\pi_1P\) to lift to \(H(R)\) is their cup product, by the displayed multiplication law. The map \(H^2(\pi_1P;R)\to H^2(P;R)\) is injective, since a classifying space of \(\pi_1P\) is obtained from \(P\) by attaching cells in dimensions at least three. Free integral homology and Poincaré duality over \(R\) identify the obstruction in \(P\) with the equation \(\mathcal T(u,v,-)=0\), where \(\mathcal T\) is the triple cup form. These cup products are alternating in degree one over all \(R\). Each integral degree-one class pulls back from the circle, and bilinearity and graded commutativity give alternation after extension of scalars.

For \(\rho(w)=Z_R(1)\), the anchor matrix has determinant one. Multiplying the column vectors by its inverse normalizes the anchors, preserves the triple equation, and separates an \(\operatorname{SL}_2(R)\) factor. Testing the triple equation on the \(r_j\) imposes exactly the circuit. The second mark \(\rho(v_T)=Z_R(n)\) sets \(s_T=n\cdot1_R\). In the remaining \(W\) equations put \(\alpha_j=u_{r_j}\) and \(\eta_j=v_{r_j}\). Those equations say
\[
  \sum_j\bigl(\alpha_j\beta_j(v_W,-)-\eta_j\beta_j(u_W,-)\bigr)=0
  \quad\text{as a functional on }W.
\]
Each summand annihilates \(u_W,v_W\). The common annihilator has basis \(x\mapsto x_{P_i}-s_i x_a,\ x\mapsto x_{Q_i}-s_i x_c\), as is seen from the coordinates away from the anchors. The coefficient of \(\eta_j\) for the test \(D_{aP_i}\) is minus the first corresponding basis vector. The coefficient of \(\alpha_j\) for \(D_{Q_ic}\) is minus the second. These unit pivots solve for exactly \(2m\) variables, leaving \(2b-2m\) arbitrary. Finally the central lifts of the two characters, whose existence was proved by the cup equation, differ by an additive character on the free abelianization. Arbitrarily prescribing their central coordinates on the \(2+2m+b\) labeled loops gives a unique lift. This proves
\[
 \{\rho:\pi_1P\to H(R):\rho(w)=Z_R(1),\ \rho(v_T)=Z_R(n)\}
 \ \cong\ \operatorname{SL}_2(R)\times S_n(R)\times R^{2+3b}.
\]
Every operation commutes with ring homomorphisms, including the choice of the unique lift with prescribed central coordinates. Both functors are affine schemes, so the natural bijection gives an isomorphism of schemes.

## Put the varying parameter in a surgery slope

The commutator \(w\) is nullhomologous. Myers's theorem gives an embedded knot \(K\) in its free homotopy class in \(P\) whose exterior \(E\) has complete finite-volume hyperbolic interior. Choose the preferred longitude \(\lambda\) using an oriented Seifert surface for \(K\), and let \(\mu\) be the meridian. The Seifert surface cut off in \(E\) gives an integral homomorphism \(\chi:\pi_1E\to\mathbb Z\) with \(\chi(\mu)=1\) and \(\chi(\lambda)=0\), by signed intersection. Choose a push-off of the longitude into the interior and a basepoint on that circle. Transport the peripheral meridian along a short arc from the push-off to the boundary, so the two peripheral elements use the same based conjugation. The meridional filling \(E(\mu)\) is \(P\). Its group is the quotient by the normal closure of \(\mu\), so the two loops defining \(v_T\) lift to \(\pi_1E\). Fix the corresponding commutator \(\widetilde v_T\) once and for all, and write the second mark \(d=\mu\widetilde v_T\). Represent \(d\) by a PL embedded loop disjoint from the longitude push-off except at the common basepoint, by general position relative to that point. This fixes the marked bouquet in the exterior. The longitude push-off is isotopic to the core in each \(M_n\) because it intersects the filling slope once on the peripheral torus. [Myers, Excellent 1-manifolds in compact 3-manifolds, Theorem 1.1](https://openresearch.okstate.edu/bitstreams/b948a900-c087-4041-a3c5-8ccea8ee57fe/download).

Suppose \(\rho:\pi_1E\to H(R)\) sends \(\lambda\) to \(Z_R(1)\), sends \(d\) to \(1\), and kills \(\mu\lambda^n\). The slope relation forces \(\rho(\mu)=Z_R(-n)\), hence the second mark forces \(\rho(\widetilde v_T)=Z_R(n)\). Now
\[
    g\longmapsto Z_R(n\chi(g))\rho(g)
\]
is a homomorphism killing \(\mu\), so it descends to \(\pi_1P\). It agrees with \(\rho\) on \(\lambda,\widetilde v_T\) since both are in the kernel of \(\chi\). The image of \(\lambda\) in \(P\) is conjugate to \(w\), whose image under any homomorphism to \(H(R)\) is central. Conversely pull a homomorphism from \(\pi_1P\) with the required central values back to \(\pi_1E\), and twist by \(Z_R(-n\chi(g))\). This kills the new filling slope and has the two required fixed marked values. The two twists are inverse over every \(R\).

The marked homomorphisms classify relative homotopy classes of extensions into \(BH(R)\). For a given homomorphism, lift the prescribed marking map to the relevant covers and extend equivariantly over relative cells, using contractibility of the target universal cover. The same construction on the relative cylinder gives uniqueness up to relative homotopy. For \(R=\mathbb Z\), the real Heisenberg group is contractible, and its quotient by the cocompact integral Heisenberg lattice is the closed Nil target. In any integral solution the images of the anchor loops have unimodular horizontal coordinates, and the central generator is the image of the marked longitude, so the extension induces a surjection onto \(H(\mathbb Z)\).

Hyperbolic Dehn surgery makes all sufficiently large positive \(M_n\) hyperbolic. Neumann–Zagier give
\[
 \operatorname{vol}(E)-\operatorname{vol}(M_n)
 =\pi^2/Q(1,n)+O(n^{-4}),
\]
where \(Q(1,n)\) is the square of the Euclidean slope length divided by the area of a horospherical torus. It is quadratic in \(n\) with positive leading coefficient, so \(1/Q(1,n)-1/Q(1,n+1)\) is positive of order \(n^{-3}\). This dominates the error and proves eventual strict volume increase. [Thurston, Chapter 5](https://library.slmath.org/books/gt3m/) · [Neumann–Zagier, Theorem 1A](https://people.mpim-bonn.mpg.de/zagier/files/doi/10.1016/0040-9383%2885%2990004-7/fulltext.pdf).

## Group and quantum congruences

The exponent-\(D\) quotient of a group is its quotient by the normal subgroup generated by all \(D\)-th powers. In the exponent-\(D\) quotient of \(\pi_1E\), the word \(\mu\lambda^n\) depends only on \(n\bmod D\). Its quotient by that word therefore gives exactly the same marked exponent-\(D\) group for every \(n\) in a given congruence class. The identification is induced by the identity on \(\pi_1E\), so it preserves all marked values and functorially identifies homomorphisms to any group of exponent dividing \(D\).

Give \(P\) an integral surgery presentation by a framed link \(L\) in \(S^3\), with \(K\) represented by an extra unsurgered component in its exterior. An embedded knot in \(P\) can be moved there by general position against the filling cores followed by a radial isotopy. If \(B\) is the symmetric linking matrix of \(L\), the vector \(\ell\) of linking numbers of this \(K\) with \(L\) represents \([K]\) in \(\operatorname{coker}B\). Since \([K]=0\), handle slides of \(K\) over components of \(L\) change \(\ell\) to zero by subtracting the appropriate integer combination of the columns of \(B\). These moves are isotopies of \(K\) in the surgered manifold, realized by bands to framed push-offs that bound meridian disks of the corresponding caps. When \(\ell=0\), the zero longitude of \(K\) in \(S^3\) already dies in the link exterior's first homology, because its coefficients on all meridians are the linking numbers. It consequently agrees with the preferred longitude in \(E\).

Present the reciprocal filling by adding the zero-framed \(K\) and a small \((-n)\)-framed meridian \(U\) of \(K\) to the surgery link \(L\). The slam-dunk move gives the coefficient \(0-1/(-n)=1/n\). At \(n=0\) this means the meridional filling of \(K\), which recovers \(P\). Orient \(U\) so its linking number with \(K\) is \(1\). The additional linking block is
\[
   \begin{pmatrix}0&1\\1&-n\end{pmatrix}.
\]
It has determinant \(-1\), with one positive and one negative eigenvalue for all \(n\). The number of surgery components and the signature and nullity used in the surgery normalization are therefore independent of \(n\), even if \(B\) is singular. Changing the framing of \(U\) from \(-n\) to \(-n'\) multiplies its color contribution by the ribbon twist to the power \(n-n'\). If \(\theta^D=1\) and \(n\equiv n'\pmod D\), this scalar is one on every simple color. Thus all colored surgery evaluations and their normalized sums agree. [Gompf–Stipsicz, 4-Manifolds and Kirby Calculus, §5.3](https://poisson.phc.dm.unipi.it/~camponovo/libri/%28Graduate%20Studies%20in%20Mathematics%2020%29%20Andras%20I.%20Stipsicz%20Robert%20E.%20Gompf%20-%204-Manifolds%20and%20Kirby%20Calculus-American%20Mathematical%20Society%20%281999%29.pdf#page=181) · [Kalfagianni, A note on quantum 3-manifold invariants and hyperbolic volume](https://arxiv.org/abs/0710.0076).

## A smooth arithmetic family that is hard on every progression

Let \(K_{\mathrm{halt}}\) be a padded computably enumerable complete halting set. Fix an integral polynomial \(P_0(t,\mathbf x)\) whose integer solvability in \(\mathbf x\), for positive \(t\), is equivalent to \(\lfloor\log_2 t\rfloor\in K_{\mathrm{halt}}\). Davis–Putnam–Robinson–Matiyasevich applies because the floor logarithm is computable. Replace every nonnegative witness by a sum of four squares to obtain ordinary integral witnesses. For a given progression \(r\bmod D\), pad any input index computably to an equivalent index \(k\) with \(2^k\ge D\) and with \(2^k\) in the hyperbolic range. The integer
\[
   n=2^k+\bigl((r-2^k)\bmod D\bigr)
\]
lies in the chosen progression and has \(\lfloor\log_2 n\rfloor=k\). This gives completeness on every progression. The hyperbolicity cutoff can be hardcoded as a fixed finite constant for the chosen exterior, and the map from \(n\) to a marked finite triangulation is computable by torus gluing.

For the affine family take variables \(\mathbf x,u,v\) and impose the single equation
\[
   (1+(u^2+P_0(t,\mathbf x)^2)^2)\,v=1 .
\]
Its coordinate ring is the localization of \(\mathbb Z[t,\mathbf x,u]\) at \(1+(u^2+P_0(t,\mathbf x)^2)^2\). It is a smooth relative principal open in affine space. The inverted polynomial is monic in \(u\) of degree four, so all geometric fibers are nonempty and integral. Over the integers the inverted factor is at least one and must be a unit, so it equals one. Then \(u=0\), \(P_0(t,\mathbf x)=0\), and \(v=1\). This retains exactly the desired integer solvability. The \(\operatorname{SL}_2\) and affine factors are smooth with geometrically integral fibers and admit integral points, so the assertions transfer to the whole relative scheme. Semidecidability follows by enumerating generator images in the finitely presented fundamental group and checking relations and marks, or by enumerating the integral witnesses.

Over \(\mathbb Q\) and \(\mathbb R\) the inverted factor is positive for all choices, so points always exist. Fix \(\mathbf x=0\) for the \(\mathbb Z_p\) assertion. For \(p=2\) choose \(u\) of the same parity as \(P_0(t,0)\), making \(u^2+P_0(t,0)^2\) even. For \(p=3\) a square cannot be \(-1\) modulo \(3\). For \(p\ge5\) there are at least three values of \(u^2\) modulo \(p\), and at most two give \((u^2+P_0(t,0)^2)^2=-1\). A valid choice makes the factor invertible in \(\mathbb Z_p\). The local points assemble coordinatewise into a \(\widehat{\mathbb Z}\)-point and hence into a single marked representation over \(H(\widehat{\mathbb Z})\). Reducing supplies compatible representations in \(H(\mathbb Z/m\mathbb Z)\). Every finite quotient of \(H(\mathbb Z)\) factors through one of these congruence quotients. For a quotient of exponent \(m\), the coordinates of an element of the reduction kernel are all divisible by \(m\), as are all exponents in its standard \(A^pB^qz^{a-pq}\) normal form. This proves the simultaneous finite-probe claim.

## Position relative to existing work

The fixed closed-source map-extension construction varies a marked winding. The construction here puts that parameter into the surgery slope of a single cusp and fixes the marked maps. Kapovich–Millson use algebraic representations of closed three-manifold groups to study universality of germs of complex character schemes. Here the conclusion is a global all-ring isomorphism for each reciprocal filling, with one fixed unipotent target and explicit stabilization. Kalfagianni uses twist congruence to obtain hyperbolic manifolds with selected matching quantum invariants. The present simultaneous bounded-group and modular observables stay fixed on arithmetic progressions that each contain a complete extension problem. Acuna's Hexagon preprint studies the relation between colored Jones annihilators and the \(A\)-polynomial of hyperbolic knots. [Kapovich–Millson, On representation varieties of 3-manifold groups](https://arxiv.org/abs/1303.2347) · [Kalfagianni, A note on quantum 3-manifold invariants and hyperbolic volume](https://arxiv.org/abs/0710.0076) · [Acuna, The strong AJ conjecture for hyperbolic prime knots is false](https://hexagonmath.org/2611.00686v1).

This is a written proof with published geometric inputs. The full theorem awaits a Lean formalization and peer review.
