import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

namespace ManinFour

theorem spectral_clip_error (t top c : ℝ) (ht : t ≤ top) (hc : 0 ≤ c) :
    |min (t + c) (top - c) - t| ≤ c := by
  apply abs_le.mpr
  constructor
  · have h : t - c ≤ min (t + c) (top - c) :=
      le_min (by linarith) (by linarith)
    linarith
  · have h := min_le_left (t + c) (top - c)
    linarith

theorem spectral_clip_at_top (t top c : ℝ) (h : top - 2 * c ≤ t) :
    min (t + c) (top - c) = top - c :=
  min_eq_right (by linarith)

end ManinFour

theorem uniform_repair_slack (c e : ℝ) (h : c < e) : ∃ δ : ℝ, 0 < δ ∧ c + δ < e := by
  refine ⟨(e - c) / 2, ?_, ?_⟩ <;> linarith
