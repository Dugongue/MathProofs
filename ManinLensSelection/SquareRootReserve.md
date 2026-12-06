# The square-root gain inequality in Lean

This is the arithmetic estimate used in the canonical-prior mass gap. It was checked in Lean 4.33.0 with the standard axiom dependencies of propositional extensionality, quotient soundness and classical choice. The compactification and selection proofs are written separately.

~~~lean
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic

theorem sqrt_reserve_gain (r m : ℝ)
    (hr : 0 < r) (hr8 : r ≤ 1 / 8) (hm : 0 ≤ m) (hle : m ≤ r ^ 2) :
    r / 6 ≤ Real.sqrt (m + r ^ 2 * (1 - m)) - Real.sqrt m := by
  let a := Real.sqrt (m + r ^ 2 * (1 - m))
  let b := Real.sqrt m
  have hr2 : r ^ 2 ≤ 1 / 64 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hr8) (show 0 ≤ (1 / 8 : ℝ) + r by positivity)]
  have hhalf : 1 / 2 ≤ 1 - m := by linarith
  have ht : 0 < r ^ 2 * (1 - m) := by positivity
  have harg : 0 < m + r ^ 2 * (1 - m) := add_pos_of_nonneg_of_pos hm ht
  have ha : 0 < a := Real.sqrt_pos.mpr harg
  have hb : 0 ≤ b := Real.sqrt_nonneg m
  have haa : a ^ 2 = m + r ^ 2 * (1 - m) := Real.sq_sqrt harg.le
  have hbb : b ^ 2 = m := Real.sq_sqrt hm
  have hal : a ≤ 2 * r := by
    by_contra! hh
    have hp := mul_pos (sub_pos.mpr hh) (show 0 < a + 2 * r by positivity)
    nlinarith [mul_nonneg (sq_nonneg r) hm]
  have hbl : b ≤ r := by
    by_contra! hh
    have hp := mul_pos (sub_pos.mpr hh) (show 0 < b + r by positivity)
    nlinarith
  change r / 6 ≤ a - b
  by_contra! h
  have hsum : 0 < a + b := add_pos_of_pos_of_nonneg ha hb
  have hl := mul_lt_mul_of_pos_right h hsum
  have hu : r / 6 * (a + b) ≤ r ^ 2 / 2 := by
    nlinarith [mul_nonneg (show 0 ≤ r by positivity) (show 0 ≤ 3 * r - (a + b) by linarith)]
  have hc : r ^ 2 / 2 ≤ (a - b) * (a + b) := by
    nlinarith [mul_nonneg (sq_nonneg r) (sub_nonneg.mpr hhalf)]
  exact (not_lt_of_ge hc) (hl.trans_le hu)
~~~
