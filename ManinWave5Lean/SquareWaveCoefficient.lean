import SquareWaveSmoothing
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Real.Pi.Bounds

namespace Manin.SquareWave

open Manin.ParabolicFourier Manin.FourierInfrastructure
open MeasureTheory Set

theorem measurable_squareWave : Measurable squareWave := by
  classical
  have hm : Measurable (fun z : Torus => (AddCircle.equivIco (1 : ℝ) 0 z).val) :=
    measurable_subtype_coe.comp (AddCircle.measurableEquivIco (1 : ℝ) 0).measurable
  have hs : squareWave = (fun z : Torus =>
      if z ∈ (fun z : Torus => (AddCircle.equivIco (1 : ℝ) 0 z).val) ⁻¹'
        Ici (1/2 : ℝ) then (-1 : ℂ) else 1) := by
    funext z
    simp [squareWave, codingBit, sign]
  rw [hs]
  exact Measurable.ite (measurableSet_Ici.preimage hm) measurable_const measurable_const

theorem integrable_squareWave :
    Integrable squareWave (AddCircle.haarAddCircle : Measure Torus) := by
  refine (integrable_const (1 : ℝ)).mono' measurable_squareWave.aestronglyMeasurable ?_
  exact Filter.Eventually.of_forall (fun z => (norm_squareWave z).le)

private noncomputable def freq : ℂ := -2 * (Real.pi : ℂ) * Complex.I
private noncomputable def expLine (x : ℝ) : ℂ := Complex.exp (freq * (x : ℂ))

private theorem freq_ne_zero : freq ≠ 0 := by
  unfold freq
  exact mul_ne_zero (mul_ne_zero (by norm_num) (Complex.ofReal_ne_zero.mpr Real.pi_ne_zero))
    Complex.I_ne_zero

private theorem charExp_neg_real (x : ℝ) : charExp (-(x : Torus)) = expLine x := by
  rw [← AddCircle.coe_neg, charExp_def]
  unfold expLine freq
  push_cast
  congr 1
  ring

theorem squareWave_coeff_one :
    (∫ z, charExp (-z) * squareWave z ∂(AddCircle.haarAddCircle : Measure Torus))
      = (2 : ℂ) / ((Real.pi : ℂ) * Complex.I) := by
  let F (x : ℝ) := charExp (-(x : Torus)) * squareWave (x : Torus)
  rw [haar_eq_volume, ← UnitAddCircle.intervalIntegral_preimage 0]
  simp only [zero_add]
  change (∫ x in (0 : ℝ)..1, F x) = _
  have hmf : Measurable F :=
    ((continuous_charExp.comp ((AddCircle.continuous_mk' (1 : ℝ)).neg)).measurable.mul
      (measurable_squareWave.comp (AddCircle.continuous_mk' (1 : ℝ)).measurable))
  have hint (a b : ℝ) : IntervalIntegrable F volume a b :=
    intervalIntegrable_const.mono_fun' (g := fun _ : ℝ => (1 : ℝ)) hmf.aestronglyMeasurable
      (Filter.Eventually.of_forall (fun x => by simp only [F, norm_mul, norm_charExp, norm_squareWave, one_mul, le_refl]))
  have h1 : (∫ x in (0 : ℝ)..1/2, F x) = ∫ x in (0 : ℝ)..1/2, expLine x := by
    apply intervalIntegral.integral_congr_Ioo_of_le (by norm_num)
    intro x hx
    have hx' : x ∈ Ico (0 : ℝ) 1 := ⟨hx.1.le, by linarith [hx.2]⟩
    dsimp only [F]
    rw [charExp_neg_real, squareWave_coe x hx', if_neg (not_le.mpr hx.2), mul_one]
  have h2 : (∫ x in (1/2 : ℝ)..1, F x) = ∫ x in (1/2 : ℝ)..1, -expLine x := by
    apply intervalIntegral.integral_congr_Ioo_of_le (by norm_num)
    intro x hx
    have hx' : x ∈ Ico (0 : ℝ) 1 := ⟨by linarith [hx.1], hx.2⟩
    dsimp only [F]
    rw [charExp_neg_real, squareWave_coe x hx', if_pos hx.1.le, mul_neg_one]
  rw [← intervalIntegral.integral_add_adjacent_intervals (hint 0 (1/2)) (hint (1/2) 1), h1, h2,
    intervalIntegral.integral_neg]
  simp only [expLine, integral_exp_mul_complex freq_ne_zero, Complex.ofReal_zero, Complex.ofReal_one,
    mul_zero, Complex.exp_zero, mul_one]
  have hp : Complex.exp (freq * ((1/2 : ℝ) : ℂ)) = -1 := by
    unfold freq
    push_cast
    rw [show (-2 : ℂ) * Real.pi * Complex.I * (1/2) = -(Real.pi * Complex.I) by ring,
      Complex.exp_neg, Complex.exp_pi_mul_I]
    norm_num
  have hp2 : Complex.exp freq = 1 := by
    unfold freq
    rw [show (-2 : ℂ) * Real.pi * Complex.I = -(2 * Real.pi * Complex.I) by ring,
      Complex.exp_neg, Complex.exp_two_pi_mul_I, inv_one]
  rw [hp, hp2]
  unfold freq
  ring

theorem norm_squareWave_coeff_one :
    ‖(∫ z, charExp (-z) * squareWave z ∂(AddCircle.haarAddCircle : Measure Torus))‖ = 2 / Real.pi := by
  rw [squareWave_coeff_one, norm_div, norm_mul, Complex.norm_I, mul_one,
    Complex.norm_ofNat, Complex.norm_real, Real.norm_of_nonneg Real.pi_pos.le]

theorem squareWave_coeff_bounds :
    let a := ∫ z, charExp (-z) * squareWave z ∂(AddCircle.haarAddCircle : Measure Torus)
    (63 : ℝ)/100 ≤ ‖a‖ ∧ ‖a‖ ≤ 9/10 := by
  dsimp only
  rw [norm_squareWave_coeff_one]
  constructor
  · apply (le_div_iff₀ Real.pi_pos).mpr
    linarith [Real.pi_lt_d2]
  · apply (div_le_iff₀ Real.pi_pos).mpr
    linarith [Real.pi_gt_three]

end Manin.SquareWave
