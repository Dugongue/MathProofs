import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace ComplexityLensTierCollapse

/-! The horizontal coordinates of the three commutator equations force
    a determinant that cannot equal one over the integers. -/

theorem heisenbergExampleNoIntegralWitness
    (x y u v : ℤ) (hu : u = -3 * y) (hv : v = 2 * x + y) :
    x * v - y * u ≠ 1 := by
  subst u
  subst v
  intro h
  have hidentity : (x + y) ^ 2 + 3 * (x * x) + 5 * (y * y) = 2 := by
    calc
      _ = 2 * (x * (2 * x + y) - y * (-3 * y)) := by ring
      _ = 2 := by rw [h, mul_one]
  have hsum : 0 ≤ (x + y) ^ 2 := sq_nonneg _
  have hx0 : 0 ≤ x * x := mul_self_nonneg _
  have hy0 : 0 ≤ y * y := mul_self_nonneg _
  by_cases hx : x = 0
  · by_cases hy : y = 0
    · simp [hx, hy] at h
    · have hpos : 0 < y * y := mul_self_pos.mpr hy
      have hone : 1 ≤ y * y := hpos
      linarith only [hidentity, hsum, hx0, hone]
  · have hpos : 0 < x * x := mul_self_pos.mpr hx
    have hone : 1 ≤ x * x := hpos
    linarith only [hidentity, hsum, hy0, hone]

end ComplexityLensTierCollapse
