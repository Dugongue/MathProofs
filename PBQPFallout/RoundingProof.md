# Arithmetic for normalized Turaev–Viro decoding

These Lean theorems prove the rational error and separation inequalities used to decode a squared count. The topological and complexity arguments are written proofs.

```lean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace NormalizedTuraevViro

/-- Squaring two bounded real amplitudes increases their error by at most two. -/
theorem square_error_le {a b e : ℚ}
    (ha : |a| ≤ 1) (hb : |b| ≤ 1) (h : |a - b| ≤ e) :
    |a ^ 2 - b ^ 2| ≤ 2 * e := by
  rw [show a ^ 2 - b ^ 2 = (a - b) * (a + b) by ring, abs_mul]
  calc
    |a - b| * |a + b| ≤ |a - b| * 2 := by
      apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
      exact (abs_add_le a b).trans (by linarith)
    _ ≤ 2 * e := by linarith

/-- Distinct nonnegative integer counts have squared values at least one apart. -/
theorem one_le_square_gap {j k : ℕ} (h : j < k) :
    (j : ℚ) ^ 2 + 1 ≤ (k : ℚ) ^ 2 := by
  have hj : (0 : ℚ) ≤ j := by positivity
  have hstepN : j + 1 ≤ k := h
  have hstep : (j : ℚ) + 1 ≤ k := by exact_mod_cast hstepN
  have hprod := mul_nonneg (show 0 ≤ (k : ℚ) - (j + 1) by linarith)
    (show 0 ≤ (k : ℚ) + (j + 1) by linarith)
  nlinarith

/-- An approximation to a scaled squared count identifies at most one count. -/
theorem rounded_square_unique {j k : ℕ} {scale estimate : ℚ}
    (hs : 0 < scale)
    (hj : |estimate - scale * (j : ℚ) ^ 2| < scale / 2)
    (hk : |estimate - scale * (k : ℚ) ^ 2| < scale / 2) :
    j = k := by
  have impossible {a b : ℕ} (hab : a < b)
      (ha : |estimate - scale * (a : ℚ) ^ 2| < scale / 2)
      (hb : |estimate - scale * (b : ℚ) ^ 2| < scale / 2) : False := by
    have hgap := mul_le_mul_of_nonneg_left (one_le_square_gap hab) hs.le
    have ha' := (abs_lt.mp ha).2
    have hb' := (abs_lt.mp hb).1
    linarith [show scale * ((a : ℚ) ^ 2 + 1) =
      scale * (a : ℚ) ^ 2 + scale by ring]
  rcases lt_trichotomy j k with h | h | h
  · exact (impossible h hj hk).elim
  · exact h
  · exact (impossible h hk hj).elim

end NormalizedTuraevViro
```
