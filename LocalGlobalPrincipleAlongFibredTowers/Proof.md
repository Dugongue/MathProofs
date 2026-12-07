# Local–global principle along fibred towers: proofs

Status: written proof, not independently audited.

## 0. Setting and conventions

A system is a finite list of polynomials over Q̄[z]; its solution variety X → A¹ (projection to z). An entire solution is a holomorphic section of X(C) → C. B always denotes a finite subset of C ("vertical" bad points); a closed subset of a variety over A¹ is *horizontal* if every component dominates A¹, *vertical* if it lies over a finite set. A *germ of X at t* is a holomorphic section of X over a small disc around t.

A holomorphic map p : Z → Y of complex spaces is an *elliptic submersion over an open set Ω ⊂ Y* if p is a submersion at every point of p⁻¹(Ω) and every point of Ω has a neighbourhood U with a holomorphic vector bundle E → p⁻¹(U) and a holomorphic map s : E → p⁻¹(U) with p ∘ s = p on E, s(0_w) = w and ds_{0_w}(E_w) = ker dp_w (a fibre-dominating spray). Example: a holomorphic fibre bundle with fibre a complex Lie group, a homogeneous space, Cᵏ, (C*)ᵏ, or a smooth flexible affine variety; an étale-locally trivial algebraic family with such a fibre.

## 1. The cited theorem, checked against the source

**(F) Forstnerič, The Oka principle for multivalued sections of ramified mappings, Forum Math. 15 (2003) 309–328 (arXiv math/0107039), Theorem 2.1.** Hypotheses, as stated there: X is an irreducible Stein space; h : Z → X a holomorphic map from a complex space Z; X_0 ⊂ X a closed complex subvariety containing h(br_h), where br_h is the set of z ∈ Z at which Z is singular, or X is singular at h(z), or dh_z is not surjective; h is an elliptic submersion over X ∖ X_0. If F : X → Z is a continuous section that is holomorphic on an open set containing X_0, then for every k there is a homotopy F_t of continuous sections, each holomorphic near X_0 and tangent to F to order k along X_0, with F_0 = F and F_1 holomorphic on X. (Addition: approximation on holomorphically convex compacts.)

Checks of the earlier use (repository package EntireSolutionsInSprayFibredFamilies, Theorem A, X = C, X_0 = B finite): all hypotheses are as stated there; Z need not be Stein or smooth, fibres may be non-compact or compact. Two further points used below:

(F1) X_0 may be any closed complex subvariety of C, that is, any closed discrete subset, **including an infinite one**. Nothing in the statement restricts X_0 to be finite.

(F2) The introduction of Forstnerič, arXiv math/0110201, states that the same result holds when h is only a *subelliptic* submersion outside the ramification locus. We use (F2) only in the conditional statement of the companion package EntireSolutionsInSurfaceFamilies, never in a proved statement here.

## 2. The local–global principle with infinitely many bad points

**Lemma 2.1 (plane minus a discrete set).** Let T ⊂ C be closed and discrete (finite or infinite), and for t ∈ T let D_t be closed discs around t, pairwise disjoint, with radii small enough that the family is locally finite. Let D'_t ⊂ D_t be the concentric open discs of half radius, and Ω = C ∖ ∪ D'_t. There is a closed 1-dimensional subcomplex G ⊂ Ω containing every circle ∂D'_t, such that Ω strong-deformation retracts onto G, and G is a union of the circles ∂D'_t and of arcs α_j, each arc joining two circles or one circle to infinity.

*Proof.* Any two infinite closed discrete subsets of R² are ambiently homeomorphic (each is the vertex set of a proper embedded ray-like tree; standard), and a finite one of size n is ambiently homeomorphic to {0, …, n − 1}. So we may assume T = {0, 1, 2, …} (or {0, …, n − 1}) with discs of radius 1/4 and D'_t of radius 1/8 (an ambient homeomorphism carries a locally finite family of disjoint discs to a family of disjoint topological discs; we shrink inside them; all statements are topological). Let G be the union of the circles |w − t| = 1/8, of the segments [t + 1/8, t + 1 − 1/8] on the real axis, and of the ray (−∞, −1/8]; in the finite case add the ray [n − 1 + 1/8, ∞). Then C ∖ (G ∪ ∪D'_t) has exactly two components, the parts U₊, U₋ of Ω above and below G, and the closure of each in Ω is homeomorphic to a closed half-plane whose boundary line is the corresponding half of G. A closed half-plane strong-deformation retracts onto its boundary line; doing this on both halves gives the retraction of Ω onto G. G is a subcomplex of a CW structure on Ω. ∎

**Theorem 2.2 (local–global along a discrete set).** Let Z → C be a holomorphic map of complex spaces, T ⊂ C closed and discrete, and suppose that over C ∖ T, Z → C is a C⁰ fibre bundle with connected fibres and an elliptic submersion. Then Z → C has a holomorphic section if and only if it has a germ at every t ∈ T. Moreover, for any k, a holomorphic section can be chosen agreeing with the given germs to order k at every t ∈ T.

*Proof.* Necessity is trivial. Fix germs σ_t on discs D_t as in Lemma 2.1. Build a continuous section over G: on each circle ∂D'_t take σ_t; on each arc α joining two circles the bundle over α is trivial (α is contractible) with a path-connected fibre, so there is a continuous section over α with the prescribed end values; on a ray to infinity take any continuous section starting at the prescribed value. Z|_Ω → Ω is a fibre bundle over a paracompact space, hence a Hurewicz fibration, and G ↪ Ω is a closed cofibration and a homotopy equivalence; so the section over G extends over Ω (Strøm's lifting property, as in the earlier package). Together with σ_t on D_t this is a continuous section of Z → C, holomorphic on the open set ∪ D'_t ⊃ T. Apply (F) with X = C, X_0 = T (closed subvariety by (F1)): br_h lies over T, and h is an elliptic submersion over C ∖ T. The tangency clause of (F) gives agreement to order k along all of X_0 = T. ∎

**Remark 2.3.** Topology of the fibre plays no role beyond connectedness: the graph G has no 2-cells, so no obstruction class appears, however many points T has. This is why fibres with non-trivial π_1 (C*, elliptic curves) cause no global condition.

## 3. Towers

Let X → Y → A¹ be morphisms of Q̄-varieties, p : X → Y, q : Y → A¹. An entire solution of X is a pair (s, s̃): s an entire section of Y and s̃ a holomorphic section of s*X := C ×_{s, Y} X → C.

**Definition 3.1.** p is *Oka-type off E* (E ⊂ Y Zariski closed) if over Y° = Y ∖ E, p is surjective, a C⁰ fibre bundle with connected fibres, and an elliptic submersion. E is decomposed as E = E_h ∪ E_v (horizontal and vertical parts); E_v lies over a finite set B.

Examples. (a) The generic fibre of p (over the function field of Y) is isomorphic to A^k, or to a form of G_m^k, or to a homogeneous space of a linear algebraic group, or to a flexible affine variety: then p is algebraically trivial (resp. étale-locally trivial) over a dense Zariski open subset of Y, so p is Oka-type off its complement. Since forms of A¹ and of G_m over a field of characteristic 0 are A¹ and a conic minus a degree-2 divisor, every A¹-fibration and every C*-fibration (general fibre A¹, resp. C*) is Oka-type off a proper closed subset. (b) A finite étale map of degree > 1 is an elliptic submersion but has disconnected fibres, so it is not Oka-type; see Section 5 for why this case must be excluded.

**Theorem 3.2 (tower principle).** Let p be Oka-type off E. Let s be an entire section of Y with s(C) ⊄ E. Then s lifts to an entire section of X if and only if for every t in the closed discrete set T_s = s⁻¹(E) the germ of s at t lifts to a germ of X.

*Proof.* Z = s*X → C is a complex space over C; over C ∖ T_s it is the pull-back of the bundle X|_{Y°}, hence a C⁰ bundle with connected fibres, and the pull-back of local sprays of p over neighbourhoods in Y° are fibre-dominating sprays of Z → C (the vertical tangent space of Z at (z, x) is ker dp_x). A germ of Z at t is exactly a lift of the germ of s at t. Apply Theorem 2.2. ∎

So **everything about X beyond Y is local**, but when E has a horizontal part the local conditions sit at the infinitely many points where s crosses E_h. Sections lying inside E (s(C) ⊂ E) are entire solutions of the lower-dimensional system p⁻¹(E) and are treated by induction.

**Corollary 3.3 (vertical towers).** If E is vertical (E = E_v over B), X has an entire solution iff Y has an entire section s, not inside E, whose germs at the finitely many points of s⁻¹(E) ⊂ B lift to X, or p⁻¹(E) has one.

**Lemma 3.4 (Hensel openness).** Let σ be a germ of Y at b that lifts to a germ τ of X, with τ(D ∖ {b}) inside the locus where X and Y are smooth and p is submersive. Then there is N such that every germ σ' of Y at b with σ' ≡ σ mod (z − b)^N lifts.

*Proof.* Choose resolutions X̃ → X, Ỹ → Y that are isomorphisms over the smooth loci, with p lifting to p̃ : X̃ → Ỹ (resolve Y first, then the closure of the graph). τ and σ lift to germs τ̃, σ̃ (Riemann extension, as in Lemma 2.1 of the earlier package); germs σ' close to σ lift to germs σ̃' close to σ̃ to order N − c (the lift to Ỹ is given by rational functions of the coordinates, regular along σ̃). Now X̃, Ỹ are manifolds near τ̃(b), σ̃(b), and the minors of dp̃ along τ̃ vanish at b to some finite order e (they do not vanish identically, by the submersivity hypothesis on the punctured disc). Tougeron's implicit function theorem (the analytic Hensel lemma: if f(τ̃) ≡ 0 mod t^{2e+1} with the ideal of maximal minors of df along τ̃ containing t^e, there is an exact solution ≡ τ̃ mod t^{e+1}), applied to the equation p̃(x) = σ̃'(t) in the unknown arc x(t), gives a lift once σ̃' ≡ σ̃ mod t^{2e+1}. ∎

**Corollary 3.5 (vertical towers over decidable bases).** Let E be vertical. (i) If Y is spray-fibred (in the sense of the earlier package), X has an entire solution iff X has a germ at every b ∈ B (on a common candidate component) or p⁻¹(E) has an entire solution. Decidable. (ii) If Y is a family of hyperbolic curves (fibre dimension one), the entire sections of Y are polynomial of computably bounded degree (repository packages EntireSolutionsOfTranscendenceDegreeOne, UnconditionalPolynomialSectionsOfCurveFamilies), and X is decidable provided the lifting test is uniform over the bounded-degree family (Lemma 3.6).

*Proof of (i).* If X has germs τ_b, their projections σ_b are germs of Y; Theorem A of the earlier package with jet interpolation (its Remark 2) gives an entire section s of Y with s ≡ σ_b to order N_b (from Lemma 3.4); then s lifts at each b, and Theorem 3.2 applies. The converse is trivial. ∎

**Lemma 3.6 (uniformity, sketch).** For a constructible family {s_c : c ∈ P} of polynomial sections of Y (P ⊂ A^M constructible over Q̄), the set of c ∈ P for which s_c lifts to an entire solution of X is constructible and computable.

*Sketch.* For polynomial s_c, T_{s_c} is finite; by Theorem 3.2, s_c lifts iff s_c*X has germs at the finitely many points of s_c⁻¹(E), which by Proposition B of the earlier package is the existence of a multiplicity-one component in a principalization of the fibre divisor. Run the principalization algorithm over the generic point of each irreducible component of P; it specialises correctly over a dense open subset; recurse on the complement (Noetherian induction). ∎

(Only Lemma 3.6 is a sketch; its use is flagged wherever it occurs.)

## 4. Horizontal degenerations with classical multiplicity: the root-cover reduction

Let p be Oka-type off E and let E_1, …, E_r be the horizontal components of E (each a curve or divisor in Y, dominating A¹).

**Definition 4.1.** E_i has *classical multiplicity m_i* if, on an embedded resolution of (X, p*E_i) over a Zariski neighbourhood of the generic point of E_i: every component of the total transform of p*E_i has multiplicity divisible by m_i; and some component of p*E_i (on X itself) dominating E_i has multiplicity exactly m_i and, near its general point, X is smooth with local coordinates (a, x, w) in which δ_i ∘ p = x^{m_i}·u (u a unit, δ_i a local equation of E_i) and (a, δ_i) restrict to local coordinates on Y with a ∘ p independent of x (a "good component"). m_i = 1 is allowed (then E_i is *reduced-liftable*).

**Lemma 4.2 (local lifting at a general point of E_i).** There is a finite set Σ_i of points of E_i such that, for every germ σ of Y crossing E_i at a point outside Σ_i with ord(δ_i ∘ σ) = k, σ lifts to X iff m_i divides k.

*Proof.* (⇒) A lift τ, pushed to the resolution, satisfies k = ord(δ_i ∘ p ∘ τ) = Σ_j μ_j·ord(x_j ∘ τ) over the components through the point, all μ_j divisible by m_i. (⇐) Outside Σ_i (finitely many points, where the good component's general point fails to exist in the fibre) choose a point of the good component; with δ_i = x^{m_i}u and the other coordinates free, set w = const and solve x^{m_i}·u(a(t), x, w) = δ_i(σ(t)) = t^{k}·v(t) (v a unit): with k = m_i k' the substitution x = t^{k'}ξ gives ξ^{m_i}·u(…) = v(t), solvable for ξ(t) by the implicit function theorem since u(·) and v(0) are units. ∎

Points of Σ_i lie over finitely many z; we add them to B.

**Hypothesis (P).** For each i with m_i > 1 there is δ_i, regular on Y off fibres over B, with div δ_i = E_i + m_i G_i + (vertical), G_i effective. (Holds whenever the generic fibre Γ of Y over K = Q̄(z) has factorial coordinate ring up to m_i-th powers; e.g. Γ = A¹_K, Γ = split C*_K; for twisted C*_K it holds unless deg E_i is odd and m_i even.)

**Theorem 4.3 (root-cover reduction).** Under (P), suppose every horizontal component of E has classical multiplicity. For e = (e_{i,b}) ∈ ∏ {0, …, m_i − 1}^B let
  Y'_e = { (y, g_1, …, g_r) : y ∈ Y, g_i^{m_i}·∏_{b∈B}(z − b)^{e_{i,b}} = δ_i(y) },
replaced by its normalisation (sections lift to it by the finite-map Riemann extension argument), and X'_e the normalisation of X ×_Y Y'_e. Then X has an entire solution not inside p⁻¹(E) iff for some e, X'_e has an entire solution. Each X'_e → Y'_e is Oka-type off E'_e ∪ (vertical), where E'_e is the preimage of E_h, and every germ of Y'_e crossing E'_e at a point not over B lifts. Hence, by Theorem 3.2, X'_e has an entire solution iff Y'_e has an entire section whose germs at the finitely many points over B lift. **Y'_e has the same fibre dimension as Y.**

*Proof.* Let (s, s̃) be an entire solution of X with s(C) ⊄ E. By Lemma 4.2, at every zero t ∉ B of δ_i ∘ s that is a crossing with E_i, m_i | ord_t; at crossings with G_i the order of δ_i ∘ s is a multiple of m_i by construction; zeros at b ∈ B have arbitrary order k = m_i q + e_{i,b}. So the divisor of δ_i ∘ s / ∏(z − b)^{e_{i,b}} is m_i times an effective divisor; by Weierstrass it is g^{m_i}·exp(h), and g_i := g·exp(h/m_i) gives the point (s, g) of Y'_e. The pair ((s, g), s̃) is a section of X ×_Y Y'_e, not inside the non-normal locus (which lies over E_h ∪ B), so it lifts to the normalisation (finite map, Riemann extension). Conversely a section of X'_e maps to one of X.

Lifting at general points of E'_e: near a general point of the good component, δ_i = x^{m_i}u; on X ×_Y Y'_e, g^{m_i}·c = x^{m_i}u with c a local unit, so the normalisation splits into m_i sheets g = ζ x (u/c)^{1/m_i}; on each sheet the coordinates (a, x, w) map to (a, g) with ∂g/∂x a unit at x = 0, so X'_e → Y'_e is submersive at that point and every germ crossing there lifts (implicit function theorem). Off E'_e, X'_e → Y'_e is the pull-back of X|_{Y°} along the finite map Y'_e → Y, étale over Y° ∖ ∪ G_i ... and over G_i the map Y'_e → Y is ramified, but X|_{Y°} is a bundle there so the pull-back is still a C⁰ bundle with fibre-dominating sprays pulled back. So X'_e → Y'_e is Oka-type off E'_e ∪ (vertical), and Theorem 3.2 applies with only the vertical conditions remaining. Fibre dimension: each g_i is determined up to an m_i-th root of unity by y when δ_i(y) ≠ 0. ∎

**Corollary 4.4.** If Y has fibre dimension one and every horizontal component of E has classical multiplicity and (P) holds, entire solvability of X is decidable (using Lemma 3.6 when Y'_e is hyperbolic; unconditionally when every Y'_e is spray-fibred).

*Proof.* Each Y'_e is a fibre-dimension-one family: its candidate components are spray-fibred (fibres A¹, C*, or compact genus ≤ 1 after completing — not needed since Y'_e is affine) or hyperbolic. Spray-fibred: Corollary 3.5(i) for X'_e → Y'_e. Hyperbolic: Corollary 3.5(ii). ∎

## 5. The naive tower lemma is the whole problem

**Proposition 5.1 (kill).** Consider the statement (N): "if p : X → Y is an elliptic submersion over Y ∖ E for some Zariski closed E ⊂ Y, not necessarily vertical, and entire solvability of Y (with its jet conditions) is decidable, then entire solvability of X is decidable". (N) implies that Hilbert's tenth problem over O(C) with coefficients in Q̄[z] is decidable.

*Proof.* Let X be any system with irreducible generic fibre of dimension d. By Noether normalisation over K = Q̄(z) there is a finite morphism X_K → A^d_K; spreading out gives p : X → Y = A^d × A¹ which is finite étale over the complement of a closed E ⊂ Y (branch locus, plus the fibres over finitely many z). A finite étale map is an elliptic submersion (zero-dimensional fibres; the zero bundle is a dominating spray). Y = A^{d+1} → A¹ has entire sections with any prescribed jets. So (N) would decide X. ∎

The hypothesis of Definition 3.1 that finite maps violate is connectedness of fibres. For u² = y over Y = A² → A¹ the lifting condition is still local (y ∘ s has only even-order zeros), but in general a finite cover imposes a monodromy condition on the base section that is not local at the crossing points (the pulled-back cover of C ∖ T_s must be trivial on a sheet). The content of Proposition 5.1 is that horizontal liftability conditions at infinitely many crossings carry the full difficulty of the problem: Section 4 removes them when they are classical multiplicity conditions on an Oka-type fibration, and nothing removes them in general.

**Remark 5.2 (where the remaining difficulty sits).** Combining Theorem 3.2 with the earlier package: for a tower X → Y → A¹, (i) Oka-type fibres over anything: reduced to local conditions along the base section (Theorem 3.2); classical ones reduce to a base of the same fibre dimension (Theorem 4.3); (ii) hyperbolic fibres over a base whose entire sections are polynomial of bounded degree: the pull-back of X along a polynomial section is a family of hyperbolic curves (or hyperbolically embedded varieties) over C, whose entire sections are polynomial again, so the whole tower is polynomial; (iii) hyperbolic fibres over a base with transcendental sections: the pull-back s*X is a family over C with transcendental moduli and neither the Oka principle nor the extension theorem applies. Regime (iii) is the residual case; its simplest instance is analysed in the companion package EntireSolutionsInSurfaceFamilies.
