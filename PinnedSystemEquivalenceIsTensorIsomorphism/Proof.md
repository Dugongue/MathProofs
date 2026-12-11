# Pinned system equivalence is tensor isomorphism: proofs

Status: informal, not independently audited.

## 0. Problems

Fix a field K. All matrices are over K.

**Pinned bilinear systems.** An instance is a tuple **A** = (A_1, …, A_s) of r × r′ matrices and a matrix C ∈ K^{s×p}. It encodes the bilinear system Σ_{i,j} (A_q)_{ij} B(u_i, v_j) = c_q (q ≤ s) for any bilinear map B into K^p; c_q is row q of C. Two instances with the same (r, r′, s, p) are *equivalent* if there are P ∈ GL_r, Q ∈ GL_{r′}, R ∈ GL_s with

  A′_q = Σ_{q′} R_{qq′} P A_{q′} Qᵀ  (all q),  C′ = R C.

PinBil_K is the problem of deciding equivalence, **with p part of the input**. (The companion package BilinearSystemInstanceEquivalence proved PinBil_K ≡ 3-TI for each fixed p and left input p open, Remark 1.4 there.)

**Pinned symmetric systems.** Same data with r = r′ and every A_q symmetric; the action is A′_q = Σ R_{qq′} P A_{q′} Pᵀ, C′ = RC. For char K ≠ 2 this is linear equivalence of quadratic systems Σ_{i,j} (A_q)_{ij} x_i x_j = c_q (p = 1), or with a fixed symmetric vector-valued B, under x ↦ Px and invertible recombination of the equations. Problem PinSym_K.

**Pinned alternating systems.** Same with every A_q alternating (zero diagonal, A_qᵀ = −A_q). Two variants: *exact* (as above) and *projective*: equivalent up to a common scalar on the pins, i.e. ∃ P, R, ν ∈ K^× with A′_q = Σ R_{qq′} P A_{q′} Pᵀ and C′ = ν R C. Problems PinAlt_K and PPinAlt_K.

3-TI over K is equivalence of matrix tuples under (P, Q, R) as in PinBil with C absent; MSI, SymMSI, AltMSI are matrix-space isometry, symmetric and alternating (spaces given by bases, action Z ↦ P Z Pᵀ on the space).

## 1. Normalisation (recheck of the companion package)

The steps below are those of BilinearSystemInstanceEquivalence §1.1, rechecked; they are written for the bilinear action, and hold verbatim for the congruence action with Q = P and row spaces equal to column spaces.

**Step 0.** RC = C′ for some invertible R iff C and C′ have the same row space in K^p (equivalently ker C = ker C′). If not, output a fixed no-instance. Otherwise row-reduce both so that C = C′ = [[C_0], [0]] with C_0 ∈ K^{d×p} of full row rank d. Then RC = C iff R = [[I_d, X], [0, R_1]] with R_1 ∈ GL_{s−d}: indeed R[[C_0],[0]] = [[R_{11}C_0],[R_{21}C_0]] and C_0 has a right inverse. Call M_l = A_l (l ≤ d) the *pins* and F_k = A_{d+k} the *free slices*. Equivalence becomes: ∃ P, Q with (i) (F_k) and (F′_k) are 3-TI-equivalent via (P, Q, R_1), and (ii) P M_l Qᵀ ≡ M′_l modulo 𝓕′ = span(F′_k) for all l. (For the projective alternating variant, C′ = νRC gives R = [[ν^{-1}I, X],[0,R_1]], i.e. (ii) becomes P M_l Pᵀ ≡ ν M′_l.)

**Step 1.** Gaussian elimination via R_1 makes the free slices a basis followed by zeros; reject if the numbers of zero slices differ; drop them. Now (i) reads P𝓕Qᵀ = 𝓕′.

**Step 2.** Rel = {α ∈ K^d : Σ α_l M_l ∈ 𝓕} must equal Rel′ (under (i) and (ii), Σ α_l M′_l ≡ P(Σ α_l M_l)Qᵀ, which lies in 𝓕′ iff Σα_l M_l ∈ 𝓕). Reject if not. Keep an index set I such that (M_l)_{l∈I} is a basis modulo 𝓕; then (M′_l)_{l∈I} is a basis modulo 𝓕′, and (ii) for l ∈ I implies (ii) for all l. Put d′ = |I| ≤ min(d, p). In the projective variant (ii) carries the factor ν, and the same argument applies because the relations are linear.

**Step 3.** Let U_0 be the sum of the column spaces of all slices (before Step 2) and V_0 the sum of their row spaces. Every equivalence has P U_0 = U′_0, Q V_0 = V′_0. Reject on a dimension mismatch, else restrict to U_0 × V_0. Afterwards K^r = Σ_k CS(F_k) + Σ_{l∈I} CS(M_l), and similarly for rows. Let n = max(r, r′).

If d′ = 0, output the free tuples (a 3-TI, SymMSI or AltMSI instance) and stop.

## 2. The polynomial separating gadget

Let J = 2d′ + 1 and index the slots j by (l, a), (l, b) for l ∈ I and one slot ∗, in a fixed order 1, …, J.

**Sizes.** For PinBil take m = (n + 1)J + 1 and m_j = m + (n + 1)(j − 1). For PinSym take m = 2(n + 1)J + 1 (odd) and m_j = m + 2(n + 1)(j − 1) (all odd). For PPinAlt take the PinBil sizes and use blocks of size 2m_j.

**Gadget blocks.** X = ⊕_j X_j, Y = ⊕_j Y_j. For PinBil, dim X_j = dim Y_j = m_j and G_j is the identity on X_j × Y_j, zero elsewhere. For PinSym, Y = X and G_j = I on X_j × X_j. For PPinAlt, dim X_j = 2m_j, Y = X and G_j = J_{m_j} = [[0, I],[−I, 0]] on X_j × X_j.

**Output.** On (K^r ⊕ X) × (K^{r′} ⊕ Y): F̂_k = F_k ⊕ 0; N_{(l,a)} = M_l ⊕ G_{(l,a)}, N_{(l,b)} = M_l ⊕ G_{(l,b)}; N_∗ = (Σ_{l∈I} M_l) ⊕ G_∗. The output is the space 𝒯 = span(F̂_k, N_j) (a 3-TI instance, resp. a symmetric or alternating matrix space). Its dimension parameters are r + Σ_j m_j (times 2 in the alternating case) = O(n J²), polynomial in the input even when p, hence J ≤ 2p + 1, is part of the input. (Since d′ ≤ s, J is also at most 2s + 1.)

**Lemma 2.1 (rank separation).** Let Z = F̂ + Σ_j b_j N_j with F̂ ∈ span(F̂_k) and S = {j : b_j ≠ 0}. Then
(a) S = ∅ ⟹ rank Z ≤ n;
(b) S = {j} ⟹ rank Z ∈ [w_j, w_j + n], where w_j = m_j (bilinear, symmetric) or 2m_j (alternating);
(c) |S| ≥ 2 ⟹ rank Z ≥ w_1 + w_2 > w_J + n.
The intervals in (b) are pairwise disjoint and lie above n.

*Proof.* Z is block diagonal: an r × r′ block of rank ≤ n and the block ⊕_{j∈S} b_j G_j of rank Σ_{j∈S} w_j. For (c), w_1 + w_2 ≥ 2w_1, and w_J + n < 2w_1 is the inequality (n+1)(J−1) + n < m (bilinear), 2(n+1)(J−1) + n < m (symmetric), and twice the bilinear one (alternating); all hold by the choice of m. Disjointness: consecutive w_j differ by at least n + 1. ∎

**Corollary 2.2.** If φ is a rank-preserving linear isomorphism 𝒯 → 𝒯′ (both built from the same sizes), then φ(span F̂) = span F̂′ and φ(N_j) = λ_j N′_j + F̂′_j with λ_j ≠ 0 and F̂′_j ∈ span F̂′, for every j.

*Proof.* span F̂ is the set of elements of rank ≤ n by Lemma 2.1, so it is preserved. N_j has rank in the j-th interval, so φ(N_j) does, so φ(N_j) has support exactly {j}. ∎

This corollary is the only property of the exponential gadget of the companion package used in its Proposition 1.3; it was obtained there from distinct subset sums, which forces exponential sizes. Equal-order sizes in a window [m, 2m) give the same conclusion because only supports of size ≤ 1 need to be read off.

## 3. Theorem 1 (PinBil ≡ 3-TI, p in the input)

**Theorem 1.** For every field K, PinBil_K and 3-TI over K are polynomial-time many-one equivalent, uniformly in K, with p part of the input.

*Proof.* 3-TI ≤ PinBil: take C = 0. PinBil ≤ 3-TI: after §1, the normalised instances are equivalent iff 𝒯 and 𝒯′ are equivalent as matrix spaces under (P̂, Q̂) (and, since both tuples are linearly independent of the same length, iff they are 3-TI-equivalent as tuples).

(⟹) Given P, Q with P𝓕Qᵀ = 𝓕′ and P M_l Qᵀ = M′_l + Φ_l, Φ_l ∈ 𝓕′, take P̂ = P ⊕ I_X, Q̂ = Q ⊕ I_Y. Then P̂ F̂_k Q̂ᵀ ∈ span F̂′, P̂ N_{(l,·)} Q̂ᵀ = N′_{(l,·)} + (Φ_l ⊕ 0), P̂ N_∗ Q̂ᵀ = N′_∗ + (ΣΦ_l ⊕ 0).

(⟸) Let φ(Z) = P̂ Z Q̂ᵀ map 𝒯 onto 𝒯′. By Corollary 2.2, φ(N_j) = λ_j N′_j + (Φ_j ⊕ 0) with Φ_j ∈ 𝓕′, and φ(span F̂) = span F̂′.

(b) CS(φ(Z)) = P̂ CS(Z). CS(N_{(l,a)}) = CS(M_l) ⊕ X_{(l,a)} is mapped into K^r ⊕ X_{(l,a)}, and likewise for b; intersecting, P̂ CS(M_l) ⊆ K^r. Also P̂ CS(F_k) ⊆ K^r. By Step 3, P̂(K^r) ⊆ K^r. Since X_j ⊆ CS(N_j), P̂ X_j ⊆ K^r ⊕ X_j. Row spaces give the same for Q̂. So P̂ = [[P_UU, P_UX],[0, P_XX]] with P_XX = ⊕_j P_jj block diagonal, all diagonal blocks invertible; similarly Q̂.

(c) In P̂ (M ⊕ G_j) Q̂ᵀ the (K^r, Y) block is P_UX G_j Q_YYᵀ and the (X, K^{r′}) block is P_XX G_j Q_VYᵀ; both vanish in λ_j N′_j + (Φ_j ⊕ 0). Hence P_UX|_{X_j} = 0 and Q_VY|_{Y_j} = 0 for all j, so P_UX = 0, Q_VY = 0, and P_UU M_l Q_VVᵀ ≡ λ_{(l,a)} M′_l (mod 𝓕′), P_UU 𝓕 Q_VVᵀ = 𝓕′.

(d) From N_∗: P_UU(Σ M_l)Q_VVᵀ ≡ λ_∗ Σ M′_l. Subtracting the sum of the relations in (c): Σ_l (λ_{(l,a)} − λ_∗) M′_l ∈ 𝓕′, so all λ_{(l,a)} = λ_∗ = λ by Step 2.

(e) P = P_UU, Q = λ^{-1} Q_VV solve (i) and (ii); R_1 and X are recovered by linear algebra. ∎

Over Z the gadget part also works (the (X, Y) blocks force P_jj Q_jjᵀ = λ I with integral invertible matrices, so λ^{m_j} = ±1, λ = ±1); Step 0 does not, exactly as noted in the companion package.

## 4. Theorem 2 (PinSym ≡ 3-TI)

**Theorem 2.** For every field K, PinSym_K, SymMSI_K and 3-TI over K are polynomial-time equivalent. For char K ≠ 2: deciding whether two systems of quadratic equations Σ_{i,j} (A_q)_{ij} x_i x_j = c_q (q ≤ s), with constants c_q ∈ K^p (p in the input), are related by a linear change of variables and an invertible recombination of the equations, is 3-TI-complete.

*Proof.* 3-TI ≤ SymMSI is Grochow–Qiao, Corollary 7.4 (arXiv 1907.00309, stated for every field). SymMSI is the homogeneous case C = 0 of PinSym (with linearly independent slices, tuple equivalence under (P, R) is space isometry). SymMSI ≤ 3-TI is the converse membership stated after Corollary 8.5 of the same paper ("Symmetric Matrix Space Isometry (which is also 3TI-complete by Corollary 7.4)"). It remains to show PinSym ≤ SymMSI.

Apply §1 (with Q = P) and the symmetric gadget of §2, giving symmetric spaces 𝒯, 𝒯′. Claim: the normalised instances are equivalent iff 𝒯, 𝒯′ are isometric (∃ P̂ with P̂ 𝒯 P̂ᵀ = 𝒯′).

(⟹) P̂ = P ⊕ I_X as before.

(⟸) Let φ(Z) = P̂ Z P̂ᵀ. Corollary 2.2 and part (b) of the previous proof (column spaces; row spaces coincide) give P̂ = [[P_UU, P_UX],[0, P_XX]] with P_XX = ⊕ P_jj. For N = M ⊕ G_j,

  P̂ N P̂ᵀ = [[P_UU M P_UUᵀ + P_UX G_j P_UXᵀ, P_UX G_j P_XXᵀ],[P_XX G_j P_UXᵀ, P_XX G_j P_XXᵀ]].

The off-diagonal blocks vanish in λ_j N′_j + (Φ_j ⊕ 0), so P_UX|_{X_j} = 0 for all j, P_UX = 0, and P_jj P_jjᵀ = λ_j I_{m_j}. Taking determinants, λ_j^{m_j} = det(P_jj)², and m_j is odd, so λ_j = (λ_j^{(m_j+1)/2} / det P_jj)² is a square. Step (d) as before gives a common λ = μ², μ ∈ K^×. Then P = μ^{-1} P_UU satisfies P 𝓕 Pᵀ = 𝓕′ and P M_l Pᵀ ≡ M′_l (mod 𝓕′). ∎

*Remark.* Odd sizes matter. With an even-size block, P_jj P_jjᵀ = λ I_{m_j} is solvable for some non-square λ (over F_q whenever m_j is even), and the reduction would only decide equivalence up to a square class.

## 5. Theorem 3 (alternating: projective pinning)

**Theorem 3.** For every field K, PPinAlt_K, AltMSI_K and 3-TI over K are polynomial-time equivalent. For K = F_q, q odd, the exact problem PinAlt_K reduces to deciding, for the two instances, whether they are projectively equivalent with a scalar ν in a prescribed square class; the many-one reduction of the exact problem to 3-TI is OPEN.

*Proof.* 3-TI ≤ AltMSI is Grochow–Qiao Proposition 7.3 (every field); AltMSI is the case C = 0 of PPinAlt; AltMSI ∈ TI as in the same paper. PPinAlt ≤ AltMSI: §1 (projective form of (ii)) and the alternating gadget. (⟸) As in Theorem 2, P_UX = 0 and P_jj J P_jjᵀ = λ_j J; (d) gives a common λ, so P_UU M_l P_UUᵀ ≡ λ M′_l mod 𝓕′ and P_UU 𝓕 P_UUᵀ = 𝓕′ — a projective equivalence with ν = λ. (⟹) Given P with P M_l Pᵀ ≡ ν M′_l, take P̂ = P ⊕ D with D = ⊕_j diag(I_{m_j}, ν I_{m_j}), so D G_j Dᵀ = ν G_j; then P̂ N_j P̂ᵀ ≡ ν N′_j. The rescaling (P, ν) ↦ (μP, μ²ν) shows only the square class of ν is invariant, which is the second sentence. ∎

Via Baer's correspondence (Grochow–Qiao Lemma 7.5 for the matrix-group model, p odd), PPinAlt over F_p is isomorphism of p-groups of class 2 and exponent p with a tuple of marked elements of the commutator target, up to a common power map on the marks.

## 6. Consequences

1. For K = Q, Theorems 1 and 2 make linear equivalence of pinned bilinear systems, and of quadratic Diophantine systems with constants, decidable iff 3-TI over Q is decidable, with polynomial-time reductions both ways. Together with the undecidability of solvability of such systems over Q (Manin 7.2 back end over Z, Bhargava–Burungale for Q), equivalence is the decidable-or-TI-hard face, solvability the undecidable face of the same syntax.
2. Over F_q all three problems are in NP ∩ coAM (as 3-TI is).
3. The output of Theorem 1 has dimensions O(n · J²) = O(n · p²); the companion package's had dimension n · 2^{O(p)}.

## 7. Self-check

- Lemma 2.1(c) needs only w_1 + w_2 > w_J + n, not distinct subset sums.
- (b) uses X_{(l,a)} ∩ X_{(l,b)} = 0 and CS(P̂ Z Q̂ᵀ) = P̂ CS(Z).
- Theorem 2: the parity argument needs m_j odd; with Q = P the (K^r, X) and (X, K^r) blocks are transposes, one argument suffices.
- Theorem 3: J_{m} blocks have rank 2m; sizes 2m_j keep Lemma 2.1 valid with spacing 2(n+1) > n.
- Weakest point: the cited membership SymMSI, AltMSI ∈ TI and hardness Cor. 7.4 / Prop. 7.3 are taken from Grochow–Qiao as stated (opened), not re-proved.
