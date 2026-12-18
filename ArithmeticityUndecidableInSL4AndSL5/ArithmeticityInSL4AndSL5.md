# Arithmeticity is undecidable for Zariski-dense subgroups of SL₄(ℤ) and SL₅(ℤ)

## Headline

Xuyang Peng (Hexagon 2612.02544, *Undecidability of arithmeticity for Zariski-dense subgroups of SL₆(ℤ)*) answers Detinko's question (BIRS Question 5.2, ICERM Problem 5.3) negatively in SL_d(ℤ) for every d ≥ 6 (his Theorems 1.1, 1.2 and Corollary 6.1), and leaves d = 3, 4, 5 open. We close d = 4 and d = 5. No algorithm decides whether a tuple promised to generate a Zariski-dense subgroup of SL₄(ℤ) or SL₅(ℤ) generates a subgroup of finite index, and each of these groups has a fixed finitely generated thin subgroup with undecidable membership. Peng's construction has to represent the direct product of two free groups, and needs dimension 6 because his two symmetric squares are added together. We replace them with a single tensor product. A sign property of his free group, that every reduced word starting with x_j sends e₁ to a vector of slope ≈ j, makes the cross term a₁c₂ + c₁a₂ cancellation-free. Dimension 4 is the least in which SL_d(ℤ) contains F₂ × F₂ at all, so this is the end of the line for the Mihailova method. Detinko's question now stays open only for SL₃(ℤ), where that method cannot apply (Remark 5).

## Results

| # | Statement | Source question | Status |
|---|---|---|---|
| 1 | Four-dimensional control lemma: for the tensor representation ρ(g₁,g₂) = g₁ ⊗ g₂ of F × F, one has \|ℓ(ρ(g)v)\| ≥ ‖ρ(g)‖/K for all g ≠ 1 | replaces Peng's (3.1), Lemma 3.1 (2612.02544) | PROVED |
| 2 | Peng's Theorems 1.1 and 1.2 hold in SL₄(ℤ) (with F₃ in place of F₅, two varying entries) and in SL₅(ℤ) (with F₄, three varying entries) | Peng 2612.02544, Cor. 6.1 covers only d ≥ 6; Detinko's question | PROVED |
| 3 | Peng's Corollary 1.3, Corollary 5.1 and Corollary 5.2 hold in SL₄(ℤ) and SL₅(ℤ). These are a fixed thin subgroup with undecidable membership, a fixed transvection target, and the absence of thinness certificates. Combined with Peng, the statements hold for every d ≥ 4 | ICERM Problem 5.5 | PROVED |
| 4 | Dimension 4 is optimal for any reduction through a copy of F₂ × F₂ (or F₂ × ℤ) inside SL_d(ℤ). Such copies do not exist in SL₃(ℤ) | context for d = 3 | PROVED (cited) |

Throughout, B = F × F with F free, H ≤ B is Peng's Mihailova subgroup, and b = b(w) ∈ B is his input element (Hexagon 2612.02544, §2). Vectors carry the sup norm. Matrices carry the induced operator norm, which is the maximal absolute row sum. A row vector (linear functional) carries the sum of the absolute values of its coefficients, so that |λ(x)| ≤ ‖λ‖‖x‖.

---

### Peng's input (used verbatim)

**Lemma 2.1 of 2612.02544 (input).** Fix a finite presentation Q = ⟨X | R⟩ with unsolvable word problem. Let D = ⟨a, t | ta²t⁻¹ = a³⟩, z = [tat⁻¹, a], P = Q * D. Let F be free on letters x₁, …, x_r. Here x₁ and x₂ are two extra letters, and x₃, …, x_r enumerate X ⊔ {a, t}. Let π: F → P kill x₁, x₂ and send the other letters to the corresponding generators, N = ker π, and H = {(f, g) ∈ F × F : π(f) = π(g)}. Then H is finitely generated. Its generators are the diagonal pairs (x_j, x_j) and the pairs (s, 1) for s ∈ R ∪ {x₁, x₂, ta²t⁻¹a⁻³}. H ⊇ N × N. For a word w on X^{±1}, put b(w) = ([w, z], 1). If w = 1 in Q then b ∈ H. If w ≠ 1 in Q then b^m ∉ H for every m ≠ 0. In both cases ψ(b) ∈ ψ(H) for every homomorphism ψ from B to a finite group.

We only renamed Peng's x₀, x₁ to x₁, x₂, because our representation needs positive indices.

---

### 1. The four-dimensional control lemma

For 1 ≤ j ≤ r put u_j = (j, 1)ᵀ, f_j = (1, −j) and A_j = I + 8 u_j f_j ∈ SL₂(ℤ). Since f_j u_j = 0, A_j^m = I + 8m u_j f_j. Map F → SL₂(ℤ) by x_j ↦ A_j. All A_j are ≡ I (mod 8). Put E = (r+1)² + 1.

**Lemma 1.1 (Peng's Lemma 3.1 with positive indices, plus a sign).** Let g ∈ F be nontrivial, with reduced form g = x_{j_s}^{m_s} ⋯ x_{j_1}^{m_1}, where the m_i are nonzero and consecutive indices are distinct. Write its image as (a b; c d). Then c ≠ 0 and

  |a/c − j_s| < 1/4, so in particular a/c > 3/4,

and |a|, |d| ≤ (r+1)|c| and |b| ≤ E|c|.

*Proof.* Apply the syllables to e = (1,0)ᵀ from right to left. Claim: before the syllable A_j^m acts, the current vector (x, y)ᵀ has either y = 0 and x ≠ 0, or x/y within 1/4 of some integer k ≠ j. Then s := x − jy ≠ 0. In the first case this is clear. In the second, |x/y − j| ≥ 3/4, so |y/s| ≤ 4/3. The new vector is (x', y') = (x + 8mjs, y + 8ms). Here y' = y + 8ms ≠ 0, because either y = 0 or |y + 8ms| ≥ |s|(8 − 4/3) > 0. Moreover x' − jy' = s, so

  |x'/y' − j| = 1/|y/s + 8m| ≤ 1/(8 − 4/3) < 1/4.

So the claim propagates, and after the last syllable (index j_s) the vector g e = (a, c) has c ≠ 0 and |a/c − j_s| < 1/4. Since j_s ≥ 1, a/c > 3/4, and |a| ≤ (r + 1/4)|c|.

Apply the same claim to g⁻¹ = (d −b; −c a), which is also a nontrivial reduced word. Then g⁻¹e = (d, −c) gives |d| ≤ (r + 1/4)|c|. Finally bc = ad − 1 and |c| ≥ 1 give |b| ≤ ((r+1)²|c|² + 1)/|c| ≤ E|c|. ∎

Identify F with its image. On ℚ⁴ = ℚ² ⊗ ℚ², with basis e_i ⊗ e_k and coordinate rows X_{ik}, define

  ρ(g₁, g₂) = g₁ ⊗ g₂ (the Kronecker product), v = e₁ ⊗ e₁, ℓ = X₁₂ + X₂₁.

ρ is a homomorphism B → SL₄(ℤ), since det(g₁ ⊗ g₂) = (det g₁)²(det g₂)² = 1. Also ℓ(v) = 0, ‖v‖ = 1 and ‖ℓ‖ = 2.

**Proposition 1.2 (control).** Put K = 4E². For every g = (g₁, g₂) ∈ B ∖ {1},

  |ℓ(ρ(g)v)| ≥ K⁻¹ ‖ρ(g)‖.

In particular ρ is faithful.

*Proof.* Write g_i = (a_i b_i; c_i d_i). Then ρ(g)v = (g₁e₁) ⊗ (g₂e₁) = (a₁, c₁) ⊗ (a₂, c₂). Its coordinates are X₁₁ = a₁a₂, X₁₂ = a₁c₂, X₂₁ = c₁a₂ and X₂₂ = c₁c₂. Hence

  ℓ(ρ(g)v) = a₁c₂ + c₁a₂.

The absolute row sums of a Kronecker product are products of absolute row sums, so ‖g₁ ⊗ g₂‖ = ‖g₁‖‖g₂‖. By Lemma 1.1, ‖g_i‖ ≤ 2E|c_i| whenever g_i ≠ 1.

*Case g₂ = 1.* Then a₂ = 1 and c₂ = 0, so ℓ(ρ(g)v) = c₁ with |c₁| ≥ 1. Also ‖ρ(g)‖ = ‖g₁‖ ≤ 2E|c₁| ≤ K|c₁|. The case g₁ = 1 is symmetric.

*Case g₁, g₂ ≠ 1.* Both c_i ≠ 0, and by Lemma 1.1 both a_i/c_i > 3/4. So

  |a₁c₂ + c₁a₂| = |c₁c₂| · (a₁/c₁ + a₂/c₂) ≥ (3/2)|c₁c₂|,

while ‖ρ(g)‖ ≤ 4E²|c₁c₂|. Thus |ℓ(ρ(g)v)| ≥ (3/8)E⁻²‖ρ(g)‖ ≥ K⁻¹‖ρ(g)‖.

Faithfulness: if g ≠ 1 then ℓ(ρ(g)v) ≠ 0 = ℓ(v), so ρ(g) ≠ I. ∎

*Why this is the point.* Peng needs a functional, vanishing at v, whose value on ρ(g)v dominates ‖ρ(g)‖ for every nontrivial g in the product. With block-diagonal SL₂ ⊕ SL₂ this fails, because the two contributions c₁ + c₂ can cancel, as for (g, g⁻¹). Peng therefore squares them inside Sym² ⊕ Sym² ⊂ SL₆. The tensor product turns the sum into the cross term a₁c₂ + c₁a₂. This term cannot cancel, because every nontrivial word has a/c in the positive window (j − 1/4, j + 1/4) with j ≥ 1. The only change needed in Peng's free group is to avoid the index j = 0.

**The five-dimensional variant.** Put ρ'(g) = ρ(g) ⊕ 1 ∈ SL₅(ℤ), v' = (v, 1) and ℓ' = (ℓ, 0). Then ℓ'(v') = 0, ‖v'‖ = 1 and ℓ'(ρ'(g)v') = ℓ(ρ(g)v). Also ‖ρ'(g)‖ = max(‖ρ(g)‖, 1) = ‖ρ(g)‖, since integral invertible matrices have norm ≥ 1. So Proposition 1.2 holds verbatim for (ρ', v', ℓ').

---

### 2. Transvections along v and the cone lemma

Let d ∈ {4, 5}, with (ρ_d, v_d, ℓ_d) = (ρ, v, ℓ) for d = 4 and (ρ', v', ℓ') for d = 5. The annihilator of v_d in the dual space has dimension d − 1. Take

- d = 4: p₀ = 0, p₁ = X₁₂ − X₂₁, p₂ = X₂₂;
- d = 5: in addition p₃ = X₁₁ − X₅.

Then ℓ_d, p₁, …, p_{d−2} is a rational basis of the annihilator. For d = 4 the annihilator is spanned by X₁₂, X₂₁, X₂₂. For d = 5 it is spanned by X₁₂, X₂₁, X₂₂ and X₁₁ − X₅, because ℓ'(v') equals the X₁₁-coefficient plus the X₅-coefficient. Every p_i has norm ≤ 2. Set

  δ = 1/(16K), M = 64K², ℓ_i = ℓ_d + δ p_i, U_i = I + M v_d ℓ_i (0 ≤ i ≤ d − 2).

The rows ℓ_i form a rational basis of the annihilator (subtract ℓ₀ = ℓ_d), and ‖ℓ_i‖ ≤ 2 + 2δ ≤ 3. Since Mδ = 4K is an integer, U_i is integral. Since ℓ_i(v_d) = 0, we have det U_i = 1 and U_i^m = I + mM v_d ℓ_i.

**Lemma 2.1 (cone; Peng's Lemma 3.2).** Let 𝒞 = {s(v_d + u) : s ∈ ℝ ∖ {0}, ‖u‖ ≤ δ}. For every g ∈ B ∖ {1}, every i and every m ∈ ℤ ∖ {0}, the map U_i^m ρ_d(g) sends 𝒞 into 𝒞 and multiplies the norm of each vector of 𝒞 by more than 2.

*Proof.* Write T = ρ_d(g) and y = T(v_d + u). Then

  |ℓ_i(y)| ≥ |ℓ_d(Tv_d)| − δ|p_i(Tv_d)| − |ℓ_i(Tu)| ≥ (K⁻¹ − 2δ − 3δ)‖T‖ ≥ ‖T‖/(2K),

by Proposition 1.2. Also ‖y‖ ≤ (1 + δ)‖T‖ ≤ 2‖T‖. Put A = mMℓ_i(y). Then U_i^m T s(v_d + u) = s(y + A v_d) = sA(v_d + y/A), with |A| ≥ M‖T‖/(2K) = 32K‖T‖ and ‖y/A‖ ≤ 1/(16K) = δ. The ratio of output norm to input norm is at least |A|(1 − δ)/(1 + δ) ≥ 32K(1 − δ)/(1 + δ) > 2, because ‖T‖ ≥ 1. ∎

Peng's version needed ℓ(Tv) > 0. The proof above uses only the absolute value, because the cone 𝒞 is symmetric under s ↦ −s.

---

### 3. The two possible groups

Define

  Δ_d = ⟨ρ_d(H), U_i : 0 ≤ i ≤ d − 2⟩,  Γ_w = ⟨ρ_d(H), ρ_d(b)^i U_i ρ_d(b)^{−i} : 0 ≤ i ≤ d − 2⟩,

with ρ_d(H) given by the images of the fixed generators of H. The tuple has |gens(H)| + d − 1 entries. The entry with i = 0 is U₀, so d − 2 entries vary with w.

**Lemma 3.1 (spanning).** The orbit ρ_d(H)v_d spans ℚ^d.

*Proof.* The letters x₁ and x₂ lie in N, so (x_j^m, 1) and (1, x_j^m) lie in H for j = 1, 2, and (x₁, x₁) ∈ H. Since A_j^m e₁ = e₁ + 8m(j, 1)ᵀ, the differences ρ(h)v − v include

  8m(je₁ + e₂) ⊗ e₁ and 8m e₁ ⊗ (je₁ + e₂) (j = 1, 2),

and also 8(w ⊗ e₁ + e₁ ⊗ w) + 64 w ⊗ w with w = e₁ + e₂. The vectors (1,1)ᵀ and (2,1)ᵀ span ℚ², so the first two families give e₁⊗e₁, e₂⊗e₁ and e₁⊗e₂. The third gives w ⊗ w, whose e₂⊗e₂ coefficient is 1, and hence e₂⊗e₂. So for d = 4 the differences span ℚ⁴. For d = 5 the differences are (ρ(h)v − v, 0) and span ℚ⁴ ⊕ 0, and v' = (v, 1) supplies the last coordinate. Every difference of orbit vectors lies in the span of the orbit. ∎

**Proposition 3.2 (Peng's Prop. 4.1).** Δ_d has finite index in SL_d(ℤ). If w = 1 in Q, then Γ_w = Δ_d.

*Proof.* Choose h₁, …, h_d ∈ H with the columns ρ_d(h_k)v_d forming an invertible rational matrix C (Lemma 3.1). In the basis C,

  C⁻¹ ρ_d(h_k) U_i ρ_d(h_k)⁻¹ C = I + e_k λ_{ki},  λ_{ki} = M ℓ_i ρ_d(h_k)⁻¹ C.

For fixed k the rows λ_{ki} form a rational basis of the rows annihilating e_k. Products of these shears add the rows, since λ_{ki}e_k = 0. So for a common n ≥ 1 we get E_{kj}(n) = I + n e_k e_jᵀ ∈ C⁻¹Δ_dC for all k ≠ j. By the Tits–Vaserstein theorem (d ≥ 3; Peng cites Benoist, *Arithmeticity of discrete subgroups*, Prop. 3.18), these generate a finite-index subgroup of SL_d(ℤ). Hence Δ_d contains a subgroup of finite index in C SL_d(ℤ) C⁻¹ ∩ SL_d(ℤ). That intersection has finite index in SL_d(ℤ): C is integral, and if g ≡ I (mod |det C|) then C⁻¹gC = I + adj(C)(g − I)C/det C is integral. So the intersection contains the principal congruence subgroup of level |det C|. If w = 1 in Q then b ∈ H by Peng's Lemma 2.1, and the conjugations in Γ_w can be undone inside Γ_w. ∎

**Proposition 3.3 (Peng's Prop. 4.2).** If w ≠ 1 in Q, then Γ_w is the free product of ρ_d(H) and the d − 1 infinite cyclic groups generated by ρ_d(b)^i U_i ρ_d(b)^{−i}. So Γ_w ≅ H * F_{d−1}, and Γ_w has infinite index in SL_d(ℤ).

*Proof.* Consider the epimorphism H * ⟨t₀⟩ * ⋯ * ⟨t_{d−2}⟩ → Γ_w. Suppose a nontrivial element lies in the kernel. Then some nonempty cyclically reduced word lies in the kernel. A single syllable is impossible, because ρ_d is faithful (Proposition 1.2) and U_i has infinite order. Otherwise, after rotation and after inserting h_j = 1 between adjacent syllables from different cyclic factors, the word reads ∏_{j=1}^{s} t_{i_j}^{m_j} h_j with i_{s+1} = i₁, every m_j ≠ 0, and h_j ≠ 1 whenever i_j = i_{j+1}. Conjugating its image by ρ_d(b)^{−i₁} gives ∏_j U_{i_j}^{m_j} ρ_d(g_j) with g_j = b^{−i_j} h_j b^{i_{j+1}}.

Each g_j ≠ 1. For i_j ≠ i_{j+1}, g_j = 1 would give b^{i_j − i_{j+1}} = h_j ∈ H, contradicting Peng's Lemma 2.1. For i_j = i_{j+1}, g_j is a conjugate of h_j ≠ 1. By Lemma 2.1 each factor preserves 𝒞 and more than doubles norms there, so the product moves v_d ∈ 𝒞 and is not the identity.

For the index: Γ_w maps onto ℤ. In SL_d(ℤ), d ≥ 3, every finite-index subgroup L contains E_{ij}(n) for some n and all i ≠ j. Then [E_{ik}(n), E_{kj}(n)] = E_{ij}(n²), so [L, L] has finite index by Tits–Vaserstein, and L has finite abelianization. ∎

**Theorem 3.4 (Peng's Theorems 1.1 and 1.2 for d = 4, 5).** Let d ∈ {4, 5}. The computable map w ↦ (tuple of Γ_w) ∈ Δ_d^{k} has the following properties.

(a) Every Γ_w is profinitely dense in Δ_d and Zariski dense in SL_d(ℂ).
(b) If w = 1 in Q, then Γ_w = Δ_d, which has finite index in SL_d(ℤ).
(c) If w ≠ 1 in Q, then Γ_w ≅ H * F_{d−1}, which is thin.

Consequently no algorithm decides, for tuples of one fixed length promised to generate Zariski-dense subgroups of SL_d(ℤ), whether the generated subgroup has finite index.

*Proof.* (b) and (c) are Propositions 3.2 and 3.3. For (a) we follow Peng §4.3 verbatim; nothing there depends on the dimension. For any homomorphism φ: SL_d(ℤ) → L to a finite group, Peng's Lemma 2.1 applied to φ∘ρ_d gives φ(ρ_d(b)) ∈ φ(ρ_d(H)). Thus φ(Γ_w) = φ(Δ_d).

Apply this to the action on SL_d(ℤ)/Δ_d. That action is finite by Proposition 3.2, and ρ_d(b) fixes the coset Δ_d, so Γ_w ≤ Δ_d. For a finite-index normal J ⊴ Δ_d, the kernel of the action on SL_d(ℤ)/J is a finite-index normal subgroup of SL_d(ℤ) contained in J, so Γ_w J = Δ_d.

Δ_d contains powers of all E_{ij}(1). So its Zariski closure contains the complex root groups, which generate SL_d(ℂ). An integral polynomial vanishing on Γ_w vanishes modulo every q on Δ_d, because the two groups have equal images mod q, and therefore vanishes on Δ_d. The passage to complex coefficients is by expanding the coefficients in a basis of their ℚ-span. So Γ_w is Zariski dense.

A decision procedure would solve the word problem of Q. ∎

---

### 4. Membership, targets and certificates

**Corollary 4.1 (Peng's Cor. 1.3 for d = 4, 5).** Fix w₀ ≠ 1 in Q and put Λ = Γ_{w₀} ≤ SL_d(ℤ), with d ∈ {4, 5}. This is a fixed, finitely generated, Zariski-dense thin subgroup. The predicate ρ_d(b(w)) ∈ Λ holds if and only if w = 1 in Q. So membership in Λ is undecidable, even for targets in Δ_d.

*Proof (Peng §5).* First, Λ ∩ ρ_d(B) = ρ_d(H). Let g ∈ Λ ∩ ρ_d(B). Then ρ_d(H) ∩ gρ_d(H)g⁻¹ ⊇ ρ_d(N × N) ≠ 1, since N × N is normal in B and contained in H. The factor ρ_d(H) of the free product Λ (Proposition 3.3) is malnormal, so g ∈ ρ_d(H). Now ρ_d(b(w)) ∈ ρ_d(B), and b(w) ∈ H if and only if w = 1 (Peng's Lemma 2.1, with ρ_d faithful). ∎

**Corollary 4.2 (Peng's Cor. 5.1 and 5.2 for d = 4, 5).** U₁ ∈ Γ_w if Γ_w = Δ_d, and Γ_w ∩ ⟨U₁⟩ = {1} if Γ_w is thin. So a single fixed transvection decides the dichotomy. There is no sound and complete system of mechanically checkable finite certificates for thinness, even on the tuples of Theorem 3.4.

*Proof.* In the thin case ⟨U₀⟩ is a malnormal free factor of Γ_w, so every element commuting with U₀ lies in ⟨U₀⟩. U₁ commutes with U₀, since both are I plus multiples of v_d times rows that kill v_d. And ⟨U₀⟩ ∩ ⟨U₁⟩ = 1, since ℓ₀ and ℓ₁ are linearly independent. Finite index is semidecidable by enumerating coset tables, as in Peng's Cor. 5.2. So certificates for thinness would decide the word problem of Q. ∎

Together with Peng's Corollary 6.1, Theorems 1.1, 1.2 and Corollary 1.3 of Hexagon 2612.02544 now hold in SL_d(ℤ) for **every d ≥ 4**.

---

### 5. Remark: why d = 3 is different (Result 4)

(i) Every reduction of this type passes through a faithful copy of F₂ × F₂ in SL_d(ℤ): the Mihailova subgroup, and with it the Novikov–Boone word problem. SL₄(ℤ) ⊇ SL₂(ℤ) × SL₂(ℤ) ⊇ F₂ × F₂, so d = 4 is the least dimension where this is possible.

(ii) SL₃(ℤ) contains no subgroup F × B with F not virtually solvable and B infinite. In particular it contains neither F₂ × ℤ nor F₂ × F₂. This is Theorem C in our repository folder SubgroupMembershipInSL3ZAndTheZariskiDenseCore, a short algebraic-group proof of the group form of Ko–Niskanen–Potapov, arXiv 1706.04166, Cor. 12. The proof shows that every element of SL₃(ℤ) centralising a non-virtually-solvable subgroup squares to I.

(iii) The same folder (Theorem B and Corollary B′) shows that subgroup membership in SL₃(ℤ) is decidable if and only if it is decidable uniformly on finitely generated Zariski-dense subgroups. Here finite index means decidable, so the open core is exactly the thin Zariski-dense subgroups that Detinko's question is about.

So for d = 3, both Detinko's arithmeticity question and the membership problem sit in the same open core, and neither can be reached by a product-of-free-groups encoding.

---

## What is new relative to the sources

- Result 1: Peng's control inequality needed Sym² ⊕ Sym² (dimension 6). The tensor representation, with the sign window a/c ∈ (j − 1/4, j + 1/4) for j ≥ 1, gives the same inequality in dimension 4. This is new; Peng's Lemma 3.1 records only |a| ≤ r|c|, with indices starting at 0.
- Result 2: undecidability of arithmeticity for Zariski-dense subgroups of SL₄(ℤ) and SL₅(ℤ). This is new; Peng proves d ≥ 6, and his later Hexagon deposits do not revisit it.
- Result 3: fixed thin subgroups of SL₄(ℤ) and SL₅(ℤ) with undecidable membership, and the absence of thinness certificates in these dimensions. This is new in this form. The existence of a thin subgroup of SL₄(ℤ) with undecidable membership is not itself new: SL₄(ℤ) ⊇ F₂ × F₂ and Mihailova's thin subgroups. The new part is a Zariski-dense thin subgroup with this property.
- Result 4: optimality of d = 4 for the method. Not new mathematically; it assembles our earlier SL₃ results with the observation above.

## Enumeration-only data

`check_control.cpp` (C++17, g++ -O2) samples 388,796 random pairs (g₁, g₂) ≠ (1,1) of reduced words in F with r = 5, up to 5 syllables per factor and exponents in {±1, ±2}. It checks |a₁c₂ + c₁a₂|·K ≥ ‖g₁ ⊗ g₂‖ with K = 4((r+1)²+1)², and the entry bounds of Lemma 1.1. Output: 0 violations of either. This only checks the algebra; it is not part of any proof.

## Open questions

1. **Detinko's question in SL₃(ℤ).** Is it decidable whether a finitely generated Zariski-dense subgroup of SL₃(ℤ) has finite index? Status: OPEN. No F₂ × ℤ embeds (Remark 5(ii)), so any undecidability proof must avoid Mihailova-type encodings entirely. Equivalently, by Remark 5(iii), it must find hardness among the thin subgroups.
2. **Minimal tuple length.** Peng's tuples have |gens(H)| + d − 1 entries, where |gens(H)| is governed by a presentation of Q with unsolvable word problem. What is the least k for which the finite-index problem for k-tuples in SL₄(ℤ) is undecidable? Status: OPEN. Our construction has d − 2 = 2 varying entries.
3. **Other irreducible lattices of small rank.** The tensor trick gives SL₂ ⊗ SL₂ ≅ SO(2,2) ⊂ SL₄, but our transvections leave SO(2,2). Does Peng's theorem hold for Zariski-dense subgroups of Sp₄(ℤ), which also contains SL₂(ℤ) × SL₂(ℤ)? Status: OPEN. The difficulty is that the transvections must be symplectic, so v and ℓ must be ω-dual, and the control lemma must then hold for a symplectic pair (v, ℓ).
