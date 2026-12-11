# Proofs

Notation follows Debus–Schabert (arXiv:2611.16690, cited below as [DS]). Λ = ℝ[p_1, p_2, …] is the ring of symmetric functions, p_r = Σ_i X_i^r. For f ∈ Λ, f^{(n)} is its truncation to n variables. Λ_D is the space of homogeneous elements of degree D. A function f is *any-dimensional psd* if f^{(n)}(x) ≥ 0 for all n ≥ 1 and all x ∈ ℝⁿ. Ineq^all_D is the set of any-dimensional psd elements of Λ_D. ℕ₀ = {0, 1, 2, …}.

## 0. Universal pairs

Following Sun (arXiv:2609.01594, §1), (δ, ν) is a *universal pair* if the following holds. There are an integer polynomial U(x, c_1, …, c_r, z_1, …, z_ν) and total computable functions c_i(a) such that for all a, x ∈ ℕ₀,

  x ∈ W_a ⟺ ∃ z_1, …, z_ν ≥ 1 : U(x, c(a), z) = 0,

where W_a is the a-th c.e. set. The total degree of U in (x, z) must be at most δ. Sun proves that (4, 47) is universal (Theorem 1.2) and attributes (4, 58) to Jones (J. Symbolic Logic 1982, Theorem 4). Some universal pair exists by the DPRM theorem: take one Diophantine representation of the c.e. relation x ∈ W_a.

**Lemma 0.** Let (δ, ν) be universal. There is a total computable map x ↦ P_x ∈ ℤ[Y_1, …, Y_ν] with deg P_x ≤ δ such that the set {x : P_x has a zero in ℕ₀^ν} is the halting set K.

*Proof.* Fix a₀ with W_{a₀} = K and put P_x(Y) = U(x, c(a₀), Y_1 + 1, …, Y_ν + 1). The substitution z = Y + 1 does not raise the degree, and fixing x does not either. ∎

## 1. The Debus–Schabert encoding with the degree frozen

Fix integers k ≥ 1 and d ≥ 1. Every P ∈ ℤ[Y_1, …, Y_k] below satisfies deg P ≤ d. In [DS] the parameter d equals max(1, deg P). Here d is a fixed upper bound, and the proofs go through unchanged. We repeat them because this is the only change and the whole result rests on it.

Put 𝒜 = {1/2, 1, 2, …, k+1}, m = k + 2 = |𝒜| and a_j = j + 1 for 1 ≤ j ≤ k. Put Q(T) = Π_{a∈𝒜}(T − a) and R(T) = T·Q(T). Define

  ℓ_j(T) = R(T) / ((T − a_j) R′(a_j)),

a polynomial of degree m with ℓ_j(0) = 0 and ℓ_j(a) = δ_{a,a_j} for a ∈ 𝒜. Distinct points of {0} ∪ 𝒜 are at distance at least 1/2. For t ≥ 0, let ρ(t) be the nearest point of {0} ∪ 𝒜, taking the smaller one in a tie, and put ρ_j(t) = δ_{ρ(t), a_j}.

**Lemma 1 (rounding; [DS, Lemma 2.3]).** There is a computable integer C = C(k) such that |ℓ_j(t) − ρ_j(t)| ≤ C·t·|Q(t)| for all t ≥ 0 and all j. For x ∈ ℝ_{≥0}ⁿ put

  S_j = Σ_i ℓ_j(x_i), N_j = Σ_i ρ_j(x_i), U = Σ_i x_i, E = Σ_i x_i Q(x_i)².

Then N ∈ ℕ₀^k, ‖S − N‖² ≤ kC²·U·E, and ‖N‖² ≤ 16U².

*Proof.* If ρ(t) ≠ a_j, then |t − a_j| ≥ 1/4. Hence |ℓ_j(t)| = |R(t)|/(|t − a_j||R′(a_j)|) ≤ (4/|R′(a_j)|)·t|Q(t)|.

Now let ρ(t) = a_j. Write ℓ_j − 1 = (T − a_j)M_j with deg M_j = m − 1, and let B_j be the sum of the absolute values of the coefficients of M_j. Put D_j = R/(T − a_j). Its m roots are the points of ({0} ∪ 𝒜) ∖ {a_j}, each at distance at least 1/4 from t, so |D_j(t)| ≥ 4^{−m}. Put T₀ = 2(k+1). If t ≤ T₀, then |M_j(t)| ≤ B_j T₀^{m−1} ≤ 4^m B_j T₀^{m−1}|D_j(t)|. If t ≥ T₀, then every root b of D_j satisfies t − b ≥ t/2, so |D_j(t)| ≥ (t/2)^m. Also |M_j(t)| ≤ B_j t^{m−1}, so |M_j/D_j| ≤ 2^m B_j/t ≤ 4^m B_j T₀^{m−1}. In both cases |ℓ_j(t) − 1| = |t − a_j||M_j(t)| ≤ 4^m B_j T₀^{m−1}|R(t)|. Take C to be an integer at least max(1, max_j 4/|R′(a_j)|, max_j 4^m B_j T₀^{m−1}).

For the sums, |S_j − N_j| ≤ C Σ x_i|Q(x_i)| ≤ C√(UE) by Cauchy–Schwarz applied to (√x_i) and (√x_i |Q(x_i)|). Square and add over j. If ρ(x_i) ≠ 0, then ρ(x_i) ≥ 1/2 and |x_i − ρ(x_i)| ≤ x_i, so x_i ≥ 1/4. Hence Σ_j N_j ≤ 4U. ∎

S_j, U and E are restrictions to ℝ_{≥0}ⁿ of fixed elements of ℚ[p_1, …, p_{2m+1}], independent of n: S_j = Σ_r c_{j,r} p_r and E = Σ_r q_r p_r, where ℓ_j = Σ c_{j,r}T^r and T·Q(T)² = Σ q_r T^r. Their degrees are deg S_j = m, deg U = 1 and deg E = 2m + 1.

**The function Q_P.** Write P = Σ c_α Y^α. Put b_j = Σ_α |c_α| α_j, K_P = 1 + kC² Σ_j b_j², V = 1 + Σ_j S_j² + 16U², and

  Q_P = P(S)² + K_P·U·E·V^{d−1} − 1/4 ∈ ℚ[p_1, …, p_{2m+1}].

Every monomial of Q_P has weighted degree at most L := 2md + 2. The middle term has degree 1 + (2m + 1) + 2m(d − 1) = L. The first has degree at most 2m·deg P ≤ 2md.

**Lemma 2 (encoding; [DS, Lemma 2.5]).** (a) If P has no zero in ℕ₀^k, then Q_P(x) ≥ 1/4 for every n and every x ∈ ℝ_{≥0}ⁿ. (b) If P(N) = 0 with N ∈ ℕ₀^k, then there are n and z ∈ 𝒜ⁿ with p_1(z) = p_2(z) and Q_P(z) = −1/4.

*Proof.* (a) Take N from Lemma 1 and put ξ(θ) = N + θ(S − N) for θ ∈ [0, 1]. Since ‖·‖² is convex and ‖N‖² ≤ 16U², we get 1 + ‖ξ(θ)‖² ≤ V. Every monomial of ∂_jP has degree at most d − 1 (this is where only deg P ≤ d is needed), so |∂_jP(ξ)| ≤ b_j V^{(d−1)/2}, using V ≥ 1. Integrating along ξ and applying Cauchy–Schwarz and Lemma 1 gives

  |P(S) − P(N)|² ≤ (Σ_j b_j²)·V^{d−1}·kC²UE ≤ K_P U E V^{d−1}.

As P(N) is a nonzero integer, 1 ≤ P(N)² ≤ 2P(S)² + 2|P(S) − P(N)|² ≤ 2(P(S)² + K_P U E V^{d−1}). Hence Q_P(x) ≥ 1/2 − 1/4.

(b) Let z consist of N_j copies of a_j for each j, B = 4Σ_j a_j(a_j − 1)N_j copies of 1/2, and one copy of 1. All coordinates lie in 𝒜, so E(z) = 0, and S_j(z) = N_j since ℓ_j(1/2) = ℓ_j(1) = 0. Thus Q_P(z) = P(N)² − 1/4 = −1/4. Moreover p_2(z) − p_1(z) = Σ_i z_i(z_i − 1) = Σ_j a_j(a_j − 1)N_j − B/4 = 0. ∎

**Lemma 3 (homogenization; [DS, Prop. 2.6]).** Write Q_P = G_P(p_1, …, p_{2m+1}) and define

  H_P = p_4^L · G_P(p_2 p_2/p_4, p_2² p_4/p_4², …, p_2^r p_{2r}/p_4^r, …).

That is, substitute p_r ↦ p_2^r p_{2r}/p_4^r and multiply by p_4^L. Then H_P is a homogeneous even element of Λ_{4L} ∩ ℚ[p_2, p_4, …, p_{4m+2}], computable from P, and H_P is any-dimensional psd if and only if P has no zero in ℕ₀^k.

*Proof.* A monomial Π_i p_{r_i} of weighted degree e ≤ L goes to p_4^{L−e} p_2^e Π_i p_{2r_i}. This is a polynomial of degree 4(L − e) + 2e + 2e = 4L. For 0 ≠ x ∈ ℝⁿ put y = (p_2(x)/p_4(x))·(x_1², …, x_n²) ∈ ℝ_{≥0}ⁿ. Then p_r(y) = (p_2/p_4)^r p_{2r}(x), so H_P(x) = p_4(x)^L Q_P(y) and p_1(y) = p_2(y). If P has no zero, Lemma 2(a) gives H_P(x) ≥ p_4(x)^L/4 > 0. If P has a zero, take z from Lemma 2(b) and put x_i = √z_i. Then p_2(x) = p_1(z) = p_2(z) = p_4(x), so y = z and H_P(x) = −p_4(x)^L/4 < 0. At x = 0 both sides vanish. ∎

## 2. Theorem A

Let (δ, ν) be universal and put k = ν, d = δ, m = ν + 2 and L = 2(ν + 2)δ + 2. By Lemma 0 and Lemma 3, the map x ↦ H_{P_x} ∈ Λ_{4L} is computable, and H_{P_x} ∈ Ineq^all_{4L} if and only if x ∉ K. The complement of K is Π⁰₁-complete, so membership in Ineq^all_{4L} is Π⁰₁-hard, already for even forms.

Membership is also in Π⁰₁. If f ∉ Ineq^all_D, then by continuity f^{(n)}(x) < 0 at some rational x for some n, and the pairs (n, x) can be enumerated.

**psd version.** Every Hermitian X has real eigenvalues, and f(X) = f^{(n)}(eigenvalues). For g ∈ Λ_d put g^♯ = g(X_1², X_2², …) ∈ Λ_{2d}, which amounts to substituting p_r ↦ p_{2r}. Then g ∈ Ineq^psd_d if and only if g^♯ ∈ Ineq^all_{2d}, because the eigenvalue vectors of psd matrices are exactly the vectors (x_i²). Since H_{P_x} is even, H_{P_x} = h_x^♯ with h_x ∈ Λ_{2L} ∩ ℚ[p_1, …, p_{2m+1}], obtained by p_{2r} ↦ p_r. So h_x ∈ Ineq^psd_{2L} if and only if x ∉ K. Membership in Π⁰₁ holds as before, with diagonal rational psd witnesses.

**Padding (part 3).** For even D ≥ 4L, f ↦ p_2^{(D−4L)/2} f preserves membership, because p_2 > 0 off the origin. For d ≥ 2L, g ↦ p_1^{d−2L} g preserves membership in the psd cone, because tr X > 0 for 0 ≠ X ⪰ 0.

**Numbers.** Sun's pair (4, 47) gives m = 49 and L = 2·49·4 + 2 = 394, so 4L = 1576 and 2L = 788. Jones's (4, 58) gives m = 60 and L = 482, so 4L = 1928 and 2L = 964. ∎

## 3. Corollary A′

For w = Σ c_{σ,τ}(σ, τ) ∈ ℝ[S_d × S_d], [DS, §4] (following Mallick–Gulati–Nechita) defines tr_w(ρ). They record that tr_{(α_λ, α_λ)}(ρ) = p_λ(ρ) and tr_{(α_λ, α_λ^{−1})}(ρ) = p_λ(ρ^{Γ_B}). For f = Σ a_λ p_λ ∈ Λ_d put ι₊(f) = Σ a_λ(α_λ, α_λ) and ι_Γ(f) = Σ a_λ(α_λ, α_λ^{−1}).

If ρ is separable, then ρ and ρ^{Γ_B} are psd. So f ∈ Ineq^psd_d implies that ι₊(f) and ι_Γ(f) are nonnegative on the separable cone. Conversely, ρ = X ⊗ 1 with d_B = 1 is separable whenever X ⪰ 0, and ρ = ρ^{Γ_B} = X. Hence f ∈ Ineq^psd_d ⟺ ι₊(f) ∈ Ineq^sep_d ⟺ ι_Γ(f) ∈ Ineq^sep_d, which is the equivalence displayed in [DS, §4].

Apply this with d = 788 and f = h_x. Membership in Ineq^sep_d is co-c.e.: rational sums Σ X_i ⊗ Y_i of products of rational psd matrices are dense in each separable cone, and tr_w is continuous. Ineq^sep is defined on the unnormalized cone, and validity on all states is equivalent to validity on the cone by homogeneity. ∎

## 4. Theorem B

Sun, Corollary 1.2, states that (δ₈, 8) is universal over ℕ, with δ₈ = 50048·5⁴⁷ + 11456 and the unknowns ranging over ℕ = {0, 1, …}. The same construction with k = 8 and m = 10 gives H_{P_x} ∈ ℚ[p_2, p_4, …, p_42] of fixed degree D₁ = 4(2·10·δ₈ + 2), and h_x ∈ ℚ[p_1, …, p_21]. ∎

## 5. Theorem C

Suppose B is computable and n*(f) ≤ B(|f|) for every rational f ∈ Λ_{1576} ∖ Ineq^all_{1576}, where |f| is the bit length of f. Then membership is decidable. Compute N = B(|f|). Decide by Tarski–Seidenberg whether f^{(n)} ≥ 0 on ℝⁿ for each n ≤ N. f is a member if and only if all these checks succeed. This contradicts Theorem A. The same argument works with 788 and psd matrices, and in the separable form, where it says that no computable function of the size of a degree-788 trace-invariant criterion bounds the local dimension needed to violate it. ∎

## 6. Theorem D

**D.1.** If D is odd and f ∈ Λ_D is any-dimensional psd, then f^{(n)}(−x) = −f^{(n)}(x) forces f^{(n)} ≡ 0 for all n. For n ≥ D the restrictions of p_1, …, p_D to ℝⁿ are algebraically independent, so f = 0.

For D = 2, f^{(n)}(x) = α|x|² + β(Σ x_i)². Taking n ≥ 2 and x ⊥ (1, …, 1) forces α ≥ 0. Taking x = (1, …, 1) gives nα + n²β ≥ 0 for every n, which forces β ≥ 0. Conversely, α, β ≥ 0 gives f ≥ 0.

**D.2.** Let f = Σ_λ c_λ p_λ ∈ Λ_D ∩ Λ_ℚ and q = max(2, ⌊D/2⌋). For a ∈ ℕ₀^q and s ∈ ℝ^q, let x(a, s) be the vector with a_j copies of s_j. Then f^{(|a|)}(x(a, s)) = F(a, s), where

  F(a, s) = Σ_λ c_λ Π_i (Σ_j a_j s_j^{λ_i}) ∈ ℚ[a, s].

The half degree principle (Timofte; Riener, arXiv:1001.4464, §1, the theorem labelled "Half degree principle") says the following. A symmetric polynomial of degree D in n variables is nonnegative on ℝⁿ if and only if it is nonnegative on the points with at most q distinct coordinates. Every such point is a permutation of some x(a, s) with |a| = n. Hence

  f ∈ Ineq^all_D ⟺ F(a, s) ≥ 0 for all a ∈ ℕ₀^q ∖ {0} and all s ∈ ℝ^q.

The set W_f = {a ∈ ℝ^q : ∃ s, F(a, s) < 0} is open, being the projection of an open set, and semialgebraic. Real quantifier elimination computes a quantifier-free rational definition of it. So f ∈ Ineq^all_D if and only if W_f ∩ (ℕ₀^q ∖ {0}) = ∅. ∎

## 7. Adversarial checks

- **Is the degree really fixed?** In [DS] the degree is 4(2md + 2) with d = deg P. Here d is a fixed bound δ. All instances P_x have degree at most δ by Lemma 0, and Lemma 2 uses only deg P ≤ d. So every H_{P_x} lies in the same Λ_{4L}. Checked.
- **Sun's convention.** Positive witnesses are converted to ℕ₀-witnesses by Y + 1 without raising the degree, as Sun remarks after Theorem 1.2. The input x enters U as a constant once fixed. Checked.
- **Theorem B over ℕ.** Sun's Corollary 1.2 is stated "over ℕ" with ℕ = {0, 1, 2, …} (Sun, §1). Checked.
- **What could fail.** Sun's preprint is recent and unrefereed. If Theorem 1.2 failed, the numbers fall back to Jones's 1928 and 964 (refereed, cited through Sun). If that citation were also wrong, Theorem A still holds with some computable fixed degree from DPRM. Theorem B rests on Sun's Corollaries 1.1–1.2.
- **Non-semialgebraicity versus undecidability.** Non-semialgebraicity of Ineq^all_d for even d ≥ 4 (cited by [DS]) is a different property. A semialgebraic set with rational data has decidable membership. The converse fails, so Theorem A is not implied by it.
