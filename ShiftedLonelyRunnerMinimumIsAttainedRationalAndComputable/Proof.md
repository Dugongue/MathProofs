# The shifted lonely-runner minimum Γ(n): attained, rational, computable

Status: written proof, not independently audited.

## 1. Definitions

Write ‖y‖ for the distance from y ∈ ℝ to the nearest integer, 𝕋 = ℝ/ℤ, and e(y) = exp(2πiy). On 𝕋ⁿ use the sup-metric d(x,y) = maxᵢ ‖xᵢ − yᵢ‖, and put

  f(x) = minᵢ ‖xᵢ‖  (x ∈ 𝕋ⁿ).

Since |‖a‖ − ‖b‖| ≤ ‖a − b‖, f is 1-Lipschitz for d.

A vector v ∈ ℤⁿ is *admissible* if vᵢ ≠ 0 for all i and vᵢ ≠ ±vⱼ for all i ≠ j. Distinct positive integer speeds are admissible.

For a closed subset X ⊆ 𝕋ⁿ and s ∈ 𝕋ⁿ put g(X,s) = max_{x∈X} f(s + x) and G(X) = min_s g(X,s) (both exist: f is continuous, X and 𝕋ⁿ compact, and s ↦ g(X,s) is 1-Lipschitz).

For v ∈ ℤⁿ∖{0} let C_v = {tv mod ℤⁿ : t ∈ ℝ}, a closed circle subgroup (t ↦ tv has period 1). Then for speeds v and shifts s,

  γ(v;s) = max_t minᵢ ‖sᵢ + vᵢt‖ = g(C_v, s),  γ^min(v) = G(C_v),

and Zhang's quantity is Γ(n) = inf { G(C_v) : v ∈ ℤⁿ_{>0} with distinct entries }.

Reflections. For a sign vector σ ∈ {±1}ⁿ, the map x ↦ σx preserves f, so g(σX, σs) = g(X,s) and G(σX) = G(X). Since C_{σv} = σC_v, and C_{kv} = C_v for k ≠ 0, the infimum defining Γ(n) may be taken over all admissible v ∈ ℤⁿ, and each admissible v may be replaced by the positive primitive vector (|vᵢ|)/gcd.

Lattices and subtori. For v ≠ 0 let L_v = {m ∈ ℤⁿ : m·v = 0}. A subgroup M ⊆ ℤⁿ is *saturated* if km ∈ M, k ≠ 0, implies m ∈ M. For saturated M put H_M = {x ∈ 𝕋ⁿ : e(m·x) = 1 for all m ∈ M}, a subtorus. H_{L_v} = C_v.

Let B_N = {m ∈ ℤⁿ : |m|_∞ ≤ N}. Let Bad = {eᵢ} ∪ {eᵢ − eⱼ, eᵢ + eⱼ : i < j}, a set of n² vectors. Then v is admissible iff Bad ∩ L_v = ∅.

## 2. Two lemmas

**Lemma 1 (Fourier density).** Let 0 < ε < 1/2 and N ≥ n ε^{−n−1}. Let v ∈ ℤⁿ be primitive, and let M ⊆ ℤⁿ be a saturated subgroup with L_v ∩ B_N ⊆ M. Then every x ∈ H_M lies within d-distance < ε of C_v.

*Proof.* Let Δ(y) = max(0, 1 − ‖y‖/ε) on 𝕋. It is (1/ε) times the self-convolution of the indicator of an arc of length ε, so its Fourier coefficients are Δ̂(0) = ε and Δ̂(k) = (1/ε)(sin(πkε)/(πk))² for k ≠ 0. All are ≥ 0, Σ_k Δ̂(k) = Δ(0) = 1, and Δ̂(k) ≤ 1/(π²εk²). Hence Σ_{|k|>N} Δ̂(k) ≤ 2/(π²εN).

Let Ψ(y) = ∏ᵢ Δ(yᵢ) on 𝕋ⁿ. Then Ψ̂(m) = ∏ᵢ Δ̂(mᵢ) ≥ 0, Σ_m Ψ̂(m) = 1, so the Fourier series of Ψ converges absolutely and uniformly, and Ψ(y) > 0 iff d(y,0) < ε.

Since v is primitive, t ↦ tv is a bijection from [0,1) onto C_v, and ∫₀¹ e(m·tv) dt equals 1 if m ∈ L_v and 0 otherwise. Therefore, for x ∈ 𝕋ⁿ,

  A(x) := ∫₀¹ Ψ(tv − x) dt = Σ_{m∈L_v} Ψ̂(m) e(−m·x).

Take x ∈ H_M. For m ∈ L_v ∩ B_N we have m ∈ M, so e(−m·x) = 1, and these terms contribute Σ_{m∈L_v∩B_N} Ψ̂(m) ≥ Ψ̂(0) = εⁿ. The remaining terms have |m|_∞ > N, so some |mᵢ| > N, and their absolute sum is at most

  Σᵢ (Σ_{|k|>N} Δ̂(k)) ∏_{j≠i} (Σ_k Δ̂(k)) ≤ 2n/(π²εN) ≤ 2εⁿ/π² < εⁿ.

So A(x) > 0, hence Ψ(tv − x) > 0 for some t, i.e. d(tv, x) < ε. ∎

**Lemma 2 (small admissible circles).** Let M ⊆ ℤⁿ be saturated with M ∩ Bad = ∅, and suppose M is spanned over ℚ by vectors of sup-norm ≤ N (M = 0 allowed). Then there is a positive admissible w ∈ ℤⁿ with C_w ⊆ H_M and |w|_∞ ≤ n³(√n·N)ⁿ.

*Proof.* Let r = rank M ≤ n − 1 (r = n is impossible: then M = ℤⁿ ∋ e₁). Choose independent u₁,…,u_r ∈ M with |u_j|_∞ ≤ N, forming the r×n matrix U. Then M = (row space of U) ∩ ℤⁿ, since M is saturated, and W := {w ∈ ℤⁿ : Uw = 0} is the set of w with C_w ⊆ H_M (as C_w ⊆ H_M iff M ⊆ L_w iff Uw = 0).

Choose r columns P with det U_P ≠ 0. For each of the d = n − r columns k ∉ P let w^{(k)} have k-th entry det U_P, p-th entry (p ∈ P) equal to minus the determinant of U_P with column p replaced by column k, and other entries 0. By Cramer's rule Uw^{(k)} = 0; by Hadamard each entry is ≤ (√r·N)^r in absolute value; and the w^{(k)} are linearly independent (each has a nonzero entry at its own k and zero at the other non-pivot columns), so they span ker U over ℚ.

For λ ∈ Bad, the linear form w ↦ λ·w vanishes on ker U iff λ lies in the row space of U, iff λ ∈ M (λ is integral and M is saturated). By hypothesis this does not happen. Hence each a ↦ λ·(Σ_k a_k w^{(k)}) is a nonzero linear form on ℚ^d, and the product P(a) of these n² forms is a nonzero polynomial of degree n². By the Combinatorial Nullstellensatz (Alon; or Schwartz–Zippel) there is a ∈ {0,1,…,n²}^d with P(a) ≠ 0. Then w' = Σ a_k w^{(k)} ∈ W has λ·w' ≠ 0 for all λ ∈ Bad, i.e. w' is admissible, and |w'|_∞ ≤ d·n²·(√r N)^r ≤ n³(√n N)ⁿ. Divide by the gcd and replace entries by absolute values; this is the w of the statement, except that C_w ⊆ H_M holds for w' and not necessarily for w. ∎

Remark on the last step. In the applications below we only use G(C_w) ≤ g(H_M, s) for suitable s; since G(C_{|w'|}) = G(C_{w'}) by the reflection invariance in §1 and C_{w'/gcd} = C_{w'}, we may and do work with w' and record the bound for the positive primitive representative w.

## 3. Theorems

**Theorem A (attainment).** For every n ≥ 1 there are distinct positive integer speeds w and shifts s* with γ(w;s*) = Γ(n). In particular Γ(n) = min_{v} γ^min(v), as written in Zhang's definition.

*Proof.* Choose admissible primitive v^{(k)} and s^{(k)} with g(C_{v^{(k)}}, s^{(k)}) → Γ(n). By compactness of 𝕋ⁿ and a diagonal argument over the countable set ℤⁿ, pass to a subsequence with s^{(k)} → s and, for each m ∈ ℤⁿ, membership m ∈ L_{v^{(k)}} eventually constant. Let L = {m : m ∈ L_{v^{(k)}} for all large k}. L is a subgroup (two members are eventually simultaneously in L_{v^{(k)}}), saturated (each L_{v^{(k)}} is), and L ∩ Bad = ∅ (no element of Bad is ever in L_{v^{(k)}}).

Fix 0 < ε < 1/2 and N ≥ nε^{−n−1}. The finite set B_N has eventually constant membership, so L_{v^{(k)}} ∩ B_N = L ∩ B_N ⊆ L for all large k. By Lemma 1 every x ∈ H_L is within ε of C_{v^{(k)}}. Let x* ∈ H_L attain g(H_L, s) and pick c ∈ C_{v^{(k)}} with d(c,x*) < ε. Then

  g(C_{v^{(k)}}, s^{(k)}) ≥ f(s^{(k)} + c) ≥ f(s + x*) − ε − d(s^{(k)}, s).

Letting k → ∞ and then ε → 0 gives Γ(n) ≥ g(H_L, s).

L is spanned over ℚ by finitely many of its vectors, so Lemma 2 applies to M = L and gives admissible w' with C_{w'} ⊆ H_L. Hence Γ(n) ≤ G(C_{w'}) ≤ g(C_{w'}, s) ≤ g(H_L, s) ≤ Γ(n). All are equal, so the admissible speed vector w' with shift s attains Γ(n); passing to the positive primitive representative w (with the reflected shift) gives distinct positive integer speeds. ∎

**Theorem B (rationality).** Γ(n) ∈ ℚ, and it is attained with rational shifts s* ∈ (ℚ/ℤ)ⁿ. More generally γ^min(v) ∈ ℚ for every admissible v, attained at a rational shift.

*Proof.* Fix v. On the compact box (s,t) ∈ [0,1]ⁿ × [0,1], F(s,t) = minᵢ ‖sᵢ + vᵢt‖ is continuous and affine on each cell of the finite arrangement of rational hyperplanes sᵢ + vᵢt ∈ ½ℤ and (sᵢ + vᵢt) ± (sⱼ + vⱼt) ∈ ℤ (bounded ranges), with rational affine formulas. The hypograph {(s,t,y) : y ≤ F(s,t)} is therefore a finite union of rational polyhedra, and so is its projection {(s,y) : y ≤ max_t F(s,t)} = hypograph of g(C_v,·). Hence g(C_v,·) is a continuous piecewise-affine function on [0,1]ⁿ with finitely many rational pieces, and its minimum over the box is attained at a vertex of some piece: a rational point s*, with rational value. Apply this to the minimiser v = w of Theorem A. ∎

**Theorem C (approximate finite checking, unconditional).** Let 0 < ε < 1/2, N = ⌈nε^{−n−1}⌉ and B(n,ε) = n³(√n·N)ⁿ. For every n distinct positive integer speeds v there are n distinct positive integer speeds w with max wᵢ ≤ B(n,ε) and

  γ^min(w) ≤ γ^min(v) + ε.

Consequently Γ(n) ≥ min_{max wᵢ ≤ B(n,ε)} γ^min(w) − ε.

*Proof.* We may take v primitive. Let M be the saturation of the ℚ-span of L_v ∩ B_N. Then M ⊆ L_v (L_v is saturated), so M ∩ Bad = ∅, and L_v ∩ B_N ⊆ M. By Lemma 1 every point of H_M is within ε of C_v, so for every s, with x* attaining g(H_M,s),

  g(C_v, s) ≥ f(s + x*) − ε = g(H_M, s) − ε.

Lemma 2 gives admissible w' with C_{w'} ⊆ H_M and positive primitive representative w with |w|_∞ ≤ B(n,ε). Then g(C_{w'}, s) ≤ g(H_M, s) ≤ g(C_v, s) + ε for all s; minimising over s, G(C_w) = G(C_{w'}) ≤ G(C_v) + ε. ∎

**Corollary D (computability).** Γ(n) is a rational number and a computable real: with m_ε = min_{max wᵢ ≤ B(n,ε)} γ^min(w) one has m_ε − ε ≤ Γ(n) ≤ m_ε. (Rationality plus computability as a real does not by itself compute Γ(n) exactly, since its denominator is not bounded a priori.) Each γ^min(w) is computable exactly (Theorem B: it is the optimum of finitely many rational linear programs, or by Tarski–Seidenberg). Hence for rational c the relations Γ(n) < c and Γ(n) > c are both decidable whenever c ≠ Γ(n), and each is semi-decidable in general.

**Corollary E (quantitative counterexamples are small).** If Γ(n) < 1/(n+1) − η with η > 0, then a shifted lonely-runner counterexample with γ < 1/(n+1) exists with all speeds ≤ B(n,η/2). Contrapositively, a finite exact search over speeds ≤ B(n,η/2) that finds no configuration with γ^min < 1/(n+1) − η/2 proves Γ(n) ≥ 1/(n+1) − η.

*Proof.* Apply Theorem C with ε = η/2 to a configuration with γ^min(v) < 1/(n+1) − η. ∎

**What remains.** Since Γ(n) ≤ 1/(n+1) always (speeds 1,…,n with zero shifts give exactly 1/(n+1)), Zhang's Question 8.5 at a given n asks whether Γ(n) < 1/(n+1) or Γ(n) = 1/(n+1). Corollary D decides every comparison of Γ(n) with a rational except equality; equality at the conjectured threshold is exactly the case where an unconditional exact speed bound (as Malikiosis–Santos–Schymura prove for the unshifted conjecture and, conditionally on their Lonely Vector Problem, for the shifted one) would be needed. Theorem C replaces that condition by an ε of slack.

## 4. Remarks on the method

The only external ingredients are Fourier series on 𝕋ⁿ, Cramer's rule with Hadamard's inequality, and the Combinatorial Nullstellensatz. Theorem A is a compactness statement in the space of subtori (Chabauty topology), made concrete via Lemma 1; the limit object H_L may have dimension ≥ 2, and Lemma 2 shows every admissible subtorus contains an admissible circle, which is what keeps the minimum inside the class of distinct-speed configurations.
