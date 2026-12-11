# Crossing-free line representations — proofs

Written proof, not independently audited. K is a field; from §2 on it is infinite.

## 0. Definitions (following Dobler–Kobourov–Mondal–Nöllenburg, arXiv 2411.13985, §2)

A hypergraph H = (V, E) has distinct non-empty hyperedges. It is *linear* if two distinct hyperedges share at most one vertex, and *pairwise intersecting* if any two hyperedges share a vertex.

A *line representation* of H over K is an injective map ρ from V to points of the affine plane K² and an injective map ρ from E to lines of K² such that v ∈ e ⟺ ρ(v) ∈ ρ(e). It is *crossing-free* if for all distinct e, e′ ∈ E the lines ρ(e), ρ(e′) share a point ⟺ e ∩ e′ ≠ ∅. Over ℝ this is exactly the DKMN notion (for lines, strict and non-strict coincide by their Observation 1).

A *simple rank-3 matroid* M on E is given by its dependent triples. Its *lines* are the rank-2 flats; any two distinct elements e, e′ lie in exactly one line cl(e, e′), which may have two elements only. M is *representable* over K if there are points q_e ∈ P²(K), pairwise distinct, such that q_e, q_{e′}, q_{e″} are collinear ⟺ {e, e′, e″} is dependent, and not all q_e are collinear.

**Fact 0.1.** If (q_e) represents M and F is a line of M, let m_F be the projective line spanned by {q_e : e ∈ F}. Then q_e ∈ m_F ⟺ e ∈ F, and m_F ≠ m_{F′} for F ≠ F′.

*Proof.* If q_e ∈ m_F and e ∉ F, pick distinct a, b ∈ F; then q_a, q_b, q_e are collinear, so e ∈ cl(a, b) = F. Two different lines of M share at most one element, so their spans differ (each contains at least two points q_a). ∎

## 1. The dual hypergraph H_M

Let M be a simple rank-3 matroid on E, and 𝓛 its set of lines. Define H_M = (𝓛, {e* : e ∈ E}) with e* = {F ∈ 𝓛 : e ∈ F}.

**Lemma 1.1.** H_M is linear and pairwise intersecting, its hyperedges are non-empty and pairwise distinct, and it is computable in polynomial time from M.

*Proof.* e* ∩ e′* = {F : e, e′ ∈ F} = {cl(e, e′)}: one vertex. Non-empty: |E| ≥ 3. Distinct: given e ≠ e′, rank 3 gives x ∉ cl(e, e′); the line cl(e, x) contains e, and if it contained e′ it would equal cl(e, e′), which does not contain x. So cl(e, x) ∈ e* ∖ e′*. The lines of M are the maximal subsets all of whose triples are dependent; listing them from the dependent triples is polynomial. ∎

**Observation 1.2.** For a pairwise intersecting hypergraph every line representation is crossing-free: if e ∩ e′ = {v}, then ρ(v) lies on both lines.

## 2. Theorem 1

**Theorem 1.** Let K be infinite and M a simple rank-3 matroid. The following are equivalent:
(1) M is representable over K;
(2) H_M has a line representation over K;
(3) H_M has a crossing-free line representation over K.

*Proof.* (2) ⟺ (3) is Observation 1.2 with Lemma 1.1.

(1) ⇒ (2). Let (q_e) represent M and (m_F) be as in Fact 0.1. Apply projective duality δ of P²(K): put ℓ_e = δ(q_e) (a line) and P_F = δ(m_F) (a point). Duality reverses incidence, so P_F ∈ ℓ_e ⟺ q_e ∈ m_F ⟺ e ∈ F. The ℓ_e are pairwise distinct and the P_F are pairwise distinct. Since K is infinite, there is a line L of P²(K) through none of the finitely many points P_F and different from every ℓ_e. Choose a projective transformation sending L to the line at infinity, and identify its complement with K². All P_F are now affine points and all ℓ_e are affine lines, so ρ(F) = P_F and ρ(e*) = ℓ_e is a line representation of H_M.

(2) ⇒ (1). Let ρ be a line representation of H_M over K; view K² inside P²(K). Write ℓ_e = ρ(e*) and P_F = ρ(F). By assumption P_F ∈ ℓ_e ⟺ e ∈ F, the ℓ_e are distinct and the P_F are distinct. Put q_e = δ(ℓ_e) ∈ P²(K). These points are pairwise distinct.

- If {e, e′, e″} is dependent, all three lie in F = cl(e, e′), so P_F lies on ℓ_e, ℓ_{e′}, ℓ_{e″}. The three lines are concurrent and their duals q_e, q_{e′}, q_{e″} are collinear.
- Conversely, suppose ℓ_e, ℓ_{e′}, ℓ_{e″} pass through one point X. Let F = cl(e, e′). Then P_F lies on ℓ_e and ℓ_{e′}, and two distinct lines meet in one point, so X = P_F. Hence P_F ∈ ℓ_{e″}, so e″ ∈ F and the triple is dependent.
- Not all q_e are collinear: otherwise all ℓ_e pass through one point X. For every pair e, e′ we would get X = P_{cl(e,e′)}, so all lines of M coincide (the P_F are distinct), contradicting rank 3.

So (q_e) represents M over K. ∎

## 3. Theorem 2 and Corollary 3

**Theorem 2.** Deciding whether a hypergraph has a crossing-free line representation in ℝ² is ∃ℝ-complete, already on linear pairwise intersecting hypergraphs.

*Proof.* *Membership.* Use variables (x_v, y_v) for each vertex and (a_e, b_e, c_e) for each hyperedge, the line a_e x + b_e y + c_e = 0. Impose (a_e, b_e) ≠ (0, 0); a_e x_v + b_e y_v + c_e = 0 for v ∈ e and ≠ 0 for v ∉ e; distinctness of vertices and of lines (a non-vanishing coordinate difference, respectively a non-vanishing 2×2 minor of the coefficient rows); and for each disjoint pair e, e′ the parallelism a_e b_{e′} − a_{e′} b_e = 0. For intersecting pairs nothing more is needed: the common vertex lies on both lines. Distinct parallel lines share no point, and non-parallel lines always meet. So the conditions say exactly "crossing-free line representation". This is a polynomial-size existential formula over ℝ.

*Hardness.* Kim–de Mesmay–Miltzow (arXiv 2301.03221, main theorem; DMTCS 26(2), 2024) prove that representability of rank-3 matroids over ℝ is ∃ℝ-complete. By the standard normalisations (recorded in the proof of DKMN Theorem 5: every pair independent, rank at most 3) we may assume M simple of rank exactly 3; rank ≤ 2 instances are decided directly and mapped to a fixed yes- or no-instance. The map M ↦ H_M is polynomial (Lemma 1.1), and by Theorem 1 with K = ℝ it preserves the answer. ∎

**Corollary 3.** DKMN line representability is ∃ℝ-hard on linear pairwise intersecting hypergraphs. *Proof.* Theorem 1, (1) ⟺ (2). ∎

## 4. Proposition 4: general instances

Let H = (V, E) be any hypergraph and K infinite.

**Proposition 4.** (a) If H has a crossing-free line representation, then the relation "e = e′ or e ∩ e′ = ∅" is an equivalence relation on E. (b) Suppose it is, with classes C_1, …, C_m. Let S_H be the line-scheme with points V ∪ {p_1, …, p_m}, lines E ∪ {L_∞}, and incidences v ∈ e as in H, p_i ∈ e for e ∈ C_i, and p_i ∈ L_∞ for all i. Then H has a crossing-free line representation over K iff S_H has a faithful realisation over K (declared incidences hold, no other point–line incidence holds, points distinct, lines distinct) in which, additionally, any two lines from different classes meet at a point of V.

*Proof.* (a) In the plane, "equal or parallel" is an equivalence relation on lines, and for a crossing-free representation it coincides with "equal or disjoint". (b) Given a crossing-free representation, put L_∞ = the line at infinity and p_i = the common point at infinity of the lines of C_i. Classes are distinct parallel classes, so the p_i are distinct. A point of V is affine, hence off L_∞, and lies on ρ(e) iff v ∈ e. The point p_i lies on ρ(e) iff ρ(e) has direction p_i iff e ∈ C_i. Lines from different classes meet in an affine point, which by crossing-freeness is a common vertex. Conversely, from such a faithful realisation send L_∞ to infinity. Points of V are affine; lines of one class meet only at p_i, so they are parallel; lines of different classes meet at a vertex, which lies on both lines exactly when it is in both hyperedges. ∎

So, after the polynomial-time precheck (a), the general problem is a faithful realisability problem of the same kind as in Theorem 1, and its K-version lies in the existential theory of K.

## 5. Remark 5: the rational case

By Theorem 1 with K = ℚ, rational crossing-free line representability of H_M is equivalent to representability of M over ℚ. Sturmfels (1987) showed, by von Staudt coordinatisation, that representability of matroids over ℚ is recursively equivalent to Hilbert's tenth problem over ℚ; we use this as a named input and have not re-read the paper here. Since ℤ is Diophantine in ℚ (Bhargava–Burungale, arXiv 2611.16130), Hilbert's tenth problem over ℚ is undecidable, and hence so is rational crossing-free line representability, already for duals of rank-3 matroids.

## 6. On bounded degree

In H_M the vertex F has degree |F|. A pairwise intersecting hypergraph with n hyperedges and maximum degree d has rank at least (n − 1)/(d − 1), so in the pairwise intersecting case bounded rank and bounded degree together leave only finitely many instances. The natural remaining question is bounded degree alone. By Theorem 1 it is exactly rank-3 matroid representability for matroids whose lines have at most d points. For d = 3 this is the full-matroid triple case, which to our knowledge is open.
