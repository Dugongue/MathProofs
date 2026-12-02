import Mathlib.Tactic

/-- The cup evaluation for two period rows on one affine line. -/
theorem hopfCupPeriods (a b u v n m : ℤ) :
    (a + n * u) * (b + m * v) - (b + n * v) * (a + m * u) =
      (m - n) * (a * v - b * u) := by
  ring

/-- Counts for the edge replacement followed by the stated triangulation. -/
theorem embeddingIncidenceSize (v e f b : ℕ) (h : b ≤ 3 * f) :
    (v + e + f + 2 * b) + (2 * e + 6 * f + 6 * b) + (6 * f + 4 * b) ≤
      v + 3 * e + 49 * f := by
  omega
