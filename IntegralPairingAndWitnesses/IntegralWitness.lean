import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic

namespace IntegralWitness

/-- Finite root sets meeting every decreasing stage have a persistent witness. -/
theorem finiteWitnessPersistence {α : Type*} [Fintype α] (R : ℕ → α → Prop)
    (h : ∀ n m, n ≤ m → ∀ a, R m a → R n a) :
    (∀ n, ∃ a, R n a) ↔ ∃ a, ∀ n, R n a := by
  classical
  constructor
  · intro stages
    by_contra bad
    push_neg at bad
    choose k hk using bad
    let bound := Finset.univ.sup k
    obtain ⟨a, ha⟩ := stages bound
    exact hk a (h (k a) bound (Finset.le_sup (Finset.mem_univ a)) a ha)
  · rintro ⟨a, ha⟩ n
    exact ⟨a, ha n⟩

/-- The auxiliary quadric has no integral point and has rational points
whose denominators are respectively powers of two and powers of three. -/
theorem quadricGuard :
    (∀ a b c d e : ℤ, 2 * (a^2 + b^2) + 3 * (c^2 + d^2 + e^2) ≠ 1) ∧
    2 * ((1/2 : ℚ)^2 + (1/2 : ℚ)^2) = 1 ∧
    3 * ((1/3 : ℚ)^2 + (1/3 : ℚ)^2 + (1/3 : ℚ)^2) = 1 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  intro a b c d e hab
  have ha : 0 ≤ a^2 + b^2 := add_nonneg (sq_nonneg _) (sq_nonneg _)
  have hc : 0 ≤ c^2 + d^2 + e^2 := add_nonneg (add_nonneg (sq_nonneg _) (sq_nonneg _)) (sq_nonneg _)
  generalize a^2 + b^2 = u at ha hab
  generalize c^2 + d^2 + e^2 = v at hc hab
  omega

end IntegralWitness
