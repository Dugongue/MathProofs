import Mathlib.Algebra.Group.Subgroup.Ker

/-- A lift with neutral character identifies the fibre's character values with
the character values on the kernel. -/
theorem lens_neutral_lift {G H D : Type*} [Group G] [Group H] [Group D]
    (ρ : G →* H) (χ : G →* D) (h : H) (x : G) (hx : ρ x = h) (hc : χ x = 1) :
    χ '' {g : G | ρ g = h} = χ '' (ρ.ker : Set G) := by
  ext d
  constructor
  · rintro ⟨g, hg, rfl⟩
    refine ⟨g * x⁻¹, ?_, ?_⟩
    · change ρ (g * x⁻¹) = 1
      simp [show ρ g = h from hg, hx]
    · simp [hc]
  · rintro ⟨g, hg, rfl⟩
    refine ⟨g * x, ?_, ?_⟩
    · change ρ (g * x) = h
      simp [show ρ g = 1 from hg, hx]
    · simp [hc]