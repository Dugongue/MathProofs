import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Algebra.Group.Int.Units
import Mathlib.Tactic.Linarith

namespace ManinPencil

theorem positive_sum_squares_unit_iff (a b c d e : ℤ) :
    (∃ w : ℤ, (1 + a^2 + b^2 + c^2 + d^2 + e^2) * w = 1) ↔
      a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 ∧ e = 0 := by
  constructor
  · rintro ⟨w, hw⟩
    have ha := sq_nonneg a
    have hb := sq_nonneg b
    have hc := sq_nonneg c
    have hd := sq_nonneg d
    have he := sq_nonneg e
    obtain h | h := Int.mul_eq_one_iff_eq_one_or_neg_one.mp hw
    · have ha0 : a^2 = 0 := by linarith [h.1]
      have hb0 : b^2 = 0 := by linarith [h.1]
      have hc0 : c^2 = 0 := by linarith [h.1]
      have hd0 : d^2 = 0 := by linarith [h.1]
      have he0 : e^2 = 0 := by linarith [h.1]
      exact ⟨sq_eq_zero_iff.mp ha0, sq_eq_zero_iff.mp hb0, sq_eq_zero_iff.mp hc0,
        sq_eq_zero_iff.mp hd0, sq_eq_zero_iff.mp he0⟩
    · exfalso
      linarith [h.1]
  · rintro ⟨rfl, rfl, rfl, rfl, rfl⟩
    exact ⟨1, by simp⟩

end ManinPencil
