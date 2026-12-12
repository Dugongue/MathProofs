import Mathproof.H10NumberFields.R7CSelmer
import Mathproof.H10NumberFields.R7CKummer

/-!
# the explicit-point half of §A.1, proved; the Selmer upper bound isolated

arXiv 2612.08971 §A.1, "Conclusion" (l.1811–1823). For a prime triple `π₁, π₂, π₃ = π₁ + 2rπ₂`
with `a = rπ₁π₂π₃`:

* the point `Q = (π₁π₃, π₁π₃(π₁ + rπ₂))` lies on `E_a` and `y(Q) + a = π₁π₃²`;
* the Kummer classes of `(0, a)` and `Q` are `[2a]` and `[π₁π₃²]`; their valuations at
  `(π₁), (π₂)` are `(1, 1)` and `(1, 0)` mod 3, so they are independent;
* hence `#E_a(M)/πE_a(M) ≥ 9` (`card_ge_nine`). `E_a(M)/πE_a(M)` is finite by Mordell–Weil and
  `3 = π·π̄`.

So the only remaining content of `Gap_A1_Descent` is the **upper bound** `#E_a(M)/πE_a(M) ≤ 9`
(`dim Sel_π(E_a/M) ≤ 2`, Lemmas A.1 and A.2) together with the valuation conditions at `w`:
`Gap_A1_SelmerUpper`, and `gap_A1_Descent_of_upper : Gap_A1_SelmerUpper → Gap_A1_Descent`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R7C

open NumberField IsDedekindDomain WeierstrassCurve WeierstrassCurve.Affine

section Ord

variable {M : Type} [Field M] [NumberField M]

/-- `u ↦ ord_v(u) mod 3` on `M^×`. -/
noncomputable def ordUnits (v : HeightOneSpectrum (𝓞 M)) : Mˣ →* Multiplicative (ZMod 3) where
  toFun u := Multiplicative.ofAdd ((ord M v (u : M) : ℤ) : ZMod 3)
  map_one' := by simp [R3A.ord_one]
  map_mul' x y := by
    rw [Units.val_mul, R2D.ord_mul v x.ne_zero y.ne_zero]
    simp [ofAdd_add]

theorem zmod3_three_mul : ∀ y : ZMod 3, (3 : ZMod 3) * y = 0 := by decide

theorem cube_eq_one_zmod3 (x : Multiplicative (ZMod 3)) : x ^ 3 = 1 := by
  change Multiplicative.ofAdd (3 • Multiplicative.toAdd x) = Multiplicative.ofAdd 0
  congr 1
  rw [nsmul_eq_mul]
  exact zmod3_three_mul _

theorem ordUnits_ker (v : HeightOneSpectrum (𝓞 M)) :
    (powMonoidHom 3 : Mˣ →* Mˣ).range ≤ (ordUnits v).ker := by
  rintro _ ⟨z, rfl⟩
  rw [MonoidHom.mem_ker, powMonoidHom_apply, map_pow]
  exact cube_eq_one_zmod3 _

/-- `ord_v mod 3` on `M^×/M^{×3}` (multiplicative form). -/
noncomputable def ordClM (v : HeightOneSpectrum (𝓞 M)) : CubeCl M →* Multiplicative (ZMod 3) :=
  QuotientGroup.lift _ (ordUnits v) (ordUnits_ker v)

/-- `ord_v mod 3` on `M^×/M^{×3}`, written additively. -/
noncomputable def ordCl (v : HeightOneSpectrum (𝓞 M)) : Additive (CubeCl M) →+ ZMod 3 :=
  MonoidHom.toAdditiveLeft (ordClM v)

theorem ordCl_val (v : HeightOneSpectrum (𝓞 M)) {z : M} (hz : z ≠ 0) :
    ordCl v (Additive.ofMul (val z)) = ((ord M v z : ℤ) : ZMod 3) := by
  rw [val_of_ne hz]
  show Multiplicative.toAdd (ordClM v (mkC (Units.mk0 z hz))) = _
  rfl

/-- The finite place of a prime element. -/
def primePlace {π : 𝓞 M} (hπ : Prime π) : HeightOneSpectrum (𝓞 M) :=
  ⟨Ideal.span {π}, (Ideal.span_singleton_prime hπ.ne_zero).2 hπ, span_ne_bot hπ.ne_zero⟩

theorem ord_self {π : 𝓞 M} (hπ : Prime π) :
    ord M (primePlace hπ) (algebraMap (𝓞 M) M π) = 1 := by
  unfold ord
  rw [HeightOneSpectrum.valuation_of_algebraMap,
    HeightOneSpectrum.intValuation_singleton _ hπ.ne_zero rfl]
  simp

theorem ord_other {π x : 𝓞 M} (hπ : Prime π) (hx : ¬ π ∣ x) :
    ord M (primePlace hπ) (algebraMap (𝓞 M) M x) = 0 :=
  R2D.ord_alg_eq_zero _ (by
    show x ∉ Ideal.span {π}
    rwa [Ideal.mem_span_singleton])

theorem ordO_mul (v : HeightOneSpectrum (𝓞 M)) {x y : 𝓞 M} (hx : x ≠ 0) (hy : y ≠ 0) :
    ord M v (algebraMap (𝓞 M) M (x * y)) =
      ord M v (algebraMap (𝓞 M) M x) + ord M v (algebraMap (𝓞 M) M y) := by
  rw [map_mul]
  exact R2D.ord_mul v (RingOfIntegers.coe_ne_zero_iff.2 hx) (RingOfIntegers.coe_ne_zero_iff.2 hy)

theorem not_dvd_of_coprime {π u C t : 𝓞 M} {k : ℕ} (hπ : Prime π) (hc : C ∣ π - u)
    (hu : IsCoprime u C) (ht : t ∣ C ^ k) : ¬ π ∣ t := by
  intro hd
  have hπC : π ∣ C := hπ.dvd_of_dvd_pow (hd.trans ht)
  have hπu : π ∣ u := by
    have h1 : π ∣ π - u := hπC.trans hc
    have := dvd_sub (dvd_refl π) h1
    rwa [sub_sub_cancel] at this
  exact hπ.not_unit (hu.isUnit_of_dvd' hπu hπC)

theorem not_dvd_prime {π π' : 𝓞 M} (hπ : Prime π) (hπ' : Prime π')
    (hne : Ideal.span {π} ≠ Ideal.span {π'}) : ¬ π ∣ π' := by
  intro h
  exact hne (Ideal.span_singleton_eq_span_singleton.2 (hπ.associated_of_dvd hπ' h))

theorem ord3 (v : HeightOneSpectrum (𝓞 M)) {x y z : 𝓞 M} (hx : x ≠ 0) (hy : y ≠ 0)
    (hz : z ≠ 0) : ord M v (algebraMap (𝓞 M) M (x * y * z)) =
      ord M v (algebraMap (𝓞 M) M x) + ord M v (algebraMap (𝓞 M) M y) +
        ord M v (algebraMap (𝓞 M) M z) := by
  rw [ordO_mul v (mul_ne_zero hx hy) hz, ordO_mul v hx hy]

theorem ord4 (v : HeightOneSpectrum (𝓞 M)) {w x y z : 𝓞 M} (hw : w ≠ 0) (hx : x ≠ 0)
    (hy : y ≠ 0) (hz : z ≠ 0) : ord M v (algebraMap (𝓞 M) M (w * x * y * z)) =
      ord M v (algebraMap (𝓞 M) M w) + ord M v (algebraMap (𝓞 M) M x) +
        ord M v (algebraMap (𝓞 M) M y) + ord M v (algebraMap (𝓞 M) M z) := by
  rw [ordO_mul v (mul_ne_zero (mul_ne_zero hw hx) hy) hz, ord3 v hw hx hy]

end Ord

section Lower

variable {M : Type} [Field M] [NumberField M] [DecidableEq M]

/-- `3E ⊆ πE`: `π(P − [ω]²P) = 3P`. -/
theorem three_smul_mem {ω : M} (hω : ω ^ 2 + ω + 1 = 0) {a : M} (ha : a ≠ 0)
    (P : (curveE a).Point) : 3 • P ∈ (R4C.piHom (R2A.sigma hω ha)).range := by
  set σ := R2A.sigma hω ha
  have h1 : P + σ P + σ (σ P) = 0 := R4C.rhoE_rel hω ha P
  have h2 : σ P + σ (σ P) + σ (σ (σ P)) = 0 := R4C.rhoE_rel hω ha (σ P)
  have h3 : σ (σ (σ P)) = P := by
    have e : σ (σ (σ P)) - P = (σ P + σ (σ P) + σ (σ (σ P))) - (P + σ P + σ (σ P)) := by abel
    rw [h2, h1, sub_zero] at e
    exact sub_eq_zero.1 e
  have h4 : σ (σ P) = -(P + σ P) := by
    rw [eq_neg_iff_add_eq_zero, add_comm]; exact h1
  refine ⟨P - σ (σ P), ?_⟩
  simp only [R4C.piHom, AddMonoidHom.sub_apply, AddMonoidHom.id_apply, map_sub]
  rw [h3, h4]
  abel

theorem finite_quot {ω : M} (hω : ω ^ 2 + ω + 1 = 0) {a : M} (ha : a ≠ 0) :
    Finite ((curveE a).Point ⧸ (R4C.piHom (R2A.sigma hω ha)).range) := by
  haveI : (R2A.Wa a).IsElliptic := R2A.isElliptic_Wa ha
  haveI hfg : AddGroup.FG (curveE a).Point :=
    WeierstrassCurve.Affine.fg_point_of_numberField (W := (R2A.Wa a).toAffine)
  refine AddCommGroup.finite_of_fg_isAddTorsion
    (G := (curveE a).Point ⧸ (R4C.piHom (R2A.sigma hω ha)).range) ?_
  intro x
  induction x using QuotientAddGroup.induction_on with
  | H P =>
    refine (isOfFinAddOrder_iff_nsmul_eq_zero).2 ⟨3, by norm_num, ?_⟩
    rw [← QuotientAddGroup.mk_nsmul, QuotientAddGroup.eq_zero_iff]
    exact three_smul_mem hω ha P

theorem zmod3_pair_surj {G : Type} [AddCommGroup G] (ψ : G →+ ZMod 3 × ZMod 3) (t q : G)
    (ht : ψ t = (1, 1)) (hq : ψ q = (1, 0)) : Function.Surjective ψ := by
  rintro ⟨s, u⟩
  refine ⟨u.val • t + (s - u).val • q, ?_⟩
  rw [map_add, map_nsmul, map_nsmul, ht, hq]
  ext <;> simp [nsmul_eq_mul]

/-- **The lower bound of §A.1** (explicit point + independence of Kummer classes): for an
admissible prime triple, `#E_a(M)/πE_a(M) ≥ 9`, `a = rπ₁π₂π₃`. -/
theorem card_ge_nine {ω : M} (hω : ω ^ 2 + ω + 1 = 0) {r C u₁ u₂ : 𝓞 M} {k : ℕ}
    {T : Finset (Ideal (𝓞 M))} {π₁ π₂ : 𝓞 M} (hr : r ≠ 0) (hCr : C ∣ r)
    (hrC : 2 * r ∣ C ^ k) (hu₁ : IsCoprime u₁ C) (hu₂ : IsCoprime u₂ C)
    (h : TripleOK r C u₁ u₂ T π₁ π₂) (ha : tripleA r π₁ π₂ ≠ 0) :
    9 ≤ Nat.card ((curveE (tripleA r π₁ π₂)).Point ⧸ (R4C.piHom (R2A.sigma hω ha)).range) := by
  obtain ⟨h1, h2, h3, hc1, hc2, -, -, -, hd12, hd13, hd23⟩ := h
  have h2r : (2 : 𝓞 M) * r ≠ 0 := mul_ne_zero two_ne_zero hr
  -- non-divisibilities
  have hc3 : C ∣ (π₁ + 2 * r * π₂) - u₁ := by
    have e : (π₁ + 2 * r * π₂) - u₁ = (π₁ - u₁) + 2 * r * π₂ := by ring
    rw [e]; exact dvd_add hc1 (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right hCr 2) π₂)
  have hn1 : ¬ π₁ ∣ 2 * r := not_dvd_of_coprime h1 hc1 hu₁ hrC
  have hn2 : ¬ π₂ ∣ 2 * r := not_dvd_of_coprime h2 hc2 hu₂ hrC
  have n12 := not_dvd_prime h1 h2 hd12
  have n21 := not_dvd_prime h2 h1 (Ne.symm hd12)
  have n13 := not_dvd_prime h1 h3 hd13
  have n23 := not_dvd_prime h2 h3 hd23
  have h0₁ := h1.ne_zero
  have h0₂ := h2.ne_zero
  have h0₃ := h3.ne_zero
  -- coordinates in `M`
  set R : M := algebraMap (𝓞 M) M r with hR
  set P1 : M := algebraMap (𝓞 M) M π₁ with hP1
  set P2 : M := algebraMap (𝓞 M) M π₂ with hP2
  have haE : tripleA r π₁ π₂ = R * P1 * P2 * (P1 + 2 * R * P2) := by
    simp only [tripleA, map_mul, map_add, map_ofNat, hR, hP1, hP2]
  set a := tripleA r π₁ π₂ with ha_def
  have haE' : tripleA r π₁ π₂ = R * P1 * P2 * (P1 + 2 * R * P2) := haE
  have hA : algebraMap (𝓞 M) M (2 * r * π₁ * π₂ * (π₁ + 2 * r * π₂)) = a + a := by
    rw [haE]; simp only [map_mul, map_add, map_ofNat, hR, hP1, hP2]; ring
  have hB : algebraMap (𝓞 M) M (π₁ * (π₁ + 2 * r * π₂) * (π₁ + 2 * r * π₂)) =
      P1 * (P1 + 2 * R * P2) ^ 2 := by
    simp only [map_mul, map_add, map_ofNat, hR, hP1, hP2]; ring
  have haa : a + a ≠ 0 := by
    rw [← hA, RingOfIntegers.coe_ne_zero_iff]
    exact mul_ne_zero (mul_ne_zero (mul_ne_zero h2r h0₁) h0₂) h0₃
  -- valuations
  set v₁ := primePlace h1
  set v₂ := primePlace h2
  have o1A : ord M v₁ (a + a) = 1 := by
    rw [← hA, ord4 v₁ h2r h0₁ h0₂ h0₃, ord_other h1 hn1, ord_self h1, ord_other h1 n12,
      ord_other h1 n13]; norm_num
  have o2A : ord M v₂ (a + a) = 1 := by
    rw [← hA, ord4 v₂ h2r h0₁ h0₂ h0₃, ord_other h2 hn2, ord_other h2 n21, ord_self h2,
      ord_other h2 n23]; norm_num
  have o1B : ord M v₁ (P1 * (P1 + 2 * R * P2) ^ 2) = 1 := by
    rw [← hB, ord3 v₁ h0₁ h0₃ h0₃, ord_self h1, ord_other h1 n13]; norm_num
  have o2B : ord M v₂ (P1 * (P1 + 2 * R * P2) ^ 2) = 0 := by
    rw [← hB, ord3 v₂ h0₁ h0₃ h0₃, ord_other h2 n21, ord_other h2 n23]; norm_num
  have hBne : P1 * (P1 + 2 * R * P2) ^ 2 ≠ 0 := by
    rw [← hB, RingOfIntegers.coe_ne_zero_iff]
    exact mul_ne_zero (mul_ne_zero h0₁ h0₃) h0₃
  -- the two points
  have hT : (curveE a).Nonsingular 0 a := R4C.nonsing_zero_pm ha a rfl
  have hQ : (curveE a).Nonsingular (P1 * (P1 + 2 * R * P2)) (P1 * (P1 + 2 * R * P2) * (P1 + R * P2)) := by
    rw [R2A.nonsingular_iff ha]; try simp only [ha_def]
    rw [haE']
    exact (R4C.explicit_point R P1 P2).1
  have hyQ : P1 * (P1 + 2 * R * P2) * (P1 + R * P2) + a = P1 * (P1 + 2 * R * P2) ^ 2 := by
    try simp only [ha_def]
    rw [haE']; exact (R4C.explicit_point R P1 P2).2
  have kT := kumHom_some ha hT haa
  have kQ := kumHom_some ha hQ (by rw [hyQ]; exact hBne)
  rw [hyQ] at kQ
  -- the map to `(ℤ/3)²`
  set ψ : (curveE a).Point →+ ZMod 3 × ZMod 3 :=
    ((ordCl v₁).comp (kumHom ha)).prod ((ordCl v₂).comp (kumHom ha)) with hψ
  have hψT : ψ (.some 0 a hT) = (1, 1) := by
    simp only [hψ, AddMonoidHom.prod_apply, AddMonoidHom.comp_apply, kT, ordCl_val _ haa, o1A,
      o2A]
    rfl
  have hψQ : ψ (.some _ _ hQ) = (1, 0) := by
    simp only [hψ, AddMonoidHom.prod_apply, AddMonoidHom.comp_apply, kQ, ordCl_val _ hBne, o1B,
      o2B]
    rfl
  have hker : (R4C.piHom (R2A.sigma hω ha)).range ≤ ψ.ker := by
    rintro _ ⟨P, rfl⟩
    rw [AddMonoidHom.mem_ker]
    simp only [hψ, AddMonoidHom.prod_apply, AddMonoidHom.comp_apply, kumHom_pi, map_zero]
    rfl
  set ψ' := QuotientAddGroup.lift _ ψ hker
  have hsurj : Function.Surjective ψ' :=
    zmod3_pair_surj ψ' (QuotientAddGroup.mk (.some 0 a hT)) (QuotientAddGroup.mk (.some _ _ hQ))
      (by rw [QuotientAddGroup.lift_mk]; exact hψT) (by rw [QuotientAddGroup.lift_mk]; exact hψQ)
  haveI := finite_quot hω ha
  have hc := Nat.card_le_card_of_surjective ψ' hsurj
  have h9 : Nat.card (ZMod 3 × ZMod 3) = 9 := by
    rw [Nat.card_prod, Nat.card_zmod]
  rw [h9] at hc
  exact hc

/-- The §A.1 data with only the **upper bound** `#E_a(M)/πE_a(M) ≤ 9` for the final twists
(`dim Sel_π(E_a/M) ≤ 2`, Lemma A.2 with `h = e = 1`, via Lemma A.1 and global reciprocity), and the
valuation conditions at `w`. Otherwise identical to `DescentData`. -/
structure UpperData (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [Algebra K H] where
  M : Type
  [instField : Field M]
  [instNF : NumberField M]
  [instAlg : Algebra K M]
  [instDec : DecidableEq M]
  [instGal : IsGalois K M]
  m : ℕ
  basis : Module.Basis (Fin m) K M
  ω : M
  hω : ω ^ 2 + ω + 1 = 0
  σ : M ≃ₐ[K] M
  hσω : σ ω = ω
  r : 𝓞 M
  C : 𝓞 M
  u₁ : 𝓞 M
  u₂ : 𝓞 M
  k : ℕ
  hr : r ≠ 0
  hC : C ≠ 0
  hCr : C ∣ r
  hrC : 2 * r ∣ C ^ k
  hu₁ : IsCoprime u₁ C
  hu₂ : IsCoprime u₂ C
  T : Finset (Ideal (𝓞 M))
  upper : ∀ π₁ π₂ : 𝓞 M, TripleOK r C u₁ u₂ T π₁ π₂ → ∀ ha : tripleA r π₁ π₂ ≠ 0,
    ExtraA K H M σ (tripleA r π₁ π₂) ∧
      Nat.card ((curveE (tripleA r π₁ π₂)).Point ⧸ (R4C.piHom (R2A.sigma hω ha)).range) ≤ 9

attribute [instance] UpperData.instField UpperData.instNF UpperData.instAlg
  UpperData.instDec UpperData.instGal

/-- **Gap: the Selmer upper bound of §A.1** (arXiv 2612.08971 l.1688–1823): Lemma A.1 (local
Kummer images, [Sch98, Thm 2.3], [Fis03, Lemma 2.4]), Lemma A.2 (cubic twist at three good primes,
global cubic reciprocity), the reduction of `Sel_π(E_r)` to `⟨[2r]⟩` by ray-class prime triples,
the rescaling `r ↦ C³r` and the residues `(u, u⁴, u)` force `dim Sel_π(E_a/M) ≤ 2`, hence
`#E_a(M)/πE_a(M) ≤ 9`, for every admissible final triple; plus the valuation conditions at `w`.
The explicit point, the Kummer map and the prime-triple theorem are not part of it. -/
def Gap_A1_SelmerUpper : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [NumberField H] [Algebra K H]
    [FiniteDimensional K H] [IsGalois K H], Nonempty (UpperData K H)

/-- The upper bound plus the proved lower bound give the descent data. -/
theorem gap_A1_Descent_of_upper (g : Gap_A1_SelmerUpper) : Gap_A1_Descent := by
  intro K _ _ H _ _ _ _ _
  obtain ⟨D⟩ := g K H
  exact ⟨⟨D.M, D.m, D.basis, D.ω, D.hω, UpperData.σ D, D.hσω, D.r, D.C, D.u₁, D.u₂, D.k, D.hr,
    D.hC, D.hCr, D.hrC, D.hu₁, D.hu₂, D.T, fun π₁ π₂ hok ha =>
      ⟨(D.upper π₁ π₂ hok ha).1, le_antisymm (D.upper π₁ π₂ hok ha).2
        (card_ge_nine D.hω D.hr D.hCr D.hrC D.hu₁ D.hu₂ hok ha)⟩⟩⟩

/-- **`R4C.Gap_Lemma33_Selmer` from the Selmer upper bound alone.** -/
theorem gap_Lemma33_Selmer_of_upper (g : Gap_A1_SelmerUpper) : R4C.Gap_Lemma33_Selmer :=
  gap_Lemma33_Selmer_of_descent (gap_A1_Descent_of_upper g)

end Lower

end R7C
end H10NumberFields

#print axioms H10NumberFields.R7C.card_ge_nine
#print axioms H10NumberFields.R7C.gap_A1_Descent_of_upper
#print axioms H10NumberFields.R7C.gap_Lemma33_Selmer_of_upper
