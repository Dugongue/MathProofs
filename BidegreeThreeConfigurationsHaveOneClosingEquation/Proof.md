# Bidegree-three configurations have one closing equation — proofs

Status: informal, not independently audited. K is an infinite field of any characteristic unless stated otherwise.

## 0. Setting

A **line-scheme** S = (𝒫, ℒ, I) is a pair of finite sets with an incidence relation I ⊆ 𝒫 × ℒ. A **faithful realisation** over K assigns points x_p ∈ P²(K) and lines y_ℓ ∈ P²*(K) with
- x_p ∈ y_ℓ ⟺ (p, ℓ) ∈ I,
- points pairwise distinct, lines pairwise distinct.

An **exact realisation** is a faithful one in which, in addition, three points are collinear only if they lie on a common declared line. (For lines of size ≤ 3 this is realisation of the simple rank-3 matroid whose nontrivial lines are the declared lines of size 3.) Everything below holds verbatim for both notions; we write R(S) for either realisation space and say "admissible" for the open conditions of the chosen notion (non-incidences, distinctness, and for exactness also non-collinearity of undeclared triples).

S has **bidegree (3,3)** if every point lies on ≤ 3 declared lines and every declared line carries ≤ 3 points. The **Levi graph** G(S) is the bipartite graph on 𝒫 ⊔ ℒ with edge set I. Bidegree (3,3) means exactly that G(S) has maximum degree ≤ 3. A connected component of G(S) that is 3-regular has as many points as lines; it is a connected combinatorial (n₃) configuration (in the faithful sense of Grünbaum's geometric configurations: accidental collinearities of undeclared triples are allowed). We call such components **regular**.

Vectors: x_p, y_ℓ also denote representatives in K³ ∖ {0}; x ∈ y means x·y = 0; the join of points x, x′ is x × x′, the meet of lines y, y′ is y × y′; three points are collinear iff det(x, x′, x″) = 0.

## 1. Degeneracy

**Lemma 1.1.** Let G be a connected graph of maximum degree ≤ 3.
(a) If G is not 3-regular, then every nonempty subgraph H of G has a vertex of H-degree ≤ 2. Hence G is 2-degenerate: its vertices admit an order v_1, …, v_N in which each v_i has at most two neighbours among v_1, …, v_{i−1}.
(b) If G is 3-regular and v is any vertex, then G − v is 2-degenerate.

*Proof.* (a) Suppose every vertex of H has H-degree ≥ 3. Since G-degrees are ≤ 3, every vertex of H has all its G-neighbours in H, so V(H) is a union of components of G, hence V(H) = V(G) and G is 3-regular, a contradiction. Removing repeatedly a vertex of minimum degree and reversing the removal order gives the order. (b) A subgraph H of G − v with all H-degrees ≥ 3 is, as in (a), a union of components of G avoiding v; G is connected, so H is empty. ∎

Such an order is a **construction order**. Write B_i for the set of neighbours of v_i that precede it (the back-neighbours), |B_i| ≤ 2. Every edge of G lies in exactly one B_i, namely at its later endpoint, so Σ|B_i| = |E(G)|.

## 2. The construction tower

Fix a line-scheme S whose Levi graph has a construction order σ. Build schemes T_0 = Spec ℤ, …, T_N = T_σ over ℤ, each with universal objects x_p or y_ℓ for the vertices placed so far:
- |B_i| = 0: T_i = T_{i−1} × P² (a free point or a free line).
- |B_i| = 1, back-neighbour w: T_i is the P¹-bundle over T_{i−1} of points on the line w (or lines through the point w), i.e. the projectivisation of the rank-2 bundle ker(w) ⊂ O³. It is Zariski-locally trivial.
- |B_i| = 2, back-neighbours w ≠ w′ (both lines if v_i is a point, both points if v_i is a line): T_i is the open subscheme of T_{i−1} where w × w′ ≠ 0, and v_i := [w × w′].

**Lemma 2.1.** T_σ is smooth over ℤ with geometrically irreducible fibres, rational over every field, of relative dimension d(S) = 2N − |E(G)|, independent of σ. For every infinite field K, T_σ(K) is Zariski-dense in T_σ ⊗ K.

*Proof.* Each step is an open subscheme, a P¹-bundle, or a P²-product, all smooth with geometrically irreducible rational fibres. The dimension adds 2 − |B_i| at step i. Density: by induction, since K-points are dense in P¹_K, P²_K and in non-empty open subsets of irreducible rational K-varieties with dense K-points, and a locally trivial bundle with such fibres over such a base has dense K-points. ∎

**Lemma 2.2 (parametrisation).** Let Inc°(S) ⊂ ∏_𝒫 P² × ∏_ℒ P²* be the subscheme defined by all declared incidences x_p·y_ℓ = 0, restricted to the open set where, for every i with |B_i| = 2, the two back-neighbours of v_i are distinct. The tautological morphism T_σ → Inc°(S) is an isomorphism.

*Proof.* Every declared incidence is an edge, which lies in some B_i and holds by construction. Conversely, let a point of Inc°(S) with values in a ring be given; read off the objects in the order σ. At a step with |B_i| = 2, say v_i a point with back-neighbours the lines w ≠ w′: the two equations x·w = x·w′ = 0 are independent linear forms (w × w′ is a unimodular vector locally), so they cut out the single section [w × w′] scheme-theoretically. At a step with |B_i| = 1 the equation x·w = 0 is the defining equation of the P¹-bundle. Lines are dual. So the inverse morphism exists. ∎

The realisation space R(S) is the open subscheme of Inc°(S) where all admissibility conditions hold (distinctness of all points and of all lines contains the conditions defining Inc°). Hence:

**Corollary 2.3.** R(S) is isomorphic to an open subscheme U_σ(S) of T_σ.

**Polynomial form.** Replace T_σ by vectors. A free object is a vector u ∈ A³ of indeterminates; a point on a back-line w is w × u with u ∈ A³ fresh (the map u ↦ w × u is onto w^⊥, with kernel Kw); a determined object is the cross product of its two back-vectors. This gives a polynomial map Φ: A^m → (K³)^{𝒫⊔ℒ}, m = 3·#{i : |B_i| ≤ 1}, each coordinate computed by an arithmetic circuit of size O(N) over ℤ. Every realisation over K is Φ(u) up to scalars for some u ∈ K^m: choose representatives in σ-order, and for a point x on a back-line w pick u with w × u = x, which exists since x ⊥ w. Admissibility becomes a finite conjunction ∧_j C_j, each C_j a disjunction "some polynomial in a finite list h_{j1}, …, h_{jr} is nonzero":
- object vectors nonzero (coordinates);
- two points (lines) distinct: some coordinate of x × x′ nonzero;
- non-incidence (p, ℓ) ∉ I: x_p·y_ℓ ≠ 0;
- (exact version) undeclared triple non-collinear: det ≠ 0.

There are O(N³) conditions, each polynomial given by a circuit of size O(N).

## 3. Non-regular components: identity testing

**Theorem 3.1.** Let S have bidegree (3,3) and assume G(S) is connected and not 3-regular. For every infinite field K the following are equivalent:
(i) S is realisable over K;
(ii) S is realisable over the algebraic closure of the prime field of K;
(iii) for every condition C_j, at least one of its polynomials h_{jk}(u) ∈ ℤ[u] is not identically zero modulo char K.
If S is realisable over K, then R(S)_K is a smooth irreducible rational variety of dimension 2N − |I| and its K-points are Zariski-dense.

*Proof.* By Lemma 1.1(a) a construction order exists. Each set W_j = {u : C_j holds} is open in A^m, and it is nonempty over K iff (iii) holds for j. A^m is irreducible, so a finite intersection of nonempty open subsets is nonempty, and for infinite K it has K-points. So (iii) ⟺ ∩W_j(K) ≠ ∅ ⟺ (i), and (iii) depends only on the characteristic, giving (ii). The last sentence is Corollary 2.3 with Lemma 2.1. ∎

**Corollary 3.2 (complexity).** For every infinite field K, realisability over K of bidegree-(3,3) schemes without regular components (Lemma 4.3 removes the connectivity assumption) is decidable in randomized polynomial time with one-sided error (coRP). The answer depends only on char K.

*Proof.* Test each h_{jk} for identity by evaluation at random points. Degrees: an object's coordinates have degree at most the sum of its two back-objects' degrees, so all degrees are ≤ 2^{O(N)}. In characteristic 0, evaluate at a random point of {1, …, 4D}^m modulo a random prime of O(N) bits (Schwartz–Zippel, plus the fact that a nonzero integer of 2^{O(N)} bits has 2^{O(N)} prime factors); this is the standard argument that arithmetic-circuit identity testing is in coRP. In characteristic p, evaluate in a field F_{p^k} with p^k ≥ 4D, k = O(N). ∎

**Remark 3.3 (why the identity test is needed).** Forced unwanted incidences occur. Let D(X, Y, Z) be the Desargues gadget of DesarguesForcingAndTheConcurrenceWallAtThree (seven new points, nine 3-point lines, X, Y, Z on two gadget lines each) and add one declared line {X, Y, W} with a new point W. Bidegree (3,3) holds (X, Y on 3 lines, Z on 2, W on 1), the Levi graph is connected and not regular. By Desargues' theorem Z lies on the line XY, which is the declared line XYW, while (Z, XYW) ∉ I. So the condition x_Z·y_{XYW} ≠ 0 vanishes identically and S is not realisable over any field. Theorem 3.1 says that this is the only way a non-regular component can fail.

**Remark 3.4 (Steinitz' claim).** Steinitz (1894) asserted that every combinatorial (n₃) configuration is realisable after deleting one incidence; Dukes–Iwasaki (arXiv 1801.10326, Thm 2.3) state the version "all but at most one incidence", and Grünbaum and Dobler–Kobourov–Mondal–Nöllenburg (arXiv 2411.13985, §6) record that it fails for faithful (strict) realisations. Theorem 3.1 gives the exact criterion: for a connected (n₃) configuration C and a line L, the scheme C − L (L deleted, its points kept) is faithfully realisable over infinite K iff no faithfulness condition vanishes identically along the free construction of C − L. In the example of 2411.13985, Lemma 2 (as we read it: two Pappus configurations with their closing lines removed, joined by the two lines {p₇, p₈′, p₉′} and {p₇′, p₈, p₉}), removing either joining line leaves a scheme in which the Pappus theorem puts p₇ on the remaining joining line, so the condition fails identically and even C − L is unrealisable.

## 4. Regular components: one closing equation

**Theorem 4.1.** Let C be a connected (n₃) configuration and L = {a, b, c} one of its lines. Let σ be a construction order of G(C) − L (Lemma 1.1(b)) and T = T_σ, of relative dimension n + 1. Put f := det(x_a, x_b, x_c), a section of a line bundle on T. Then R(C) is isomorphic to an open subscheme of the Cartier divisor V(f) ⊂ T.

*Proof.* Extend σ by L as the last vertex with back-neighbours a, b. This is legitimate except for the incidence (c, L): L = [x_a × x_b] on the open set x_a ≠ x_b, and the remaining incidence x_c·y_L = 0 reads det(x_a, x_b, x_c) = 0. By Lemma 2.2 applied to C − L, plus this last step, Inc°(C) ≅ V(f) ⊂ T, and R(C) is open in it. Dimension: G(C) − L has 2n − 1 vertices and 3n − 3 edges, so d = 2(2n − 1) − (3n − 3) = n + 1. ∎

**Corollary 4.2 (structure).** Over any field k:
(a) If f vanishes identically on T_k (the configuration is a *theorem* in characteristic char k, e.g. Pappus, Desargues), R(C)_k is empty or smooth, irreducible and rational of dimension n + 1.
(b) Otherwise every irreducible component of R(C)_{k̄} has dimension exactly n, and R(C) is locally a hypersurface in a smooth scheme. In particular R(C) is a local complete intersection, hence Cohen–Macaulay and Gorenstein, with no embedded points.
(c) PGL₃ acts freely on R(C). Hence, modulo projective transformations, the realisation space has dimension exactly n − 7 in case (a) and n − 8 at every point in case (b).

*Proof.* (a), (b): Krull's principal ideal theorem in the irreducible smooth T_{k̄}; a Cartier divisor in a regular scheme is lci. (c) We show that every realisation contains four points in general position; then the stabiliser is trivial. The points are not all collinear (otherwise all declared lines coincide). Let m be a line containing a maximal collinear subset; it contains ≥ 3 points since declared lines have 3 points. If two points P, Q lie off m, choose two points A, B of m off the line PQ (possible: PQ meets m once, m has ≥ 3 points); then A, B, P, Q are in general position. If exactly one point Q lies off m, every declared line through Q contains two further points, both on m, so it equals m, which does not contain Q; but Q lies on 3 declared lines, a contradiction. ∎

**Corollary 4.3 (no rigidity beyond eight points).** Over an algebraically closed field a connected (n₃) configuration with n ≥ 9 has no projectively unique realisation; every realisation moves in a family of dimension n − 8 or n − 7 modulo PGL₃. Projectively rigid realisations need n ≤ 8 (Fano, n = 7, characteristic 2; Möbius–Kantor, n = 8).

The lower bound n − 8 is the naive count (n equations in a 2n-dimensional space). The content of Corollary 4.2 is the exact value, the upper bound n − 7, and the hypersurface structure.

**Lemma 4.4 (components are independent).** Let S be any line-scheme with Levi components S_1, …, S_c. Over infinite K, S is realisable iff every S_t is realisable. R(S) is an open subscheme of ∏_t R(S_t).

*Proof.* Admissibility conditions between objects of different components are: point off line, distinct points, distinct lines, and (exact version) non-collinearity of triples meeting at least two components. Given realisations of the components, move each by an element g_t ∈ PGL₃(K). Each cross condition fails only on a proper Zariski-closed subset of the (g_t) (for instance g·x ∈ y is a proper closed condition on g), and PGL₃(K)^c is Zariski-dense for infinite K. ∎

**Theorem 4.5 (structure at bidegree (3,3)).** Let S have bidegree (3,3) with r regular components. Then R(S) is locally cut out by r equations in a smooth scheme, one per regular component; it is a local complete intersection, locally a product of hypersurfaces and smooth factors. Over infinite K, S is realisable iff every non-regular component passes the identity test of Theorem 3.1 and every regular component C admits u with f_C(u) = 0 and all its admissibility conditions.

*Proof.* Lemma 4.4, Theorem 3.1, Theorem 4.1. ∎

## 5. Consequences

**Corollary 5.1 (Murphy's law fails at bidegree (3,3)).** No singularity that is not a local complete intersection occurs, up to smooth equivalence, on the faithful or exact realisation space of a bidegree-(3,3) scheme. For example the singularity of k[x, y]/(x², xy) at the origin (an embedded point) and the union of the three coordinate axes in A³ never occur. Smooth morphisms preserve and reflect the lci property, so these types are not smooth-equivalent to any point of R(S).

Contrast: MurphysLawAtPointDegreeThree proves Murphy's law for point-degree exactly 3 with lines of ≤ 7 points, and dually for 3-point lines with point-degree ≤ 7. The universality of realisation spaces is therefore lost exactly when both bounds are 3.

**Corollary 5.2 (where the hardness can live).** If realisability of bidegree-(3,3) schemes without regular components were NP-hard over some infinite K, then NP ⊆ coRP. Consequently any ∃K-hardness at bidegree (3,3), faithful or exact, must come from connected (n₃) configurations, and the general bidegree-(3,3) problem is polynomial-time equivalent, modulo a coRP identity test, to the problem for connected (n₃) configurations, i.e. to the question CG-Open15 of the ∃ℝ compendium (Pisanski) over ℝ.

**Corollary 5.3 (field behaviour of the easy part).** A connected non-regular bidegree-(3,3) scheme is realisable over ℚ iff over ℝ iff over ℂ iff over any infinite field of characteristic 0; in characteristic p, iff over F_p(t) iff over F̄_p. By contrast, Theorems A and B of DesarguesForcingAndTheConcurrenceWallAtThree separate ℚ, ℝ and ℂ at point-degree 3 when lines may have up to 7–8 points.

**Corollary 5.4 (closing-number generalisation).** For any line-scheme S and any vertex order σ of its Levi graph, let ε(σ) = Σ_i max(0, |B_i| − 2). Placing each vertex from its first two back-neighbours and imposing the remaining |B_i| − 2 incidences as equations shows that R(S) is open in a subscheme of a smooth irreducible rational T_σ cut out by ε(σ) equations. So every component of R(S)_{k̄} has dimension ≥ dim T_σ − ε(σ), and R(S) has embedding codimension at most ε(σ) over a smooth scheme. Murphy's law in a class therefore requires unbounded closing number; at bidegree (3,3), min ε equals the number of regular components. For point-degree ≤ 2 (any line size), put all lines first: ε = 0, matching the linear-time criterion of LineSchemeRecognitionDichotomy.

## 6. Examples and checks

- **Fano (7₃).** Remove the line L = EFG through the three diagonal points of the quadrangle ABCD. The construction order A, B, C, D (free), the six sides (joins), then E, F, G (meets) gives T of dimension 8 = n + 1. In the frame A = (1,0,0), B = (0,1,0), C = (0,0,1), D = (1,1,1): E = AB ∩ CD = (1,1,0), F = AC ∩ BD = (1,0,1), G = AD ∩ BC = (0,1,1), and det(E, F, G) = −2. By PGL₃-equivariance f = −2 times a unit on T. So R(Fano) = ∅ in characteristic ≠ 2, and in characteristic 2, f ≡ 0, dim R = 8, modulo PGL₃ dimension 0 = n − 7: the projectively unique Fano plane.
- **Pappus (9₃), Desargues (10₃).** The closing line is forced by the classical theorems, f ≡ 0, and the moduli dimensions are n − 7 = 2 and 3. For Desargues: fix O, P, Q, R as a frame, choose P′, Q′, R′ on the three rays (3 parameters); X, Y, Z are then determined and collinear.
- **Möbius–Kantor (8₃).** Classically realisable exactly over fields containing a root of x² − x + 1; Corollary 4.2 gives moduli dimension 0 when f ≢ 0, consistent with rigidity.
- **10₃ configurations.** Sink (arXiv 2312.07542, opened) computes exact realisation spaces of the ten 10₃ configurations and finds the expected dimension 2 = n − 8 except for one configuration (not of the expected dimension) and several reducible ones. Both phenomena are allowed by Corollary 4.2: dimension n − 7 when f ≡ 0, and V(f) may be reducible.

## 7. Remarks on what is not proved

- **Hardness for connected (n₃).** Over ℝ and ℚ a single equation is no obstruction in principle: a polynomial system is equivalent to one equation (a sum of squares over ℝ, a norm form over ℚ). Hardness would follow from a universality theorem for closing polynomials: every integer polynomial F, up to factors that are units on the admissible locus, should occur as f_C for an (n₃) configuration C of polynomial size. We do not prove this. The obstacle: in a free construction an object placed from two back-neighbours has exactly one further use, and fan-out is only available through objects placed with ≤ 1 back-neighbour, each of which adds a free parameter.
- **Over algebraically closed fields** the regular problem is "V(f) ⊄ V(g)" for circuits f, g on a rational variety. It lies in PSPACE (in AM under GRH in characteristic 0, by the Nullstellensatz problem). Whether it is NP-hard is open.
- **(4, 3) and (3, 4).** Theorem 3.1 uses maximum Levi degree 3 and says nothing at point-degree 4. Within the virtual-line method one more obstruction holds: forcing k ≥ 4 points onto one undeclared line with 3-target gadgets (even loads), when each target already carries 2 declared lines, at point-degree ≤ 4 is impossible. With v auxiliary points and t ≥ v + k − 2 propagating triples, the memberships satisfy k + 2v ≥ 3t ≥ 3(v + k − 2), so k ≤ 3. This extends Remark 3.3 of MinimalCollinearityForcingGadgets.
