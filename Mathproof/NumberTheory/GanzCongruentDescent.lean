import Mathlib.NumberTheory.FLT.Four
import Mathlib.Tactic.Linarith

/-!
# Descent obstructions for rational right triangles

The area of a rational right triangle cannot be twice a nonzero rational square.
The proof reduces this square class to the sum of two fourth powers.
-/

namespace GanzCongruent

private theorem clear_four (a b c s : ℚ) :
    ∃ d : ℚ, 0 < d ∧ ∃ A B C S : ℤ,
      (A : ℚ) = d * a ∧ (B : ℚ) = d * b ∧ (C : ℚ) = d * c ∧ (S : ℚ) = d * s := by
  have den (q : ℚ) : (q.num : ℚ) = (q.den : ℚ) * q := by
    rw [mul_comm]
    exact (div_eq_iff (by exact_mod_cast q.den_ne_zero : (q.den : ℚ) ≠ 0)).mp q.num_div_den
  refine ⟨a.den * (b.den : ℚ) * c.den * s.den, by positivity,
    a.num * b.den * c.den * s.den, a.den * b.num * c.den * s.den,
    a.den * b.den * c.num * s.den, a.den * b.den * c.den * s.num, ?_, ?_, ?_, ?_⟩ <;>
    push_cast <;> rw [den] <;> ring

/-- Twice a nonzero rational square is never the area of a rational right triangle. -/
theorem no_twice_square {a b c s : ℚ} (hs : s ≠ 0)
    (ht : a ^ 2 + b ^ 2 = c ^ 2) (ha : a * b = 4 * s ^ 2) : False := by
  obtain ⟨d, hd, A, B, C, S, hA, hB, hC, hS⟩ := clear_four a b c s
  have hn : a ≠ 0 := left_ne_zero_of_mul (ha.symm ▸ mul_ne_zero (by norm_num) (pow_ne_zero 2 hs))
  have hAn : A ≠ 0 := by exact_mod_cast (hA.symm ▸ mul_ne_zero hd.ne' hn : (A : ℚ) ≠ 0)
  have hSn : S ≠ 0 := by exact_mod_cast (hS.symm ▸ mul_ne_zero hd.ne' hs : (S : ℚ) ≠ 0)
  apply not_fermat_42 (c := A * C) hAn (mul_ne_zero (by decide : (2 : ℤ) ≠ 0) hSn)
  have h : a ^ 4 + (2 * s) ^ 4 = (a * c) ^ 2 := by
    linear_combination a ^ 2 * ht - (a * b + 4 * s ^ 2) * ha
  have h' : (A : ℚ) ^ 4 + (2 * (S : ℚ)) ^ 4 = ((A : ℚ) * C) ^ 2 := by
    rw [hA, hC, hS]
    linear_combination d ^ 4 * h
  exact_mod_cast h'

end GanzCongruent
