# The zero-pattern wall for bilinear forms — proofs

Status: informal, not independently audited.

Conventions:
- K is an infinite field of any characteristic.
- "≡" means many-one equivalence by polynomial-time reductions that do not depend on K.
- Th_∃⁰(K) is the existential theory of K in the language of rings, without parameters.

## 0. Definitions and dictionary

**Bipartite zero patterns.** Let B be a nondegenerate bilinear form on K^r. A bipartite pattern is a finite bipartite graph G = (I ⊔ J, E). A *realisation* consists of vectors u_i, v_j ∈ K^r ∖ {0} such that:
- the u_i are pairwise nonproportional;
- the v_j are pairwise nonproportional;
- B(u_i, v_j) = 0 exactly when ij ∈ E.

PAT_B(r, d; K) is the realisation problem for patterns in which every row has degree ≤ d. Column degrees are unrestricted.

**Point–hyperplane schemes.** A scheme in P^n is a finite set of points, a finite set of hyperplanes and an incidence relation. A *faithful realisation* places the points and hyperplanes in P^n(K) so that:
- incidence holds exactly when it is declared;
- the points are pairwise distinct;
- the hyperplanes are pairwise distinct.

Δ is the maximal point-degree, and Real^{(n)}_{Δ≤d}(K) is the corresponding problem.

**Dictionary (Lemma 0.1).** PAT_B(r, d; K) = Real^{(r−1)}_{Δ≤d}(K), for every nondegenerate B.

*Proof.* Write B(u, v) = uᵀMv with M invertible. The substitution v ↦ Mv preserves nonzeroness and nonproportionality and turns B into the dot product. Rows then give points [u_i] ∈ P^{r−1}, and columns give hyperplanes {x · Mv_j = 0}. ∎

## 1. Below the wall

**Theorem 1.** Let n ≥ 2.
- (a) Every scheme in P^n with Δ ≤ n − 1 is faithfully realisable over every infinite field.
- (b) For n = 2, a scheme with Δ ≤ 2 is realisable iff two distinct points never share two lines. This is LineSchemeRecognitionDichotomy (3efa3e5) and is decidable in linear time.

*Proof of (a).*
1. Choose the hyperplanes in general position: every set of at most n + 1 normals is linearly independent. This is possible because K is infinite.
2. For a point p with incidence set S_p, |S_p| ≤ n − 1, put L_p = ∩_{H ∈ S_p} H. It is a projective subspace of dimension n − |S_p| ≥ 1.
3. For H ∉ S_p, the normals of S_p ∪ {H} are independent, so H ∩ L_p is a proper subspace of L_p.
4. Since L_p(K) is infinite, choose x_p ∈ L_p off every hyperplane outside S_p and different from every point already placed.

All incidences are exact, the points are distinct, and the hyperplanes are distinct. ∎

For n ≥ 3 and Δ = n, the problem is no longer trivial. Two points sharing n hyperplanes force those hyperplanes to contain a common line. §2 shows that this alone is already universal.

## 2. At the wall

**Theorem 2 (plane).** Real^{(2)}_{Δ≤3}(K) ≡ Th_∃⁰(K).

This is Theorem B of DesarguesForcingAndTheConcurrenceWallAtThree.

Below, T_F is the scheme of that package (its §2):
- every declared line has exactly 3 points;
- every point lies on ≤ 8 lines;
- two distinct lines share at most one point;
- T_F is faithfully realisable over K iff F has a zero in K^n.

The soundness proof of T_F (Lemmas 1.1 and 2.1 there) works verbatim for a faithful line-scheme realisation in any projective space P^N. Two facts make this so:
- the Desargues computation uses only that o, p, q are independent vectors;
- a relay lives in the plane spanned by its centre Z_1 and the line h. Two rays through Z_1 meet h in H_1 and H_2, so every R_k lies in span(Z_1, h), and therefore r does too.

**Theorem 3 (space: the wall is at 3 in P³).** Real^{(3)}_{Δ≤3}(K) ≡ Th_∃⁰(K). The schemes used have every point on exactly 3 planes and every plane containing ≤ 16 points.

*Proof.* First build a scheme U_F in P³, then dualise.
- The points of U_F are the points of T_F.
- For every line λ = {A, B, C} of T_F, U_F has two planes π_λ and π′_λ, each declared to contain exactly A, B, C.

*Soundness.* Take a faithful realisation of U_F.
1. π_λ ≠ π′_λ, so λ̂ := π_λ ∩ π′_λ is a line, and it contains A, B, C.
2. No point of T_F off λ lies on λ̂. Such a point would lie on π_λ, which is an undeclared incidence.
3. Lines λ̂ for distinct λ are distinct, because their point sets differ.

So the points with the lines λ̂ form a faithful line-scheme realisation of T_F in P³. By the remark after Theorem 2, F has a zero.

*Completeness.* Take a faithful realisation of T_F in a plane Π ⊂ P³. For each λ, choose two distinct generic planes through the line λ, both different from Π. Such a plane meets Π only in λ, so it contains exactly the declared points of λ. Distinct λ give distinct planes.

*Dualise.* The planes of U_F become points on exactly 3 planes: every plane of U_F contains exactly 3 points. The points of U_F become planes containing 2 · deg ≤ 16 points. Faithful realisability is self-dual. ∎

**Theorem 4 (every dimension).** For n ≥ 3, Real^{(n)}_{Δ≤n}(K) ≡ Th_∃⁰(K). For n = 2, Real^{(2)}_{Δ≤3}(K) ≡ Th_∃⁰(K).

*Proof.* The case n = 3 is Theorem 3. For n ≥ 4, put m = n − 3. Let V be the dualised scheme of Theorem 3 in P³:
- points on exactly 3 planes;
- every plane misses some point;
- distinct planes have distinct point sets.

Build V^{(n)} in P^n:
- a hyperplane H_π for each plane π of V;
- *cutting hyperplanes* C_1, …, C_m;
- the points of V, each declared on its H_π and on every C_i;
- *witness points* q_1, …, q_m, where q_j is declared on every C_i except C_j and on nothing else.

Degrees:
- points of V: 3 + m = n;
- witnesses: m − 1.

*Soundness.*
1. The normals of the C_i are independent. If c_j were in the span of the others, then C_j ⊇ ∩_{i≠j} C_i ∋ q_j, an undeclared incidence.
2. So Σ = ∩ C_i is a P³, and it contains every point of V.
3. H_π ⊉ Σ, because some point of V in Σ is not declared on H_π. So H_π ∩ Σ is a plane of Σ. A point of V lies on it iff it is declared on π.
4. Distinct π give distinct traces, because their point sets differ.

So we obtain a faithful realisation of V in Σ ≅ P³.

*Completeness.* Use coordinates with Σ = {x_4 = … = x_n = 0} and C_i = {x_{i+3} = 0}.
- A plane a · (x_0, …, x_3) = 0 of Σ becomes the hyperplane a · (x_0, …, x_3) + Σ_i e_{π,i} x_{i+3} = 0, with generic e.
- q_j is a generic point with x_{j+3} ≠ 0 and every other x_{i+3} = 0.

Genericity gives exactness and distinctness. ∎

**Theorem 5 (rank ≤ 2).** For every d, PAT_B(r, d; K) is decidable in linear time when r ≤ 2.
- If r = 1, all vectors are proportional, so the pattern can have at most one row and one column.
- If r = 2, Lemma 0.1 gives schemes in P¹, where hyperplanes are points and incidence is equality. Such a scheme is realisable iff E is a partial matching.

**Corollary 6 (the zero-pattern wall).** For a nondegenerate form of rank r over an infinite field K, set

  d*(r) = 3 if r = 3, and d*(r) = r − 1 if r ≥ 4.

Then PAT_B(r, d; K) is:
- decidable in linear time, uniformly in K, if r ≤ 2, or if d < d*(r). For d ≤ r − 2 the answer is always "yes". For r = 3 and d = 2 it is the partial-linear-space test.
- ≡ Th_∃⁰(K) if r ≥ 3 and d ≥ d*(r).

In short, d*(r) = max(3, r − 1). ∎

## 3. Same-set patterns: commuting graphs and orthogonality graphs

**Lemma 7 (generic separation).** Let B be a nondegenerate symmetric or alternating form on K^r, r ≥ 2. Let w_1, …, w_s be pairwise nonproportional nonzero vectors. For generic g ∈ GL_r(K), B(gw_a, gw_b) ≠ 0 for all a ≠ b. The same holds for g^{−T}.

*Proof.* Fix a ≠ b. The map g ↦ B(gw_a, gw_b) is a polynomial. It is not identically zero: some g sends w_a, w_b to an independent pair e, f with B(e, f) ≠ 0, and such a pair exists by nondegeneracy. Finitely many nonzero polynomials have a common nonzero point over an infinite field. ∎

**Bipartite designs.** Let S be a scheme in P^{r−1}. Its *design graph* Γ_S has as vertices the points and hyperplanes of S. A point is adjacent to a hyperplane iff they are incident. There are no edges among points and none among hyperplanes.

**Theorem 8 (commuting graphs in Heisenberg groups).** Let R be a domain and H_{2m+1}(R) the Heisenberg group, with commutator form ω on R^{2m}. A graph Γ is a commuting graph in H_{2m+1}(R) if there are pairwise distinct elements g_v with g_v g_w = g_w g_v exactly when vw ∈ E.
1. m = 1: Γ is a commuting graph in H_3(R) iff Γ is the join of a clique (the central elements) with a disjoint union of cliques. This is decidable in linear time.
2. m ≥ 2: recognising commuting graphs in H_{2m+1}(R) is ≡ Th_∃⁰(Frac R), already for design graphs whose point side has degree d*(2m). For H_5 this means degree 3 on the point side. So it is Σ⁰₁-complete for R = ℤ or ℚ (Bhargava–Burungale) and ∃ℝ-complete for R = ℝ.

*Proof.* Commutation depends only on images in R^{2m}: [g, h] = 1 iff ω(ḡ, h̄) = 0.

(1) For m = 1, ω(x, y) = det(x, y). Two non-central elements commute iff their images are proportional, so commuting is an equivalence relation on non-central elements. Elements with the same image differ in the centre, so classes can have any size.

(2) Take S from Theorem 4 with n = 2m − 1 ≥ 3.

*Γ_S realised ⇒ S realised.* Every vertex has a non-neighbour, so every image is nonzero. Points pairwise do not commute, so their images are pairwise nonproportional; the same holds for hyperplanes. Put u_p = ḡ_p, and take H = {x : ω(x, ḡ_H) = 0}. Every hyperplane has this form because ω is nondegenerate. The incidences are then exact.

*S realised over Frac R ⇒ Γ_S realised over R.* Take u_p and normals n_H. For generic g, put x_p = g u_p and x_H = J^{−1} g^{−T} n_H, where ω(x, y) = xᵀ J y. Then:
- ω(x_p, x_H) = u_p · n_H;
- point–point values ω(g u_p, g u_q) are nonzero by Lemma 7;
- hyperplane–hyperplane values n_Hᵀ g^{−1} J^{−T} g^{−T} n_{H′} are values of a nondegenerate alternating form at g^{−T} n, hence also nonzero by Lemma 7.

Clear denominators and lift to group elements.

The upper bound: a realisation is an existential sentence over Frac R (scale to R). ∎

**Theorem 9 (faithful orthogonality graphs).** Let B be a nondegenerate symmetric form on K^r, r ≥ 3, for example the dot product on ℝ³. Consider realisations of a graph by pairwise nonproportional vectors that are orthogonal exactly along the edges. Recognising such graphs is ≡ Th_∃⁰(K), already for design graphs whose point side has degree d*(r).
- On ℝ³ the problem is ∃ℝ-complete.
- On ℚ³ it is Σ⁰₁-complete.
- For r = 3 the hyperplane side has degree ≤ 8.

*Proof.* As for Theorem 8, with x_H = M^{−1} g^{−T} n_H, where B(x, y) = xᵀ M y, and Lemma 7. ∎

## 4. Domains: units do not enter

**Proposition 10.** For every domain R, the bipartite and same-set zero-pattern problems over R coincide with those over Frac R.

*Proof.* Being zero, nonzero or nonproportional is invariant under scaling each vector. Clearing denominators turns a realisation over Frac R into one over R. ∎

So on the homogeneous side the wall depends only on r, d and Th_∃⁰(Frac R).

On the valued side it is different. In the rank law for integral bilinear forms, rank 2 is decidable over ℤ but universal over ℚ and ℤ_(p), and the dividing invariant is the unit group. Valued systems prescribe nonzero values, so they are not scale-invariant. The scalings that preserve them are exactly the units.

## 5. Open items

1. Same-set patterns with small degree on *both* sides. Theorem 3 needs planes with up to 16 points. The planar analogue is bidegree (3, 3).
2. For n ≥ 4, is Δ = n still universal with hyperplanes of bounded size? The cutting hyperplanes contain every point.
3. Valued (non-homogeneous) one-term systems over fields with a row-degree bound: where is the wall when nonzero values are prescribed? The units mechanism over ℚ suggests it differs from d*(r).
