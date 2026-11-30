import Mathlib.Tactic

theorem determinant_pin (D : ℤ) (p n : ℚ) (hD : D ≠ 0)
    (h : |(D : ℚ)| * (1 + (p - n) ^ 2) = 1) : |D| = 1 ∧ p = n := by
  have hpos : 0 < |D| := abs_pos.mpr hD
  have hz : 1 ≤ |D| := by omega
  have hq : (1 : ℚ) ≤ |(D : ℚ)| := by exact_mod_cast hz
  have hprod := mul_nonneg (sub_nonneg.mpr hq) (sq_nonneg (p - n))
  have hs : (p - n) ^ 2 = 0 := by nlinarith [sq_nonneg (p - n)]
  have hd : |(D : ℚ)| = 1 := by simpa [hs] using h
  have heq : p - n = 0 := by simpa using hs
  exact ⟨by exact_mod_cast hd, sub_eq_zero.mp heq⟩
