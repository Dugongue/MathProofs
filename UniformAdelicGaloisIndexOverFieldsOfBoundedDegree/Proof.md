# Proofs

Conventions. E/K is an elliptic curve over a number field with [K:ℚ] ≤ d, without geometric CM. G = ρ_E(G_K) ⊆ GL₂(Ẑ). For a set of primes T, ℤ_T = ∏_{ℓ∈T} ℤ_ℓ and G_T is the image of G in GL₂(ℤ_T). U_n = ker(GL₂(ℤ_T) → GL₂(ℤ_T/n)). For an open H ⊆ GL₂(ℤ_T) with −1 ∈ H, X_H is the modular curve over F_H = (fixed field of det H inside ℚ(μ_{T^∞})). It is geometrically connected over F_H, and each geometric component is X_{Γ_H} with Γ_H = SL₂(ℤ) ∩ H (SL₂(ℤ) is dense in SL₂(ℤ_T)). So [PSL₂(ℤ) : Γ̄_H] = [SL₂(ℤ_T) : H ∩ SL₂(ℤ_T)].

**Moduli fact (cited by name: Deligne–Rapoport; as used in Zywina and Rouse–Sutherland–Zureick-Brown).** If −1 ∈ H and ρ_{E,T}(G_K) is contained in a conjugate of H, then K ⊇ F_H and X_H(K) contains a non-cuspidal point lying over j(E).

## Lemma 2 (level from index)

Let H ⊆ GL₂(ℤ_ℓ) be closed of index ≤ I. Put j_s = 1 for ℓ odd and j_s = 2 for ℓ = 2. For j ≥ j_s let V_j ⊆ M₂(F_ℓ) be the image of H ∩ U_{ℓ^j} under 1 + ℓ^j X ↦ X mod ℓ. Then:
- (1 + ℓ^jX)^ℓ = 1 + ℓ^{j+1}X + binom(ℓ,2)ℓ^{2j}X² + …, and every term after the second has valuation ≥ j + 2 when j ≥ j_s. So V_j ⊆ V_{j+1}.
- [U_{ℓ^{j_s}} : H ∩ U_{ℓ^{j_s}}] = ∏_{j≥j_s} [M₂(F_ℓ) : V_j] ≤ [GL₂(ℤ_ℓ) : H] ≤ I.
- Once V_j = M₂(F_ℓ), all later layers are full. Since H is closed, H then contains U_{ℓ^j}.

The layers that are not full therefore form an initial segment of length ≤ log_ℓ I, each contributing a factor ≥ ℓ. So H ⊇ U_{ℓ^a} with a ≤ j_s + ⌊log_ℓ I⌋ ≤ 2 + log_ℓ I. ∎

For T finite and H ⊆ GL₂(ℤ_T) of index ≤ I, apply this to H ∩ GL₂(ℤ_ℓ) (the ℓ-factor). Its index in GL₂(ℤ_ℓ) is ≤ I, because A/(H ∩ A) injects into (A × B)/H. So H ⊇ ∏_ℓ U_{ℓ^{a_ℓ}} with ℓ^{a_ℓ} ≤ ℓ² I. In particular there are finitely many such H.

## Lemma 3 (commutators)

Let a ≥ 1 and U_a = 1 + ℓ^a M₂(ℤ_ℓ), any prime ℓ. For A = ℓ^a X and B = ℓ^b Y with b ≥ a:

(1 + A)(1 + B)(1 + A)^{−1}(1 + B)^{−1} = 1 + [A, B] + (terms of degree ≥ 3 in A, B),

and the error has valuation ≥ 2a + b ≥ a + b + 1. So the closed subgroup W = closure[U_a, U_a] ⊆ SL₂(ℤ_ℓ) ∩ U_{2a} has full layer [M₂, M₂] mod ℓ at every depth a + b ≥ 2a. Here [M₂(ℤ), M₂(ℤ)] = sl₂(ℤ), since [E₁₁, E₁₂] = E₁₂, [E₂₁, E₁₁] = E₂₁, [E₁₂, E₂₁] = H. The layers of SL₂ ∩ U_j are exactly sl₂(F_ℓ), because det(1 + ℓ^jX) = 1 + ℓ^j tr X + ℓ^{2j} det X. A closed subgroup of SL₂(ℤ_ℓ) ∩ U_{2a} with every layer full is the whole group (successive approximation). So W = SL₂(ℤ_ℓ) ∩ U_{2a}. ∎

## Lemma 4 (abelian translates force small gonality)

Let X be a smooth projective curve over ℂ, e ≥ 1, W_e ⊆ Pic^e(X) the image of Sym^e X. Suppose x + B ⊆ W_e with B an abelian subvariety of positive dimension. For b ∈ B choose an effective D_b in the class x + b. Then D_b + D_{−b} lies in the fixed class 2x of degree 2e. The divisors D_b take infinitely many values, since their classes differ. If D_b + D_{−b} were one fixed divisor Z for all b, every D_b would satisfy D_b ≤ Z, which allows only finitely many values. So |2x| contains two distinct divisors, h⁰(2x) ≥ 2, and X has a g¹_{2e}: gon(X) ≤ 2e. ∎

Consequence (Faltings; Abramovich–Harris; Frey; recorded in Abramovich, alg-geom/9609012 §2, opened). If gon_F(X) > 2d over a number field F, then X has only finitely many closed points of degree ≤ d over F. Indeed W_e(F) is finite for e ≤ d by Faltings and Lemma 4, and Sym^e X → W_e is injective when gon > e.

**Gonality bound (Abramovich, alg-geom/9609012, Thm 0.1, opened).** gon_ℂ(X_Γ) ≥ (7/800)·[PSL₂(ℤ):Γ].

## Lemma 1 (fixed finite set of primes; unconditional, ineffective)

Fix d and a finite set T of primes; N = ∏_{ℓ∈T} ℓ.

**Step 1 (index forces gonality).** det G_T = χ_T(G_K) has index [K ∩ ℚ(μ_{T^∞}) : ℚ] ≤ d in ℤ_T^*. For open H ⊇ G_T,
[GL₂ : H] = [ℤ_T^* : det H]·[SL₂ : H ∩ SL₂] ≤ d·[SL₂ : H ∩ SL₂].
So gon_ℂ(X_H) ≥ (7/800)[GL₂ : H]/d. This exceeds 2d once [GL₂ : H] > (1600/7)d², in particular once [GL₂ : H] > 229 d².

**Step 2 (finite list of curves).** Let 𝓛 be the set of open H ⊆ GL₂(ℤ_T) with −1 ∈ H and 229d² < [GL₂ : H] ≤ 229d²·N⁴. It is finite by Lemma 2. Suppose [GL₂ : G_T] > 458 d². Then H' = ±G_T has index > 229d². Put H_k = H'·U_{N^k}. Then H_0 = GL₂(ℤ_T), the indices are non-decreasing with limit [GL₂ : H'], and [H_{k−1} : H_k] ≤ [U_{N^{k−1}} : U_{N^k}] = N⁴. So the first H_k with index > 229d² lies in 𝓛, and it contains G_T.

**Step 3 (finitely many j).** By the moduli fact, j(E) is the j-value of a non-cuspidal point of X_{H_k} defined over K, where K ⊇ F_{H_k} and [K : F_{H_k}] ≤ d. By Step 1 and the consequence of Lemma 4, the set 𝒥 of j-values of non-cuspidal closed points of degree ≤ d over F_H on the curves X_H, H ∈ 𝓛, is finite.

**Step 4 (twists).** Let j ∈ 𝒥 be non-CM; then j ≠ 0, 1728. Fix E_j/ℚ(j) and let ι(j) = [GL₂(ℤ_T) : ρ_{E_j,T}(G_{ℚ(j)})], finite by Serre's open image theorem. Any E/K with j(E) = j is the twist of E_j ⊗ K by a character ψ: G_K → {±1}. So ±ρ_{E,T}(G_K) = ±ρ_{E_j,T}(G_K) ⊇ ρ_{E_j,T}(G_K), which has index ≤ [K : ℚ(j)] ≤ d in ρ_{E_j,T}(G_{ℚ(j)}). Hence [GL₂ : G_T] ≤ 2d·ι(j).

Combining: [GL₂(ℤ_T) : G_T] ≤ I_T(d) := max(458d², 2d·max_{j∈𝒥 non-CM} ι(j)). ∎

## Theorem A (given 33)

Let S = {ℓ ≤ P(d)} with P(d) = c d⁴ ≥ 5, and R = the set of primes not in S. By 33 (`LargeImageAbove`), for ℓ ∈ R the mod-ℓ image contains SL₂(F_ℓ). The closed commutator subgroup G_ℓ' of G_ℓ maps onto [SL₂(F_ℓ), SL₂(F_ℓ)] = SL₂(F_ℓ) (ℓ ≥ 5). By Serre's lemma (a closed subgroup of SL₂(ℤ_ℓ), ℓ ≥ 5, mapping onto SL₂(F_ℓ) is everything; cited by name), G_ℓ' = SL₂(ℤ_ℓ).

**Tail.** Let G' = closure[G, G]. Its projection to ∏_{ℓ∈R} SL₂(ℤ_ℓ) =: B maps onto every factor. A closed subgroup of B with this property is B: the simple groups PSL₂(F_ℓ), ℓ ≥ 5, are pairwise non-isomorphic, and each SL₂(ℤ_ℓ) is perfect (Serre's product lemma; cited by name). Let A = G'_S ⊆ SL₂(ℤ_S). Goursat gives A/N_A ≅ B/N_B for the closed normal subgroups N_A = G' ∩ (A × 1) and N_B = G' ∩ (1 × B).
- B/N_B is perfect, and the Jordan–Hölder factors of its finite quotients lie in {PSL₂(F_ℓ), ℤ/2, ℤ/ℓ : ℓ ∈ R}.
- The Jordan–Hölder factors of finite quotients of A divide orders ℓ'^∞·|SL₂(F_ℓ')| with ℓ' ≤ P(d). So every prime dividing their orders is ≤ P(d) + 1.
- For ℓ ∈ R and ℓ' ∈ S we have ℓ > ℓ', so ℓ | ℓ'(ℓ'² − 1) forces ℓ | ℓ' + 1, i.e. ℓ = ℓ' + 1. That is impossible for ℓ' ≥ 3, and ℓ' = 2 gives ℓ = 3 ∈ S. So neither ℤ/ℓ nor PSL₂(F_ℓ) (order divisible by ℓ) occurs on the A side.

So the only common factor is ℤ/2. Every finite quotient of B/N_B is then a perfect 2-group, hence trivial, and N_B = B. Therefore G' = G'_S × B.

**Index.** [GL₂(Ẑ) : G] = [Ẑ^* : det G]·[SL₂(Ẑ) : G ∩ SL₂] ≤ d·[SL₂(Ẑ) : G'] = d·[SL₂(ℤ_S) : G'_S]. By Lemma 1, [GL₂(ℤ_S) : G_S] ≤ I_S(d). By Lemma 2, G_S ⊇ ∏_{ℓ∈S} U_{ℓ^{a_ℓ}} with ℓ^{a_ℓ} ≤ ℓ² I_S(d). By Lemma 3, G'_S ⊇ ∏ SL₂ ∩ U_{ℓ^{2a_ℓ}}. Hence

[SL₂(ℤ_S) : G'_S] ≤ ∏_{ℓ∈S} |SL₂(ℤ/ℓ^{2a_ℓ})| ≤ ∏ ℓ^{6a_ℓ} ≤ (∏_{ℓ∈S} ℓ)^{12} I_S(d)^{6|S|},

and I(d) := d·(∏_{ℓ∈S} ℓ)^{12} I_S(d)^{6|S|} works. ∎

## Theorem B (given 33 + 20)

Everything in the proof of Theorem A is computable from d except the finite set 𝒥 in Lemma 1 (T = S), which comes from Faltings. Replace that step as follows.

For H ∈ 𝓛 (computable list), compute a model of X_H over F = F_H, the Jacobian J (with charts and addition laws as in 20; classical algorithms, cited by name), and the F-rational cuspidal divisor Z = j^*(∞) of degree D_H. For e ≤ d define φ_e: Sym^e X_H → J, D ↦ [D_H·D − e·Z], with image V_e.

**V_e contains no translate of a positive-dimensional abelian subvariety.** Suppose x + B ⊆ V_e. Then [D_H]^{-1}(x + B) is a finite union of translates y_i + B, and W_e (suitably translated) surjects onto x + B. Some y_i + B meets W_e in a closed set of dimension dim B, so y_i + B ⊆ W_e by irreducibility. Lemma 4 then gives gon ≤ 2e ≤ 2d, contradicting Step 1.

**Apply 20.** Take A = J over F, X = V_e and P = φ_e(D), where D is the F-rational divisor of a closed point of degree e. The first alternative of 20 would give an infinite subgroup H' with P·H' ⊆ V_e. The Zariski closure of H' is an algebraic subgroup whose identity component B ≠ 0, and P + B ⊆ V_e, which was just excluded. So the second alternative holds: the log height of P is ≤ a(g)·(coefficient heights of the presentation) + B(g, [F:ℚ])·(1 + log|D_F|), with a ≤ ack(17, ·). All inputs are computable from H.

**From P to j.** φ_e has finite fibres: if D_H D' ~ D_H D, then D' − D is D_H-torsion, and each class contains only one effective divisor because gon > e. For a finite morphism, Weil heights compare with computable constants (height machine with effective Nullstellensatz; cited by name). So the points of D, and their j-values, have height ≤ a computable H_d.

**Index.** For non-CM j ∈ 𝒥, Lombardo (arXiv 1403.3813, Thm 1.1, opened) gives

ι(j) ≤ [GL₂(Ẑ) : ρ_{E_j}(G_{ℚ(j)})] < γ₁ d^{γ₂} max(1, h_F(E_j), log d)^{2γ₂}, with γ₁ = exp(10^{21483}) and γ₂ = 2.4·10^{10}.

Here h_F(E_j) ≤ h(j)/12 + O(log(2 + h(j))) with explicit constants (Silverman's comparison; cited by name). Call the resulting bound Λ(d, H_d). Then I_S(d) ≤ max(458d², 2d·Λ(d, H_d)), and Theorem A's formula gives a computable I(d). ∎

## Corollary C

If G mod ℓ^k ⊆ N_ns(ℓ^k), the normaliser of a non-split Cartan, then

[GL₂(Ẑ) : G] ≥ [GL₂(ℤ/ℓ^k) : N_ns(ℓ^k)] = ℓ^{4k−3}(ℓ−1)²(ℓ+1) / (2ℓ^{2k−2}(ℓ²−1)) = ℓ^{2k−1}(ℓ−1)/2.

For a ramified Cartan, |(O/ℓ^k)^*| = ℓ^{2k−1}(ℓ−1), and the normaliser has index ℓ^{2k−2}(ℓ²−1)/2. For a Borel the index is ℓ^{k−1}(ℓ+1); for a split Cartan normaliser it is ℓ^{2k−1}(ℓ+1)/2. Each index is ≤ I(d), which bounds k. ∎

## Corollary D (d = 1, given 33 + 14)

Over F_H with d = 1, the curves X_H, H ∈ 𝓛, have gonality > 2 and hence genus ≥ 2. Their F_H-points have computable height by 14 (`Plane`, applied to a plane model of degree δ, with singular points and points at infinity handled by finitely many extra checks). Over ℚ the base field is fixed, so this replaces 20, and the rest of the proof of Theorem B is unchanged. ∎

## Remark: why the Szpiro route does not give uniformity

For N_ns(ℓ^k), ℓ odd, an unconditional local lemma holds. If 𝔭 ∤ ℓ is a prime of potentially multiplicative reduction, the decomposition group fixes the line μ_{ℓ^k} (Tate curve). The elements of N_ns(ℓ^k) fixing a free line are scalars or have trace 0. Hence N𝔭 ≡ ±1 (mod ℓ^k) and ℓ^k | v_𝔭(j). The same argument at good ordinary or potentially multiplicative 𝔭 | ℓ forces φ(ℓ^k) ≤ 2e(𝔭/ℓ).

Using this, Szpiro (7) bounds the multiplicative conductor. But `OverField` in 7 carries the term log|D_F|/d, and the semistable field K(E[12]) has root discriminant inflated by the additive conductor. So this route yields only a bound in terms of root discriminants, not a uniform one. We record this so the dead end is not repeated.
