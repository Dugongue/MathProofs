import Mathproof.Manin72Full.Kai.ExplicitFormula
import Mathproof.Manin72Full.Kai.ExplicitFormulaInstWeight
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-!
# The pole term for the smooth windows

* `norm_mellin_window_sub_le_aux`, `norm_mellin_window_sub_le`, `norm_mellin_window_one_sub_le` :
  the Mellin transform of `window a b δ` at `p` is `∫_a^b y^(p-1) dy + O(δ)`; at `p = 1` it is
  `(b - a) + O(2δ)`.
* `integral_cpow_sub_one` : `∫_a^b y^(p-1) dy = (b^p - a^p)/p` for `p ≠ 0`, `0 < a ≤ b`.
* `poleTerm_eq_of_pole_one` : if the only pole is at `1`, the pole term is
  `ord_1 · x · mellin w 1`.
-/

open Complex MeasureTheory Set Filter Topology
open TauCeti.LFunctions

namespace ManinKP.Kai

theorem mellin_eq_intervalIntegral_Ioc {f : ℝ → ℂ} {a b : ℝ} (ha : 0 < a) (hab : a ≤ b)
    (hz : ∀ y, y ∉ Ioc a b → f y = 0) (s : ℂ) :
    mellin f s = ∫ y in a..b, (y : ℂ) ^ (s - 1) * f y := by
  unfold mellin
  rw [intervalIntegral.integral_of_le hab]
  simp only [smul_eq_mul]
  refine setIntegral_eq_of_subset_of_forall_sdiff_eq_zero measurableSet_Ioi
    (fun y hy ↦ lt_trans ha hy.1) fun y hy ↦ ?_
  rw [hz y hy.2, mul_zero]

theorem winD_zero_eq_zero_of_le {a b δ y : ℝ} (hδ : 0 < δ) (hab : a + 2 * δ ≤ b) (hy : y ≤ a) :
    winD 0 a b δ y = 0 := by
  have h1 : (y - a) / δ ≤ 0 := div_nonpos_of_nonpos_of_nonneg (by linarith) hδ.le
  have h2 : (y - b) / δ + 1 ≤ 0 := by
    have : (y - b) / δ ≤ -1 := by rw [div_le_iff₀ hδ]; linarith
    linarith
  rw [winD_zero, Real.smoothTransition.zero_of_nonpos h1,
    Real.smoothTransition.zero_of_nonpos h2, sub_zero]

theorem window_eq_zero {a b δ y : ℝ} (hδ : 0 < δ) (hab : a + 2 * δ ≤ b) (hy : y ∉ Ioc a b) :
    window a b δ y = 0 := by
  rw [window_apply]
  rw [mem_Ioc, not_and_or, not_lt, not_le] at hy
  rcases hy with hy | hy
  · rw [winD_zero_eq_zero_of_le hδ hab hy, Complex.ofReal_zero]
  · rw [winD_eq_zero 0 hδ hab (Or.inr hy), Complex.ofReal_zero]

theorem continuous_window (a b δ : ℝ) : Continuous (window a b δ) :=
  continuous_iff_continuousAt.2 fun y ↦
    ((winD_hasDerivAt 0 a b δ y).ofReal_comp).continuousAt

theorem norm_window_sub_one_le {a b δ : ℝ} (hδ : 0 < δ) (hab : a + 2 * δ ≤ b) (y : ℝ) :
    ‖window a b δ y - 1‖ ≤ 1 := by
  obtain ⟨h0, h1⟩ := winD_zero_mem hδ hab y
  rw [window_apply, ← Complex.ofReal_one, ← Complex.ofReal_sub, Complex.norm_real,
    Real.norm_eq_abs, abs_le]
  exact ⟨by linarith, by linarith⟩

theorem norm_window_le_one {a b δ : ℝ} (hδ : 0 < δ) (hab : a + 2 * δ ≤ b) (y : ℝ) :
    ‖window a b δ y‖ ≤ 1 := by
  obtain ⟨h0, h1⟩ := winD_zero_mem hδ hab y
  rw [window_apply, Complex.norm_real, Real.norm_eq_abs, abs_le]
  exact ⟨by linarith, h1⟩

theorem edge_integral_bound {F : ℝ → ℂ} {a b δ c : ℝ} (hδ : 0 < δ) (hab : a + 2 * δ ≤ b)
    (hFc : ContinuousOn F (Icc a b)) (hmid : ∀ y ∈ Icc (a + δ) (b - δ), F y = 0)
    (hb : ∀ y ∈ Icc a b, ‖F y‖ ≤ c) : ‖∫ y in a..b, F y‖ ≤ 2 * c * δ := by
  have hI : ∀ u v, a ≤ u → u ≤ v → v ≤ b → IntervalIntegrable F volume u v :=
    fun u v hu huv hv ↦ (hFc.mono (by
      rw [uIcc_of_le huv]; exact Icc_subset_Icc hu hv)).intervalIntegrable
  have h1 := hI a (a + δ) le_rfl (by linarith) (by linarith)
  have h2 := hI (a + δ) (b - δ) (by linarith) (by linarith) (by linarith)
  have h3 := hI (b - δ) b (by linarith) (by linarith) le_rfl
  have h12 := hI a (b - δ) le_rfl (by linarith) (by linarith)
  have split : ∫ y in a..b, F y =
      (∫ y in a..(a + δ), F y) + (∫ y in (a + δ)..(b - δ), F y) + ∫ y in (b - δ)..b, F y := by
    rw [intervalIntegral.integral_add_adjacent_intervals h1 h2,
      intervalIntegral.integral_add_adjacent_intervals h12 h3]
  have hm : EqOn F (fun _ ↦ (0 : ℂ)) (uIcc (a + δ) (b - δ)) := fun y hy ↦ by
    rw [uIcc_of_le (by linarith)] at hy
    exact hmid y hy
  have mid : ∫ y in (a + δ)..(b - δ), F y = 0 := by
    rw [intervalIntegral.integral_congr hm, intervalIntegral.integral_zero]
  have e1 : ‖∫ y in a..(a + δ), F y‖ ≤ c * δ := by
    have h := intervalIntegral.norm_integral_le_of_norm_le_const (a := a) (b := a + δ) (C := c)
      (f := F) (fun y hy ↦ by
        rw [uIoc_of_le (by linarith)] at hy
        exact hb y ⟨hy.1.le, by linarith [hy.2]⟩)
    rwa [add_sub_cancel_left, abs_of_pos hδ] at h
  have e3 : ‖∫ y in (b - δ)..b, F y‖ ≤ c * δ := by
    have h := intervalIntegral.norm_integral_le_of_norm_le_const (a := b - δ) (b := b) (C := c)
      (f := F) (fun y hy ↦ by
        rw [uIoc_of_le (by linarith)] at hy
        exact hb y ⟨by linarith [hy.1], hy.2⟩)
    rwa [sub_sub_cancel, abs_of_pos hδ] at h
  rw [split, mid, add_zero]
  calc ‖(∫ y in a..(a + δ), F y) + ∫ y in (b - δ)..b, F y‖
      ≤ ‖∫ y in a..(a + δ), F y‖ + ‖∫ y in (b - δ)..b, F y‖ := norm_add_le _ _
    _ ≤ c * δ + c * δ := add_le_add e1 e3
    _ = 2 * c * δ := by ring

/-- The Mellin transform of a window is the Mellin transform of the sharp cutoff up to `O(δ)`. -/
theorem norm_mellin_window_sub_le_aux {a b δ c : ℝ} (ha : 0 < a) (hδ : 0 < δ)
    (hab : a + 2 * δ ≤ b) (p : ℂ) (hc : ∀ y ∈ Icc a b, ‖(y : ℂ) ^ (p - 1)‖ ≤ c) :
    ‖mellin (window a b δ) p - ∫ y in a..b, (y : ℂ) ^ (p - 1)‖ ≤ 2 * c * δ := by
  have hab' : a ≤ b := by linarith
  have hc0 : 0 ≤ c := (norm_nonneg _).trans (hc a ⟨le_rfl, hab'⟩)
  rw [mellin_eq_intervalIntegral_Ioc ha hab' (fun y hy ↦ window_eq_zero hδ hab hy)]
  have hcp : ContinuousOn (fun y : ℝ ↦ (y : ℂ) ^ (p - 1)) (Icc a b) := fun y hy ↦
    (Complex.continuousAt_ofReal_cpow_const y _
      (Or.inr (lt_of_lt_of_le ha hy.1).ne')).continuousWithinAt
  have hcw := continuous_window a b δ
  have hcpu : ContinuousOn (fun y : ℝ ↦ (y : ℂ) ^ (p - 1)) (uIcc a b) := by
    rw [uIcc_of_le hab']; exact hcp
  have hi1 : IntervalIntegrable (fun y : ℝ ↦ (y : ℂ) ^ (p - 1) * window a b δ y) volume a b :=
    (hcpu.mul hcw.continuousOn).intervalIntegrable
  have hi2 : IntervalIntegrable (fun y : ℝ ↦ (y : ℂ) ^ (p - 1)) volume a b :=
    hcpu.intervalIntegrable
  have e : (∫ y in a..b, (y : ℂ) ^ (p - 1) * window a b δ y) - ∫ y in a..b, (y : ℂ) ^ (p - 1) =
      ∫ y in a..b, (y : ℂ) ^ (p - 1) * (window a b δ y - 1) := by
    rw [← intervalIntegral.integral_sub hi1 hi2]
    exact intervalIntegral.integral_congr fun y _ ↦ by beta_reduce; ring
  rw [e]
  refine edge_integral_bound hδ hab (hcp.mul (hcw.continuousOn.sub continuousOn_const))
    (fun y hy ↦ ?_) (fun y hy ↦ ?_)
  · rw [window_apply, winD_zero_eq_one hδ hy.1 hy.2, Complex.ofReal_one, sub_self, mul_zero]
  · rw [norm_mul]
    calc ‖(y : ℂ) ^ (p - 1)‖ * ‖window a b δ y - 1‖ ≤ c * 1 :=
          mul_le_mul (hc y hy) (norm_window_sub_one_le hδ hab y) (norm_nonneg _) hc0
      _ = c := mul_one c

theorem norm_cpow_sub_one_le_two {y : ℝ} {p : ℂ} (hy : 1 / 2 ≤ y) (hp0 : 0 ≤ p.re)
    (hp1 : p.re ≤ 1) : ‖(y : ℂ) ^ (p - 1)‖ ≤ 2 := by
  have hy0 : 0 < y := by linarith
  rw [Complex.norm_cpow_eq_rpow_re_of_pos hy0]
  have he : (p - 1).re = p.re - 1 := by simp
  rw [he]
  rcases le_total 1 y with h | h
  · exact (Real.rpow_le_one_of_one_le_of_nonpos h (by linarith)).trans (by norm_num)
  · have h2 : y⁻¹ ≤ 2 := by
      refine inv_le_of_inv_le₀ (by norm_num : (0 : ℝ) < 2) ?_
      have e2 : (2 : ℝ)⁻¹ = 1 / 2 := by norm_num
      rw [e2]; exact hy
    calc y ^ (p.re - 1) ≤ y ^ (-1 : ℝ) :=
          Real.rpow_le_rpow_of_exponent_ge hy0 h (by linarith)
      _ = y⁻¹ := Real.rpow_neg_one y
      _ ≤ 2 := h2

/-- For `0 ≤ Re p ≤ 1` and `1/2 ≤ a`: `mellin (window a b δ) p = ∫_a^b y^(p-1) dy + O(4δ)`. -/
theorem norm_mellin_window_sub_le {a b δ : ℝ} (ha : 1 / 2 ≤ a) (hδ : 0 < δ)
    (hab : a + 2 * δ ≤ b) {p : ℂ} (hp0 : 0 ≤ p.re) (hp1 : p.re ≤ 1) :
    ‖mellin (window a b δ) p - ∫ y in a..b, (y : ℂ) ^ (p - 1)‖ ≤ 4 * δ := by
  have h := norm_mellin_window_sub_le_aux (c := 2) (by linarith : 0 < a) hδ hab p
    (fun y hy ↦ norm_cpow_sub_one_le_two (ha.trans hy.1) hp0 hp1)
  linarith

/-- At the pole `p = 1`: `mellin (window a b δ) 1 = (b - a) + O(2δ)`. -/
theorem norm_mellin_window_one_sub_le {a b δ : ℝ} (ha : 0 < a) (hδ : 0 < δ)
    (hab : a + 2 * δ ≤ b) :
    ‖mellin (window a b δ) 1 - ((b - a : ℝ) : ℂ)‖ ≤ 2 * δ := by
  have h := norm_mellin_window_sub_le_aux (c := 1) ha hδ hab 1
    (fun y _ ↦ by rw [sub_self, Complex.cpow_zero, norm_one])
  have e : ∫ y in a..b, (y : ℂ) ^ ((1 : ℂ) - 1) = ((b - a : ℝ) : ℂ) := by
    simp only [sub_self, Complex.cpow_zero]
    rw [intervalIntegral.integral_const]
    simp
  rw [e] at h
  linarith

theorem integral_cpow_sub_one {a b : ℝ} (ha : 0 < a) (hab : a ≤ b) {p : ℂ} (hp : p ≠ 0) :
    ∫ y in a..b, (y : ℂ) ^ (p - 1) = ((b : ℂ) ^ p - (a : ℂ) ^ p) / p := by
  have h0 : (0 : ℝ) ∉ uIcc a b := by
    rw [uIcc_of_le hab]; exact fun h ↦ absurd h.1 (not_le.2 ha)
  have h := integral_cpow (a := a) (b := b) (r := p - 1)
    (Or.inr ⟨fun h ↦ hp (by linear_combination h), h0⟩)
  rwa [sub_add_cancel] at h

/-- If the only pole is at `s = 1`, the pole term is `ord_1 · x · mellin w 1`. -/
theorem poleTerm_eq_of_pole_one {d : AnalyticLFunctionData}
    (hpole : ∀ p : ℂ, d.polarOrder p ≠ 0 → p = 1) (w : ℝ → ℂ) (x : ℝ) :
    poleTerm d w x = (d.polarOrder 1 : ℂ) * x * mellin w 1 := by
  unfold poleTerm
  rw [Finset.sum_eq_single (1 : ℂ)
    (fun p hp hne ↦ absurd (hpole p (Finsupp.mem_support_iff.1 hp)) hne)
    (fun h1 ↦ by
      have h0 : d.polarOrder 1 = 0 := by simpa using h1
      rw [h0]; simp)]
  rw [Complex.cpow_one]

end ManinKP.Kai
