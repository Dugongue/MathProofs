import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

namespace FourDimensionalConnectorArithmetic

def det (a b c d : ℤ) : ℤ := a * d - b * c

theorem axes {h v lam : ℤ} (scale : lam ≠ 0)
    (horizontal : det h v lam 0 = 0) : v = 0 := by
  have hprod : v * lam = 0 := by
    simp only [det, mul_zero, zero_sub, neg_eq_zero] at horizontal
    exact horizontal
  exact (mul_eq_zero.mp hprod).resolve_right scale

theorem diagonal {x y lam : ℤ} (scale : lam ≠ 0)
    (equal : det x y lam lam = 0) : x = y := by
  have hprod : (x - y) * lam = 0 := by
    unfold det at equal
    rw [sub_mul, equal]
  exact sub_eq_zero.mp ((mul_eq_zero.mp hprod).resolve_right scale)

theorem product {x y z lam : ℤ} (scale : lam ≠ 0)
    (gate : det x lam z y = 0) :
    ((x : ℚ) / (lam : ℚ)) * ((y : ℚ) / (lam : ℚ)) = (z : ℚ) / (lam : ℚ) := by
  have hscale : (lam : ℚ) ≠ 0 := by exact_mod_cast scale
  have hgate : (x : ℚ) * (y : ℚ) = (lam : ℚ) * (z : ℚ) := by
    unfold det at gate
    exact_mod_cast sub_eq_zero.mp gate
  field_simp
  linear_combination hgate

theorem denominator_ne_zero {d a b c e : ℚ}
    (h : d ^ 2 = 1 + a ^ 2 + b ^ 2 + c ^ 2 + e ^ 2) : d ≠ 0 := by
  intro hz
  rw [hz] at h
  nlinarith [sq_nonneg a, sq_nonneg b, sq_nonneg c, sq_nonneg e]

end FourDimensionalConnectorArithmetic
