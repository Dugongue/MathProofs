import Mathlib.Tactic

noncomputable section

namespace LatticeBoundary

/-- The fidelity obtained by a fair choice between the given score and the
complement of a fresh score drawn from the unlabeled population. -/
def fidelity (scale score background : ℝ) : ℝ :=
  1 / 2 + scale * ((score + (1 - background)) / 2 - 1 / 2)

theorem product_loss (u : ℝ) (hle : u ≤ 1) (k : ℕ) :
    1 - (k : ℝ) * u ≤ (1 - u) ^ k := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h := mul_le_mul_of_nonneg_right ih (sub_nonneg.mpr hle)
    have hz : 0 ≤ (k : ℝ) * u ^ 2 := mul_nonneg (Nat.cast_nonneg k) (sq_nonneg u)
    rw [pow_succ]
    push_cast
    nlinarith

theorem calibration_and_copies (s a₀ a₁ : ℝ) (d : ℝ)
    (hd : d = (a₁ - a₀) / 2) (k : ℕ)
    (hu : 4 * (s * d / 2) ^ 2 ≤ 1) :
    fidelity s a₀ ((a₀ + a₁) / 2) = 1 / 2 - s * d / 2 ∧
    fidelity s a₁ ((a₀ + a₁) / 2) = 1 / 2 + s * d / 2 ∧
    1 - (1 - 4 * (s * d / 2) ^ 2) ^ k ≤ (k : ℝ) * (4 * (s * d / 2) ^ 2) := by
  constructor
  · rw [hd]
    unfold fidelity
    ring
  constructor
  · rw [hd]
    unfold fidelity
    ring
  · have h := product_loss (4 * (s * d / 2) ^ 2) hu k
    linarith

end LatticeBoundary
