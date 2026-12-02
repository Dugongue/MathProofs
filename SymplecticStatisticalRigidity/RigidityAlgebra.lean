import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring.Basic

namespace SymplecticStatisticalRigidity

/-- Reciprocal orthogonality implies the intertwining relation for the
canonical-plane step in the finite capacity test. -/
theorem reciprocalIntertwining {R : Type*} [Ring R] (K P Q : R)
    (hK : K * K = -1) (h : K * P * K = -Q) :
    K * P = Q * K := by
  have hRight := congrArg (fun A : R => A * K) h
  change K * P * K * K = (-Q) * K at hRight
  rw [mul_assoc (K * P) K K, hK, mul_neg_one, neg_mul] at hRight
  exact neg_inj.mp hRight

/-- The square deficit for an arbitrary cut in the block signs. -/
theorem cutDeficit {R : Type*} [CommRing R] (n k : R) :
    n ^ 2 - (n - 2 * k) ^ 2 = 4 * k * (n - k) := by
  ring1

/-- Equality in the pairwise log-square argument gives the squared difference. -/
theorem midpointDeficit {R : Type*} [CommRing R] (a b : R) :
    2 * (a ^ 2 + b ^ 2) - (a + b) ^ 2 = (a - b) ^ 2 := by
  ring1

end SymplecticStatisticalRigidity
