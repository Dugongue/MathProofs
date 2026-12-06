import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic

open scoped BigOperators

namespace LogTransport

private theorem mass_error {I : Type*} [Fintype I] (s b : I → ℝ) (d : ℝ)
    (hs : ∑ i, s i = 1) (hb : ∑ i, b i = 1)
    (hb0 : ∀ i, 0 ≤ b i) (hd : 1 ≤ d) (h : ∀ i, s i ≤ d * b i) :
    ∑ i, |s i - b i| ≤ 2 * (d - 1) := by
  calc
    ∑ i, |s i - b i| ≤ ∑ i, (2 * (d-1) * b i - (s i - b i)) := by
      apply Finset.sum_le_sum
      intro i _
      have hgap : 0 ≤ (d-1) * b i := mul_nonneg (sub_nonneg.mpr hd) (hb0 i)
      apply abs_le.mpr
      constructor <;> nlinarith [h i]
    _ = _ := by simp [Finset.sum_sub_distrib, ← Finset.mul_sum, hs, hb]

theorem clipped_marginal_error {I : Type*} [Fintype I]
    (s b v f : I → ℝ) (B e : ℝ) (he : 0 ≤ e)
    (hs : ∑ i, s i = 1) (hb : ∑ i, b i = 1) (hb0 : ∀ i, 0 ≤ b i)
    (hscale : ∀ i, s i = b i * Real.exp (v i - f i))
    (hspan : ∀ i j, f i - f j ≤ 2 * B)
    (hres : ∀ i, |v i - max (-B) (min B (f i))| ≤ e) :
    ∑ i, |s i - b i| ≤ 2 * (Real.exp e - 1) := by
  classical
  have hd : 1 ≤ Real.exp e := by simpa using Real.exp_le_exp.mpr he
  by_cases upper : ∀ i, -B ≤ f i
  · apply mass_error s b _ hs hb hb0 hd
    intro i
    have hclip : max (-B) (min B (f i)) ≤ f i :=
      max_le (upper i) (min_le_right _ _)
    have hlog : v i - f i ≤ e := by linarith [(abs_le.mp (hres i)).2]
    rw [hscale i, mul_comm (Real.exp e)]
    exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr hlog) (hb0 i)
  · push Not at upper
    obtain ⟨j, hj⟩ := upper
    have hsmall (i) : f i ≤ B := by linarith [hspan i j]
    have hs0 (i) : 0 ≤ s i := by rw [hscale i]; exact mul_nonneg (hb0 i) (Real.exp_nonneg _)
    have hmajor (i) : b i ≤ Real.exp e * s i := by
      have hclip : f i ≤ max (-B) (min B (f i)) := by
        rw [min_eq_right (hsmall i)]
        exact le_max_right _ _
      have hlog : f i - v i ≤ e := by linarith [(abs_le.mp (hres i)).1]
      have hback : s i * Real.exp (f i - v i) = b i := by
        rw [hscale i, mul_assoc, ← Real.exp_add]
        simp
      calc
        b i = s i * Real.exp (f i-v i) := hback.symm
        _ ≤ s i * Real.exp e := mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr hlog) (hs0 i)
        _ = _ := mul_comm _ _
    simpa only [abs_sub_comm (b _) (s _)] using mass_error b s _ hb hs hs0 hd hmajor

end LogTransport