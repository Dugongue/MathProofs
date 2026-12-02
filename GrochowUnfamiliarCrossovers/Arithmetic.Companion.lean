import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Field.Basic
import Mathlib.Data.Int.Basic
import Mathlib.Data.Nat.GCD.Basic

namespace ArithmeticContraction

/-- Separate column matches combine into one row match for two primitive rows. -/
theorem primitive_column_matches_glue {A : Type*} [Zero A]
    (a b c d a' b' c' d' : A)
    (hab : a = 0 ∨ b = 0) (hcd : c = 0 ∨ d = 0)
    (hab' : a' = 0 ∨ b' = 0) (hcd' : c' = 0 ∨ d' = 0)
    (h₁ : (a = a' ∧ c = c') ∨ (a = c' ∧ c = a'))
    (h₂ : (b = b' ∧ d = d') ∨ (b = d' ∧ d = b')) :
    (a = a' ∧ b = b' ∧ c = c' ∧ d = d') ∨
      (a = c' ∧ b = d' ∧ c = a' ∧ d = b') := by
  grind

/-- The two primitive-triple templates have the same height product. -/
theorem normalized_quartet_product (t : ℤ) :
    (t + 1) * (t * (2 * t + 1)) * (2 * t ^ 2 + 2 * t + 1) =
      t * (2 * t ^ 2 + 2 * t + 1) * ((t + 1) * (2 * t + 1)) := by
  ring

/-- Outside the three bad residue characteristics, the two marked slope
ratios do not agree even after interchanging the unmarked points. -/
theorem marked_ratios_distinct {K : Type*} [Field K]
    (h₂ : (2 : K) ≠ 0) (h₃ : (3 : K) ≠ 0) (h₅ : (5 : K) ≠ 0) :
    (6 : K) ≠ (-2) / 3 ∧ (6 : K) ≠ (-3) / 2 := by
  constructor
  · intro heq
    have hex := (eq_div_iff h₃).mp heq
    apply (mul_ne_zero (mul_ne_zero h₂ h₂) h₅)
    linear_combination hex
  · intro heq
    have hex := (eq_div_iff h₂).mp heq
    apply (mul_ne_zero h₃ h₅)
    linear_combination hex

end ArithmeticContraction

#print axioms ArithmeticContraction.primitive_column_matches_glue
#print axioms ArithmeticContraction.normalized_quartet_product
#print axioms ArithmeticContraction.marked_ratios_distinct
