# Exactly marked commutator isomorphism: proofs

Status: informal, not independently audited. Unconditional.

## 0. Problems (normalised form)

K is any field. Alt(n) is the space of alternating n × n matrices: zero diagonal and Xᵀ = −X. GL_n acts by P·X = PXPᵀ.

**PinAlt_K (exact), normalised.** This is the form produced by §1 of PinnedSystemEquivalenceIsTensorIsomorphism.
- An instance is a subspace 𝓕 ⊆ Alt(n) and marks M_1, …, M_d ∈ Alt(n), linearly independent modulo 𝓕.
- (𝓕, M) ~ (𝓕′, M′) iff ∃ P ∈ GL_n with P·𝓕 = 𝓕′ and P·M_l − M′_l ∈ 𝓕′ for all l.

**PPinAlt_K (projective).** The same data. Equivalence asks only for ∃ P, ν ∈ K^× with P·𝓕 = 𝓕′ and P·M_l − νM′_l ∈ 𝓕′ for all l.

The companion package (its §1) reduces raw pinned alternating systems to these normalised forms; its Theorem 3 proves PPinAlt_K ≡ AltMSI_K ≡ 3-TI.

## 1. The rigid gadget

**Lemma 1.1.** Let R be a commutative ring, D ∈ GL_3(R) and ν ∈ R^×. Suppose DωDᵀ = νω for the three alternating matrices ω_{12}, ω_{23}, ω_{13}, where ω_{ij} = E_ij − E_ji. Then D = cI for a unit c, and ν = c².

*Proof.*
- For w ∈ R³, let [w] be the alternating matrix with xᵀ[w]y = det(w, x, y). These matrices are R-linear combinations of the ω_{ij} with coefficients ±w_k. So DωDᵀ = νω for all three ω_{ij} implies it for every [w].
- Compute: xᵀD[w]Dᵀy = det(w, Dᵀx, Dᵀy) = det(Dᵀ)·det(D^{-T}w, x, y). So D[w]Dᵀ = det(D)·[D^{-T}w].
- The hypothesis gives [det(D) D^{-T} w] = [νw] for all w, hence det(D)·D^{-T} = νI.
- So D^{-T} is a scalar, D = cI with c a unit, and det D = c³. Then c³·c^{-1} = ν, so ν = c². ∎

**Theorem 1.** PinAlt_K ≤ PPinAlt_K for every field K, by a polynomial-time many-one reduction.

*Construction.* Given an instance I = (𝓕 ⊆ Alt(n), M_1, …, M_d), let Î on K^n ⊕ K³ have:
- free space 𝓕̂ = 𝓕 ⊕ 0;
- marks M_l ⊕ 0 (l ≤ d) and 0 ⊕ ω_{12}, 0 ⊕ ω_{23}, 0 ⊕ ω_{13}.

The new marks are supported on the new block, so all d + 3 marks stay independent modulo 𝓕̂. Build Î′ from I′ in the same way.

*Correctness.*
- (I ~ I′ exactly ⟹ Î, Î′ projectively equivalent.) Use P ⊕ I_3 with ν = 1.
- (⟸) Let P̂ and ν give a projective equivalence Î → Î′.
  1. *Gadget marks.* For each ω = ω_{ij}, P̂(0⊕ω)P̂ᵀ = ν(0⊕ω) + (Φ⊕0) with Φ ∈ 𝓕′. The left side has rank 2. The right side is block diagonal of rank 2 + rk Φ. So Φ = 0, and P̂(0⊕ω)P̂ᵀ = 0⊕νω.
  2. *Invariant subspace.* Column spaces give P̂(0 ⊕ span(e_i, e_j)) = 0 ⊕ span(e_i, e_j). Summing over the three pairs, P̂ maps 0 ⊕ K³ onto itself.
  3. *Block form.* So P̂ = [[A, 0], [B, D]] in coordinates (v, z), with A ∈ GL_n and D ∈ GL_3.
  4. *Gadget block.* P̂(0⊕ω)P̂ᵀ = 0 ⊕ DωDᵀ. Step 1 gives DωDᵀ = νω, and Lemma 1.1 gives ν = c².
  5. *Old marks.* For any X ∈ Alt(n), P̂(X⊕0)P̂ᵀ = [[AXAᵀ, AXBᵀ], [BXAᵀ, BXBᵀ]]. Comparing the top-left blocks with ν(M′_l⊕0) + (Φ_l⊕0), and with 𝓕′⊕0 for free elements, gives:
     - AM_lAᵀ − νM′_l ∈ 𝓕′;
     - A𝓕Aᵀ ⊆ 𝓕′, hence equality, since the dimensions agree (P̂𝓕̂P̂ᵀ = 𝓕̂′).
     The off-diagonal blocks need not be examined.
  6. *Rescale.* P = c^{-1}A satisfies P𝓕Pᵀ = 𝓕′ and PM_lPᵀ − M′_l = c^{-2}(AM_lAᵀ − νM′_l) ∈ 𝓕′. So I ~ I′ exactly. ∎

**Corollary 1.2.** PinAlt_K ≡ AltMSI_K ≡ 3-TI for every field K.

*Proof.*
- 3-TI ≤ AltMSI is Grochow–Qiao, arXiv 1907.00309, Prop. 7.3, valid for every field.
- AltMSI is the case d = 0 of PinAlt.
- PinAlt ≤ PPinAlt is Theorem 1.
- PPinAlt ≤ AltMSI is the companion package's Theorem 3.
- AltMSI ∈ TI is Grochow–Qiao Cor. B. ∎

The output dimension is that of the companion reduction applied to an instance with n + 3 variables and d + 3 marks.

## 2. Alternating maps with exact marks (duality)

**MarkAlt_K.** An instance is b: V × V → W, alternating and full (its values span W), with w_1, …, w_d ∈ W. Equivalence: b′ = C∘b∘(A × A) and w′_k = Cw_k.
- If b is not full, reduce to the span W_0 of its values exactly as in Step 1 of Theorem 3 in QuadraticMapEquivalenceInCharacteristicTwo, with "values" in place of "values of Q".
- Then remove dependent marks after checking that the relations agree.

**Pairing.** Alternating forms on V are the alternating matrices B, with b(x, y) = xᵀBy. They pair with 2-vectors X = Σ_{i<j} X_ij e_i∧e_j ∈ Λ²V, which are also stored as alternating matrices: ⟨X, B⟩ = Σ_{i<j} X_ij B_ij.
- This is the evaluation of a form on a 2-vector, so it is perfect.
- It is equivariant: ⟨PXPᵀ, B⟩ = ⟨X, PᵀBP⟩, because the form evaluates Pe_i ∧ Pe_j to (PᵀBP)_ij.
- This holds in every characteristic.

**Theorem 2.** MarkAlt_K ≡ PinAlt_K under polynomial-time many-one reductions, for every field K.

*Proof.*
- Let 𝒜 = {μ∘b : μ ∈ W*} ⊆ Alt(V). For each w_k, choose X_k ∈ Λ²V with ⟨X_k, μ∘b⟩ = μ(w_k).
- Output 𝓕 = 𝒜^⊥ and marks X_k.
- The verification is word for word Step 2 of Theorem 3 in QuadraticMapEquivalenceInCharacteristicTwo, with S(n) replaced by Λ²V and Q(n) replaced by Alt(V). That proof uses only perfectness and equivariance of the pairing.
- The reverse reduction takes annihilators back. ∎

## 3. Groups (p odd)

Let p be odd and G a p-group of class 2 and exponent p. Put V = G/G′ and W = G′. Here Φ(G) = G′G^p = G′, and G′ is central and elementary abelian. The commutator map b_G: V × V → W is alternating, bilinear and full.

**Lemma 3.1.** Two central extensions of V by W of exponent p, with the same commutator map and fixed identifications, are equivalent.

*Proof.*
- The p-th power map and the commutator map are additive under Baer sum: an element of the sum is a class of pairs (e, e′) over the same v.
- The Baer difference therefore has exponent p and trivial commutator map. So it is elementary abelian, W has a complement, and the extension splits. ∎

**Construction.** G_b = V × W with (v, w)(v′, w′) = (v + v′, w + w′ + ½ b(v, v′)).
- It is associative, because b is bilinear.
- By induction, (v, w)^k = (kv, kw + ½·(k choose 2)·b(v, v)) = (kv, kw), because b(v, v) = 0. So G_b has exponent p.
- Its commutator map is b.

**Theorem 3.** For p odd, isomorphism of p-groups of class 2 and exponent p, given by the structure constants of b_G (equivalently by a consistent pc-presentation), with exactly marked elements z_k ∈ G′, is polynomial-time equivalent to MarkAlt_{F_p}. Hence it is TI_{F_p}-complete.

*Proof.*
- (⟹) An isomorphism ψ preserves G′. It induces A on V and C = ψ|_{G′}. Then C b_G = b_H (A × A), and ψ(z_k) = z′_k means Cz_k = z′_k.
- (⟸) Relabel G along (A, C). The result is an exponent-p extension of V_H by W_H whose commutator map is b_H. By Lemma 3.1 it is equivalent to H. The induced map on W_H is the identity relabelling, so marks go to marks.
- Every full alternating map arises, as b_{G_b}.
- TI-completeness follows from Theorem 2 and Corollary 1.2. Hardness needs only d = 0 (Grochow–Qiao Thm A(1) / Cor. B). ∎

**Remark (table model).** If G and H are given by Cayley tables, Qiao–Zhang Thm 9.1 (claimed, unrefereed) returns the coset Iso(G, H). Imposing the marks z_k ↦ z′_k with Zhang–Wang–Zhuang Lemma 2.6 gives the marked version in poly(|G|). This is routine.

## 4. Self-check

- Lemma 1.1 needs the three marks individually, not just the space they span. The space spanned by all of Λ²K³ has every D as a self-isometry, with no constraint on ν. Exact individual marks are part of the PPinAlt equivalence (common ν), so the lemma applies.
- In Step 5 the B block of P̂ can be nonzero, and that is harmless: only the top-left block is read.
- In Step 2, column spaces suffice for invariance: CS(P̂ZP̂ᵀ) = P̂·CS(Z).
- Weakest link: the companion package's Theorem 3, used as stated. Its proof was rechecked here only for the (⟸) direction on general normalised inputs, which is the direction we use. Our instance Î is such an input.
