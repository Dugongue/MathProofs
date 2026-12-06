# Soundness of the integer signal gates

Lean checks that the intact stages propagate the initialized signal and force the entire sequence of integer residuals to vanish. Choosing a solution after a deletion and realizing the gates by maps are separate written arguments.

~~~lean
import Mathlib.Data.Int.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

theorem propagate_zero_residuals (c t q : ℕ → ℤ) (hc : c 0 = 1)
    (h : ∀ i, ((1 + 2 * (t i - q i)) * (1 + 2 * (c i - c (i + 1))) *
      (1 + 2 * (c i * t i))) *
      ((2 * (t i - q i)) ^ 2 + (2 * (c i - c (i + 1))) ^ 2 +
        (2 * (c i * t i)) ^ 2) = 0) :
    (∀ i, c i = 1) ∧ ∀ i, q i = 0 := by
  have step (a b d : ℤ) (he :
      ((1 + 2 * a) * (1 + 2 * b) * (1 + 2 * d)) *
      ((2 * a) ^ 2 + (2 * b) ^ 2 + (2 * d) ^ 2) = 0) :
      a = 0 ∧ b = 0 ∧ d = 0 := by
    have hn (z : ℤ) : 1 + 2 * z ≠ 0 := by omega
    have hs := (mul_eq_zero.mp he).resolve_left (mul_ne_zero (mul_ne_zero (hn a) (hn b)) (hn d))
    have ha : (2 * a) ^ 2 = 0 := by nlinarith [sq_nonneg (2 * b), sq_nonneg (2 * d)]
    have hb : (2 * b) ^ 2 = 0 := by nlinarith [sq_nonneg (2 * a), sq_nonneg (2 * d)]
    have hd : (2 * d) ^ 2 = 0 := by nlinarith [sq_nonneg (2 * a), sq_nonneg (2 * b)]
    have zero_of_sq (z : ℤ) (hz : (2 * z) ^ 2 = 0) : z = 0 := by
      rw [pow_two] at hz
      rcases mul_eq_zero.mp hz with h0 | h0 <;> omega
    exact ⟨zero_of_sq a ha, zero_of_sq b hb, zero_of_sq d hd⟩
  have hstep (i : ℕ) := step (t i - q i) (c i - c (i + 1)) (c i * t i) (h i)
  have hall : ∀ i, c i = 1 := by
    intro i
    induction i with
    | zero => exact hc
    | succ i hi => have hh := (hstep i).2.1; omega
  refine ⟨hall, fun i => ?_⟩
  obtain ⟨h1, _, h2⟩ := hstep i
  rw [hall, one_mul] at h2
  omega
~~~
