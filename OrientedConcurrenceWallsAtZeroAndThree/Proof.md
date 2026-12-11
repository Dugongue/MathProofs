# Oriented concurrence walls at zero and three — proofs

Status: informal, not independently audited. (K, <) is an ordered field, so char K = 0 and K is infinite.

## 0. Definitions and inputs

**Oriented schemes.** An oriented scheme S = (𝒫, ℒ, I, χ) is a line-scheme (𝒫, ℒ, I) together with a partial map χ from ordered triples of distinct points to {+1, −1}. A *faithful realisation over K* assigns a point x_p ∈ K² to each p ∈ 𝒫 and an affine line y_ℓ ⊂ K² to each ℓ ∈ ℒ such that:
- x_p ∈ y_ℓ ⟺ (p, ℓ) ∈ I;
- points are pairwise distinct, and lines are pairwise distinct;
- for every triple in the domain of χ, sign det(x_q − x_p, x_r − x_p) = χ(p, q, r).

Write or(p, q, r) := det(x_q − x_p, x_r − x_p). With homogeneous vectors x̂ = (x, 1) we have or(p,q,r) = det(x̂_p, x̂_q, x̂_r). If arbitrary homogeneous representatives with third coordinates h_p, h_q, h_r ≠ 0 are used, then sign or = sign(det(x̂_p, x̂_q, x̂_r) · h_p h_q h_r). The point-degree counts lines only. Real^or_{Δ≤d}(K) is the set of oriented schemes of point-degree ≤ d that are faithfully realisable over K.

*Betweenness schemes* are defined in the same way, with a set of declared triples (p, q, r) of points on a common declared line, each read as "q lies strictly between p and r".

**Th_∃⁰(K, <)** is the set of existential sentences in the language (+, ·, 0, 1, <), without parameters, true in K. In negation normal form, the atoms are f = 0, f ≠ 0 and f > 0 (and f ≥ 0, which is f > 0 ∨ f = 0), with f ∈ ℤ[x̄].

**Inputs.** We use the following, all from BoundedDegreeConcurrenceUniversality ("BDCU") and DesarguesForcingAndTheConcurrenceWallAtThree ("DF"):
- the value program Φ_F and its Lemmas 2.1 and 2.2 (BDCU §2);
- the relay lemma (BDCU Lemma 1.1);
- the Desargues gadget, its soundness and completion (DF Lemmas 1.1 and 1.2, Cor. 1.3);
- the scheme T_F, its soundness and completeness (DF §2), and its dual (DF Thm B).

**Re-check of the completeness proofs (what we rely on).** Both completeness proofs (BDCU §4, DF Lemma 2.2) are *sequential*:
- elements are placed one at a time: wire and multiplication nodes by a projective transformation γ ∈ PGL₃(K), then relays, then Desargues gadgets;
- the parameters of each new element range over a Zariski-open subset of an affine space K^m, given the earlier choices;
- each faithfulness condition comparing the new element with the earlier ones is a polynomial inequation that fails only on a proper Zariski-closed subset.

We re-read each step and agree. Nodes: "moving one node by a generic projective transformation moves its points off any fixed line". Relays: Z₁ and Z₂ sweep open subsets of P², and r rotates about a generic X. Gadgets: Lemma 1.2 is stated relative to an arbitrary finite set 𝒪 of earlier objects.

Consequently, at any single step we may restrict the new element's parameters to any subset of K^m that is **Zariski dense**, and still find a faithful choice. Two kinds of Zariski-dense set are used below:
- a nonempty order-open subset of K^m (it contains a box, and a polynomial vanishing on a product of infinite sets is 0);
- K^m itself.

Also, a fixed line L∞ may be added to the comparison set 𝒪 from the start. Then every point avoids L∞ and every line differs from L∞.

## 1. Open transfer

**Lemma 1.** Let ψ = ∃ū (g₁(ū) > 0 ∧ … ∧ g_m(ū) > 0) with g_i ∈ ℤ[ū]. For every ordered field K: K ⊨ ψ ⟺ ℝ ⊨ ψ.

*Proof.* (⇒) Let R be a real closure of (K, <). A witness in K is a witness in R. R and ℝ are real closed, and ψ has integer coefficients, so R ⊨ ψ ⟺ ℝ ⊨ ψ by Tarski's completeness of RCF.

(⇐) The witness set {ū ∈ ℝ^N : all g_i > 0} is open in ℝ^N, because polynomials are continuous. It is nonempty, so it contains a point of ℚ^N. The prime field of K is an ordered copy of ℚ (the order on ℚ is unique), so that point is a witness in K. ∎

The same holds with "≠ 0" atoms added, since f ≠ 0 ⟺ f² > 0.

## 2. The open wall

**Lemma 2 (free parametrisation at Δ ≤ 2).** Let S be an oriented scheme of point-degree ≤ 2. There are N and polynomials g₁, …, g_m ∈ ℤ[u₁..u_N], computable in polynomial time from S, such that S is faithfully realisable over an ordered field K iff ∃ū ∈ K^N with all g_i(ū) > 0.

*Proof.* Parameters:
- each line ℓ gets a vector y_ℓ ∈ K³;
- each point of degree 1 on ℓ gets an auxiliary vector μ_p ∈ K³;
- each point of degree 0 gets a vector z_p ∈ K³.

Put x̂_p := y_ℓ × y_ℓ′ if p ∈ ℓ ∩ ℓ′ (degree 2), x̂_p := y_ℓ × μ_p if p has degree 1 on ℓ, and x̂_p := z_p if p has degree 0. These are polynomial in ū.

Every realisation arises this way:
- a degree-2 point is the meet of its two lines;
- every point of ℓ is y_ℓ × μ for some μ;
- a free point is itself.

The declared incidences hold identically. The remaining conditions are:
- (a) third coordinate of x̂_p ≠ 0 (the point is affine), and (y_ℓ)₁² + (y_ℓ)₂² > 0 (the line is affine);
- (b) y_ℓ · x̂_p ≠ 0 for every undeclared pair;
- (c) distinct points: Σ (2×2 minors of (x̂_p, x̂_q))² > 0, and likewise for lines;
- (d) orientations: χ(p,q,r) · det(x̂_p, x̂_q, x̂_r) · h_p h_q h_r > 0, where h is the third coordinate.

Each "≠ 0" is replaced by a square > 0. In particular, a scheme in which two points share two lines is unrealisable, because the two points then have the same parameter vector up to scalar, which violates (c). ∎

**Theorem 1.** For all ordered fields K, L: Real^or_{Δ≤2}(K) = Real^or_{Δ≤2}(L). This set is ∃ℝ-complete, and its restriction to point-degree 0 is already ∃ℝ-hard.

*Proof.* Equality follows from Lemmas 1 and 2. Membership in ∃ℝ is Lemma 2 over ℝ. Hardness: a scheme with no lines and with χ defined and nonzero on all triples is exactly a simple order type. Realisability of simple order types is ∃ℝ-complete (Mnëv; Shor; compendium arXiv 2407.18006, entry CG1, opened). ∎

**Theorem 1′ (betweenness).** For betweenness schemes:
- point-degree ≤ 2 is again the same set over every ordered field, and lies in ∃ℝ;
- point-degree ≤ 1 is decided in linear time;
- point-degree 2 is ∃ℝ-hard.

*Proof.*
- *Same set.* Lemma 2 applies with (d) replaced by strict inequalities expressing betweenness. On ℓ, q is between p and r iff (x_q − x_p)·(x_r − x_q) > 0, using affine coordinates.
- *Δ ≤ 1.* Each point lies on at most one line, so the lines share no points. Realisability holds iff, on each line, the declared betweenness triples are consistent with some strict linear order of its points. Given such orders, place the lines generically and the points in those orders. This is the combinatorial betweenness problem, one instance per line. It is in NP and is NP-complete for arbitrary triple lists (Opatrny's theorem, cited by name, not opened). It is linear when each line's data is a total order, as in local sequences. In neither case does the field enter.
- *Δ = 2 hardness.* A simple arrangement of n pseudolines is given by its local sequences: the order of the crossings along each pseudoline. Encode it as lines ℓ_i, points p_ij on ℓ_i and ℓ_j (degree 2), and betweenness of consecutive triples along each ℓ_i. A faithful realisation is a line arrangement in K² in which no three lines are concurrent (faithfulness), all lines meet pairwise in affine points, and the local sequences are as given. That is a stretching. Simple stretchability is ∃ℝ-complete (Mnëv; Shor; compendium entry CG9). ∎

## 3. Normal form for Th_∃⁰(K, <)

**Lemma 3.** From an existential sentence θ of (K, <) one computes in polynomial time a finite F ⊂ ℤ[x₁..x_n, w₁..w_s] such that, uniformly for all ordered fields K:

  K ⊨ θ ⟺ ∃(ξ, ω) ∈ K^{n+s} with F(ξ, ω) = 0 and 0 < ω_k < 1 for all k.

*Proof.*
1. **Booleans.** Put θ's matrix in negation normal form. Introduce a selector b_α with b_α(b_α − 1) = 0 for every subformula α, and require b_θ = 1. For a conjunction α ∧ β, add b_{α∧β}(1 − b_α) = 0 and b_{α∧β}(1 − b_β) = 0. For a disjunction, add b_{α∨β}(1 − b_α)(1 − b_β) = 0. For atoms:
   - f = 0 becomes b·f = 0;
   - f ≠ 0 becomes (b·f + 1 − b)·z = 1 with z fresh;
   - f > 0 becomes b·f + (1 − b) > 0.
   This leaves equations plus atoms h > 0.
2. **Positivity.** h > 0 ⟺ ∃w (w(1 + h) = h ∧ 0 < w < 1).
   - If h > 0, take w = h/(1+h).
   - Conversely, w(1+h) = h with w ≠ 1 gives 1 + h ≠ 0 and h = w/(1 − w) > 0. ∎

## 4. Point-degree 3: the primal scheme (lines of exactly 3 points)

**The value program Φ′_F.** This is BDCU's program with extra primitive variables w₁..w_s:
- each polynomial variable x_i is encoded as a_i − b_i;
- each w_k is a primitive port variable itself;
- F is expanded into monomials in {a_i, b_i, w_k}.

Lemma 2.1 of BDCU (soundness) holds verbatim.

*Completeness (re-check of BDCU Lemma 2.2 with fixed w).* Given (ξ, ω), set w = ω (fixed), b = a − ξ, and take a, τ free. We need that no program variable is identically 0 or 1.
- Monomials containing some a_i or b_i are nonconstant in a.
- Pure-w monomials and all their partial products lie in (0, 1), so they are ≠ 0, 1.
- For u in (0, 1), the values −u, 1 − u and u/(u − 1) used by Neg are in (−1, 0), (0, 1) and (−∞, 0) respectively, so all avoid 0 and 1.
- Running sums τ_j + G are nonconstant in τ_j, as in BDCU.

So generic (a, τ) ∈ K^{n+r} works.

**The scheme T^or_F.**
1. Build DF's scheme T_F from Φ′_F (every declared line has exactly 3 points, and every point lies on ≤ 8 lines).
2. For each k, fix one wire of the copy path of w_k, and its port (A, B, U, V) of value w_k. The four points lie on a virtual line.
3. Add a point Ω_k on no line, and set χ(Ω_k, A, V) = χ(Ω_k, V, U) = χ(Ω_k, U, B) = +1.

**Lemma 4 (orientation along a line).** Let X, Y be distinct points of an affine line λ = {P₀ + t·d}, and let Ω ∉ λ. Then sign or(Ω, X, Y) = ε · sign(t_Y − t_X), where ε = sign det(P₀ − Ω, d) ≠ 0 depends only on Ω, λ and the parametrisation.

*Proof.* det(P₀ − Ω + t_X d, P₀ − Ω + t_Y d) = (t_Y − t_X) · det(P₀ − Ω, d). ∎

**Lemma 5 (soundness).** If T^or_F is faithfully realisable over K, then F has a zero (ξ, ω) with all ω_k ∈ (0, 1).

*Proof.*
1. Forgetting χ gives a faithful realisation of T_F. So by DF Lemma 2.1 the port values solve Φ′_F, and Lemma 2.1 of BDCU gives a zero (ξ, ω) of F, where ω_k is the value of the designated port.
2. Ω_k lies on the virtual line through A, B, U, V only if or(Ω_k, A, V) = 0, which is excluded. By Lemma 4 the three signs give t_A < t_V < t_U < t_B, or the reverse.
3. The frame value is f(t_V), where f(t) = (t − t_A)(t_U − t_B) / ((t − t_B)(t_U − t_A)). Also 1 − f(t) = (t − t_U)(t_A − t_B) / ((t − t_B)(t_A − t_U)). In either order, both are positive at t = t_V (each sign is a product of an even number of negative factors). So 0 < ω_k < 1. ∎

**Lemma 6 (completeness).** If F has a zero (ξ, ω) with 0 < ω_k < 1, then T^or_F is faithfully realisable over K.

*Proof.*
1. Fix L∞ := {z = 0} and identify P² ∖ L∞ with K². Run the sequential construction of DF Lemma 2.2, with L∞ in the comparison set.
2. At the node step for each designated wire, choose γ in the set G_k ⊂ PGL₃(K) of transformations that map the standard model (0, ∞, 1, ω_k) of the wire to four affine points with t_A < t_V < t_U < t_B along their line. G_k is order-open, because the conditions are strict inequalities in the entries of γ. It is nonempty: compose the Möbius map s ↦ 2s/(s + 1), which sends (0, ∞, 1, ω) to (0, 2, 1, 2ω/(1+ω)) with 0 < 2ω/(1+ω) < 1 < 2, with an embedding of the affine line as the x-axis. By §0, a faithful choice inside G_k exists.
3. After all gadgets are placed, choose Ω_k in the open half-plane on which ε = +1 in Lemma 4 (for the order realised; if the order is reversed, use the other half-plane). Choose it off every declared line and distinct from every point. This is possible because an open half-plane is Zariski dense.
4. All orientations then hold by Lemma 4, and all other conditions hold by DF Lemma 2.2. ∎

## 5. Point-degree 3: the dual form

Let T_F^* be the dual of T_F: every point lies on exactly 3 lines, and lines have ≤ 8 points. The designated port (A, B, U, V) becomes four declared lines A*, B*, U*, V*, forced concurrent at an undeclared point c (the dual of the virtual line). Their pencil cross ratio is ω_k.

For each k, add:
- a new line λ_k;
- four new points Q_A, Q_B, Q_U, Q_V, with Q_X ∈ X* ∩ λ_k;
- a point Ω_k on no line, with χ(Ω_k, Q_A, Q_V) = χ(Ω_k, Q_V, Q_U) = χ(Ω_k, Q_U, Q_B) = +1.

Degrees: each Q has degree 2, Ω has degree 0, and old points keep degree 3. Lines X* gain one point (≤ 9), and λ_k has 4 points.

*Soundness.*
1. Forgetting λ_k, the Q's, Ω_k and χ, and dualising, gives a faithful realisation of T_F. So the pencil cross ratios satisfy the program, and the pencil at c has cross ratio ω_k.
2. λ_k ∌ c, since otherwise all four Q's would equal c. λ_k ≠ X*, since otherwise another Q would lie on X*, which is undeclared.
3. Hence Q_X = λ_k ∩ X*, and the perspectivity from c gives fv(Q_A, Q_B, Q_U; Q_V) = ω_k. Lemma 5's argument now gives 0 < ω_k < 1.

*Completeness.*
1. Take a generic realisation of T_F^* (the dual of a generic realisation of T_F). Choose L∞ generic: off all points and all concurrence points c_k, and distinct from all lines.
2. For each k, use pencil coordinates at c_k with A* ↦ 0, B* ↦ ∞, U* ↦ 1, so that V* ↦ ω_k. Choose the line m_k through c_k with coordinate μ < 0. Put P_k := m_k ∩ L∞, and let λ_k be a generic line through P_k.
3. Transport the pencil coordinates to λ_k by perspectivity: Q_A, Q_B, Q_U, Q_V, P_k have coordinates 0, ∞, 1, ω_k, μ. An affine parameter on λ_k ∖ {P_k} is t = 1/(s − μ), up to an affine change. Then t(Q_A) = 1/(−μ) > t(Q_V) = 1/(ω_k − μ) > t(Q_U) = 1/(1 − μ) > t(Q_B) = 0. So the affine order is Q_A, Q_V, Q_U, Q_B, up to reversal.
4. Every Q is affine, because P_k lies on no X*. (If P_k ∈ X*, then m_k and X* would share P_k and c_k, so m_k = X*, but μ ∉ {0, ∞, 1, ω_k}.)
5. Choose Ω_k on the correct side as in Lemma 6. The genericity conditions on m_k (an order-open set of the pencil), on λ_k (a pencil) and on Ω_k are all Zariski-dense restrictions, so §0 applies. ∎

**Theorem 2.** For every ordered field K, Real^or_{Δ≤3}(K) and Th_∃⁰(K, <) are polynomial-time many-one equivalent, by reductions that do not depend on K. The same holds for the primal class (lines of exactly 3 points, points on ≤ 8 lines).

*Proof.*
- *Upper bound.* By Lemma 2's encoding without the free parametrisation, realisability is an existential (K, <)-sentence with integer coefficients.
- *Lower bound.* θ ↦ F (Lemma 3) ↦ T^or_F (Lemmas 5 and 6) or its dual form (§5). ∎

## 6. Corollaries

1. **ℚ.** By Theorem 1, Real^or_{Δ≤2}(ℚ) = Real^or_{Δ≤2}(ℝ) is decidable (∃ℝ ⊆ PSPACE). Real^or_{Δ≤3}(ℚ) ≡ Th_∃⁰(ℚ, <) ≡ Th_∃⁰(ℚ), using Lagrange's four squares. This is Σ⁰₁-complete by Bhargava–Burungale. So over ℚ, the open wall is at 0 and the closed wall at 3, and they are genuinely different problems.
2. **Real closed fields.** Th_∃⁰(R, <) = Th_∃⁰(ℝ, <) ≡ ∃ℝ. So Theorem 1 already captures it at point-degree 0. This applies to non-archimedean real closed fields too, and more generally to every ordered field containing the real algebraic numbers, since its parameter-free existential theory equals that of ℝ.
3. **Comparison.** By uniformity of Theorem 2, Real^or_{≤3}(K) ⊆ Real^or_{≤3}(L) ⟺ Th_∃⁰(K,<) ⊆ Th_∃⁰(L,<). By Theorem 1, Real^or_{≤2}(K) = Real^or_{≤2}(L) for all K, L. Any ∃-sentence true in ℝ and false in K (for example ∃x x² = 2 over ℚ) yields a Δ = 3 oriented scheme that separates them, whereas no Δ ≤ 2 oriented scheme does.
