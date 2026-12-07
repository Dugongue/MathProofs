# K₀(Var_C) is not reduced: proof

Status: informal written proof, not independently audited. See README.md.

## 0. Classical inputs (cited, not reproved)

- **(T) Serre–Poonen tensor construction.** Let A be an abelian variety over k with Λ = End(A), and P a f.g. projective right Λ-module. Choose a presentation Λ^m → Λ^n → P → 0 and put P ⊗_Λ A := coker(A^m → A^n). This is an abelian variety. P ↦ P ⊗_Λ A is additive, and it is fully faithful from f.g. projective right Λ-modules to abelian varieties over k (Poonen arXiv:math/0204306 l.~125-135; Serre's appendix to Lauter). Full faithfulness is elementary: both sides are additive, every projective is a summand of a free module, and Hom(A^m, A^n) = M_{n×m}(Λ).
- **(SA) Strong approximation** (Kneser, Platonov). Let G′ be a simply connected semisimple Q-group such that every Q-simple factor G′_i has G′_i(R) noncompact. Then G′(Q) is dense in G′(A_f).
- **(HS) Hasse–Schilling.** For a definite quaternion algebra B over Q, nrd(B^×) = Q_{>0}. For a maximal order O and every prime ℓ, nrd(O_ℓ^×) = Z_ℓ^×.
- **(Sh) Shimura** (Ann. of Math. 78 (1963), Prop. 15, Prop. 17, Thm. 5; as used in Abdulali arXiv:math/0410024 l.384-399, l.517, and Moonen–Zarhin arXiv:math/9901113 l.27-29). Let B be a definite quaternion algebra over Q, O a maximal order and m ≥ 2. There is a PEL family of polarized abelian varieties of dimension 2m with O ⊆ End and H₁(·, Q) ≅ B^m, whose very general member has End⁰ = B. Type III requires m ≥ 2, and the exceptional cases have m = 1, or m = 2 with square discriminant. **This is the input most in need of audit.** Taking m = 3 avoids the discriminant clause.

---

## 1. Theorem 1 (non-cancellation nilpotents)

Let k be algebraically closed and A an abelian variety over k with Λ = End(A). Let P be a f.g. projective right Λ-module with

  P ⊕ Λ ≅ Λ², P ⊕ P ≅ Λ², P ≇ Λ.

Put A_P := P ⊗_Λ A and x := [A_P] − [A] ∈ K₀(Var_k). Then:

- (i) x² = 0. **PROVED**, and no resolution is needed.
- (ii) x ≠ 0 whenever the LL homomorphism K₀(Var_k) → Z[SB_k] exists. This is **PROVED** in characteristic 0 and **PROVED-MOD-RES** in characteristic p (ResolutionFallout/MotivicFallout.md 2.2).
- (iii) If A and P are defined over a subfield k₀ with End_{k₀}(A) = Λ, the same element of K₀(Var_{k₀}) is a nonzero square-zero element, by base change.

*Proof.*

(i)
- By (T), A_P × A ≅ (P ⊕ Λ) ⊗ A ≅ Λ² ⊗ A = A × A.
- Likewise A_P × A_P ≅ A × A.
- Hence x² = [A_P × A_P] − 2[A_P × A] + [A × A] = [A²](1 − 2 + 1) = 0. Each equality is a genuine isomorphism of varieties.

(ii)
- A_P ≇ A as abelian varieties by full faithfulness of (T), since P ≇ Λ. Hence A_P ≇ A as varieties: an isomorphism of varieties followed by a translation is a homomorphism.
- Suppose SB(A_P) = SB(A). Then A_P × P^a is birational to A × P^b.
- A rational map from a smooth variety to an abelian variety extends (Weil, any characteristic). So the Albanese is a birational invariant of smooth projective varieties, and Alb(B × P^n) = B.
- This would give A_P ≅ A, a contradiction. So x ↦ SB(A_P) − SB(A) ≠ 0 in the free abelian group Z[SB_k].

(iii) Base change K₀(Var_{k₀}) → K₀(Var_k) is a ring homomorphism. ∎

*Remark.* The image of x in Z[AV_k] (Poonen's monoid ring) is also a nonzero square-zero element. So the monoid of isomorphism classes of abelian varieties is non-separative whenever such a P exists.

## 2. Lemma 2 (rank-2 collapse by strong approximation). PROVED (from SA)

Let 𝔄 be a finite-dimensional semisimple Q-algebra with centre Z and Λ ⊂ 𝔄 an order. Let G = GL₂(𝔄) as a Q-group, ν: G → T = R_{Z/Q}G_m the reduced norm, and G′ = ker ν. Write Λ̂ = Λ ⊗ Ẑ and 𝔄̂ = 𝔄 ⊗ A_f.

Suppose T(A_f) = ν(G(Q)) · ν(Λ̂^×), where Λ̂^× ⊂ GL₂(Λ̂) via λ ↦ diag(λ, 1). Then every locally free right Λ-module of rank 2 is free.

*Proof.*

1. *Set-up.* Locally free right modules of rank 2 are the M_g = 𝔄² ∩ gΛ̂² (column vectors, Λ acting on the right) for g ∈ GL₂(𝔄̂). Moreover M_g ≅ M_h iff h ∈ GL₂(𝔄) g GL₂(Λ̂), because Hom_Λ(M_g, M_h) ⊗ Q = M₂(𝔄) acts on the left. So we must show GL₂(𝔄̂) = G(Q)·GL₂(Λ̂).
2. *SA applies.* G′ = ∏_i R_{Z_i/Q} SL₂(D_i) for the simple factors M_{n_i}(D_i) of 𝔄. It is simply connected. Each factor has noncompact real points, since SL₂(D_i ⊗ R) contains SL₂(R). So (SA) applies.
3. *Fix the norm.* Let g ∈ GL₂(𝔄̂). By hypothesis ν(g) = ν(γ)ν(λ) with γ ∈ G(Q) and λ ∈ Λ̂^×. Put g₁ := γ⁻¹ g diag(λ,1)⁻¹, so ν(g₁) = 1 (T is commutative). That is, g₁ ∈ G′(A_f).
4. *Approximate.* K := GL₂(Λ̂) ∩ G′(A_f) is open in G′(A_f). By density, g₁K meets G′(Q): g₁ = δκ with δ ∈ G′(Q) and κ ∈ K.
5. *Conclude.* g = γδ κ diag(λ,1) ∈ G(Q)·GL₂(Λ̂). ∎

The same formalism gives the rank-1 classes: locally free right ideals correspond to 𝔄^× \ 𝔄̂^× / Λ̂^×. Here there is no SA when 𝔄 has a totally definite quaternion factor, which is where non-cancellation lives.

---

## 3. Theorem 3: K₀(Var_C) is not reduced. PROVED (classical inputs: T, SA, HS, Sh, LL in char 0)

**Statement.** Let B be the definite quaternion algebra over Q ramified at {11, ∞} and O a maximal order; h(O) = 2. By (Sh) with m = 3, there is a complex abelian 6-fold A with End(A) = O. (End ⊇ O by construction and End⁰ = B, and O is maximal.) Let I be a non-principal right ideal of O and A_I := I ⊗_O A. Then x := [A_I] − [A] ∈ K₀(Var_C) satisfies x ≠ 0 and x² = 0.

The same holds over every algebraically closed field k of characteristic 0 containing a field of definition of A with End_k(A) = O. For example, take the geometric generic fibre of the PEL family: the Shimura variety has dimension m(m−1)/2 = 3, so trdeg_Q k ≥ 3 suffices. For Q̄ one needs a Q̄-point with End = O. That should follow from Masser's specialization theorem, but it was not checked.

*Proof.*

1. *Every right ideal is stably free, and every rank-2 projective is free.* Apply Lemma 2 with 𝔄 = B and Λ = O. Here T = G_m and ν = nrd on GL₂(B).
   - ν(G(Q)) ⊇ nrd(B^×) = Q_{>0} (HS), using diag(β, 1).
   - ν(O_ℓ^×) = Z_ℓ^× for all ℓ (HS).
   - Q_f^× = Q_{>0} · Ẑ^×, since Q has class number 1 and positive generators exist.
   So the hypothesis of Lemma 2 holds.
   - Right ideals of a maximal order are locally principal, so I ⊕ O and I ⊕ I are locally free of rank 2, hence ≅ O².
   - I ≇ O because I is non-principal.
2. *Apply Theorem 1 with P = I.*
   - x² = 0 holds unconditionally.
   - x ≠ 0 by LL in characteristic 0 (Poonen arXiv:math/0204306 §4: "the same proof works over any algebraically closed field of characteristic zero"). ∎

*Why this was missed.* Poonen (2002) used the same functor T with O commutative (Dedekind, class group Z/2). There the Steinitz class lives in an abelian group, which gives zero divisors (A + B)(A − B) = 0 but no nilpotents. A nilpotent needs a noncommutative End(A) that fails the Eichler condition. Over C that means type III, so dimension ≥ 4.

*Risk.* The only non-elementary input specific to this theorem is (Sh): existence of a complex abelian variety whose endomorphism ring is exactly a maximal order of a definite quaternion algebra over Q of class number ≥ 2. Abdulali and Moonen–Zarhin treat simple type III 4-folds and 6-folds as existing, general members of PEL families. Audit item: read Shimura 1963 Thm 5 and confirm that m = 3 is not exceptional for every definite B.

