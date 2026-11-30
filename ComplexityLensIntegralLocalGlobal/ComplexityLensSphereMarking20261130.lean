import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace ComplexityLens

/-- Integral degree one forces the homogenizing coordinate to be one
and the parameter coordinate to equal the index of the marking. -/
theorem integral_marking_rigid
    (n a t u w : ℤ)
    (hu : a * u = t ^ 2) (hw : a * w = u ^ 2)
    (hm : (1 + n ^ 2) * a - 2 * n * t + u = 1) :
    a = 1 ∧ t = n := by
  have hsum : a * (a - 1) + (t - n * a) ^ 2 = 0 := by
    calc
      _ = a * ((1 + n ^ 2) * a - 2 * n * t + u - 1) + (t ^ 2 - a * u) := by ring
      _ = 0 := by rw [hm, hu]; ring
  have hnon : 0 ≤ a * (a - 1) := by
    rcases (show a ≤ 0 ∨ 1 ≤ a by omega) with ha | ha
    · exact mul_nonneg_of_nonpos_of_nonpos ha (by omega)
    · exact mul_nonneg (by omega) (by omega)
  have hsq : (t - n * a) ^ 2 = 0 :=
    le_antisymm (by linarith) (sq_nonneg _)
  have ht : t - n * a = 0 := sq_eq_zero_iff.mp hsq
  have hprod : a * (a - 1) = 0 := by simpa [hsq] using hsum
  rcases mul_eq_zero.mp hprod with ha | ha
  · have hu0 : u = 0 := sq_eq_zero_iff.mp (by simpa [ha] using hw.symm)
    simp [ha, hu0, show t = 0 by simpa [ha] using ht] at hm
  · have ha1 : a = 1 := by omega
    exact ⟨ha1, by simpa [ha1, sub_eq_zero] using ht⟩

end ComplexityLens

#print axioms ComplexityLens.integral_marking_rigid
