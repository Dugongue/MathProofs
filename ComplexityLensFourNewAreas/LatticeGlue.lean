import Mathlib.Algebra.Group.Subgroup.Basic

namespace ComplexityLensLatticeGlue

/-! A coordinate swap in the discriminant glue is legal exactly when
    the corresponding coordinate projection preserves the code. -/

theorem preservesPartialSwapIff
    {V : Type*} [AddCommGroup V] (C : AddSubgroup V) (P : V →+ V) :
    (∀ x ∈ C, ∀ y ∈ C, x + P (y - x) ∈ C ∧ y - P (y - x) ∈ C) ↔
      (∀ z ∈ C, P z ∈ C) := by
  constructor
  · intro h z hz
    have h₀ := (h 0 C.zero_mem z hz).1
    simpa only [sub_zero, zero_add] using h₀
  · intro h x hx y hy
    have hp := h (y - x) (C.sub_mem hy hx)
    exact ⟨C.add_mem hx hp, C.sub_mem hy hp⟩

end ComplexityLensLatticeGlue
