import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

namespace TropicalTesting

def repeatedMax (a b c : ℝ) : Prop :=
  (a = b ∧ c ≤ a) ∨ (a = c ∧ b ≤ a) ∨ (b = c ∧ a ≤ b)

theorem opposite_axis (a b c h : ℝ) (hh : h ≤ 0)
    (hp : repeatedMax a b (c + h))
    (hm : repeatedMax (-a) (-b) (-c + h)) : a = b := by
  rcases hp with ⟨hab, _⟩ | ⟨hac, hba⟩ | ⟨hbc, hab⟩
  · exact hab
  · rcases hm with ⟨hab, _⟩ | ⟨hac', hba'⟩ | ⟨hbc', hab'⟩ <;> linarith
  · rcases hm with ⟨hab', _⟩ | ⟨hac', hba⟩ | ⟨hbc', hab'⟩ <;> linarith

end TropicalTesting
