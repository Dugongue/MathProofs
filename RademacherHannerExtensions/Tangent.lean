import Mathlib.Analysis.Convex.Deriv
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.Tactic.Linarith

open Set MeasureTheory

namespace RademacherLocal

theorem integral_ge_of_convex_rays {Ω E : Type*}
    [MeasurableSpace Ω] [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (μ : Measure Ω) [IsProbabilityMeasure μ] {F : E → ℝ} {φ : E →L[ℝ] ℝ}
    {X : Ω → E} (hX : Integrable X μ) (hFX : Integrable (fun w => F (X w)) μ)
    (hF : HasFDerivAt F φ (∫ w, X w ∂μ))
    (hline : ∀ᵐ w ∂μ, ConvexOn ℝ (Icc (0 : ℝ) 1)
      (fun t => F ((∫ v, X v ∂μ) + t • (X w - ∫ v, X v ∂μ)))) :
    F (∫ w, X w ∂μ) ≤ ∫ w, F (X w) ∂μ := by
  let c := ∫ w, X w ∂μ
  change HasFDerivAt F φ c at hF
  change ∀ᵐ w ∂μ, ConvexOn ℝ (Icc (0 : ℝ) 1)
    (fun t => F (c + t • (X w - c))) at hline
  change F c ≤ ∫ w, F (X w) ∂μ
  have hshift : Integrable (fun w => X w - c) μ := hX.sub (integrable_const c)
  have hlin : Integrable (fun w => φ (X w - c)) μ := φ.integrable_comp hshift
  have hzero : (∫ w, φ (X w - c) ∂μ) = 0 := by
    rw [φ.integral_comp_comm hshift, integral_sub hX (integrable_const c)]
    simp [c]
  have htangent : (fun w => F c + φ (X w - c)) ≤ᵐ[μ] (fun w => F (X w)) := by
    filter_upwards [hline] with w hw
    have hpath : HasDerivAt (fun t : ℝ => c + t • (X w - c)) (X w - c) 0 :=
      by simpa using (((hasDerivAt_id (0 : ℝ)).smul_const (X w - c)).const_add c)
    have hbase : HasFDerivAt F φ (c + (0 : ℝ) • (X w - c)) := by simpa using hF
    have hsecant := hw.le_slope_of_hasDerivAt
      ⟨le_rfl, zero_le_one⟩ ⟨zero_le_one, le_rfl⟩ zero_lt_one
      (hbase.comp_hasDerivAt (0 : ℝ) hpath)
    have hend : c + (1 : ℝ) • (X w - c) = X w := by
      simp [add_comm c]
    simpa only [slope_def_field, sub_zero, div_one, zero_smul, add_zero, hend, le_sub_iff_add_le,
      add_comm (φ (X w - c))] using hsecant
  calc
    F c = ∫ w, F c + φ (X w - c) ∂μ := by
      rw [integral_add (integrable_const (F c)) hlin, integral_const, hzero]
      simp
    _ ≤ ∫ w, F (X w) ∂μ :=
      integral_mono_ae ((integrable_const (F c)).add hlin) hFX htangent

theorem integral_le_of_concave_rays {Ω E : Type*}
    [MeasurableSpace Ω] [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (μ : Measure Ω) [IsProbabilityMeasure μ] {F : E → ℝ} {φ : E →L[ℝ] ℝ}
    {X : Ω → E} (hX : Integrable X μ) (hFX : Integrable (fun w => F (X w)) μ)
    (hF : HasFDerivAt F φ (∫ w, X w ∂μ))
    (hline : ∀ᵐ w ∂μ, ConcaveOn ℝ (Icc (0 : ℝ) 1)
      (fun t => F ((∫ v, X v ∂μ) + t • (X w - ∫ v, X v ∂μ)))) :
    (∫ w, F (X w) ∂μ) ≤ F (∫ w, X w ∂μ) := by
  have hneg := integral_ge_of_convex_rays (F := fun e => -F e) (φ := -φ) μ
    hX hFX.neg hF.neg (hline.mono fun _ h => h.neg)
  simpa only [integral_neg, neg_le_neg_iff] using hneg

end RademacherLocal

#print axioms RademacherLocal.integral_ge_of_convex_rays
#print axioms RademacherLocal.integral_le_of_concave_rays
