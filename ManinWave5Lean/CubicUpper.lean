import TorusWordUpper
import Mathlib.Tactic.Linarith

namespace ManinSymbolic.Upper

/-- A natural-number cubic bound for the full half-open word family. -/
theorem fullWords_card_le_cubic (θ : ℝ) {n : ℕ} (hn : 0 < n) :
    (fullWords θ n).card ≤ 37 * n^3 := by
  have h : n ≤ n*n := by
    simpa using Nat.mul_le_mul_left n (show 1 ≤ n from hn)
  have hsub : 7*n+1-1 = 7*n := by omega
  have hchoose : (7*n+1).choose 2 * 2 ≤ (7*n+1)*(7*n) := by
    rw [Nat.choose_two_right, hsub]
    exact Nat.div_mul_le_self _ _
  have hstrip : 1 + (7*n+1) + (7*n+1).choose 2 ≤ 37*n^2 := by
    nlinarith
  exact (fullWords_card_le θ hn).trans ((Nat.mul_le_mul_left n hstrip).trans_eq (by ring))

end ManinSymbolic.Upper
