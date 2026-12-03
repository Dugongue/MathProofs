import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# A sharp cutoff for homogeneous cup–Bockstein lifting problems

Fix a prime \(p\), \(F=\mathbb F_p\), a positive even degree \(k\ge2\), and \(h\ge2\). Put \(N=kh+1\). Let \(V,D,W\) be fixed finite-dimensional \(F\)-spaces, with coordinates \(x_1,\ldots,x_m\) on \(K(V,k)\). Fix a linear map \(M:D\to W\) and a \(W\)-valued homogeneous polynomial one-form
\[
 \omega=\sum_i P_i(x)\,dx_i,\qquad \deg P_i=h-1 .
\]
Evaluate \(dx_i\) as the mod-\(p\) Bockstein \(\beta x_i\) for \(0\to F\to\mathbb Z/p^2\to F\to0\). Consider the homotopy fibre \(E\) of the operation
\[
 K(V,k)\times K(D,N-1)\longrightarrow K(W,N),\qquad
 (x,z)\longmapsto \omega(x,\beta x)+M\beta z.
\]
Inputs are finite simplicial pairs \((X,A)\) and a prescribed map \(A\to E\) in the fixed cocycle model. Count homotopy classes of extensions relative to that marking. Hardness already holds with one fixed marking for each chosen target. The base of the lifting problem here is a point.

## Classification

Put \(I=\operatorname{im}M\). The following tests are on formal polynomials over \(F\), including at small primes. The formal derivative \(d\) below means the exterior derivative on polynomial differential forms.

1. If the image of \(\omega\) in \(W/I\) is nonzero, or if it vanishes there and \(d\omega\ne0\), exact counting is in FP through dimension \(N-2\). At \(N-1\) counting is approximation-equivalent to \(\#\mathrm{SAT}\), even with positive counts on the hard oracle instances. Existence is in P at \(N-1\) and NP-complete at \(N\).
2. Otherwise \(\omega\) is closed and takes values in \(I\). It has a unique collection of \(I\)-valued polynomials \(A_i\) modulo exact forms, specified by
   \[
   \omega=dQ+\sum_i A_i(x_1^p,\ldots,x_m^p)\,x_i^{p-1}dx_i.
   \]
   If some \(A_i\) is nonconstant, exact counting is in FP through \(N-1\). At \(N\) counting is approximation-equivalent to \(\#\mathrm{SAT}\) and existence is NP-complete.
3. If all \(A_i\) are constant, exact counting and existence are polynomial time in every dimension for this fixed Postnikov model.

Every reduction for the first hard dimension is polynomial size in that same dimension. Approximation equivalence uses approximation-preserving reductions. The structural cases require no complexity-class separation. For example at \(p=2,k=2\), with one fully absorbing auxiliary Bockstein, the forms \(x\,dy\), \(x^2 y\,dy\), and \(y\,dy\) give respectively a dimension-four hard count (\(N=5\)), a dimension-nine hard count (\(N=9\)), and FP in all dimensions. For the middle example \(h=4\), \(A_y(X,Y)=X\). The endpoints also have fixed finite simply connected CW approximations through any prescribed finite source dimension, taking a sufficiently high skeleton and transporting the fixed marking.

## Elimination and upper bounds

Choose a complement \(J\) to \(I\) in \(W\), and a basis of \(I\). Write \(R=\mathbb Z/p^2\), \(H=R^{\dim I}\oplus J\), and \(j:W\to H\) for multiplication by \(p\) on the chosen \(I\)-coordinates and the identity on \(J\). Homotopy pullback pasting with the coefficient fibre sequence gives an equivalence over \(K(V,k)\)
\[
 E\simeq K(\ker M,N-1)\times \operatorname{hofib}\bigl(j_*\omega:K(V,k)\to K(H,N)\bigr).
\]
Indeed the fibre of \(K(I,N)\to K(R^{\dim I},N)\) is \(K(I,N-1)\) mapped back to \(K(I,N)\) by the coefficient Bockstein. Reversing the sign of an auxiliary variable handles the path orientation. All markings are transported along this fixed equivalence. The first factor contributes an independently computable cohomological factor whenever it extends. In the hard reductions its marking is zero.

For the principal stage of a fixed operation \(f=j_*\omega\), first solve the linear lower extension and parameterize its relative homotopy classes by an affine copy of \(H^k(X,A;V)\). For each such class \(x\) test its relative obstruction in \(H^N(X,A;H)\). When it vanishes, its contribution is
\[
 |H^{N-1}(X,A;H)|\big/|\operatorname{im}T_x|,
 \quad T_x:H^{k-1}(X,A;V)\to H^{N-1}(X,A;H).
\]
Lower loops act by translation on the upper choices, and \(T_x\) is the coefficient of the circle class in \(f(x+ut)\), with \(u\) relative and \(t\) on \(S^1\). Cup products, coefficient Bocksteins and inclusions evaluate using cochains. One can also evaluate the loop on the relative cylinder to avoid choosing a sign convention. Smith reduction computes the translation subgroup, its size, and unique coset coordinates in the quotient. This gives a \(\#\mathrm P\) upper bound (guess each affine coordinate and quotient coordinate uniquely), an NP existence test, and the upper AP reduction. Fixed-degree cochain operations take polynomial time on explicit simplicial inputs. All lower classes lift at \(N-1\); below \(N-1\) there are no upper choices. The independent abelian factor is handled by linear algebra. For fixed topological changes of model, only a fixed finite skeleton of the degreewise finite cocycle models is needed to transport the obstruction, upper track and coordinates on the marked simplices in the relevant degrees. Basic lifting and Bockstein backgrounds are [Čadek–Krčál–Vokřínek](https://arxiv.org/abs/1307.6444) and [Hatcher, §3.E](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf).

The polynomial de Rham formula above is elementary. The one-variable complex \(F[x]\to F[x]dx\) has degree-zero cohomology \(F[x^p]\) and degree-one cohomology \(F[x^p]x^{p-1}dx\), by differentiating monomials. Tensoring the one-variable complexes over \(F\) gives precisely the displayed unique degree-one representatives. Exact \(I\)-valued forms evaluate to Bocksteins, hence die under \(j_*\). To handle the remaining generators, the polarization of \(x^{p-1}dx\) is the differential of the integer polynomial
\[
 ((x+y)^p-x^p-y^p)/p
\]
reduced modulo \(p\). Thus \(j_*(x^{p-1}\beta x)\) is additive. Its suspension is zero, since substituting \(x=ut\) makes the expression contain at least two circle factors. In the loop evaluation each \(A_i(x^p)\) stays unchanged because \(t^2=0\). It is Bockstein closed, so multiplying any exact polarization by it still yields a Bockstein. Therefore the entire closed masked form has zero circle translation. These identities apply to arbitrary relative loops with the prescribed boundary track: the difference of universal operations is calculated on the pair of the original and increment coordinates relative to zero increment. Restriction to the zero-increment subspace has a retraction, so the resulting relative class is determined by its absolute class. Pull back to the source pair. This proves FP through \(N-1\) in the closed case. If all coefficients \(A_i\) are constant then the whole operation is additive. Its relative obstruction on the lower affine space is affine in the underlying additive group. Evaluate it at one solution of the lower problem and on the basis increments and use finite abelian group linear algebra. This gives FP at every dimension, even for a nonzero initial marking.

## Common construction of row probes

We use the finite linear-table result of the preceding cup-polynomial lifting theorem. A fixed table \(s\mapsto L_s:G\to U\) of finite abelian group homomorphisms that contains zero and a nonzero map suffices for AP-equivalence to \(\#\mathrm{SAT}\) of counting simultaneous signed equations \(\sum L_s(b)=0\) with shared labels and left pins. At the decision stage allowing right pins as well yields NP-hardness. Briefly, take a nonzero signed combination \(J_0\) with minimal image size. Reward a wire combination \(L\) for vanishing on \(\ker J_0\) and for factorizing as \(J_0\) followed, after identifying the quotient with its image, by an idempotent. The two equalities tested by private right variables are \(J_0 b=Lb=0\) and \(J_0 b+Lc=Lb+Lc=0\). Their maxima pick just \(0,J_0\) by minimality. Two-row multiplication and one-row complement tests then realize Boolean gates; repeating private trials suppresses failures, each of which loses a factor at least two. Fixing right variables to every group element enforces the same identities exactly for the decision reduction. The detailed lemma includes multiplicity balancing, zero handling and the reverse AP reduction. See the project's *The approximation cutoff for multivariable cup-polynomial lifting*, sections on the finite linear table and row construction.

Write \(M_a=S^a\cup_p e^{a+1}\). With generators \(\alpha\) and \(\alpha'\) in degrees \(a,a+1\) modulo \(p\), \(\beta\alpha=\alpha'\). For power tests choose \(P_t\), the \(kt\)-skeleton of a finite-type \(K(\mathbb Z,k)\) whose bottom axis is \(S^k\) and whose other cells have dimension at least \(k+2\). There is an **integral** cellular top cycle \(c_t\) pairing to one with the \(t\)-th power of its integral degree-\(k\) class. Indeed map \(\mathbb CP^{kt/2}\) into \(K(\mathbb Z,k)\) by the \((k/2)\)-th power of its generator, approximate cellularly and push forward the fundamental class. This refinement distinguishes the coefficients \(p\) and \(p^2\) in the row boundaries below.

Use a starting wedge with one entire required axis per shared variable or fixed pin. Each occurrence receives a separate product block; glue its axes to the respective wedge summands, using mapping cylinders if required. The fixed marking consists of the wedge of the finitely many pinned axes, with prescribed lower classes and a fixed upper lift. Its dimension is at most \(k+1<N-1\). In each dimension-\(d\) row retain the blocks through degree \(d-1\). For each top cellular chain specified below, attach one new \(d\)-cell using the signed sum of the attaching maps of the individual top cells, weighted by integer representatives of the chain coefficients. Sum the terms of an equation the same way. Its comparison to the complex retaining all the individual cells induces exactly that chain on relative top cellular homology. This is the relative homotopy addition of the original characteristic disks, based by paths to the common wedge point. It does not require a top cycle to come from a sphere in the full product. For \(k=2\) and \(M_1\) the fundamental group need not be trivial. The chosen paths and the resulting addition still give the prescribed ordinary cellular chain, with the constant coefficient systems used here. All relevant top cells have dimension at least four. Every template, coefficient and row arity in the circuit reduction is bounded independently of the instance, so fixed simplicial models and mapping-cylinder subdivisions give polynomial size without increasing the stated dimension.

In degrees \(k-1,k\) the restriction of each full block to its wedge of axes is an isomorphism and it is surjective in lower degrees. Here the axis in \(P_t\) is \(S^k\), the Moore axis is the entire Moore space, and the universal template introduced below has axis \(M_k\). Positive-degree cross products start above \(k\) in all these blocks. Mayer–Vietoris therefore gives exactly the shared-axis coordinates in the two lower degrees. Replacing the top cells preserves these degrees since \(d-1>k\). The right \(M_{k-1}\) contributes both a degree-\((k-1)\) loop variable and a free degree-\(k\) coordinate on its top. Its top class has zero Bockstein. Wherever the right Moore factor is tested in the top degree, using this extra coordinate as well would exceed that factor's dimension. It gives just a known multiplicity. For the few degree combinations where the same factor uses the bottom \(k-1\) class instead, the product with the extra degree-\(k\) coordinate also exceeds its top dimension \(k\). These facts cover \(k=2\). Restriction to the marked wedge is onto in the lower degrees needed to specify the free labels. In dimension \(d\), \(H^d(X,A)\to H^d(X)\) is an isomorphism unless \(d-1=\dim A\); in the possible equality case \(k=2,d=4\), the restriction \(H^3(X)\to H^3(A)\) is onto. For a left pinned \(M_2\), its top class is the Bockstein of its bottom coordinate, which extends from the wedge, giving this surjectivity over \(F\). Over \(R\) its top cohomology is \(R/pR\), seen by a cochain supported on that pinned 3-cell. In the integral Tor rows the top cellular boundaries are zero, so that cochain extends as a cocycle. In the single-Moore counting rows the fixed left pins are spheres of dimension 2. These observations allow all top evaluations below to be made relative to the fixed marking.

At dimension \(N-1\) every lower assignment lifts. On each hard source the orbit formula identifies its contribution with its count of right kernel assignments times the known factor \(|H^{N-1}(X,A;H)|/|G|^v\), where \(v\) is the number of right axes, up to the additional explicitly free lower coordinates and independent EM factor. At dimension \(N\) all right axes have bottom degree \(k\), so there are no degree-\((k-1)\) loops and each satisfying assignment contributes the same known factor. These factors are computable positive rationals of polynomial bit length. At \(N-1\) all oracle counts are positive.

## One Moore factor detects a visible coefficient

Suppose \(\bar P_i\) in \(W/I\) has a nonzero monomial of exponent vector \(\nu\). Use \(M_{k-1}\) as right factor in dimension \(N-1\), or \(M_k\) as right factor in dimension \(N\). Include one \(P_{\nu_j}\) for each positive \(\nu_j\). Its axis is pinned to \(e_j\) for all but one positive index \(j_0\); give that axis a freely varying left label \(s\). The cycle on the block is the top Moore cell times \(\prod_j c_{\nu_j}\), closed modulo \(p\).

In dimension \(N\) the only Bockstein contributing on the top comes from the bottom right Moore class. In dimension \(N-1\) the term is \(P_i(x)\beta u_i\). On the full block all degree-\(k\) classes have zero Bockstein in this latter case: the left classes are integral and the extra right class is already a Bockstein. Thus the top table is a homomorphism of the right vector \(b\), vanishes at \(s=0\), and at \(s=e_{j_0}, b=e_i\) gives exactly the selected coefficient in the quotient by \(I\). Distinct monomials cannot contribute at that choice of pure axes.

The masked components contribute zero as well, even if they were arbitrary forms. In the new row the integral boundary is \(p\) times a sum of private \((d-1)\)-facets, since all projective chains are integrally closed. In each nonempty row one such facet has coefficient \(p\) times a unit mod \(p\), using a nonzero term and a top projective chain coefficient prime to \(p\). The facet is the Moore bottom cell times the projective top cells and belongs to the interior of that occurrence away from the axes. No other row uses it. All top boundaries vanish mod \(p\), so the cochain of this private facet is a mod-\(p\) cocycle. Its Bockstein hits just the chosen row by a unit. Hence \(\beta:H^{d-1}(X,A;F)\to H^d(X,A;F)\) is onto on the row coordinates. Its image dies on coefficient inclusion \(F\to R\). Empty identities may be discarded. Thus the surviving table is exactly the \(W/I\) table. The common construction proves the two lower bounds.

## Two Moore factors detect the exterior derivative

Suppose now all coefficients lie in \(I\), and some coefficient of \(\partial_jP_i-\partial_iP_j\) is nonzero. Choose a monomial \(x^\nu\) in such a coefficient; \(|\nu|=h-2\). Use a first \(M_k\) for the left label \(s\) and a second \(M_a\) for \(b\), taking \(a=k-1\) at \(N-1\) and \(a=k\) at \(N\). Include the \(P_{\nu_\ell}\) with positive exponents as above, pinning all to their corresponding basis vectors. In the first two Moore factors take the integral cycle
\[
 C=e_{k+1}\otimes e_a-(-1)^k e_k\otimes e_{a+1}.
\]
Its boundary is zero since both summands have the same bottom boundary up to the displayed sign. Use \(C\otimes\prod c_{\nu_\ell}\) in the appropriate skeleton of the product. Its evaluations on \((\beta\alpha)\gamma\) and \(\alpha\beta\gamma\), where \(\alpha,\gamma\) are the two bottom mod-\(p\) classes, are \(1,-1\) for even \(k\).

Collecting the top coefficient in the primary operation, or in its circle coefficient when \(a=k-1\), now gives, up to an overall sign, the coefficient of the chosen monomial in \(\sum_{i,j}s_j b_i(\partial_jP_i-\partial_iP_j)\). For the primary calculation either the Bockstein uses the first Moore bottom and the polynomial uses the second bottom once, or the two roles are reversed. For the loop calculation the terms in the order with circle generator last are \(P_i(x)\beta u_i+\sum_j(\partial_jP_i)(x)\,(\beta x_i)u_j\); graded commutation yields the indicated relative sign from the cycle. The common factor is extracted on the pinned projective axes, and the top right Moore coordinate does not contribute. Specializing \(s,b\) to basis vectors produces the chosen nonzero entry. Each resulting row has zero integral cellular boundary, so its top cohomology with \(R\) coefficients has a free coordinate. Coefficient inclusion sends every detected mod-\(p\) value to \(p\) times that value; vanishing of a sum of terms is exactly the original \(F\) equation. Apply the finite table lemma at both dimensions.

## A mod-\(p^2\) cycle detects a nonconstant Cartier coefficient

For the fundamental class \(v\) of \(K(F,k)\), the class \(j_*(v^{p-1}\beta v)\) in \(H^{kp+1}(K(F,k);R)\) is nonzero. For \(k=2\), the Cartan–Serre computation of \(H^*(K(F,2);F)\) gives \(H^{2p}=Fv^p\), \(\beta(v^p)=0\), and \(v^{p-1}\beta v\ne0\). For odd \(p\) the first higher generator beyond \(v,\beta v\) occurs above \(2p\), and for \(p=2\), \(H^4\) is spanned by \(v^2\). Exactness of the coefficient sequence proves the assertion. For even \(k>2\) pull back \(v\) to \(v_2 c^{(k-2)/2}\) on \(K(F,2)\times\mathbb CP^\infty\), where \(c\) lifts integrally. The resulting class slants with the fundamental class of \(\mathbb CP^{p(k-2)/2}\) to the nonzero \(k=2\) class. The cohomology calculation is given in [Steenrod–Epstein, §5](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/steenrod-epstein.pdf).

Use the \((kp+1)\)-skeleton of a finite-type \(K(F,k)\) with bottom Moore axis \(M_k\) and remaining cells in dimensions \(\ge k+2\). Restriction is injective in degree \(kp+1\). There is a top cellular cycle modulo \(p^2\) on which the displayed class evaluates to \(p\) times a unit. For example, diagonalize the top cellular boundary over the principal ideal ring \(R\). A top cochain divisible by \(p\) is a coboundary in every coordinate with boundary elementary divisor \(1\) or \(p\); its survival requires a coordinate with zero elementary divisor on which it is nonzero. The dual top chain at that coordinate is a cycle and gives the claimed pairing. Rescale to \(p\). This template and chain depend only on \(k,p\).

Choose a nonconstant monomial \(X^\nu\) of \(A_i(X)\) with nonzero coefficient. In dimension \(N\) use that universal template as the right axis block, and \(P_{p\nu_j}\) for the positive exponents as the integral axes. Pin all but one positive axis to their basis vectors, and use the remaining one for \(s\). Pair with the product of the universal cycle and integral cycles. On the top right factor, the Bockstein must come from the right bottom coordinate. To reach exactly degree \(kp+1\) there, exactly \(p-1\) further degree-\(k\) factors must come from that same coordinate. A factor from \(A_i(x^p)\) using that coordinate would spend at least \(p\), so all \(p-1\) come precisely from \(x_i^{p-1}\). The right scalar is \(b_i^p=b_i\). The remaining projective powers extract the monomial at the basis specialization. Thus the table is linear on \(b\), zero at \(s=0\) and nonzero on the selected basis pair. The cycles and hence the new row boundaries vanish modulo \(p^2\); the top \(R\)-coordinates are independent. After the fixed normalization, their values are \(p\) times the required table. The signed row and pin reduction proves AP-equivalence for counts and NP-completeness for existence in dimension \(N\).

This classifies the homogeneous operations linear in the first Bocksteins with lower classes in a common even degree, over a point. Higher Steenrod operations, products of several Bocksteins, variable base coefficients, and arbitrary Postnikov towers constitute larger families. The cutoff above is a written mathematical result.
-/

/-!
# Recovering targets from ordinary homotopy-class counts

Write \(LY=\operatorname{Map}(S^1,Y)\) and \(L_0Y\) for its component of nullhomotopic loops when \(Y\) is connected. A \(\pi\)-finite space has finitely many components and finite homotopy groups, vanishing above a finite degree. Write \(h(S)\) for its homotopy cardinality. We use the project's written reconstruction theorem. Weighted mapping counts on finite probes detect equivalence of marked \(n\)-type fibrations over a finite CW base. Ordinary component counts on probes of dimension at most \(d=\max(n+1,\dim A)\) detect equivalence of their fibrewise free loops with constant-loop marking. Here \(A\) is the prescribed marked space. The absolute case has no mark and base a point. [Related reconstruction theory of Reutter and Schommer-Pries](https://arxiv.org/abs/2206.10031)

## Arbitrary odd-primary towers

**Theorem.** Fix an odd prime \(p\). For marked families with \(\pi\)-finite \(n\)-type fibres whose positive homotopy groups are \(p\)-groups, ordinary counts on probes of dimension at most \(d\) classify the original marked family up to fibrewise equivalence. Arbitrarily many components, nontrivial fundamental group actions, and arbitrary Postnikov invariants are allowed.

**Proof.** Let \(Y,Z\) have the same bounded counts. The reconstruction theorem supplies an equivalence of their marked fibrewise free loops. For a finite probe \(X\), let \(S_Y=\operatorname{Map}_{A//B}(X,Y)\). The spaces \(S_Y\) and \(S_Z\) are \(\pi\)-finite with \(p\)-primary positive homotopy groups. To see this, construct the section space one relative cell at a time. A nonempty fibre of the restriction map is an iterated loop space of the relevant target fibre, with analogous evaluation on zero-cells. The long exact sequence of homotopy groups expresses every positive group order through subquotients and extensions of \(p\)-groups. A cellular replacement of the marking map gives the same assertion for the derived mapping space. Mapping into fibrewise loops gives \(LS_Y\simeq LS_Z\).

For every \(j\ge 1\), exponential adjunction gives equal numbers of components of maps from the \(j\)-torus into \(S_Y\) and \(S_Z\), since this number equals \(|[(S^1)^{j-1},LS_Y]|\) on the first side. By Theorem B of Yanovski, these numbers extend continuously in \(j\) over the \(\ell\)-adic integers for any prime \(\ell\mid p-1\), and the value at \(j=-1\) is homotopy cardinality. Positive integers are dense there. Therefore \(h(S_Y)=h(S_Z)\), and weighted reconstruction gives the marked equivalence. This is a consequence of Yanovski's published extrapolation theorem and the Lens bounded-probe theorem. The torus argument proves an implication between observations and supplies no polynomial-time bound. [Yanovski, Theorem B](https://arxiv.org/abs/2303.02603)

## Detecting the identity-loop component without any marking

**Theorem.** For every connected \(\pi\)-finite \(Y\), the homotopy type of \(L_0Y\) can be recovered from the unmarked homotopy type of \(LY\).

**Proof.** Let \(G=\pi_1 Y\). The component \(L_gY\) corresponds to a conjugacy class. The evaluation exact sequence shows
\[
 |\pi_1(L_gY)|\leq |C_G(g)|\,|\pi_2Y|\leq |G|\,|\pi_2Y|.
\]
Indeed the boundary on components is the conjugation action and the kernel is a quotient of the fundamental group of the based-loop component, abstractly \(\pi_2Y\). The identity component attains the upper bound since the constant loop gives a section and the fibre is the identity component of the based loops. Consequently every loop component with maximal fundamental-group order is indexed by a central \(g\).

For central \(g\) and each \(y\), the corresponding component of \(\Omega_yY\) is an unambiguous torsor under its identity component by concatenation. Transport along a path conjugates the labels and preserves this torsor action. Thus \(L_gY\to Y\) is a torsor in spaces over \(Y\) under the group object \(L_0Y\to Y\). For every \(f:X\to Y\), the space of sections of the pulled-back torsor is empty or becomes equivalent, using one section, to the section space of its pulled-back group. All homotopy cardinalities involved are finite, and they are positive for nonempty spaces. Integration over \(\operatorname{Map}(X,Y)\) therefore gives
\[
 h\operatorname{Map}(X,L_gY)\leq h\operatorname{Map}(X,L_0Y).
\]
This applies to every finite \(X\). Thus among the components of maximal fundamental-group order the identity component has a greatest weighted profile. All components with that greatest profile are equivalent by weighted reconstruction. In particular two equivalent unmarked free-loop spaces have equivalent identity components. No canonical embedded choice of component is asserted.

## All connected two-types, including mixed orders and arbitrary actions

**Theorem.** On connected \(\pi\)-finite two-types, ordinary counts on all finite CW probes of dimension at most three determine the homotopy type. More generally the same holds in dimension at most \(n+1\) for connected spaces with arbitrary finite \(\pi_1\) and only one possible higher group, in degree \(n\ge2\). The group action and the twisted Postnikov class are unrestricted.

**Proof.** Recover \(L_0Y\) by the preceding theorem. Set \(M=\pi_nY\). Evaluation identifies \(\pi_nL_0Y\) with \(M\), including the monodromy action pulled back along evaluation. The fibre of \(L_0Y\to Y\) is \(K(M,n-1)\) with its based-loop group structure and its identity section. Its group-object automorphism space is the based automorphism space of \(K(M,n)\), equivalent to the discrete group \(\operatorname{Aut}(M)\). Indeed its components are detected on \(\pi_n\), and the higher mapping groups are reduced cohomology of \(K(M,n)\) below degree \(n\), which vanishes. Hence the bundle \(L_0Y\to Y\) is pulled back from
\[
 U=E\operatorname{Aut}(M)\times_{\operatorname{Aut}(M)}K(M,n-1)
 \longrightarrow D=B\operatorname{Aut}(M)
\]
along the action classifier \(Y\to D\). This works also for \(M=0\). Its composite \(L_0Y\to D\) is intrinsic as the monodromy of \(\pi_n(L_0Y)\). Thus an equivalence \(L_0Y\simeq L_0Z\) identifies \(M\) and gives an equivalence over \(D\) after this identification.

Fix a finite \(X\) and any \(u:X\to D\). The weighted count of maps from \(u\) to \(L_0Y\) over \(D\) is the product of the corresponding counts into \(Y\) and \(U\), since \(L_0Y\simeq Y\times_D U\). The common factor from \(U\) is positive because its unit section gives a lift of every \(u\). Cancel it and integrate over \(\operatorname{Map}(X,D)\). This gives \(h\operatorname{Map}(X,Y)=h\operatorname{Map}(X,Z)\). All spaces in the calculation are \(\pi\)-finite, even though \(D\) usually has no finite CW model. Only the absolute weighted reconstruction theorem is applied, to \(Y,Z\). This proves the assertion.

For a nonempty connected finite marking into these connected targets the same conclusion holds with bound \(d\). A marked equivalence of the free loops directly matches the identity components since it respects at least one constant loop. The action classifiers on the marked identity components can be identified over \(D\) by transporting the \(\pi_n\) local systems, including their restriction to the marking. The universal unit section gives a positive extension factor in the marked slice. Equivalently, the action classifier in the undercategory is obtained by restriction of the classifier of the target's natural \(\pi_n\) local system. A homotopy of the marking induces precisely the corresponding transport of that local system. Thus the preceding product and integration argument applies there as well.

## Simply connected targets with a principal bottom-stage projection

**Theorem.** Let \(k\ge2\), and take two \((k-1)\)-connected \(\pi\)-finite spaces with bottom group in degree \(k\). Suppose each bottom Postnikov projection \(Y\to K(V,k)\), \(V=\pi_kY\), is a principal bundle up to homotopy for a grouplike space \(G\), which may depend on the target. An equivalence of their bare free-loop spaces implies an equivalence of the original spaces. In particular this holds for **every simply connected \(\pi\)-finite space with at most two nonzero homotopy groups**, in arbitrary degrees and with arbitrary Postnikov class. In the two-stage case any comparison with a simply connected \(\pi\)-finite target of unknown homotopy groups also works, since the groups in question are themselves detected.

**Proof.** Split the free loop space of the bottom Eilenberg–Mac Lane space as \(K(V,k)\times K(V,k-1)\). The composite \(LY\to K(V,k-1)\) is its \((k-1)\)-truncation. Its homotopy fibre, the \((k-1)\)-connected cover \(C_Y\), is exactly the space of vertical free loops over \(K(V,k)\): this is the homotopy pullback along the constant-loop section. For each point of a principal torsor, right translation identifies loops in its fibre based at that point with based loops of \(G\) at the identity. These identifications fit together over the whole bundle. Hence
\[
 C_Y\simeq Y\times\Omega G .
\]
The factor \(\Omega G\) is the \((k-1)\)-connected cover of \(\Omega Y\), by looping the bottom-stage fibration. The bare \(LY\) determines \(\Omega Y\) as a space. Choose a basepoint in the connected \(LY\). Exponential adjunction identifies \(\Omega LY\) with \(L\Omega Y\) at the constant loop, and the already established cancellation for grouplike \(\pi\)-finite H-spaces recovers \(\Omega Y\). One can also iterate \(L\Omega Y\simeq\Omega Y\times\Omega^2Y\) and cancel positive factors from the top degree down. Thus the factors \(\Omega G\) for both candidates are equivalent. They are nonempty, so multiplication by their weighted finite-probe counts is injective. Product cancellation and absolute weighted reconstruction finish the proof.

For two stages \(k<n\) the top projection is a principal \(K(\pi_nY,n)\)-bundle, hence satisfies the hypothesis. Here one can bypass H-space cancellation. Evaluation and its constant section give \(\pi_iLY=\pi_iY\oplus\pi_{i+1}Y\) for \(i\ge2\); descending from the top recovers all those finite abelian groups. The extra factor in the connected cover is exactly \(K(\pi_nY,n-1)\).

This principal projection result also respects a fixed connected marking \(J\) when \(\widetilde H^{k-2}(J;V)=0\). The marks admit lifts into the covers from the canonical constant-loop sections. Any difference between two compared lifts is an element of \([J,K(V,k-2)]\); the vanishing of reduced cohomology allows a constant deck translation to align them. For \(k=2\) this just says that two lifts of a connected mark to a universal cover differ by one deck transformation. Under the displayed splitting the marking in the second factor is constant. Its relative mapping counts are positive, so the weighted cancellation argument applies to marked probes. In particular every connected finite marking is allowed for simply connected three-types, including those with overlapping two-primary groups.

These are written arguments. Yanovski's extrapolation is an external theorem. General cancellation for arbitrary \(\pi\)-finite towers, including arbitrary two-primary higher stages, is not established by these arguments.
-/

/-!
# Loop cancellation at the prime two below a Mersenne exponent


Let r be a positive integer for which ℓ=2^r−1 is prime. For 2-primary π-finite n-types with n<r, their free loop spaces, without an iteration operator, determine the original types up to equivalence. For example, r=127 covers n≤126. The proof also applies to mapping spaces in a fixed marked slice when the fibre hypotheses hold. No unrestricted-height claim is made.

For every a≥1 take m=ord_(ℓ^a)(2) and the integers of the unramified degree-m extension of Q₂. Its additive group Λ is Z₂^m. Multiplication by a primitive ℓ^a root of unity gives an action of P=C_(ℓ^a) on Λ. Choose the generator on the order-ℓ subgroup H so its eigenvalues mod 2 are Frobenius conjugates of a fixed primitive ℓ-root. The weights in degree one of BΛ are therefore copies of {2^i : 0≤i<r} with a common sign, written in powers-of-two order. For r prime at least two the orbit length is r, since 2^r≡1 mod ℓ and 2^s−1<ℓ for s<r. Write this set as {2^i:0≤i<r}.

No sum of between one and r−1 such weights is zero modulo ℓ, including repetitions. Combine two copies of 2^i into one of 2^(i+1 mod r). Each carry reduces the number of summands by one while retaining a positive number of summands. The final subset represents an integer between 1 and ℓ, and represents zero only if all r bits occur. As Λ is torsion free its homology over F₂ is the exterior algebra on Λ/2Λ (filtered unions of free abelian groups). Thus (BΛ)_{hH} has zero positive F₂-cohomology in degrees through n by prime-to-two averaging. Its fundamental group Λ⋊H has no nontrivial image in a finite 2-group: H is killed and h−1 is invertible on Λ. Mapping this Borel construction into any 2-primary finite n-type S is equivalent by evaluation to S. On each component this follows by the based Postnikov tower; all local systems at the constant map are trivial, and the based mapping spaces into each Eilenberg–Mac Lane layer have zero homotopy groups by the cohomology vanishing and coefficient filtration.

Put U=Map(BΛ,S). Restricting along Z^m→Λ gives U≃Map((S¹)^m,S): maps of Λ into a finite 2-group factor through Λ/2^jΛ for some j, the mod-two cohomology comparison is an isomorphism, and the finite local coefficient modules appearing in obstruction theory have filtrations with trivial F₂ subquotients through their finite 2-group monodromy. In particular U has finite components and 2-groups as positive homotopy groups. The project's prime-to-ℓ homotopy-fixed-point congruence gives |U|_h≡|U^{hH}|_h mod ℓ^a. Indeed H is the intersection of the subgroups of P of index strictly less than ℓ^a. The right hand side is |S|_h by the Borel calculation. Since m≥1, the left hand side is determined by the bare free-loop space of S. Doing this for every a forces equality of the rational homotopy cardinalities for two S with equivalent loop objects (denominators prime to ℓ).

Apply the argument to S=Map(X,Y) for each finite probe X, or to the relative mapping space under a finite marking and over a finite base using the fibrewise free-loop object. Equality of all weighted probe counts gives equivalence by the project's finite marked reconstruction. For simply connected π-finite mixed-order spaces the finite product of their primary localizations, together with connectedness of their free loops, combines this case with odd-primary cancellation whenever the 2-primary height is <r. The primary splitting and the odd-primary cancellation use existing nilpotent localization and Yanovski's extrapolation, respectively. The general 2-primary height and general mixed nonnilpotent case remain outside this proof.

This argument uses the weighted marked reconstruction theorem and the prime-power fixed-point congruence for finite homotopy types. For odd-primary extrapolation see [Lior Yanovski, Homotopy Cardinality via Extrapolation of Morava-Euler Characteristics](https://arxiv.org/abs/2303.02603).
-/

/-!
# A bounded complete family of gluing tests

Fix a finite simplicial set L and a nonempty π-finite n-type Y. Allow all finite CW fillings under L and use homotopy pushout to glue. Put W = Map(S¹,Y), and let A be the group of homotopy classes of self-equivalences of W. For a filling P write H(P,Q) for the number of components of Map(P ∪ʰ_L Q,Y). Suppose [L,W] is nonempty; the empty case gives the zero matrix. Write r for the number of A-orbits in [L,W].

**Theorem.** The rational rank of H is exactly r. It is attained at source dimension D = max(dim L,n+1). Fix a degreewise finite Kan model W, let c be its number of components, select one vertex w_j in each, and let s be the number of cells of its D-skeleton. A pair of distinct orbits has a distinguishing filling with at most
\[
M=s+2\,\#\operatorname{cells}(L)+\binom c2+
  \sum_{j=1}^{c}\sum_{i=1}^n(|\pi_i(W,w_j)|-1)+cn(c-1)
\]
CW cells, for simplicial representatives of the boundary marks. There exist r actual fillings of dimension at most D and at most \(\#\operatorname{cells}(L)+\max(0,r-1)M\) cells each whose principal matrix K is nonsingular. These cell bounds use CW cells, including possible nonregular cells. For an explicitly supplied degreewise effective finite coskeletal Kan presentation the fillings, K and their simplicial descriptions can also be computed. No polynomial running time is required.

**Why loops occur.** Let B = Map(L,Y). A point of LB = Map(L,W) is a pair (b,g) of a boundary map and a loop in B based there. Restriction of maps on P has homotopy fibre F over b. The fibre of its free-loop restriction over (b,g) is the twisted loop space of F for transport along g, by pulling the restriction fibration back around that loop and taking sections. Its homotopy cardinality is exactly the number of components of F fixed by g. On an invariant connected component C evaluation has fibre the paths from x to the transport of x, equivalent to Ω(C,x). The product of its cardinality with the cardinality of C equals one. Other components give zero. Consequently the integer fixed-point statistic of a filling at (b,g) is precisely its weighted mapping count into the marked target (W,h), where h:L→W is the adjoint boundary loop. This identity makes previous finite marked reconstruction applicable to unweighted gluing.

For two pieces, components over a fixed b are the diagonal monodromy orbits on the product of the two sets of fibre components. Burnside's lemma gives H(P,Q) as a sum, over b up to component and g in π₁(B,b), of products of those two statistics divided by |π₁(B,b)|. Conjugate loops represent the same h up to homotopy. All weights are positive. Two h's have identical statistics on all fillings precisely when the marked targets (W,h) are equivalent, by weighted marked reconstruction. This is exactly membership in one A-orbit. We next bound a separating family directly.

**Finite witnesses.** Given a candidate mark h, take the mapping cylinder of L→sk_D W and its D-skeleton, retaining L. The map X→W induces isomorphisms on components and on π_i through n, since its omitted cells have dimension greater than D. Restriction identifies derived maps out of W into an n-type with maps out of X, including the prescribed mark. This follows either by cellular extension or by orthogonality for connected and truncated maps. The cylinder uses at most s+2 #cells(L) cells. On X select the vertices w_j. For every pair of different components attach an interval to test whether the image points lie in the same component. For every nonidentity element of each π_i at w_j attach one cone on a representative i-sphere to test whether that element maps to zero. A cone here means a single (i+1)-cell, and only its attaching map is used. These are the binomial and homotopy-order terms in M.

For each subset of these tests impose its attachments simultaneously. Write λ_i(C)=|Ωᶦ(C)|_h, with λ_(n+1)=1. The extension weight for a successful interval test is λ₁ on the image component, and for a successful cone test it is λ_(i+1). Unsuccessful tests contribute zero. To separate these known weights, at each marked vertex w_j wedge spheres in degrees 1 through n. A sphere in degree i multiplies the weight of a map by λ_i of the image component. Each coordinate has at most c distinct values across W, so ordinary interpolation uses at most c−1 copies of each sphere at each vertex. Joint interpolation, division by the positive extension weights, and inclusion-exclusion now recover the weight of maps X→W under the two prescribed boundary maps that are injective on components and all positive homotopy groups. The domain and codomain have the same finite component and group-order multisets. An injective map on components is bijective and the inequalities of group orders in each degree sum to equality; it induces isomorphisms on every group. Hence the selected weight is positive precisely when a self-equivalence carries h to the specified output mark. For h itself it is positive. For an inequivalent mark it is zero. Some filling in the displayed family distinguishes the pair. All test attachments have dimension at most D. This argument also works for n=0, with no sphere or group tests.

**From separation to a finite basis.** Gluing pieces with the common boundary still exposed multiplies their statistics pointwise. The unit filling L has constant statistic one. For each orbit i and each other orbit j pick a separating filling u_ij, subtract its value at j and divide by the value difference at i. The product of these r−1 normalized functions is the indicator of orbit i. Expanding expresses this indicator as a rational linear combination of statistics of actual gluings of at most r−1 fillings. Their CW cell counts satisfy the stated bound. The finite set of actual fillings so obtained spans the r coordinates. Choose r independent rows. Their principal gluing matrix K is their Gram matrix with positive rational orbit weights and is nonsingular. This proves the rank, dimension and size statements.

For effectivity with a finite coskeletal model, sk_D W and the finite boundary marks are computable. For an s₀-coskeletal target every simplicial map is specified through degree s₀. Thus self-maps and simplicial homotopies of them can be enumerated in finite tables, and invertible homotopy classes can be recognized by composition. A finite circle model yields an effective finite coskeletal W from such a Y, since taking its product with a domain before mapping to Y only uses the levels of that domain through s₀. Compute representatives of homotopy groups by based Kan simplices, explicitly choose the finite separating family above, evaluate each statistic, and row-reduce. Realizations and mapping cylinders of the finite simplicial attachments give finite polyhedral versions. The CW cell count is distinct from the number of simplices after subdivision.

**One family at every arithmetic precision.** For any fillings P,Q let e(P) be the row of its r integer counts against the basis. Finite rank gives
\[
 H(P,Q)=e(P)K^{-1}e(Q)^{\mathsf T}.
\]
For a prime p let a be the exponent in the largest p-primary elementary divisor of K, equivalently the least a≥0 with \(p^a K^{-1}\) p-integral. If two e-vectors agree modulo \(p^{k+a}\), all their gluing counts agree modulo \(p^k\). This follows by multiplying the displayed identity over the local integers. For primes outside the divisors of det K, the implication holds with a=0, its converse holds by using the basis fillings themselves, and the rank modulo p is exactly r. Vanishing of every larger integer minor gives the upper bound in characteristic p. This precision criterion applies even at primes dividing a boundary monodromy order. It gives a sufficient precision bound at exceptional primes; a specific family can need fewer digits.

The graph connection-rank model is László Lovász, [The rank of connection matrices and the dimension of graph algebras](https://arxiv.org/abs/math/0408232). For the homotopy-cardinality pairing and finite path integrals see David Reutter and Christopher Schommer-Pries, [Semisimple Field Theories Detect Stable Diffeomorphism](https://arxiv.org/abs/2206.10031). The observer interpolation identity is formalized below.
-/

/-!
# Bilinear counting on affine and projective fibres

Fix a finite field \(k=\mathbb F_q\). The input is the explicit coefficient tensor of \(b:U\times V\to W\). Put \(M(u)=b(u,-)\) and \(Z=\#\{(u,v):M(u)v=0\}\). The left-punctured count uses \(u\ne0\). Projective pairs require both vectors nonzero and identify independent scalar multiples on each side.

## Encoding a formula with two consecutive contraction ranks

For every Boolean 3-CNF with \(n\) variables and \(s\) satisfying assignments, a deterministic polynomial-time construction gives dimensions \(d=n+1\), \(N\), and a homogeneous bilinear map with \(U=k^d\), \(V=k^N\) such that

1. every \(u\ne0\) has contraction nullity zero or one;
2. exactly \((q-1)s\) nonzero \(u\) have nullity one;
3. each satisfying assignment gives exactly one projective pair, with efficient encoding and decoding.

In particular \(Z=q^N+(q^d-1)+(q-1)^2s\). Exact counting is \(\#\mathrm P\)-hard under a one-query polynomial-time metric reduction already in this rank-spread-one family, which admits relative randomized approximation. The counting relation is in \(\#\mathrm P\). The projective count on the constructed family is parsimoniously \(\#\mathrm{SAT}\)-hard, and can be verified by guessing canonical projective representatives.

### A homogeneous projective test

Use coordinates \(u=(h,x_1,\ldots,x_n)\). On the affine chart \(h=1\), make a polynomial \(R(x)\) which is precisely the indicator of Boolean satisfying assignments on \(k^n\). Multiply the \(n\) factors \(1-[x_i(x_i-1)]^{q-1}\) by one factor per clause. The clause factor is one minus the product of three false-literal indicators, using \(1-x_i\) for a positive literal and \(x_i\) for a negative literal. Short clauses use their actual length. Every factor has bounded degree and a bounded number of monomials at fixed \(q\). Let \(e\) be the sum of their degrees, and homogenize each factor separately with \(h\) to its indicated degree. Denote their homogeneous product by \(R_h\).

Choose a common degree \(D\) divisible by \(q-1\), at least \(d(q-1)\), and strictly larger than \(e\). Take \(D\ge2\). Put \(A(u)=h^{D-e}R_h(u)\). Its value is zero on \(h=0\). At \(h\ne0\) its value is \(R(x/h)\) since \(h^D=1\).

Order the coordinates of \(u\) as \(u_1,\ldots,u_d\), and form the homogeneous polynomial
\[
 E(u)=\sum_{i=1}^d u_i^{D-i(q-1)}u_i^{q-1}
              \prod_{j<i}(u_i^{q-1}-u_j^{q-1}).
\]
On nonzero vectors exactly the summand at the first nonzero coordinate contributes, and it contributes one. Thus \(P=E-A\) vanishes on a nonzero vector precisely when \(h\ne0\) and \(x/h\) is a satisfying Boolean assignment.

There is a polynomial-size layered arithmetic branching program for \(P\) in which every source-to-sink path has length \(D\) and every edge is labelled by a homogeneous linear form. A monomial of degree \(a\) is a path of length \(a\), with its scalar coefficient included on one edge. Put paths in parallel for each bounded-degree homogeneous factor and concatenate factors. Each summand of \(E\) is also a product of such factors and single-coordinate monomials. Compose all the summands and \(-A\) in parallel, sharing only source and sink. Constant scalar factors can be absorbed on an adjacent edge. This supplies the claimed program directly, without expanding the full polynomial.

### Making every nonzero parameter invertible

Construct \(K=\mathbb F_{q^d}\) with a fixed \(k\)-basis and identify \(u\) with \(\xi\in K\). For fixed characteristic, an irreducible polynomial of degree \(d\) can be found deterministically in time polynomial in \(d\). Multiplication in the chosen basis is an explicit bilinear map. [Shoup, New algorithms for finding irreducible polynomials over finite fields](https://www.shoup.net/papers/detirred.pdf)

Give the program source one scalar \(t\in k\), regarded as \(y_{\rm source}=t\in K\). Each of its \(I\) internal vertices has one private \(y_j\in K\). The right dimension is \(N=1+dI\). Impose a \(K\)-valued equation for each internal vertex \(j\),
\[
 \xi y_j=\sum_{i\to j}\ell_{ij}(u)y_i,
\]
and impose \(\sum_{i\to{\rm sink}}\ell_{i,{\rm sink}}(u)y_i=0\). Multiple edges contribute separately. On expanding \(K\)-coordinates these are homogeneous bilinear equations over \(k\). Their explicit coefficient array has polynomial size.

For \(\xi\ne0\), the internal equations are triangular and uniquely determine the \(y_j\) from \(t\). At depth \(a\) their values are the source-to-vertex path sum times \(t/\xi^a\). The sink equation is precisely \(P(u)t/\xi^{D-1}=0\). Hence every nonzero \(u\) contributes either \(1\) or \(q\) right vectors as asserted. At \(u=0\) every right vector satisfies all equations, giving the \(q^N\) term. Normalizing \(h=1\) and \(t=1\) selects the unique representatives of a projective solution. These checks give all three conclusions of the theorem.

## The effect of deleting the single left zero vector

For every fixed \(q\), relative approximation of the left-punctured count is \(\#\mathrm{SAT}\)-equivalent under approximation-preserving reductions. The hard instances have a positive count even on unsatisfiable formulas.

Use \(j\) independent copies of the right variables with a common \(u\), imposing the same equations on each copy. The left-punctured count is exactly
\[
   H=(q^d-1)+(q^j-1)(q-1)s.
\]
For desired error \(0<\varepsilon\le1\), take \(j=O(d+\log(1/\varepsilon))\) so that \((q^d-1)/[(q^j-1)(q-1)]\le\varepsilon/16\). Ask once for a relative \(\varepsilon/8\) estimate of \(H\) and divide it by \((q^j-1)(q-1)\). On the oracle's success event, comparison with \(1/2\) gives zero exactly when \(s=0\). For \(s\ge1\) the scaled estimate is within the required relative error, by the displayed inequality. Membership in \(\#\mathrm P\) gives the reverse reduction by parsimonious Boolean compilation. This construction uses no named nonzero vector. The unrestricted oracle on the replicated instance has the additional term \(q^{jN}\), so the punctured and full approximation conclusions have different scope.

**The same promise gives deterministic approximation before puncturing.** Let \(d=\dim U\), \(N=\dim V\), and fix a rational \(\eta>0\). On the promise that every nonzero contraction has rank at least \((1+\eta)d\), the full \(Z\) has a deterministic fully polynomial-time approximation scheme. Indeed
\[
  0\le (Z-q^N)/q^N=\sum_{u\ne0}q^{-\operatorname{rank} M(u)}\le q^{-\eta d}.
\]
For \(\varepsilon\ge q^{-\eta d}\) return \(q^N\). For smaller \(\varepsilon\), enumerate every \(u\), since \(q^d<(1/\varepsilon)^{1/\eta}\), and sum the kernel sizes exactly. Both regimes run in polynomial bit time.

The hard family obeys the same promise with \(\eta=1\). Adjoin two independent \(K\)-valued right coordinates \(y\) with equations \(\xi y=0\). They add \(2d\) to \(N\) and add exactly \(2d\) to the rank for every nonzero \(u\), preserving all nonzero kernels. After right replication the smallest nonzero-contraction rank only increases. On one common promise, the full count therefore has a deterministic approximation scheme and is exactly \(\#\mathrm P\)-hard, the left-punctured count is approximation-equivalent to \(\#\mathrm{SAT}\), and the projective count is parsimoniously \(\#\mathrm{SAT}\)-hard.

For the project's unmarked finite-field lifting family already equivalent up to positive rescaling to \(Z\) over \(\mathbb F_p\), the exact metric reduction transfers to the underlying unmarked lift count. In the geometric construction the left vector is its lower cohomology class \(u\in H^2(X;\mathbb F_p)\). At a single \(u\) the upper contribution is \(p^{b_D}/|\operatorname{im} M(u)|=p^{b_D-b_1}|\ker M(u)|\), where \(b_i=\dim H^i(X;\mathbb F_p)\) and the loop domain is \(H^1(X;\mathbb F_p)\). Restricting to \(u\ne0\) therefore preserves the same computable positive scale term by term. The restricted unmarked lifting count is approximation-equivalent to \(\#\mathrm{SAT}\) over every prime field in the family. This is a condition on the lower class of a lift; the source has no pinned value for that class.

## A hardness transfer for the full count over every finite field

Approximating the number of all common invariant subspaces of an explicit tuple of linear maps \(A_1,\ldots,A_k:H\to H\) over \(k_0=\mathbb F_q\) admits a one-query approximation-preserving reduction to the full bilinear count over \(k_0\). In particular the full count is \(\#\mathrm{BIS}\)-hard over every fixed finite field. The hard systems can be made using just three shared bilinear forms evaluated on a rectangular array of variable vectors. The previous project transfer from binary matroids applies in characteristic two.

Put \(a=\dim H\), add \(A_0=I\), and use \(t\) left vectors \(x_j\in H\) and \(t\) right covectors \(\lambda_i\in H^*\). Impose all the homogeneous bilinear equations \(\lambda_i A_\ell x_j=0\). Let \(Z_t\) be their full count. Write \(S=\langle x_1,\ldots,x_t\rangle\) and \(E(S)=\sum_{\ell=0}^k A_\ell S\). For \(t\ge a\), the number of ordered \(t\)-tuples spanning a specified \(s\)-plane is \(\prod_{i=0}^{s-1}(q^t-q^i)\), by counting surjections. There are \(q^{t(a-\dim E(S))}\) right tuples annihilating its images. Consequently
\[
 {Z_t\over q^{ta}}
 =\sum_{S\le H}\left(\prod_{i=0}^{\dim S-1}(1-q^{i-t})\right)
 q^{-t(\dim E(S)-\dim S)} .
\]
The exponent difference is nonnegative, with equality exactly at common invariant subspaces. Their factors lie between \(1-q^{a-t}/(q-1)\) and \(1\), using the sum of the omitted powers. Every other term is at most \(q^{-t}\). There are at most \(q^{a^2}\) subspaces, since every subspace is the span of some ordered \(a\)-tuple. Put \(t=a^2+a+\lceil\log_q(16/\varepsilon)\rceil+2\). If \(m\) counts invariant subspaces, then \(m\ge1\) and the normalized oracle value lies in \([(1-\varepsilon/16)m,m+\varepsilon/16]\). A relative \(\varepsilon/4\) estimate suffices. The dimensions, explicit coefficient list, and bit length of the scaling factor are polynomial.

To encode independent sets in a bipartite graph, make its height-two poset, with a lower vertex below an upper vertex for each edge. Independent sets are exactly antichains, in bijection with ideals by taking downward closure and maximal elements. Realize its ideals as the common invariant subspaces of two matrices \(D,A\). For every vertex use a distinct monic irreducible polynomial over \(k_0\), and let \(D\) act by its companion matrix on the corresponding block. For \(m_0\) vertices one can choose degrees \(r=O(\log_q(m_0+2))\). The number of monic irreducibles of degree \(r\) is at least \((q^r-\sum_{i\le r/2}q^i)/r\), by counting elements of exact degree in \(\mathbb F_{q^r}\). Enumeration and testing all monic polynomials of a sufficient such degree is polynomial at fixed \(q\). Polynomial projectors in \(D\) separate the blocks by coprimality. Each block is simple as a \(k_0[D]\)-module. Hence every \(D\)-invariant subspace is exactly a sum of vertex blocks. For each edge give \(A\) a nonzero matrix block from the upper vertex to the lower, and set every other block to zero. A sum of vertex blocks is invariant under \(A\) exactly when it is an ideal. The three forms in the grid are therefore those of \(I,D,A\). Via the project's unmarked realization, the full lift count in that family is \(\#\mathrm{BIS}\)-hard over every prime field.

## A broader approximation scheme for the full count

Write \(T(u,v,\lambda)=\lambda(b(u,v))\) on \(U,V,W^*\). Character orthogonality identifies the normalized count \(Z/(|U||V|)\) with the additive-character bias of \(T\). This number is invariant under permutation of its modes and multiplicative on direct sums. Quotienting any mode by its radical leaves the bias unchanged.

For a concise tensor compute its centroid, consisting of triples of endomorphisms \((a,b,c)\) in the three modes which have the same effect when applied to an argument of \(T\). This is a linear system of polynomial size. Its algebra is commutative. To see the critical equality, for two triples one can transfer the two operators on the first argument to the second and third arguments in either order. They then commute because they act on distinct arguments. Conciseness implies commutation on the first mode and cyclically on all modes. Transferring consecutive operators and using that commutation also shows closure under componentwise composition. For background on the center method for multilinear forms see [Huang, Lu, Ye and Zhang](https://arxiv.org/abs/2110.07915).

The primitive orthogonal idempotents of this commutative algebra can be obtained deterministically in polynomial time at fixed \(q\). Solve \(a^q=a\) by linear algebra. In a finite commutative algebra the resulting subalgebra is \(k^m\), with one coordinate per local factor. Indeed a local factor has finite residue field, whose solutions to \(a^q=a\) lie in \(k\). In the corresponding coset any nilpotent difference \(n\) satisfying \(n^q=n\) is zero. Split the identity successively by the basis elements of this fixed subalgebra, using \(1-(a-t)^{q-1}\) for each \(t\in k\) as the coordinate-level projectors and dropping zero products. At every step there are at most the algebra dimension many nonzero orthogonal projectors. The final list consists of the primitive idempotents because basis functions separate the coordinates of \(k^m\). Images of these idempotents in the three modes give the finest direct-sum blocks. Mixed evaluations are zero by moving orthogonal idempotents between arguments. A further block splitting would give a further centroid idempotent.

**Blockwise approximation theorem.** Fix \(c\). There is a fully polynomial randomized approximation scheme on instances where each nonzero indecomposable block has some mode in which the ranks of all nonzero contractions differ by at most \(c\log_q L\), where \(L\) is the total explicit input length. Neither the splitting nor choices of modes need be supplied.

For a chosen mode of positive dimension \(a\), a nonzero uniform coordinate gives \(X=q^{-r}\) where \(r\) is its contraction rank. The variable \(Y=q^{-a}+(1-q^{-a})X\) is a nonnegative unbiased estimator of that block's bias \(\mu\) in every mode. In a good mode \(\operatorname{Var}(Y)/\mu^2\le L^c\), since the maximum/minimum ratio of \(Y\) is at most \(L^c\).

For completeness, an unknown good mode can be used safely. Fix per-block error \(\eta\le1/2\) and failure probability \(\delta\). For each mode form \(J=\lceil\log(6/\delta)/\log(1+\eta)\rceil\) independent sample means, each based on at least \(2J L^c/(\delta\eta^2)\) independent draws. Take the minimum of those means within each mode, then the maximum over modes. Markov's inequality bounds the chance that any one mode has its minimum above \((1+\eta)\mu\) by \((1+\eta)^{-J}\). In a good mode Chebyshev's inequality and a union bound show that its minimum falls below \((1-\eta)\mu\) with probability at most \(\delta/2\). These estimates give the desired two-sided guarantee. For \(m\) blocks use \(\eta=\varepsilon/(4m)\), \(\delta=1/(8m)\), and multiply estimates and the known cardinality scale. This is polynomial in \(L\) and \(1/\varepsilon\), with constant success probability. A zero tensor has bias one. Standard median amplification gives arbitrary confidence. The integer and rational arithmetic has polynomial bit length.

As a family outside the single-mode spread criterion, take \(T(x,y,z)=\sum_{i=1}^n x_i y_i z_i\). All three modes have spread \(n-1\), while each computed block has spread zero. Its exact count is \((2q-1)^n\). The scheme also permits different good modes in different blocks. The full unrestricted relative-approximation complexity is open in this argument.
-/

open scoped BigOperators

namespace LensFourFrontiers

theorem finite_observation_interpolation {I K : Type*} [Fintype I] [DecidableEq I] [Field K]
    (u : I → I → I → K) (sep : ∀ i j, i ≠ j → u i j i ≠ u i j j)
    (f : I → K) (x : I) :
    (∑ i, f i * ∏ j ∈ Finset.univ.erase i,
      ((u i j x - u i j j) / (u i j i - u i j j))) = f x := by
  classical
  rw [Finset.sum_eq_single x]
  · have h : (∏ j ∈ Finset.univ.erase x,
        ((u x j x - u x j j) / (u x j x - u x j j))) = 1 := by
      apply Finset.prod_eq_one
      intro j hj
      exact div_self (sub_ne_zero.mpr (sep x j (Finset.ne_of_mem_erase hj).symm))
    rw [h, mul_one]
  · intro i _ hi
    have hx : x ∈ Finset.univ.erase i := Finset.mem_erase.mpr ⟨hi.symm, Finset.mem_univ _⟩
    have h : (∏ j ∈ Finset.univ.erase i,
        ((u i j x - u i j j) / (u i j i - u i j j))) = 0 := by
      exact Finset.prod_eq_zero hx (by simp)
    rw [h, mul_zero]
  · simp

end LensFourFrontiers
