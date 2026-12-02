import Mathlib.Analysis.Convex.Function
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace RademacherFour

noncomputable def moment (p : ℝ) (x : Fin 4 → ℝ) : ℝ :=
  (1 / 16 : ℝ) *
    ∑ e : Fin 4 → Bool, |∑ i, (if e i then (1 : ℝ) else -1) * x i ^ (1 / p)| ^ p

def comparison (p : ℝ) : Prop :=
  (p ≤ 2 → ConvexOn ℝ (Set.Ici (0 : Fin 4 → ℝ)) (moment p)) ∧
  (2 ≤ p → ConcaveOn ℝ (Set.Ici (0 : Fin 4 → ℝ)) (moment p))

theorem sign_atom_identity (a b c d x y z w : ℝ) :
    (a + b + c + d) * (a * x ^ 2 + b * y ^ 2 + c * z ^ 2 + d * w ^ 2) -
        (a * x + b * y + c * z + d * w) ^ 2 =
      a * b * (x - y) ^ 2 + a * c * (x - z) ^ 2 + a * d * (x - w) ^ 2 +
      b * c * (y - z) ^ 2 + b * d * (y - w) ^ 2 + c * d * (z - w) ^ 2 := by
  ring

theorem grounded_minors_nonneg
    (a b c d e f x y z : ℝ)
    (ha : 0 < a) (h₂ : 0 < a * d - b ^ 2)
    (h₃ : 0 ≤ (a * d - b ^ 2) * f - a * e ^ 2 + 2 * b * c * e - d * c ^ 2) :
    0 ≤ a * x ^ 2 + d * y ^ 2 + f * z ^ 2 +
      2 * b * x * y + 2 * c * x * z + 2 * e * y * z := by
  let minor₂ := a * d - b ^ 2
  let minor₃ := (a * d - b ^ 2) * f - a * e ^ 2 + 2 * b * c * e - d * c ^ 2
  have identity :
      (a * minor₂) * (a * x ^ 2 + d * y ^ 2 + f * z ^ 2 +
          2 * b * x * y + 2 * c * x * z + 2 * e * y * z) =
        minor₂ * (a * x + b * y + c * z) ^ 2 +
          (minor₂ * y + (a * e - b * c) * z) ^ 2 + a * minor₃ * z ^ 2 := by
    dsimp [minor₂, minor₃]
    ring
  have hnonneg :
      0 ≤ minor₂ * (a * x + b * y + c * z) ^ 2 +
          (minor₂ * y + (a * e - b * c) * z) ^ 2 + a * minor₃ * z ^ 2 :=
    add_nonneg (add_nonneg (mul_nonneg (le_of_lt h₂) (sq_nonneg _)) (sq_nonneg _))
      (mul_nonneg (mul_nonneg (le_of_lt ha) h₃) (sq_nonneg _))
  rw [← identity] at hnonneg
  exact nonneg_of_mul_nonneg_right hnonneg (mul_pos ha h₂)

end RademacherFour