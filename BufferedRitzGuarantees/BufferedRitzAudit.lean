import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring.Basic

namespace BufferedRitz

theorem twoSidedDefect {R : Type*} [Ring R] (A P X Y L : R)
    (hP : P * P = P) (hAX : A * X = X * L) (hYA : Y * A = L * Y) :
    Y * P * A * P * X - Y * P * X * L =
      (Y * (1 - P)) * A * ((1 - P) * X) - L * ((Y * (1 - P)) * ((1 - P) * X)) := by
  have hE : (Y * (1 - P)) * ((1 - P) * X) = Y * ((1 - P) * X) := by
    calc
      _ = Y * (1 - (P + P) + P * P) * X := by noncomm_ring
      _ = _ := by rw [hP]; noncomm_ring
  calc
    _ = Y * P * A * P * X - Y * P * (A * X) := by rw [hAX, mul_assoc (Y * P) X L]
    _ = (Y * (1 - P)) * A * ((1 - P) * X) - (Y * A) * ((1 - P) * X) := by
      noncomm_ring
    _ = _ := by rw [hYA, hE]; simp only [mul_assoc]

theorem cayleyNumerator {R : Type*} [Ring R] (C D : R) :
    (1 - D) + (1 - C) - (1 - D) * (1 - C) = 1 - D * C := by
  noncomm_ring

theorem angleBudget {R : Type*} [CommRing R] (c t a b : R) :
    (c * a + t * b)^2 + (t * a - c * b)^2 =
      (c^2 + t^2) * (a^2 + b^2) := by
  ring1

end BufferedRitz
