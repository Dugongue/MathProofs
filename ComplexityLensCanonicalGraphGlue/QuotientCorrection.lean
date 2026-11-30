import Mathlib.Algebra.Group.Subgroup.Basic

namespace ComplexityLensCanonicalGraphGlue

/-! Comparing subgroups above a fixed kernel is exact in the quotient. -/

theorem equalIffMutualCorrection
    {V : Type*} [AddCommGroup V] (U X Y : AddSubgroup V)
    (hux : U ≤ X) (huy : U ≤ Y) :
    X = Y ↔
      (∀ x ∈ X, ∃ y ∈ Y, x - y ∈ U) ∧
      (∀ y ∈ Y, ∃ x ∈ X, y - x ∈ U) := by
  constructor
  · rintro rfl
    exact ⟨fun x hx => ⟨x, hx, by simp⟩, fun y hy => ⟨y, hy, by simp⟩⟩
  · rintro ⟨hxy, hyx⟩
    apply le_antisymm
    · intro x hx
      obtain ⟨y, hy, hc⟩ := hxy x hx
      simpa only [sub_add_cancel] using Y.add_mem (huy hc) hy
    · intro y hy
      obtain ⟨x, hx, hc⟩ := hyx y hy
      simpa only [sub_add_cancel] using X.add_mem (hux hc) hx

end ComplexityLensCanonicalGraphGlue
