import Mathproof.H10NumberFields.R3ASec3Split

/-!
# `R3A.Gap_FrobSplit` proved

arXiv 2612.08971, proof of Prop. 3.13 (p. 21): "Since `y ∈ K` and `f` is monic, `y` is integral at
`v` and `f` has a root modulo `v`. The extension `H/K` is Galois and `v` avoids the discriminant of
`f`, so Frobenius is the identity."

Proof (Dedekind–Kummer, Neukirch I (8.3), (9.4)). Let `θ ∈ 𝓞 H` be a primitive integral element of
`H/K`, `f = minpoly_{𝓞 K} θ` (monic) and `d = f'(θ) ≠ 0`. By `conductor_mul_differentIdeal`,
`𝔣_θ · 𝔇_{H/K} = (d)`. Pick `0 ≠ n ∈ (d) ∩ 𝓞 K` and let `S_f = {v | n ∈ v}` (finite).
* `⇒` (all `v`): residue degree one at a prime `P | v` gives `θ ≡ y (mod P)`, so `f(y) ∈ P ∩ 𝓞 K = v`.
* `⇐` (`v ∉ S_f`): `v` is coprime to the conductor, so Mathlib's Kummer–Dedekind isomorphism
  `𝓞 H / v𝓞 H ≃ k_v[X]/(f̄)` composed with evaluation at the root `ȳ` gives a prime `P | v` of
  residue degree one; Galois makes every residue degree one, and `v` is prime to the different,
  so every prime above `v` is unramified (`not_dvd_differentIdeal_iff`).
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R4A

open NumberField IsDedekindDomain Polynomial

section FrobSplit

variable {K : Type} [Field K] [NumberField K] {H : Type} [Field H] [NumberField H] [Algebra K H]

/-- Residue degree one is surjectivity of `𝓞 K → 𝓞 H / P`. -/
theorem inertiaDeg_eq_one_iff_surj (v : HeightOneSpectrum (𝓞 K)) (P : Ideal (𝓞 H))
    [P.IsMaximal] [P.LiesOver v.asIdeal] :
    P.inertiaDeg (𝓞 K) = 1 ↔ ∀ s : 𝓞 H, ∃ r : 𝓞 K, s - algebraMap (𝓞 K) (𝓞 H) r ∈ P := by
  haveI : v.asIdeal.IsMaximal := v.isMaximal
  letI : Field (𝓞 K ⧸ v.asIdeal) := Ideal.Quotient.field _
  letI : Field (𝓞 H ⧸ P) := Ideal.Quotient.field _
  rw [Ideal.inertiaDeg_eq_of_isMaximal v.asIdeal P,
    finrank_eq_one_iff_of_ne_zero' (1 : 𝓞 H ⧸ P) one_ne_zero]
  constructor
  · intro h s
    obtain ⟨c, hc⟩ := h (Ideal.Quotient.mk P s)
    obtain ⟨r, rfl⟩ := Ideal.Quotient.mk_surjective c
    refine ⟨r, ?_⟩
    rw [← Ideal.Quotient.eq, ← hc, Algebra.smul_def, mul_one,
      Ideal.Quotient.algebraMap_mk_of_liesOver]
  · intro h w
    obtain ⟨s, rfl⟩ := Ideal.Quotient.mk_surjective w
    obtain ⟨r, hr⟩ := h s
    refine ⟨Ideal.Quotient.mk _ r, ?_⟩
    rw [Algebra.smul_def, mul_one, Ideal.Quotient.algebraMap_mk_of_liesOver]
    exact (Ideal.Quotient.eq.2 hr).symm

/-- `⇒`: if every prime above `v` has residue degree one, `minpoly θ` has a root mod `v`. -/
theorem exists_root_of_splits (θ : 𝓞 H) (v : HeightOneSpectrum (𝓞 K))
    (hs : SplitsCompletelyIn K H v) :
    ∃ y : 𝓞 K, (minpoly (𝓞 K) θ).eval y ∈ v.asIdeal := by
  haveI : v.asIdeal.IsMaximal := v.isMaximal
  obtain ⟨P, hPm, hPl⟩ :=
    Ideal.exists_maximal_ideal_liesOver_of_isIntegral (S := 𝓞 H) v.asIdeal
  have hf := (hs P hPm.isPrime hPl).2
  rw [inertiaDeg_eq_one_iff_surj v P] at hf
  obtain ⟨y, hy⟩ := hf θ
  refine ⟨y, ?_⟩
  set f := minpoly (𝓞 K) θ
  have h0 : aeval θ f = 0 := minpoly.aeval _ _
  have hθ : Ideal.Quotient.mkₐ (𝓞 K) P θ =
      Ideal.Quotient.mkₐ (𝓞 K) P (algebraMap (𝓞 K) (𝓞 H) y) := by
    simpa [Ideal.Quotient.mkₐ_eq_mk] using Ideal.Quotient.eq.2 hy
  have key : algebraMap (𝓞 K) (𝓞 H) (f.eval y) ∈ P := by
    rw [← Ideal.Quotient.eq_zero_iff_mem]
    calc Ideal.Quotient.mk P (algebraMap (𝓞 K) (𝓞 H) (f.eval y))
        = Ideal.Quotient.mkₐ (𝓞 K) P (aeval (algebraMap (𝓞 K) (𝓞 H) y) f) := by
          rw [aeval_algebraMap_apply_eq_algebraMap_eval]; rfl
      _ = aeval (Ideal.Quotient.mkₐ (𝓞 K) P (algebraMap (𝓞 K) (𝓞 H) y)) f :=
          (aeval_algHom_apply _ _ _).symm
      _ = aeval (Ideal.Quotient.mkₐ (𝓞 K) P θ) f := by rw [hθ]
      _ = Ideal.Quotient.mkₐ (𝓞 K) P (aeval θ f) := aeval_algHom_apply _ _ _
      _ = 0 := by rw [h0, map_zero]
  exact (Ideal.mem_of_liesOver P v.asIdeal _).2 key

/-- `⇐`, first half: at `v` coprime to the conductor of `θ`, a root of `minpoly θ` mod `v` gives a
maximal ideal `P | v` of residue degree one (Kummer–Dedekind). -/
theorem exists_deg_one_prime (θ : 𝓞 H) (hθ : IsIntegral (𝓞 K) θ) (v : HeightOneSpectrum (𝓞 K))
    (hc : (conductor (𝓞 K) θ).comap (algebraMap (𝓞 K) (𝓞 H)) ⊔ v.asIdeal = ⊤)
    (y : 𝓞 K) (hy : (minpoly (𝓞 K) θ).eval y ∈ v.asIdeal) :
    ∃ P : Ideal (𝓞 H), P.IsMaximal ∧ P.LiesOver v.asIdeal ∧ P.inertiaDeg (𝓞 K) = 1 := by
  haveI : v.asIdeal.IsMaximal := v.isMaximal
  letI : Field (𝓞 K ⧸ v.asIdeal) := Ideal.Quotient.field _
  set f := minpoly (𝓞 K) θ with hfdef
  let e := KummerDedekind.quotMapEquivQuotQuotMap hc hθ
  set yb := Ideal.Quotient.mk v.asIdeal y
  have hroot : (f.map (Ideal.Quotient.mk v.asIdeal)).eval yb = 0 := by
    rw [Polynomial.eval_map, Polynomial.eval₂_at_apply, Ideal.Quotient.eq_zero_iff_mem]
    exact hy
  let ψ : (𝓞 K ⧸ v.asIdeal)[X] ⧸ Ideal.span {f.map (Ideal.Quotient.mk v.asIdeal)} →+*
      𝓞 K ⧸ v.asIdeal :=
    Ideal.Quotient.lift _ (Polynomial.evalRingHom yb) (by
      intro a ha
      obtain ⟨b, rfl⟩ := Ideal.mem_span_singleton'.1 ha
      simp [hroot])
  let φ : 𝓞 H →+* 𝓞 K ⧸ v.asIdeal :=
    ψ.comp (e.toRingHom.comp (Ideal.Quotient.mk (v.asIdeal.map (algebraMap (𝓞 K) (𝓞 H)))))
  have he : ∀ r : 𝓞 K, e (Ideal.Quotient.mk _ (algebraMap (𝓞 K) (𝓞 H) r)) =
      Ideal.Quotient.mk _ (Polynomial.C (Ideal.Quotient.mk v.asIdeal r)) := by
    intro r
    apply e.symm.injective
    rw [RingEquiv.symm_apply_apply]
    have := KummerDedekind.quotMapEquivQuotQuotMap_symm_apply hc hθ (Polynomial.C r)
    simp only [Polynomial.map_C, aeval_C] at this
    exact this.symm
  have hφ : ∀ r : 𝓞 K, φ (algebraMap (𝓞 K) (𝓞 H) r) = Ideal.Quotient.mk v.asIdeal r := by
    intro r
    change ψ (e (Ideal.Quotient.mk _ (algebraMap (𝓞 K) (𝓞 H) r))) = _
    rw [he r]
    change Polynomial.evalRingHom yb (Polynomial.C (Ideal.Quotient.mk v.asIdeal r)) = _
    simp
  have hsurj : Function.Surjective φ := by
    intro c
    obtain ⟨r, rfl⟩ := Ideal.Quotient.mk_surjective c
    exact ⟨_, hφ r⟩
  haveI hmax : (RingHom.ker φ).IsMaximal := RingHom.ker_isMaximal_of_surjective φ hsurj
  haveI hlies : (RingHom.ker φ).LiesOver v.asIdeal := by
    refine ⟨?_⟩
    ext r
    simp only [Ideal.under, Ideal.mem_comap, RingHom.mem_ker, hφ, Ideal.Quotient.eq_zero_iff_mem]
  refine ⟨RingHom.ker φ, hmax, hlies, ?_⟩
  rw [inertiaDeg_eq_one_iff_surj v (RingHom.ker φ)]
  intro s
  obtain ⟨r, hr⟩ := Ideal.Quotient.mk_surjective (φ s)
  refine ⟨r, ?_⟩
  rw [RingHom.mem_ker, map_sub, hφ, hr, sub_self]

/-- A primitive integral element of `H/K`. -/
theorem exists_primitive_integral (K H : Type) [Field K] [NumberField K] [Field H] [NumberField H]
    [Algebra K H] :
    ∃ θ : 𝓞 H, Algebra.adjoin K {algebraMap (𝓞 H) H θ} = ⊤ := by
  obtain ⟨α, hα⟩ := Field.exists_primitive_element K H
  obtain ⟨n, hn, hint⟩ := exists_integral_multiples ℤ ℚ (L := H) {α}
  have hβ : IsIntegral ℤ ((n : H) * α) := by
    simpa [zsmul_eq_mul] using hint α (Finset.mem_singleton_self α)
  refine ⟨⟨(n : H) * α, hβ⟩, ?_⟩
  have hnH : (n : H) ≠ 0 := Int.cast_ne_zero.mpr hn
  have htop : IntermediateField.adjoin K {(n : H) * α} = ⊤ := by
    rw [eq_top_iff, ← hα, IntermediateField.adjoin_simple_le_iff]
    have h1 : (n : H) * α ∈ IntermediateField.adjoin K {(n : H) * α} :=
      IntermediateField.mem_adjoin_simple_self K _
    have h2 : (n : H) ∈ IntermediateField.adjoin K {(n : H) * α} := by
      have : algebraMap K H (n : K) = (n : H) := map_intCast _ _
      rw [← this]
      exact IntermediateField.algebraMap_mem _ _
    have h3 := (IntermediateField.adjoin K {(n : H) * α}).mul_mem
      ((IntermediateField.adjoin K {(n : H) * α}).inv_mem h2) h1
    rwa [← mul_assoc, inv_mul_cancel₀ hnH, one_mul] at h3
  have := congrArg IntermediateField.toSubalgebra htop
  rw [IntermediateField.adjoin_simple_toSubalgebra_of_isAlgebraic
    (Algebra.IsAlgebraic.isAlgebraic _), IntermediateField.top_toSubalgebra] at this
  exact this

set_option maxHeartbeats 1000000 in
/-- **`Gap_FrobSplit` is proved.** -/
theorem gap_FrobSplit_proved : R3A.Gap_FrobSplit := by
  intro K _ _ H _ _ _ _ _
  obtain ⟨θ, hadj⟩ := exists_primitive_integral K H
  have hθ : IsIntegral (𝓞 K) θ := Algebra.IsIntegral.isIntegral θ
  set f := minpoly (𝓞 K) θ with hfdef
  set d := aeval θ (derivative f) with hddef
  have hcd : conductor (𝓞 K) θ * differentIdeal (𝓞 K) (𝓞 H) = Ideal.span {d} :=
    conductor_mul_differentIdeal (𝓞 K) K H θ hadj
  have hdD : d ∈ differentIdeal (𝓞 K) (𝓞 H) := aeval_derivative_mem_differentIdeal (𝓞 K) K H θ hadj
  have hd0 : d ≠ 0 := by
    have hne₁ : aeval (algebraMap (𝓞 H) H θ) (derivative (minpoly K (algebraMap (𝓞 H) H θ))) ≠ 0 :=
      (Algebra.IsSeparable.isSeparable _ _).aeval_derivative_ne_zero (minpoly.aeval _ _)
    have : algebraMap (𝓞 H) H d ≠ 0 := by
      rwa [minpoly.isIntegrallyClosed_eq_field_fractions K H hθ, derivative_map,
        aeval_map_algebraMap, aeval_algebraMap_apply] at hne₁
    exact fun h => this (by rw [h, map_zero])
  have hJ : (Ideal.span {d}).under (𝓞 K) ≠ ⊥ :=
    Ideal.under_ne_bot_of_integral_mem hd0 (Ideal.mem_span_singleton_self d)
      (Algebra.IsIntegral.isIntegral d)
  obtain ⟨n, hnJ, hn0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hJ
  have hnd : algebraMap (𝓞 K) (𝓞 H) n ∈ Ideal.span {d} := hnJ
  have hspan : Ideal.span {n} ≠ 0 := by simp [hn0]
  have hfin : {v : HeightOneSpectrum (𝓞 K) | n ∈ v.asIdeal}.Finite := by
    simpa only [← Ideal.dvd_span_singleton] using Ideal.finite_factors hspan
  refine ⟨f, hfin.toFinset, minpoly.monic hθ, fun v hv => ?_⟩
  have hnv : n ∉ v.asIdeal := by simpa using hv
  haveI : v.asIdeal.IsMaximal := v.isMaximal
  constructor
  · exact exists_root_of_splits θ v
  · rintro ⟨y, hy⟩
    -- coprime to the conductor
    have hnc : n ∈ (conductor (𝓞 K) θ).comap (algebraMap (𝓞 K) (𝓞 H)) := by
      rw [Ideal.mem_comap]
      have hle : Ideal.span {d} ≤ conductor (𝓞 K) θ := hcd ▸ Ideal.mul_le_left
      exact hle hnd
    have hc : (conductor (𝓞 K) θ).comap (algebraMap (𝓞 K) (𝓞 H)) ⊔ v.asIdeal = ⊤ := by
      by_contra hne
      have := (v.isMaximal).eq_of_le hne le_sup_right
      exact hnv (this ▸ Ideal.mem_sup_left hnc)
    obtain ⟨P, hPm, hPl, hPf⟩ := exists_deg_one_prime θ hθ v hc y hy
    intro Q hQ hQl
    constructor
    · haveI : Algebra.IsUnramifiedAt (𝓞 K) Q := by
        rw [← not_dvd_differentIdeal_iff]
        intro hdvd
        have hdQ : d ∈ Q := Ideal.dvd_iff_le.1 hdvd hdD
        have : algebraMap (𝓞 K) (𝓞 H) n ∈ Q :=
          (Ideal.span_singleton_le_iff_mem Q).2 hdQ hnd
        exact hnv ((Ideal.mem_of_liesOver Q v.asIdeal n).2 this)
      exact Ideal.ramificationIdx_eq_one_of_isUnramifiedAt
    · rw [Ideal.inertiaDeg_eq_of_isGaloisGroup v.asIdeal Q P Gal(H/K)]
      exact hPf

end FrobSplit

end R4A
end H10NumberFields

#print axioms H10NumberFields.R4A.gap_FrobSplit_proved
