import Mathproof.H10NumberFields.R4DCheb

/-!
# `Gap_BoxTransfer` from the unit adjustment and [KMM+20, Prop 8.17]

arXiv 2612.08971 p. 19, l.1356–1366, split into its two inputs:

* `Gap_UnitAdjust` (geometry of the log embedding, Dirichlet's unit theorem for the totally
  positive units): every totally positive `π ≠ 0` has a totally positive associate whose
  coordinates in `RingOfIntegers.basis K` are `≤ C · N(π)^{1/d}`.
* `Gap_KMM817` ([KMM+20, Prop 8.17], arXiv 2012.15669v2 p. 62, verbatim up to the name of the
  constant): `#(P_K ∩ O_K(ω, M)) ≤ C M^n / log M` for `M ≥ M₀`, with `O_K(ω, M)` the box
  `max |a_i| ≤ M` of Definition 2.2 (= `R2D.primeBox K M`).

`gap_boxTransfer_of : Gap_UnitAdjust → Gap_KMM817 → Gap_BoxTransfer` is the counting argument of
the paper: generators of the selected primes of norm `≤ (X/C)^d` are distinct prime elements in
the box of side `X`, so `#(P ∩ box_X) ≥ c (X/C)^d / log((X/C)^d) − A ≫ X^d / log X`, while
`#(primes ∩ box_X) ≪ X^d / log X`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R4D

open NumberField IsDedekindDomain Filter Asymptotics

/-- **Gap: the totally positive unit adjustment** (arXiv 2612.08971 p. 19, l.1356–1362: "The vector
`(log |σ(π)|)` … After subtracting `(log N v)/d` from every coordinate, the weighted sum of the
coordinates is zero. The logarithms of totally positive units form a full lattice there; moving
into a fixed bounded fundamental region bounds every conjugate by `O_K((N v)^{1/d})`, with the same
bound for its coordinates in the fixed integral basis"). Dirichlet's unit theorem
(`NumberField.Units.logEmbedding` in Mathlib), finite index of the totally positive units. -/
def Gap_UnitAdjust : Prop :=
  ∀ (K : Type) [Field K] [NumberField K], ∃ C : ℝ, 1 ≤ C ∧
    ∀ π : 𝓞 K, π ≠ 0 → R2D.IsTotPos K π → ∃ π' : 𝓞 K, Associated π π' ∧ R2D.IsTotPos K π' ∧
      ∀ i, |(((RingOfIntegers.basis K).repr π' i : ℤ) : ℝ)| ≤
        C * (Ideal.absNorm (Ideal.span {π}) : ℝ) ^ ((Module.finrank ℚ K : ℝ))⁻¹

/-- **Gap: [KMM+20, Prop 8.17]** (Kai–Mimura–Munemasa–Seki–Yoshino, arXiv 2012.15669v2, p. 62):
for an integral basis `ω` of `K` there are `C > 0` and `M₀` with
`#(P_K ∩ O_K(ω, M)) ≤ C · M^n / log M` for every `M ≥ M₀`, `n = [K : ℚ]`, and
`O_K(ω, M) = {α : max_i |a_i| ≤ M}` (Definition 2.2). -/
def Gap_KMM817 : Prop :=
  ∀ (K : Type) [Field K] [NumberField K], ∃ C : ℝ, 0 < C ∧ ∃ M₀ : ℕ, ∀ M : ℕ, M₀ ≤ M →
    ((R2D.primeBox K M).ncard : ℝ) ≤ C * (M : ℝ) ^ Module.finrank ℚ K / Real.log M

variable {K : Type} [Field K] [NumberField K]

/-- The adjusted generators of the selected primes of norm `≤ x` are distinct prime elements of
the box of side `X` whenever `C x^{1/d} ≤ X`. -/
theorem count_le_box {C : ℝ}
    (hU : ∀ π : 𝓞 K, π ≠ 0 → R2D.IsTotPos K π → ∃ π' : 𝓞 K, Associated π π' ∧
      R2D.IsTotPos K π' ∧ ∀ i, |(((RingOfIntegers.basis K).repr π' i : ℤ) : ℝ)| ≤
        C * (Ideal.absNorm (Ideal.span {π}) : ℝ) ^ ((Module.finrank ℚ K : ℝ))⁻¹)
    (G : Set (HeightOneSpectrum (𝓞 K)))
    (hgen : ∀ v ∈ G, ∃ π : 𝓞 K, R2D.IsTotPos K π ∧ v.asIdeal = Ideal.span {π})
    (X : ℕ) (x : ℝ) (hC : 0 ≤ C) (hx : C * x ^ ((Module.finrank ℚ K : ℝ))⁻¹ ≤ X) :
    TauCeti.primeCount K G x ≤
      (({π : 𝓞 K | Prime π ∧ R2D.IsTotPos K π ∧ ∃ v ∈ G, v.asIdeal = Ideal.span {π}} ∩
        R2D.primeBox K X).ncard : ℝ) := by
  classical
  have key : ∀ v ∈ G, ∃ π' : 𝓞 K, Prime π' ∧ R2D.IsTotPos K π' ∧
      v.asIdeal = Ideal.span {π'} ∧ ∀ i, |(((RingOfIntegers.basis K).repr π' i : ℤ) : ℝ)| ≤
        C * (Ideal.absNorm v.asIdeal : ℝ) ^ ((Module.finrank ℚ K : ℝ))⁻¹ := by
    intro v hv
    obtain ⟨π, htp, hvπ⟩ := hgen v hv
    have hπ0 : π ≠ 0 := by
      rintro rfl
      apply v.ne_bot
      rw [hvπ, Ideal.span_singleton_eq_bot]
    obtain ⟨π', hass, htp', hb⟩ := hU π hπ0 htp
    have hv' : v.asIdeal = Ideal.span {π'} := by
      rw [hvπ]; exact Ideal.span_singleton_eq_span_singleton.2 hass
    have hπ'0 : π' ≠ 0 := hass.ne_zero_iff.mp hπ0
    refine ⟨π', (Ideal.span_singleton_prime hπ'0).1 (hv' ▸ v.isPrime), htp', hv', ?_⟩
    intro i
    rw [hvπ]; exact hb i
  choose! g hg using key
  rw [TauCeti.primeCount_eq_card]
  rw [← Set.ncard_coe_finset]
  set T := {π : 𝓞 K | Prime π ∧ R2D.IsTotPos K π ∧ ∃ v ∈ G, v.asIdeal = Ideal.span {π}} ∩
      R2D.primeBox K X with hT
  set s : Set (HeightOneSpectrum (𝓞 K)) :=
    ↑((TauCeti.primesLE K x).filter (· ∈ G)) with hs
  have hfin : T.Finite := (primeBox_finite X).subset Set.inter_subset_right
  have hmem : ∀ v ∈ s, (Ideal.absNorm v.asIdeal : ℝ) ≤ x ∧ v ∈ G := by
    intro v hv
    rw [hs, Finset.coe_filter] at hv
    obtain ⟨hvx, hvG⟩ := hv
    exact ⟨by simpa using hvx, hvG⟩
  have hmaps : ∀ v ∈ s, g v ∈ T := by
    intro v hv
    obtain ⟨hvx, hvG⟩ := hmem v hv
    obtain ⟨hpr, htp, hspan, hb⟩ := hg v hvG
    refine ⟨⟨hpr, htp, v, hvG, hspan⟩, hpr, fun i => ?_⟩
    have hN : (Ideal.absNorm v.asIdeal : ℝ) ^ ((Module.finrank ℚ K : ℝ))⁻¹ ≤
        x ^ ((Module.finrank ℚ K : ℝ))⁻¹ :=
      Real.rpow_le_rpow (Nat.cast_nonneg _) hvx (inv_nonneg.mpr (Nat.cast_nonneg _))
    have : |(((RingOfIntegers.basis K).repr (g v) i : ℤ) : ℝ)| ≤ (X : ℝ) :=
      (hb i).trans ((mul_le_mul_of_nonneg_left hN hC).trans hx)
    exact_mod_cast this
  have hinj : Set.InjOn g s := by
    intro v hv v' hv' h
    have e1 := (hg v (hmem v hv).2).2.2.1
    have e2 := (hg v' (hmem v' hv').2).2.2.1
    rw [h] at e1
    exact HeightOneSpectrum.ext (e1.trans e2.symm)
  exact_mod_cast Set.ncard_le_ncard_of_injOn g hmaps hinj hfin

/-- **`Gap_BoxTransfer` from the unit adjustment and [KMM+20, Prop 8.17].** -/
theorem gap_boxTransfer_of (gU : Gap_UnitAdjust) (gK : Gap_KMM817) : Gap_BoxTransfer := by
  intro K _ _ G hgen hcnt
  obtain ⟨c, hc, A, hev⟩ := hcnt
  obtain ⟨C, hC1, hU⟩ := gU K
  obtain ⟨C', hC', M₀, hM⟩ := gK K
  set d := Module.finrank ℚ K with hddef
  have hd : 0 < d := Module.finrank_pos
  have hdR : (0 : ℝ) < d := by exact_mod_cast hd
  have hC0 : 0 < C := by linarith
  set A' : ℝ := max A 1 with hA'def
  have hA' : 0 < A' := lt_of_lt_of_le one_pos (le_max_right _ _)
  set κ : ℝ := c / (2 * C ^ d * d) with hκdef
  have hκ : 0 < κ := by positivity
  set ε : ℝ := κ / A' with hεdef
  have hε : 0 < ε := by positivity
  refine ⟨κ / C', by positivity, fun X₀ => ?_⟩
  have hx_tend : Tendsto (fun X : ℕ => ((X : ℝ) / C) ^ d) atTop atTop :=
    (tendsto_pow_atTop hd.ne').comp (tendsto_natCast_atTop_atTop.atTop_div_const hC0)
  have e1 := hx_tend.eventually hev
  have e2 : ∀ᶠ X : ℕ in atTop, M₀ ≤ X := eventually_ge_atTop M₀
  have e3 : ∀ᶠ X : ℕ in atTop, C + 1 ≤ (X : ℝ) :=
    tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop (C + 1))
  have e4 : ∀ᶠ X : ℕ in atTop, Real.log X ≤ ε * X := by
    have hb := Real.isLittleO_log_id_atTop.bound hε
    filter_upwards [tendsto_natCast_atTop_atTop.eventually hb,
      tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop (1 : ℝ))] with X hX hX1
    have hl : 0 ≤ Real.log (X : ℝ) := Real.log_nonneg hX1
    simpa [Real.norm_eq_abs, abs_of_nonneg hl, abs_of_nonneg (by linarith : (0 : ℝ) ≤ X)] using hX
  obtain ⟨N, hN⟩ := eventually_atTop.1 (e1.and (e2.and (e3.and e4)))
  refine ⟨max X₀ N, le_max_left _ _, ?_⟩
  obtain ⟨h1, h2, h3, h4⟩ := hN (max X₀ N) (le_max_right _ _)
  set X := max X₀ N with hXdef
  set Xr : ℝ := (X : ℝ) with hXr
  -- basic positivity
  have hX1 : 1 < Xr := by linarith
  have hL : 0 < Real.log Xr := Real.log_pos hX1
  set y : ℝ := Xr / C with hydef
  have hy1 : 1 < y := by
    rw [hydef, lt_div_iff₀ hC0]; linarith
  have hyX : y ≤ Xr := div_le_self (by linarith) hC1
  set x : ℝ := y ^ d with hxdef
  have hx1 : 1 < x := one_lt_pow₀ hy1 hd.ne'
  have hlogx : Real.log x = d * Real.log y := by rw [hxdef, Real.log_pow]
  have hlogy : 0 < Real.log y := Real.log_pos hy1
  have hlogx_pos : 0 < Real.log x := by rw [hlogx]; positivity
  have hlogx_le : Real.log x ≤ d * Real.log Xr := by
    rw [hlogx]
    exact mul_le_mul_of_nonneg_left (Real.log_le_log (by linarith) hyX) hdR.le
  -- the lower count
  have hxlog : x / (d * Real.log Xr) ≤ x / Real.log x :=
    div_le_div_of_nonneg_left (by linarith) hlogx_pos hlogx_le
  have hxeq : x = Xr ^ d / C ^ d := by rw [hxdef, hydef, div_pow]
  have hcount : 2 * κ * (Xr ^ d / Real.log Xr) - A ≤ TauCeti.primeCount K G x := by
    refine le_trans ?_ h1
    have : 2 * κ * (Xr ^ d / Real.log Xr) = c * (x / (d * Real.log Xr)) := by
      rw [hxeq, hκdef]
      have hCd : (0 : ℝ) < C ^ d := by positivity
      field_simp
    rw [this]
    have := mul_le_mul_of_nonneg_left hxlog hc.le
    linarith
  -- absorbing the constant
  have hXd : Xr ≤ Xr ^ d := le_self_pow₀ hX1.le hd.ne'
  have hA'le : A' ≤ κ * (Xr ^ d / Real.log Xr) := by
    rw [mul_div_assoc', le_div_iff₀ hL]
    calc A' * Real.log Xr ≤ A' * (ε * Xr) := mul_le_mul_of_nonneg_left h4 hA'.le
      _ = κ * Xr := by rw [hεdef]; field_simp
      _ ≤ κ * Xr ^ d := mul_le_mul_of_nonneg_left hXd hκ.le
  have hAA' : A ≤ A' := le_max_left _ _
  have hlow : κ * (Xr ^ d / Real.log Xr) ≤ TauCeti.primeCount K G x := by linarith
  -- the box count
  have hbox := hM X h2
  have hbox' : κ / C' * ((R2D.primeBox K X).ncard : ℝ) ≤ κ * (Xr ^ d / Real.log Xr) := by
    have := mul_le_mul_of_nonneg_left hbox (div_nonneg hκ.le hC'.le)
    calc κ / C' * ((R2D.primeBox K X).ncard : ℝ) ≤ κ / C' * (C' * Xr ^ d / Real.log Xr) := this
      _ = κ * (Xr ^ d / Real.log Xr) := by field_simp
  -- the injection
  have hroot : C * x ^ ((d : ℝ))⁻¹ ≤ (X : ℝ) := by
    rw [hxdef, Real.pow_rpow_inv_natCast (by linarith) hd.ne', hydef]
    rw [mul_div_cancel₀ _ hC0.ne']
  have hinj := count_le_box hU G hgen X x hC0.le hroot
  linarith

end R4D
end H10NumberFields

#print axioms H10NumberFields.R4D.gap_boxTransfer_of
