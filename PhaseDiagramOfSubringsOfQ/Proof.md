# Proofs

Notation: P = primes, R_S = ℤ[S⁻¹], S° = {n : p_n ∈ S}, U_S⁺ = positive units of R_S (the free abelian group on S), K_A as in the companion package DiophantineSetsOverSubringsOfQ (cited as [D]). [D, Thm 1]: X ⊆ ℕ is Diophantine over R_S iff X ≤_e S°, uniformly. [D, Cor 2]: HTP(R_S) ≅ K_{S°}.

## A. Sandwich law

*Upper bound.* Let P be existential via V. Then i ∈ P(R_S) iff ∃ q = (a₁/b, …, a_k/b) with V(i, q) and every prime of b in S. As in [D, Thm 1 (⇒)], P(R_S) = Ψ(S°) for one enumeration operator Ψ independent of S. So P(R_S) ≤_1 K_{S°} ≅ HTP(R_S) [D, Cor 2].

*Lower bound.* p_n ∈ S ⟺ i_{p_n} ∈ P(R_S).

*Seeing units, for the named families.*
- LIN: the equation p·x = 1.
- COMPL_r (partial integer matrix, completion N = UWᵀ with U, W of width r over R): take the (r+1)×(r+1) partial matrix with I_r pinned in the top-left block, last row (p, 0, …, 0, 1) and last column unknown above the corner. Pinning I_r makes the top r rows of U and of W mutually inverse, and normalising them to I_r is allowed. The remaining condition is p·w₁ = 1 with w₁ the unknown entry (1, r+1).
- HTP: the polynomial pX − 1.
- Two-term rank-one systems: contain one-term systems. One-term rank-one systems see units through u₁v₁ = p, u₁v₂ = 1, u₂v₁ = 1: u₁ and v₁ are then units, so p is a unit, and conversely u₁ = v₂ = 1, v₁ = p, u₂ = 1/p.
- Aff⁺ (D4 below): the equation X t X⁻¹ = t^p.

*Top attained.* HTP by definition. COMPL_r for r ≥ 3 by Shitov's uniform reduction (arXiv 1611.01559, Thm 7, rank-three completion over a commutative ring ≡ polynomial systems over it; larger r by adjoining a pinned block, ThreeMechanismsPhaseDiagram Thm 2.1). Two-term rank-one systems by ThreeMechanismsPhaseDiagram Thm 1.1 (J. Robinson's identity (xz+1)(yz+1) = z²(xy+1)+1, valid over every domain). All these reductions are syntactic and independent of S, so they give ≡_m HTP(R_S) ≅ K_{S°} uniformly.

*Bottom attained: LIN.* Let Ax = b with A ∈ ℤ^{m×n}, b ∈ ℤ^m. Smith normal form A = U D V with U, V ∈ GL(ℤ) ⊆ GL(R_S), D = diag(d₁, …, d_ρ, 0, …). With c = U⁻¹b, the system is solvable over R_S iff c_i = 0 for i > ρ and c_i/d_i ∈ R_S for i ≤ ρ. The latter means that every prime dividing the reduced denominator of c_i/d_i lies in S. So "solvable" ⟺ (solvable over ℚ) ∧ F ⊆ S, where the finite set F is computable from the instance. Hence LIN(R_S) ≤_T S° (positively, so ≤_e S° too). With S° ≤_m LIN(R_S) this gives ≡_T and ≡_e. If S is finite or cofinite and given by a list, this is polynomial time: divide the denominators by the listed primes, or take gcds with them.

*Bottom attained: COMPL_1 (one-term rank-one systems u_i v_j = c_ij, c_ij ∈ ℤ).* Over ℚ (ThreeMechanismsPhaseDiagram Thm 4.1): let G⁺ be the bipartite graph of nonzero c_ij. Vertices outside G⁺ are set to 0. Propagation on each component determines all values up to a factor λ ∈ ℚ^×: rows λa_i, columns λ⁻¹b_j. The system is solvable over ℚ iff propagation is consistent and no zero entry joins two vertices of G⁺. Over R_S a component is solvable iff some λ has λa_i ∈ R_S and λ⁻¹b_j ∈ R_S for all i, j. For p ∉ S this says −min_i v_p(a_i) ≤ v_p(λ) ≤ min_j v_p(b_j). For p ∈ S it says nothing, and λ = ∏ p^{e_p} can be chosen prime by prime. So the component is solvable iff every prime in

  F = {p : min_i v_p(a_i) + min_j v_p(b_j) < 0}

lies in S. F is finite: it consists of primes dividing the data. Equivalently g_a g_b ∈ R_S, where g_a, g_b are the generators of the fractional ideals spanned by the a_i, resp. the b_j. These generators are computed by rational gcds, in polynomial time. So COMPL_1(R_S) ≤_T S° positively, ≡_T S°, and is in P over ℤ, over ℚ, and over finite or cofinite S given by a list. ∎

## B. The decidable region

If P(R_S) is decidable then S° ≤_m P(R_S) is computable. There are countably many computable sets, so D_P is countable. Countable sets are null and meagre, and in Cantor space (no isolated points) they have empty interior. If D_P ⊇ Fin, D_P is dense. Its complement contains all noncomputable sets, a comeager co-countable set, and is dense too. Every point of 2^P is then a limit of both, so ∂D_P = 2^P. ∎

*Remark (the right object).* The yes/no phase carries no geometry. The degree map δ_P : S ↦ deg_T P(R_S) does. Theorem A squeezes it between deg_T S and deg_T K_{S°}, with both extremes realised. δ_P is invariant under finite changes of S for HTP and LIN. In general P(R_S) computes S, so the instance set depends on all of S.

## C. Non-monotonicity

1. LIN is decidable at ℤ and at ℚ (Gaussian elimination plus Smith form), and undecidable at R_S for noncomputable S (A). For the chain, fix a computable partition P = ⊔_k B_k into infinite computable sets. Pick noncomputable A_k ⊆ B_k and set S_{2k} = B_0 ∪ … ∪ B_{k−1} (computable) and S_{2k+1} = S_{2k} ∪ A_k (noncomputable, since A_k = S_{2k+1} ∩ B_k). Then S₀ ⊂ S₁ ⊂ S₂ ⊂ …, the union is P, and the phases alternate D, U, D, U, … with limit D at ℚ.
2. [D, Cor 5]: HTP(ℤ) ≅ ∅′. HTP(R_{P∖U}) ≅ U′ ≅ ∅″ for a c.e. U ≡_T ∅′. HTP(ℚ) ≅ ∅′ (S = P is computable and c.e.).
3. Finite S are computable and c.e., so HTP(R_S) ≅ ∅′ [D, Cor 5]. ∎

## D. The four rows of the table

**D1 (LIN, COMPL_1).** Section A.

**D2 (HTP, COMPL_{≥3}).** Section A and [D, Cor 4] (every degree ≥ 0′ occurs).

**D3 (COMPL_2).** At ∅: NP-complete (ManinAIFrontiers/completion). If S is cofinite with Q₀ = P∖S ≠ ∅, then R_S is semilocal with maximal ideals qR_S (q ∈ Q₀) and residue fields 𝔽_q. If 2, 3, 5, 7 ∉ Q₀, all residue fields have ≥ 11 elements. RankTwoCompletionAndTheUnitsOfTheRing, Theorem 2 (semilocal version), then gives COMPL_2(R_S) ≡ POLY(R_S) = HTP(R_S) ≅ ∅′. For S = P the same theorem applies to the field ℚ. D_{COMPL_2} ⊆ computable sets by Theorem B.

**D4 (Aff⁺).** Let G_S = R_S ⋊ U_S⁺ with (a, u)(b, v) = (a + ub, uv) and t = (1, 1).

(a) *G_S ≅ BS(1, p) for S = {p}, G_∅ = ℤ.* Clear: ℤ[1/p] ⋊ ⟨p⟩ = ⟨a, s | s a s⁻¹ = a^p⟩. DP(ℤ) is linear Diophantine algebra, hence decidable. DP(BS(1, p)) with constants is open: the decidability proof in the published version of Kharlampovich–López–Myasnikov has a gap (arXiv 1903.10068 v3 abstract; 2502.09442 §1, "the decidability of the Diophantine problem in such groups is still open").

(b) *DP(G_S) ≡ positive-existential theory of M_S = (R_S, U_S⁺; +, ·_U, U_S⁺ × R_S → R_S).* Write each variable X = (a_X, u_X). Using (a, u)⁻¹ = (−u⁻¹a, u⁻¹), every word evaluates to (Σ_k ±m_k·c_k, m₀), where the m_k are Laurent monomials in the u_X and constants, and the c_k are translation coordinates (variables or constants). So w = 1 becomes "Σ ±m_k c_k = 0 and m₀ = 1". Conversely each such equation is expressed in G_S. A_S = C(t) is the translation subgroup. For S ≠ ∅ and q ∈ S, D_S = C((0, q)) is the dilation subgroup, and (0,u)(y,1)(0,u)⁻¹ = (uy, 1). Moreover M_S ≤_m HTP(R_S): u ∈ U_S⁺ ⟺ ∃v uv = 1 ∧ u is a sum of four squares in R_S (u = n/m with n, m positive S-units, u = nm·(1/m)², nm = Σaᵢ²). So DP(G_S) ≤_m HTP(R_S) for all S, consistent with Theorem A. G_S sees units: X t X⁻¹ = t^p forces u_X = p.

(c) **Lemma.** If S is cofinite, every element of 2R_S is u₁ − u₂ with u₁, u₂ ∈ U_S⁺.
*Proof.* Let Q₀ = P∖S (finite). Write 2x = 2n/m with n ∈ ℤ and m a positive S-unit integer, so every q ∈ Q₀ is prime to m. We need a positive integer u₂, prime to Q₀, with 2n + m u₂ > 0 and prime to Q₀. Then u₁ = (2n + m u₂)/m ∈ U_S⁺, because a positive rational with no Q₀-prime in numerator or denominator is a unit of R_S, and this is where cofiniteness is used. For odd q ∈ Q₀ choose u₂ mod q outside {0, −2n m⁻¹}: possible since q ≥ 3. For q = 2 ∈ Q₀ choose u₂ odd; then 2n + m u₂ is odd, since m is odd. Combine by the Chinese remainder theorem and take u₂ large. ∎

(d) *Undecidability at cofinite S.* Represent x ∈ R_S by the translation t^x = (x, 1). Then t^x t^y = t^{x+y}, the integer constants are powers of t, and for z = xy:

  z = xy  ⟺  ∃ g₁, g₂ ∈ C(δ):  (t^x)² = (g₁ t g₁⁻¹)(g₂ t g₂⁻¹)⁻¹  and  (t^z)² = (g₁ t^y g₁⁻¹)(g₂ t^y g₂⁻¹)⁻¹,

with δ = (0, q), q ∈ S. If g_i = (0, u_i), the right sides are t^{u₁−u₂} and t^{(u₁−u₂)y}. So the conditions say 2x = u₁ − u₂ and 2z = (u₁ − u₂)y = 2xy, and 2 is not a zero divisor. By the Lemma, u₁, u₂ exist for every x. Every polynomial system over R_S thus becomes a system of group equations, giving HTP(R_S) ≤_m DP(G_S). With (b), DP(G_S) ≡_m HTP(R_S) ≅ ∅′. ∎

(e) *Infinite co-infinite S.* The same gadget works with any fixed identity N·x = Σ_{i ≤ k} ±u_i in place of 2x = u₁ − u₂. So DP(G_S) is undecidable whenever some N·R_S consists of signed sums of at most k positive units. Whether this holds for given infinite co-infinite S is open (README, open cell 2).

## E. Triple points and codimension

Over ℤ, bilinear systems (ThreeMechanismsPhaseDiagram notation):
- (r, t) = (1, 1): polynomial time (Section A: rational gcds).
- (2, 1): NP-complete (ManinAIFrontiers/completion; the pinned-identity one-term systems are completion).
- (1, 2): undecidable (ThreeMechanismsPhaseDiagram Thm 1.1).
- (2, 2): undecidable (contains (1, 2) by a zero second coordinate).

The four cells around the vertex (3/2, 3/2) of the grid carry three distinct classes, distinct if P ≠ NP.

Ring × rank at t = 1:
- (ℤ, 1): P.
- (ℤ, 2): NP-complete.
- (ℚ, 1): P (ThreeMechanismsPhaseDiagram Thm 4.1).
- (ℚ, 2): undecidable (Theorem 2 of RankTwoCompletionAndTheUnitsOfTheRing with Bhargava–Burungale).

Codimension. Give X = 2^P × ℕ × ℕ the product topology, with ℕ discrete. Call a point an interface point if every neighbourhood of it meets both the decidable and the undecidable phase. For (r, t) = (1, 1) every S is an interface point (Theorem B, since D ⊇ Fin), so the interface contains the entire Cantor fibre. For r ≥ 3 or t ≥ 2 every point is undecidable (Section A), so these fibres carry no interface. In the discrete directions the phase changes happen between adjacent integers. ∎
