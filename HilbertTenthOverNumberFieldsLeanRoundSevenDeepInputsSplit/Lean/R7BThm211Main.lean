import Mathproof.H10NumberFields.R7BThm211

/-!
# [KMMSY] Thm 2.11 (= Cor 8.29) proved

`Gap_KMM_Thm211`: if `A ⊆ P_K` has positive relative upper density in the prime elements (in
boxes), then there is an NL-compatible `O_K^×`-fundamental domain `D` with
`limsup #(A ∩ D ∩ box_M) / #(P_K ∩ D ∩ box_M) > 0`.

Proof. Fix the cone domain `D₀` (R7BThm211) and a large `T`.
* *Small norms* `N(α) ≤ (c₀M)^n / T`: the unit-multiplicity count of R7-A
  (`R7A.ncard_primeBox_le`), redone with the norm restriction (`card_small_le`, adapted from
  R7-A's proof with attribution), gives `≪ (log T + 1)^n / T · M^n / log M`.
* *Large norms*: `α = ε d` with `d ∈ D₀` and `|σ ε| ≤ R(T)` for every `σ`
  (`unit_bound`), so `ε` ranges over a finite set `E` of units.
* `#(A ∩ box_M) ≥ c #(P_K ∩ box_M) ≥ c c₁ M^n / log M` frequently (Prop 7.8 for `D₀`,
  `gap_KMM_PrimeCount_proved`); with `T` large the small part is `≤ c c₁/4 · M^n/log M`,
  so for frequently many `M` some `ε ∈ E` has `#(A ∩ ε D₀ ∩ box_M) ≫ M^n / log M`; one `ε`
  works for infinitely many `M` (`E` finite), and `#(P_K ∩ ε D₀ ∩ box_M) ≪ M^n / log M` by
  Prop 8.17 (`R7A.gap_KMM817_proved`). `D = ε D₀`.
-/

set_option autoImplicit false

noncomputable section

namespace H10NumberFields
namespace R7B

open NumberField Filter IsDedekindDomain
open scoped Classical

variable (K : Type) [Field K] [NumberField K]

/-! ### Small norms (adapted from R-7A's `ncard_primeBox_le`) -/

/-- **Unit multiplicity count with a norm cut** (R7-A's `ncard_primeBox_le`, restricted to
`N(α) ≤ Y`; the proof is R7-A's with the extra filter). -/
theorem card_small_le (M : ℕ) (hM : 1 ≤ M) (Y : ℝ)
    (hY : Y ≤ (R7A.c0 K * M) ^ Module.finrank ℚ K) :
    (((R4D.primeBox_finite (K := K) M).toFinset.filter (fun α => nrm K α ≤ Y)).card : ℝ) ≤
      ((Embeddings.finite_of_norm_le K ℂ 2).toFinset.card : ℝ) *
        ∑ v ∈ TauCeti.primesLE K Y,
          (2 * Real.log ((R7A.c0 K * M) ^ Module.finrank ℚ K /
            (Ideal.absNorm v.asIdeal : ℝ)) + 2) ^ Module.finrank ℚ K := by
  set A : ℝ := R7A.c0 K * M with hAdef
  have hA1 : 1 ≤ A := one_le_mul_of_one_le_of_one_le (R7A.one_le_c0 K) (by exact_mod_cast hM)
  have hA0 : 0 < A := by linarith
  set X : ℝ := A ^ Module.finrank ℚ K with hXdef
  set F := (Embeddings.finite_of_norm_le K ℂ 2).toFinset with hF
  set s := (R4D.primeBox_finite (K := K) M).toFinset.filter (fun α => nrm K α ≤ Y) with hs
  let key : 𝓞 K → Ideal (𝓞 K) × ((K →+* ℂ) → ℤ) := fun α =>
    (Ideal.span {α}, fun σ => ⌊2 * Real.log ‖σ (α : K)‖⌋)
  have hbox : ∀ α ∈ s, Prime α ∧ (∀ σ : K →+* ℂ, ‖σ (α : K)‖ ≤ A) ∧ nrm K α ≤ Y := by
    intro α hα
    rw [hs, Finset.mem_filter, Set.Finite.mem_toFinset] at hα
    exact ⟨hα.1.1, fun σ => R7A.norm_le_of_box K hα.1.2 σ, hα.2⟩
  have hfib : ∀ k ∈ s.image key, (s.filter (fun β => key β = k)).card ≤ F.card := by
    intro k hk
    obtain ⟨α, hαs, rfl⟩ := Finset.mem_image.1 hk
    have hα0 : α ≠ 0 := (hbox α hαs).1.ne_zero
    have hαK : (α : K) ≠ 0 := R7A.coe_ne_zero K hα0
    refine Finset.card_le_card_of_injOn (fun β : 𝓞 K => (β : K) / (α : K)) ?_ ?_
    · intro β hβ
      rw [Finset.mem_coe, Finset.mem_filter] at hβ
      obtain ⟨hβs, hkey⟩ := hβ
      have hβ0 : β ≠ 0 := (hbox β hβs).1.ne_zero
      have hβK : (β : K) ≠ 0 := R7A.coe_ne_zero K hβ0
      have hspan : Ideal.span {β} = Ideal.span {α} := congrArg Prod.fst hkey
      have hfl : (fun σ : K →+* ℂ => ⌊2 * Real.log ‖σ (β : K)‖⌋) =
          (fun σ : K →+* ℂ => ⌊2 * Real.log ‖σ (α : K)‖⌋) := congrArg Prod.snd hkey
      obtain ⟨u, hu⟩ := Ideal.span_singleton_eq_span_singleton.1 hspan.symm
      have hq : (β : K) / (α : K) = ((u : 𝓞 K) : K) := by
        rw [div_eq_iff hαK, ← hu]
        exact (map_mul (algebraMap (𝓞 K) K) α u).trans (mul_comm _ _)
      rw [Finset.mem_coe, hF, Set.Finite.mem_toFinset]
      refine ⟨?_, fun σ => ?_⟩
      · show IsIntegral ℤ ((β : K) / (α : K))
        rw [hq]
        exact RingOfIntegers.isIntegral_coe (u : 𝓞 K)
      · show ‖σ ((β : K) / (α : K))‖ ≤ 2
        have hfσ : ⌊2 * Real.log ‖σ (β : K)‖⌋ = ⌊2 * Real.log ‖σ (α : K)‖⌋ := congrFun hfl σ
        have habs := Int.abs_sub_lt_one_of_floor_eq_floor hfσ
        have hpa : 0 < ‖σ (α : K)‖ := norm_pos_iff.2 ((map_ne_zero σ).2 hαK)
        have hpb : 0 < ‖σ (β : K)‖ := norm_pos_iff.2 ((map_ne_zero σ).2 hβK)
        have hlt : Real.log ‖σ (β : K)‖ - Real.log ‖σ (α : K)‖ < 1 / 2 := by
          have := (abs_lt.1 habs).2; linarith
        have hl2 := Real.log_two_gt_d9
        rw [map_div₀, norm_div, div_le_iff₀ hpa,
          ← Real.log_le_log_iff hpb (by positivity), Real.log_mul (by norm_num) hpa.ne']
        linarith
    · intro β₁ _ β₂ _ h
      have h2 : (β₁ : K) / (α : K) = (β₂ : K) / (α : K) := h
      exact RingOfIntegers.coe_injective ((div_left_inj₀ hαK).1 h2)
  let hi : ℤ := ⌊2 * Real.log A⌋
  let lo : HeightOneSpectrum (𝓞 K) → ℤ := fun v =>
    ⌊2 * (Real.log (Ideal.absNorm v.asIdeal : ℝ) - ((Module.finrank ℚ K : ℝ) - 1) * Real.log A)⌋
  let T : HeightOneSpectrum (𝓞 K) → Finset (Ideal (𝓞 K) × ((K →+* ℂ) → ℤ)) := fun v =>
    (Fintype.piFinset (fun _ : K →+* ℂ => Finset.Icc (lo v) hi)).image (fun z => (v.asIdeal, z))
  have himg : s.image key ⊆ (TauCeti.primesLE K Y).biUnion T := by
    intro k hk
    obtain ⟨α, hαs, rfl⟩ := Finset.mem_image.1 hk
    obtain ⟨hpr, hle, hYα⟩ := hbox α hαs
    have hα0 : α ≠ 0 := hpr.ne_zero
    have hαK : (α : K) ≠ 0 := R7A.coe_ne_zero K hα0
    let v : HeightOneSpectrum (𝓞 K) :=
      ⟨Ideal.span {α}, (Ideal.span_singleton_prime hα0).2 hpr, by
        rw [Ne, Ideal.span_singleton_eq_bot]; exact hα0⟩
    rw [Finset.mem_biUnion]
    refine ⟨v, ?_, ?_⟩
    · refine (TauCeti.mem_normLE
        (fun v : HeightOneSpectrum (𝓞 K) => Ideal.absNorm v.asIdeal)).2 ?_
      show (Ideal.absNorm (Ideal.span {α}) : ℝ) ≤ Y
      exact hYα
    · refine Finset.mem_image.2 ⟨fun σ => ⌊2 * Real.log ‖σ (α : K)‖⌋, ?_, rfl⟩
      rw [Fintype.mem_piFinset]
      intro σ
      rw [Finset.mem_Icc]
      have hpos : 0 < ‖σ (α : K)‖ := norm_pos_iff.2 ((map_ne_zero σ).2 hαK)
      constructor
      · apply Int.floor_le_floor
        have := R7A.log_norm_lower K hα0 hle σ
        show 2 * (Real.log (Ideal.absNorm (Ideal.span {α}) : ℝ) -
          ((Module.finrank ℚ K : ℝ) - 1) * Real.log A) ≤ 2 * Real.log ‖σ (α : K)‖
        linarith
      · apply Int.floor_le_floor
        have := Real.log_le_log hpos (hle σ)
        linarith
  have hcardT : ∀ v ∈ TauCeti.primesLE K Y, ((T v).card : ℝ) ≤
      (2 * Real.log (X / (Ideal.absNorm v.asIdeal : ℝ)) + 2) ^ Module.finrank ℚ K := by
    intro v hv
    have hN2 := TauCeti.two_le_absNorm_asIdeal_real v
    have hNX : (Ideal.absNorm v.asIdeal : ℝ) ≤ X :=
      ((TauCeti.mem_normLE (fun v : HeightOneSpectrum (𝓞 K) => Ideal.absNorm v.asIdeal)).1
        hv).trans hY
    have hN0 : (0 : ℝ) < Ideal.absNorm v.asIdeal := by linarith
    have hX0 : 0 < X := by positivity
    have hlogX : Real.log X = (Module.finrank ℚ K : ℝ) * Real.log A := by
      rw [hXdef, Real.log_pow]
    have hlogq : Real.log (X / (Ideal.absNorm v.asIdeal : ℝ)) =
        Real.log X - Real.log (Ideal.absNorm v.asIdeal : ℝ) :=
      Real.log_div hX0.ne' hN0.ne'
    have hq0 : 0 ≤ Real.log (X / (Ideal.absNorm v.asIdeal : ℝ)) :=
      Real.log_nonneg ((one_le_div hN0).2 hNX)
    have hT : (T v).card ≤ (Finset.Icc (lo v) hi).card ^ Module.finrank ℚ K := by
      refine (Finset.card_image_le).trans ?_
      rw [Fintype.card_piFinset, Finset.prod_const, Finset.card_univ,
        NumberField.Embeddings.card]
    have hIcc : ((Finset.Icc (lo v) hi).card : ℝ) ≤
        2 * Real.log (X / (Ideal.absNorm v.asIdeal : ℝ)) + 2 := by
      rw [Int.card_Icc]
      have h1 : ((hi : ℤ) : ℝ) ≤ 2 * Real.log A := Int.floor_le _
      have h2 : 2 * (Real.log (Ideal.absNorm v.asIdeal : ℝ) -
          ((Module.finrank ℚ K : ℝ) - 1) * Real.log A) - 1 < ((lo v : ℤ) : ℝ) :=
        Int.sub_one_lt_floor _
      rcases le_or_gt (hi + 1 - lo v) 0 with hz | hz
      · rw [Int.toNat_of_nonpos hz, Nat.cast_zero]; linarith
      · have hc : (((hi + 1 - lo v).toNat : ℕ) : ℝ) = ((hi + 1 - lo v : ℤ) : ℝ) := by
          rw [← Int.cast_natCast (R := ℝ), Int.toNat_of_nonneg hz.le]
        rw [hc]; push_cast; linarith
    calc ((T v).card : ℝ) ≤ ((Finset.Icc (lo v) hi).card : ℝ) ^ Module.finrank ℚ K := by
          exact_mod_cast hT
      _ ≤ _ := pow_le_pow_left₀ (Nat.cast_nonneg _) hIcc _
  have himgcard : ((s.image key).card : ℝ) ≤ ∑ v ∈ TauCeti.primesLE K Y,
      (2 * Real.log (X / (Ideal.absNorm v.asIdeal : ℝ)) + 2) ^ Module.finrank ℚ K := by
    have h1 : (s.image key).card ≤ ∑ v ∈ TauCeti.primesLE K Y, (T v).card :=
      (Finset.card_le_card himg).trans Finset.card_biUnion_le
    calc ((s.image key).card : ℝ) ≤ ∑ v ∈ TauCeti.primesLE K Y, ((T v).card : ℝ) := by
          exact_mod_cast h1
      _ ≤ _ := Finset.sum_le_sum hcardT
  have hmain : s.card ≤ F.card * (s.image key).card :=
    Finset.card_le_mul_card_image s F.card hfib
  calc (s.card : ℝ) ≤ (F.card : ℝ) * ((s.image key).card : ℝ) := by exact_mod_cast hmain
    _ ≤ _ := mul_le_mul_of_nonneg_left himgcard (Nat.cast_nonneg _)

/-- `Σ_{N𝔭 ≤ Y} (2 log(TY/N𝔭)+2)^n ≤ (log T + 1)^n W(Y)`. -/
theorem sum_le_W (T Y : ℝ) (hT : 1 ≤ T) (hY : 0 < Y) :
    ∑ v ∈ TauCeti.primesLE K Y,
        (2 * Real.log (T * Y / (Ideal.absNorm v.asIdeal : ℝ)) + 2) ^ Module.finrank ℚ K ≤
      (Real.log T + 1) ^ Module.finrank ℚ K * R7A.W K Y := by
  unfold R7A.W
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun v hv => ?_
  have hN2 := TauCeti.two_le_absNorm_asIdeal_real v
  have hNY : (Ideal.absNorm v.asIdeal : ℝ) ≤ Y :=
    (TauCeti.mem_normLE (fun v : HeightOneSpectrum (𝓞 K) => Ideal.absNorm v.asIdeal)).1 hv
  have hN0 : (0 : ℝ) < Ideal.absNorm v.asIdeal := by linarith
  have hT0 : 0 < T := by linarith
  have hlogT : 0 ≤ Real.log T := Real.log_nonneg hT
  have hb : 0 ≤ Real.log (Y / (Ideal.absNorm v.asIdeal : ℝ)) :=
    Real.log_nonneg ((one_le_div hN0).2 hNY)
  have hsplit : Real.log (T * Y / (Ideal.absNorm v.asIdeal : ℝ)) =
      Real.log T + Real.log (Y / (Ideal.absNorm v.asIdeal : ℝ)) := by
    rw [mul_div_assoc, Real.log_mul hT0.ne' (div_pos hY hN0).ne']
  rw [hsplit, ← mul_pow]
  apply pow_le_pow_left₀ (by positivity)
  nlinarith

/-- Choice of `T`: `(log T + 1)^n / T ≤ δ`. -/
theorem exists_T (n : ℕ) (δ : ℝ) (hδ : 0 < δ) :
    ∃ T : ℝ, 1 ≤ T ∧ (Real.log T + 1) ^ n / T ≤ δ := by
  have h := (Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero n).eventually
    (Iic_mem_nhds (show (0 : ℝ) < δ / 2 ^ n by positivity))
  obtain ⟨s₀, hs₀⟩ := eventually_atTop.1 h
  set s := max s₀ 1 with hsdef
  have hs1 : 1 ≤ s := le_max_right _ _
  have hss : s ^ n * Real.exp (-s) ≤ δ / 2 ^ n := hs₀ s (le_max_left _ _)
  refine ⟨Real.exp s, Real.one_le_exp (by linarith), ?_⟩
  rw [Real.log_exp, div_eq_mul_inv, ← Real.exp_neg]
  have h1 : (s + 1) ^ n ≤ (2 * s) ^ n := pow_le_pow_left₀ (by linarith) (by linarith) n
  have h2 : (2 * s) ^ n * Real.exp (-s) = 2 ^ n * (s ^ n * Real.exp (-s)) := by
    rw [mul_pow]; ring
  calc (s + 1) ^ n * Real.exp (-s) ≤ (2 * s) ^ n * Real.exp (-s) :=
        mul_le_mul_of_nonneg_right h1 (Real.exp_pos _).le
    _ = 2 ^ n * (s ^ n * Real.exp (-s)) := h2
    _ ≤ 2 ^ n * (δ / 2 ^ n) := mul_le_mul_of_nonneg_left hss (by positivity)
    _ = δ := by field_simp

/-! ### Large norms: bounded units -/

/-- If `α = u d` with `d` in the cone, `|σ α| ≤ A` for all `σ` and `N(α) > A^n / T`, then
`|σ u| ≤ exp(log T + n(n-1) log C_b)`. -/
theorem unit_bound (Cb : ℝ) (hCb : 1 ≤ Cb)
    (hcone : ∀ d : 𝓞 K, InCone K d → ∀ σ : K →+* ℂ,
      ‖σ (d : K)‖ ^ Module.finrank ℚ K ≤ Cb ^ Module.finrank ℚ K * nrm K d)
    (T A : ℝ) (hT : 1 ≤ T) (hA : 0 < A) (u : (𝓞 K)ˣ) (d : 𝓞 K) (hd : InCone K d)
    (hle : ∀ σ : K →+* ℂ, ‖σ ((((u : 𝓞 K) * d : 𝓞 K)) : K)‖ ≤ A)
    (hN : A ^ Module.finrank ℚ K / T < nrm K d) (σ : K →+* ℂ) :
    ‖σ ((u : 𝓞 K) : K)‖ ≤
      Real.exp (Real.log T + (Module.finrank ℚ K : ℝ) * ((Module.finrank ℚ K : ℝ) - 1) *
        Real.log Cb) := by
  set n := Module.finrank ℚ K with hndef
  have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast (Module.finrank_pos : 0 < n)
  have hd0 : d ≠ 0 := hd.1
  have hdK : (d : K) ≠ 0 := R7A.coe_ne_zero K hd0
  have hpos : ∀ τ : K →+* ℂ, 0 < ‖τ (d : K)‖ := fun τ => norm_pos_iff.2 ((map_ne_zero τ).2 hdK)
  have huK : ((u : 𝓞 K) : K) ≠ 0 := R7A.coe_ne_zero K u.ne_zero
  have hupos : 0 < ‖σ ((u : 𝓞 K) : K)‖ := norm_pos_iff.2 ((map_ne_zero σ).2 huK)
  obtain ⟨τ0, -, hτ0⟩ := Finset.exists_max_image Finset.univ
    (fun τ : K →+* ℂ => ‖τ (d : K)‖) Finset.univ_nonempty
  set A' := ‖τ0 (d : K)‖ with hA'
  have hA'0 : 0 < A' := hpos τ0
  have hνpos : 0 < nrm K d := by
    have : 0 < A ^ n / T := by positivity
    linarith
  -- `n log A' ≤ n log Cb + log ν`
  have h1 : (n : ℝ) * Real.log A' ≤ n * Real.log Cb + Real.log (nrm K d) := by
    have := Real.log_le_log (by positivity) (hcone d hd τ0)
    rwa [Real.log_pow, Real.log_mul (by positivity) hνpos.ne', Real.log_pow] at this
  -- `log ν − (n−1) log A' ≤ log |σ d|`
  have h2 := R7A.log_norm_lower K hd0 (fun τ => hτ0 τ (Finset.mem_univ τ)) σ
  have h2' : Real.log (nrm K d) - ((n : ℝ) - 1) * Real.log A' ≤ Real.log ‖σ (d : K)‖ := h2
  -- `log |σ u| + log |σ d| ≤ log A`
  have h3 : Real.log ‖σ ((u : 𝓞 K) : K)‖ + Real.log ‖σ (d : K)‖ ≤ Real.log A := by
    rw [← Real.log_mul hupos.ne' (hpos σ).ne']
    apply Real.log_le_log (mul_pos hupos (hpos σ))
    have := hle σ
    rwa [show ((((u : 𝓞 K) * d : 𝓞 K)) : K) = ((u : 𝓞 K) : K) * (d : K) by push_cast; rfl,
      map_mul, norm_mul] at this
  -- `log ν > n log A − log T`
  have h4 : (n : ℝ) * Real.log A - Real.log T < Real.log (nrm K d) := by
    have := Real.log_lt_log (by positivity) hN
    rwa [Real.log_div (by positivity) (by linarith), Real.log_pow] at this
  have hlogCb : 0 ≤ Real.log Cb := Real.log_nonneg hCb
  have hlogT : 0 ≤ Real.log T := Real.log_nonneg hT
  have key : (n : ℝ) * Real.log ‖σ ((u : 𝓞 K) : K)‖ ≤
      Real.log T + n * (n - 1) * Real.log Cb := by
    have e : (n : ℝ) * ((n - 1) * Real.log A') = (n - 1) * (n * Real.log A') := by ring
    have h5 : ((n : ℝ) - 1) * (n * Real.log A') ≤
        ((n : ℝ) - 1) * (n * Real.log Cb + Real.log (nrm K d)) :=
      mul_le_mul_of_nonneg_left h1 (by linarith)
    nlinarith
  rw [← Real.log_le_iff_le_exp hupos]
  rcases le_or_gt (Real.log ‖σ ((u : 𝓞 K) : K)‖) 0 with h | h
  · have : 0 ≤ Real.log T + n * (n - 1) * Real.log Cb := by
      have : 0 ≤ (n : ℝ) * (n - 1) * Real.log Cb :=
        mul_nonneg (mul_nonneg (by linarith) (by linarith)) hlogCb
      linarith
    linarith
  · nlinarith

/-- The finite set of units with bounded conjugates. -/
theorem finite_units_le (R : ℝ) :
    {u : (𝓞 K)ˣ | ∀ σ : K →+* ℂ, ‖σ ((u : 𝓞 K) : K)‖ ≤ R}.Finite := by
  refine ((Embeddings.finite_of_norm_le K ℂ R).preimage
    (f := fun u : (𝓞 K)ˣ => ((u : 𝓞 K) : K)) ?_).subset ?_
  · intro u _ v _ h
    exact Units.ext (RingOfIntegers.coe_injective h)
  · intro u hu
    exact ⟨RingOfIntegers.isIntegral_coe (u : 𝓞 K), hu⟩

theorem frequently_exists_finset {ι : Type*} (s : Finset ι) (P : ι → ℕ → Prop)
    (h : ∃ᶠ M in atTop, ∃ i ∈ s, P i M) : ∃ i ∈ s, ∃ᶠ M in atTop, P i M := by
  by_contra hne
  have hev : ∀ᶠ M in atTop, ∀ i ∈ s, ¬ P i M :=
    (eventually_all_finset s).2 fun i hi => not_frequently.1 fun hf => hne ⟨i, hi, hf⟩
  obtain ⟨M, ⟨i, hi, hp⟩, hM⟩ := (h.and_eventually hev).exists
  exact hM i hi hp

/-! ### Thm 2.11 -/

/-- The prime box as a finset. -/
def PBf (M : ℕ) : Finset (𝓞 K) := (R4D.primeBox_finite (K := K) M).toFinset

theorem mem_PBf {M : ℕ} {x : 𝓞 K} : x ∈ PBf K M ↔ x ∈ R2D.primeBox K M :=
  Set.Finite.mem_toFinset _

/-- `A ∩ ε D₀ ∩ P_K ∩ box_M` as a finset. -/
def Gf (A : Set (𝓞 K)) (M : ℕ) (ε : (𝓞 K)ˣ) : Finset (𝓞 K) :=
  (PBf K M).filter (fun x => x ∈ A ∧ x ∈ transl K ε (D0 K))

set_option maxHeartbeats 2000000 in
/-- **[KMMSY, Thm 2.11 = Cor 8.29] proved** (`Gap_KMM_Thm211`). -/
theorem gap_KMM_Thm211_proved : Gap_KMM_Thm211 := by
  intro K _ _ A hAP hdens
  obtain ⟨c, hc, hfreq⟩ := hdens
  obtain ⟨c1, hc1, M1, hPC⟩ :=
    gap_KMM_PrimeCount_proved K (D0 K) (isUnitFundDomain_D0 K) (isNLCompatible_D0 K)
  obtain ⟨C2, hC2, M2, h817⟩ := R7A.gap_KMM817_proved K
  obtain ⟨CW, hCW, X0, hW⟩ := R7A.W_le K
  obtain ⟨Cb, hCb, hcone⟩ := exists_cone_bound K
  have hc01 : 1 ≤ R7A.c0 K := R7A.one_le_c0 K
  set n := Module.finrank ℚ K with hndef
  have hn1 : 1 ≤ n := Module.finrank_pos
  set c0 := R7A.c0 K with hc0def
  obtain ⟨Fc, hFc⟩ : ∃ Fc : ℕ, Fc = (Embeddings.finite_of_norm_le K ℂ 2).toFinset.card :=
    ⟨_, rfl⟩
  obtain ⟨δ, hδ⟩ : ∃ δ : ℝ, δ = c * c1 / (8 * ((Fc : ℝ) + 1) * CW * c0 ^ n) := ⟨_, rfl⟩
  have hδ0 : 0 < δ := by rw [hδ]; positivity
  obtain ⟨T, hT1, hTδ⟩ := exists_T n δ hδ0
  have hT0 : 0 < T := by linarith
  obtain ⟨R, hR⟩ : ∃ R : ℝ, R = Real.exp (Real.log T + (n : ℝ) * ((n : ℝ) - 1) * Real.log Cb) :=
    ⟨_, rfl⟩
  obtain ⟨E, hE⟩ : ∃ E : Finset (𝓞 K)ˣ, E = (finite_units_le K R).toFinset := ⟨_, rfl⟩
  obtain ⟨κ, hκ⟩ : ∃ κ : ℝ, κ = c * c1 / (2 * ((E.card : ℝ) + 1)) := ⟨_, rfl⟩
  have hκ0 : 0 < κ := by rw [hκ]; positivity
  -- the eventual conditions on `M`
  have hev : ∀ᶠ M : ℕ in atTop, M1 ≤ M ∧ M2 ≤ M ∧ (2 : ℝ) ≤ M ∧
      2 * Real.log T ≤ Real.log M ∧ T * X0 ≤ M := by
    have hr : ∀ r : ℝ, ∀ᶠ M : ℕ in atTop, r ≤ (M : ℝ) := fun r =>
      tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop r)
    filter_upwards [eventually_ge_atTop M1, eventually_ge_atTop M2, hr 2,
      hr (Real.exp (2 * Real.log T)), hr (T * X0)] with M h1 h2 h3 h4 h5
    refine ⟨h1, h2, h3, ?_, h5⟩
    rw [← Real.exp_le_exp, Real.exp_log (by linarith)]
    exact h4
  have hfr : ∃ᶠ M : ℕ in atTop, c * ((R2D.primeBox K M).ncard : ℝ) ≤
      ((A ∩ R2D.primeBox K M).ncard : ℝ) :=
    frequently_atTop.2 fun a => hfreq a
  -- the main per-`M` step
  have hmain : ∃ᶠ M : ℕ in atTop, ∃ ε ∈ E, M2 ≤ M ∧
      κ * ((M : ℝ) ^ n / Real.log M) ≤ ((Gf K A M ε).card : ℝ) := by
    refine (hfr.and_eventually hev).mono ?_
    rintro M ⟨hdM, hM1, hM2, hM2r, hlogT, hTX⟩
    obtain ⟨Q, hQ⟩ : ∃ Q : ℝ, Q = (M : ℝ) ^ n / Real.log M := ⟨_, rfl⟩
    rw [← hQ]
    have hlogM : 0 < Real.log M := Real.log_pos (by linarith)
    have hQ0 : 0 < Q := by rw [hQ]; positivity
    obtain ⟨Aa, hAa⟩ : ∃ Aa : ℝ, Aa = c0 * M := ⟨_, rfl⟩
    obtain ⟨X, hX⟩ : ∃ X : ℝ, X = Aa ^ n := ⟨_, rfl⟩
    obtain ⟨Y, hY⟩ : ∃ Y : ℝ, Y = X / T := ⟨_, rfl⟩
    have hAa1 : 1 ≤ Aa := by
      rw [hAa]; exact one_le_mul_of_one_le_of_one_le hc01 (by linarith)
    have hX1 : 1 ≤ X := by rw [hX]; exact one_le_pow₀ hAa1
    have hY0 : 0 < Y := by rw [hY]; positivity
    have hYX : Y ≤ X := by rw [hY]; exact div_le_self (by linarith) hT1
    have hTY : T * Y = X := by rw [hY]; field_simp
    have hYX' : Y ≤ (c0 * M) ^ n := by rw [← hAa, ← hX]; exact hYX
    -- lower bound on `#(A ∩ box)`
    have hlow : c * c1 * Q ≤ ((A ∩ R2D.primeBox K M).ncard : ℝ) := by
      have h1 := hPC M hM1
      have h2 : ((primeSet K ∩ D0 K ∩ boxSet K M).ncard : ℝ) ≤
          ((R2D.primeBox K M).ncard : ℝ) := by
        exact_mod_cast Set.ncard_le_ncard (primeSet_inter_boxSet_subset K _ M)
          (R4D.primeBox_finite M)
      have e : c1 * (M : ℝ) ^ n / Real.log M = c1 * Q := by rw [hQ, mul_div_assoc]
      rw [e] at h1
      calc c * c1 * Q = c * (c1 * Q) := by ring
        _ ≤ c * ((R2D.primeBox K M).ncard : ℝ) :=
            mul_le_mul_of_nonneg_left (h1.trans h2) hc.le
        _ ≤ _ := hdM
    obtain ⟨SA, hSA⟩ : ∃ SA : Finset (𝓞 K), SA = (PBf K M).filter (fun x => x ∈ A) :=
      ⟨_, rfl⟩
    have hSAc : ((A ∩ R2D.primeBox K M).ncard : ℝ) = (SA.card : ℝ) := by
      have : A ∩ R2D.primeBox K M = (SA : Set (𝓞 K)) := by
        ext x; simp [hSA, mem_PBf, and_comm]
      rw [this, Set.ncard_coe_finset]
    have hsplit := Finset.card_filter_add_card_filter_not (s := SA) (fun x => nrm K x ≤ Y)
    -- small part
    have hsmall : ((SA.filter (fun x => nrm K x ≤ Y)).card : ℝ) ≤ c * c1 * Q / 4 := by
      have hsub : SA.filter (fun x => nrm K x ≤ Y) ⊆ (PBf K M).filter (fun x => nrm K x ≤ Y) := by
        intro x hx
        rw [hSA] at hx
        simp only [Finset.mem_filter] at hx ⊢
        exact ⟨hx.1.1, hx.2⟩
      have h1 := card_small_le K M (by exact_mod_cast (show (1 : ℝ) ≤ M by linarith)) Y hYX'
      have h2 := sum_le_W K T Y hT1 hY0
      rw [hTY, hX, hAa] at h2
      have hYX0 : X0 ≤ Y := by
        have : (M : ℝ) ≤ X := by
          calc (M : ℝ) ≤ Aa := by rw [hAa]; nlinarith
            _ ≤ X := by rw [hX]; exact le_self_pow₀ hAa1 (by omega)
        rw [hY, le_div_iff₀ hT0]; nlinarith
      have h3 := hW Y hYX0
      -- `log Y ≥ log M / 2`
      have hlogY : Real.log M / 2 ≤ Real.log Y := by
        rw [hY, Real.log_div (by positivity) hT0.ne', hX, Real.log_pow, hAa,
          Real.log_mul (by linarith) (by positivity)]
        have : 0 ≤ Real.log c0 := Real.log_nonneg hc01
        have : (1 : ℝ) ≤ n := by exact_mod_cast hn1
        nlinarith
      have hlogY0 : 0 < Real.log Y := by linarith
      have h4 : Y / Real.log Y ≤ 2 * Y / Real.log M := by
        rw [div_le_div_iff₀ hlogY0 hlogM]; nlinarith
      have hXc : X = c0 ^ n * (M : ℝ) ^ n := by rw [hX, hAa, mul_pow]
      have hδ' : (Real.log T + 1) ^ n / T * (8 * ((Fc : ℝ) + 1) * CW * c0 ^ n) ≤ c * c1 := by
        rw [hδ, le_div_iff₀ (by positivity)] at hTδ; exact hTδ
      have hFc' : (((Embeddings.finite_of_norm_le K ℂ 2).toFinset.card : ℕ) : ℝ) = (Fc : ℝ) := by
        rw [hFc]
      calc ((SA.filter (fun x => nrm K x ≤ Y)).card : ℝ)
          ≤ (((PBf K M).filter (fun x => nrm K x ≤ Y)).card : ℝ) := by
            exact_mod_cast Finset.card_le_card hsub
        _ ≤ (Fc : ℝ) * ((Real.log T + 1) ^ n * R7A.W K Y) := by
            rw [← hFc']
            exact h1.trans (mul_le_mul_of_nonneg_left h2 (Nat.cast_nonneg _))
        _ ≤ (Fc : ℝ) * ((Real.log T + 1) ^ n * (CW * (2 * Y / Real.log M))) := by
            apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg _)
            apply mul_le_mul_of_nonneg_left _ (pow_nonneg (by linarith [Real.log_nonneg hT1]) _)
            exact h3.trans (mul_le_mul_of_nonneg_left h4 hCW.le)
        _ = 2 * (Fc : ℝ) * CW * c0 ^ n * ((Real.log T + 1) ^ n / T) * Q := by
            rw [hY, hXc, hQ]; field_simp
        _ ≤ 2 * ((Fc : ℝ) + 1) * CW * c0 ^ n * ((Real.log T + 1) ^ n / T) * Q := by
            have hL : 0 ≤ (Real.log T + 1) ^ n / T :=
              div_nonneg (pow_nonneg (by linarith [Real.log_nonneg hT1]) _) hT0.le
            have hp : 0 ≤ 2 * CW * c0 ^ n * ((Real.log T + 1) ^ n / T) * Q :=
              mul_nonneg (mul_nonneg (by positivity) hL) hQ0.le
            linarith [hp]
        _ = ((Real.log T + 1) ^ n / T * (8 * ((Fc : ℝ) + 1) * CW * c0 ^ n)) * Q / 4 := by
            ring
        _ ≤ c * c1 * Q / 4 := by gcongr
    -- large part
    have hlarge : SA.filter (fun x => ¬ nrm K x ≤ Y) ⊆ E.biUnion (Gf K A M) := by
      intro x hx
      rw [hSA] at hx
      simp only [Finset.mem_filter, mem_PBf] at hx
      obtain ⟨⟨hxPB, hxA⟩, hxY⟩ := hx
      have hx0 : x ≠ 0 := hxPB.1.ne_zero
      obtain ⟨d, ⟨hdD, ⟨u, hu⟩⟩, -⟩ := (isUnitFundDomain_D0 K).2 x hx0
      have hxu : x = (u : 𝓞 K) * d := by rw [← hu, mul_comm]
      have hdc : InCone K d := inCone_of_mem_D0 K hdD
      rw [Finset.mem_biUnion]
      refine ⟨u, ?_, ?_⟩
      · rw [hE, Set.Finite.mem_toFinset]
        intro σ
        rw [hR]
        have hle : ∀ τ : K →+* ℂ, ‖τ ((((u : 𝓞 K) * d : 𝓞 K)) : K)‖ ≤ Aa := by
          intro τ
          rw [← hxu, hAa]
          exact R7A.norm_le_of_box K hxPB.2 τ
        have hN : Y < nrm K d := by
          rw [← nrm_unit_mul K u d, ← hxu]; exact lt_of_not_ge hxY
        rw [hY, hX] at hN
        exact unit_bound K Cb hCb hcone T Aa hT1 (by linarith) u d hdc hle hN σ
      · simp only [Gf, Finset.mem_filter, mem_PBf]
        exact ⟨hxPB, hxA, d, hdD, hxu⟩
    have hlargec : (SA.filter (fun x => ¬ nrm K x ≤ Y)).card ≤ ∑ ε ∈ E, (Gf K A M ε).card :=
      (Finset.card_le_card hlarge).trans Finset.card_biUnion_le
    by_contra hcon
    push_neg at hcon
    have hall : ∀ ε ∈ E, ((Gf K A M ε).card : ℝ) ≤ κ * Q := fun ε hε =>
      (hcon ε hε hM2).le
    have hsum : (∑ ε ∈ E, ((Gf K A M ε).card : ℝ)) ≤ (E.card : ℝ) * (κ * Q) := by
      have := Finset.sum_le_card_nsmul E (fun ε => ((Gf K A M ε).card : ℝ)) (κ * Q) hall
      rwa [nsmul_eq_mul] at this
    have hEκ : (E.card : ℝ) * κ ≤ c * c1 / 2 := by
      rw [hκ, mul_div_assoc', div_le_div_iff₀ (by positivity) (by norm_num)]
      nlinarith [mul_pos hc hc1]
    have hEκQ : (E.card : ℝ) * (κ * Q) ≤ c * c1 * Q / 2 := by
      have := mul_le_mul_of_nonneg_right hEκ hQ0.le
      nlinarith
    have htot : (SA.card : ℝ) ≤ c * c1 * Q / 4 + c * c1 * Q / 2 := by
      have h1 : (SA.card : ℝ) = ((SA.filter (fun x => nrm K x ≤ Y)).card : ℝ) +
          ((SA.filter (fun x => ¬ nrm K x ≤ Y)).card : ℝ) := by
        exact_mod_cast hsplit.symm
      have h2 : ((SA.filter (fun x => ¬ nrm K x ≤ Y)).card : ℝ) ≤
          ∑ ε ∈ E, ((Gf K A M ε).card : ℝ) := by
        exact_mod_cast hlargec
      linarith
    have : 0 < c * c1 * Q := by positivity
    rw [hSAc] at hlow
    linarith
  obtain ⟨ε, -, hε⟩ := frequently_exists_finset E _ hmain
  refine ⟨transl K ε (D0 K), isUnitFundDomain_transl K ε (isUnitFundDomain_D0 K),
    isNLCompatible_transl_D0 K ε, κ / C2, by positivity, fun M₀ => ?_⟩
  obtain ⟨M, hMM₀, hM2, hMκ⟩ := frequently_atTop.1 hε M₀
  refine ⟨M, hMM₀, ?_⟩
  have hP : ((primeSet K ∩ transl K ε (D0 K) ∩ boxSet K M).ncard : ℝ) ≤
      ((R2D.primeBox K M).ncard : ℝ) := by
    exact_mod_cast Set.ncard_le_ncard (primeSet_inter_boxSet_subset K _ M)
      (R4D.primeBox_finite M)
  have h817M := h817 M hM2
  have hG : ((Gf K A M ε).card : ℝ) ≤ ((A ∩ transl K ε (D0 K) ∩ boxSet K M).ncard : ℝ) := by
    have hsub : ((Gf K A M ε : Finset (𝓞 K)) : Set (𝓞 K)) ⊆
        A ∩ transl K ε (D0 K) ∩ boxSet K M := by
      intro x hx
      simp only [Gf, Finset.coe_filter, mem_PBf, Set.mem_setOf_eq] at hx
      exact ⟨⟨hx.2.1, hx.2.2⟩, hx.1.2⟩
    have := Set.ncard_le_ncard hsub
      ((R4D.primeBox_finite (K := K) M).subset fun x hx => ⟨hAP hx.1.1, hx.2⟩)
    rw [Set.ncard_coe_finset] at this
    exact_mod_cast this
  calc κ / C2 * ((primeSet K ∩ transl K ε (D0 K) ∩ boxSet K M).ncard : ℝ)
      ≤ κ / C2 * (C2 * (M : ℝ) ^ n / Real.log M) :=
        mul_le_mul_of_nonneg_left (hP.trans h817M) (by positivity)
    _ = κ * ((M : ℝ) ^ n / Real.log M) := by field_simp
    _ ≤ _ := hMκ.trans hG

end R7B
end H10NumberFields

#print axioms H10NumberFields.R7B.gap_KMM_Thm211_proved
