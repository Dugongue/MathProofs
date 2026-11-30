import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace ManinRips

theorem square_error_bound {n eps err : ℝ}
    (hn : 0 ≤ n) (heps : eps = 1 / (4 * n + 1))
    (herr : 0 ≤ err) (hcap : err ≤ 4 * n) :
    0 ≤ eps ^ 2 * err ∧ eps ^ 2 * err < eps := by
  have hden : 0 < 4 * n + 1 := by linarith
  have hpos : 0 < eps := by
    rw [heps]
    exact one_div_pos.mpr hden
  have hunit : eps * (4 * n + 1) = 1 := by
    rw [heps, div_mul_cancel₀ _ (ne_of_gt hden)]
  have hscaled : eps * err < 1 := by
    calc
      eps * err ≤ eps * (4 * n) := mul_le_mul_of_nonneg_left hcap hpos.le
      _ < eps * (4 * n + 1) := mul_lt_mul_of_pos_left (by linarith) hpos
      _ = 1 := hunit
  constructor
  · exact mul_nonneg (sq_nonneg _) herr
  · calc
      eps ^ 2 * err = eps * (eps * err) := by ring
      _ < eps * 1 := mul_lt_mul_of_pos_left hscaled hpos
      _ = eps := mul_one _

theorem signed_distance_separation {eps a err radius : ℝ}
    (hpos : 0 < eps) (herr : 0 ≤ err) (hsmall : err < eps)
    (hvalues : a = -1 ∨ a = 0 ∨ a = 1)
    (hlower : 2 - 3 * eps < radius) (hupper : radius < 2) :
    (2 - 4 * eps * a + err < radius ↔ a = 1) ∧
    (2 - 4 * eps * a + err ≤ radius ↔ a = 1) := by
  rcases hvalues with ha | ha | ha <;> subst a <;> constructor <;>
    constructor <;> intro h <;> first | rfl | linarith

end ManinRips
