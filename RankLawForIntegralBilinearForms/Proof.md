# The rank law for integral bilinear forms: proofs

Status: informal, not independently audited. Proved modulo one cited theorem: the existential theory with rational constraints of a finitely generated virtually free group is decidable (Diekert–Elder, arXiv 1701.03297, Theorem 14.2; for SL(2, ℤ) with matrix constants, Corollary 15.1).

## 0. Setting

Let B : ℤ^m × ℤ^n → ℤ be bilinear, B(u, v) = uᵀGv with G ∈ ℤ^{m×n}. A *one-term cross system* for B has unknown row vectors u_1, …, u_p ∈ ℤ^m, unknown column vectors v_1, …, v_q ∈ ℤ^n and equations

  B(u_i, v_j) = c_ij  ((i, j) ∈ E),  c_ij ∈ ℤ.

When m = n and G is symmetric or alternating, a *one-family system* has unknowns u_1, …, u_p ∈ ℤ^m and equations B(u_i, u_j) = c_ij for (i, j) in a set E that may contain diagonal pairs (i, i).

A *fixed universal pattern* is a fixed system (fixed E, fixed right sides) except that two right sides are a₀ + e·w* and a₁ + n·w* for a fixed nonzero integer w*, such that the system is solvable iff n ∈ W_e ((W_e) a standard numbering of the c.e. sets).

**Smith reduction.** There are S ∈ GL_m(ℤ), T ∈ GL_n(ℤ) with SᵀGT = D = diag(d_1, …, d_ρ, 0, …, 0), d_1 | d_2 | … | d_ρ, d_b ≥ 1, ρ = rank G. The substitutions u = Su′, v = Tv′ are bijections of ℤ^m and ℤ^n and B(u, v) = Σ_{b ≤ ρ} d_b u′_b v′_b. Coordinates b > ρ never affect any value, so a cross system has a solution iff it has one with those coordinates 0. **Hence for cross systems we may assume m = n = ρ and B(u, v) = Σ_b d_b u_b v_b, D nondegenerate.** (For one-family systems the two sides cannot be transformed independently; see §3.)

## 1. Rank at most two: decidable

### Theorem 1.1
For every integral bilinear form B of rank ≤ 2, one-term cross systems are decidable.

*Proof.* Rank 0 is trivial. Rank 1: B(u, v) = d_1 u_1 v_1, and u ↦ u_1, v ↦ v_1 are onto ℤ, so the system is "d_1 x_i y_j = c_ij", unsolvable unless d_1 | c_ij, and otherwise a rank-one product system x_i y_j = c_ij/d_1, decidable by Theorem 4.2 of FixedObjectUniversalityForDecisionProblems (components of the nonzero graph have finitely many candidate assignments; zero edges are satisfied by setting vertices outside that graph to 0, and are violated exactly when they join two vertices of it).

Rank 2: B(u, v) = d_1u_1v_1 + d_2u_2v_2 = u · w′ with w′ = Dv. The map v ↦ Dv is a bijection of ℤ² onto the lattice Λ = d_1ℤ ⊕ d_2ℤ. With J = (0 1; −1 0) we have x · y = det(x, J^{−1}y) (indeed det(x, z) = xᵀJz), so with w = J^{−1}w′ the system becomes

  det(u_i, w_j) = c_ij, (i, j) ∈ E,  u_i ∈ ℤ²,  w_j ∈ Λ′ := J^{−1}Λ.   (∗)

Λ′ is a lattice of index d_1d_2 =: N in ℤ², and Nℤ² ⊆ Λ′.

We follow the reduction of RankTwoIntegerMatrixCompletionIsDecidable (Proposition 2.3) and add one rational constraint.

*Zero guess.* Guess the set Z of unknowns equal to 0; reject if an equation with c_ij ≠ 0 meets Z; delete the equations meeting Z. (0 ∈ Λ′, so this is compatible with the lattice condition.)

*Content guess.* Each remaining unknown is x = g·x̃ with g ≥ 1 and x̃ primitive. For an unknown in an equation with c ≠ 0, g divides c: finitely many choices. For a row unknown occurring only in equations with c = 0, put g = 1 (the equations are homogeneous in it). For a column unknown w_j occurring only in equations with c = 0, put g = N: then w_j = Nw̃_j ∈ Nℤ² ⊆ Λ′ automatically, and its equations det(·, w_j) = 0 are unchanged by the scale. Reject a guess if some c_ij/(g_ih_j) is not an integer; put d_ij = c_ij/(g_ih_j).

*Group form.* Write ũ_i = A_ie_1, w̃_j = B_je_1 with A_i, B_j ∈ SL_2(ℤ). By Lemma 2.1 of the rank-two package, det(A_ie_1, B_je_1) = (A_i^{−1}B_j)_{21}, so each equation becomes A_iX_{ij}B_j^{−1} = 1 with X_{ij} ∈ L(d_ij) = {X : X_21 = d_ij}, a rational subset (Lemma 2.2 there: a finite union of double cosets ⟨T⟩X⟨T⟩, T = (1 1; 0 1)). The lattice condition h_jB_je_1 ∈ Λ′ depends only on B_j mod N; so it says B_j ∈ C_j, where C_j is a union of cosets of the principal congruence subgroup Γ(N). Γ(N) has finite index in SL_2(ℤ), hence is finitely generated, hence rational, and so is every finite union of its cosets. Conversely a solution (A, B, X) of the constrained group system gives u_i = g_iA_ie_1 ∈ ℤ², w_j = h_jB_je_1 ∈ Λ′ solving (∗).

So (∗) is solvable iff, for one of finitely many computable guesses, a system of equations with rational constraints over SL_2(ℤ) is solvable. SL_2(ℤ) ≅ ℤ/4 ∗_{ℤ/2} ℤ/6 is finitely generated and virtually free, and Diekert–Elder Theorem 14.2 decides such systems. ∎

### Theorem 1.2 (one family, unimodular binary forms)
Let G ∈ GL_2(ℤ) be symmetric or alternating. One-family systems u_iᵀGu_j = c_ij, including diagonal equations u_iᵀGu_i = c_ii, are decidable. (Examples: the hyperbolic plane U, ⟨1⟩ ⊕ ⟨1⟩, ⟨1⟩ ⊕ ⟨−1⟩, ⟨−1⟩ ⊕ ⟨−1⟩, the form det.)

*Proof.* Put M = J^{−1}G ∈ GL_2(ℤ); then xᵀGy = det(x, My). Work in GL_2(ℤ) ≅ D_4 ∗_{D_2} D_6, finitely generated and virtually free; SL_2(ℤ) is a subgroup of index 2, hence a rational subset of GL_2(ℤ). Zero and content guesses as above (for a diagonal equation, g_i² | c_ii; unknowns occurring only in equations with right side 0 get content 1, all equations being homogeneous in each unknown). Write ũ_i = A_ie_1 with the rational constraint A_i ∈ SL_2(ℤ). Then

  det(A_ie_1, MA_je_1) = det(A_i) · (A_i^{−1}MA_j)_{21} = (A_i^{−1}MA_j)_{21},

so each equation, diagonal ones included, becomes A_iX_{ij} = MA_j with X_{ij} ∈ L^±(d_ij) = {X ∈ GL_2(ℤ) : X_21 = d_ij}. This set is rational: its determinant-one part is L(d_ij); its determinant −1 part is L(d_ij)·diag(1, −1), since right multiplication by diag(1, −1) negates the second column and leaves the (2, 1) entry. The equation has the constant M, which Diekert–Elder allow. Conclude as in 1.1. ∎

Theorem 1.2 for symmetric anchors is also in earlier unpublished notes of this project (exact symmetric rank-two completion with a unimodular anchor, NP-complete); it is included here because of the corollaries in §4.

## 2. Rank at least three: one fixed universal pattern

### Theorem 2.1
For every integral bilinear form B of rank ≥ 3 there is a fixed universal pattern of one-term cross equations, with w* = d_1d_2d_3 (the product of the first three invariant factors).

*Proof.* Assume the Smith reduction: B(u, v) = Σ_{b ≤ ρ} d_bu_bv_b on ℤ^ρ × ℤ^ρ, ρ ≥ 3. Put N = d_1d_2d_3.

*Frame.* Unknown rows E_1, …, E_ρ and columns F_1, …, F_ρ with B(E_a, F_b) = d_aδ_ab. In matrix form EDFᵀ = D, so det E · det F = 1 and E, F ∈ GL_ρ(ℤ). The substitution u ↦ uE^{−1}, v ↦ vF^{−1} preserves B, because E^{−1}DF^{−T} = E^{−1}(EDFᵀ)F^{−T} = D, sends the frame to the standard bases, and is a bijection on solutions. So we may assume E_a = F_a = e_a. Then
- a *row pin* B(u, F_b) = d_bu_b with right side Nπ forces u_b = (N/d_b)π for b ≤ 3, and with right side 0 forces u_b = 0;
- a *column pin* B(E_a, v) = d_av_a with right side d_aπ forces v_a = π.

*The pattern.* Take the fixed one-term pattern Γ° of Theorem 4.3 of FixedObjectUniversalityForDecisionProblems for the standard pairing on ℤ³ (frame; row carriers R^b(x) with one free coordinate and two coordinates pinned to 1; auxiliary rows A(s) = (1, 0, s), A′(s) = (0, 1, s); column carriers C^b(y); product columns D(y, w) = (y, w, 1) and sum columns S(a, b) = (a, b, 1); linear links, product and sum gadgets; pins z = 1, z = e, z = n). Build Γ_B:
- every unknown of Γ° becomes an unknown of Γ_B, and every vector gets the extra coordinates 4, …, ρ pinned to 0 (row and column pins with right side 0);
- a row pin "u_b = π" of Γ° becomes the row pin with right side Nπ; a column pin "v_a = π" becomes the column pin with right side d_aπ;
- every other equation u · v = c of Γ° becomes B(u, v) = Nc.
The two parameter equations (pins with right sides e and n in Γ°) get right sides Ne and Nn.

*Scaling.* For row vectors put ũ = u · diag(N/d_1, N/d_2, N/d_3) (and 0 beyond coordinate 3), leaving columns unchanged. Then for every row u and column v with zero coordinates beyond 3,

  B(ũ, v) = Σ_{b ≤ 3} d_b(N/d_b)u_bv_b = N(u · v).

So a solution of Γ° gives a solution of Γ_B (rows ũ, columns as they are, standard frame): pins and equations match by the last display.

*Integrality is forced.* Conversely take a solution of Γ_B with the frame normalised. Every non-frame row of Γ° has at most one free coordinate among 1, 2, 3, the others being pinned; so in Γ_B its pinned coordinates are (N/d_b)π ∈ (N/d_b)ℤ. Let b be its free coordinate. In Γ° that row occurs in a link with a column whose coordinate b is pinned to 1 (R^b(x) is linked with C^{b′}(y), b′ ≠ b, whose coordinate b is 1; A(s) and A′(s) are linked with C^1(t), C^2(t), whose third coordinate is 1; if some row lacked such a link, add one to a fresh column carrier, which constrains nothing). In Γ_B that equation reads

  d_bũ_b · 1 + Σ_{c ≠ b} d_cũ_cv_c = N·κ.

For c ≠ b the row coordinate is pinned, ũ_c = (N/d_c)π_c, so d_cũ_cv_c = Nπ_cv_c ∈ Nℤ. Hence d_bũ_b ∈ Nℤ, i.e. ũ_b ∈ (N/d_b)ℤ. So every non-frame row lies in ⊕_{b ≤ 3}(N/d_b)ℤ, and u := ũ · diag(d_b/N) is integral. By the scaling identity, (u, v) solves Γ° (frame standard; frame rows are used in Γ_B only for column pins, which match the column pins of Γ°).

So Γ_B with right sides Ne, Nn is solvable iff Γ° with e, n is, iff n ∈ W_e. ∎

### Corollary 2.2 (the rank law)
For one-term cross systems over an integral bilinear form B:
- rank B ≤ 2: decidable (Theorem 1.1);
- rank B ≥ 3: one fixed pattern realises every c.e. set (Theorem 2.1); in particular undecidable, Σ⁰₁-complete, with all the index-set consequences of Corollary 2.2 of FixedObjectUniversalityForDecisionProblems.
The rank is the only invariant: neither unimodularity, nor the signature, nor the discriminant, nor symmetry matters.

### Corollary 2.3 (one family)
If B is symmetric or alternating of rank ≥ 3, one-family systems have a fixed universal pattern that uses no diagonal equation.

*Proof.* Split the unknowns of Γ_B into the row family and the column family, both now in the same lattice; Γ_B only contains equations B(row, column), and since the two families are disjoint sets of unknowns, the one-family system is literally the cross system (Theorem 2.1, whose Smith reduction transforms the two families independently). ∎

## 3. What remains open in rank two
One-family systems for a non-unimodular binary form G (e.g. ⟨1⟩ ⊕ ⟨2⟩). With M = J^{−1}G, det M ∉ {±1}, the equation det(u_i, Mu_j) = c couples a primitive vector with the primitive part of its image under M. For A in a coset of Γ_M = SL_2(ℤ) ∩ M^{−1}SL_2(ℤ)M one has MA = ψ(A)·H_k with ψ(γ) = MγM^{−1} and H_k a fixed Hermite form, so the system involves both A and ψ(A): an equation twisted by a partial isomorphism between finite-index subgroups, which Diekert–Elder's framework does not cover as stated. Cross systems for such G are decidable (Theorem 1.1). If every norm u_iᵀGu_i is prescribed and G is definite, the problem is finite.

## 4. Corollaries

### 4.1 Intersection forms of manifolds
For a compact oriented manifold X of dimension 2k let Q_X be the intersection pairing on H_k(X; ℤ)/torsion (torsion classes pair to zero, so a torsion part of a class can be chosen freely). *Cross realisation*: given a partial integer matrix C, are there classes a_i, b_j with a_i · b_j = C_ij on the prescribed entries? *Gram realisation*: one family a_i with a_i · a_j = C_ij, diagonal (self-intersections) allowed.

(a) Every compact oriented X (boundary allowed; Q_X arbitrary): cross realisation is decidable iff rank Q_X ≤ 2, and for rank Q_X ≥ 3 one fixed partial matrix with two varying entries is universal. (Corollary 2.2. Every symmetric integer matrix is the intersection form of a compact 4-manifold with boundary, e.g. the trace of surgery on a framed link with that linking matrix, so the non-unimodular half of the law is needed here.)

(b) Closed X: Q_X is unimodular (Poincaré duality). Cross and Gram realisation are decidable iff b_k ≤ 2 (Theorems 1.1, 1.2; rank one is Theorem 4.2 of the framework, in its one-family form) and universal with one fixed table iff b_k ≥ 3 (Corollary 2.3). For closed 4-manifolds: S⁴, ℂP², S² × S², ℂP² # ℂP̄² are on the decidable side; ℂP² # 2ℂP̄², (S² × S²) # (S² × S²), the K3 surface are universal. For surfaces Σ_g (k = 1, alternating form): the torus is decidable, every genus ≥ 2 is universal.

### 4.2 Lattices
For every integral lattice L, cross realisation is decidable iff rank(L/rad L) ≤ 2 and universal otherwise. Néron–Severi lattices of K3 surfaces are nondegenerate (Hodge index), so the threshold is Picard number 2 versus ≥ 3, whatever the discriminant. Positive definite lattices with all norms prescribed: finite, decidable; universality in definite lattices of rank ≥ 3 comes from unprescribed norms (Corollary 2.3 uses none).

### 4.3 A candidate law refuted
"Decidable iff O(B) is virtually free" is false: O(B) is finite for every definite form, yet definite forms of rank ≥ 3 are universal (Corollary 2.3). The group that governs cross systems is the group of pairs (X, Y) ∈ GL_ρ(ℤ)² with XDYᵀ = D (after Smith reduction). Projection to X identifies it with {X ∈ GL_ρ(ℤ) : D^{−1}X^{−1}D is integral}, a subgroup containing the principal congruence subgroup of level d_ρ, hence of finite index in GL_ρ(ℤ); it is virtually free iff ρ ≤ 2. In this form the candidate law and the rank law agree.

## 5. Relation to the starting packages (extends; no correction needed)
- RankTwoIntegerMatrixCompletionIsDecidable, Corollary 3.1 (unimodular binary lattices): extended to every binary form, unimodular or not (Theorem 1.1), and to one-family Gram data for unimodular binary forms (Theorem 1.2).
- FixedObjectUniversalityForDecisionProblems, §5.3(a): one-term universality was stated for unimodular lattices of rank ≥ 3 only, and for non-unimodular ones only with linear combinations (modulo the Manin compiler). Theorem 2.1 gives one-term universality for every integral form of rank ≥ 3, self-contained (no compiler needed).
- The Remark after Theorem 4.3 there ("rank-2 open") is superseded by Theorem A of the rank-two package, which in turn was obtained earlier in the public package ManinAIFrontiers/completion.
