# Simultaneous discrete logarithms modulo varying primes are decidable over every number field: proofs

Status: written proof, not independently audited.

## 0. The problem and the inputs

We use the notation of [TF] = TwoLeftUnknownBilinearSystemsAreDecidableOverEveryRingOfSIntegersWhenTheUnitOrbitTargetsAreTorsionFree, §0 and §3, and of [C2] = TwoLeftUnknownBilinearSystemsAreDecidableOverEveryRingOfSIntegersOfClassNumberAtMostTwo.

**Data.** A number field K; a finitely generated Γ ⊆ K^× of positive rank, written Γ = μ_Γ × Γ_f with Γ_f free of rank r ≥ 1; a finite abelian extension H/K; finite extensions K′_1, …, K′_m of K; an integer s ≥ 1; for each i ≤ s an index r(i) ≤ m, a target b_i ∈ K′_{r(i)}^× and a class c_i ∈ Gal(H/K); a finite set 𝔈 of primes of K containing the primes dividing the supports of Γ and of the b_i, the primes ramified in H K′_j / K, and the primes above the finite set P of [TF] §0 (computed from these data in the same way).

**Problem SDL.** Are there γ ∈ Γ and primes 𝔮_1, …, 𝔮_s, with 𝔮_i a prime of K′_{r(i)} of residue degree 1 over q_i = 𝔮_i ∩ K, the q_i pairwise distinct and outside 𝔈, Frob_{q_i}|_H = c_i, and

  γ ≡ b_i (mod 𝔮_i) for all i?

Splitting γ = ζγ_f with ζ ∈ μ_Γ is a finite case split; for each ζ the targets become ζ^{-1}b_i, and we write b_i again. So from now on γ ∈ Γ_f. This is the problem JFTA of [TF] §1 (distinct version), with arbitrary targets. In [TF] it was decided under the hypothesis (TF) that each W_i = ⟨Γ_f, b_i⟩ is torsion-free. Here no hypothesis is made.

**Inputs.**
- (ERH) The Riemann hypothesis for Dedekind zeta functions: Alpöge et al. (Dec 2026, confirmed), statement 1.
- (Le) Lenstra, Invent. Math. 42 (1977), (2.5) and (4.6), as recorded in [C2] §0 and [TF] §0.
- (OI) Open image for Kummer theory of 𝔾_m (Bashmakov; Ribet 1979; computable form: Perucca–Sgobba–Tronto), as recorded in [TF] §0: for W′ ⊆ K′^× free of rank ρ ≥ 1 and a prime l, Φ = K′(ζ_{l^∞}, W′^{1/l^∞}) has Gal(Φ/K′) ⊆ Hom(W′, ℤ_l(1)) ⋊ ℤ_l^×, containing G(l^c) = l^c·Hom(W′, ℤ_l(1)) ⋊ (1 + l^cℤ_l) for a computable c = c_l(W′) ≥ 1 (≥ 2 if l = 2), and Gal(Φ/Φ(E)) = G(l^E) for E ≥ c, where Φ(E) = K′(ζ_{l^E}, W′^{1/l^E}).
- (AKE) The first-order theory of the field ℚ_l is decidable, for every prime l (Ax–Kochen 1965; Ershov 1965).

## 1. What carries over from [TF] without (TF)

Fix the case data. For each i put K′ = K′_{r(i)}, W_i = ⟨Γ_f, b_i⟩ ⊆ K′^×, and choose a decomposition W_i = μ_{W_i} × W′_i with W′_i free (computable: multiplicative relations in a number field are computable). Write l^{j_i} for the order of the l-primary part of μ_{W_i}.

Recall from [TF] §§3–4: the fields Ω_i(ν_i) = H K′_i · ∏_{l∈P} K′_i(ζ_{l^{ν_{i,l}+1}}, W_i^{1/l^{ν_{i,l}+1}}), the Kummer characters κ_σ: W_i → μ_{l^ν} of an element σ of exact level ν at l, the joint conditions JP_l, and *configurations*: tuples σ_i ∈ Gal(Ω_i(ν_i)/K′_i) with σ_i|_H = c_i, σ_i of exact level ν_{i,l} at every l ∈ P, and JP_l for every l ∈ P.

**Lemma 1.1.** Assume (ERH). SDL (for the case data) holds iff a configuration exists at some level vector (ν_{i,l}).

*Proof.* (⇐) is [TF] Proposition 4.1. Its proof uses (Le) with W = Γ_f, which is free in all cases, and the index exponents e_l of Γ_f defined by κ_{σ_i}(Γ_f) = μ_{l^{ν−e_l}}. It does not use (TF). Conjugating σ_i by τ replaces κ_{σ_i} by κ_{σ_i}^{χ(τ)} on all of W_i, torsion included, because W_i ⊆ K′ is fixed by τ; so kernels, hence JP_l, are unchanged for the realised primes. Lemma 3.1 of [TF] (the CRT split) does not use (TF).

(⇒) is the first paragraph of the proof of [TF] Proposition 4.2: the Frobenius elements of a witness form a configuration at their own levels ν_{i,l} = v_l(Nq_i − 1). This paragraph does not use (TF). ∎

So everything reduces to deciding whether a configuration exists at *some* level. [TF] did this by bounding the levels, which needed (TF). We instead write the existence of a configuration, at unspecified level, as finitely many first-order sentences over the fields ℚ_l, l ∈ P.

## 2. The profinite Galois group is a fibre product over a finite level

Fix i and drop it from the notation: K′, W = μ_W × W′, Φ_l = K′(ζ_{l^∞}, W′^{1/l^∞}) for l ∈ P. Note K′(ζ_{l^n}, W^{1/l^n}) ⊆ K′(ζ_{l^{n+j}}, W′^{1/l^n}), since the roots of torsion elements are roots of unity; so all the fields Ω(ν) lie in Ω^∞ = HK′·∏_{l∈P}Φ_l.

Put β_l = v_l([HK′:K′]) + Σ_{l′∈P∖{l}} v_l(l′ − 1), E_l = c_l(W′) + β_l, and M^E = HK′·∏_{l∈P}Φ_l(E_l), a finite Galois extension of K′, computable.

**Lemma 2.1 (intersection).** Let N_l = HK′·∏_{l′∈P∖{l}}Φ_{l′}. Then Φ_l ∩ N_l ⊆ Φ_l(E_l).

*Proof.* Gal(N_l/K′) is a closed subgroup of Gal(HK′/K′) × ∏_{l′≠l} Gal(Φ_{l′}/K′). For l′ ≠ l, Gal(Φ_{l′}/K′) ⊆ ℤ_{l′}^ρ ⋊ ℤ_{l′}^×; its normal subgroup ℤ_{l′}^ρ ⋊ (1 + l′ℤ_{l′}) (with 1 + 4ℤ_2 if l′ = 2) is pro-l′ with quotient of order dividing l′ − 1 (or 2 if l′ = 2). So every pro-l subgroup of Gal(Φ_{l′}/K′) is finite of order dividing l^{v_l(l′−1)}, and every pro-l subgroup of Gal(N_l/K′) is finite of order dividing l^{β_l}. The same holds in every quotient of Gal(N_l/K′), because Sylow pro-l subgroups of a profinite group map onto Sylow pro-l subgroups of its quotients.

Let I = Φ_l ∩ N_l, a Galois extension of K′. Gal(I/K′) is a quotient of Gal(N_l/K′) and of Gal(Φ_l/K′). The image of the pro-l group G(l^c) (c = c_l(W′)) in Gal(I/K′) is therefore a finite l-group of order dividing l^{β_l}, hence killed by l^{β_l}-th powers. By [TF] §4 (proof of Proposition 4.2, Claim), the l-th powers of G(l^e) are exactly G(l^{e+1}) for e ≥ c, so the l^{β_l}-th powers of G(l^c) form G(l^{E_l}). Hence G(l^{E_l}) acts trivially on I, i.e. I ⊆ Φ_l(E_l) by (OI). ∎

**Lemma 2.2 (fibre product).** Let ρ ∈ Gal(M^E/K′) and, for each l ∈ P, τ_l ∈ Gal(Φ_l/K′) with τ_l|_{Φ_l(E_l)} = ρ|_{Φ_l(E_l)}. Then there is σ ∈ Gal(Ω^∞/K′) with σ|_{M^E} = ρ and σ|_{Φ_l} = τ_l for all l ∈ P.

*Proof.* Order P = {l_1, …, l_k} and put B_0 = M^E, B_t = B_{t−1}Φ_{l_t}. Suppose σ_{t−1} on B_{t−1} restricts to ρ and to τ_{l_1}, …, τ_{l_{t−1}}. For two Galois extensions A, B of K′, Gal(AB/K′) is the fibre product of Gal(A/K′) and Gal(B/K′) over Gal(A∩B/K′). With l = l_t we have B_{t−1} ⊆ Φ_l(E_l)·N_l and Φ_l(E_l) ⊆ B_{t−1}, so by Dedekind's modular law (the lattice of Galois subextensions is modular) and Lemma 2.1,

  Φ_l ∩ B_{t−1} ⊆ Φ_l ∩ Φ_l(E_l)N_l = Φ_l(E_l)(Φ_l ∩ N_l) = Φ_l(E_l).

So Φ_l ∩ B_{t−1} = Φ_l(E_l), on which σ_{t−1} and τ_l both agree with ρ. Hence σ_t exists on B_t. ∎

## 3. Coordinates and the Kummer characters

Fix compatible systems (ζ_{l^n})_n and (w^{1/l^n})_n for a ℤ-basis w_1, …, w_ρ of W′. An element τ ∈ Gal(Φ_l/K′) has coordinates (v, u) ∈ ℤ_l^ρ × ℤ_l^×:

  τ(ζ_{l^n}) = ζ_{l^n}^u,  τ(w_k^{1/l^n}) = ζ_{l^n}^{v_k} w_k^{1/l^n}  for all n.

**Lemma 3.1 (cosets).** Given ρ ∈ Gal(M^E/K′), the set of τ ∈ Gal(Φ_l/K′) with τ|_{Φ_l(E_l)} = ρ|_{Φ_l(E_l)} is, in coordinates, exactly {(v, u) : v ≡ v⁰, u ≡ u⁰ (mod l^{E_l})}, where (v⁰ mod l^{E_l}, u⁰ mod l^{E_l}) is read off from the action of ρ on ζ_{l^{E_l}} and the w_k^{1/l^{E_l}}.

*Proof.* The set is a coset τ_0·Gal(Φ_l/Φ_l(E_l)) = τ_0·G(l^{E_l}) by (OI), and (v_0, u_0)(l^{E}δ, u_1) = (v_0 + u_0 l^{E}δ, u_0u_1) runs over exactly the stated congruence class, u_0 being a unit. ∎

**Lemma 3.2 (Kummer character in coordinates).** Let τ have coordinates (v, u) with u ≠ 1, and put ν = v_l(u − 1). Then ν ≥ j (the l-part of μ_W lies in K′ and is fixed), τ has exact level ν, and for

  x = ξ·ξ′·∏_k w_k^{n_k},  ξ = ζ_{l^j}^{e} (l-primary torsion), ξ′ of order prime to l,

the Kummer character satisfies κ_τ(x) = ζ_{l^ν}^{A}, with

  A = Σ_k n_k v_k + (u − 1)e / l^j  (mod l^ν).

*Proof.* τ fixes ζ_{l^ν} and moves ζ_{l^{ν+1}}, so it has exact level ν. For w_k: τ(w_k^{1/l^ν})/w_k^{1/l^ν} = ζ_{l^ν}^{v_k}. For ξ: an l^ν-th root is ζ_{l^{ν+j}}^e, and τ(ζ_{l^{ν+j}}^e)/ζ_{l^{ν+j}}^e = ζ_{l^{ν+j}}^{e(u−1)} = ζ_{l^ν}^{e(u−1)/l^j}; here (u − 1)/l^j ∈ ℤ_l because ν ≥ j. For ξ′ of order m prime to l, ξ′ = (ξ′^t)^{l^ν} with t l^ν ≡ 1 (mod m) and ξ′^t ∈ K′, so κ_τ(ξ′) = 1. κ_τ is a homomorphism independent of the choice of roots ([TF] §3). ∎

Replacing e by e + l^j f changes A by (u − 1)f ≡ 0 (mod l^ν), so any integer lift of e may be used.

## 4. The decision procedure

Write each generator g_1, …, g_r of Γ_f and each target b_i in the decomposition of W_i: g_t = (torsion)·∏_k w_{i,k}^{G^{(i)}_{tk}}, b_i = (torsion)·∏_k w_{i,k}^{B^{(i)}_k}, with l-primary torsion exponents e^{(i)}_t, e^{(i)}_0 (integer lifts). These are computable. For x ∈ ℤ^r and γ = ∏ g_t^{x_t}, Lemma 3.2 gives κ_{σ_i}(b_iγ^{-1}) = ζ^{F_i} with

  F_i(v_i, u_i, x) = Σ_k (B^{(i)}_k − Σ_t x_t G^{(i)}_{tk}) v_{i,k} + (u_i − 1)(e^{(i)}_0 − Σ_t x_t e^{(i)}_t)/l^{j_i},

a polynomial with coefficients in ℤ[1/l]. The condition "F_i ≡ 0 (mod l^{ν_i})" depends only on x modulo l^{ν_i}, so x may range over ℤ_l^r instead of ℤ^r.

For l ∈ P and ρ = (ρ_1, …, ρ_s), ρ_i ∈ Gal(M_i^E/K′_i), let S_l(ρ) be the sentence over ℚ_l:

  ∃ (v_i, u_i)_{i≤s} ∃ x ∈ ℤ_l^r ⋀_{i≤s} [ v_i ≡ v_i⁰ ∧ u_i ≡ u_i⁰ (mod l^{E_l}) ∧ u_i ≠ 1 ∧ F_i(v_i, u_i, x) ∈ (u_i − 1)ℤ_l ],

with (v_i⁰, u_i⁰) from ρ_i as in Lemma 3.1 (for the field K′_{r(i)} and E_l = E_{l}^{(i)}). Membership in ℤ_l is existentially definable in ℚ_l (for l odd, z ∈ ℤ_l ⇔ ∃y y² = 1 + l z²; for l = 2, z ∈ ℤ_2 ⇔ ∃y y² = 1 + 8z⁴), and congruences mod l^E are membership of a difference times l^{−E} in ℤ_l. So S_l(ρ) is a first-order sentence over ℚ_l with rational constants.

**Theorem 4.1.** Assume (ERH). For the case data, SDL holds iff there is ρ = (ρ_i), ρ_i ∈ Gal(M_i^E/K′_i) with ρ_i|_H = c_i, such that S_l(ρ) is true in ℚ_l for every l ∈ P. Consequently SDL is decidable, uniformly in all data.

*Proof.* (⇒) By Lemma 1.1 there is a configuration; better, there is a witness, whose Frobenius elements σ_i ∈ Gal(Ω_i^∞/K′_i) (defined up to conjugacy; fix one) satisfy JP_l at their exact levels ν_{i,l} = v_l(Nq_i − 1) with the common γ of the witness. Put ρ_i = σ_i|_{M_i^E}. The coordinates of σ_i|_{Φ_{i,l}} lie in the coset of Lemma 3.1, u_i = Nq_i ≠ 1, and by Lemma 3.2 the JP_l condition κ_{σ_i}(b_iγ^{-1}) = 1 is F_i ∈ l^{ν_{i,l}}ℤ_l = (u_i − 1)ℤ_l, with x the exponent vector of γ. So S_l(ρ) holds for every l ∈ P.

(⇐) Let ρ and, for each l ∈ P, a solution of S_l(ρ) be given. By Lemma 3.1 the coordinates (v_i, u_i) are those of some τ_{i,l} ∈ Gal(Φ_{i,l}/K′_i) agreeing with ρ_i on Φ_{i,l}(E_l). By Lemma 2.2 there is σ_i ∈ Gal(Ω_i^∞/K′_i) restricting to ρ_i and to every τ_{i,l}. Put ν_{i,l} = v_l(u_{i,l} − 1) < ∞. Then σ_i|_H = c_i, σ_i has exact level ν_{i,l} at l (Lemma 3.2), and JP_l holds with γ_f approximating x l-adically (Lemma 3.2 and the remark after it; the condition is open, and Γ_f is dense in its l-adic closure; for each l separately, which suffices by the CRT split [TF] Lemma 3.1, since the images of Γ_f in the l-primary parts are independent). So the restrictions σ_i|_{Ω_i(ν_i)} form a configuration, and SDL holds by Lemma 1.1.

Decidability: the case data are finitely many; E_l, M_i^E, the groups Gal(M_i^E/K′_i), the restriction to H, the cosets of Lemma 3.1 and the polynomials F_i are computable; each S_l(ρ) is decided by (AKE). ∎

**Remark 4.2 (where (TF) went).** [TF] bounded the levels by pulling a solution down along the ℓ-adic tower with the *same* γ, which fails when the torsion term (u − 1)e/l^j is nonzero: truncating the level kills it. Lemma 3.2 shows the torsion term is a polynomial in the cyclotomic coordinate u, so the whole joint condition is a semialgebraic condition on the l-adic Galois coordinates, and no level bound is needed.

**Remark 4.3 (level bounds a posteriori).** Since the procedure halts, and a configuration can be searched for once SDL is known to hold, there is a computable bound on the least levels of a configuration in terms of the data. The proof gives no explicit form of this bound.

## 5. What is not proved

- Complexity. (AKE) is primitive recursive (via Macintyre's quantifier elimination or Denef's cell decomposition), but we give no bound, and NP membership of SDL (asked in [TF] §6) stays open.
- (ERH) is used in the realisation step (Lemma 1.1, ⇐) through Lenstra's theorem.

## References

[TF], [C2] (repository packages). L. Alpöge et al. (Dec 2026, confirmed), statement 1. H. W. Lenstra Jr., On Artin's conjecture and Euclid's algorithm in global fields, Invent. Math. 42 (1977) 201–224. M. Bashmakov; K. Ribet, Duke Math. J. 46 (1979); A. Perucca, P. Sgobba, S. Tronto, explicit Kummer theory for the multiplicative group. J. Ax, S. Kochen, Diophantine problems over local fields III, Ann. of Math. 83 (1966); Yu. Ershov, On elementary theories of local fields, Algebra i Logika 4 (1965). A. Macintyre, On definable subsets of p-adic fields, J. Symbolic Logic 41 (1976).
