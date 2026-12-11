# Proofs belonging to the index

Status: informal, not independently audited. Everything else is proved in the packages listed in README §8.

## 1. Clone blindness

**Proposition 1.** Let R ∈ {ℤ, ℝ}, and let M_R = (R; Γ₊, Γ_×) with Γ₊, Γ_× the graphs of addition and multiplication. The polymorphism clone of M_R is {projections} ∪ {the constant 0}, in every arity. With the constants 0 and 1 added, it is the clone of projections. The pp-theory with parameters of M_ℤ is undecidable, and that of M_ℝ is decidable.

*Proof.* A polymorphism f: R^n → R preserves Γ₊ and Γ_×, so it is additive and multiplicative: a ring homomorphism from the product ring R^n to R, not necessarily unital. e = f(1, …, 1) satisfies e² = e, so e ∈ {0, 1}.
- If e = 0, then f(x) = f(x · 1) = f(x) e = 0, so f is the constant 0.
- If e = 1, f is a unital homomorphism and its kernel is a prime ideal of R^n. The prime ideals of a finite product are those of the form R × … × 𝔭 × … × R. So f factors through the projection to one coordinate i, followed by a unital ring endomorphism of R.
  - For R = ℤ the only one is the identity.
  - For R = ℝ an endomorphism maps squares to squares, hence preserves the order, hence fixes ℚ and is monotone. It is therefore the identity.

So f = π_i. Conversely, projections and 0 preserve both graphs. With the constants 0, 1 the constant 0 no longer preserves {1}. Undecidability for ℤ is DPRM. Decidability for ℝ is Tarski. ∎

**Corollary.** No invariant of the polymorphism clone determines decidability of pp-theories outside ω-categorical structures. This holds in particular for clone homomorphisms, height-1 identities and minion homomorphisms (both minions are essentially unary). Any master invariant must read the integral read-out, as μ_ℚ and the full gate do. For finite and ω-categorical structures the clone does determine pp-definability (Bodirsky–Nešetřil). The failure here is the known failure of that Galois connection in general; the point is the explicit pair with opposite decidability.

**Mal'tsev + IP is not sufficient.**
- (ℤ, +, |) is IP and non-rectangular, yet decidable (Lipshitz; round one).
- A pseudofinite field F of characteristic 0 with decidable theory (Ax) pp-defines the Mal'tsev operation x − y + z. It is IP (Duret: a PAC field that is not separably closed has IP). It is not programmable, because it is decidable.

## 2. Independent re-derivations (adversarial checks)

**2.1 Rank 2 + one addition (a1ab2e6 Theorem 2) for B = det on ℤ².** With constants e₁, e₂:
- the lines L₁ = {x : det(x, e₁) = 0} = ℤe₁ and L₂ = ℤe₂ are pp;
- with the addition on ℤ², the point (1, a) = e₁ + a e₂ and the point (b, c) = b e₁ + c e₂ are pp in a, b, c ∈ ℤ ≅ L_i;
- det((1, a), (b, c)) = c − ab, so the graph of multiplication is {(a, b, c) : det(e₁ + a e₂, b e₁ + c e₂) = 0}, which is pp;
- addition on the coordinate line is the addition of ℤ².

So (ℤ; +, ×) is pp-interpreted. This is Mal'cev's interpretation of ℤ in the Heisenberg group, whose commutator on G/Z is det. ∎

**2.2 Pell as a Galois cube (e980c7f Theorem P).** Let a = p₁⋯p_k with distinct odd split primes p_i ∤ b. Then p_i does not divide the conductor of ℤ[√b], and the primes above p_i are invertible.
- If x² − by² = a, then α = x + y√b has norm a > 0, so ±α is totally positive.
- (α) has norm a, so (α) = ∏ 𝔮_i with 𝔮_i ∈ {𝔭_i, 𝔭̄_i}.
- Since 𝔭_i 𝔭̄_i = (p_i) with p_i > 0, [𝔭̄_i] = −[𝔭_i] in Cl⁺.
- Conversely, a narrowly principal ∏ 𝔮_i has a totally positive generator of norm a.

If the exponent divides 4, write ε_i g_i = g_i − 2δ_i g_i. The condition becomes Σ δ_i (2 g_i) = Σ g_i, which is F₂-linear in the δ_i, inside 2G ⊆ G[2]. ∎

**2.3 Integral Plücker vectors (03c2f04).** Let p ∈ ℤ^{C(N,k)} be decomposable. Let L be the saturation in ℤ^N of the rational span. A ℤ-basis of L extends to a basis of ℤ^N, so the Plücker vector w of L is primitive. p = c w with c ∈ ℚ, and since p is integral and w primitive, c ∈ ℤ. Multiplying one basis vector by c gives an integer k × N matrix whose maximal minors are p. ∎

**2.4 The Mal'tsev operation in 64e0702.** Let R = graph of f: W → I, on the domain I ⊔ W, and let m_I(a, b, c) = c if a = b, a if b = c, a otherwise; its values are among its inputs. Define
- m_W(x, y, z) = z if x = y,
- m_W(x, y, z) = x if y = z,
- otherwise any element of f^{−1}(m_I(fx, fy, fz)). This set is non-empty, because the value is one of fx, fy, fz.

On mixed triples, set m to the first argument unless the Mal'tsev identities force otherwise. Then f(m_W(x, y, z)) = m_I(fx, fy, fz) in all cases, so R is preserved, and the identities hold by construction. ∎

**2.5 The residue clause of e980c7f Theorem M.** With all constants, polymorphisms are idempotent. Preserving the graphs of addition makes them additive: f = Σ L_i x_i with Σ L_i = 1. A cyclic polymorphism of prime arity p > |domain| (Barto–Kozik) has all L_i equal to p^{−1}, and p ≠ q. Preserving a multi-additive β then forces β(x_i, y_j) = 0 for i ≠ j, which contradicts β mod q ≠ 0. A Mal'tsev polymorphism is forced to be x − y + z, which fails for the same reason. Hence the shadow is NP-complete (Bulatov–Jeavons–Krokhin) and #P-complete (Bulatov–Dalmau) whenever β mod q ≠ 0. That holds for almost all q when β ⊗ ℚ ≠ 0. ∎

## 3. Status of the uniformity trap (a291363, Theorem A)

Theorem A₀ is a correct recursion-theorem argument. For curves it says: if a computable family of genus-g curves had point counts |C_{b(e)}(F)| = |W_e| for all finite W_e, then ranks would be computably unbounded along b. No such family is known. If the point sets of curves of genus ≥ 2 are computable (effective Mordell), then g(e) = |C_{b(e)}(F)| would be computable with g(e) = |W_e| on finite W_e. The recursion theorem gives e₀ with W_{e₀} = {0, …, g(e₀)}, of size g(e₀) + 1, which is a contradiction. So no such family exists. The theorem is therefore a constraint on a hypothetical object. That is how the index lists it.
