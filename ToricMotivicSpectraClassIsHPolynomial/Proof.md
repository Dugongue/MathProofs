# Proof: the class of a smooth complete toric variety in K₀(MS) is its h-polynomial in 𝕃

## 0. Setting and named inputs

Let S be a qcqs scheme. MS(S) is the stable ∞-category of Annala–Hoyois–Iwasa, Nisnevich version, and MS(S)^ω is its full subcategory of compact objects. K₀ of an essentially small stable ∞-category 𝒞 is the free abelian group on equivalence classes of objects, modulo [B] = [A] + [C] for every cofiber sequence A → B → C. If 𝒞 is symmetric monoidal with exact tensor product, then K₀(𝒞) is a commutative ring with [A][B] = [A ⊗ B].

Named inputs from [AHI] = Annala–Hoyois–Iwasa, arXiv 2303.02051 (§1–2, Proposition 2.2 and the list of facts after Definition 2.5):

- **(I1)** For X smooth and finitely presented over S, X₊ ∈ MS(S) is compact. The object T := P¹/∞ = cofib(1 →^{∞} P¹₊) is ⊗-invertible and compact. The functor X ↦ X₊ is symmetric monoidal: (X ×_S Y)₊ ≅ X₊ ⊗ Y₊.
- **(I2) Zariski excision.** For a smooth S-scheme W = U ∪ V with U, V open, the square (U∩V)₊ → U₊, V₊ → W₊ is cocartesian.
- **(I3) Smooth blow-up excision.** Let Z ⊂ X be a closed immersion of smooth S-schemes, with exceptional divisor E ⊂ Bl_Z X. Then the square E₊ → (Bl_Z X)₊, Z₊ → X₊ is cocartesian. In [AHI, Prop. 2.2] this is deduced from elementary blow-up excision and Nisnevich descent.

Further named inputs:

- **(W)** Włodarczyk (Trans. AMS 349 (1997), Theorem A): two smooth complete fans with the same support are connected by a finite sequence of smooth star subdivisions and their inverses. The same theorem is used in Park's proof (arXiv 2612.15717, Lemma 4.1, Proposition 3.4).
- **(P)** Park, arXiv 2612.15717, Theorem 1.1: ω^♯ : MS(S) ≃ logSH(S) is a symmetric monoidal equivalence with X₊ ↦ X₊.

Set 𝕃 := [T] ∈ K₀(MS(S)^ω). For a smooth fan Σ of dimension d in N ≅ ℤ^d, let X_Σ denote the toric scheme over S, that is, the base change of the toric ℤ-scheme. Define

  N_Σ(t) := Σ_{σ ∈ Σ} (t − 1)^{d − dim σ} ∈ ℤ[t].

For complete simplicial Σ, N_Σ(t) = Σ_i h_i(Σ) t^i is the h-polynomial.

## 1. Lemmas in MS(S)

**Lemma 1.1.** [P¹₊] = 1 + 𝕃.

*Proof.* The cofiber sequence 1 → P¹₊ → T is split by the structure map P¹₊ → 1. ∎

**Lemma 1.2 (projective bundles).** Let W be a quasi-compact smooth S-scheme and V a vector bundle of rank r on W. Then [P(V)₊] = [W₊]·[P^{r−1}₊].

*Proof.* Let 𝒰 be the set of open subschemes U ⊂ W over which V is trivial. It is closed under finite intersections and covers W, so W is a finite union of members of 𝒰.

We prove the claim for every finite union W_k = U_1 ∪ … ∪ U_k of members of 𝒰, by induction on k:

- For k = 1, P(V)|_{U_1} ≅ U_1 × P^{r−1}. Apply (I1).
- For k > 1, (I2) applied to P(V)|_{W_k} = P(V)|_{W_{k−1}} ∪ P(V)|_{U_k} gives

  [P(V)|_{W_k}] = [P(V)|_{W_{k−1}}] + [P(V)|_{U_k}] − [P(V)|_{W_{k−1} ∩ U_k}].

  Here W_{k−1} ∩ U_k = ∪_{i<k} (U_i ∩ U_k) is a union of k−1 members of 𝒰. The inductive hypothesis and (I2) applied to the base give the result. ∎

**Lemma 1.3.** [Pⁿ₊] = 1 + 𝕃 + … + 𝕃ⁿ.

*Proof.* We use induction on n; the case n = 0 is trivial. Fix a rational point p ∈ Pⁿ(S). The blow-up Bl_p Pⁿ is the P¹-bundle P(O ⊕ O(1)) over P^{n−1}, and its exceptional divisor is E ≅ P^{n−1}.

By (I3), [Pⁿ] = [Bl_p Pⁿ] + [p] − [E]. By Lemmas 1.1 and 1.2, this equals [P^{n−1}](1 + 𝕃) + 1 − [P^{n−1}] = 𝕃[P^{n−1}] + 1. ∎

## 2. Point counts

**Lemma 2.1.** For every prime power q, #X_Σ(F_q) = N_Σ(q).

If τ ∈ Σ is a cone of dimension c ≥ 2 and Σ' is the star subdivision of Σ at τ, then

  N_{Σ'} = N_Σ − N_{Σ_τ} + N_{Σ_τ}·(1 + t + … + t^{c−1}),

where Σ_τ = Star(τ)/τ is the fan of V(τ).

*Proof.* By the orbit–cone correspondence, which holds over every field, X_Σ(F_q) is the disjoint union of the orbits O(σ)(F_q) ≅ (F_q^×)^{d−dim σ}.

The star subdivision Σ' corresponds to Bl_{V(τ)} X_Σ. The closed subscheme V(τ) is the smooth complete toric variety of Σ_τ, of codimension c. The exceptional divisor is E = P(N_{V(τ)}), a Zariski-locally trivial P^{c−1}-bundle. Hence

  #Bl(F_q) = #X(F_q) − #V(τ)(F_q) + #V(τ)(F_q)·#P^{c−1}(F_q).

This holds for all prime powers q, i.e. for infinitely many values of t, so the polynomial identity holds. ∎

## 3. Main theorem

**Theorem T.** Let S be qcqs and Σ a smooth complete fan of dimension d. Then

  [(X_Σ)₊] = N_Σ(𝕃) = Σ_i h_i(Σ)·𝕃^i  in K₀(MS(S)^ω).

By (P), the same holds in K₀(logSH(S)^ω) for X_Σ with trivial log structure.

*Proof.* We use induction on d; d = 0 is trivial. Assume the formula holds for all smooth complete fans of dimension < d.

- **Base case (P¹)^d.** By (I1) and Lemma 1.1, [(P¹)^d₊] = (1 + 𝕃)^d = N_{(P¹)^d}(𝕃).
- **Invariance under one star subdivision.** Let Σ' be the star subdivision of Σ at τ, with dim τ = c ≥ 2. Write Z = V(τ) and E = P(N_{Z/X}). By (I3), [X_Σ] = [X_{Σ'}] + [Z] − [E]. By Lemma 1.2, Lemma 1.3 and the inductive hypothesis (dim Z = d − c < d),

  [Z] − [E] = N_{Σ_τ}(𝕃)·(1 − (1 + … + 𝕃^{c−1})).

  Comparing with Lemma 2.1 shows that [X_Σ] = N_Σ(𝕃) if and only if [X_{Σ'}] = N_{Σ'}(𝕃).
- **Conclusion.** Every smooth complete fan of dimension d has support N_ℝ. By (W), it is connected to (P¹)^d by a chain of smooth star subdivisions and inverses. Every fan in the chain is smooth and complete. ∎

## 4. Detection: ℤ[𝕃] is a polynomial ring over a field of characteristic 0

**Proposition 4.1.** Let k be a field of characteristic 0. The ring map ℤ[t] → K₀(MS(k)^ω), t ↦ 𝕃, is injective.

*Proof.* Consider the following chain of maps:

1. K₀(MS(k)^ω) → K₀(SH(k)^ω), induced by L_{A¹}. This functor is exact. It preserves compact objects because its right adjoint, the inclusion of A¹-invariant objects, preserves filtered colimits. A¹-invariance is tested against the compact generators X₊ ⊗ T^n.
2. K₀(SH(k)^ω) → K₀(DM_gm(k, ℚ)), induced by the motive functor.
3. K₀(DM_gm(k, ℚ)) → K₀(Chow(k)_ℚ), given by Bondarko's weight complex functor (J. Inst. Math. Jussieu 2009), followed by the Euler characteristic.
4. K₀(Chow(k)_ℚ) → K₀(Num(k)_ℚ), induced by the functor to numerical motives.

Under these maps, 𝕃 ↦ [ℚ(1)[2]] ↦ [𝕃_{Chow}] ↦ [𝕃_{Num}]. By Jannsen (Invent. Math. 1992), Num(k)_ℚ is a semisimple abelian category, so its K₀ is free on the isomorphism classes of simple objects.

Each 𝕃^i is simple, because End(𝕃^i) = ℚ. For i ≠ j, Hom(𝕃^i, 𝕃^j) = 0, since there are no cycles of nonzero codimension on a point; so the 𝕃^i are pairwise non-isomorphic. Hence the classes [𝕃^i] are linearly independent. ∎

**Corollary 4.2.** Let k have characteristic 0. For smooth complete fans Σ and Σ',

  [(X_Σ)₊] = [(X_{Σ'})₊] in K₀(MS(k)^ω) (equivalently in K₀(logSH(k)^ω))

if and only if h(Σ) = h(Σ'). Equality of classes of toric motivic spectra is therefore decidable. The class determines the f-vector, the Euler characteristic and the number of maximal cones.

**Corollary 4.3.** The formula holds for non-projective smooth complete fans (for example, Oda's non-projective smooth complete toric threefolds) and over every qcqs base, including ℤ and fields of positive characteristic.

In characteristic 0 and for smooth projective X_Σ, part of this could alternatively be routed through Park's Corollary 1.2 (A¹-locality) and cellularity in SH. Over ℤ, in positive characteristic, and without that corollary, the proof above uses only blow-up and Zariski excision.

## 5. F₁ reading

N_Σ(t) is the counting polynomial of X_Σ. It is also the class of the monoid scheme X_Σ over F₁ in the sense of Deitmar and Connes–Consani: N_Σ(1) is the number of maximal cones, which is the number of F₁-points. Theorem T therefore says the following. The motivic spectrum of a smooth complete toric variety, read in K₀ of the non-A¹-invariant category, is the base change from "F₁" of its counting polynomial, with 𝕃 in place of q. No A¹-invariance is needed for this.
