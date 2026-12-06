# Integral clock and localization gates in Lean

Lean verifies the iterated clock identity, rules out an infinite tick sequence over the integers, and proves that the localization switch is inactive over the integers. The topological construction and reverse-mathematical equivalences have separate written proofs.

~~~lean
import Mathlib.Data.Int.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

namespace ManinReverseMathematicsIII

theorem clock_iterate (c : ℕ → ℤ) (n : ℕ)
    (h : ∀ i < n, c i = 4 * c (i + 1) + 1) :
    3 * c 0 + 1 = (4 : ℤ) ^ n * (3 * c n + 1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    calc
      3 * c 0 + 1 = (4 : ℤ) ^ n * (3 * c n + 1) :=
        ih (fun i hi => h i (Nat.lt_succ_of_lt hi))
      _ = (4 : ℤ) ^ (n + 1) * (3 * c (n + 1) + 1) := by
        rw [h n (Nat.lt_succ_self n), pow_succ]
        ring

theorem no_infinite_clock (c : ℕ → ℤ)
    (h : ∀ i, c i = 4 * c (i + 1) + 1) : False := by
  let n := (3 * c 0 + 1).natAbs
  have hd : (4 : ℤ) ^ n ∣ 3 * c 0 + 1 :=
    ⟨3 * c n + 1, clock_iterate c n (fun i _ => h i)⟩
  have hnz : 3 * c 0 + 1 ≠ 0 := by omega
  have hbound := Int.natAbs_le_of_dvd_ne_zero hd hnz
  rw [Int.natAbs_pow] at hbound
  norm_num at hbound
  exact (Nat.lt_pow_self (a := 4) (n := n) (by decide)).not_ge hbound

theorem integer_bypass_inactive (u g a b v w : ℤ)
    (hu : u * (u - 1) = 0) (hg : g * (g - 1) = 0)
    (hv : v = u * g) (hw : w = u - v)
    (ha : v * (2 * a - 1) = 0) (hb : w * (3 * b - 1) = 0) :
    u = 0 := by
  rcases mul_eq_zero.mp hu with hu0 | hu1
  · exact hu0
  have hone : u = 1 := by omega
  rcases mul_eq_zero.mp hg with hg0 | hg1
  · rw [hone, hg0, mul_zero] at hv
    rw [hone, hv, sub_zero] at hw
    rw [hw, one_mul] at hb
    omega
  · have hgone : g = 1 := by omega
    rw [hone, hgone, mul_one] at hv
    rw [hv, one_mul] at ha
    omega

end ManinReverseMathematicsIII
~~~
