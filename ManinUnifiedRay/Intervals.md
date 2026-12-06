# The non-affine reflection in Lean

The interval inequality used by the three-involution projective action was independently kernel-checked. The algebraic-geometric construction and the interpretation of its graph are proved in the accompanying written text.

~~~lean
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith

theorem third_reflection_into_middle (x : ℚ) (hx : x < 0 ∨ 1 < x) :
    0 < x / (2 * x - 1) ∧ x / (2 * x - 1) < 1 := by
  rcases hx with h | h
  · have hd : 2 * x - 1 < 0 := by linarith
    refine ⟨div_pos_of_neg_of_neg h hd, (div_lt_iff_of_neg hd).2 ?_⟩
    linarith
  · have hd : 0 < 2 * x - 1 := by linarith
    have hx0 : 0 < x := by linarith
    refine ⟨div_pos hx0 hd, (div_lt_iff₀ hd).2 ?_⟩
    linarith
~~~
