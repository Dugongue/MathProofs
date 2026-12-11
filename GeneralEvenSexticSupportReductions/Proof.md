# General even sextic fourfolds: reductions and obstructions for divisor support — full arguments

Status: informal, not independently audited. The generalized Hodge conjecture for the general smooth even sextic fourfold remains OPEN. Nothing here proves it.

## 0. Setting and notation

Coordinates \(X_0,X_1,X_2,Y_0,Y_1,Y_2\) on \(\mathbb P^5\), \(\tau(X,Y)=(X,-Y)\). \(B\subset\mathbb P^{235}\) is the open set of smooth even sextics \(F\) (even total degree in \(Y\)), \(X_F=\{F=0\}\). \(H_F=H^4(X_F,\mathbb Q)^\tau\), which contains \(h^2\); \(V_F^\pm\) are the \(\pm\) parts of primitive \(H^4\); \(V^-=H^4(X_F,\mathbb Q)^-\) (all anti-invariant classes are primitive). \(\Omega_F\) spans \(H^{4,0}\) and is \(\tau\)-odd. \(R=R_F=S/J(F)\).

Facts taken from the hodge.computer sextics book (Chapter 4, §4.1 and §4.4) and from Griffiths' residue theory, re-derived where used:

- (G1) Under the residue isomorphism, invariant primitive \(H^{3,1},H^{2,2},H^{1,3}\) correspond to \(R_6^-,R_{12}^-,R_{18}^-\), of dimensions \(208,866,208\); anti-invariant \(H^{4-p,p}\) corresponds to \(R_{6p}^+\): dimensions \(1,218,\dim R_{12}^+,218,1\). (The \(\tau\)-odd residue volume form flips parity.) \(\dim R_6^+=236-18=218\).
- (G2) The infinitesimal period map in an even direction \(\xi\in S_6^+\) is multiplication by \(\xi\) in \(R\), up to a nonzero scalar per graded piece.
- (G3) Theorem of §4.4 (hodge.computer): a polarizable subvariation of the invariant primitive variation over a dominant finite-type base change is zero or everything once its \((3,1)\) part is nonzero; a generic certificate for one target yields generic divisor support; generic support converts back to certificates for all \(q=1,2\) targets (their Chapter 1).
- (G4) Diamond (arXiv 2603.29157): divisor support of \(H_F\) is equivalent to the existence of certificates \((v,D)\) for all odd targets \(A\) of degree \(12\) with \(q=2\).
- (G5) Specialization: if \(H\) is divisor-supported at the geometric generic point of \(B\), it is supported at every point of \(B\). (Spread the support over an open set, take the closure of the divisor family in the relative Hilbert scheme of \(\mathcal X\to B\), and use that the locus where a flat family of sub-Hodge structures lies in the image of the Gysin map from the resolved fibre divisor is closed; this is the standard specialization argument used by Voisin.)

Everything labelled "ours" below is new to this package unless credited.

## 1. The uniform-bound equivalence (ours; analogue of a "uniform witness" theorem)

Fix an odd target \(A\in S_{12}^-\) whose class is nonzero for every \(F\in B\) (e.g. any odd monomial with exponents \(\le4\), nonzero in the Fermat Jacobian ring; nonvanishing is then generic and that is all we use). For \(d\ge0\) put \(w=Dv\), a polynomial vector field of degree \(d+7\), and

\[
\Psi_d(F,D,w,Q)=D^2A-2D\,\mathrm dF(w)+F\bigl(D\operatorname{div}w-w\cdot\nabla D\bigr)-F^3Q\in S_{2d+12},
\]

with \(D\in S_d\), \(Q\in S_{2d-6}\) (\(Q=0\) if \(2d<6\)).

**Lemma 1.1.** For \(F\in B\), a Diamond certificate for \((q,A)=(2,A)\) with denominator \(D\) of degree \(d\), \(F\nmid D\), exists iff \(\Psi_d(F,D,w,Q)=0\) for some \(w,Q\).

*Proof.* \(v=w/D\), so \(\operatorname{div}v=\operatorname{div}w/D-w\cdot\nabla D/D^2\). Multiplying \(A-2\,\mathrm dF(v)+F\operatorname{div}v\) by the unit \(D^2\) of \(S_{(F)}\) gives \(\Psi_d+F^3Q\). A smooth hypersurface of dimension \(\ge 2\) is irreducible, so \(F\) is prime and \(F^3\mid P\) in \(S_{(F)}\) iff \(F^3\mid P\) in \(S\) (if \(uP=F^3Q'\) with \(F\nmid u\), unique factorization gives \(F^3\mid P\)). ∎

Let \(\Sigma_d\subset B\) be the set of \(F\) admitting such a certificate with \(\deg D\le d\).

**Lemma 1.2.** \(\Sigma_d\) is constructible.

*Proof.* It is the projection to \(B\) of the quasi-projective incidence \(\{\Psi_{d'}=0,\ F\nmid D\}\), \(d'\le d\) (the condition \(F\nmid D\) is open: it is the complement of the image of the closed set \(\{D=FE\}\), and is automatic for \(0\ne D\), \(d<6\)). Chevalley. ∎

*Caveat (closedness).* We do not claim \(\Sigma_d\) is closed. In a weighted-projective compactification of \((D,w,Q)\) (weights \(1,1,2\); \(\Psi_d\) is weighted homogeneous of degree 2), the closure of the incidence contains degenerate solutions \((D,w,Q)=(0,w,0)\) with \(w\) arbitrary, and limits with \(F\mid D\). So a "bounded witness locus is Zariski closed" statement does not transfer verbatim; constructibility is what is used below.

**Theorem 1.3 (ours).** The following are equivalent:
1. \(H_F\) is divisor-supported for every \(F\in B\);
2. \(H_F\) is divisor-supported for the geometric generic \(F\);
3. there is \(d\) such that \(\Sigma_d\) contains a nonempty Zariski-open subset of \(B\);
4. there is \(d\) and a Zariski-dense subset \(P\subset B\) (any set: countable, special points, points over \(\overline{\mathbb Q}\)) with \(P\subset\Sigma_d\).

*Proof.* (1)⇒(2) trivial; (2)⇒(1) by (G5). (2)⇒(3): by (G3)/(G4) a certificate exists over \(\overline{\mathbb C(B)}\); it has finitely many algebraic coefficients, so it spreads over a nonempty open of a finite étale-type base change, whose image in \(B\) contains a nonempty open set where the specialized certificate is valid (\(F\nmid D\) is open). Its degree is some \(d\). (3)⇒(4) trivial. (4)⇒(3): a constructible set containing a Zariski-dense set is dense, and a dense constructible subset of an irreducible variety contains a nonempty open. (3)⇒(2): a constructible set containing a dense open contains the generic point, so the incidence fibre over \(\operatorname{Spec}\mathbb C(B)\) is nonempty and has a point over \(\overline{\mathbb C(B)}\): a generic certificate for one nonzero target; (G3) gives generic support. ∎

**Corollary 1.4 (KILL of route "union of proved families").** Every family on which hodge.computer proves support has projective equation locus of dimension at most \(127\) in \(\mathbb P^{235}\) (their table in §4.1: 127, 111, 91, 60, 55, 53, 24; the one-reflection locus, 161, is not proved). Their union lies in a proper closed subset \(C\subsetneq B\). Hence, even with a uniform degree bound \(d\) on all of them, (4) is not met, and Theorem 1.3 gives nothing. Fullness of the span of their tangent spaces at intersection points is irrelevant: \(C\) itself (e.g. two transversal hyperplanes) is a constructible set with that property which is not dense. Any successful propagation must use a pointwise statement at a single point (§§3–4), or infinitely many families whose union is Zariski dense with a uniform degree bound (by Theorem 1.3, a bound is necessary: \(\Sigma_d=\Phi_1\cup\dots\cup\Phi_d\) is compatible with a dense union and no dense \(\Sigma_d\)).

*Test on a known family.* Within the block-sign split locus \(B_{3+3}\) (its own irreducible \(G\)-stable variety), Theorem 1.3 with \(B\) replaced by \(B_{3+3}\) and target nonzero there is equivalent to their full-support theorem on that locus. Consistent; nothing new is claimed there.

## 2. The anti-invariant part carries no coniveau (ours, standard method)

**Lemma 2.1.** At the Fermat sextic, \(R_6^+\cdot R_6^+=R_{12}^+\).

*Proof.* \(R\) has the basis of monomials with all exponents \(\le4\), and a product of basis monomials is either a basis monomial or zero. Let \(u\) be a basis monomial of degree 12 with even \(Y\)-degree \(s\). Choose an even \(t\) with \(\max(0,s-6)\le t\le\min(6,s)\) (the interval has even endpoints, so is nonempty in even integers). Distribute \(t\) among the \(Y\)-exponents of \(u\) and \(6-t\le12-s\) among the \(X\)-exponents, below the exponents of \(u\). This gives a degree-6 even divisor \(a\mid u\) with \(u/a\) also even of degree 6, both reduced. ∎

Surjectivity of a multiplication map is a Zariski-open condition on \(F\in B\) (rank of a matrix with entries polynomial in \(F\), dimensions constant on \(B\)), so it holds on a dense open \(O\subset B\).

**Lemma 2.2 (anti-invariant rigidity).** Let \(T\to B\) be dominant with \(T\) smooth connected, and \(U\subset V^-\) a rational sub-VHS of the pullback with \(U\subset F^1\cap\overline{F^1}\) (coniveau \(\ge1\)). Then \(U=0\). In particular a very general even sextic has no nonzero sub-Hodge structure of coniveau \(\ge1\) in \(H^4(X,\mathbb Q)^-\), and in particular no anti-invariant Hodge classes.

*Proof.* \(U^\perp\) (polarization complement in \(V^-\)) is a rational sub-VHS. \(U^{0,4}=0\) gives \(\Omega\in U^\perp\). Pick \(t\in T\) where \(T\to B\) is submersive with image in \(O\) (generic smoothness). Higgs stability and (G1),(G2): \(U^\perp\supset\theta_\xi\Omega\) for all even \(\xi\), which span \(R_6^+\cong H^{3,1}(X)^-\); and \(\theta_\xi\theta_\eta\Omega\), spanning \(R_6^+R_6^+=R_{12}^+\cong H^{2,2}(X)^-\). Being rational, \(U^\perp\) is stable under conjugation, so \(U^\perp=V^-\) at \(t\), hence everywhere; \(U=0\). For the very general point, a sub-HS at a very general point extends to a sub-VHS over a dominant base change (countably many Hodge loci). ∎

**Corollary 2.3 (necessary condition for a deformable support; ours).** Let \(F_0\in B\) and \(\varphi:\widetilde E\to X_0\) be a proper map from a smooth projective threefold, birational onto a divisor. Suppose \(\varphi\) extends to a family \(\varphi_t:\widetilde E_t\to X_{F_t}\) over a base \(T\) dominating \(B\) (a neighbourhood of \(F_0\) in the analytic topology suffices: it is then dominant onto a Euclidean open set). Then
\[
\operatorname{pr}^-\varphi_*H^2(\widetilde E,\mathbb Q)=0,\qquad\text{i.e. }\ \varphi_*H^2(\widetilde E)\subset H^4(X_0,\mathbb Q)^\tau .
\]

*Proof.* After shrinking \(T\), \(\Lambda_t=\varphi_{t*}H^2(\widetilde E_t)\) is a flat sub-VHS (constant rank, morphism of VHS). So is \(\Lambda+\tau\Lambda\) (Gysin image of \(\varphi\sqcup\tau\varphi\)), and its anti-invariant part equals \(\operatorname{pr}^-\Lambda\), of coniveau \(\ge1\) (Gysin images from a threefold have coniveau \(\ge1\)). Lemma 2.2 gives \(\operatorname{pr}^-\Lambda=0\). ∎

This applies to the support itself, not to every support at \(F_0\): a limit of generic supports may acquire extra components whose image contains anti-invariant classes.

**Corollary 2.4 (numerics at every point; the first is hodge.computer's §4.4 bound).** If \(\varphi=\bigsqcup\varphi_i:\bigsqcup\widetilde E_i\to X_F\) supports \(H_F\) at any \(F\in B\), then \(\sum h^{2,0}(\widetilde E_i)\ge208\) and \(\sum h^{1,1}(\widetilde E_i)\ge867\).

*Proof.* \(\varphi_*\) is a morphism of Hodge structures \(H^2(\widetilde E)(-1)\to H^4(X)\), strict, with image \(\supset H_F\); compare \((3,1)\) and \((2,2)\) parts: \(208\) and \(866+1\) (the \(+1\) is \(h^2\)). ∎

## 3. First-order obstruction to deforming an immersed support (ours)

**Theorem 3.1 (obstruction formula).** Let \(X\) be a smooth projective fourfold with \(K_X\cong\mathcal O_X\), trivialized by \(\Omega\), and \(\varphi:\widetilde E\to X\) an immersion of a smooth projective threefold (e.g. the normalization of a divisor whose singularities are transversal self-crossings). Let \(\xi\in H^1(X,T_X)\). Then \((\widetilde E,\varphi)\) deforms over the first-order deformation \(X_\xi\) iff
\[
\varphi^*(\iota_\xi\Omega)=0\ \text{ in } H^1(\widetilde E,\Omega^3_{\widetilde E})=H^{3,1}(\widetilde E)
\iff \langle\theta_\xi\Omega,\ \varphi_*\beta\rangle_X=0\ \ \forall\beta\in H^{0,2}(\widetilde E).
\]

*Proof.* The normal bundle \(N_\varphi=\varphi^*T_X/T_{\widetilde E}\) is a line bundle with \(N_\varphi\cong\varphi^*K_X^{-1}\otimes K_{\widetilde E}\cong K_{\widetilde E}\); explicitly \(\varphi^*T_X\to K_{\widetilde E}\), \(v\mapsto\varphi^*(\iota_v\Omega)\), kills \(T_{\widetilde E}\) (a 4-form evaluated on four vectors of a 3-dimensional space) and is surjective since \(\varphi\) is immersive and \(\Omega\) nowhere zero. By Horikawa's deformation theory of holomorphic maps with varying source, \(\xi\) lifts iff the image of \(\varphi^*\xi\in H^1(\varphi^*T_X)\) in \(H^1(N_\varphi)\) vanishes (exact sequence \(H^1(T_{\widetilde E})\to H^1(\varphi^*T_X)\to H^1(N_\varphi)\)). That image is \(\varphi^*(\iota_\xi\Omega)\). Serre duality pairs \(H^1(K_{\widetilde E})\) perfectly with \(H^2(\mathcal O_{\widetilde E})=H^{0,2}\), and the projection formula gives \(\int_{\widetilde E}\varphi^*(\iota_\xi\Omega)\wedge\beta=\int_X\iota_\xi\Omega\wedge\varphi_*\beta\); \(\iota_\xi\Omega\) represents \(\theta_\xi\Omega\) up to a nonzero constant. ∎

*Test 1 (K3 analogue, classical).* Same proof for an immersed curve \(C\to S\) in a K3 surface: \(N=K_C\), \(H^1(K_C)\cong\mathbb C\) dual to \(H^{0,0}(C)\), \(\varphi_*1=[C]\): \(C\) deforms along \(\xi\) iff \(\langle\theta_\xi\sigma,[C]\rangle=0\), i.e. iff \([C]\) stays of type \((1,1)\) to first order. This is the classical statement.
*Test 2.* \(\widetilde E=X\cap V(G)\) smooth: \(H^{0,2}(\widetilde E)=0\) by Lefschetz, so no obstruction; indeed hypersurface sections deform trivially. Also: its Gysin image is \(\mathbb Qh^2\), consistent with the need for singular supports.
*Test 3 (no paradox for non-even sextics).* For an arbitrary smooth sextic and all \(\xi\), the \(\theta_\xi\Omega\) span \(H^{3,1}\), so first-order deformability in all directions forces \(\varphi_*H^{0,2}=0\): no transcendental classes, matching the absence of coniveau in the full primitive \(H^4\).

**Corollary 3.2 (invariant classes never obstruct; ours).** Let \(F_0\in B\) and \(\varphi\) an immersed support in \(X_0\). Then \(\varphi\) deforms to first order along every even deformation iff
\[
\operatorname{pr}^-\varphi_*H^{0,2}(\widetilde E)=0 .
\]
In particular the invariant transcendental part of the Gysin image, which is what must be supported, contributes nothing to the first-order obstruction.

*Proof.* For \(\xi\in S_6^+\), \(\theta_\xi\Omega\in H^{3,1}(X_0)^-\) because \(\Omega\) is odd and \(\xi\) even, so \(\langle\theta_\xi\Omega,w\rangle=\langle\theta_\xi\Omega,\operatorname{pr}^-w\rangle\). The \(\theta_\xi\Omega\) span \(H^{3,1}(X_0)^-\cong R_6^+\) (a quotient of \(S_6^+\)) at every \(F_0\in B\), and \(H^{3,1,-}\times H^{1,3,-}\to\mathbb C\) is perfect. ∎

Compared with hodge.computer's count for surface sections (§4.6 "A dimension count for surface sections", motions minus invariant two-forms always negative): there the obstruction space is \(H^{2,0}(D)^\tau\), invariant, and is hit; for divisor supports the obstruction space \(H^{3,1}(\widetilde E)\cong H^{0,2}(\widetilde E)^\vee\) is large (\(\ge208\)-dimensional by Cor. 2.4) but its pairing with even deformations factors through the anti-invariant Gysin image. So that dimension obstruction has no divisor-level analogue.

## 4. A single-point criterion (ours; the all-orders step is CONDITIONAL)

Call an immersed support \(\varphi\) *semiregular* if \(\varphi_*:H^{0,2}(\widetilde E)\to H^{1,3}(X_0)\) is injective (equivalently the map \(H^1(N_\varphi)\cong H^{0,2}(\widetilde E)^\vee\to(\varphi_*H^{0,2})^\vee\) is injective; this is the analogue of Bloch's semiregularity map).

**Theorem 4.1 (single-point criterion).** Let \(F_0\in B\) and \(\varphi:\widetilde E\to X_0\) be an immersion of a smooth projective threefold onto a divisor such that
1. \(\varphi_*H^2(\widetilde E)\subset H^4(X_0,\mathbb Q)^\tau\);
2. \(\varphi\) is semiregular;
3. \(\varphi_*H^{2}(\widetilde E)\) contains a class with nonzero component in \(H^{3,1}(X_0)^\tau\).

Assume the semiregularity principle for immersions: *if the Hodge-theoretic obstruction (the flat transport of \(\varphi_*H^{0,2}\) staying orthogonal to \(\Omega_t\)) vanishes to all orders and \(\varphi\) is semiregular, then \(\varphi\) is unobstructed.* Then \(H_F\) is divisor-supported for every \(F\in B\).

*Proof given the principle.* By 1, the flat transport \(\Lambda\) of \(\varphi_*H^2\) lies in \(H^\tau\), and \(\Omega_t\in H^-\), so \(\Lambda\perp\Omega_t\) identically: the Hodge-theoretic obstruction vanishes to all orders. By 2 and the principle, the relative deformation space of \(\varphi\) is smooth over the germ of \(B\) at \(F_0\), hence surjects onto it; spread algebraically (relative Hom/Hilbert schemes), we get a family of supports over a base dominating \(B\). The Gysin image is a polarizable sub-VHS of the invariant variation with nonzero \((3,1)\) part by 3, so by (G3) it is all of the invariant primitive variation at the generic point, and (G5) gives every point. ∎

At first order the conclusion is unconditional (Cor. 3.2). The principle is the exact analogue of Bloch's theorem for embedded local complete intersections (where the semiregularity map lands in \(H^{p+1}(\Omega^{p-1})\)); for a divisor in a fourfold Bloch's map lands in \(H^2(\mathcal O_X)=0\) and controls only \([Z]\), not the singularity type, which is why a version for maps is needed. We have not verified that the published literature on deformations of maps contains it in this form: it is the one unproved step.

**Corollary 4.2 (shape of a minimal support; ours).** If \(\varphi\) satisfies 1–3 and deforms over a dominating base (in particular under the principle), then \(h^{2,0}(\widetilde E)=208\) and \(\varphi_*:H^{2,0}(\widetilde E)\to H^{3,1}(X_0)^\tau\) is an isomorphism; moreover \(h^{1,1}(\widetilde E)\ge867\).

*Proof.* By 1 and 2, \(\varphi_*\) embeds \(H^{2,0}(\widetilde E)\) in the 208-dimensional \(H^{3,1}(X_0)^\tau\); by the deformation, (G3), and Cor. 2.4 at the generic point (Hodge numbers of \(\widetilde E_t\) constant), \(h^{2,0}\ge208\). ∎

This is the analogue, for even sextics, of a Beauville–Donagi-type correspondence (a threefold whose holomorphic 2-forms are exactly the invariant \((3,1)\) forms). It gives a concrete search target.

**Remark 4.3 (curve-swept supports are excess phenomena).** Maps from genus-\(g\) curves to a Calabi–Yau fourfold have virtual dimension \((\dim X-3)(1-g)=1-g\); for an embedded curve \(h^1(N_C)=h^0(N_C)-(1-g)\). A two-parameter family of curves sweeping a divisor (as in the curve-family corollary of §4.4) therefore needs excess dimension \(\ge g+1\), stable under all even deformations, with obstruction space of dimension \(\ge g+1\) at every member. Rational curves on such fourfolds generically move in one-parameter families and sweep only surfaces. This is not a no-go (excess can be forced by the symmetry), but it locates the burden.

## 5. Certificate-level single-point criterion (ours)

Let \(\mathcal I_d=\{\Psi_d=0,\ F\nmid D\}\subset B\times S_d\times S_{d+7}^{6}\times S_{2d-6}\) (restricted to the correct parities), and \(\pi:\mathcal I_d\to B\).

**Theorem 5.1.** (a) Let \(p_0=(F_0,D_0,w_0,Q_0)\in\mathcal I_d\). If the scheme \(\Psi_d^{-1}(0)\) is smooth at \(p_0\) (equivalently: its local dimension equals \(\dim\ker d\Psi_{d,p_0}\); a sufficient condition is that \(\operatorname{rank}d\Psi_{d,p_0}\) equals the generic rank of \(d\Psi_d\) on the whole parameter space) and
\[
\partial_F\Psi_d(p_0)(S_6^+)\subset\operatorname{im}\partial_{(D,w,Q)}\Psi_d(p_0),
\]
then \(\pi\) is submersive at \(p_0\), \(\Sigma_d\) contains a Euclidean neighbourhood of \(F_0\), and \(H_F\) is supported for all \(F\in B\).
(b) Conversely, if \(H\) is generically supported, then for some \(d\) there is a point \(p_0\) of the reduced scheme \((\Psi_d^{-1}(0))_{\mathrm{red}}\), smooth on its component \(Y\), with \(T_{p_0}Y\to T_{F_0}B\) surjective.

*Proof.* (a) Under smoothness, \(T_{p_0}\Psi^{-1}(0)=\ker d\Psi_{p_0}\). Given \(\delta F\), the inclusion gives \((\delta D,\delta w,\delta Q)\) with \(\partial_F\Psi(\delta F)+\partial_{(D,w,Q)}\Psi(\delta D,\delta w,\delta Q)=0\), a tangent vector projecting to \(\delta F\). So \(\pi\) is a submersion at a smooth point; its image contains a Euclidean open set, which is Zariski dense; \(F\nmid D\) is open; apply Theorem 1.3 (4)⇒(1). The rank condition: rank is lower semicontinuous, so a point of maximal rank has locally constant rank, and the constant-rank theorem makes the zero set a submanifold with tangent space the kernel. (b) Theorem 1.3 gives a component of \(\mathcal I_d\) dominating \(B\); generic smoothness in characteristic zero applied to the reduced component gives the point. ∎

The first-order condition is linear algebra at one point (sizes: \(\dim S_{2d+12}\) equations). The smoothness hypothesis is the analogue of semiregularity in §4 and is the hard part; for \(\deg D<6\) note \(F\nmid D\) is automatic. A certificate produced by a proved family at a general point \(F_0\) of the family automatically satisfies the inclusion for \(\delta F\) tangent to the family (when the construction is algebraic in \(F\)), so only the normal space, of dimension \(\ge235-127=108\), needs checking.

## 6. Uniform versions of the known mechanisms (KILLED as uniform routes)

- **Quadratic composition.** hodge.computer's table "Larger quadratic spaces" gives presentation loci of dimensions \(127,175,225,235\) for \(r=3,4,5,6\). Since \(225<235\), the general even sextic is not composed through any proper subspace \(N\subsetneq S^2Y^*\) (and by the same count not through a proper subspace in the \(X/Y\) mirror orientation). The only presentation is \(r=6\): the Veronese map \(Y\mapsto v_2(Y)\), i.e. the quotient \(X\to X/\tau\) itself, which is the original problem. For generic \(4\)-dimensional systems (\(b_4=10\), no quadratic relation) the map \(\mathbb P^2\to\mathbb P^3\) is birational onto a quartic Steiner surface, so no finite quotient beyond \(\tau\) appears; degree-two cases force a quadratic relation and an extra involution, i.e. reflection-type families, which are proper closed loci. The degree-four net map, which the Chapter 3C mechanism uses, exists exactly on the 127-dimensional locus.
- **Additive splittings.** The \(3+3\) and \(4+2\) loci have dimensions \(55\) and \(60\). A general even sextic is not a sum of members of proved families in any way that transports supports: divisor support is not additive in \(F\).
- **Interpolation.** On a line \(L\subset\mathbb P^{235}\) joining members of two proved families, \(\Sigma_d\cap L\) is constructible, hence finite or cofinite; finitely many known points carry no information about cofiniteness.

## 7. What remains

The general case is reduced (Theorem 1.3) to a uniform degree bound on any Zariski-dense set, and pointwise (Theorems 4.1, 5.1) to one support or one certificate at one point satisfying an orthogonality condition (unconditional at first order) plus a semiregularity/smoothness condition (the obstruction). No known support is known to satisfy the conditions of Theorem 4.1; in particular we have not determined whether the supports produced on the proved families have Gysin image inside \(H^4(X_0)^\tau\) or are immersed. That is the first concrete test to run.
