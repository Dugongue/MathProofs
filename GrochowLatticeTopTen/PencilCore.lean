import Mathlib.Algebra.Group.Commute.Basic
import Mathlib.Tactic.Ring

namespace PencilSpectralRecovery

/-- The constant operators commute on the source side of a pencil. -/
theorem powers_transport {A : Type*} [Monoid A] (C D Q J : A)
    (hcd : Commute C D) (h : C * Q = D * Q * J) (k : ℕ) :
    C ^ k * Q = D ^ k * Q * J ^ k := by
  induction k with
  | zero => simp
  | succ k ih =>
      calc
        C ^ (k + 1) * Q = C ^ k * (C * Q) := by rw [pow_succ, mul_assoc]
        _ = (C ^ k * D) * (Q * J) := by rw [h]; simp only [mul_assoc]
        _ = D * (C ^ k * Q) * J := by
          rw [(hcd.pow_left k).eq]
          simp only [mul_assoc]
        _ = D ^ (k + 1) * Q * J ^ (k + 1) := by
          rw [ih, pow_succ' D, pow_succ J]
          simp only [mul_assoc]

/-- Removing one linear factor from the current derived product. -/
theorem strip_factor {A : Type*} [CommRing A] (f g b : A) :
    g * (1 - b * f) + b * (f * g) = g := by ring

end PencilSpectralRecovery
