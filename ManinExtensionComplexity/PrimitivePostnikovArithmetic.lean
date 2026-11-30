import Mathlib.Algebra.Field.Defs
import Mathlib.Algebra.GroupWithZero.Basic

namespace PrimitivePostnikov

theorem power_pair_booleanization {F : Type*} [Field F] {x y : F} {a b d : ℕ}
    (ha : a ≠ 0) (hb : b ≠ 0) (hd : d ≠ 0) :
    x ^ a * y ^ b = 0 ∧ x ^ d + y ^ d = 1 ↔
      (x = 0 ∧ y ^ d = 1) ∨ (y = 0 ∧ x ^ d = 1) := by
  constructor
  · rintro ⟨productZero, sumOne⟩
    rcases mul_eq_zero.mp productZero with hx | hy
    · have hx0 : x = 0 := by
        by_contra h
        exact (pow_ne_zero a h) hx
      exact Or.inl ⟨hx0, by simpa [hx0, zero_pow hd] using sumOne⟩
    · have hy0 : y = 0 := by
        by_contra h
        exact (pow_ne_zero b h) hy
      exact Or.inr ⟨hy0, by simpa [hy0, zero_pow hd] using sumOne⟩
  · rintro (⟨rfl, hy⟩ | ⟨rfl, hx⟩)
    · simp [zero_pow ha, zero_pow hd, hy]
    · simp [zero_pow hb, zero_pow hd, hx]

theorem exact_one_clause {F : Type*} [Field F] {x y z : F}
    (hx : x = 0 ∨ x = 1) (hy : y = 0 ∨ y = 1) (hz : z = 0 ∨ z = 1) :
    (x + y + z = 1 ∧ x * y = 0 ∧ x * z = 0 ∧ y * z = 0) ↔
      (x = 1 ∧ y = 0 ∧ z = 0) ∨
      (x = 0 ∧ y = 1 ∧ z = 0) ∨
      (x = 0 ∧ y = 0 ∧ z = 1) := by
  rcases hx with rfl | rfl <;>
    rcases hy with rfl | rfl <;>
    rcases hz with rfl | rfl <;>
    simp

end PrimitivePostnikov
