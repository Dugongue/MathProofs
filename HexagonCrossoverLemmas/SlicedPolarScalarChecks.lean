import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

namespace SlicedPolarScalarChecks

theorem absorb_height_sum (a b v δ : ℝ)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (ha' : a ≤ 1) (hb' : b ≤ 1) (hδ : 0 ≤ δ)
    (h : a * b ≤ v + δ * (a + b)^2 / 4) :
    a * b ≤ v + δ * (1 + a * b)^2 / 4 := by
  have hsum : a + b ≤ 1 + a * b := by
    nlinarith [mul_nonneg (sub_nonneg.mpr ha') (sub_nonneg.mpr hb')]
  have hsum0 : 0 ≤ a + b := by linarith
  have hsq : (a + b)^2 ≤ (1 + a * b)^2 := by
    exact pow_le_pow_left₀ hsum0 hsum 2
  nlinarith [mul_nonneg hδ (sub_nonneg.mpr hsq)]

theorem benchmark_squared (q : ℝ) (hq0 : 0 ≤ q) (hq1 : q ≤ 1)
    (h : q - (1 + q)^2 / 12 ≤ (1 : ℝ) / 4) :
    192 * (((3 : ℝ) / 4) * (1 + q) / (1 - q))^3 < ((3417 : ℝ) / 100)^2 := by
  let c : ℝ := 41743 / 100000
  have hc : (1 : ℝ) / 4 < c - (1 + c)^2 / 12 := by norm_num [c]
  have hqc : q < c := by
    by_contra! hle
    have hfactor : 0 ≤ 1 - (2 + c + q) / 12 := by
      dsimp [c]
      linarith
    nlinarith [mul_nonneg (sub_nonneg.mpr hle) hfactor]
  have hcden : 0 < 1 - c := by norm_num [c]
  have hqden : 0 < 1 - q := by linarith
  have hratio : ((3 : ℝ) / 4) * (1 + q) / (1 - q) <
      ((3 : ℝ) / 4) * (1 + c) / (1 - c) := by
    apply (div_lt_div_iff₀ hqden hcden).2
    nlinarith
  have hratio0 : 0 ≤ ((3 : ℝ) / 4) * (1 + q) / (1 - q) := by
    exact div_nonneg (mul_nonneg (by norm_num) (by linarith)) hqden.le
  have hcube := pow_lt_pow_left₀ hratio hratio0 (by decide : (3 : ℕ) ≠ 0)
  have hcubebound : 192 * (((3 : ℝ) / 4) * (1 + c) / (1 - c))^3 <
      ((3417 : ℝ) / 100)^2 := by norm_num [c]
  linarith

#print axioms absorb_height_sum
#print axioms benchmark_squared

end SlicedPolarScalarChecks
