import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Lean.Elab.Tactic.Omega

namespace AdditiveShattering

theorem hard_core_threshold (n : ℕ) (hn : 17 ≤ n) :
    11 * (2 * n + 1) * (n + 1)^2 + 1 < 2^n := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
  clear hn
  induction k with
  | zero => norm_num
  | succ k ih =>
    have hstep :
        11 * (2 * (17 + (k + 1)) + 1) * (17 + (k + 1) + 1)^2 + 1 ≤
          2 * (11 * (2 * (17 + k) + 1) * (17 + k + 1)^2 + 1) := by
      nlinarith [Nat.zero_le k, Nat.zero_le (k^2), Nat.zero_le (k^3)]
    calc
      _ ≤ _ := hstep
      _ < 2 * 2^(17 + k) := Nat.mul_lt_mul_of_pos_left ih (by decide)
      _ = _ := by rw [← Nat.add_assoc, pow_succ, Nat.mul_comm]

end AdditiveShattering
