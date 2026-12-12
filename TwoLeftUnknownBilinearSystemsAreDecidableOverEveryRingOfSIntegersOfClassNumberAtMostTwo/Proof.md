# Two-left-unknown bilinear systems are decidable over every ring of S-integers of class number at most two

Status: written proof, not independently audited.

## 0. Setting, inputs and notation

We use the notation of TwoLeftUnknownBilinearSystemsOverEveryRingOfSIntegersAreDecidableOffTheUnitOrbitBranch, cited as [U], and of TheUnitOrbitBranchOfTwoLeftUnknownBilinearSystemsHasAKummerObstructionBeyondTheNormClassTest, cited as [KO]. R = O_{K,S}, H = H_R is the class field of R (so that for a prime q ∉ S, unramified in H, the Artin symbol (q, H/K) is the class [q] ∈ Cl(R)).

**External inputs.**

- (ERH) Alpöge et al. (Dec 2026, confirmed), statement 1: the Riemann hypothesis for the Dedekind zeta function of every number field.
- (Le) H. W. Lenstra Jr., *On Artin's conjecture and Euclid's algorithm in global fields*, Invent. Math. 42 (1977). Setting of §2 there: K a number field, F/K finite Galois, C ⊆ Gal(F/K) a union of conjugacy classes, W ⊆ K^× finitely generated of rank r ≥ 1 modulo torsion, k ≥ 1. M(K, F, C, W, k) is the set of primes p of K with (p, F/K) ⊆ C, ord_p(w) = 0 for w ∈ W, and [k_p^× : image of W] dividing k. For a prime l let q(l) be the least power of l not dividing k, and L_l = K(ζ_{q(l)}, W^{1/q(l)}).
  - (Le 2.5) For p outside a finite set (p ∤ 2·∏ supports of W), the index divides k iff p does not split completely in any L_l.
  - (Le 4.6) Let h be the product of the primes l with W ⊆ K^{×q(l)}. If M is infinite, there is σ ∈ Gal(F(ζ_h)/K) with σ|_F ∈ C and σ|_{L_l} ≠ id for every l with L_l ⊆ F(ζ_h). Conversely, if such σ exists and the Riemann hypothesis holds for the Dedekind zeta functions of the fields L_n (Le 3.1), then M is infinite and has positive density.
  
  By (ERH) the converse half of (Le 4.6) is unconditional in our convention.

**The question FTA.** Data: a finite extension K′/K (K′ = K(θ) for a root θ of g; K′ = K in the split case), a class c ∈ Cl(R), a finitely generated Γ₀ ⊆ K^× of rank r ≥ 1, an element a ∈ K′^×, and a finite set Σ of primes of K. FTA asks whether there is a prime q′ of K′, of residue degree 1 over q = q′ ∩ K, with q ∉ Σ ∪ S, [q] = c, such that Γ₀ and a are q′-units and a mod q′ lies in the image of Γ₀ in k_{q′}^× = k_q^×.

By [KO] Proposition 2.1 (with the non-split case as in [KO] §4: replace K by K(θ_i) and ask for degree-one primes), when Cl(R) has order 2 the unit-orbit branch (UO) of [U] §4 holds iff FTA holds for one of finitely many computable data (coset z_jΓ₀ with capped types and exponents giving target class c, root θ_i of g, a = z_j⁻¹θ_i, Σ = Σ₁). Here Γ₀ has positive rank by the definition of (UO) ([U] §4: Γ₀ infinite), and the types are constant on the cosets after capping ([U] Theorem B(1)).

## 1. FTA as a union of Lenstra sets

For k ≥ 1 put F_k = HK′ · K′(ζ_k, a^{1/k}), a finite Galois extension of K′, and

  C_k = { σ ∈ Gal(F_k/K′) : σ|_H = c and σ fixes K′(ζ_k, a^{1/k}) },

which is stable under conjugation because H/K is abelian. Put M_k = M(K′, F_k, C_k, Γ₀, k).

**Lemma 1.1.** Let 𝔈 be the finite set of primes q′ of K′ that divide 2, divide some generator of Γ₀ or a, are ramified in HK′/K′, or lie over Σ ∪ S. For q′ ∉ 𝔈 of residue degree 1 over K, q′ is an FTA witness iff q′ ∈ M_k for some k, and then one may take k = i(q′) := [k_{q′}^× : ⟨Γ₀ mod q′⟩].

*Proof.* Write N = #k_{q′}^×; the group is cyclic, so its subgroup of index i (for i | N) is the set of i-th powers.

(⇐) Let q′ ∈ M_k. Then (q′, HK′/K′) restricts to c on H, so [q] = c (residue degree 1). The index i of ⟨Γ₀ mod q′⟩ divides k. Since q′ splits completely in K′(ζ_k, a^{1/k}), k | N and a is a k-th power mod q′, hence an i-th power, hence in ⟨Γ₀ mod q′⟩.

(⇒) Let q′ be a witness and i = i(q′). Then i | N and a is an i-th power mod q′. As q′ ∤ i·a, the polynomial X^i − a splits into distinct linear factors mod q′, so q′ splits completely in K′(ζ_i, a^{1/i}) (Dedekind–Kummer). Hence (q′, F_i/K′) ⊆ C_i, and the index i divides i. ∎

So FTA has a witness outside 𝔈 iff some M_k has an element outside 𝔈. Witnesses inside 𝔈 are finitely many candidates, each decided by a finite computation in k_{q′}^× (or, for q′ dividing a generator, by computing the image of z_jΓ₀ modulo q′ as in [U] Lemma 2.2).

## 2. Primes outside a finite set P play no role

Fix a non-torsion γ ∈ Γ₀. Let c(K′) > 0 be an effective lower bound for the absolute logarithmic height of non-torsion elements of K′ (Dobrowolski, or Voutier's explicit form). If γ = y^l with y ∈ K′ then h(y) = h(γ)/l, so l ≤ B₁ := h(γ)/c(K′). Let B₀ = max(B₁, largest prime factor of h_R = |Cl(R)|, 2), and let

  P = { primes l ≤ B₀ }.

P is computable, and it is closed under l ↦ (prime divisors of l − 1).

**Lemma 2.1.** Let k be P-supported (every prime factor in P), and let l ∉ P. Then L_l = K′(ζ_l, Γ₀^{1/l}) is not contained in F_k(ζ_h), and l ∤ h.

*Proof.* (a) l | [L_l : K′]. If Γ₀ ⊆ K′(ζ_l)^{×l}, write γ = y^l with y ∈ K′(ζ_l). Put m = [K′(ζ_l):K′]; m divides l − 1, so gcd(m, l) = 1. Taking norms, γ^m = N(y)^l. Choose integers u, v with um + vl = 1; then γ = (N(y)^u γ^v)^l ∈ K′^{×l}, contradicting l > B₁. So [L_l : K′(ζ_l)] is a nontrivial power of l. The same argument shows Γ₀ ⊄ K′^{×l}, so l ∤ h.

(b) l ∤ [F_k(ζ_h) : K′]. This degree divides [HK′:K′] · [K′(ζ_{kh}):K′] · k, because the Kummer part K′(ζ_{kh}, a^{1/k})/K′(ζ_{kh}) has degree dividing k. The prime factors are: those of h_R (all ≤ B₀), those of kh (in P, since h is P-supported by (a)), and those of l′ − 1 for l′ | kh (smaller than l′ ≤ B₀). None equals l > B₀.

(a) and (b) together exclude L_l ⊆ F_k(ζ_h). ∎

**Definition 2.2 (the condition Crit(k)).** For P-supported k, write e_l = v_l(k) and A_l(e) = K′(ζ_{l^e}, Γ₀^{1/l^e}). Let 𝔽_k be the compositum of F_k and the A_l(e_l + 1), l ∈ P. Crit(k) says: there is σ ∈ Gal(𝔽_k/K′) such that

1. σ|_H = c;
2. σ fixes ζ_k and a^{1/k};
3. σ|_{A_l(e_l+1)} ≠ id for every l ∈ P.

Crit(k) is decidable for each k: it is a finite computation in a computable Galois group.

**Proposition 2.3.** Assume (ERH).

1. If Crit(k) holds for some P-supported k, then M_k is infinite, so FTA has witnesses outside every finite set.
2. If q′ ∉ 𝔈 (of residue degree 1, unramified in 𝔽_{i_P}) is an FTA witness with index i, then Crit(i_P) holds, where i_P is the P-part of i.

*Proof.* (1) In Lenstra's notation for M_k, q(l) = l^{e_l+1} and L_l = A_l(e_l+1) for l ∈ P, while h is P-supported (Lemma 2.1). Restrict σ to F_k(ζ_h). This field lies in 𝔽_k, because h is squarefree and P-supported and ζ_l ∈ A_l(e_l+1) for each l ∈ P. Then σ|_{F_k} ∈ C_k by 1–2. For each l with L_l ⊆ F_k(ζ_h) we have l ∈ P (Lemma 2.1), and σ|_{L_l} ≠ id by 3. So the σ of (Le 4.6) exists, and M_k is infinite with positive density, by (Le 4.6) and (ERH).

(2) Take σ = Frob_{q′} on 𝔽_{i_P}. Then 1 holds since [q] = c. 2 holds since q′ splits completely in K′(ζ_i, a^{1/i}) (proof of Lemma 1.1) and i_P | i. For l ∈ P, q(l) = l^{v_l(i)+1} does not divide i, so by (Le 2.5) q′ does not split completely in A_l(v_l(i)+1), which is 3. ∎

Positive density among all primes of K′ implies infinitely many witnesses of absolute residue degree 1, hence of residue degree 1 over K. So part (1) gives FTA witnesses of the required kind.

## 3. Bounding the exponents

Fix l ∈ P. Put

  β_l = v_l(h_R) + Σ_{l′∈P, l′≠l} v_l(l′ − 1).

**Lemma 3.1 (degree bound away from l).** Let N₀ be a compositum of HK′ with fields K′(ζ_{l′^m}, Γ₀^{1/l′^m}, a^{1/l′^m}) for primes l′ ∈ P ∖ {l} and integers m. Then v_l([N₀ : K′]) ≤ β_l.

*Proof.* [N₀:K′] divides h_R times the product of the degrees [K′(ζ_{l′^m}):K′] (each dividing l′^{m−1}(l′ − 1)) and Kummer degrees that are powers of l′. ∎

**ℓ-adic tower of a single element.** Let x ∈ K′^× be non-torsion, Φ_x = K′(ζ_{l^∞}, x^{1/l^∞}) and Φ_x(E) = K′(ζ_{l^E}, x^{1/l^E}). We use two standard facts from ℓ-adic Kummer theory for 𝔾_m.

- (C) There is a computable E_cyc with Gal(K′(ζ_{l^∞})/K′(ζ_{l^E})) ≅ 1 + l^E ℤ_l for all E ≥ E_cyc (E_cyc ≥ 2 if l = 2). Indeed, K′ ∩ ℚ(ζ_{l^∞}) is a computable finite extension of ℚ.
- (D) Put d_E(x) = max{ d ≤ E : x ∈ μ_{l^{E−d}} · K′(ζ_{l^E})^{×l^d} }. Then d_E(x) is non-decreasing in E and bounded by d_∞(x) = max{ d : K′(x^{1/l^d}) ⊆ K′(ζ_{l^∞}) }. The value d_∞(x) is finite and computable: a root of x in an abelian extension of K′ has height h(x)/l^d, and non-torsion heights in abelian extensions of K′ are bounded below effectively (Amoroso–Zannier), so d is bounded. For each d, containment of the finite Galois extension K′(ζ_{l^d}, x^{1/l^d}) in K′(ζ_{l^∞}) is decided inside K′(ζ_{l^{2d+c}}) by comparing degrees. Hence E_x := min{E ≥ E_cyc : d_E(x) = d_∞(x)} is computable by search.

  For E ≥ E_x, the Kummer degree [Φ_x(E) : K′(ζ_{l^E})] equals l^{E − d_∞(x)}. The same holds over K′(ζ_{l^{E+1}}), because d_E(x) ≤ d′_E(x) ≤ d_{E+1}(x) for the analogous quantity d′_E over K′(ζ_{l^{E+1}}). Moreover, the group 𝒢_E = Gal(Φ_x/Φ_x(E)) is, in Kummer–cyclotomic coordinates (κ, χ), the full congruence group {(v, u) : v ∈ l^{E−d_∞}ℤ_l, u ∈ 1 + l^Eℤ_l}. Therefore its subgroup of l-th powers is 𝒢_{E+1}: (v, u)^l = (v(1 + u + … + u^{l−1}), u^l), with 1 + u + … + u^{l−1} ∈ l·ℤ_l^×.

**Lemma 3.2.** For x non-torsion and E ≥ E_x: (i) ζ_{l^{E+1}} ∉ Φ_x(E); (ii) x^{1/l^{E+1}} ∉ K′(ζ_{l^∞}) · Φ_x(E); (iii) every Galois extension J ⊆ Φ_x of K′ with v_l([J:K′]) ≤ β lies in Φ_x(E_x + β).

*Proof.* (i) By (D), [Φ_x(E)·K′(ζ_{l^{E+1}}) : K′(ζ_{l^{E+1}})] = l^{E−d_∞} = [Φ_x(E) : K′(ζ_{l^E})]. Since [K′(ζ_{l^{E+1}}) : K′(ζ_{l^E})] = l by (C), the compositum has degree l·[Φ_x(E):K′(ζ_{l^E})] over K′(ζ_{l^E}). So ζ_{l^{E+1}} ∉ Φ_x(E).

(ii) Over 𝒦 = K′(ζ_{l^∞}), the Kummer degree of x^{1/l^n} is l^{n − d_∞} for every n ≥ d_∞, so x^{1/l^{E+1}} ∉ 𝒦(x^{1/l^E}).

(iii) The image of the pro-l group 𝒢_{E_x} in Gal(J/K′) is an l-group of order at most l^β, so its exponent divides l^β. It is therefore killed by 𝒢_{E_x}^{l^β}, which equals 𝒢_{E_x+β}. Hence 𝒢_{E_x+β} ⊆ Gal(Φ_x/J). ∎

**Proposition 3.3 (exponent reduction).** Define E*_l as follows. If a is non-torsion, E*_l = max(E_a, E_a + β_l) + 1. If a is torsion, fix a non-torsion γ ∈ Γ₀ and put E*_l = E_γ + β_l + 1. Then: if Crit(k) holds with e = v_l(k) > E*_l, Crit(k′) holds for some k′ with v_{l′}(k′) = v_{l′}(k) for l′ ≠ l and v_l(k′) ≤ E*_l.

*Proof.* Let σ witness Crit(k).

*Step 0 (normalise e).* Let e* = max{e′ ≤ e : σ fixes A_l(e′)} (e* ≥ 0). Then σ fixes ζ_{l^{e*}} and a^{1/l^{e*}}, since e* ≤ e, and σ is nontrivial on A_l(e* + 1). If e* < e, A_l(e*+1) ⊆ A_l(e+1); otherwise this is part of Crit(k). So σ witnesses Crit(k*) for k* = k·l^{e* − e}. If e* ≤ E*_l we are done. So assume e* = e > E*_l, so that σ fixes A_l(e).

*Step 1.* Put E = E*_l − 1 < e. Let N₀ be the compositum of HK′ and, for l′ ∈ P ∖ {l}, the fields A_{l′}(e_{l′}+1) and K′(ζ_{l′^{e_{l′}}}, a^{1/l′^{e_{l′}}}); this is a field as in Lemma 3.1. Put T_E = K′(ζ_{l^E}, a^{1/l^E}) and 𝔐 = N₀T_E. Choose y_E as follows: if a is non-torsion, y_E = ζ_{l^{E+1}} and Φ = Φ_a; if a is torsion, y_E = γ^{1/l^{E+1}} and Φ = Φ_γ. In both cases T_E ⊆ Φ (for torsion a, T_E ⊆ K′(ζ_{l^∞}) ⊆ Φ_γ) and y_E ∈ A_l(E+1) ∩ Φ.

*Claim: y_E ∉ 𝔐.* The extensions Φ/K′ and N₀/K′ are Galois and T_E ⊆ Φ. By Dedekind's modular law in Gal(ΦN₀/K′), Φ ∩ N₀T_E = T_E · (Φ ∩ N₀). By Lemmas 3.1 and 3.2(iii), Φ ∩ N₀ ⊆ Φ(E_x + β_l) ⊆ Φ(E) (x = a or γ). If a is non-torsion, T_E = Φ_a(E), and y_E = ζ_{l^{E+1}} ∉ Φ_a(E) by Lemma 3.2(i). If a is torsion, T_E·Φ_γ(E) ⊆ K′(ζ_{l^∞})·Φ_γ(E), and y_E = γ^{1/l^{E+1}} is not in it by Lemma 3.2(ii). Either way y_E ∉ Φ ∩ 𝔐, and y_E ∈ Φ, so y_E ∉ 𝔐.

*Step 2.* Since y_E ∉ 𝔐, there is ρ ∈ Gal(𝔐(y_E)/𝔐) with ρ(y_E) ≠ y_E. Extend σ|_{𝔐(y_E)} and ρ to the compositum 𝔽 of 𝔽_k with 𝔐(y_E), and put σ′ = σρ. Let k′ = k·l^{E − e}. We check Crit(k′) for σ′ restricted to 𝔽_{k′}.

1. σ′|_H = σ|_H = c, because ρ fixes N₀ ⊇ H.
2. σ′ fixes ζ_{k′} and a^{1/k′}. The l′-parts for l′ ≠ l lie in N₀, which ρ fixes and σ fixes. The l-part lies in T_E, which ρ fixes, and σ fixes it since E < e.
3. For l′ ≠ l, A_{l′}(e_{l′}+1) ⊆ N₀, so σ′ agrees with σ there and is nontrivial. For l: y_E ∈ A_l(E+1) ⊆ A_l(e), which σ fixes, so σ′(y_E) = σ(ρ(y_E)) = ρ(y_E) ≠ y_E. Here we used that σ fixes A_l(e) ∋ ρ(y_E): ρ(y_E) is again an element of A_l(E+1) (a Galois conjugate over K′, and A_l(E+1)/K′ is Galois). So σ′ is nontrivial on A_l(E+1).

Hence Crit(k′) holds with v_l(k′) = E < E*_l. ∎

## 4. The decision procedure

**Theorem 4.1.** Assume (ERH), which holds by Alpöge statement 1. FTA is decidable, uniformly in its data.

*Proof.* Compute P, the exceptional set 𝔈, and E*_l for l ∈ P. FTA holds iff either

- (a) some prime of 𝔈 is a witness, a finite computation; or
- (b) Crit(k) holds for some k = ∏_{l∈P} l^{e_l} with 0 ≤ e_l ≤ E*_l, a finite list of finite Galois computations.

Indeed, (b) ⇒ FTA by Proposition 2.3(1). Conversely, a witness outside 𝔈 can be chosen unramified in 𝔽_{i_P}: if Crit holds anywhere, witnesses are infinite; if a witness exists at all, choose one, then Proposition 2.3(2) and induction with Proposition 3.3, one prime of P at a time, give (b). A witness ramified in 𝔽_{i_P} but outside 𝔈 would divide i_P, hence lie above a prime of P. Add the finitely many primes above P to 𝔈 and test them in (a). ∎

**Corollary 4.2.** Over every R = O_{K,S} with |Cl(R)| = 2, the unit-orbit branch (UO) of BLIN_2(R) is decidable. With [U] (all other branches) and TwoLeftUnknownBilinearSystemsAreDecidableOverEveryPrincipalRingOfSIntegers (|Cl(R)| = 1), BLIN_2(R) is decidable for every ring of S-integers of every number field with class number at most 2.

*Proof.* By [KO] Proposition 2.1, (UO) on each of the finitely many computable cosets, roots and exponent choices is an instance of FTA. ∎

**Corollary 4.3 (single-prime layer, every class group).** For every R and every class t, the question "is there a coset z_jΓ₀ (with types), a z in it, and a single prime q ∉ Σ₁′ ∪ S of class t dividing g(z)?" is decidable. If it has a positive answer, so does (UO) with target t.

*Proof.* The same reduction as [KO] Proposition 2.1, with c replaced by t. ∎

## 5. Examples

**Example 5.1 ([KO] Example 3.1).** K = ℚ(√−5), H = K(i), Γ₀ = ⟨π²⟩ with π = 3 + 2√−5, a = −1, c the nontrivial class. Crit(k) fails for every k, and the procedure returns "no", in agreement with [KO] Theorem 3.2. The failing condition is at l = 2: σ(i) = −i together with σ fixing a^{1/2^{e}}.

**Example 5.2 (the variant left open in [KO]).** Same K, H, c, a = −1, but Γ₀ = ⟨π⟩. This instance is solvable, and the proof needs only Chebotarev. π generates a prime above 29, so K(√π)/K is ramified at (π), while H/K is unramified. Hence K(√π) ∩ H = K, and there are infinitely many primes q with σ_q(i) = −i and σ_q(√π) = −√π. For such q, [q] = c, and Nq ≡ 3 mod 4 because −1 is not a square mod q, so v_2(Nq − 1) = 1. π is a non-square mod q, so the index of ⟨π mod q⟩ is odd, and then −1, the unique element of order 2, lies in ⟨π mod q⟩. So a ∈ ⟨Γ₀ mod q⟩ with [q] = c.

## 6. What is not proved

- Products of several prime classes when |Cl(R)| ≥ 3. A single z must make two or more primes q₁, q₂ divide g(z) simultaneously, and the discrete-logarithm cosets must be compatible modulo gcd(ord_{q₁}, ord_{q₂}). Lenstra's sets do not cover this joint condition. The single-prime layer (Corollary 4.3) is the only part decided for |Cl(R)| ≥ 3.
- Complexity: we do not claim NP membership on (UO). Lenstra's theorem gives infinitude, not an explicit least witness.

## References

[U] TwoLeftUnknownBilinearSystemsOverEveryRingOfSIntegersAreDecidableOffTheUnitOrbitBranch. [KO] TheUnitOrbitBranchOfTwoLeftUnknownBilinearSystemsHasAKummerObstructionBeyondTheNormClassTest. TwoLeftUnknownBilinearSystemsAreDecidableOverEveryPrincipalRingOfSIntegers. L. Alpöge et al. (Dec 2026, confirmed), statement 1 (ERH). H. W. Lenstra Jr., Invent. Math. 42 (1977), 201–224, (2.5), (3.1), (4.6). D. A. Cooke, P. J. Weinberger (GRH Artin densities in number fields). E. Dobrowolski; P. Voutier (Lehmer-type bounds); F. Amoroso, U. Zannier (heights in abelian extensions). Kummer theory for 𝔾_m (Bashmakov, Ribet; A. Perucca, P. Sgobba, S. Tronto for explicit Kummer degrees).
