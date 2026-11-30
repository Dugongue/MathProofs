import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.Ring

theorem equal_cycle_denominator (j : Nat) (hj : 0 < j) (r : Nat) : j ^ r * r.factorial ∣ (j * r).factorial := by
  induction r with
  | zero => simp
  | succ r ih =>
    obtain ⟨d, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hj)
    let m := (d + 1) * r + d
    have h : (d + 1) * r ≤ m := Nat.le_add_right _ _
    have h' := ih.trans (Nat.factorial_dvd_factorial h)
    have hm : (d + 1) * (r + 1) = m + 1 := by dsimp [m]; ring
    calc
      (d + 1) ^ (r + 1) * (r + 1).factorial
          = ((d + 1) * (r + 1)) * ((d + 1)^r * r.factorial) := by rw [pow_succ, Nat.factorial_succ]; ring
      _ ∣ ((d + 1) * (r + 1)) * m.factorial := Nat.mul_dvd_mul_left _ h'
      _ = ((d + 1) * (r + 1)).factorial := by rw [hm, Nat.factorial_succ]
