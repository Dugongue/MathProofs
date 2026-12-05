# A finite test for every fixed budget

The theorem is stated for any finite number of natural-number dimensions. Its hypothesis says that an implementation on a larger shape yields one on a smaller shape.

```lean
import Mathlib.Order.WellFoundedSet

namespace MatrixBudget

theorem finite_shape_test {d : ℕ} (feasible : (Fin d → ℕ) → Prop)
    (restrict : ∀ {x y}, x ≤ y → feasible y → feasible x) :
    ∃ basis : Finset (Fin d → ℕ), ∀ x,
      feasible x ↔ ∀ b ∈ basis, ¬ b ≤ x := by
  classical
  let bad : Set (Fin d → ℕ) := {x | ¬ feasible x}
  let mins : Set (Fin d → ℕ) := {x | Minimal (· ∈ bad) x}
  have anti : IsAntichain (· ≤ ·) mins := by
    intro a ha b hb hne hab
    exact hne (le_antisymm hab (hb.2 ha.1 hab))
  have hf := WellQuasiOrderedLE.finite_of_isAntichain anti
  refine ⟨hf.toFinset, ?_⟩
  intro x
  constructor
  · intro hx b hb hbx
    have hm : b ∈ mins := hf.mem_toFinset.mp hb
    exact hm.1 (restrict hbx hx)
  · intro h
    by_contra hx
    obtain ⟨b, hbx, hb⟩ :=
      (Set.isPWO_of_wellQuasiOrderedLE bad).exists_le_minimal (show x ∈ bad from hx)
    exact h b (hf.mem_toFinset.mpr hb) hbx

end MatrixBudget
```
