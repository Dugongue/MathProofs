import Mathlib.Tactic.Ring

/-- Resolving the coefficients of a quadratic pairing needs no separability. -/
theorem quadraticCompressionCoefficients {R : Type*} [CommRing R]
    (w t u a b c d : R) (h : w ^ 2 = t * w + u) :
    (b + (w - t) * a) * (c + w * d) =
      (b * c + (u * a + t * b) * d) - t * (a * c + b * d) + w * (a * c + b * d) := by
  calc
    _ = (b * c + (u * a + t * b) * d) - t * (a * c + b * d) +
        w * (a * c + b * d) + a * d * (w ^ 2 - t * w - u) := by ring
    _ = _ := by rw [h]; ring

/-- The scaled rational square in the seven-dimensional pencil example. -/
theorem realPencilSquareIdentity {R : Type*} [CommRing R] (x : R) :
    (x * (x ^ 2 - 4) * (17 + 7 * x ^ 2)) ^ 2 +
      100 * x ^ 2 * (x ^ 2 - 4) * (11 + 6 * x ^ 2) =
    (x * (x ^ 2 - 4) * (x ^ 2 + 1) ^ 2) * x * (49 * x ^ 2 - 56) := by
  ring
