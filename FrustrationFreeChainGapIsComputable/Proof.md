# The spectral gap of a frustration-free spin chain is a computable real

Written proof, not independently audited.

## 0. Setting

Fix a local dimension d ≥ 2. A *bond operator* is a positive semidefinite h on ℂ^d ⊗ ℂ^d, h ≠ 0. On the open chain of m sites, (ℂ^d)^{⊗m}, put h_k = h acting on sites k, k+1 (k = 1, …, m−1) and

  H_m = Σ_{k=1}^{m−1} h_k .

For a positive semidefinite matrix A ≠ 0 let **ε(A)** be its smallest *nonzero* eigenvalue. Then

  A² ≥ γ A  ⇔  γ ≤ ε(A)                                                    (0.1)

(both sides are diagonal in an eigenbasis of A; on ker A both vanish). Write ε_m = ε(H_m), and

  **Δ(h) = inf_{m ≥ 2} ε_m**,  e_n = min_{2 ≤ k ≤ n} ε_k  (n ≥ 2).

By (0.1), Δ(h) > 0 iff there is γ > 0 with H_m² ≥ γ H_m for all m. If the chain is frustration-free at every length (ker H_m ≠ 0 for all m; the minimum energy is 0 because h ≥ 0), then ε_m is the spectral gap of H_m above its ground space and Δ(h) is the open-boundary thermodynamic gap. "Gapped" means Δ(h) > 0, "gapless" means Δ(h) = 0.

Input convention: the entries of h are algebraic numbers, each given by its minimal polynomial over ℚ and an isolating rectangle. This is the convention of Bausch–Cubitt–Lucia–Pérez-García (BCLP, arXiv:1810.01858) and of Shiraishi (arXiv:2611.07337). Every statement below also holds for non-translation-invariant chains (h_k depending on k) where this is said.

Two elementary facts are used throughout.

**(F1)** If A, B ≥ 0 commute, then AB = A^{1/2} B A^{1/2} ≥ 0.

**(F2)** If 0 ≤ h and ‖h‖ ≤ κ, then h² ≤ κ h. For a projection, h² = h.

## 1. A finite-size criterion for open chains (Knabe's argument, zero-padded)

**Theorem 1.** Let h_1, …, h_N be positive semidefinite operators on a finite-dimensional Hilbert space with h_k² ≤ κ h_k for all k and h_p h_q = h_q h_p whenever |p − q| ≥ 2. Put H = Σ_k h_k. Fix an integer n ≥ 3 and let N' = n − 1. For every integer j set W_j = {j, j+1, …, j+N'−1} ∩ {1, …, N} and h_{W} = Σ_{k ∈ W} h_k. Suppose ε > 0 satisfies h_{W_j}² ≥ ε h_{W_j} for every j with W_j ≠ ∅. Then

  H² ≥ ((n−1) ε − κ)/(n−2) · H.

*Proof.* For p ≠ q put X_{pq} = h_p h_q + h_q h_p. For |p − q| ≥ 2 the operators commute, so X_{pq} = 2 h_p h_q ≥ 0 by (F1). Expanding,

  H² = Σ_k h_k² + Σ_{k} X_{k,k+1} + Σ_{p<q, q−p ≥ 2} X_{pq} .                    (1.1)

The same expansion holds for each h_{W_j}. The windows W_j with W_j ≠ ∅ are those with 2 − N' ≤ j ≤ N. For each such j, h_{W_j} is the sum of the h_k with k in a set of consecutive integers. A fixed bond k lies in exactly N' of them (j = k − N' + 1, …, k). A fixed pair p < q with q − p = δ < N' lies in exactly N' − δ of them, and a pair with δ ≥ N' lies in none. Summing the expansions:

  Σ_j h_{W_j}² = N' Σ_k h_k² + (N'−1) Σ_k X_{k,k+1} + Σ_{p<q, δ ≥ 2} max(N'−δ, 0) X_{pq} .

Each X_{pq} with δ ≥ 2 is ≥ 0 and has coefficient at most N' − 2. Hence

  Σ_j h_{W_j}² ≤ N' Σ_k h_k² + (N'−1) Σ_k X_{k,k+1} + (N'−2) Σ_{δ≥2} X_{pq} .

Multiply (1.1) by N' − 1 and use X_{pq} ≥ 0 again:

  (N'−1) H² ≥ (N'−1) Σ_k h_k² + (N'−1) Σ_k X_{k,k+1} + (N'−2) Σ_{δ≥2} X_{pq}
       ≥ Σ_j h_{W_j}² − Σ_k h_k²
       ≥ ε Σ_j h_{W_j} − κ H = ε N' H − κ H ,

since Σ_j h_{W_j} = N' H, each bond lying in N' windows, and Σ_k h_k² ≤ κ H by (F2). Divide by N' − 1 = n − 2. ∎

For projections, κ = 1 and the threshold is ε > 1/(n−1). This is Knabe's threshold (J. Stat. Phys. 52 (1988) 627). What zero-padding adds is that the windows hanging off the ends are themselves open chains of fewer sites, so no boundary term is needed.

## 2. Computability of Δ

**Theorem 2.** Let h be a bond operator with algebraic entries and κ ≥ ‖h‖. For every n ≥ 3,

  e_n − κ/(n−2) ≤ e_n − (κ − e_n)/(n−2) ≤ Δ(h) ≤ e_n .

Consequently Δ(h) is a computable real, uniformly in (d, h): from h and s one computes a rational q with |q − Δ(h)| ≤ 2^{−s}.

*Proof.* Δ ≤ e_n holds by definition. Fix n and m ≥ 2, and apply Theorem 1 to H_m with κ = ‖h‖ and ε = e_n. Each nonempty window W_j is a set of k − 1 consecutive bonds of the m-site chain with k ≤ n, so h_{W_j} is unitarily equivalent to H_k ⊗ 1. If k ≥ 2 then ε(h_{W_j}) = ε_k ≥ e_n, and (0.1) gives h_{W_j}² ≥ e_n h_{W_j}. (For a single bond, k = 2, ε_2 = ε(h).) So H_m² ≥ L_n H_m with L_n = ((n−1)e_n − κ)/(n−2). If L_n > 0 then ε_m ≥ L_n by (0.1). If L_n ≤ 0 then ε_m > 0 ≥ L_n trivially. Either way Δ ≥ L_n = e_n − (κ − e_n)/(n−2). Also e_n ≤ ε_2 = ε(h) ≤ ‖h‖ ≤ κ, which gives the first inequality.

Computability. κ is computable: take a rational upper bound of the trace, which is ≥ ‖h‖ because h ≥ 0. Each H_k is an explicit d^k × d^k matrix with algebraic entries, so its characteristic polynomial has algebraic coefficients, computable exactly. Its eigenvalues are real algebraic. Isolating them exactly (Sturm sequences over a real-closed field, or Tarski–Seidenberg) decides which are zero and approximates the smallest nonzero one to any precision. So e_n can be approximated to any precision. Given s, choose n with κ/(n−2) ≤ 2^{−s−1} and output an approximation of e_n − κ/(2(n−2)) within 2^{−s−1}. ∎

The modulus κ/(n−2) is explicit and does not depend on d or on h beyond κ. The cost is d^n-dimensional linear algebra.

**Corollary 2.1 (Σ⁰₁ gapped side, Π⁰₁ gapless side).** Δ(h) > 0 iff there is n ≥ 3 with (n−1) e_n > κ. In particular, for projector interactions (κ = 1), Δ(h) > 0 iff there is n ≥ 3 with e_n > 1/(n−1). Each instance of the bracket is decidable. Hence {h : Δ(h) > 0} is c.e. and {h : Δ(h) = 0} is co-c.e., uniformly in d.

*Proof.* (⇐) is Theorem 2: L_n > 0. (⇒) e_n ≥ Δ > 0 for every n, so (n−1) e_n ≥ (n−1)Δ > κ once n > 1 + κ/Δ. Deciding "e_n > r" for rational r means deciding whether some H_k with k ≤ n has an eigenvalue in (0, r], which is exact real-algebraic arithmetic. ∎

**Corollary 2.2 (every promise gap problem is decidable).** Let 0 ≤ a < b be rationals. There is an algorithm, uniform in d, which on input h with the promise "Δ(h) ≤ a or Δ(h) ≥ b" decides which case holds. In particular the promise problem "gapped with Δ ≥ g₀ versus gapless", with any rational g₀ > 0, is decidable for frustration-free translation-invariant nearest-neighbour open chains in every local dimension.

*Proof.* Compute q with |q − Δ| < (b − a)/2 and compare q with (a + b)/2. ∎

**Corollary 2.3 (general positive interactions).** Let P be the support projection of h and λ⁺ = ε(h). Then λ⁺ P ≤ h ≤ ‖h‖ P bond by bond, so λ⁺ H_m(P) ≤ H_m(h) ≤ ‖h‖ H_m(P). Both have the same kernel, ∩_k ker P_k. By the min–max principle on the orthogonal complement of that common kernel, λ⁺ ε_m(P) ≤ ε_m(h) ≤ ‖h‖ ε_m(P). So Δ(h) > 0 ⇔ Δ(P) > 0, and P is computable from h.

### Contrast (the frustration wall)

BCLP construct, in local dimension d large but fixed, translation-invariant nearest-neighbour chains with algebraic entries. They show the promise problem "gapped (unique ground state, gap ≥ 1 at all sizes) versus gapless" is undecidable: gapped is equivalent to non-halting of a universal machine. Their Hamiltonians are frustrated. Corollary 2.2 shows the frustrated character is forced, at least for open boundary conditions: on frustration-free open chains, every gap promise problem is decidable, and the gap itself is a computable real with an explicit modulus. The arithmetic level also flips. In BCLP the gapped side is Π⁰₁-hard. In the frustration-free case it is Σ⁰₁ (Corollary 2.1).

## 3. Frustration-freeness at every length is decidable for each fixed d

**Theorem 3.** For each d there is L(d) such that, for every bond operator h ≥ 0 on ℂ^d ⊗ ℂ^d: ker H_m ≠ 0 for all m ≥ 2 iff ker H_{L(d)} ≠ 0. Hence, for each fixed d, "frustration-free at every length" is decidable. The algorithm depends on d non-uniformly.

*Proof.* Monotonicity first. If 0 ≠ ψ ∈ ker H_{m+1}, write ψ = Σ_b φ_b ⊗ |b⟩ along the last site. For k ≤ m − 1, h_k acts on the first m sites only, and ⟨ψ, h_k ψ⟩ = 0 with h_k ≥ 0 gives h_k ψ = 0, hence h_k φ_b = 0 for every b. Some φ_b ≠ 0, so ker H_m ≠ 0.

Next, ker H_m ≠ 0 iff H_m is singular iff det H_m = 0. Here det H_m is a real polynomial in the real and imaginary parts of the entries of h. So Z_m = {h ≥ 0 : ker H_m ≠ 0} is the intersection of the semialgebraic set {h ≥ 0} with a real algebraic set V_m. Replace V_m by V'_m = V_2 ∩ … ∩ V_m. Then Z_m = {h ≥ 0} ∩ V'_m by monotonicity, and V'_2 ⊇ V'_3 ⊇ … is a descending chain of real algebraic sets. By Noetherianity of ℝ[x], it stabilizes at some L(d). Membership in Z_{L(d)} is decidable for algebraic h. ∎

This is the one-dimensional analogue of Shiraishi's Theorem 1 (arXiv:2611.07337, two-dimensional open boundary), with the same Hilbert-basis argument. As there, L(d) is not computed. Combining Theorems 2 and 3: for each fixed d, "frustration-free at every length and gapped" is c.e.

## 4. The sharp four-site criterion on open chains

**Input (Palomar entry PALOMAR-2026-12-04-000078, T. B. Hughes; Lean-verified at commit 9f57b00 of mathdiscoveries/optimal-frustration-free-gap-thresholds; declaration `FrustrationFreeGaps.optimal_four_site_local_sharp_bound`).** Let h₁, h₂, h₃ be orthogonal projections with h₁h₃ = h₃h₁. Suppose 1 − 1/√2 < ε ≤ 1 and (h₁+h₂+h₃)² ≥ ε(h₁+h₂+h₃). Then

  M(h₁,h₂,h₃) := ¼(h₁ + 2h₂ + h₃) + ½({h₁,h₂} + {h₂,h₃}) + {h₁,h₃} ≥ c*(ε) (h₁+h₂+h₃),

with c*(ε) = (3 − √(16(1−ε)² + 1))/8 ∈ (0, ¼].

*Fidelity check.* We read the Lean statement. `IsOrthoProj` means Hermitian and idempotent, `HasOperatorGap H γ` means (H·H − γH) is positive semidefinite, and `taperedTripleOp` is M as displayed. The hypotheses are exactly the ones listed. No translation invariance or RH-type assumption is involved. The registry ring theorems require m ≥ 5 and cyclic commutation. We use only the local inequality.

**Lemma 4 (two projections).** Let P, Q be orthogonal projections on a finite-dimensional space, 0 ≤ c' < 1, and (P+Q)² ≥ (1−c')(P+Q). If a, b ≥ 0 and ab ≥ c'², then {P,Q} + aP + bQ ≥ 0.

*Proof.* By Jordan's lemma (Halmos, "Two subspaces", 1969) the space is an orthogonal sum of P,Q-invariant subspaces of dimension 1 or 2. On a 1-dimensional one, P = p and Q = q with p, q ∈ {0,1}, and the operator is 2pq + ap + bq ≥ 0. On a 2-dimensional one, in a suitable basis P = [[1,0],[0,0]] and Q = [[u², us],[us, s²]] with u = cos θ, s = sin θ, θ ∈ (0, π/2). Here P+Q has eigenvalues 1 ± u > 0, so the hypothesis gives 1 − u ≥ 1 − c', that is u ≤ c'. The operator is [[2u² + a + bu², (1+b)us], [(1+b)us, bs²]]. Its diagonal entries are ≥ 0 and its determinant is

  s²[(2u² + a + bu²) b − (1+b)² u²] = s²(ab − u²) ≥ s²(c'² − u²) ≥ 0. ∎

(Hughes's Lean declaration `FrustrationFreeGaps.two_projector_weighted_posSemidef` is the case a = c't, b = c'/t.)

**Theorem 4 (open chains, no translation invariance).** Let h₁, …, h_N be orthogonal projections with h_p h_q = h_q h_p for |p−q| ≥ 2, and H = Σ h_k. Suppose:

- every interior triple satisfies (h_k+h_{k+1}+h_{k+2})² ≥ ε₄(h_k+h_{k+1}+h_{k+2}), for 1 ≤ k ≤ N−2;
- the two end pairs satisfy (h₁+h₂)² ≥ ε₃(h₁+h₂) and (h_{N−1}+h_N)² ≥ ε₃(h_{N−1}+h_N), when N ≥ 2;
- ε := min(ε₃, ε₄, 1) > 1 − 1/√2.

Then H² ≥ 3 c*(ε) H. In particular ε(H) ≥ 3c*(ε) > 0, uniformly in N.

*Proof.* Set h_k = 0 for k ∉ [1, N]. Since h_k² = h_k,

  H² = Σ_k h_k + Σ_k {h_k,h_{k+1}} + Σ_k {h_k,h_{k+2}} + Σ_{q−p ≥ 3} 2h_p h_q ,

and the last sum is ≥ 0 by (F1). Over all i ∈ ℤ, each h_k appears in Σ_i M(h_i,h_{i+1},h_{i+2}) with coefficient ¼ + ½ + ¼ = 1, each {h_k,h_{k+1}} with ½ + ½ = 1, and each {h_k,h_{k+2}} with 1. Hence H² ≥ Σ_i M_i. With c = c*(ε), we show M_i ≥ c(h_i + h_{i+1} + h_{i+2}) for every i. Summing then gives H² ≥ 3cH.

- Three nonzero entries: an interior triple. The gap inequality holds with ε ≤ ε₄ because the sum is ≥ 0, and ε > 1 − 1/√2, so the Palomar input applies.
- One nonzero entry: M = h/4 or h/2, and c ≤ ¼.
- Two nonzero entries: these are the end pairs. For (0, h₁, h₂), M − c(h₁+h₂) = ½[{h₁,h₂} + (1−2c)h₁ + (½−2c)h₂]. Apply Lemma 4 with c' = 1 − min(ε₃,1), a = 1 − 2c, b = ½ − 2c. Here c is the smaller root of 4c² − 3c + ½ − (1−ε)² = 0, so ab = (1−2c)(½−2c) = 4c² − 3c + ½ = (1−ε)² ≥ c'², and a, b ≥ 0 because c ≤ ¼. The pair (h_{N−1}, h_N, 0) is symmetric, with the coefficients ¼ and ½ swapped. ∎

**Proposition 5 (sharpness).** The threshold 1 − 1/√2 in Theorem 4 cannot be lowered. Take the spin-½ Heisenberg ferromagnet h = (1 − SWAP)/2, the projection onto the singlet. It has ε₄ = 1 − 1/√2 and ε₃ = ½, yet ε_m ≤ 1 − cos(π/m) → 0.

*Proof.* ε₄ = 1 − 1/√2 is the Lean-verified `heisenbergOpenFour_hasExactSpectralGap` of the same entry.

ε₃ = ½: H₃ commutes with total spin. On the spin-3/2 sector it vanishes (the symmetric subspace). The spin-½ sector consists of two copies of the 2-dimensional space where h₁, h₂ are rank-one projections onto singlets on sites (1,2) and (2,3). Their overlap is |⟨s₁₂, s₂₃⟩|² = ¼, so u = ½ and the eigenvalues are 1 ± ½.

Upper bound: in the one-magnon sector spanned by |x⟩ (x = 1..m, spin flipped at x), h_x acts on span{|x⟩, |x+1⟩} as ½[[1,−1],[−1,1]]. So H_m = ½ L_m, with L_m the path Laplacian. The vector f(x) = cos(π(x−½)/m) satisfies L_m f = (2 − 2cos(π/m)) f and Σ_x f(x) = 0. Hence f is orthogonal to ker H_m ∩ (one-magnon) = ℂ·Σ_x|x⟩, and also to every other S^z sector, so f ⟂ ker H_m. Therefore ε_m ≤ 1 − cos(π/m). ∎

The same example shows that Knabe's three-site threshold ½ = 1 − cos(π/3) is sharp (ε₃ = ½ and gapless). So the two levels known to be sharp are n = 3 (Knabe) and n = 4 (Hughes). Both equal 1 − cos(π/n), the Heisenberg open-chain gap. Gosset and Mozgunov (J. Math. Phys. 57 (2016) 091901, after their Theorem 3) used the same example for the lower bound.
