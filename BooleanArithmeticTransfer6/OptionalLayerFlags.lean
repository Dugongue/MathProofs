import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Option

open scoped BigOperators

namespace OptionalLayerFlags

/-- Mandatory vertices carry a flag, while optional ones can also be absent. -/
theorem state_card {M D : Type*} [Fintype M] [Fintype D] [DecidableEq M] [DecidableEq D] :
    Fintype.card ((M → Bool) × (D → Option Bool)) = 2 ^ Fintype.card M * 3 ^ Fintype.card D := by
  simp

/-- Excluding flags on the root gives exactly the powerset of the root-deleted active set. -/
theorem root_excluded_flags {ι : Type*} [DecidableEq ι] (active : Finset ι) (r : ι) :
    active.powerset.filter (fun flags => r ∉ flags) = (active.erase r).powerset := by
  ext flags
  simp only [Finset.mem_filter, Finset.mem_powerset]
  constructor
  · rintro ⟨subset, no_root⟩ v hv
    exact Finset.mem_erase.mpr ⟨fun heq => no_root (heq ▸ hv), subset hv⟩
  · intro subset
    exact ⟨fun _ hv => (Finset.mem_erase.mp (subset hv)).2,
      fun hr => (Finset.mem_erase.mp (subset hr)).1 rfl⟩

end OptionalLayerFlags
