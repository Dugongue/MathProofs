import Mathlib.Algebra.Group.Defs
import Mathlib.Tactic.Abel

theorem rectangular_pair_determinants_surjective {G : Type*} [AddCommGroup G]
    (x y z : G) :
    ∃ p q r P Q R : G,
      2 • p - 2 • q + 3 • P - 2 • Q = x ∧
      3 • q - 2 • r + 2 • Q - 3 • R = y ∧
      3 • p - 2 • r + 2 • P - 2 • R = z := by
  refine ⟨z, 0, x + y + z, x, x + z, -y, ?_, ?_, ?_⟩ <;> abel