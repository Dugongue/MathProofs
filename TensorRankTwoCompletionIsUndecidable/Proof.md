# Tensor completion of rank two is undecidable over the integers: proofs

Status: informal, not independently audited.

Notation. For index sets I, J, K, each i ∈ I carries a pair α_i = (a_i, a′_i) ∈ R², and similarly β_j = (b_j, b′_j) and γ_k = (c_k, c′_k). Write

  ⟨i, j, k⟩ = a_i b_j c_k + a′_i b′_j c′_k.

A rank-≤ 2 R-completion of a partial tensor T is a choice of all pairs with ⟨i, j, k⟩ = T_ijk at every specified position. R is an integral domain with fraction field F.

## 1. The anchor

**Lemma 1.1.** Let D = e_1⊗e_1⊗e_1 + e_2⊗e_2⊗e_2 ∈ F^{2×2×2}, and suppose D = Σ_{r=1}^{2} x_r⊗y_r⊗z_r with x_r, y_r, z_r ∈ F². Then, after renumbering the two terms, x_r, y_r, z_r ∈ F^× e_r for r = 1, 2.

*Proof.* Take slices in the third mode: D_1 = E_11 and D_2 = E_22 (2×2 matrices). With X = [x_1 x_2], Y = [y_1 y_2] and Γ_k = diag(z_1(k), z_2(k)), the decomposition says D_k = X Γ_k Yᵀ. Then I = D_1 + D_2 = X(Γ_1 + Γ_2)Yᵀ, so X, Y and Γ_1 + Γ_2 are invertible. Since rank D_k = 1, each Γ_k has exactly one nonzero diagonal entry. As Γ_1 + Γ_2 is invertible, these entries sit in different places. Renumber so that z_2(1) = 0 ≠ z_1(1) and z_1(2) = 0 ≠ z_2(2). Then z_r ∈ F^× e_r. Now E_11 = D_1 = z_1(1) x_1 y_1ᵀ gives x_1, y_1 ∈ F^× e_1, and E_22 = z_2(2) x_2 y_2ᵀ gives x_2, y_2 ∈ F^× e_2. ∎

**Construction.** Reserve anchor indices i_1, i_2 ∈ I, j_1, j_2 ∈ J and k_1, k_2 ∈ K, and specify T on {i_1, i_2} × {j_1, j_2} × {k_1, k_2} to be D.

**Lemma 1.2 (normalisation).** In every R-completion of rank ≤ 2, after swapping the two terms and rescaling each term by units of R with product 1, we have α_{i_r} = β_{j_r} = γ_{k_r} = e_r for r = 1, 2. The rescaling keeps the completion integral.

*Proof.* Restricting to the anchor indices gives a decomposition of D, and Lemma 1.1 applies. In term r we get (λ_r e_r, μ_r e_r, ν_r e_r) with λ_r μ_r ν_r = 1. Since λ_r, μ_r, ν_r ∈ R, they are units, and replacing the term's factor vectors by their multiples by λ_r^{−1}, μ_r^{−1}, ν_r^{−1} keeps every coordinate in R. ∎

**Remark 1.3 (rational rank over ℤ).** Suppose instead that T is completed by integers to a tensor of rank ≤ 2 over ℚ. Normalise over ℚ by Lemma 1.1. Then a_i = ⟨i, j_1, k_1⟩ = T_{i j_1 k_1} is a completed entry, hence an integer, and the same holds for every coordinate (by the pins below). So the normalised decomposition is integral, and the two notions of completion coincide on anchored instances.

**Pins.** After normalisation,

  ⟨i, j_1, k_1⟩ = a_i, ⟨i, j_2, k_2⟩ = a′_i, ⟨i_1, j, k_1⟩ = b_j, ⟨i_2, j, k_2⟩ = b′_j, ⟨i_1, j_1, k⟩ = c_k, ⟨i_2, j_2, k⟩ = c′_k.

So one specified entry fixes any single coordinate of any non-anchor index. These positions contain two anchor indices, and each belongs to exactly one (index, coordinate).

**Fixed indices.** Pin i_+ ∈ I to (1, 1), j_− ∈ J to (1, −1), and k_− ∈ K to (1, −1).

## 2. Encoding the atoms

Let Σ be a finite system over R in variables x, y, … with atoms of three kinds:

  (A) x = m (m ∈ ℤ),  (B) x − y = m (m ∈ ℤ, x ≠ y),  (C) x·y = z.

For each variable x create three indices:
- the *home* H_x ∈ I, with a′ pinned to 1, so α_{H_x} = (x, 1). Its coordinate a_{H_x} is the value of x;
- the *J-mirror* M_x ∈ J, with b pinned to 1, so β = (1, x_M);
- the *K-mirror* N_x ∈ K, with c pinned to 1, so γ = (1, x_N).

Tie the mirrors to the home with

  ⟨H_x, M_x, k_−⟩ = x·1·1 + 1·x_M·(−1) = x − x_M := 0,
  ⟨H_x, j_−, N_x⟩ = x·1·1 + 1·(−1)·x_N = x − x_N := 0.

Atoms:
- (A) x = m: specify ⟨H_x, j_1, k_1⟩ = m.
- (B) x − y = m: specify ⟨H_x, M_y, k_−⟩ = x − y_M = x − y := m.
- (C) xy = z: create fresh P ∈ I with a′_P pinned to 1, so α_P = (x_P, 1), and fresh Q ∈ J with b′_Q pinned to −1, so β_Q = (y_Q, −1). Specify
  - ⟨P, M_x, k_−⟩ = x_P − x := 0 (tie),
  - ⟨i_+, Q, N_y⟩ = 1·y_Q·1 + 1·(−1)·y_N = y_Q − y := 0 (tie),
  - ⟨P, Q, N_z⟩ = x_P y_Q·1 + 1·(−1)·z_N = xy − z := 0 (product).

**Distinct positions.** Pins contain two anchor indices. Ties and atoms contain at most one fixed index and at least one fresh or mirror index. Each tie and product position contains an index (H_x, P or Q) that belongs to that requirement alone, apart from the (B) positions ⟨H_x, M_y, k_−⟩, which are distinct for distinct ordered pairs (x, y). Merge duplicate atoms. If two atoms of type (A) or (B) give the same position different values, output a fixed unsolvable instance. So no position receives two requirements. All other positions are blanks.

**Lemma 2.1.** The partial tensor T_Σ has a rank-≤ 2 R-completion iff Σ has a solution in R.

*Proof.* (⇐) Given a solution, give every index the pair displayed above, with x_M = x_N = x_P = x, y_Q = y and z_N = z. Give the anchors and fixed indices their pinned pairs. Then the full tensor Σ_i α⊗β⊗γ (two terms) takes every specified value, by the displayed computations. (⇒) By Lemma 1.2, normalise. Then the pins hold, the ties give x_M = x_N = x_P = x and y_Q = y, and the atom entries give (A), (B), (C) for the values x := a_{H_x}. ∎

**Lemma 2.2 (addition from multiplication and successor; J. Robinson).** In an integral domain, x + y = z holds iff

  ρ(x, y, z) ∧ ρ(x′, y, z′) ∧ x′ − x = 1 ∧ z′ − z = 1,

where ρ(x, y, z) is the conjunction of atoms

  p = xz, q = yz, p_1 − p = 1, q_1 − q = 1, r = p_1 q_1, s = xy, s_1 − s = 1, t = zz, u = t s_1, u_1 − u = 1, r − u_1 = 0.

*Proof.* The atoms of ρ say (xz + 1)(yz + 1) = z²(xy + 1) + 1. Expanding, this is xz + yz = z², that is, z(x + y − z) = 0. The second copy says (z + 1)(x + 1 + y − z − 1) = (z + 1)(x + y − z) = 0. In a domain, if x + y − z ≠ 0 then z = 0 and z + 1 = 0, so 1 = 0, which is impossible. Conversely, if x + y = z, all auxiliary variables have their defining values. ∎

**Proof of Theorem 1.** TCOMPL_2(R) ≤ POLY(R): the specified entries are polynomial equations in the coordinates. POLY(R) ≤ TCOMPL_2(R): compile the system into gates x = m, x + y = z, x·y = z with fresh variables, so integer coefficients become constants or repeated additions. Replace each addition by Lemma 2.2. Apply Lemma 2.1. Every step is polynomial. Integer constants can be produced from 1 by doubling and adding, so the specified entries may be taken in {−1, 0, 1}. The anchor D has rank 2, so completions have rank exactly 2. ∎

**Proof of Corollary 2.** POLY(ℤ) is undecidable and c.e.-complete (MRDP). TCOMPL_2(ℤ) is c.e. Remark 1.3 covers rational rank. ∎

**Proof of Corollary 3.** Fix a polynomial G(n, x_1, …, x_k) ∈ ℤ[n, x] such that {n ∈ ℕ : ∃x ∈ ℤ^k, G(n, x) = 0} is c.e.-complete (MRDP). Encode the system G(n, x) = 0 with n treated as a variable, and add the atom n = (parameter), that is, the single entry ⟨H_n, j_1, k_1⟩ = n. Every other entry is independent of n. ∎

**Proof of Corollary 4.** ℚ: Bhargava–Burungale. Infinite f.g. domains: Koymans–Pagano (H10 undecidable for every infinite finitely generated commutative ring). ℝ: POLY(ℝ) with integer coefficients is ∃ℝ-complete. Finite fields: POLY(F_q) is NP-complete, and TCOMPL_2(F_q) is in NP via the factor certificate. ∎

**Remark 2.3 (why matrices resist).** In a matrix entry u·w = u_1w_1 + u_2w_2 there are two sides. The analogue of the tie ⟨H_x, M_x, k_−⟩ requires a third factor fixed to (1, −1), so that a variable in the first term can be compared linearly with a variable in the second term. Two sides allow only u_1w_1 + u_2w_2 = m. Comparing a row coordinate with a column coordinate linearly needs a pinned 1 on both sides, which leaves an equation between one coordinate and a constant. Over a field this is circumvented by inverses (the scalar gadget xu = 1). Over ℤ it cannot be, and the problem is NP (ManinAIFrontiers/completion).

**Remark 2.4 (higher order).** For d ≥ 4, give each new mode two anchor indices and specify the diagonal anchor e_1^{⊗d} + e_2^{⊗d} on the anchor indices of all modes. The anchor lemma still holds. Flatten modes 3, …, d into one mode of size 2^{d−2}. The only nonzero slices are E_11 at (1, …, 1) and E_22 at (2, …, 2), so the proof of Lemma 1.1 runs unchanged: every other slice forces the corresponding Γ_k to vanish. Each flattened third factor is then a multiple of e_r^{⊗(d−2)}. A Kronecker product of vectors is a nonzero multiple of e_r^{⊗(d−2)} only if every factor is a multiple of e_r. Pins work as before, by placing the anchor indices in all other modes. Pin one further index ℓ* in each new mode to (1, 1), and place every entry of the 3-tensor construction at ℓ* in each new mode. The entries become a_i b_j c_k·1⋯1 + a′_i b′_j c′_k·1⋯1.

## 3. Rank one (Theorem 5)

A rank-≤ 1 completion is a_i b_j c_k = T_ijk at the specified positions.
1. Guess which coordinates are 0, and check: every specified 0 has a zero factor, and every specified nonzero entry has none. Nonzero coordinates that occur in no specified nonzero entry are set to 1.
2. Signs: sgn a_i + sgn b_j + sgn c_k ≡ sgn T_ijk (mod 2) on the nonzero entries. This is a linear system over F_2.
3. Absolute values over ℤ: factor the nonzero entries. For each prime ℓ dividing one of them, solve the integer linear program v_ℓ(a_i) + v_ℓ(b_j) + v_ℓ(c_k) = v_ℓ(T_ijk) over the nonzero entries, with nonnegative integer unknowns. At primes dividing no entry, every valuation is 0. Over ℚ, drop nonnegativity. The program is then a linear Diophantine system, solvable by Hermite normal form.

Feasibility of integer linear programs is decidable. A completion exists iff the checks of steps 1–3 succeed for some guess. ∎
