# Proofs

Status: informal, not independently audited.

## 0. Conventions and cited effectivity facts

E/ℚ is given by an integral Weierstrass equation. T = #E(ℚ)_tors. Ω = Ω_E is the real period of a minimal model, counted with the number of components of E(ℝ). c_p are the Tamagawa numbers. ĥ is the canonical height, normalised as in the BSD formula, with pairing ⟨P, Q⟩ = ĥ(P + Q) − ĥ(P) − ĥ(Q) halved as usual, so ⟨P, P⟩ = ĥ(P). Reg is the determinant of the Gram matrix of a basis of E(ℚ)/tors (Reg = 1 if the rank is 0). γ_r is Hermite's constant, with the computable bound γ_r ≤ r for r ≥ 1; set γ_0^0 = 1.

**BSD(E)** means:
- (a) rank E(ℚ) = ord_{s=1} L(E, s) =: r;
- (b) Ш(E/ℚ) is finite;
- (c) L^{(r)}(E, 1)/r! = Ω·Reg·#Ш·∏_p c_p / T².

A *computable real* is given by a program producing rational approximations within any requested 2^{-k}. "x = q", for a computable real x and a rational q, is Π⁰₁. "x ≠ q" is Σ⁰₁.

Cited by name and not reopened:

- **(F1) L-derivatives.** By modularity (Wiles, Taylor–Wiles, Breuil–Conrad–Diamond–Taylor), Λ(s) = N^{s/2}(2π)^{−s}Γ(s)L(E, s) is entire and Λ(s) = wΛ(2 − s), with conductor N and root number w computable from E (Tate's algorithm). The standard rapidly convergent series (Cremona, *Algorithms for modular elliptic curves*, the section on computing L^{(r)}(E, 1)) makes each L^{(k)}(E, 1) a computable real, uniformly in (E, k), with explicit tail bounds.
- **(F2) Local data.** Ω (AGM), the c_p (Tate's algorithm), the torsion subgroup (Lutz–Nagell, or reduction) and the Néron–Tate heights of given points (as computable reals) are computable.
- **(F3) Height difference.** Silverman's explicit bound (Math. Comp. 1990): |h(P) − ĥ(P)| ≤ C(E), with C(E) computable from the coefficients.
- **(F4) Descent.** For every n ≥ 2 the Selmer group Sel_n(E/ℚ) is computable as an explicit finite group, and so is the image of any given point under the Kummer map E(ℚ)/n → Sel_n. This is classical n-descent over ℚ(E[n]) (Cassels; Schaefer–Stoll; Cremona–Fisher–O'Neil–Simon–Stoll).
- **(F5) Division.** Given R ∈ E(ℚ) and a prime p, it is decidable whether R ∈ pE(ℚ). Solve [p]Q = R with the division polynomials and test for rational roots.

From (F4) applied with n = 2: **R(E)** := dim_{F₂} Sel₂ − dim_{F₂} E(ℚ)[2] is a computable upper bound for the rank.

## 1. Three lemmas

**Lemma 1 (computable height gap).** There is a computable rational μ(E) ∈ (0, 1] with ĥ(P) ≥ μ(E) for every non-torsion P ∈ E(ℚ).

*Proof.* By (F3), every P with ĥ(P) ≤ 1 has naive height h(P) ≤ 1 + C(E). This is a finite set, and it can be listed. For each non-torsion P in it, ĥ(P) > 0 is a computable real. Approximate it until a positive rational lower bound q_P appears; this terminates because ĥ(P) > 0. Put μ := min(1, min_P q_P). Points with ĥ(P) > 1 satisfy ĥ(P) > μ trivially. ∎

**Lemma 2 (lattice bounds).** Suppose rank E(ℚ) = r ≥ 1. Then:
- (a) Reg ≥ μ^r / γ_r^r;
- (b) there are r independent points P₁, …, P_r ∈ E(ℚ) with ĥ(P_i) ≤ γ_r^r·Reg / μ^{r−1}.

*Proof.* Λ = E(ℚ)/tors with the norm √ĥ is a lattice of covolume √Reg. Let λ₁ ≤ … ≤ λ_r be its successive minima, attained by independent P₁, …, P_r. Minkowski's second theorem gives λ₁⋯λ_r ≤ γ_r^{r/2}·√Reg. Every λ_i ≥ √μ by Lemma 1. Squaring gives (a): μ^r ≤ γ_r^r·Reg. For (b), λ_r² ≤ γ_r^r·Reg / ∏_{i<r} λ_i² ≤ γ_r^r·Reg/μ^{r−1}. ∎

**Lemma 3 (saturation).** Given independent P₁, …, P_r ∈ E(ℚ), there is a computable subgroup Sat(P) ⊂ E(ℚ) containing them, with the following property. If rank E(ℚ) = r, then Sat(P) + E(ℚ)_tors = E(ℚ).

*Proof.* Let Λ′ = ⟨P_i⟩. Its regulator Reg′ is a computable positive real. If rank E(ℚ) = r, then [Λ : Λ′]² = Reg′/Reg ≤ Reg′·γ_r^r/μ^r by Lemma 2(a). This gives a computable index bound I. For each prime p ≤ I, test by (F5) whether some combination Σa_iP_i + t, with 0 ≤ a_i < p, not all a_i zero, and t ∈ E(ℚ)_tors, lies in pE(ℚ). Each time one does, adjoin a p-th root and repeat. The index drops at each step, so this terminates. The result is p-saturated for every p ≤ I. When the rank is r it has index prime to every p ≤ I, and index ≤ I, so index 1 modulo torsion. (This is Siksek's saturation method.) ∎

## 2. Theorem 1

**Construction of Ψ(E).** Everything below is computed from E.

**Step 0.** Compute N, w, Ω, the c_p, T, μ = μ(E) (Lemma 1) and R = R(E). For 0 ≤ k ≤ R put

  ℓ_k := k!·Ω·∏c_p·μ^k / (γ_k^k·T²) > 0  (a computable positive real; replace it by a rational lower bound).

**Step 1 (analytic rank candidate).** For k = 0, 1, …, R compute an approximation a_k of L^{(k)}(E, 1) with |a_k − L^{(k)}(E, 1)| ≤ ℓ_k/4. Let r be the least k ≤ R with |a_k| > ℓ_k/2. If there is none, set Ψ(E) := ⊥ (false).

**Step 2 (generators).** If r ≥ 1, put

  U := (|a_r| + ℓ_r/4)·T² / (r!·Ω·∏c_p),  B := γ_r^r·U / μ^{r−1}.

List all P ∈ E(ℚ) with h(P) ≤ B + C(E). This is a finite set, and it contains every P with ĥ(P) ≤ B. Look for r independent points among them; independence of given points is decidable (a dependence is found by search, and independence by a positive lower bound for their regulator). If there are none, set Ψ(E) := ⊥. Otherwise let Γ := Sat(P₁, …, P_r) + E(ℚ)_tors (Lemma 3). If r = 0, let Γ := E(ℚ)_tors. Compute Reg_Γ (the regulator of Γ/tors; it is 1 if r = 0) and the computable real

  S := L^{(r)}(E, 1)·T² / (r!·Ω·∏c_p·Reg_Γ).

Let n be the integer nearest to an approximation of S within 1/4. If n ≤ 0, set Ψ(E) := ⊥.

**Step 3 (Ш at the primes of n).** For a prime p and k ≥ 1, let X_Γ(p^k) := #Sel_{p^k} / #(image of Γ in Sel_{p^k}). This is computable by (F4). For each prime p | n, with a = v_p(n), check X_Γ(p^a) = p^a and X_Γ(p^{a+1}) = p^a. If a check fails, set Ψ(E) := ⊥.

**Definition.** If Ψ(E) was not set to ⊥, then Ψ(E) is the conjunction

  (Ψ1) L^{(k)}(E, 1) = 0 for all k < r;
  (Ψ2) S = n;
  (Ψ3) X_Γ(p) = 1 for every prime p ∤ n.

(Ψ1) and (Ψ2) are finitely many equalities of computable reals with rationals, and (Ψ3) is a universal statement over primes with a computable matrix. So Ψ(E) is Π⁰₁, uniformly in E: there is a single computable predicate θ with Ψ(E) ⇔ ∀m θ(E, m).

**Claim A: Ψ(E) ⇒ BSD(E).**
- By (Ψ1) and Step 1, L^{(k)}(E,1) = 0 for k < r and |L^{(r)}(E,1)| ≥ |a_r| − ℓ_r/4 > ℓ_r/4 > 0. So ord_{s=1} L = r.
- Γ contains r independent points, so rank ≥ r.
- Pick a prime p ∤ n with E(ℚ)[p] = 0 (all but finitely many p). By (Ψ3) the image of Γ fills Sel_p. Since image(Γ) ⊂ E(ℚ)/p ⊂ Sel_p, we get E(ℚ)/p = image(Γ), which has F_p-dimension ≤ r. So rank ≤ r, and hence rank = r = ord. This is (a).
- Now Lemma 3 applies: Γ = E(ℚ), so X_Γ(p^k) = #Ш[p^k] and Reg_Γ = Reg.
- For p ∤ n, (Ψ3) says Ш[p] = 0, so Ш[p^∞] = 0. For p | n, Step 3 gives #Ш[p^{a+1}] = #Ш[p^a] = p^a. Then Ш[p^∞] = Ш[p^a]: if x ∈ Ш[p^{k+1}] with k ≥ a, then px ∈ Ш[p^k] = Ш[p^a], so x ∈ Ш[p^{a+1}] = Ш[p^a]; induct on k.
- So Ш is finite with #Ш = ∏_{p|n} p^{v_p(n)} = n. This is (b).
- (Ψ2) says S = n = #Ш with Reg_Γ = Reg, which is the formula (c). ∎

**Claim B: BSD(E) ⇒ Ψ(E).** Let r₀ = rank = ord. Then r₀ ≤ R.
- For k < r₀, L^{(k)}(E,1) = 0, so |a_k| ≤ ℓ_k/4: k is not selected.
- At k = r₀, (c) together with Lemma 2(a) and #Ш ≥ 1 gives |L^{(r₀)}(E,1)| ≥ r₀!·Ω·∏c_p·(μ^{r₀}/γ_{r₀}^{r₀})/T² = ℓ_{r₀}. So |a_{r₀}| ≥ 3ℓ_{r₀}/4: selected. Hence r = r₀, and (Ψ1) holds.
- By (c) with #Ш ≥ 1, Reg ≤ L^{(r)}(E,1)·T²/(r!Ω∏c_p) ≤ U. Lemma 2(b) then gives r independent points of height ≤ B, so Step 2 succeeds. Lemma 3 (rank = r) gives Γ = E(ℚ).
- Then S = #Ш, which is a positive integer, so n = #Ш and (Ψ2) holds.
- Step 3 and (Ψ3) are statements about the true Ш[p^k]. They hold because #Ш = n.
- So Ψ(E) holds. ∎

**Theorem 1.** {E : BSD(E)} is Π⁰₁ (co-c.e.), uniformly. "BSD(E) for every E/ℚ" ⇔ ∀E ∀m θ(E, m), a Π⁰₁ sentence. ∎

**Remark (where the self-bound enters).** Both directions use (c) only through #Ш ≥ 1. The formula gives two things: an upper bound on Reg (Step 2), and a lower bound on the first non-vanishing derivative (Step 1, through Lemma 2(a)). Without (c), Step 1 cannot tell a zero derivative from a small non-zero one, and Step 2 has no search bound.

## 3. Theorem 2 (weak BSD)

"rank ≥ k" is Σ⁰₁: search for k points and certify independence. "ord ≥ k" is Π⁰₁ (F1). Hence:

- "rank ≤ ord for all E" ⇔ ∀E ∀k (rank ≥ k → ord ≥ k). The matrix is ¬Σ⁰₁ ∨ Π⁰₁ = Π⁰₁, so the sentence is Π⁰₁.
- "ord ≤ rank for all E" ⇔ ∀E ∀k (ord ≥ k → rank ≥ k). The matrix is Σ⁰₁ ∨ Σ⁰₁ = Σ⁰₁, so the sentence is Π⁰₂.

**Two auxiliary bounds.** Suppose ρ is computable with Reg(E) ≤ ρ(E) for all E (a regulator upper bound, as in Lang's conjecture). Then the rank is computable. For each k ≤ R(E) we decide "rank ≥ k" by a bounded search: if rank = r′ ≥ k, the first k successive minima (Lemma 2(b) applied with r′) are k independent points of height ≤ max_{r′ ≤ R(E)} γ_{r′}^{r′}ρ(E)/μ^{r′−1}.

Suppose λ is computable with |L^{(r)}(E,1)| ≥ λ(E, r) > 0 whenever r = ord_{s=1}L(E,s) (a lower bound for the leading Taylor coefficient). Then the analytic rank is computable, by Step 1 of §2 with ℓ_k replaced by λ(E, k).

**Claim.** Weak BSD for all E/ℚ is Π⁰₁ if both ρ and λ exist. With only one of them it is Π⁰₂ at face value.

*Proof.* Suppose both exist. Let r(E) be the computable rank and o(E) the output of the λ-version of Step 1. Weak BSD for all E holds if and only if:
- ∀E [o(E) = r(E)], which is decidable for each E;
- and ∀E ∀k < o(E) [L^{(k)}(E,1) = 0], which is Π⁰₁.

For the second item: o(E) is the true order exactly when all lower derivatives vanish and L^{(o)}(E,1) ≠ 0. The non-vanishing is guaranteed by the selection threshold.

With ρ alone, "ord ≤ r(E)" remains Σ⁰₁. With λ alone, "rank ≥ o(E)" remains Σ⁰₁. In either case the sentence is ∀(Π⁰₁ ∧ Σ⁰₁) = Π⁰₂. ∎

Under full BSD, the formula itself provides ρ-type and λ-type bounds curve by curve: U and ℓ_r in §2. This is exactly why Theorem 1 reaches Π⁰₁. The announced statements (Alpöge, Dec 2026) provide height lower bounds but neither ρ nor λ (AnnouncedHeightLowerBoundsTorsionAndRanks, observation 2.1), so they do not lower weak BSD.


## 4. Theorem 3 (Diophantine form)

{(a, b) ∈ ℤ² : 4a³ + 27b² ≠ 0 and BSD fails for y² = x³ + ax + b} is c.e. by Theorem 1. By MRDP it is the projection of the integer zero set of a polynomial F₀. By Bhargava–Burungale, ℤ is Diophantine in ℚ. Substituting a Diophantine definition of ℤ for each integer variable turns F₀ into a system over ℚ, and the system into a single polynomial F (sum of squares). ∎

## 5. Theorem 4 (global function fields)

Let K be a global function field with constant field F_q, and E/K non-isotrivial (isotrivial curves are handled the same way, using the constant-curve case). We use:

- (G1) L(E/K, s) is a polynomial in q^{−s} with integer coefficients and computable degree (Grothendieck–Ogg–Shafarevich). Its coefficients are computable from point counts over finitely many extensions. So r := ord_{s=1} L and the leading coefficient L*(E) are computed exactly.
- (G2) Tate's inequality rank E(K) ≤ ord_{s=1} L (cited by name).
- (G3) Kato–Trihan (Invent. Math. 2003, main theorem, cited by name, not opened): if rank = ord, then Ш is finite and the BSD formula holds. (One finite ℓ-part suffices. Under rank = ord this is Tate/Milne for ℓ ≠ p, and Kato–Trihan in general.)
- (G4) The canonical height on E(K) takes values in (1/M)ℤ for a computable M: Shioda's height formula gives the denominators from the local fibre contributions. So μ := 1/M is a height gap. The periods and Tamagawa numbers in the function-field BSD formula are computable from a minimal model.

**Algorithm.** Compute r and L*. As in Step 2, the formula with #Ш ≥ 1 gives Reg ≤ U computable, hence B. Search the finitely many points of height ≤ B (Northcott over K) for r independent points.
- If found: rank ≥ r = ord ≥ rank by (G2), so rank = ord, and BSD(E) holds by (G3).
- If not found: BSD(E) would force them to exist (Lemma 2 verbatim, with μ = 1/M), so BSD(E) fails.

So BSD(E/K) is decidable. ∎

## 6. Theorem 5 (remark) and Theorem 6

For E over a number field K (or a modular abelian variety A_f/ℚ) we need three inputs:
- an L-function known to be entire with functional equation, so that the L^{(k)} at the centre are computable (modularity);
- computable Selmer groups;
- an explicit height-difference bound (Silverman, Zimmer for E over K; Manin–Zarhin type bounds for abelian varieties, cited by name).

Given these, Steps 0–3 go through word for word, with ℓ_k, U and B formed from the K-version of the formula.

Theorem 6: a Π⁰₁ sentence that is false has a false numerical instance θ(E, m). A sound theory containing Robinson arithmetic proves that instance false, hence refutes the sentence. So unprovability-and-unrefutability implies truth. ∎

## 7. What could be wrong

- (F1): uniform computability of L^{(k)}(E, 1) with *explicit* error bounds is standard, but we have not reopened the error analysis.
- Lemma 3: Siksek's saturation needs index bounds from Reg lower bounds. We use the crude Lemma 2(a) bound; any valid bound works.
- The normalisation of ĥ and Ω must match the formula exactly. A wrong factor 2 changes only the constants ℓ_k, U, B, not the argument. To be safe, replace ℓ_k by ℓ_k/2^k and U by 2^r·U.
