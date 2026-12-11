# Bounded-lag strong shift equivalence: proofs

Status: informal, not independently audited.

Conventions. ℤ₊ = {0, 1, 2, …}. For a p×p matrix C, an *elementary step* C ≈ D means C = RS and D = SR, with R of size p×q, S of size q×p and D of size q×q. ESSE is reflexive (C = C·I = I·C) and symmetric. "Lag ≤ ℓ" means a chain C₀ ≈ C₁ ≈ … ≈ C_ℓ; by reflexivity this is the same as lag exactly ℓ. σ(C) is the sum of the entries and ‖C‖ the largest entry. The graph of C ∈ M_p(ℤ₊) has vertex set [p] and C_ij edges from i to j.

## 1. Cores commute with elementary steps (Theorem 1)

**Lemma 1.1.** Let E(C) be the set of vertices of the graph of C that lie on a bi-infinite path. Repeatedly deleting zero rows and columns (and the corresponding vertices) terminates in the restriction C|_{E(C)}, and C|_{E(C)} is essential. Write ess(C) := C|_{E(C)}. (If E(C) = ∅, ess(C) is the empty 0×0 matrix.)

*Proof.* A deleted vertex has no outgoing or no incoming edge in the current graph. A vertex on a bi-infinite path keeps both kinds of edge along that path, and the path never meets deleted vertices (induction on the deletions), so such a vertex is never deleted. Conversely, in the final graph every vertex has an incoming and an outgoing edge inside the final graph. Following outgoing edges forwards and incoming edges backwards gives a bi-infinite path through any vertex. Deletion does not change the entries between surviving vertices. ∎

**Theorem 1.** Let A = RS and B = SR over ℤ₊, with A p×p and B q×q. Let R′ = R|_{E(A)×E(B)} and S′ = S|_{E(B)×E(A)}. Then R′S′ = ess(A) and S′R′ = ess(B).

*Proof.* Form the bipartite directed graph Γ with vertex set [p] ⊔ [q], R_ik edges from i ∈ [p] to k ∈ [q] and S_kj edges from k to j ∈ [p]. Then A_ij counts the Γ-paths i → k → j and B_kl counts the Γ-paths k → j → l. A bi-infinite Γ-path alternates between the two sides. Taking every second vertex gives a bi-infinite path of the graph of A or of B, and conversely every bi-infinite A-path lifts to a Γ-path by choosing middle vertices. So v ∈ [p] is in E(A) iff v lies on a bi-infinite Γ-path, and similarly for [q] and E(B).

Let i, j ∈ E(A) and k ∈ [q] with R_ik S_kj > 0. Concatenate a backward-infinite Γ-path ending at i, the edges i → k → j, and a forward-infinite Γ-path starting at j. This puts k on a bi-infinite Γ-path, so k ∈ E(B). Hence (R′S′)_ij = Σ_{k ∈ E(B)} R_ik S_kj = Σ_k R_ik S_kj = A_ij. The same argument with the roles exchanged gives (S′R′)_kl = B_kl for k, l ∈ E(B). ∎

**Corollary 1.2.** If A = C₀ ≈ C₁ ≈ … ≈ C_ℓ = B over ℤ₊ with A, B essential, then A = ess(C₀) ≈ ess(C₁) ≈ … ≈ ess(C_ℓ) = B is a chain of the same lag through essential matrices. ∎

This replaces the use of Williams' decomposition theorem (statement (★)) in StrongShiftEquivalenceArithmeticalPosition, §5. The replacement is elementary, and it keeps the lag.

## 2. Size propagation (Theorem 2)

**Theorem 2.** Let C = RS (p×p) and D = SR (q×q) over ℤ₊, with C and D essential. Then:
(i) every column of R and every row of S is nonzero;
(ii) q ≤ σ(C);
(iii) σ(R) ≤ σ(C) and σ(S) ≤ σ(C), hence σ(D) ≤ σ(C)²;
(iv) every entry of R and S is ≤ ‖C‖.

*Proof.* (i) If column k of R is zero, column k of D = SR is zero. If row k of S is zero, row k of D is zero. Both contradict essentiality of D.
(ii) σ(C) = Σ_{i,j,k} R_ik S_kj = Σ_k c_k(R) r_k(S), where c_k(R) is the k-th column sum of R and r_k(S) the k-th row sum of S. By (i) each product is ≥ 1, so σ(C) ≥ q.
(iii) σ(R) = Σ_k c_k(R) ≤ Σ_k c_k(R) r_k(S) = σ(C), using r_k(S) ≥ 1; similarly σ(S) ≤ σ(C). Next, σ(D) = Σ_i c_i(S) r_i(R) ≤ (Σ_i c_i(S))(Σ_i r_i(R)) = σ(S)σ(R) ≤ σ(C)², since all terms are nonnegative.
(iv) For each k pick j with S_kj ≥ 1, by (i). Then R_ik ≤ R_ik S_kj ≤ C_ij. Symmetrically for S. (This is Theorem 2 of StrongShiftEquivalenceArithmeticalPosition.) ∎

## 3. Bounded lag (Theorem 3, Corollary 4)

**Theorem 3.** There is an algorithm that, given essential A, B over ℤ₊ and ℓ ≥ 1, decides whether A, B are SSE over ℤ₊ with lag ≤ ℓ. If they are, there is a chain through essential matrices C_i with size(C_i) ≤ σ(C_{i−1}) and σ(C_i) ≤ σ(C_{i−1})², so σ(C_i) ≤ σ(A)^{2^i} and size(C_i) ≤ σ(A)^{2^{i−1}}, and symmetrically from B.

*Proof.* Let L₀ = {A} and let L_i be the set of essential D with D ≈ C for some C ∈ L_{i−1}. By Theorem 2, every such D has size ≤ σ(C) and σ(D) ≤ σ(C)². So the candidates D form a finite, explicitly listable set. For each candidate, D ≈ C is decided by a finite search over R, S with entries ≤ ‖C‖ (Theorem 2(iv)); the sizes of R, S are fixed by those of C and D. So L_i is finite and computable, and L_{i−1} ⊆ L_i by reflexivity. If A, B are SSE with lag ≤ ℓ, Corollary 1.2 gives an essential chain, and by induction its i-th matrix lies in L_i. So B ∈ L_ℓ. Conversely B ∈ L_ℓ exhibits a chain. ∎

*Lag 1 is in NP:* a certificate is (R, S) with sizes given by A, B and entries ≤ ‖A‖. (This is also the case of Theorem 1.1 of PositivityKillsTheProductReadout for the positive system RS = A, SR = B. We rechecked that theorem: each relevant coordinate occurs in a monomial bounded by a fixed right side.) For lag ≥ 2 the middle equations S_iR_i = R_{i+1}S_{i+1} have unknowns on both sides, so that theorem does not apply directly. Theorems 1 and 2 supply what it lacks.

**Corollary 4.** On pairs of essential matrices over ℤ₊ the following are equivalent:
(i) SSE over ℤ₊ is decidable;
(ii) there is a computable λ(A, B) such that A SSE B implies A, B are SSE with lag ≤ λ(A, B).

*Proof.* (ii) ⇒ (i): apply Theorem 3 with ℓ = λ(A, B). (i) ⇒ (ii): if A, B are not SSE put λ = 1; otherwise enumerate chains (SSE is r.e.) until one appears and output its lag. ∎

For irreducible essential pairs, StrongShiftEquivalenceArithmeticalPosition (Theorems 4, 5) shows (i) ⟺ a computable size bound. Theorem 3 gives the converse translation explicitly: a lag bound ℓ gives the size bound σ(A)^{2^{ℓ−1}}, with no irreducibility needed. Since SE over ℤ₊ is decidable (Kim–Roush), Williams' problem is precisely the question whether the minimal lag is computably bounded on SE classes.

## 4. Over ℤ (Theorem 5)

Matrices act on column vectors. For C ∈ M_m(ℤ) let N(C) = ker C^m ⊆ ℤ^m, the stable kernel. It is saturated: if dx ∈ N(C) with d ≠ 0 then x ∈ N(C). So Q(C) = ℤ^m/N(C) is free, of rank r(C), the number of nonzero eigenvalues of C counted with multiplicity. C induces C̄ on Q(C), and C̄ is nonsingular: C̄x̄ = 0 means Cx ∈ N(C), so C^{m+1}x = 0, so x ∈ N(C).

**(b) Descent lemma.** Let C = RS (m×m) and D = SR (q×q) over ℤ. Then R(N(D)) ⊆ N(C) and S(N(C)) ⊆ N(D), and the induced maps R̄ : Q(D) → Q(C), S̄ : Q(C) → Q(D) satisfy R̄S̄ = C̄ and S̄R̄ = D̄. In particular r(C) = r(D), and in bases of the free quotients C̄ ≈ D̄ over ℤ through r×r matrices.

*Proof.* CR = RSR = RD, so C^kR = RD^k and R maps ker D^k into ker C^k. Likewise SC = DS. The identities RS = C and SR = D pass to the quotients. ∎

Applying (b) to every step of a chain C₀ ≈ … ≈ C_ℓ gives a chain C̄₀ ≈ … ≈ C̄_ℓ of nonsingular r×r integer matrices. If C₀ = A is nonsingular n×n, then N(A) = 0, C̄₀ = A and r = n. Likewise for B. This proves (b) as stated in the README.

**(a) Lattice criterion.** Let A, B ∈ M_n(ℤ) be nonsingular. Then A ≈ B over ℤ iff there is a lattice Λ with Aℤⁿ ⊆ Λ ⊆ ℤⁿ such that the matrix of A|_Λ in some (equivalently, any) basis of Λ is GL_n(ℤ)-conjugate to B. Every such Λ is automatically A-invariant, and the Λ correspond to the subgroups of the finite group ℤⁿ/Aℤⁿ, of order |det A|.

*Proof.* (⇒) A = RS with R, S ∈ M_n(ℤ) (the inner size is n, since rank B = n forces B to be n×n). Since A is nonsingular, so is R. Put Λ = Rℤⁿ. Then Aℤⁿ = RSℤⁿ ⊆ Rℤⁿ = Λ ⊆ ℤⁿ. In the basis given by the columns of R, A|_Λ has matrix R⁻¹AR = R⁻¹(RS)R = SR = B. (⇐) Let the columns of R form a basis of Λ, with R⁻¹AR = gBg⁻¹, g ∈ GL_n(ℤ). Replacing R by Rg gives R⁻¹AR = B. Put S = R⁻¹A. It is integral, because Aℤⁿ ⊆ Λ = Rℤⁿ. Then RS = A and SR = R⁻¹AR = B. Invariance: AΛ ⊆ Aℤⁿ ⊆ Λ. ∎

**(c) Decision procedure.** For nonsingular C ∈ M_n(ℤ) let N₁(C) be the finite list of the matrices R_Λ⁻¹ C R_Λ, one for each lattice Λ between Cℤⁿ and ℤⁿ, where R_Λ is, say, the Hermite basis of Λ. Each is integral and nonsingular. Let N_ℓ(A) be obtained by iterating N₁ ℓ times from A; it is finite, and A ∈ N_ℓ(A) (take Λ = ℤⁿ). By (a) and (b), A and B are SSE over ℤ with lag ≤ ℓ iff B is GL_n(ℤ)-conjugate to some member of N_ℓ(A). Conjugacy in GL_n(ℤ) of matrices in GL_n(ℚ) is decidable (Grunewald 1980; Eick–Hofmann–O'Brien, arXiv 1811.06190, give a new algorithm, as stated in their abstract and §1). If A, B are SE over ℤ they are SSE over ℤ (Williams), so searching ℓ = 1, 2, … terminates, and the minimal lag is computable. ∎

**(d) An explicit lag.** Let A, B ∈ M_n(ℤ) be nonsingular and SE over ℤ. SE over ℤ is equivalent to an isomorphism of the ℤ[t^{±1}]-modules ℤⁿ[A⁻¹] = ⋃_k A^{−k}ℤⁿ ⊆ ℚⁿ (with A acting) and ℤⁿ[B⁻¹] (Boyle–Schmieding, §2, in the direct-limit form). So there is φ ∈ GL_n(ℚ) with φB = Aφ and φ(ℤⁿ[B⁻¹]) = ℤⁿ[A⁻¹]. Put Λ′ = φ(ℤⁿ). Both ℤⁿ and Λ′ are finitely generated A-invariant lattices in ℤⁿ[A⁻¹], so Λ′ ⊆ A^{−b}ℤⁿ and ℤⁿ ⊆ A^{−a}Λ′ for some a, b ≥ 0. Let Λ″ = A^{−b}ℤⁿ, on which A acts by a matrix conjugate to A, and k = a + b. Then A^kΛ″ ⊆ Λ′ ⊆ Λ″. Set Λ_j = Λ′ + A^jΛ″ for 0 ≤ j ≤ k. Then Λ₀ = Λ″, Λ_k = Λ′, each Λ_j is A-invariant, and AΛ_j = AΛ′ + A^{j+1}Λ″ ⊆ Λ_{j+1} ⊆ Λ_j. By (a), applied inside Λ_j with a basis, consecutive matrices A|_{Λ_j} and A|_{Λ_{j+1}} are ESSE. The ends are conjugate to A and B (φ intertwines B on ℤⁿ with A on Λ′). So the lag is ≤ k. ∎

This is the classical argument behind "SE implies SSE over ℤ", written so that it bounds the lag.

## 5. Why no universality appears over ℤ

A lag-1 instance over ℤ is the bilinear system RS = A, SR = B. The intertwining relations AR = RB and SA = BS are consequences, so (R, S) ranges over the lattices Hom_{ℤ[t]}(M_B, M_A) × Hom_{ℤ[t]}(M_A, M_B) of module maps, and the system asks for a pair whose two composites are multiplication by t. Universality in the rank law comes from partially prescribed products, where unprescribed entries carry the arithmetic. Here every entry of both products is prescribed. In the nonsingular case, (a) turns the system into finitely many orbit problems for the arithmetic group GL_n(ℤ), which are decidable. The singular case adds nilpotent data. By (b) the nonsingular part of every chain is already controlled, but the lag needed to absorb the nilpotent parts is not treated here.

## 6. Over ℝ₊ and ℚ₊ (remarks)

Over ℝ₊, SSE with lag and sizes bounded is decidable by Tarski (StrongShiftEquivalenceArithmeticalPosition, Thm 7). Theorem 2(ii) fails over ℝ₊, since entries can be small, so we do not know whether lag alone bounds the intermediate size. Over ℚ₊, even lag 1 with fixed sizes is a positive bilinear system over ℚ_{≥0}. Its decidability is open, in line with the open nonnegative-rational completion cell of PositivityKillsTheProductReadout.
