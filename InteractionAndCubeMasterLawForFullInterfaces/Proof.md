# Proofs

Notation as in the README. M is a full interface. "pp" means positive-primitive. Parameters are allowed throughout.

## 1. Round-one inputs

From FullGateLawForExistentialUniversality:
- **Theorem D:** if μ_ℚ = 0, the pp-theory is decidable and pp-definable sets are finite unions of cosets.
- **Theorem F:** for full interfaces, μ_ℚ ≠ 0 ⇔ M pp-interprets a full integral gate ⇔ M is programmable ⇔ the pp-theory is undecidable.
- **Theorem T:** programmable ⇒ IP.

**Lemma 1.1 (the finite-quotient normal form; Theorem D, Steps 1–2).** If μ_ℚ = 0, there is N ≥ 1 such that every multi-additive F factors through ∏ A_{i_j}/NA_{i_j} and takes values in a finite subgroup T_F ≤ A_{i_0} of exponent dividing N.

## 2. Theorem M

### 2.1 (1) ⇔ (2) ⇔ (3)
This is Theorem F.

### 2.2 (1) ⇒ (4): stability
Let 𝒜 be the many-sorted *abelian structure* with the same sorts, the additions, the homomorphisms and the constants. Its theory is the theory of a module over a ring with several idempotents (one per sort), so it is stable (Baur–Monk pp-elimination; Ziegler for abelian structures). By Lemma 1.1, the graph of each F is

{(x̄, z) : z = F(x̄)} = ⋃_{ρ} ( {x̄ : x̄ ≡ ρ mod N} × {κ_F(ρ)} ),

where ρ runs over the finitely many residue vectors and κ_F(ρ) ∈ T_F are constants. The set {x : x ≡ ρ mod N} is the coset ρ̃ + NA, which is definable in 𝒜. So each F is 𝒜-definable with parameters. Hence M is a reduct of a definitional expansion of (𝒜, constants), and stability passes to reducts and to expansions by definable relations. ∎

### 2.3 (4) ⇒ (5) ⇒ (3)
Stable implies NIP. NIP implies not programmable, by Theorem T. ∎

### 2.4 (1) ⇒ (6) and (6) ⇒ (1)
(1) ⇒ (6) is Theorem D.

For (6) ⇒ (1), suppose μ_ℚ ≠ 0. Take F and a_1, …, a_r with F(a_1, …, a_r) of infinite order. Put f(x, y) = F(x, y, a_3, …, a_r), so v := f(a, b) has infinite order, where a = a_1 and b = a_2. The graph Γ = {(x, y, z) : z = f(x, y)} is pp-definable with parameters a_3, …, a_r. Suppose Γ = ⋃_{j ≤ J} (γ_j + H_j) with H_j subgroups.

The points π_t = (ta, tb, t²v), t ∈ ℤ, all lie in Γ. Infinitely many of them lie in one coset γ + H, so pick t_1, t_2, t_3 distinct among them. Then H contains h_{12} = π_{t_1} − π_{t_2} and h_{13} = π_{t_1} − π_{t_3}. With δ_{ij} = t_i − t_j,

δ_{13} h_{12} − δ_{12} h_{13} = (0, 0, [δ_{13}(t_1² − t_2²) − δ_{12}(t_1² − t_3²)] v) = (0, 0, δ_{12} δ_{13} (t_2 − t_3) v).

This is a nonzero element (0, 0, w) ∈ H with w = kv, k ≠ 0, of infinite order. So π_{t_1} + (0, 0, w) ∈ γ + H ⊆ Γ, i.e. f(t_1a, t_1b) = t_1²v + w. But the fibre of Γ over (t_1a, t_1b) is the single point t_1²v. This contradicts w ≠ 0. So Γ is not a finite union of cosets, and (6) fails. ∎

### 2.5 Remark: rectangularity is not a reading of μ_ℚ
Take the full interface (ℤ, ℤ, ℤ/2; F) with F(x, y) = xy mod 2. Here μ_ℚ = 0, so M is decidable and stable. But its graph is not rectangular. Read it as a binary relation between x and (y, z). The pairs (0, (1, 0)), (0, (0, 0)) and (1, (0, 0)) all lie in the graph, since F(0, 1) = F(0, 0) = F(1, 0) = 0. Rectangularity would then force (1, (1, 0)) into the graph, but F(1, 1) = 1. So the Mal'tsev-closure condition fails. Rectangularity is sufficient for non-programmability (round one) but not necessary, even on full interfaces.

### 2.6 Residue shadows: (1) ⇒ (8)
Assume μ_ℚ = 0. Let q be a prime with q ∤ N. Every T_F has exponent dividing N, so T_F = qT_F ⊆ qA_{i_0}, and F induces the zero map on residues. So M_q consists of F_q-vector spaces with additions, F_q-linear maps (additive maps between F_q-spaces are F_q-linear because q is prime), constants, and zero maps. Every pp-definable relation is an affine subspace. Satisfiability is decided by Gaussian elimination. The number of solutions is 0 or q^{dim}, also computed by Gaussian elimination. ∎

### 2.7 Residue shadows: not (1) ⇒ hard for almost all q
Assume F(a_1, …, a_r) = v has infinite order. Write A_{i_0} ≅ ℤ^s ⊕ T and v = (w, τ) with w ≠ 0. For every prime q not dividing all coordinates of w, v ∉ qA_{i_0}. So the induced map F_q on residues is nonzero, and β := F_q(·, ·, ā_3, …, ā_r) is a nonzero F_q-bilinear map U × V → W between residue sorts. Its graph is pp-definable in M_q with constants. Fix such q, and fix u_0, v_0 with β(u_0, v_0) ≠ 0.

Let g be a polymorphism of the template M_q (all relations and all constants) of prime arity p with p ≠ q and p > |M_q|.
- *Additivity.* g preserves the graph of + on each sort, so on U it satisfies g(x̄ + x̄′) = g(x̄) + g(x̄′). Hence g|_U(x_1, …, x_p) = Σ_i L_i(x_i) with L_i additive, hence F_q-linear, on U. The same holds on V and W.
- *Cyclic and idempotent.* If g is cyclic, all the L_i on a sort are equal to one map L. Preservation of constants gives g(c, …, c) = c, so pL = id, and L = p⁻¹·id since p is invertible mod q.
- *Bilinear graph.* Preservation of the graph of β gives β(g(x̄), g(ȳ)) = g(β(x_1, y_1), …, β(x_p, y_p)). Take x_1 = u_0, y_2 = v_0 and all other entries 0. The left side is p⁻² β(u_0, v_0) ≠ 0. The right side is p⁻¹ Σ_i β(x_i, y_i) = 0. Contradiction.

So M_q has no cyclic polymorphism of any prime arity p > |M_q| with p ≠ q. Taking p > max(q, |M_q|), it has none of any sufficiently large prime arity. By the cyclic-term theorem of Barto–Kozik, the idempotent polymorphism algebra then has no Taylor term. By Bulatov–Jeavons–Krokhin, CSP(M_q) is NP-complete. A Mal'tsev polymorphism would be a Taylor term, so there is none. By Bulatov–Dalmau, #CSP(M_q) is then #P-complete. (Multi-sorted templates reduce to one-sorted ones by taking the disjoint union with unary sort predicates. Polymorphisms then restrict sortwise, and the argument above is sortwise.) ∎

### 2.8 Closing the equivalence
- (1) ⇒ (8) ⇒ (7) by 2.6.
- If (1) fails, then by 2.7 CSP(M_q) is NP-complete for almost all q. So (7) implies P = NP, unless (1) holds. Hence (7) ⇒ (1) under P ≠ NP.
- The remaining implications are 2.1–2.4. ∎

## 3. Theorem C

(a) Write s_i = h_i + δ_i d_i with δ_i ∈ {0, 1}. The condition is Σ δ_i d_i = t − Σ h_i =: t′. All d_i lie in G[2] ≅ F₂^ρ, so a solution needs t′ ∈ G[2]. On G[2] the condition is a linear system over F₂ in the unknowns δ_i (because {0, 1} = F₂). Gaussian elimination decides it and counts solutions (2^{dim} or 0). G[2] and the coordinates are computed from a Smith form of G. ∎

(b) Reduce from positive 1-in-3 SAT (Schaefer). Take clauses C_1, …, C_r on variables z_1, …, z_n. Use G = (ℤ/m)^r with m ≥ 3, S_i = {0, d_i}, where d_i ∈ G is the indicator vector of the clauses that contain z_i, and t = (1, …, 1). In coordinate j the sum Σ δ_i (d_i)_j counts the true variables of C_j. It lies in {0, 1, 2, 3}. It is ≡ 1 (mod m) iff it equals 1, because m ≥ 3 rules out 4 and m + 1 ≥ 4. The reduction is parsimonious, so counting is #P-complete.

For ℤ/N in binary, use base-4 digit blocks. Set d_i = Σ_{j ∋ i} 4^j and N = 4^{r+1}. There are no carries, since each digit is ≤ 3.

For ℤ itself (the box), use the same weights without the modulus. ∎

**Remark (fixed groups).** Over a fixed finite group G, dynamic programming over the |G| partial sums decides and counts in polynomial time. Hardness therefore needs an unbounded group: unbounded exponent or unbounded rank, with differences of order ≥ 3.

## 4. Theorem P

Let K = ℚ(√b) and O = ℤ[√b]. Its discriminant is 4b, and its conductor f satisfies f² d_K = 4b, so every prime dividing f divides 2b. The primes p_i are odd and do not divide b, so they are prime to f. Ideals of O prime to f are invertible and factor uniquely into prime ideals. This is the classical correspondence with ideals of O_K prime to f, which preserves norms (see Cox's book, cited by name). Each p_i splits as p_iO = 𝔭_i 𝔭̄_i, with 𝔭_i ≠ 𝔭̄_i of norm p_i.

(⇒) Let x² − by² = a and α = x + y√b ∈ O. The ideal αO has norm |N(α)| = a, which is prime to f, so αO is invertible. By unique factorisation and squarefreeness of a, αO = ∏ 𝔮_i with 𝔮_i ∈ {𝔭_i, 𝔭̄_i}. Since N(α) = a > 0, α and its conjugate have the same sign, so ±α is totally positive and αO is trivial in Cl⁺(O). Now 𝔭_i𝔭̄_i = p_iO with p_i totally positive, so [𝔭̄_i] = −[𝔭_i] in Cl⁺(O). Setting ε_i = +1 if 𝔮_i = 𝔭_i and −1 otherwise gives Σ ε_i [𝔭_i] = 0.

(⇐) If ∏ 𝔮_i = βO with β ∈ O totally positive, then β = x + y√b with x, y ∈ ℤ (because O = ℤ[√b]). N(β) > 0, and |N(β)| = N(∏ 𝔮_i) = a, so x² − by² = a. ∎

*Consequences.*
- (i) If 2·Cl⁺(O) = 0, then −[𝔭_i] = [𝔭_i], so all sign choices give the same sum. One test remains.
- (ii) If 4·Cl⁺(O) = 0, the differences 2[𝔭_i] have order ≤ 2, and Theorem C(a) applies relative to the factorisation of a and discrete logarithms of the [𝔭_i] in Cl⁺(O).
- (iii) In PellTypeConicFamiliesAreNPHard the field Q(√(9^k + 2)) moves with the instance. The prime/conjugate choice encodes PARTITION in a cyclic quotient of order 3^{k−1}, so the differences have unbounded order ≥ 3. That is Theorem C(b) in a Galois cube. The source states the result modulo the announced ERH, which is used for prime sampling.
- (iv) For a fixed field, Cl⁺(O) and the relevant congruence quotients are fixed finite groups. By the remark after Theorem C, the cube part is then polynomial. What remains is factoring a and computing classes, which are group computations and not an order rung. Even for x² + y² = a, deciding solvability is not known to be easier than factoring, so this is "no cube hardness", not "in P". This matches the source's observation that the fundamental unit absorbs the congruences.
