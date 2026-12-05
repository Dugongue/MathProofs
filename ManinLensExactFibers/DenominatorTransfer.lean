import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.Ring.Int.Defs

namespace ManinDenominator

theorem witness_transfer {K : Type*} [Field K] {ι : Type*}
    (P : (ι → K) → Prop) (inside : K → Prop) (guard : K → K)
    (noZero : ∀ a, inside a → guard a ≠ 0)
    (modRoots : ∀ d : ℤ, d ≠ 0 → ∃ a c : ℤ,
      inside (a : K) ∧ guard (a : K) = (d : K) * (c : K))
    (closed : ∀ (z : ℤ) (u : K), inside u → inside ((z : K) * u))
    (clear : ∀ y : ι → K, ∃ d : ℤ, d ≠ 0 ∧ ∀ i, inside ((d : K) * y i)) :
    (∃ y, P y) ↔
      ∃ (a : K) (v : ι → K), inside a ∧ (∀ i, inside (v i)) ∧ P (fun i => v i / guard a) := by
  constructor
  · rintro ⟨y, hy⟩
    obtain ⟨d, hd, hyR⟩ := clear y
    obtain ⟨a, c, ha, hguard⟩ := modRoots d hd
    refine ⟨a, fun i => guard (a : K) * y i, ha, ?_, ?_⟩
    · intro i
      change inside (guard (a : K) * y i)
      rw [hguard, mul_comm (d : K) (c : K), mul_assoc]
      exact closed c _ (hyR i)
    · simpa only [mul_div_cancel_left₀ _ (noZero _ ha)] using hy
  · rintro ⟨a, v, _, _, hv⟩
    exact ⟨_, hv⟩

end ManinDenominator
