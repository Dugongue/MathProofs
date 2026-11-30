import Mathlib.Tactic

namespace RestrictedLatticeTransfers

/-- Any vector competitive with the nearest unit-layer vector has a unit coefficient. -/
theorem unit_layer_forced (rho tau coefficientSq firstSq : ℝ)
    (htau : 0 < tau) (hrho : 0 ≤ rho) (hclose : rho < tau)
    (hnonneg : 0 ≤ firstSq)
    (hcoefficient : coefficientSq = 0 ∨ coefficientSq = 1 ∨ 2 ≤ coefficientSq)
    (hzero : coefficientSq = 0 → 4 * tau ^ 2 ≤ firstSq)
    (hcompetitive : firstSq + tau ^ 2 * coefficientSq ≤ rho ^ 2 + tau ^ 2) :
    coefficientSq = 1 := by
  have hsum : 0 < tau + rho := by linarith
  have hsq : rho ^ 2 < tau ^ 2 := by
    nlinarith [mul_pos (sub_pos.mpr hclose) hsum]
  rcases hcoefficient with h | h | h
  · have hbound := hzero h
    rw [h] at hcompetitive
    nlinarith [sq_nonneg tau]
  · exact h
  · have hbound := mul_le_mul_of_nonneg_left h (sq_nonneg tau)
    linarith

end RestrictedLatticeTransfers
