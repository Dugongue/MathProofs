# The Steinitz closing equation and Grünbaum's rationality conjecture — proofs

Status: informal, not independently audited.

## 0. Setting and what is inherited

Notation follows BidegreeThreeConfigurationsHaveOneClosingEquation (below: BTC). A line-scheme S = (𝒫, ℒ, I) has a *faithful* realisation over a field K if points x_p ∈ P²(K) and lines y_ℓ ∈ P²*(K) can be chosen with x_p ∈ y_ℓ ⟺ (p, ℓ) ∈ I, points pairwise distinct, lines pairwise distinct. An *exact* realisation is faithful and, in addition, has no collinear triple of points outside the declared lines. Everything below holds for both notions; "admissible" means the open conditions of the chosen notion. Faithful realisation of a combinatorial (n₃) configuration is Grünbaum's notion of a geometric (n₃) configuration.

The Levi graph G(S) is bipartite on 𝒫 ⊔ ℒ with edge set I. Bidegree (≤ 3, ≤ 3) means max degree ≤ 3. A *construction order* σ lists the vertices so that each v has at most two earlier neighbours; B(v) denotes the earlier neighbours and F(v) the later ones. The tower T_σ (BTC §2) is built step by step: |B(v)| = 0 adds a factor P² (a free object), |B(v)| = 1 adds a P¹-bundle (a point on a known line, or a line through a known point), |B(v)| = 2 restricts to the open set where the two back-objects are distinct and sets v to their join or meet.

We use four facts from BTC. We re-read each proof and found them correct.

- **(I1) BTC Lemma 1.1.** A connected graph of max degree ≤ 3 that is not 3-regular is 2-degenerate. A connected 3-regular graph minus any vertex is 2-degenerate. (Every nonempty subgraph H of such a graph has a vertex with a neighbour outside H, or of degree ≤ 2.)
- **(I2) BTC Lemma 2.1, Cor 2.3.** T_σ is smooth over ℤ with geometrically irreducible rational fibres, and its relative dimension is 2N − |I|. The realisation space R(S) is an open subscheme U_σ of T_σ.
- **(I3) BTC Thm 4.1.** Let C be a connected (n₃) configuration, L = {a, b, c} one of its lines, and σ a construction order of G(C) − L. Then T = T_σ has relative dimension n + 1, and R(C) is an open subscheme of the Cartier divisor V(f), where f = det(x_a, x_b, x_c).
- **(I4) BTC Lemma 4.4.** Over an infinite field the Levi components can be realised independently. R(S) is open in the product of the R(S_t).

## 1. The kill test

The fit asked whether the forcing gadget, the chaining and the virtual-line steps of DesarguesForcingAndTheConcurrenceWallAtThree can be redone with every point on ≤ 3 lines and every line of ≤ 3 points. They cannot, and the obstruction does not depend on the gadget.

**Proposition 1.1 (one equation per regular component).** Let S have bidegree (≤ 3, ≤ 3) with r Levi components that are 3-regular. Then R(S) is an open subscheme of a subscheme of a smooth rational tower cut out by r equations, one closing determinant per regular component. Every non-regular component contributes no equation at all.

*Proof.* This is BTC Thm 4.5, assembled from (I1)–(I4): a non-regular component has a construction order (I1), so its realisation space is open in a tower (I2). A regular component C is a tower plus det(x_a, x_b, x_c) = 0 (I3). Components multiply (I4). ∎

**Consequences for the fit.**
1. A Desarguesian virtual line costs two declared lines at each target point and adds one equation. Inside bidegree (3, 3) its targets must have point-degree ≤ 1 before the gadget is attached. Then the gadget is itself 2-degenerate, so by Prop. 1.1 it adds no equation: it can only create forced coincidences (BTC Remark 3.3). The same holds for every balanced gadget.
2. Slot count. Give every object 3 slots. In a free construction the object added last has at least one unused slot: a determined object uses 2 of its slots and a semi-free or free object uses fewer. So a free construction is never an (n₃) configuration. Saturating it needs at least one incidence between objects that are already placed, which is an equation. By Prop. 1.1 a connected (n₃) configuration needs exactly one such incidence: Steinitz' "one incidence".
3. So a reduction from Th_∃⁰(K) to (n₃) realisability, if one exists, must put the whole polynomial system into the single closing determinant f_C. This is the open universality question of BTC §7, equivalently Pisanski's question CG-Open15 in the ∃ℝ compendium (Schaefer–Cardinal–Miltzow, arXiv 2407.18006, opened).

**Proposition 1.2 (Steinitz' last incidence).** Steinitz' theorem (Dukes–Iwasaki, arXiv 1801.10326, Thm 2.3, opened: every combinatorial (n₃) configuration has a representation of all but at most one incidence) is (I1) applied to G(C) − L. For a connected C and a line L = {a, b, c}, "the last incidence of a Steinitz realisation can be made straight" is equivalent to R(C) ≠ ∅, i.e. to the existence of an admissible point of T with f = 0.

*Proof.* (I3). The choice of L is immaterial, because R(C) is intrinsic. ∎

## 2. The fit implies a counterexample to Grünbaum's conjecture

**Grünbaum's conjecture (GC)** (B. Grünbaum, *Configurations of Points and Lines*, 2009; stated as Conjecture 1 in J. Solymosi, arXiv 2408.09370, opened): every (n₃) configuration with a real realisation has a rational realisation. Solymosi records it as open in general. It is known for n ≤ 12 (Sturmfels–White, quoted as Solymosi Thm 1) and for n = 13 (Kocay, quoted there). For the ten 10₃ configurations, rational realisations are Zariski-dense in the real ones (Sink, arXiv 2312.07542, Thm 1.1, opened).

**Theorem 2.1 (dichotomy).** Fix one realisation notion (faithful or exact).
(a) If GC holds, then for every (n₃) configuration C, C is realisable over ℚ iff C is realisable over ℝ. Hence realisability of (n₃) configurations over ℚ is decidable; it lies in ∃ℝ and so in PSPACE.
(b) If realisability of (n₃) configurations over ℚ is undecidable, then GC fails. In particular the target of the fit, Th_∃⁰(ℚ)-hardness of (n₃) realisability, implies that GC fails.
(c) Suppose there is a reduction F ↦ C_F from finite systems over ℤ to (n₃) configurations such that, for K ∈ {ℚ, ℝ}, C_F is realisable over K iff F has a zero in K. This is the form of Theorems A and B of DesarguesForcingAndTheConcurrenceWallAtThree. Then C_{x² − 2} is an explicit counterexample to GC.
(d) The universality of closing polynomials (BTC §7, Open Question 1), in its uniform form, implies (c).

*Proof.* (a) A rational realisation is a real one, and GC gives the converse. Realisability over ℝ is a sentence of the existential theory of ℝ with integer coefficients, decidable by Tarski and in ∃ℝ by definition. For disconnected C, (I4) reduces to the components, and each component of an (n₃) configuration is a connected (n₃) configuration.
(b) is the contrapositive of (a). Th_∃⁰(ℚ) is undecidable (Bhargava–Burungale: ℤ is Diophantine in ℚ), so the fit gives undecidability.
(c) x² − 2 has a zero in ℝ and none in ℚ.
(d) A uniform universality theorem yields the reduction in (c). ∎

**Remark 2.2.** The dichotomy needs nothing about the shape of the reduction. Any proof that the fit holds over ℚ refutes a conjecture that was checked by hand up to n = 13. Conversely, any proof of GC rules out the fit over ℚ and makes the problem decidable. GC itself does not decide whether realisability over ℝ is ∃ℝ-hard.

## 3. Where rationality holds and where it fails

**Theorem 3.1 (rationality outside (n₃)).** Let S have bidegree (≤ 3, ≤ 3), and suppose every Levi component of S is non-regular or is a regular component whose closing determinant vanishes identically in characteristic 0 (a theorem configuration such as Pappus or Desargues). If S has a real realisation, then the rational realisations are dense in the real realisations in the Euclidean topology.

*Proof.* By (I1)–(I4), R(S) is an open subscheme U of a product of towers, which is again a tower T over ℤ. For a theorem component, f ≡ 0 and R is open in its tower (BTC Cor 4.2(a)). We show by induction on the steps that T(ℚ) is dense in T(ℝ). Open immersions preserve the property. A P²-factor preserves it, since P²(ℚ) is dense in P²(ℝ). For a P¹-bundle T_i → T_{i−1}, trivialise over a standard open set defined over ℤ (one coordinate of the back-vector w is nonzero; ker w is then spanned by two explicit integer-polynomial vectors). Over it T_i ≅ T_{i−1} × P¹ locally, and a product of two spaces with dense rational points has dense rational points. Finally U(ℝ) is open in T(ℝ). If it is nonempty it meets T(ℚ), and U(ℚ) = U(ℝ) ∩ T(ℚ) is dense in U(ℝ). ∎

**Proposition 3.2 (failure at bidegree (4, 3); cited).** N. Elkies' configuration, as presented in Solymosi's appendix (arXiv 2408.09370, opened), has 10 points and the 11 collinear triples

  (1,5,10) (3,5,8) (4,5,7) (2,5,9) (1,3,7) (4,8,10) (1,2,8) (3,9,10) (1,4,6) (2,3,6) (6,7,9).

Every line has 3 points. The points 1, 3 and 5 lie on 4 lines, all other points on 3. The appendix states that it is realisable over ℝ but not over ℚ, because a rational realisation would give a non-cuspidal rational point on a model of the modular curve X₁(11). We read the sketch but did not re-verify the computation. Its dual has bidegree (3, 4).

**Corollary 3.3 (the rationality boundary).** The statement "real realisability implies rational realisability" holds for every incidence structure of bidegree (≤ 3, ≤ 3) without (n₃) components, in the strong form of Theorem 3.1. It fails at bidegrees (4, 3) and (3, 4) by Proposition 3.2. At bidegree (3, 3) it is open exactly for connected (n₃) configurations, and there it is Grünbaum's conjecture.

## 4. The Steinitz closing equation is a quadratic

Fix a connected (n₃) configuration C, a line L = {a, b, c}, and write G = G(C) − L. G has n points and n − 1 lines. The points a, b, c have degree 2 and every other vertex has degree 3.

**Lemma 4.1 (a good order).** G has a construction order σ in which the last vertex v with |B(v)| ≤ 1 has |B(v)| = 1.

*Proof.* Build the order backwards. Repeatedly delete a vertex of minimum residual degree (its number of neighbours not yet deleted), and let σ be the reverse of the deletion sequence. Then |B(u)| equals the residual degree of u when it is deleted. By (I1)(b) the minimum is always ≤ 2. Initially every residual degree is ≥ 2. Let w be the first vertex deleted with residual degree ≤ 1. All earlier deletions had residual degree 2. At the step just before w's deletion, the minimum residual degree was 2, so w had residual degree ≥ 2. One deletion lowers it by at most 1, so w is deleted with residual degree exactly 1. Such a w exists, since Σ_u (2 − |B(u)|) = 2(2n − 1) − (3n − 3) = n + 1 > 0. In σ, w is the last vertex with |B| ≤ 1. ∎

Let σ be as in Lemma 4.1, let v be that vertex, and let T′ be the tower of the vertices before v. Then T is an open subscheme of the P¹-bundle π: P → T′ of positions of v, because every vertex after v is determined.

**Lemma 4.2 (closing degree).** On each fibre of π, the closing determinant f = det(x_a, x_b, x_c) restricts to a binary form of degree ≤ 2 in the fibre coordinate of v. If instead the last vertex with |B| ≤ 1 has |B| = 0 (v a free point or a free line), then f restricts to a ternary form of degree ≤ 3 on the P² of positions of v.

*Proof.* In vector form (BTC §2), v = s₀e₀ + s₁e₁, where e₀, e₁ span ker w for the back-neighbour w. Every later vertex u has |B(u)| = 2, and its vector is the cross product of its two back-vectors. Its formal degree δ(u) in (s₀, s₁) is therefore at most the sum of the degrees of its back-neighbours, where δ(v) = 1 and δ = 0 before v. By induction, δ(u) is at most the number of directed paths from v to u that use only forward edges (edges to later vertices).

Every vertex after v other than a, b, c has degree 3 and |B| = 2, so exactly one forward edge. The vertices a, b, c, if they come after v, have degree 2 and |B| = 2, so no forward edge. Hence a forward path from v is fixed by its first edge, and it continues uniquely until it stops at one of a, b, c. So the number of paths from v ending in {a, b, c} is at most |F(v)| = deg v − 1 ≤ 2. Since f is trilinear in x_a, x_b, x_c, its degree in (s₀, s₁) is at most δ(a) + δ(b) + δ(c) ≤ 2. For a free v the same count gives at most |F(v)| ≤ 3. ∎

The vectors of the vertices after v are polynomial in (s₀, s₁) on all of P, so f extends to a section f̄ of O_P(e) ⊗ π*M for a line bundle M on T′. Here e ≤ 2 is the actual fibre degree. Write Z₀ ⊂ T′ for the closed set over which f̄ vanishes on the whole fibre.

**Theorem 4.3 (structure of the realisation space).** Suppose f ≢ 0 (otherwise C is a theorem configuration, covered by Theorem 3.1). Every irreducible component W of R(C), over ℚ̄, is the trace on U of a component of V(f̄) ⊂ P of one of two kinds.
- *Vertical:* W ⊂ π⁻¹(Z) for an irreducible hypersurface Z ⊂ Z₀ ⊂ T′, and W is open in the P¹-bundle π⁻¹(Z) → Z. On such a component the configuration closes for every position of v.
- *Horizontal:* π|_W is dominant and generically finite. The horizontal components have total degree e ≤ 2 over T′.

So the horizontal part of R(C) is one of:
- (R) empty, or one or two components each birational to T′ (e = 1, or e = 2 with discriminant a square in ℚ(T′));
- (P) e = 2 with discriminant Δ = c·g², where c ∈ ℚ* is not a square and g ∈ ℚ(T′). Then there is one component over ℚ, which splits over ℚ(√c) into two Galois-conjugate components, each birational to T′;
- (D) e = 2 with Δ not of the form c·g². Then there is one geometrically irreducible component, birational to the double cover s² = Δ of T′.

*Proof.* V(f̄) is a Cartier divisor in the smooth irreducible P (Krull), so it has pure codimension 1. A component of codimension 1 in P either dominates T′ or lies in π⁻¹(Z) for an irreducible Z ⊂ T′ with dim Z ≥ dim T′ − 1. In the second case Z is a hypersurface, π⁻¹(Z) is irreducible of the same dimension as the component, and the component equals π⁻¹(Z). Then f̄ vanishes on every fibre over Z, so Z ⊂ Z₀. Over the generic point of T′, f̄ is a binary form of degree e over ℚ(T′), and its zero scheme is the generic fibre of the horizontal part, of length e.

For e = 2 the quadratic algebra is split, a field ℚ(T′)(√Δ), or a field that becomes split over ℚ̄(T′). T′ is geometrically irreducible over ℚ (I2), so ℚ is algebraically closed in ℚ(T′), and ℚ(T′) and ℚ̄ are linearly disjoint over ℚ. Hence a quadratic extension of ℚ(T′) inside ℚ̄(T′) has the form ℚ(T′)(√c) with c ∈ ℚ, which gives (P). Otherwise (D). For e = 1, or in the split case, s is a rational function on T′, which gives (R). ∎

Dimensions: dim T′ = n and dim R(C) = n; modulo PGL₃ both are n − 8 (BTC Cor 4.2). For n = 10 a type-(D) component is a double cover of a rational surface. A K3 surface can arise this way, so the shape is consistent with Sink's identification of 10₃ realisation spaces with K3 surfaces. In the cubic case of Lemma 4.2, R(C) is fibred in plane cubics over the tower of the earlier vertices, which is the shape of Sink's elliptic fibration S ⊂ P¹ × P² (2312.07542, §2, opened).

**Corollary 4.4 (rational components satisfy GC).** If C has a real realisation lying on a horizontal component W of type (R) that is defined over ℚ, then C has rational realisations, and they are Zariski-dense in W.

*Proof.* W is birational over ℚ to T′, and T′(ℚ) is Zariski-dense (I2; BTC Lemma 2.1). W ∩ U is open in W and nonempty, since it contains the real point. So it contains rational points from the dense set. ∎

**Corollary 4.5 (anatomy of a counterexample).** Suppose C is a counterexample to GC. Fix any line L and any order as in Lemma 4.1. Then every real realisation of C lies on one of:
- a type-(D) double cover s² = Δ with no admissible rational point. This is the Elkies mechanism, where a curve or variety with few rational points carries the realisations;
- a type-(P) component. Its rational points lie over V(g) ∪ V(α), where α is the leading coefficient in s, so they form a proper closed subset with no admissible rational point. This is the Perles mechanism, where an irrational quadratic number is forced;
- a vertical component π⁻¹(Z) over a hypersurface Z ⊂ T′ with no admissible rational point.

*Proof.* Theorem 4.3 and Corollary 4.4. In case (P), a rational point of the component has a rational root s, and s = (−β ± g√c)/(2α) is rational only if g = 0 or α = 0. ∎

**Remark 4.6 (why a counterexample cannot be assembled from known parts).** Elkies' configuration (Prop. 3.2) is also a free construction closed by one equation, (6, 7, 9). Its non-rationality uses three points of degree 4: each is a determined point used twice more. In a free construction of bidegree (3, 3), a determined object has exactly one forward edge. Fan-out is available only through objects placed with ≤ 1 back-neighbour, and each of these adds a free parameter. To turn a degree-4 point into degree-3 points one would need a virtual point (dual Desargues forcing). That requires two spare slots on each target line, and Elkies' lines have none. So the obstruction of §1 also blocks the obvious way to regularise known non-rational configurations. A counterexample would have to realise a type-(D), type-(P) or vertical component directly from a closing quadratic.

## 5. Open

1. GC itself, i.e. existence of an admissible rational point on the double cover s² = Δ of Theorem 4.3(D) (and on types (P) and vertical) whenever there is a real one.
2. A type-(P) (n₃) configuration with real conjugate field ℚ(√c), c > 0, and no admissible rational point over V(g). It would be a counterexample to GC.
3. The universality of closing polynomials (CG-Open15). By Theorem 2.1 it cannot hold uniformly over ℚ and ℝ unless GC fails.
4. Over algebraically closed fields: NP-hardness of V(f) ⊄ V(g) for (n₃) closing polynomials.
