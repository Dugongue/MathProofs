# Proofs

J = [[1,1],[0,1]] acts on column vectors, J^n(a, b) = (a + nb, b). Coordinates on the target plane are (s, t). For a source point (0, b) with b > 0, the orbit is (nb, b), so

  (0, b) visits T at time n ⟺ nb ∈ T_b := {s : (s, b) ∈ T}.  (∗)

All sets below are semialgebraic with real algebraic parameters and are computable from the data.

## 0. Theorem 0 (fixed source ray)

*Upper bound.* The points of S_0 are (0, t), t > 0. By (∗), times 0 ≤ n_1 < n_2 are ordered visits of (0, t) to T_1, T_2 iff (n_1 t, t) ∈ T_1 and (n_2 t, t) ∈ T_2. So OMR_2(J, S_0; T_1, T_2) holds iff E(T_1, T_2) contains an integer point. E is the projection of a semialgebraic subset of ℝ³, so it is semialgebraic and computable (Tarski–Seidenberg).

*Lower bound.* Let R ⊆ ℝ² be semialgebraic. Put R′ := {(k, l) : 1 ≤ k < l, ∃ σ ∈ {±1}² : (σ_1(k − 1), σ_2(l − k − 1)) ∈ R}. Every integer is ±(k − 1) for some k ≥ 1 and ±(l − k − 1) for some l > k, so R has an integer point iff R′ has one, and R′ is semialgebraic. Let T_1 := {(s, t) : s = 1} and T_2 := {(s, t) : t > 0, (1/t, s/t) ∈ R′}. For the source point (0, t): a visit to T_1 at time n_1 means n_1 t = 1, i.e. t = 1/n_1 with n_1 ≥ 1. A visit to T_2 at time n_2 means (1/t, n_2) = (n_1, n_2) ∈ R′. So OMR_2 holds iff there are naturals 1 ≤ n_1 < n_2 with (n_1, n_2) ∈ R′, iff R ∩ ℤ² ≠ ∅. ∎

## 1. Theorem 1 (Roth)

Let θ be irrational real algebraic, μ ∈ ℚ_{>0}, m ≥ 2. Put δ := dist(θ, ℤ) > 0 and

  K_0 := max(2^{1/μ}, δ^{−1/(1+μ)}) + 1.

For K ≥ K_0, use the fixed source S_0 = {(0, t) : t > 0} and

  T := {(s, t) : 0 < t < 1/K, s ∈ {1, 2, …, m−1}} ∪ {(s, t) : 0 < t < 1/K, |s − θ|^{q} < t^{p}},

where 1 + μ = p/q, so the second set is {|s − θ| < t^{1+μ}}. It is semialgebraic: θ is defined by its minimal polynomial and an isolating interval.

For b ≥ 1/K the fibre T_b is empty, so (0, b) never visits. Fix b ∈ (0, 1/K). By (∗), the visit times of (0, b) are

 (i) the n with nb ∈ {1, …, m−1}, i.e. n = j/b for those j ≤ m − 1 with j/b ∈ ℕ;
 (ii) the n with |nb − θ| < b^{1+μ}, i.e. |n − θ/b| < b^μ.

The interval in (ii) has length 2b^μ < 2K^{−μ} < 1 (as K > 2^{1/μ}), so (ii) gives at most one time. A time cannot be in both (i) and (ii): that would force |j − θ| < b^{1+μ} < K^{−(1+μ)} < δ. So the number of visits is #(i) + #(ii), with #(ii) ≤ 1.

If #(i) = m − 1, then j/b ∈ ℕ for every j ≤ m − 1, in particular k := 1/b ∈ ℕ, and k > K. Conversely, if 1/b ∈ ℕ then #(i) = m − 1. Hence

  #visits ≥ m ⟺ 1/b = k ∈ ℕ and ∃ l ∈ ℕ with |l − θk| < k^{−μ}.

Taking the union over b ∈ (0, 1/K) gives the stated equivalence. We assume θ > 0; this loses nothing, since R(−θ, μ) and R(θ + c, μ) (c ∈ ℤ) are obtained from R(θ, μ) by l ↦ −l and l ↦ l + ck. For θ > 0 and k ≥ K_0 every solution has l ≥ 1, so the requirement n = l ∈ ℕ is automatic. ∎

**Corollary 1.1.** Let μ > 1. By Roth's theorem R(θ, μ) is finite. Given a decision procedure for MR_m(J), run it on (S_0, T^{(m)}_{θ,μ,K}) for K = K_0, K_0 + 1, …. Since R(θ, μ) is finite, some K has answer "no". At the first such K, no solution has k > K, and the solutions with k ≤ K are found by exact arithmetic: for each k ≤ K, the only candidate is l = round(θk), and |θk − l| < k^{−μ} is decidable for algebraic θ. So R(θ, μ) is computed. ∎

## 2. Theorem 2 (semialgebraic curves)

Let Γ ⊂ {x_1 < … < x_r} be semialgebraic of dimension ≤ 1. Cylindrical algebraic decomposition computes a partition of Γ into finitely many cells C_1, …, C_q, each a point or a semialgebraic arc together with a semialgebraic homeomorphism h_i : (0, 1) → C_i (constant for a point). Choose pairwise disjoint intervals J_i := (2^{−2i}, 2^{−2i+1}) ⊂ (0, 1) and the affine bijections α_i : J_i → (0, 1). Define φ : J := ∪_i J_i → ℝ^r by φ|_{J_i} := h_i ∘ α_i. Then φ is semialgebraic and φ(J) = Γ. For m ≥ r put φ_{r+i} := φ_r + i (1 ≤ i ≤ m − r), and

  T_Γ^{(m)} := {(s, t) : t ∈ J, s/t ∈ {φ_1(t), …, φ_m(t)}}.

For b ∉ J the fibre is empty and there is no visit. By (∗), the visit times of (0, b), b ∈ J, are the n ∈ ℕ that lie in {φ_1(b), …, φ_m(b)}. These m reals are pairwise distinct (φ(b) ∈ Γ has increasing coordinates, and the added ones exceed φ_r(b)), so the number of visits is #{i ≤ m : φ_i(b) ∈ ℕ}. It is ≥ m if and only if φ_1(b), …, φ_r(b) ∈ ℕ, since then the added φ_{r+i}(b) ∈ ℕ too. Hence MR_m holds ⟺ ∃ b ∈ J : φ(b) ∈ ℕ^r ⟺ Γ ∩ ℕ^r ≠ ∅. ∎

**Plane curves.** For F ∈ ℤ[X, Y] \ {0}, every zero (y, z) ∈ ℤ² of F arises, for a suitable sign vector σ ∈ {±1}², from a pair 1 ≤ k < l of naturals via y = σ_1(k − 1), z = σ_2(l − k − 1). (Every integer is ±(k−1) for some k ≥ 1, and every integer is ±(l − k − 1) for some l > k.) So F has an integral zero iff Γ_F := {(k, l) : 1 ≤ k < l, Π_σ F(σ_1(k−1), σ_2(l−k−1)) = 0} meets ℕ². Γ_F has dimension ≤ 1, being contained in the zero set of a nonzero polynomial. Apply Theorem 2 with r = 2. For algorithmic Siegel, apply it to Γ_F ∩ {l > K} for K = 1, 2, …, exactly as in Corollary 1.1. ∎

## 3. Theorem 2′ (algebraic targets)

Let D := deg F and G_F(s, t) := t^D F(1/t, s/t) ∈ ℤ[s, t], a polynomial. Let S = {(0, t) : t > 0}, T_1 = {s = 0}, T_2 = {s = 1}, T_3 = {G_F(s, t) = 0, t ≠ 0}. For the source point (0, b): time n visits T_1 iff nb = 0 iff n = 0; T_2 iff nb = 1; T_3 iff G_F(nb, b) = b^D F(1/b, n) = 0 iff F(1/b, n) = 0. Ordered visits n_1 < n_2 < n_3 therefore exist iff n_1 = 0, k := n_2 = 1/b ∈ ℕ_{≥1} and F(k, n_3) = 0 for some n_3 > k. ∎

## 5. Remarks: MR_∞, −J, structure

*MR_∞.* Let x = (a, b) ∈ S. If b = 0 the orbit is constant, and it visits infinitely often iff (a, 0) ∈ T. If b ≠ 0, the visit times are the n with a + nb ∈ T_b, and T_b ⊆ ℝ is a finite union of points and open intervals. A bounded interval contains a + nb for finitely many n, and so does a point. Hence the visits are infinite iff T_b contains a half-line (R, ∞) when b > 0, or (−∞, R) when b < 0. So MR_∞ holds iff

  ∃ (a, b) ∈ S [ (b = 0 ∧ (a, 0) ∈ T) ∨ (b > 0 ∧ ∃R ∀s > R (s, b) ∈ T) ∨ (b < 0 ∧ ∃R ∀s < R (s, b) ∈ T) ],

a first-order sentence over ℝ, decidable by Tarski–Seidenberg. (This is a special case of the companion package InfiniteReachabilityForRealSpectrumAndVisitCountTiers.) MR_1 in dimension 2 is decided by Almagor–Ouaknine–Worrell (d ≤ 3). ∎

*The matrix −J.* (−J)^n = (−1)^n J^n. With the source restricted to t > 0 and targets inside {t > 0}, only even times can visit, and (−J)^{2k}(0, b) = (2kb, b). Replacing each target T by T^− := {(s, t) : (s, 2t) ∈ T}, we get (2kb, b) ∈ T^− iff (2kb, 2b) = J^k(0, 2b) ∈ T. Since the visit time 2k corresponds to k and the order is preserved, Theorems 0, 1, 2 and 2′ transfer to −J. For MR_∞, split by parity and use the argument above.

*General structure.* For general (a, b) with b > 0, the visit times are ℕ ∩ P(a, b), where P(a, b) := (T_b − a)/b is a finite union of points and intervals whose endpoints are semialgebraic functions of (a, b). Point-type visits force integrality of differences of algebraic functions of b along curves (Theorem 2 shows all curves occur). Interval-type visits of shrinking length force Diophantine approximation of algebraic functions (Theorem 1 shows Roth occurs). We do not know an oracle reduction in the other direction.
