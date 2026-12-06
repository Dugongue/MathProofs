# Finite arithmetic of the sign and unit-transport witnesses in Lean

Lean checks the sign equation behind the Whitehead extension, the two-edge pairing law, and the alternating fractional transport weights. The subsystem equivalences have written proofs.

~~~lean
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace ManinReverseMathematics

theorem degree_sign (d : ℤ) (h : d * d = 1) : d = -1 ∨ d = 1 := by
  have hz : (d - 1) * (d + 1) = 0 := by nlinarith
  rcases mul_eq_zero.mp hz with hp | hn
  · exact Or.inr (by linarith)
  · exact Or.inl (by linarith)

theorem pairing_through_sign (a b w e : ℤ) (hw : w * w = 1)
    (ha : a * w = 1) (hb : b * w = e) : a * b = e := by
  calc
    a * b = a * b * (w * w) := by rw [hw, mul_one]
    _ = (a * w) * (b * w) := by ring
    _ = e := by rw [ha, hb, one_mul]

theorem fractional_arm_weight (w : ℕ → ℝ) (hfirst : w 0 = 1) (n : ℕ)
    (hstep : ∀ i < n, w i + w (i + 1) = 1) :
    w n = if n % 2 = 0 then 1 else 0 := by
  induction n with
  | zero => simpa using hfirst
  | succ n ih =>
    have hn := ih (fun i hi => hstep i (Nat.lt_succ_of_lt hi))
    have hs := hstep n (Nat.lt_succ_self n)
    by_cases heven : n % 2 = 0
    · have hodd : (n + 1) % 2 ≠ 0 := by omega
      rw [if_pos heven] at hn
      rw [if_neg hodd]
      linarith
    · have hnext : (n + 1) % 2 = 0 := by omega
      rw [if_neg heven] at hn
      rw [if_pos hnext]
      linarith

end ManinReverseMathematics
~~~
