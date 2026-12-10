# Supersymmetric brane spectra are decidable: effective bounds, linear moduli, and the complexity regimes

Written proof, not independently audited.

## 0. Setting and decision problems

**Geometry.** T⁶ = T²₁ × T²₂ × T²₃ with rectangular (untilted) tori and real complex-structure moduli U = (U₁, U₂, U₃) ∈ ℝ³_{>0}. Two orientifolds are considered: T⁶/ΩR and T⁶/(ℤ₂×ℤ₂) (bulk branes, no discrete torsion), with the standard conventions of [BKL, CSU, BCLS, DT].

**Branes.** A factorizable brane a is given by wrapping numbers (n^i_a, m^i_a) ∈ ℤ², gcd(n^i_a, m^i_a) = 1, i = 1, 2, 3. A stack is a brane with a rank N_a ∈ ℤ_{>0}. Put z^i_a = n^i_a + i U_i m^i_a and
- X⁰ = n¹n²n³, X¹ = −n¹m²m³, X² = −m¹n²m³, X³ = −m¹m²n³ (the tadpole charges P, Q, R, S of [DT]);
- Y⁰ = m¹m²m³, Y¹ = −m¹n²n³, Y² = −n¹m²n³, Y³ = −n¹n²m³.

The orientifold image a′ has (n, m) ↦ (n, −m), so X_{a′} = X_a and Y_{a′} = −Y_a. Intersection numbers are I_ab = ∏_i (n^i_a m^i_b − m^i_a n^i_b) and I_ab′ = −∏_i (n^i_a m^i_b + m^i_a n^i_b), with Sym_a, Anti_a determined by I_aa′ and I_{a,O6} [BCLS].

**Tadpole.** Σ_a N_a X_a = T, with T ∈ ℤ⁴_{≥0} fixed by the orientifold:
- T⁶/ΩR: T = (16, 0, 0, 0) [BKL];
- T⁶/(ℤ₂×ℤ₂): T = (8, 8, 8, 8) in the normalisation of [DT] (filler branes on the O6-planes included as stacks).

Theorems 2–4 hold for every T ∈ ℤ⁴_{≥0}; T_max := max_I T^I ≥ 1. K-theory constraints are parity conditions Σ_a N_a c(a) ∈ 2ℤ [Uranga; BCLS]. They only remove solutions and never affect the bounds.

**Supersymmetry.** Stack a is supersymmetric (SUSY) at U if ∏_i z^i_a ∈ ℝ_{>0}. A SUSY configuration is a set of stacks that are all SUSY at one common U. Put u = (u₀, u₁, u₂, u₃) = (1, U₂U₃, U₁U₃, U₁U₂), t_I = u_I X^I, and v_I = 1/u_I. The map U ↦ (u₁, u₂, u₃) is a bijection of ℝ³_{>0}, by U₁ = (u₂u₃/u₁)^{1/2} and cyclically.

**Decision problems.** Fix the orientifold. The input is k, the ranks N_1, …, N_k, and the prescribed chiral spectrum (I_ab, I_ab′ for a < b, Sym_a, Anti_a). Optionally a hidden sector of unprescribed stacks is allowed, as in [DT].
- SUSY-SPEC: are there factorizable branes, SUSY at a common U, satisfying the tadpole, the K-theory conditions and the spectrum?
- BOX-SPEC_R: the same without SUSY, with wrapping numbers in [−R, R], every orientation allowed (an anti-brane on Π is a brane on −Π), no hidden sector.
- TF-SPEC: without SUSY, but with a common U at which every chirally intersecting pair (I ≠ 0) satisfies the tachyon-freedom angle inequalities of [AFIRU, BKL].

## 1. The pairwise lemma

**Lemma 1 (PROVED).** Let a be SUSY at U. Choose angles θ_i with z^i_a = r_i e^{iθ_i} (r_i = |z^i_a|) and θ₁ + θ₂ + θ₃ = 0 exactly. This is possible because ∏ z^i > 0: lift θ₁, θ₂ arbitrarily and put θ₃ := −θ₁ − θ₂. With ρ = r₁r₂r₃, c_i = cos θ_i, s_i = sin θ_i:

 t₀ = ρc₁c₂c₃, t₁ = −ρc₁s₂s₃, t₂ = −ρs₁c₂s₃, t₃ = −ρs₁s₂c₃, Σ_I t_I = ρ > 0,

 t₀+t₁ = ρc₁², t₂+t₃ = ρs₁², t₀+t₂ = ρc₂², t₁+t₃ = ρs₂², t₀+t₃ = ρc₃², t₁+t₂ = ρs₃².

*Proof.* r_ic_i = n^i and r_is_i = U_im^i, so expanding Re ∏ z^i term by term gives t₀ … t₃. Σ t = ρ cos(θ₁+θ₂+θ₃) = ρ. Further t₀ + t₁ = ρc₁(c₂c₃ − s₂s₃) = ρc₁ cos(θ₂+θ₃) = ρc₁², and t₂ + t₃ = −ρs₁ sin(θ₂+θ₃) = ρs₁². The other four follow by permuting the tori. ∎

**Corollary 2 (PROVED).** For a SUSY brane:
(a) t_I + t_J ≥ 0 for all I ≠ J. Hence at most one X^I is negative. If X^K < 0, then |t_K| ≤ min_{J≠K} t_J, the other three X^J are positive, and all six wrapping numbers are nonzero (X^K ≠ 0 and the three positive X^J involve all of them).
(b) Each pair {K, L} shares exactly one wrapping number w_{KL}: w₀₁ = n¹, w₂₃ = m¹, w₀₂ = n², w₁₃ = m², w₀₃ = n³, w₁₂ = m³. t_K + t_L = ρ·(c_i² or s_i²) vanishes iff w_{KL} = 0. So t_K + t_L > 0 whenever all wrapping numbers are nonzero.
(c) Let S⁺ = Σ_I max(t_I, 0). Then S⁺ ≤ (3/2) Σ_I t_I. For every 3-element K ⊂ {0,1,2,3}, Σ_{J∈K} max(t_J, 0) ≤ 2 Σ_{J∈K} t_J.
(d) Every wrapping number has absolute value ≤ max(1, max_I |X^I|).

*Proof.* (a), (b) are Lemma 1. (c): if t_K < 0, then |t_K| ≤ min of the other three ≤ S⁺/3, so Σ t ≥ (2/3) S⁺. For a 3-set K containing the negative index, |t_K| ≤ min of the other two ≤ half their sum. Otherwise all three are ≥ 0. (d): if all six are nonzero, each wrapping number divides some nonzero X^I with the other factors nonzero integers (table in (b)). If m¹ = 0, then n¹ = ±1, X² = X³ = 0, and θ₁ ≡ 0 forces θ₂ + θ₃ ≡ 0. Either n², n³ ≠ 0 and (m², m³ both zero or both nonzero), with every number dividing X⁰ or X¹ or equal to ±1. Or n² = n³ = 0 and m², m³ = ±1. The other zero patterns are the same up to relabelling. ∎

**Lemma 3 (moduli are linear; PROVED).** Brane b is SUSY at v = (1, v₁, v₂, v₃) ∈ ℝ⁴_{>0} iff
(i) Σ_I Y^I_b v_I = 0, and
(ii) the sign pattern of X_b is admissible: either X_b ≥ 0 and X_b ≠ 0, or all six wrapping numbers are nonzero and exactly one X^I_b < 0.

*Proof.* Im ∏ z^i = U₁m¹n²n³ + U₂n¹m²n³ + U₃n¹n²m³ − U₁U₂U₃m¹m²m³ = −U₁U₂U₃ Σ_I Y^I v_I. So Im = 0 is (i). Re ∏ z^i = Σ t_I. Necessity of (ii) is Corollary 2(a); X = 0 would give Re = 0. Sufficiency: if X ≥ 0 and X ≠ 0, then Σ t > 0. In the other case X^I Y^I = Π := n¹n²n³m¹m²m³ ≠ 0 for every I, so (i) reads Σ_I v_I/X^I = Σ_I 1/t_I = 0. With exactly one t_K < 0 this gives 1/|t_K| = Σ_{J≠K} 1/t_J > 1/t_J, so |t_K| < t_J for each J ≠ K and Σ t > 0. ∎

So, given the integers, the existence of common moduli is the feasibility of a homogeneous-plus-anchor linear system with strictly positive unknowns: one rational LP, solvable in polynomial time [Khachiyan].

## 2. T⁶/ΩR: supersymmetry kills the chiral spectrum

**Theorem 4 (PROVED; for arbitrary SUSY cycles also by a calibration argument, see the companion package PriorArtAndRulesForBraneLandscapeDecidability).** Let T¹ = T² = T³ = 0 (T⁶/ΩR). In every SUSY tadpole solution with factorizable branes, every stack has m¹ = m² = m³ = 0 and n¹n²n³ = 1. So every stack wraps the O6 cycle, all I_ab, I_ab′, Sym_a, Anti_a vanish, and Σ N_a = 16. SUSY-SPEC on T⁶/ΩR accepts exactly the inputs with zero spectrum and Σ N_a = 16 (hidden sector included), and is decidable in linear time.

*Proof.* Σ_a N_a (t_{2,a} + t_{3,a}) = u₂T² + u₃T³ = 0, and every term is N_a ρ_a s_{1,a}² ≥ 0, so s_{1,a} = 0, i.e. m¹_a = 0. In the same way, t₁ + t₃ gives m² = 0 and t₁ + t₂ gives m³ = 0. Then (n^i, m^i) = (±1, 0) and Re ∏ z = n¹n²n³ > 0. ∎

This agrees with the remark in [BCLS] that no non-trivial supersymmetric tadpole-cancelling factorizable configuration exists on T⁶/ΩR. On this orientifold the SUSY side of a SUSY/non-SUSY dichotomy is degenerate; the meaningful SUSY geometry is T⁶/(ℤ₂×ℤ₂).

## 3. T⁶/(ℤ₂×ℤ₂): an explicit polynomial bound

**Theorem 5 (PROVED).** Let T ∈ ℤ⁴_{≥0}, T_max ≥ 1, and B(T) := 7·(36T_max²)³·T_max = 326592·T_max⁷. In every SUSY configuration with Σ_a N_a X_a = T (factorizable branes, untilted, common moduli):
 |X^I_a| ≤ B(T), |n^i_a|, |m^i_a| ≤ B(T), N_a ≤ B(T), Σ_a N_a ≤ 4B(T).

*Proof.* Write P_I⁺ = Σ_a N_a max(X^I_a, 0) and M_I = Σ_a N_a max(−X^I_a, 0), so P_I⁺ − M_I = T^I.

*Step 1 (two directions, as in [DT]).* Order the weights u_{σ0} ≥ u_{σ1} ≥ u_{σ2} ≥ u_{σ3}. Summing Corollary 2(c) over all stacks, and using Σ_a N_a t_{I,a} = u_I T^I:
 u_{σ0} P⁺_{σ0} ≤ (3/2) Σ_I u_I T^I ≤ 6 u_{σ0} T_max, and u_{σ1} P⁺_{σ1} ≤ 2 Σ_{J≠σ0} u_J T^J ≤ 6 u_{σ1} T_max.
So P⁺ ≤ L := 6T_max and M ≤ L in directions σ0, σ1. Every stack has |X^{σ0}_a|, |X^{σ1}_a| ≤ L.

*Step 2 (shape of the free pair).* Write I = σ0, J = σ1, K = σ2, L′ = σ3, and let w = w_{KL′} (Corollary 2(b)). For a brane with all six wrapping numbers nonzero, X^K = ±a·w and X^{L′} = ±b·w. Here a and b are each a product of one wrapping number dividing X^I and one dividing X^J; for the pair (K, L′) = (2, 3), a = |n²m³| and b = |m²n³|, and the other partitions are read off the table in Corollary 2(b). So 1 ≤ a, b ≤ H := L² = 36T_max². Put ν = |w| ≥ 1. Let A_K be the stacks with X^K < 0 and A_{L′} those with X^{L′} < 0. By Corollary 2(a) these are disjoint, consist of branes with all wrapping numbers nonzero, and on A_K we have X^K = −aν, X^{L′} = bν; on A_{L′}, X^K = a′ν′, X^{L′} = −b′ν′. By Corollary 2(b), with λ := u_{L′}/u_K:
 λb > a on A_K, and a′ > λb′ on A_{L′}.
So α := max_{A_K} a/b < λ < β := min_{A_{L′}} a′/b′ (with max ∅ = 0 and min ∅ = ∞).

*Step 3 (the identity with an explicit slope).* For every λ′ > 0 the tadpole gives
 Σ_a N_a (X^K_a + λ′ X^{L′}_a) = T^K + λ′T^{L′}. (∗)
If α < λ′ < β, every term of (∗) is ≥ 0. Terms from A_K are ν(λ′b − a) > 0, terms from A_{L′} are ν′(a′ − λ′b′) > 0, and every other stack has X^K, X^{L′} ≥ 0 by Corollary 2(a). Choose λ′ as follows. If A_K, A_{L′} ≠ ∅, write α = p/q and β = p′/q′ in lowest terms (p, q, p′, q′ ≤ H) and take the mediant λ′ = (p+p′)/(q+q′). If A_{L′} = ∅, take λ′ = H + 1. If A_K = ∅, take λ′ = 1/(H+1). In every case α < λ′ < β, λ′ ≤ H + 1, and the coefficients satisfy λ′b − a ≥ 1/(2H) on A_K and a′ − λ′b′ ≥ 1/(2H) on A_{L′}. The mediant numerators (p+p′)b − (q+q′)a and (q+q′)a′ − (p+p′)b′ are positive integers. If both sets are empty there is nothing to bound. Hence, from (∗),
 Σ_{A_K ∪ A_{L′}} N_a ν_a ≤ 2H(H+2) T_max ≤ 6H² T_max.
So M_K = Σ_{A_K} N_a a ν ≤ 6H³ T_max, M_{L′} ≤ 6H³ T_max, and P⁺_K, P⁺_{L′} ≤ T_max + 6H³T_max ≤ 7H³T_max.

*Step 4 (conclusion).* Every |X^I_a| ≤ max(P_I⁺, M_I) ≤ 7H³T_max = B(T). Wrapping numbers are bounded by Corollary 2(d). Each stack has some X^I_a ≥ 1 and N_a X^I_a ≤ P⁺_I, so N_a ≤ B(T) and Σ_a N_a ≤ Σ_I P_I⁺ ≤ 4B(T). ∎

*Remarks.* (1) [DT, §2.4] prove finiteness. Their step (c) is an argument by contradiction over an infinite family, and Step 3 makes it explicit. The mediant choice is the only new input; it is legitimate because (∗) holds for every λ′, not only for the physical λ. Bootstrapped, moduli-independent bounds and an exact count of all solutions on this orientifold are given in [LS]. Theorem 5 is a short self-contained explicit version: polynomial of degree 7 in T, valid for every T ∈ ℤ⁴_{≥0}, hidden sector included. (2) Tilted tori: replace m by m̃ = m + n/2 ∈ ½ℤ. Lemma 1 and Corollary 2(a)–(c) are unchanged. Every use of "nonzero integer ⇒ |·| ≥ 1" loses at most a factor 2 per m̃ factor, giving a bound C·T_max⁷ with an absolute constant C (not tracked; status PROVED up to the constant). (3) The bound does not depend on the number of stacks, so the number of distinct SUSY branes that can occur in any solution is finite, as in [DT].

## 4. Decidability and complexity of the SUSY problem

**Theorem 6 (PROVED).** On T⁶/(ℤ₂×ℤ₂) (bulk factorizable branes, untilted or tilted), SUSY-SPEC is decidable, with or without a hidden sector, with K-theory and with any linear massless-U(1) requirement added. An explicit algorithm:
1. Enumerate all multisets of stacks with |n|, |m|, N ≤ B(T) and Σ N ≤ 4B(T) that satisfy the tadpole and admissible sign patterns (Lemma 3(ii)).
2. Check K-theory and the prescribed spectrum on the visible stacks.
3. Solve the LP of Lemma 3(i) for common moduli.

*Proof.* Theorem 5 and Lemma 3. ∎

**Corollary 7 (complexity; PROVED).**
(a) For a fixed orientifold (fixed T), the set of accepted inputs is finite. SUSY-SPEC is therefore a finite language, decidable in linear time and in DLOGTIME-uniform AC⁰. The content of Theorems 5–6 is that the finite table is computable by an explicit procedure. Without an effective bound, finiteness alone gives decidability but no algorithm.
(b) For the uniform family in which T ∈ ℤ⁴_{≥0} is part of the input in unary, SUSY-SPEC ∈ NP. Certificate: the stacks, with poly(T) many stacks and entries ≤ poly(T); verification by integer arithmetic and one LP.
(c) NP-hardness of the uniform problem in (b): OPEN.

*Proof.* (a) The accepted spectra are those of the finitely many configurations of Theorem 5. Membership in a finite set of binary strings is AC⁰. (b) Theorem 5 and Lemma 3. ∎

The question "is SUSY-SPEC NP-complete?" therefore has a sharp answer. On a fixed orientifold it is trivial, a finite set. Hardness can only appear when the orientifold charge grows with the input, and that is open.

## 5. Bounded wrapping numbers without supersymmetry

**Theorem 8 (PROVED).** On untilted T⁶/ΩR, BOX-SPEC_1 is NP-complete under polynomial-time many-one reductions, with ranks in binary. So is BOX-SPEC_R with R part of the input (unary or binary). This holds already on instances whose prescribed spectrum is identically zero.

*Proof.* *Membership.* The certificate is 6k wrapping numbers in [−R, R]. Check coprimality, the tadpole (binary arithmetic), the K-theory parities and the spectrum.

*Hardness.* Reduce from SUBSET SUM: positive integers w₁, …, w_k, t, asking for S ⊆ [k] with Σ_S w_i = t [Karp]. Let T⁰ = 16, M = 64, and let D be the least power of 2 with D > 2(M(Σ w_i + t) + 2T⁰). The instance has 2k + 1 stacks, every prescribed intersection number, Sym and Anti equal to 0, and ranks
 N_{A_i} = Mw_i + D·8^i, N_{B_i} = D·8^i (1 ≤ i ≤ k), N_G = D·Σ_{i=1}^k 8^i + Mt − T⁰.
All ranks are even and positive.

(⇒) Given S, take three classes:
- O = (1,0)(1,0)(1,0), with X = (1,0,0,0);
- its anti-brane −O = (−1,0)(1,0)(1,0), with X = (−1,0,0,0);
- Z = (1,0)(1,0)(0,1), with X = 0.
Put A_i = O, B_i = Z for i ∈ S; A_i = Z, B_i = O for i ∉ S; G = −O. All three classes have (1,0) or (−1,0) on T²₁, so every I_ab, I_ab′, I_aa′ and I_{a,O6} contains a vanishing first factor. The spectrum is zero. Tadpole: X¹ = X² = X³ = 0 for all three classes, and
 Σ N X⁰ = Σ_{i∈S}(Mw_i + D8^i) + Σ_{i∉S} D8^i − N_G = M(Σ_S w_i − t) + T⁰ = T⁰.
Every rank is even, so every parity condition Σ_a N_a c(a) ∈ 2ℤ holds, whatever the complete list of K-theory probes is.

(⇐) In any realisation, every brane in the box [−1,1] has X⁰_a = n¹n²n³ ∈ {−1, 0, 1}. The X⁰ tadpole reads
 D Σ_i 8^i c_i + ℓ = 0, with c_i = X⁰_{A_i} + X⁰_{B_i} + X⁰_G ∈ [−3, 3] and ℓ = M Σ_i X⁰_{A_i} w_i + X⁰_G (Mt − T⁰) − T⁰.
Here |ℓ| < D/2. If some c_i ≠ 0 and i₀ is the largest such index, then |Σ c_i 8^i| ≥ 8^{i₀} − 3(8^{i₀} − 8)/7 > 1, a contradiction. So all c_i = 0 and ℓ = 0. Reducing ℓ = 0 modulo M gives T⁰(1 + X⁰_G) ≡ 0 (mod 64) with 0 ≤ T⁰(1 + X⁰_G) ≤ 32, so X⁰_G = −1. Then c_i = 0 gives X⁰_{A_i} + X⁰_{B_i} = 1, so X⁰_{A_i} ∈ {0, 1}, and ℓ = M(Σ_i X⁰_{A_i} w_i − t) = 0. So S = {i : X⁰_{A_i} = 1} solves the instance. ∎

*Remarks.* (1) The hardness lies entirely in the tadpole with ranks in binary: a knapsack phenomenon, in the spirit of the subset-sum hardness of rank decompositions in [Rej] and of the flux landscape in [DD]. No intersection gadget is used. The construction needs an anti-brane (the stack G). (2) Strong NP-hardness (ranks in unary): OPEN. With fixed R and unary ranks, a reduction must use non-zero prescribed intersections between variable stacks, and hence spectrum gadgets for factorizable branes. (3) The repository theorem that every fixed bilinear map is NP-complete in a box (FeasibleManinBilinearSystems) is not applicable verbatim. Its rows are integer combinations of pairings with separate left and right unknowns, whereas here every row is a single degree-6 product, prescribed on the complete pattern of pairs. (4) T⁶/(ℤ₂×ℤ₂): membership in NP holds by the same certificate. The reduction above fails as stated, because the three nonzero tadpoles T¹, T², T³ must be supplied by extra stacks, which can then absorb the target in the X⁰ direction. Hardness there: OPEN. (5) BOX-SPEC with a fixed number k of stacks and fixed R is in P: there are |box|^{6k} = O(1) class assignments, each checked in polynomial time.

## 6. Bounded number of stacks

**Proposition 9 (PROVED).** With k = 1 (no hidden sector), non-SUSY factorizable realisability is decidable on both orientifolds.

*Proof.* N₁X₁ = T. On T⁶/(ℤ₂×ℤ₂) every T^I ≠ 0, so all six wrapping numbers are nonzero and bounded by max|X^I| (each divides some X^I): a finite search. On T⁶/ΩR, X₁ = (16/N₁, 0, 0, 0) forces all n^i ≠ 0 and at most one m^i ≠ 0. Then I_{11′} = −8∏n^im^i = 0 and I_{1,O6} = −8m¹m²m³ = 0, so the spectrum is zero. The input is accepted iff it is the zero spectrum, N₁ | 16, and the K-theory parities hold for the brane with all m^i = 0 or for one with a single free m^i (a parity condition on N₁ and that m^i): decidable. ∎

**Status of k\*.**
- SUSY: decidable for every k (Theorem 6), so k\*_SUSY = ∞.
- Non-SUSY, general integral classes, full UV spectrum: decidable for every k, by the lattice-content theorem of the companion package PriorArtAndRulesForBraneLandscapeDecidability (complete even × odd pattern). Few-unknown universality (13 unknowns over ℕ [MR]; 9 over ℕ [Jones]; 11 over ℤ [Sun]; 9 over ℤ, preprint, arXiv 2609.01594, CONDITIONAL on that preprint) can only enter where spectrum information is lost: low-energy merging of representations, or a free hidden sector with unprescribed visible–hidden sums.
- Non-SUSY, factorizable: k = 1 decidable (Proposition 9); k ≥ 2 OPEN.
- General principle (PROVED, elementary). Suppose a Σ⁰₁-hardness reduction from Diophantine equations satisfies two conditions: the number of stacks depends only on the shape of the polynomial (its monomial support), and the coefficients enter only through prescribed numbers (ranks, intersection numbers). Then applying it to one fixed universal polynomial U(a; x) with the parameter a in the coefficients gives a constant K_U with the k ≤ K_U problem Σ⁰₁-complete, so k\* ≤ K_U < ∞. The number of unknowns of U is not the governing measure, since each stack pair yields one equation. The relevant measure is the number of equations in a straight-line (quadratic) presentation of U. No numerical value of k\* is claimed.

## 7. Tachyon-free and anti-brane regimes

**Proposition 10 (PROVED).** TF-SPEC is in Σ⁰₁. Its restriction to a box (R in unary, ranks in binary) is in NP, and on T⁶/ΩR it is NP-hard by the instances of Theorem 8, with tachyon-freedom imposed at chiral intersections, of which those instances have none.

*Proof.* For fixed integer data, the existence of U ∈ ℝ³_{>0} satisfying the angle inequalities is a first-order sentence over ℝ in three variables. Indeed z^i_b z̄^i_a has polynomial coordinates in U_i, and comparisons of sums of arguments in [0, π] reduce, after a bounded case split, to sign conditions on polynomials of bounded degree. It is decidable [Tarski]. In the box case the polynomials have bounded degree and polynomial bit size, and the number of variables is 3, so the existential theory of the reals in a fixed number of variables decides it in polynomial time [BPR]. ∎

Hardness of unrestricted TF-SPEC: OPEN. Tachyon-freedom is an open condition, the SUSY locus lies on its boundary, and no finiteness theorem analogous to Theorem 5 is known for it.

**Anti-branes.**
- Under SUSY they are excluded automatically: Re ∏ z > 0 is violated by −Π.
- Without SUSY and with anti-branes allowed, Theorem 8 applies. Its proof uses an anti-brane.
- Without SUSY but with anti-branes forbidden (every stack quasi-calibrated, Re ∏ z_a > 0 at the common U), positivity Σ_a N_a Re ∏ z_a = u·T still holds. But Re ∏ z_a can be arbitrarily small, and the pairwise lemma fails. Box version: in NP; hardness OPEN. Unbounded version: OPEN.

## 8. Regime table

| Regime (fixed orientifold, factorizable branes unless stated) | Status |
|---|---|
| T⁶/ΩR, SUSY | only the zero spectrum; decidable in linear time (PROVED) |
| T⁶/(ℤ₂×ℤ₂), SUSY, fixed T | finite language; explicit bound 326592·T_max⁷; AC⁰ (PROVED) |
| T⁶/(ℤ₂×ℤ₂), SUSY, T in unary as input | in NP (PROVED); NP-hard: OPEN |
| T⁶/ΩR, non-SUSY, box R = 1 or R in input, binary ranks, anti-branes allowed | NP-complete (PROVED) |
| same with unary ranks | in NP; NP-hard: OPEN |
| T⁶/(ℤ₂×ℤ₂), non-SUSY, box, binary ranks | in NP (PROVED); NP-hard: OPEN |
| any, non-SUSY, box, fixed k | P (PROVED) |
| non-SUSY, k = 1 | decidable (PROVED) |
| non-SUSY, general integral classes, full UV spectrum, any k | decidable (companion package PriorArtAndRulesForBraneLandscapeDecidability) |
| non-SUSY, factorizable, unbounded | in Σ⁰₁ (trivial); Σ⁰₁-hard: OPEN here |
| tachyon-free, box, binary ranks, T⁶/ΩR | NP-complete (PROVED, TF at chiral intersections) |
| tachyon-free, unbounded | in Σ⁰₁ (PROVED); hardness OPEN |
| non-SUSY, anti-branes forbidden | box: in NP; hardness OPEN |

## References

- [AFIRU] G. Aldazabal, S. Franco, L. E. Ibáñez, R. Rabadán, A. M. Uranga, hep-th/0011073.
- [BKL] R. Blumenhagen, B. Körs, D. Lüst, hep-th/0012156.
- [BCLS] R. Blumenhagen, M. Cvetič, P. Langacker, G. Shiu, hep-th/0502005.
- [CSU] M. Cvetič, G. Shiu, A. M. Uranga, hep-th/0107143, hep-th/0107166.
- [DT] M. R. Douglas, W. Taylor, hep-th/0606109.
- [LS] G. J. Loges, G. Shiu, arXiv 2206.03506.
- [KW] V. Kumar, J. D. Wells, hep-th/0604203.
- [Uranga] A. M. Uranga, hep-th/0011048.
- [DD] F. Denef, M. R. Douglas, hep-th/0602072.
- [Rej] A. Rej, arXiv 1212.3912.
- [Karp] R. M. Karp (1972), SUBSET SUM.
- [Khachiyan] L. G. Khachiyan (1979), linear programming.
- [Tarski] A. Tarski (1951).
- [BPR] S. Basu, R. Pollack, M.-F. Roy, Algorithms in Real Algebraic Geometry.
- [MR] Yu. Matiyasevich, J. Robinson (1975).
- [Jones] J. P. Jones (1982).
- [Sun] Z.-W. Sun, arXiv 1704.03504 and 2609.01594.
- Repository package FeasibleManinBilinearSystems (Dugongue/MathProofs).
