import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Rational right triangles and the congruent number curve

The forward map uses the polynomial expressions
`x = a(a + c)/2` and `y = ax`. The inverse uses absolute values so that
it applies to both real components and either sign of the ordinate.
-/

namespace GanzCongruent

/-- A right triangle of positive rational side lengths and area `n`. -/
def IsArea (n : ℚ) : Prop :=
  ∃ a b c : ℚ, 0 < a ∧ 0 < b ∧ 0 < c ∧ a ^ 2 + b ^ 2 = c ^ 2 ∧ a * b = 2 * n

/-- A rational point off the three points of order two. -/
def HasPoint (n : ℚ) : Prop :=
  ∃ x y : ℚ, y ≠ 0 ∧ y ^ 2 = x ^ 3 - n ^ 2 * x

/-- Signed rational legs and hypotenuse suffice when the area is positive. -/
theorem isArea_of_signed {n a b c : ℚ} (hn : 0 < n)
    (h : a ^ 2 + b ^ 2 = c ^ 2) (hab : a * b = 2 * n) : IsArea n := by
  have hp : 0 < a * b := by rw [hab]; positivity
  have ha := left_ne_zero_of_mul hp.ne'
  have hb := right_ne_zero_of_mul hp.ne'
  have hc : c ≠ 0 := by
    intro he
    rw [he] at h
    nlinarith [sq_pos_of_ne_zero ha, sq_nonneg b]
  refine ⟨|a|, |b|, |c|, abs_pos.mpr ha, abs_pos.mpr hb, abs_pos.mpr hc, ?_, ?_⟩
  · simpa only [sq_abs] using h
  · rw [← abs_mul, abs_of_pos hp, hab]

/-- The forward map even gives an ordinate and abscissa that are positive. -/
theorem positivePoint_of_isArea {n : ℚ} (h : IsArea n) :
    ∃ x y : ℚ, 0 < x ∧ 0 < y ∧ y ^ 2 = x ^ 3 - n ^ 2 * x := by
  obtain ⟨a, b, c, ha, _, hc, ht, hab⟩ := h
  let x := a * (a + c) / 2
  have hx : 0 < x := by unfold x; positivity
  refine ⟨x, a * x, hx, mul_pos ha hx, ?_⟩
  have he : x ^ 2 - n ^ 2 = a ^ 2 * x := by
    unfold x
    linear_combination -(a ^ 2 / 4) * ht + ((a * b + 2 * n) / 4) * hab
  linear_combination -x * he

/-- Conversely, any rational point with nonzero ordinate gives a triangle. -/
theorem isArea_of_hasPoint {n : ℚ} (hn : 0 < n) (h : HasPoint n) : IsArea n := by
  obtain ⟨x, y, hy, he⟩ := h
  apply isArea_of_signed (a := (x ^ 2 - n ^ 2) / y) (b := (2 * n * x) / y)
    (c := (x ^ 2 + n ^ 2) / y) hn
  · field_simp
    ring
  · rw [div_mul_div_comm, ← sq, div_eq_iff (pow_ne_zero 2 hy)]
    linear_combination -(2 * n) * he

theorem isArea_iff_hasPoint {n : ℚ} (hn : 0 < n) : IsArea n ↔ HasPoint n := by
  refine ⟨fun h => ?_, isArea_of_hasPoint hn⟩
  obtain ⟨x, y, _, hy, he⟩ := positivePoint_of_isArea h
  exact ⟨x, y, hy.ne', he⟩

end GanzCongruent
