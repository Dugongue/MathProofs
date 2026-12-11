# Two primes suffice for Brumer–Stark explicit class field theory: proofs

Status: written proof, not independently audited.

## 0. Setting and notation

F is a totally real number field of degree n, with real embeddings τ_1, …, τ_n. F^ab is a fixed maximal abelian extension, G_F^ab = Gal(F^ab/F). For a modulus 𝔫 (a nonzero integral ideal) F(𝔫) is the narrow ray class field of conductor 𝔫 (modulus 𝔫·∞_1⋯∞_n), with Gal(F(𝔫)/F) ≅ Cl^+(𝔫) = A_F^× / F^× U_𝔫 F_{∞,+}^×, where U_𝔫 = ∏_{v finite} U_v^{(n_v)}, U_v^{(0)} = O_v^×, U_v^{(k)} = 1 + 𝔭_v^k, and F_{∞,+}^× is the identity component of F_∞^×. Artin maps follow Serre's convention as in Dasgupta–Kakde (arXiv 2103.02516). ι_v : F_v^× → A_F^× is the inclusion at the place v.

For a finite prime 𝔭 of F let D(𝔭) ⊂ G_F^ab be its decomposition group (well defined because G_F^ab is abelian) and let

  D_𝔭 := (F^ab)^{D(𝔭)} = the maximal abelian extension of F in which 𝔭 splits completely.

Brumer–Stark units (Tate's formulation, as in Dasgupta–Kakde, arXiv 2103.02516, §1.1). Let H/F be a finite abelian CM extension, G = Gal(H/F), S ⊇ S_∞ ∪ S_ram(H/F), T a finite set of primes disjoint from S satisfying the Deligne–Ribet condition, 𝔭 ∉ S ∪ T a prime splitting completely in H, 𝔓 a prime of H above 𝔭. Θ_{S,T} = Σ_{σ∈G} ζ_{S,T}(σ,0) σ^{-1} ∈ ℤ[G], where ζ_{S,T}(σ,s) is the T-smoothed partial zeta function of σ. The Brumer–Stark conjecture, proved by Dasgupta–Kakde (arXiv 2010.00657, away from 2) and Dasgupta–Kakde–Silliman–Wang (arXiv 2310.16399, over ℤ), gives a unique u = u_𝔭(H; S, T) ∈ H^× with

  (BS1) |u|_w = 1 for every place w of H not above 𝔭 (including all complex places);
  (BS2) u ≡ 1 mod 𝔱O_H for every 𝔱 ∈ T;
  (BS3) Σ_{σ∈G} ord_𝔓(σ(u)) σ^{-1} = Θ_{S,T}.

Uniqueness holds because the group of elements satisfying (BS1)–(BS2) is torsion free (T-condition), and (BS3) fixes the divisor.

Exact formula. Dasgupta–Kakde (arXiv 2103.02516, Thm 1.6 and formula (14)) prove: if the residue characteristic p of 𝔭 is odd and H ∩ F(μ_p) ⊂ H^+ (condition (∗)), then u_𝔭(H) equals an explicit 𝔭-adic integral of Shintani-type measures, up to a root of unity in F_𝔭; Honnor (arXiv 2302.12332) removes the root-of-unity ambiguity. We only use the weaker statement: for m = N𝔭 − 1, the m-th power of the explicit 𝔭-adic integral equals u_𝔭(H)^m (DK, Remark 2.7). As DK note after Theorem 1.6, (∗) holds for every H in which 𝔭 splits completely as soon as p is odd and unramified in F, because then 𝔭 is totally ramified in F(μ_p)/F, so H ∩ F(μ_p) = F.

Units and sets. For a finite set P of finite primes, O_{F,P}^× denotes the P-units. An element of F^× is totally positive (≫ 0) if all τ_i of it are positive.

## 1. A congruence lemma (Chevalley type) for totally real fields

**Lemma 1.** Let P be a finite set of finite primes of F, Γ = O_{F,P}^×, and M ≥ 2 an even integer. There are finitely many primes v_1, …, v_m ∉ P, none dividing M, such that every totally positive γ ∈ Γ with γ ≡ 1 mod v_i for all i lies in Γ^M.

*Proof.* Put N = 4M, E = F(μ_N), and let L = E(Γ^{1/N}) be the field obtained by adjoining all N-th roots of elements of Γ. Γ is finitely generated, so L/E is a finite abelian Kummer extension. By Chebotarev's density theorem, every element of Gal(L/E) is the Frobenius of infinitely many primes w of E that are unramified in L, lie over primes v ∉ P with v ∤ N, and have residue degree 1 over F (such primes have density one among primes of E). Choose such w_1, …, w_m whose Frobenius elements generate Gal(L/E), and let v_i = w_i ∩ F. Each v_i splits completely in E, so F_{v_i} = E_{w_i}.

Let γ ∈ Γ be totally positive with γ ≡ 1 mod v_i for all i. Since v_i ∤ N and γ ≡ 1 mod v_i, Hensel's lemma makes γ an N-th power in F_{v_i} = E_{w_i}. Hence Frob_{w_i}, which generates the decomposition group of w_i in L/E, fixes an N-th root of γ, hence all of them (they differ by μ_N ⊂ E). As the Frob_{w_i} generate Gal(L/E), γ ∈ E^{×N}.

Descent (Lemma K below): γ^4 ∈ F^{×N} = F^{×4M}. Write γ^4 = b^{4M} with b ∈ F^×. The valuations of b are those of γ divided by M, so b ∈ Γ, and (γ b^{−M})^4 = 1 gives γ = ζ b^M with ζ ∈ μ(F) = {±1}. Since M is even, b^M ≫ 0; as γ ≫ 0, ζ = +1. So γ ∈ Γ^M. ∎

**Lemma K (Kummer descent).** Let F be totally real, N ≥ 1, E = F(μ_N). If a ∈ F^× ∩ E^{×N}, then a^4 ∈ F^{×N}.

*Proof.* By Kummer theory (Hilbert 90 for E/F and F) the kernel of F^×/F^{×N} → E^×/E^{×N} is H^1(𝒢, μ_N), 𝒢 = Gal(E/F). It suffices to show this group is killed by 4. Split μ_N into ℓ-primary parts μ_{ℓ^k}. Odd ℓ: F is real, so μ_ℓ ⊄ F and some g ∈ 𝒢 acts on μ_{ℓ^k} as multiplication by c with c ≢ 1 mod ℓ; then g − 1 is an automorphism of μ_{ℓ^k}. Since 𝒢 is abelian, g acts trivially on H^1(𝒢, μ_{ℓ^k}) (conjugation by a group element induces the identity on cohomology), while this action is induced by the module automorphism x ↦ g·x; so g − 1 is both 0 and invertible on H^1, which is therefore 0. ℓ = 2: if 2^k ≤ 2 the action is trivial and H^1 = Hom(𝒢, μ_2) is killed by 2. If 2^k ≥ 4, E ⊇ F(i) is totally imaginary and any complex conjugation c ∈ 𝒢 acts by inversion. Inflation–restriction for ⟨c⟩ ⊂ 𝒢 gives 0 → H^1(𝒢/⟨c⟩, μ_{2^k}^{c}) → H^1(𝒢, μ_{2^k}) → H^1(⟨c⟩, μ_{2^k}). Here μ_{2^k}^c = μ_2, so the left group is Hom(𝒢/⟨c⟩, μ_2), killed by 2; the right group is {x : x·c(x) = 1}/{c(y)y^{-1}} = μ_{2^k}/μ_{2^k}^2, killed by 2. Hence H^1(𝒢, μ_{2^k}) is killed by 4. ∎

Effectivity. The v_i can be found by search, with norms bounded by any effective Chebotarev bound for L/ℚ (for instance Thorner–Zaman's unconditional bound on the least prime ideal, arXiv 1606.09238); m can be taken to be the minimal number of generators of Gal(L/E), which is at most rank Γ + 1 = n + |P|.

## 2. Decomposition groups of two primes in G_F^ab

**Theorem B.** Let 𝔭 ≠ 𝔮 be finite primes of F. Then D(𝔭) ∩ D(𝔮) = 1 in G_F^ab; equivalently F^ab = D_𝔭 · D_𝔮.

*Proof.* The equivalence is the Galois correspondence for closed subgroups (D(𝔭), D(𝔮) are closed). It suffices to show: for every finite abelian K/F, K ⊂ D_𝔭 D_𝔮. Every K lies in some F(𝔫); fix 𝔫 = 𝔭^a 𝔮^b 𝔫_0 with 𝔫_0 prime to 𝔭𝔮, and let M_0 = 2·exp(Cl^+(𝔫)).

Apply Lemma 1 with P = {𝔭, 𝔮}, Γ = O_{F,P}^×, M = M_0, obtaining primes v_1, …, v_m ∉ P. Put 𝔯 = v_1⋯v_m and 𝔪 = 𝔭^a 𝔮^b 𝔫_0 𝔯 (so 𝔫 | 𝔪), M = F(𝔪), 𝒢 = Gal(M/F) = Cl^+(𝔪). By local–global compatibility of the Artin map, the decomposition groups of 𝔭 and 𝔮 in M/F are D_1 = [ι_𝔭(F_𝔭^×)] and D_2 = [ι_𝔮(F_𝔮^×)] (classes in Cl^+(𝔪)).

Claim: D_1 ∩ D_2 = { [ι_𝔭(γ)] : γ ∈ Γ, γ ≫ 0, γ ≡ 1 mod 𝔫_0𝔯 }.

(⊂) Let [ι_𝔭(x)] = [ι_𝔮(y)] with x ∈ F_𝔭^×, y ∈ F_𝔮^×. Then ι_𝔭(x) ι_𝔮(y)^{-1} = γ·u with γ ∈ F^× and u ∈ U_𝔪 F_{∞,+}^×. Comparing components: at each finite v ∉ {𝔭,𝔮}, 1 = γ u_v, so γ ∈ U_v^{(m_v)}: γ is a v-unit, and γ ≡ 1 mod v^{m_v}, in particular γ ≡ 1 mod 𝔫_0𝔯; at each real place γ > 0; at 𝔭, x = γ u_𝔭 with u_𝔭 ∈ U_𝔭^{(a)}. Hence γ ∈ Γ, γ ≫ 0, γ ≡ 1 mod 𝔫_0𝔯, and [ι_𝔭(x)] = [ι_𝔭(γ)] because ι_𝔭(u_𝔭) ∈ U_𝔪.

(⊃) For such γ, the idele γ^{-1}·ι_𝔭(γ)·ι_𝔮(γ) has component 1 at 𝔭 and at 𝔮, and γ^{-1} elsewhere, which lies in U_v^{(m_v)} at finite v ∉ {𝔭,𝔮} and is positive at the real places. So [ι_𝔭(γ)] = [ι_𝔮(γ)]^{-1} ∈ D_1 ∩ D_2.

Now take γ as in the claim. By Lemma 1 (γ ≫ 0, γ ≡ 1 mod each v_i), γ = δ^{M_0} with δ ∈ Γ. Then [ι_𝔭(γ)] = [ι_𝔭(δ)]^{M_0} ∈ 𝒢^{M_0}, whose image in Gal(F(𝔫)/F) = Cl^+(𝔫) is trivial because M_0 is a multiple of the exponent. So D_1 ∩ D_2 ⊂ Gal(M/F(𝔫)), and by Galois theory

  F(𝔫) ⊂ M^{D_1 ∩ D_2} = M^{D_1} · M^{D_2}.

M^{D_1} is abelian over F with trivial decomposition group at 𝔭, i.e. 𝔭 splits completely in it, so M^{D_1} ⊂ D_𝔭; likewise M^{D_2} ⊂ D_𝔮. Hence K ⊂ F(𝔫) ⊂ D_𝔭 D_𝔮. ∎

*Remark (one prime never suffices).* Gal(F^ab/D_𝔭) = D(𝔭) contains the inertia group of 𝔭, which is infinite (if 𝔭 | p, the ramification index of 𝔭 in F(μ_{p^k}) tends to infinity). Hence [F^ab : D_𝔭] = ∞, and so [F^ab : D_𝔭(√β_1, …, √β_r)] = ∞ for any finitely many β_j.

*Remark (general number fields).* The same argument works for any number field once Lemma 1 is replaced by Chevalley's theorem (C. Chevalley, "Deux théorèmes d'arithmétique", J. Math. Soc. Japan 3 (1951)): every finite-index subgroup of O_{F,P}^× contains {γ : γ ≡ 1 mod 𝔯} for some 𝔯 prime to P. We do not need it here.

**Corollary B′ (conductor bookkeeping).** In the proof, M^{D_1} is unramified at 𝔭, so its conductor divides 𝔪_𝔭 := the prime-to-𝔭 part of 𝔪, and M^{D_1} ⊂ F(𝔪_𝔭)^{⟨Frob_𝔭⟩}. Likewise M^{D_2} ⊂ F(𝔪_𝔮)^{⟨Frob_𝔮⟩}. So F(𝔫) ⊂ F(𝔪_𝔭)^{⟨Frob_𝔭⟩} · F(𝔪_𝔮)^{⟨Frob_𝔮⟩}, with 𝔪 = 𝔫·v_1⋯v_m as in Lemma 1.

## 3. Lemmas of Dasgupta–Kakde used

**Lemma 2 (DK Lemma 2.3, from Tate's book Ch. IV Remarque 2.3).** If H/F is a cyclic CM extension in which 𝔭 splits completely and S = S_∞ ∪ S_ram(H/F), then H = F(u_𝔭(H)). The same holds for u_𝔭(H)^k for any k ≥ 1 (the proof only uses that a faithful character χ has L_{S,T}(χ,0) ≠ 0 and k·L_{S,T}(χ,0) ≠ 0).

**Lemma 3 (DK Lemma 2.4).** An abelian CM extension of F is the compositum of its cyclic CM subextensions.

**Lemma 4 (DK Lemma 2.5).** If K/F is finite abelian and β_1, …, β_n ∈ F^× are sign spanning (their sign vectors generate {±1}^n) with √β_i ∈ K, and H is the maximal CM subfield of K, then K = H(√β_1, …, √β_n).

**Lemma 5 (norm compatibility; Tate's book Prop. IV.3.5, DK eq. (18)).** If H ⊂ H′ are CM, abelian over F, 𝔭 splits completely in H′, and S, T serve for both, then u_𝔭(H; S, T) = N_{H′/H} u_𝔭(H′; S, T).

## 4. The main theorem

Fix 𝔭 ≠ 𝔮 primes of F whose residue characteristics are odd and unramified in F. For a modulus 𝔫 prime to 𝔭 let E_𝔫^𝔭 = F(𝔫)^{⟨Frob_𝔭⟩} (the largest subfield of F(𝔫) in which 𝔭 splits completely) and H_𝔫^𝔭 its maximal CM subfield (the compositum of all CM subfields; set H_𝔫^𝔭 = F if there are none). Take S_𝔫 = S_∞ ∪ {primes dividing 𝔫} and any admissible T_𝔫 disjoint from S_𝔫 ∪ {𝔭, 𝔮}, and write u_𝔫^𝔭 = u_𝔭(H_𝔫^𝔭; S_𝔫, T_𝔫) (when H_𝔫^𝔭 = F put u = 1). Define u_𝔫^𝔮 symmetrically. Choose β_1, …, β_n ∈ O_F, sign spanning, with β_j ≡ 1 mod 𝔭𝔮. (They exist: 𝔭𝔮 is a full lattice in ℝ^n, so 1 + 𝔭𝔮 meets every orthant.)

**Theorem A.**

  F^ab = F(√β_1, …, √β_n) · ∏_{𝔭 ∤ 𝔫} F( (u_𝔫^𝔭)^{N𝔭−1} ) · ∏_{𝔮 ∤ 𝔫} F( (u_𝔫^𝔮)^{N𝔮−1} ),

and each (u_𝔫^𝔭)^{N𝔭−1} is the (N𝔭−1)-th power of the explicit 𝔭-adic integral of DK formula (14); likewise for 𝔮. In particular F^ab is generated by n square roots and by 𝔭-adic and 𝔮-adic analytic quantities attached to the two primes 𝔭, 𝔮 only.

*Proof.* "⊃" is clear. Let Λ be the right-hand side. Write D_𝔭^0 = ∪_{𝔭∤𝔫} E_𝔫^𝔭. Every finite abelian extension in which 𝔭 splits completely has conductor prime to 𝔭 and is fixed by Frob_𝔭, so D_𝔭 = D_𝔭^0.

Step 1: every finite abelian K_1 ⊂ D_𝔭 lies in Λ. Since β_j ≡ 1 mod 𝔭 and 𝔭 is odd, β_j is a nonzero square in F_𝔭, so 𝔭 splits completely in F(√β_j); hence K_1′ = K_1(√β_1, …, √β_n) ⊂ D_𝔭. By Lemma 4, K_1′ = H(√β_1, …, √β_n), H the maximal CM subfield of K_1′ (H ≠ F: some product of the β_j is totally negative, so K_1′ contains a CM field). By Lemma 3, H is the compositum of cyclic CM fields H′ ⊂ D_𝔭. Fix one, of conductor 𝔫′ (prime to 𝔭 because 𝔭 is unramified in H′). Then H′ ⊂ F(𝔫′), H′ is fixed by Frob_𝔭, and H′ is CM, so H′ ⊂ H_{𝔫′}^𝔭. The ramified finite primes of H′ are exactly those dividing 𝔫′, and those of H_{𝔫′}^𝔭 ⊂ F(𝔫′) divide 𝔫′; so S_{𝔫′} is the minimal S for both fields, and T_{𝔫′} serves for both. Put k = N𝔭 − 1. By Lemma 5, u_𝔭(H′)^k = N_{H_{𝔫′}^𝔭/H′}((u_{𝔫′}^𝔭)^k), which lies in F((u_{𝔫′}^𝔭)^k) because this field is Galois over F (a subfield of an abelian extension) and so contains every conjugate of (u_{𝔫′}^𝔭)^k. Lemma 2 (for the k-th power) gives H′ = F(u_𝔭(H′)^k) ⊂ F((u_{𝔫′}^𝔭)^k) ⊂ Λ. Hence H ⊂ Λ and K_1 ⊂ K_1′ ⊂ Λ.

Step 2: the same for 𝔮.

Step 3: by Theorem B, every finite abelian K satisfies K ⊂ K_1 K_2 with K_1 ⊂ D_𝔭, K_2 ⊂ D_𝔮 finite abelian, hence K ⊂ Λ. The identification with the 𝔭-adic integrals is DK Thm 1.6 with Remark 2.7, applicable since (∗) holds. ∎

**Corollary A1 (one rational prime when F ≠ ℚ).** If F ≠ ℚ, there are infinitely many rational primes p (all p ≥ 3 splitting completely in F, for instance) such that F^ab is generated over F by n square roots and by Brumer–Stark units at two primes 𝔭 ≠ 𝔮 above the single prime p, each given by an explicit p-adic integral. For F = ℚ two rational primes are needed and suffice (ℚ^ab = D_p D_q, Theorem B).

**Corollary A2 (sharpness).** For any single prime 𝔭 and any finite set B ⊂ F^×, the field generated over F by B^{1/2} and all Brumer–Stark 𝔭-units u_𝔭(H; S, T) (all H, S, T) has infinite index in F^ab. Indeed each u_𝔭(H) lies in H ⊂ D_𝔭; apply the Remark after Theorem B. So the minimal number of primes of F at which Brumer–Stark data must be taken is exactly two.

**Corollary A3 (effective uniformity in the conductor).** Given 𝔫, the proof of Theorem B produces, effectively, primes v_1, …, v_m (m ≤ n + 2) outside {𝔭, 𝔮} such that, with 𝔪 = 𝔫 v_1⋯v_m, 𝔟 the conductor of F(√β_1, …, √β_n) (prime to 𝔭𝔮), and 𝔪_𝔭, 𝔪_𝔮 the parts of 𝔪 prime to 𝔭, 𝔮:

  F(𝔫) ⊂ F(√β_1, …, √β_n) · ∏_{𝔫′ | 𝔪_𝔭𝔟} F((u_{𝔫′}^𝔭)^{N𝔭−1}) · ∏_{𝔫″ | 𝔪_𝔮𝔟} F((u_{𝔫″}^𝔮)^{N𝔮−1}).

*Proof.* By Corollary B′, F(𝔫) ⊂ E_{𝔪_𝔭}^𝔭 E_{𝔪_𝔮}^𝔮. Apply Step 1 of the proof of Theorem A to K_1 = E_{𝔪_𝔭}^𝔭: every cyclic CM subfield H′ of K_1(√β) has conductor dividing 𝔪_𝔭𝔟, and Step 1 places it in F((u_{𝔫′}^𝔭)^{N𝔭−1}) with 𝔫′ its conductor. Same for 𝔮. ∎

So F(𝔫) is generated by finitely many explicit 𝔭-adic and 𝔮-adic quantities of conductor dividing 𝔫·v_1⋯v_m·𝔟, plus n square roots. The v_i come from Lemma 1 with M = 2·exp Cl^+(𝔫); their norms are bounded by an effective Chebotarev bound for the Kummer field L = F(μ_{4M}, Γ^{1/4M}), Γ = O_{F,{𝔭,𝔮}}^×, of degree at most n·φ(4M)·(4M)^{n+2} over ℚ. The price of using only two primes is this enlargement of the conductor by v_1⋯v_m.

## 5. Heights of Brumer–Stark generators

Normalize absolute values on a number field H so that the product formula holds (‖x‖_w = N𝔓_w^{−ord_w x} at finite w, ‖x‖_w = |x|^2 at complex w), and let h(x) = [H:ℚ]^{-1} Σ_w log max(1, ‖x‖_w), log M(x) = [ℚ(x):ℚ]·h(x) (log Mahler measure).

**Theorem C.** Let u = u_𝔭(H; S, T) and write ‖Θ‖_1 = Σ_σ |ζ_{S,T}(σ,0)|. Then

  h(u) = (log N𝔭 / (2[H:ℚ])) · ‖Θ_{S,T}‖_1.

If H = F(u) (e.g. H/F cyclic, S minimal), then log M(u) = (log N𝔭 / 2)·‖Θ_{S,T}‖_1. Moreover

  (|G|^{-1} Σ_χ |L_{S,T}(χ,0)|^2)^{1/2} ≤ ‖Θ_{S,T}‖_1 ≤ Σ_{χ odd} |L_{S,T}(χ,0)|,

and for χ odd with primitive χ* of conductor 𝔣_χ:

  |L_{S,T}(χ,0)| = π^{-n} (d_F N𝔣_χ)^{1/2} |L(1, χ̄*)| · ∏_{𝔩 ∈ S_f, 𝔩 ∤ 𝔣_χ} |1 − χ*(𝔩)| · ∏_{𝔱 ∈ T} |1 − χ*(𝔱)N𝔱|.

*Proof.* By (BS1) the only places with ‖u‖_w ≠ 1 are the |G| primes σ𝔓 above 𝔭, each of norm N𝔭 since 𝔭 splits completely; by (BS3) the multiset {ord_{σ𝔓}(u)} is {ζ_{S,T}(σ,0)}, up to relabeling σ ↔ σ^{-1}. The product formula gives Σ_σ ζ_{S,T}(σ,0) = 0. Hence Σ_σ max(0, −ζ(σ,0)) = ½ Σ_σ |ζ(σ,0)|, which gives the height formula; multiplying by [H:ℚ] = [ℚ(u):ℚ] when H = F(u) gives log M(u).

Character expansion: χ(Θ_{S,T}) = L_{S,T}(χ^{-1},0), so ζ_{S,T}(σ,0) = |G|^{-1} Σ_χ χ(σ) L_{S,T}(χ^{-1},0). Even characters have L_{S,T}(χ,0) = 0 when n ≥ 2 or χ = 1 with |S| ≥ 2 (Γ-factor pole; for F = ℚ, even χ ≠ 1 also vanish), so only odd χ contribute; the triangle inequality gives the upper bound, and ‖Θ‖_1 ≥ ‖Θ‖_2 = (|G|^{-1}Σ_χ|L_{S,T}(χ,0)|^2)^{1/2} (Parseval) gives the lower bound. For odd primitive χ*, the completed L-function Λ(s) = (d_F N𝔣)^{s/2} Γ_ℝ(s+1)^n L(s,χ*) satisfies Λ(s) = W Λ(1−s, χ̄*) with |W| = 1 and Γ_ℝ(s) = π^{−s/2}Γ(s/2); evaluating at s = 0 and s = 1 (Γ_ℝ(1) = 1, Γ_ℝ(2) = π^{-1}) gives |L(0,χ*)| = π^{-n}(d_F N𝔣)^{1/2}|L(1,χ̄*)|. The Euler factors at S and T give the stated product. ∎

**Consequence.** Using the convexity bound |L(1,χ)| ≪_{n,ε} (d_F N𝔣_χ)^{ε} (Phragmén–Lindelöf; Rademacher's explicit form), for u = u_𝔫^𝔭 one gets

  [H:ℚ]·h(u) ≪_{n,ε} log N𝔭 · 2^{ω(𝔫)} ∏_{𝔱∈T}(N𝔱+1) · |G| · (d_F N𝔫)^{1/2+ε},

so [H:ℚ]·h(u) (= log M(u) when H = F(u)) is at most polynomial in d_F N𝔫. We do not claim a matching lower bound or a comparison with the smallest generators of F(𝔫).
