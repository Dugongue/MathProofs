# Rational matrix completion of rank two is undecidable: proof

Status: informal, not independently audited. The proof is self-contained apart from the theorem that H10(ℚ) is undecidable (Bhargava–Burungale, arXiv 2611.16130: ℤ is Diophantine in ℚ) and the other H10 results quoted in the corollaries.

## 0. Statements

A *partial matrix over K* is M ∈ (K ∪ {∗})^{m×n}. A *completion over K* replaces each ∗ by an element of K. COMPL_r(K) is the problem: given M with entries in a fixed computable subring (ℤ, or the prime field), decide whether M has a completion over K of rank ≤ r. POLY(K) is the problem: given a finite system of polynomial equations with integer coefficients, decide whether it has a solution in K.

**Theorem A.** Let K be a field of characteristic ≠ 2. Then COMPL_2(K) and POLY(K) are equivalent under computable reductions. More precisely:
- (i) COMPL_2(K) many-one reduces to POLY(K);
- (ii) POLY(K) reduces to COMPL_2(K) by a disjunctive truth-table reduction. A system of N equations is solvable iff at least one of at most 4^N partial matrices, computable from it, has a rank-≤ 2 completion. Each of these matrices has size linear in N and entries in {0, ±1, ±2, ±1/2} together with the constants of the system.

**Corollary B.** Rank-≤ 2 completion over ℚ is undecidable, already for partial matrices with integer entries (clear denominators; scaling M does not change the rank).

Together with RankTwoIntegerMatrixCompletionIsDecidable (sha 8f376ca; Theorem A there, confirmed by its Verification.md) this gives:

| rank bound r | completion over ℤ | completion over ℚ |
|---|---|---|
| 1 | decidable | decidable (Remark 4.1) |
| 2 | **decidable** (8f376ca) | **undecidable** (Corollary B) |
| ≥ 3 | undecidable (Shitov 1611.01559, Thm 7) | undecidable (Shitov, Thm 7, with Bhargava–Burungale) |

Rank two is therefore the exact place where integer and rational low-rank completion separate.

## 1. Completion as points on the projective line

### Lemma 1.1 (factorisation)
Over a field K, a matrix N has rank ≤ 2 iff N = U W′ᵀ with U ∈ K^{m×2}, W′ ∈ K^{n×2}. Put w_j = R^{-1} w′_j with R = (0 1; −1 0). Then u_i · w′_j = det(u_i, w_j). So COMPL_2(K) asks for vectors u_i, w_j ∈ K² with

  det(u_i, w_j) = c_ij for (i, j) ∈ E, (∗)

where E is the set of specified positions. This proves Theorem A(i): (∗) is a polynomial system.

From now on fix a system (∗). Let E₀ ⊆ E be the positions with c_ij = 0, let E* = E ∖ E₀, and let G* be the bipartite graph on the vertex set {u_i} ∪ {w_j} with edge set E*. A cycle u_{i_1} w_{j_1} u_{i_2} w_{j_2} ⋯ u_{i_k} w_{j_k} (back to u_{i_1}) of G* has two kinds of edges: the *odd* edges (u_{i_s}, w_{j_s}) and the *even* edges (u_{i_{s+1}}, w_{j_s}).

### Lemma 1.2 (cycle criterion)
Suppose every vertex is incident to at least one edge of E*. Then (∗) is solvable over K iff there are points p_i, q_j ∈ ℙ¹(K), with representatives p̃_i, q̃_j ∈ K² ∖ {0}, such that:
- (a) p_i = q_j for (i, j) ∈ E₀;
- (b) p_i ≠ q_j for (i, j) ∈ E*;
- (c) for every cycle of G*, ∏_odd det(p̃, q̃) / ∏_even det(p̃, q̃) = ∏_odd c / ∏_even c.

Condition (c) does not depend on the representatives, because every vertex of a cycle lies on exactly one odd and one even edge of it.

*Proof.* (⇒) Every vertex has a nonzero entry, so all u_i, w_j are nonzero. Put p_i = [u_i] and q_j = [w_j]. Then det = 0 iff the two points are equal, which gives (a) and (b), and (c) holds with p̃ = u, q̃ = w. (⇐) We look for u_i = λ_i p̃_i and w_j = μ_j q̃_j with λ, μ ∈ K*. Condition (a) gives det = 0 = c on E₀ for any scales. On E* we need λ_i μ_j = c_ij / det(p̃_i, q̃_j) =: ρ_ij ∈ K*, which is possible by (b). A system λ_i μ_j = ρ_ij over a bipartite graph, with values in an abelian group, is solvable iff the alternating product of ρ around every cycle is 1. To see this, fix λ = 1 at one vertex of each component of a spanning forest, propagate along the forest, and check the remaining edges through their fundamental cycles. That condition is exactly (c). ∎

### Lemma 1.3 (invariance)
The solvability of (∗) is unchanged if every u_i, w_j is replaced by g u_i, g w_j and then every u_i is divided by det g, for g ∈ GL_2(K). Since PGL_2(K) is 3-transitive on ℙ¹(K), any three distinct points of a realisation may be moved to ∞ = [1:0], 0 = [0:1], 1 = [1:1].

*Proof.* det(g u, g w) = det(g) det(u, w). ∎

In affine coordinates (a point x ∈ K is [x:1] with representative (x, 1)) we have

  det((a,1),(b,1)) = a − b,  det((a,1),(1,0)) = −1,  det((1,0),(b,1)) = 1.  (1.4)

## 2. Gadgets

We build patterns from *named points* such as I (to become ∞), Z (to become 0), O (to become 1), and variable points x, y, …. Each named point P has several *copies*, which are vertices of G*. A u-copy is a row and a w-copy is a column. Copies are *tied* to P as follows. Pick one u-copy P^u and one w-copy P^w of P that lie on gadget cycles, and give the entry (P^u, P^w) the value 0. Give every other w-copy of P a 0 entry against P^u, and every other u-copy a 0 entry against P^w. Every copy lies on a gadget cycle, so every copy has a nonzero entry. By Lemma 1.2(a), all copies of P therefore represent the same point of ℙ¹. Every gadget below is one cycle of G* on *fresh* copies. So G* is the disjoint union of the gadget cycles, and condition (c) of Lemma 1.2 consists exactly of the gadget conditions, with no cycles from interactions between gadgets. All entries not mentioned are ∗.

Below, the condition of a gadget is computed after normalising (Lemma 1.3) I, Z, O to ∞, 0, 1, using (1.4). Each gadget is a cycle whose vertices are listed in order. Its prescribed values c are chosen so that ∏_odd c / ∏_even c equals the stated constant. One can always put c = 1 on all edges except one.

- **A(x): x is affine.** Cycle (x^u, I^w, O^u, I^w′). Nonzero entries say x ≠ ∞ (and O ≠ ∞). All four determinants equal −1, so the cycle value is 1. Prescribe value 1.
- **D(x, y; c; r): y − c = r(x − c) and x ≠ c**, for r ∈ K*. Cycle (x^u, I^w, y^u, c^w). The odd edges (x, I), (y, c) have determinants −1 and y − c. The even edges (y, I), (x, c) have −1 and x − c. So the cycle value is (y − c)/(x − c); prescribe r. Nonzero entries say x, y ∉ {c, ∞}, and y ≠ c follows from the equation.
- **M(x, y; v): v = y(1 − x) with x ≠ 0, y ≠ 0.** Cycle (x^u, Z^w, I^u, v^w, y^u, Z^w′, O^u, I^w′). The odd edges (x,Z), (I,v), (y,Z′), (O,I′) have determinants x, 1, y, −1. The even edges (I,Z), (y,v), (O,Z′), (x,I′) have 1, y − v, 1, −1. So the cycle value is xy/(y − v); prescribe 1. Nonzero entries say x ≠ 0, y ≠ 0, v ≠ ∞, y ≠ v, x ≠ ∞. Given the equation, y ≠ v is equivalent to x ≠ 0 and y ≠ 0.
- **Frame.** D(O, O; Z; 1) and D(Z, Z; O; 1), each with two distinct u-copies of the repeated point. These force O ∉ {I, Z} and Z ≠ I. So I, Z, O are distinct, and Lemma 1.3 applies.
- **Constants.** For k ∈ K*, the point P_k is fixed by D(O, P_k; Z; k), that is, P_k − 0 = k(1 − 0). P_0 is Z and P_1 is O.
- **Equality** E(x, y): tie x and y as one named point.

### Lemma 2.1 (gadget soundness and completeness)
Let Φ be a finite conjunction of gadgets A, D, M, E and the frame gadgets, over named points. Let M_Φ be the partial matrix built above. Then M_Φ has a rank-≤ 2 completion over K iff there is an assignment of elements of K to the named points with I, Z, O ↦ ∞, 0, 1 under which every gadget condition holds, including the stated inequalities.

*Proof.* By Lemma 1.2 and Lemma 1.3, and the computations above. In the direction (⇐), given affine points satisfying the conditions, the points of every gadget cycle are pairwise distinct along its edges, by the stated inequalities. So (b) holds, (a) holds by the ties, and (c) holds gadget by gadget. ∎

## 3. Reduction of polynomial systems (Theorem A(ii))

Write a system over ℤ in normal form: every equation is x = k (k ∈ ℤ), x + y = z, or x·y = z, in variables ranging over K. Add A(p) for every variable and for every auxiliary point p introduced below (x′, m), and let H = P_{1/2} (this uses char K ≠ 2). Replace each equation by one of the following alternatives. A *case vector* σ chooses one alternative for each equation. Each alternative implies its equation, and every solution of the equation satisfies the conditions of at least one alternative (with the auxiliary points computed from the solution).

**x = k.** E(x, P_k). One alternative.

**x·y = z.**
- (m1) y = 0: E(y, Z), E(z, Z).
- (m2) y ≠ 0, x = 1: E(x, O), E(z, y).
- (m3) y ≠ 0, x = 1/2: E(x, H), D(y, z; Z; 1/2). Since y ≠ 0, this says z = y/2.
- (m4) y ≠ 0, x ∉ {1, 1/2}: a fresh point x′ with D(x, x′; H; −1), that is, x′ = 1 − x (which needs x ≠ 1/2), then M(x′, y; z), that is, z = y(1 − x′) = xy (which needs x′ ≠ 0, i.e. x ≠ 1, and y ≠ 0).

**x + y = z.**
- (a1) x = y = 0: E(x, Z), E(y, Z), E(z, Z).
- (a2) x = y ≠ 0: E(x, y), D(x, z; Z; 2).
- (a3) x ≠ y, x + y = 0: E(z, Z), D(x, y; Z; −1). Here x ≠ 0, since x = 0 would force y = 0 = x.
- (a4) x ≠ y, x + y ≠ 0: a fresh point m with D(x, y; m; −1), that is, y − m = −(x − m), so m = (x + y)/2 (this needs x ≠ m, i.e. x ≠ y). Then D(m, z; Z; 2), so z = 2m = x + y (this needs m ≠ 0).

For a case vector σ, let Φ_σ be the conjunction of the frame gadgets, all A(x), and the chosen alternatives. If Φ_σ is satisfiable, the system has a solution: read off the variables, since every alternative implies its equation. Conversely, a solution determines σ (choose for each equation the alternative matching the solution) and the auxiliary points x′ = 1 − x and m = (x + y)/2, and then all conditions of Φ_σ hold. By Lemma 2.1 the system is solvable iff some M_{Φ_σ} has a rank-≤ 2 completion. There are at most 4^N case vectors. ∎

## 4. Remarks and corollaries

**Remark 4.1 (rank one).** COMPL_1(K) is decidable for every computable field. For a rank-one completion u_i w_j = c_ij, guess which u_i, w_j vanish. Then nonvanishing is forced on the remaining positions, and solvability over K* is the cycle condition of Lemma 1.2 for the scalars, which can be checked.

**Corollary 4.2 (other fields).** COMPL_2(K) is undecidable for K = ℚ (Bhargava–Burungale 2611.16130), for every totally real number field (2612.08971), for ℚ(t) and ℝ(t) (Denef), and for F_q(t) with q odd (Pheidas). It is decidable for algebraically closed and real closed fields (Tarski). Over ℂ(t) it is equivalent to H10(ℂ(t)), which is open.

**Corollary 4.3 (integral versus rational pairings).** For the alternating form on ℚ², partial cross-Gram data are undecidable: are there x_i, y_j ∈ ℚ² with det(x_i, y_j) = c_ij on prescribed pairs? The same data over ℤ² are decidable (8f376ca). The same holds for the hyperbolic plane over ℚ versus over ℤ (substitute y ↦ Gy).

**Corollary 4.4 (Heisenberg group over ℚ).** In H_3(ℚ), systems of single-commutator equations [x_i, y_j] = z^{c_ij} with c_ij ∈ ℚ are undecidable. Here z^c denotes the central element with coordinate c, and [x, y] = z^{det(x̄, ȳ)}. The same systems in H_3(ℤ) are decidable (8f376ca, Corollary 3.2). Undecidability of the full Diophantine problem of H_3(ℚ) is not new, since H_3(ℚ) interprets ℚ. What is new is that single-commutator systems already suffice over ℚ, while over ℤ they do not.

**Remark 4.5 (why ℤ and ℚ differ).** In both cases a completion is a configuration of points on ℙ¹ with prescribed multi-ratios. Over ℚ the scales λ_i, μ_j range over the group ℚ*, so only the cycle multi-ratios matter (Lemma 1.2), and multi-ratios through ∞ define dilations and multiplication (gadgets D, M). Over ℤ the scales are contents dividing the prescribed values. These are finitely many guesses, and the remaining primitive configuration is an orbit of the virtually free group SL_2(ℤ), whose equations with rational constraints are decidable (Diekert–Elder 1701.03297, Thm 14.2).

**Remark 4.6 (scope of the reduction). [Superseded 2026-12-10 by `GenericGadgets.md`: the case split is removed, the reduction is many-one, and a fixed pattern exists.]** The reduction in (ii) is disjunctive: it has exponentially many cases. So it does not give a fixed pattern. Two questions remain open: whether one fixed rational pattern with two varying entries realises every c.e. set (as for rank 3 over ℤ, FixedObjectUniversalityForDecisionProblems Thm 4.3), and whether COMPL_2(ℝ) is ∃ℝ-complete under polynomial-time many-one reductions. Characteristic 2 needs a different midpoint gadget and is not treated here.
