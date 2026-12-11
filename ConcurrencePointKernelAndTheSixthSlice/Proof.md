# Concurrence-point kernel and the sixth slice — proofs

Status: informal, not independently audited. K is an infinite field of any characteristic unless stated otherwise.

## 0. Setting

A line-scheme S = (𝒫, ℒ, I) and its faithful realisations over K are as in BoundedDegreeConcurrenceUniversality §0: points go to points of P²(K), lines to lines, a point lies on a line exactly when the incidence is declared, distinct points stay distinct and distinct lines stay distinct. Undeclared lines carry no condition. deg p is the number of declared lines through p. A **T-point** is a point of degree ≥ 3, and τ(S) is the number of T-points (the parameter of TriplePointSlicewiseRealisability).

S is a **partial linear space (PLS)** if no two distinct points lie on two common declared lines. This is necessary: two such points would both equal the meet of two distinct lines (LineSchemeRecognitionDichotomy, Thm 1). It is checked in time O(Σ_p deg(p)²) by listing, for each point, the pairs of lines through it and detecting a repeated pair (radix sort). This is linear when the point degree is bounded, which is the case of interest (Δ ≤ 3).

All "generic" arguments use the same principle. If a parameter space is an irreducible K-rational variety, its K-points are Zariski dense because K is infinite, so finitely many conditions "polynomial ≠ 0", none vanishing identically, hold simultaneously at some K-point.

## 1. Safe reductions and the kernel

**Rule P1.** Delete a point lying on at most one declared line.

**Rule F.** Delete a line L that contains at most one T-point, together with all points of L of degree ≤ 2.

T-points are recomputed after every deletion.

**Lemma 1.1 (safety).** Let S be a PLS and let S′ arise from S by one application of P1 or F. Then S is faithfully realisable over K iff S′ is.

*Proof.* (⇒) Restricting a faithful realisation to a sub-scheme gives a faithful realisation, since every condition on S′ is a condition on S.

(⇐, rule P1.) Place the deleted point p generically on its line (or in the plane if deg p = 0). It must avoid finitely many points and the finitely many other lines, each of which meets its line in one point. Generic p does this.

(⇐, rule F.) Fix a faithful realisation of S′. Let t be the T-point of L, if there is one. Its other points are q_1, …, q_s: each q_i lies on L and on at most one more line m_i. Choose L generic through t (generic in P* if there is no t). Put q_i = L ∩ m_i if deg q_i = 2, and q_i generic on L if deg q_i = 1. We check every faithfulness condition that involves a new object.

- L differs from each old line: a generic line of a pencil (or of the plane) differs from finitely many given lines.
- An old point u ≠ t is not on L. True for generic L, since u ≠ t.
- q_i ∉ n for an old line n ≠ m_i. If m_i ≠ n, then q_i ∈ n iff L passes through w = m_i ∩ n. This is avoidable unless w = t. But w = t would mean t ∈ m_i in the realisation of S′. If t is declared on m_i, then t and q_i share L and m_i, contradicting PLS. If not, t ∉ m_i by faithfulness of S′.
- q_i differs from every old point u. If u ∉ m_i, this is automatic. If u ∈ m_i, then q_i = u means L passes through u, and u ≠ t; avoidable.
- q_i ≠ q_j. If m_i = m_j, the two points share L and m_i, contradicting PLS. Otherwise q_i = q_j iff L passes through m_i ∩ m_j, which is not t (as above); avoidable.
- q_i ≠ t, since q_i ∈ m_i and t ∉ m_i.
- Degree-1 points q on L: generic on L, avoiding finitely many points and lines.

Each condition excludes a proper closed subset of the pencil (or of P*), so a generic choice satisfies all of them. ∎

Apply P1 and F until neither applies. The result R (the **reduced scheme**) is a PLS in which:
- every line contains at least two T-points of R;
- every point has degree ≥ 2, so it is a T-point or a degree-2 point.

Let h = τ(R). Deletions only lower degrees, so h ≤ τ(S).

**Theorem 1.2 (polynomial kernel, uniform in K).** R is computed from S in time O(|S|) by a procedure that does not depend on K (plus the PLS test of §0, linear for bounded degree). S is realisable over K iff S is a PLS and R is realisable over K. Moreover:
- R has at most C(h, 2) lines and at most h + C(C(h,2), 2) points;
- if every point of S has degree ≤ 3, then R has at most ⌊3h/2⌋ lines and at most h + C(⌊3h/2⌋, 2) points.

*Proof.* Equivalence: Lemma 1.1, applied along the deletion sequence. Linear time: keep a worklist of lines with ≤ 1 T-point and of points of degree ≤ 1, and update degrees and T-counts at each deletion (each incidence is touched O(1) times).

Size: by PLS, two T-points lie on at most one common line, and every line of R contains two T-points, so there are ≤ C(h,2) lines. A degree-2 point is determined by its pair of lines (PLS again), which gives the point bound. With degrees ≤ 3: count incidences between T-points and lines; each line has ≥ 2 and each T-point ≤ 3. ∎

**Corollary 1.3 (fixed-parameter status).** Parameterise by τ.
1. Over every infinite K, the problem has a polynomial kernel (Thm 1.2). Each slice τ ≤ k is decided in time O(|S|) once the finite table of answers for reduced schemes with h ≤ k is known.
2. The parameterised problem is uniformly FPT, i.e. there is a computable f with running time O(|S|) + f(τ), **iff** Th_∃⁰(K) is decidable. The same holds with "uniformly XP" in place of "uniformly FPT".

*Proof of 2.* If Th_∃⁰(K) is decidable, decide R by writing its realisability as an existential sentence with integer coefficients of size poly(h). Conversely, a uniform XP algorithm decides Real(K), and Real_{Δ≤3}(K) ≡ Th_∃⁰(K) for every infinite K by DesarguesForcingAndTheConcurrenceWallAtThree, Thm B. (The degree-4 statement of BoundedDegreeConcurrenceUniversality, Cor. 2 suffices here.) ∎

For K = ℚ this recovers TriplePointSlicewiseRealisability, Thm B(ii), and it extends it to every infinite field. The new content is the linear-time polynomial kernel. The earlier procedure needed O((n+m)³) time per slice.

## 2. The threshold: when τ alone decides

**Lemma 2.1 (structure of R).** In R, a T-point p lies on ≥ 3 lines, and each contains another T-point. Distinct lines through p share only p. So
  1 + Σ_{ℓ ∋ p} (|ℓ ∩ T| − 1) ≤ h.

In particular h ≥ 4 if R is nonempty. Call a line a **σ-line** if it contains ≥ 3 T-points. If h ≤ 6, each T-point lies on ≤ 2 σ-lines (three would need 1 + 3·2 = 7 T-points).

**Parametrisation.** Every line of R is the join of two of its T-points, and every degree-2 point is the meet of its two lines. So a realisation of R is determined by the positions c : T → P² of the T-points. The admissible c form the set C_σ: c(ℓ ∩ T) collinear for every σ-line ℓ.

For h ≤ 6 every T-point is on ≤ 2 σ-lines. Choose the σ-lines generically, then each T-point as the meet of its two σ-lines, or generically on its one σ-line, or freely in the plane. This parametrises a dense open subset of C_σ by an irreducible rational variety. This is also TriplePointSlicewiseRealisability §4(i). By ConcurrenceTwoStratumFieldFreeAndFeasible Thm B (matroid model at degree ≤ 2), or directly from this construction, a generic c has **no collinear triple of T-points other than those inside σ-lines**.

**Lemma 2.2 (what can vanish identically).** Let h ≤ 6 and let c be generic in C_σ. A faithfulness condition of R fails at c only if:
- (ii) three declared lines whose T-sets are pairwise disjoint are concurrent at c; or
- (i) a T-point lies on a declared line that does not contain it, or two declared lines coincide. Both mean an undeclared collinear triple of T-points.

*Proof.* List the conditions.
- T-point x on a line n ∌ x: x is collinear with two T-points of n. That is (i).
- Two lines equal: their T-sets are collinear. That is (i).
- Degree-2 point p = ℓ ∩ m lying on a third line n. Suppose n shares a T-point x with ℓ. Then ℓ ∩ n = {x} (unless (i)), so p = x and x ∈ m. Now x is not declared on m: otherwise x and p share ℓ and m, contradicting PLS. So x ∈ m is case (i). The same applies with m in place of ℓ. Otherwise the three T-sets are pairwise disjoint: case (ii).
- p = p′ for two degree-2 points: if their line pairs differ, three of the lines are concurrent at p, which is the previous case. If the pairs coincide, PLS is violated.
- p equals a T-point x: x lies on ℓ and m, and is declared on at most one of them (PLS), which gives (i).
- T-points pairwise distinct: generic. ∎

By the remark above, (i) never occurs for generic c when h ≤ 6. Hence:

**Corollary 2.3.** For h ≤ 6, R is realisable over K iff no instance of (ii) holds identically on C_σ.

**Theorem 2.4 (sharp slices).** Let S be a PLS.
1. If τ(S) ≤ 5, then S is faithfully realisable over every infinite field.
2. If τ(S) = 6 and char K ≠ 2, then S is faithfully realisable over K.
3. If char K = 2, a PLS with τ = 6 is unrealisable over K iff its reduced scheme R contains a complete quadrilateral pattern on its six T-points (defined below), with all three diagonals declared, and a point lying on two of the diagonals.
4. Sharpness: the scheme E6 below has τ = 6 and is realisable over K iff char K ≠ 2. The Fano plane has τ = 7 and is realisable iff char K = 2.

So the largest k such that "τ ≤ k ⇒ (realisable ⟺ PLS)" holds over K is **k₀(K) = 5 if char K = 2, and k₀(K) = 6 otherwise**.

*Proof.* Work with R and h = τ(R) ≤ τ(S). By Cor. 2.3 it suffices to find the instances of (ii) that vanish identically. An instance of (ii) needs three lines with pairwise disjoint T-sets, each of size ≥ 2, so h ≥ 6.

(1) Since h ≤ 5, (ii) is impossible. (If h ≤ 3, R is empty by Lemma 2.1.)

(2), (3): h = 6. Then the three lines have T-sets {a_1,b_1}, {a_2,b_2}, {a_3,b_3}, forming a perfect matching of T. No pair lies in a σ-line: the declared line through a_i and b_i would then be that σ-line (PLS), whose T-set is larger.

Suppose some a_1 lies on ≤ 1 σ-line λ. In the parametrisation, a_1 is free on λ (or in the plane), and moving it changes nothing else. Fix everything except a_1, and let w be the meet of the other two joins. Here w ≠ b_1, since otherwise b_1 would lie on the two other joins, which is case (i). Concurrency for all positions of a_1 would force λ = b_1w, so b_1 ∈ λ. That is impossible: b_1 is not declared on λ (previous paragraph), and an undeclared collinearity of T-points is case (i), which does not occur for generic c. (In the plane case a_1 simply leaves the line b_1w.) So concurrency is not identical.

Otherwise all six T-points lie on two σ-lines each. Counting incidences gives 12 = Σ|λ ∩ T| with every term ≥ 3, so there are 3 or 4 σ-lines. Three σ-lines meet pairwise in at most 3 points, which cannot carry six points on two lines each. So there are four σ-lines in general position, and T is their six meets p_ij (i < j ≤ 4). This is the **complete quadrilateral pattern**.

The pairs not on a common σ-line are {p_ij, p_kl} with {i,j} ∩ {k,l} = ∅, and they form exactly one matching: the three diagonals. Four lines in general position are projectively unique. Take x = 0, y = 0, z = 0, x + y + z = 0, with meets p12 = (0,0,1), p13 = (0,1,0), p14 = (0,1,−1), p23 = (1,0,0), p24 = (1,0,−1), p34 = (1,−1,0). The diagonals are x + y = 0, x + z = 0, y + z = 0. They are concurrent iff the matrix of their equations is singular; its determinant is 2. So they are concurrent iff char K = 2.

In char ≠ 2, nothing vanishes identically, which proves (2). In char 2 the diagonals always meet in one point w, and an identical failure of faithfulness occurs iff a declared point is forced to be w. A degree-2 point on two diagonals is w and lies on the third. A degree-2 point on one diagonal and on a line m through w would need T(m) disjoint from two diagonals, hence T(m) is the third pair and m is the third diagonal (PLS). This proves (3).

(4) **E6.** Points A, B, C, D, D1, D2, D3. Lines:
  {A,B,D1}, {C,D,D1}, {A,C,D2}, {B,D,D2}, {A,D,D3}, {B,C,D3}, {D1,D2}.

It is a PLS. A, B, C, D, D1, D2 have degree 3 and D3 has degree 2, so τ = 6. In a faithful realisation no three of A, B, C, D are collinear. For example A, B lie on {A,B,D1}, and C is not declared on it. So take the frame A = (1,0,0), B = (0,1,0), C = (0,0,1), D = (1,1,1). Then:
- D1 = AB ∩ CD = (1,1,0);
- D2 = AC ∩ BD = (1,0,1);
- D3 = AD ∩ BC = (0,1,1);
- the line D1D2 has equation x − y − z = 0, and at D3 it takes the value −2.

So D3 lies on the declared line {D1,D2}, on which it is not declared, iff char K = 2. In char ≠ 2, E6 is realisable by (2). **Fano:** add D3 to the last line. That incidence then holds iff char K = 2. In char 2 the same coordinates give a faithful realisation, which is classical (Grünbaum, *Configurations of Points and Lines*). ∎

**Algorithm.** For τ ≤ 6: compute R in linear time and test PLS. If char K = 2 and h = 6, also test the quadrilateral-with-diagonals pattern, which takes constant time once R has bounded size. No table and no field arithmetic are needed.

**Correction.** TriplePointSlicewiseRealisability states that characteristic-dependence first appears at τ = 7 (README row C; Proof §4, last paragraph: "seven for the characteristic, and is absent at six or fewer"). E6 shows that it already appears at τ = 6. That package's Theorem C(i), "for τ ≤ 6 the answer depends only on char K", remains correct, and Theorem 2.4 makes it explicit.

## 3. Bounded pathwidth does not help over ℚ

The Levi graph of S is the bipartite point–line incidence graph.

**Theorem 3.1.** There is an absolute constant c₀ such that faithful realisability over ℚ of line-schemes with every point on exactly 3 lines, every line carrying ≤ 8 points, and Levi graph of pathwidth ≤ c₀, is Σ⁰₁-complete. The same holds for the line version (every line exactly 3 points, every point on ≤ 8 lines).

Status: proved modulo DesarguesForcingAndTheConcurrenceWallAtThree, Thm A/B (unaudited, which in turn inherits completeness from BoundedDegreeConcurrenceUniversality). Also used: the MRDP theorem (classical) and Bhargava–Burungale (ℤ Diophantine in ℚ, arXiv 2611.16130).

*Proof.* Membership in Σ⁰₁: enumerate rational witnesses.

**A family of systems of bounded width.** Let W ⊂ ℕ be the halting set. By MRDP there is a fixed polynomial D ∈ ℤ[a, x_1, …, x_m] with a ∈ W ⟺ ∃x ∈ ℕ^m D(a, x) = 0. Replace ℕ by ℤ with four squares per variable. Then replace ℤ by ℚ using the fixed Diophantine definition of ℤ in ℚ: ℤ = {u ∈ ℚ : ∃y ∈ ℚ^r P(u, y) = 0}. This gives a fixed finite system E(s, z) over ℤ, in a fixed number of variables z besides s, with
  a ∈ W ⟺ E(a, z) has a solution z over ℚ.

Encode the integer a = Σ_{i<L} ε_i 2^i (L = bit length) by
  t_0 − 1 = 0,  t_{i+1} − t_i − t_i = 0,  u_0 = 0,  u_{i+1} − u_i − ε_i t_i = 0,  s − u_L = 0
(the ε_i ∈ {0,1} are fixed coefficients). Call the whole system F_a. All its coefficients lie in {0, ±1} (the doubling is written t_i + t_i, so the char-2 issue of the source Theorem A does not arise). Its variable–equation incidence graph is a path (the chain) with a fixed graph (the system E) attached at s. So it has pathwidth ≤ p₀ for an absolute p₀. Every variable lies in O(1) equations, and every equation has O(1) monomials. a ↦ F_a is polynomial-time, and F_a is solvable over ℚ iff a ∈ W.

**Width is preserved by the construction.** T_F is built from F by bounded local substitution (source §2, input §§2–3):
- each equation f_j becomes a value-program block of size O(1), since f_j has bounded size;
- each variable x becomes program variables a_x, b_x, whose copy paths have length equal to the number of occurrences, which is O(1);
- every relation becomes one multiplication line with relays;
- every line of size ≥ 4 becomes a virtual line with O(1) Desargues gadgets.

So there are sets B_v of uniformly bounded size g, one for each vertex v of the incidence graph G of F (each variable and each equation owns its gadgets; a relay between the two is assigned to one end), such that every Levi edge of T_F lies inside B_u ∪ B_v for some edge or vertex uv of G.

Replacing each bag X of a path decomposition of G by ∪_{v ∈ X} B_v gives a path decomposition of the Levi graph of T_F of width ≤ (p₀ + 1)g − 1 =: c₀. (Each element of B_v occupies the same contiguous interval of bags as v.) Dualising keeps the Levi graph. By Theorems A/B of the source, a ↦ T_{F_a} (or its dual) is a many-one reduction of W. ∎

**Contrast.** Bounding τ makes every slice decidable (Cor. 1.3). TriplePointSlicewiseRealisability, Thm B(iii) calls this "no finite hardness kernel". Bounding the pathwidth of the Levi graph does not: there **is** a finite width kernel, in the same way as Sun's 11-unknown bound for H10(ℤ). Treewidth controls the shape of the dependency graph, not the number of nonlinear constraints. That number, τ, is what controls the arithmetic.

## 4. What is not claimed

- Over ℝ, the complexity of bounded-pathwidth instances is open here. The reduction above uses a fixed Diophantine polynomial, and ∃ℝ-hardness would need a bounded-width hard family for ETR.
- The degree-3 hardness used in §3 and in Cor. 1.3(2) is inherited from the unaudited source and input packages.
- The kernel bound O(h⁴) on points is not claimed to be optimal.
