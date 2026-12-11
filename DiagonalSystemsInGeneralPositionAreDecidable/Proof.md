# Diagonal systems in general position: definitions, statements, proofs

## 0. Setting

Fix k ≥ 2, R ≥ 1, s ≥ 1, and M = (a_{ij}) ∈ ℤ^{R×s} with nonzero columns λ_1,…,λ_s ∈ ℤ^R. For x ∈ ℤ^s write Mx^k = n for the system Σ_j a_{ij}x_j^k = n_i (1 ≤ i ≤ R). A solution is **strict** if every x_j ≠ 0. For B ⊆ {1,…,s} with |B| = R, Λ_B is the R×R matrix with columns λ_j (j ∈ B), and B is **nonsingular** if Δ_B := det Λ_B ≠ 0.

**Definition.** For an integer b ≥ 1, M is **b-blocked** if there are b pairwise disjoint nonsingular sets B_1,…,B_b. M is **k-spread** if it is (2k+1)-blocked. Being b-blocked is decidable by finite search.

**Mean-value input MV(t)** (t even, t ≥ 2k). For every C ≥ 1 and ε > 0, uniformly for intervals I ⊆ [−CP, CP], ∫_0^1 |Σ_{x∈I} e(γx^k)|^t dγ ≪ P^{t−k+ε}. As in the companion package DiagonalPaddingDichotomyForHilbertsTenthProblem, §0, the following cases are known.
- t = 2k, k ≥ 3: from Hexagon 2612.01182, Theorem 4.3, under weak Bombieri–Lang over ℚ. We use the qualitative Bombieri–Lang theorem announced by Alpöge et al., as in Hexagon 2612.01182.
- t = 4, k = 2: unconditional.
- t = 2^k (Hua) and t = k(k+1) (Vinogradov mean value theorem): unconditional.

**Standing hypothesis H(t).** MV(t) holds and M is (t+1)-blocked. With t = 2k this says that M is k-spread. In every case t+1 ≥ 2k+1, so M is also k-spread.

Weyl sums: f_I(γ) = Σ_{x∈I∩ℤ} e(γx^k). Gauss sums: S(q,c) = Σ_{x mod q} e(cx^k/q). For n ∈ ℤ^R and q ≥ 1,

  A_n(q) = q^{−s} Σ_{b mod q, gcd(b_1,…,b_R,q)=1} Π_{j=1}^s S(q, λ_j·b) · e(−n·b/q).

## 1. The singular series

**Lemma 1.1.** Let B be nonsingular and q ≥ 1. The map b ↦ c = Λ_B^T b on (ℤ/q)^R has fibres of size at most |Δ_B|. If gcd(b,q) = 1, then gcd(c_1,…,c_R,q) divides Δ_B.

*Proof.* The kernel of an integer matrix with Smith invariants d_1,…,d_R acting on (ℤ/q)^R has order Π gcd(d_i,q) ≤ Π d_i = |Δ_B|. If p^e divides q and every c_i, then adj(Λ_B^T)c = Δ_B b ≡ 0 (mod p^e). Some b_i is a unit mod p, so p^e | Δ_B. ∎

**Theorem 1 (block bound).** If M is k-spread then |A_n(q)| ≤ C(M) τ(q)^R q^{−1−1/k} for all n, where τ is the divisor function and C(M) is computable from k and M.

*Proof.* Put g_j(b) = |q^{−1}S(q, λ_j·b)| ≤ 1. Reducing the fraction and using Vaughan's Theorem 4.2 gives g_j(b) ≤ C_k e^{−1/k} with e = q/(q, λ_j·b). Bound the columns outside B_1 ∪ … ∪ B_{2k+1} by 1, and put G_i(b) = Π_{j∈B_i} g_j(b). Hölder with 2k+1 factors gives

  |A_n(q)| ≤ Σ_{b prim} Π_i G_i(b) ≤ Π_i (Σ_{b prim} G_i(b)^{2k+1})^{1/(2k+1)}.

Fix i and put B = B_i, Δ = |Δ_B|. By Lemma 1.1,

  Σ_{b prim} G_i(b)^{2k+1} ≤ Δ · Σ_{c mod q : gcd(c,q) | Δ} Π_{l=1}^R C_k^{2k+1} e_l^{−2−1/k},  e_l = q/(q, c_l).

For given divisors e_1,…,e_R of q there are at most Π e_l vectors c, and lcm(e_l) = q/gcd(c,q) ≥ q/Δ, so Π e_l ≥ q/Δ. Hence the sum is at most Δ C_k^{(2k+1)R} τ(q)^R (q/Δ)^{−1−1/k}. Take the product over the 2k+1 blocks. ∎

**Corollary 1.2.** 𝔖(n) = Σ_q A_n(q) converges absolutely, with Σ_{q>Q} |A_n(q)| ≪ Q^{−1/k+ε}. It equals Π_p σ_p(n), where σ_p(n) = Σ_{t≥0} A_n(p^t) = lim_t p^{t(R−s)} #{x mod p^t : Mx^k ≡ n}. There is a computable p_1(M) with Σ_{t≥1} |A_n(p^t)| ≤ 1/2 for every p > p_1(M) and every n. Put S(M) = {p ≤ p_1(M)}. If σ_p(n) > 0 for all p ∈ S(M), then 𝔖(n) > 0.

*Proof.* The bound Σ_{t≥1} C(M)(t+1)^R p^{−t(1+1/k)} ≤ C'(M) p^{−1−1/k} defines p_1. The Euler product and the density formula are the standard multiplicativity (Vaughan, Lemmas 2.11–2.12; for systems the proof is the same, using the Chinese remainder theorem on (ℤ/q)^R). For p > p_1, σ_p(n) ≥ 1/2, and Σ_p p^{−1−1/k} < ∞, so the product over p ∉ S(M) is positive. ∎

**Lemma 1.3.** If x ∈ ℤ_p^s is a strict solution of Mx^k = n, then σ_p(n) > 0.

*Proof.* The Jacobian has columns k x_j^{k−1} λ_j. All of them are nonzero multiples of the λ_j, which span ℚ_p^R because M has a nonsingular block. So the Jacobian has rank R, and the multivariable Hensel lemma gives ≫ p^{t(s−R)} solutions mod p^t. ∎

## 2. Arcs

Fix 0 < δ < 1/(2R+3) and Q = P^δ. The major arcs 𝔐 are the boxes ‖α − b/q‖_∞ ≤ QP^{−k} in 𝕋^R = (ℝ/ℤ)^R, with q ≤ Q and gcd(b,q) = 1. For large P they are disjoint, and their total measure is ≪ Q^{2R+1}P^{−kR}. Let 𝔪 = 𝕋^R \ 𝔐.

**Lemma 2.1.** Let B be nonsingular, C_B = max(|Δ_B|, R‖adj Λ_B‖_∞, 1) and Q' = (Q/C_B)^{1/R}. If α ∈ 𝔪, then some j ∈ B has the following property: γ_j = λ_j·α has no approximation |q_jγ_j − c_j| ≤ Q'P^{−k} with 1 ≤ q_j ≤ Q'.

*Proof.* Suppose every j ∈ B has such an approximation, and put q = Π_{j∈B} q_j ≤ Q'^R. Then Λ_B^T(qα) = m + η with m ∈ ℤ^R and ‖η‖_∞ ≤ Q'^RP^{−k}. Applying adj Λ_B^T gives α = adj(Λ_B^T)m/(Δ_Bq) + adj(Λ_B^T)η/(Δ_Bq). The denominator is at most |Δ_B|Q'^R ≤ Q, and the distance is at most R‖adj‖Q'^RP^{−k} ≤ QP^{−k}, so α ∈ 𝔐. ∎

For that j, Dirichlet's theorem gives Q' < q_j ≤ P^k/Q', and Weyl's inequality gives |f_I(γ_j)| ≪ P^{1−ρ} for any interval I of length ≍ P, with ρ = 2^{−k}δ/R.

## 3. The asymptotic formula

**Theorem 2.** Assume H(t). Let ξ ∈ ℝ^s be a strict real zero of the homogeneous system (Mξ^k = 0, all ξ_j ≠ 0). Put η = min|ξ_j|/2 and B(ξ) = Π_j [ξ_j − η, ξ_j + η]. For n ∈ ℤ^R let N_n(P) = #{x ∈ ℤ^s ∩ P·B(ξ) : Mx^k = n}. Then

  N_n(P) = 𝔖(n) · J · P^{s−kR} + o(P^{s−kR})  (P → ∞),

with J = J(M,ξ) > 0. Every point counted is a strict solution.

*Proof.* Let I_j = P[ξ_j − η, ξ_j + η] ⊆ [−CP, CP] and f_j = f_{I_j}. Then N_n(P) = ∫_{𝕋^R} Π_j f_j(λ_j·α) e(−n·α) dα.

*Minor arcs.* Let B_0, B_1, …, B_t be disjoint nonsingular sets. By Lemma 2.1 and Weyl, sup_{α∈𝔪} Π_{j∈B_0} |f_j(λ_j·α)| ≪ P^{R−ρ}. For the other blocks put G_i = Π_{j∈B_i} |f_j(λ_j·α)|. Hölder gives ∫_{𝕋^R} Π_{i=1}^t G_i ≤ Π_i (∫ G_i^t)^{1/t}. The map α ↦ Λ_{B_i}^T α is a surjective endomorphism of 𝕋^R and pushes Haar measure to Haar measure, so

  ∫_{𝕋^R} G_i^t dα = Π_{j∈B_i} ∫_0^1 |f_j(γ)|^t dγ ≪ P^{R(t−k)+ε}.

The remaining s − (t+1)R columns are bounded by O(P) each. In total, ∫_𝔪 ≪ P^{s−(t+1)R} · P^{R−ρ} · P^{R(t−k)+ε} = o(P^{s−kR}).

*Major arcs.* On the arc about b/q, Vaughan's Theorem 4.1 applies to each interval as a difference of initial segments and to λ_j·b/q after reduction. It gives f_j(λ_j·α) = q^{−1}S(q, λ_j·b) v_j(λ_j·β) + O(P^{δ+ε}), with v_j(θ) = ∫_{I_j} e(θu^k) du. Replacing the product by the product of main terms costs O(P^{s−1+δ+ε}) pointwise, hence O(P^{s−kR−1+(2R+2)δ+ε}) = o(P^{s−kR}) over 𝔐. The main terms give Σ_{q≤Q} A_n(q) · P^{s−kR} ∫_{‖φ‖≤Q} Π_j w_j(λ_j·φ) e(−n·φ/P^k) dφ, with w_j(θ) = ∫_{ξ_j−η}^{ξ_j+η} e(θu^k) du and |w_j(θ)| ≤ c_j min(1, |θ|^{−1}) by the first-derivative test (the interval avoids 0). The φ-integral converges absolutely over ℝ^R. Use two nonsingular blocks and Cauchy–Schwarz: ∫ Π_{j∈B} min(1, |λ_j·φ|^{−2}) dφ = |Δ_B|^{−1} (∫_ℝ min(1,u^{−2}) du)^R. By dominated convergence it tends to J = ∫_{ℝ^R} Π_j w_j(λ_j·φ) dφ. Corollary 1.2 completes the singular series.

*J > 0.* J = lim_{ε→0} (2ε)^{−R} vol{u ∈ B(ξ) : |(Mu^k)_i| < ε for all i}. At ξ the Jacobian has rank R (Lemma 1.3, with real coordinates), so {Mu^k = 0} is a smooth submanifold of codimension R through the interior point ξ. The coarea formula gives a positive limit. ∎

## 4. Strict Hasse principle and decidability

**Theorem 3.** Assume H(t), and let ξ be a strict real zero of the homogeneous system. For n ∈ ℤ^R the following are equivalent: (i) Mx^k = n has a strict integer solution; (ii) it has a strict ℤ_p-solution for every prime p; (iii) it has a strict ℤ_p-solution for every p ∈ S(M).

*Proof.* (i) ⇒ (ii) ⇒ (iii) is trivial. Assume (iii). By Lemma 1.3 and Corollary 1.2, 𝔖(n) > 0. By Theorem 2, N_n(P) > 0 for large P, and the solutions counted are strict. ∎

**Lemma 4.1.** (a) If k is odd and M is 2-blocked, then the homogeneous system has a strict real zero. (b) If k is even, a strict real zero exists iff ker M contains a vector with all coordinates positive. By Stiemke's theorem this holds iff no c ∈ ℝ^R has c^TM ≥ 0 with c^TM ≠ 0, which is a linear programming test.

*Proof.* (a) Suppose some coordinate y_j vanished on ker M. Then e_j = c^TM for some c, so c·λ_l = 0 for all l ≠ j. Some block avoids j and spans ℝ^R, so c = 0, a contradiction. Hence each {y_j = 0} ∩ ker M is a proper subspace, a generic y ∈ ker M has all coordinates nonzero, and ξ_j = y_j^{1/k} (real odd roots) works. (b) For even k, y = ξ^k is a positive vector in ker M, and conversely ξ_j = y_j^{1/k}. ∎

**Theorem 4 (decidability).** Let 𝒞_k be the class of pairs (M,n) with M k-spread and, for even k, ker M ∩ ℝ^s_{>0} ≠ ∅. Membership in 𝒞_k is decidable. Strict integral solvability of Mx^k = n is decidable on 𝒞_k:
- for k = 2, unconditionally;
- for k ≥ 3, under the announced Bombieri–Lang theorem, via MV(2k);
- unconditionally on the subclass where M is (2^k+1)-blocked or (k(k+1)+1)-blocked.

*Proof.* Compute S(M). For each p ∈ S(M), decide the sentence ∃x ∈ ℤ_p^s (Mx^k = n ∧ Π_j x_j ≠ 0) over ℚ_p (Ax–Kochen, Ershov). Answer "yes" iff all of these hold. This is correct by Theorem 3 and Lemma 4.1. ∎

**Remark (the Büchi contrast).** Büchi's problem, which holds under Bombieri–Lang by Vojta's theorem, would make systems of diagonal quadratic equations undecidable in general through Büchi's reduction. Those systems are sparse, with few variables per equation; we have not computed their block structure. Theorem 4 shows that no undecidable family of *strict* problems can lie in 𝒞_2, the 2-spread matrices whose kernel contains a positive vector. Converting plain solvability into strict solvability while keeping spread is the obstacle recorded as open question 1 in the README.

## 5. Thresholds

| k | blocks needed, announced input | blocks needed, unconditional |
|---|---|---|
| 2 | 5 | 5 |
| 3 | 7 | 9 |
| 4 | 9 | 17 |
| k large | 2k+1 | k(k+1)+1 |

For example, with R = 2 and k = 4 the announced input needs 18 suitably placed variables, and the unconditional argument here needs 34.
