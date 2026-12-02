import Mathlib.Tactic.Group
import Mathlib.Algebra.Group.Subgroup.Defs

theorem transporter_coset_fixed_iff_cocycle_trivial
    {G I : Type*} [Group G] (H : Subgroup G) (act : I → G →* G) (x : G) :
    (∃ y : G, (∃ h ∈ H, y = x * h) ∧ ∀ i, act i y = y) ↔
      ∃ b ∈ H, ∀ i, x⁻¹ * act i x = b⁻¹ * act i b := by
  constructor
  · rintro ⟨y, ⟨h, hh, rfl⟩, fixed⟩
    refine ⟨h⁻¹, H.inv_mem hh, fun i => ?_⟩
    have eq := fixed i
    rw [map_mul] at eq
    have image : act i x = x * h * (act i h)⁻¹ := by
      calc
        act i x = act i x * act i h * (act i h)⁻¹ := by group
        _ = _ := by rw [eq]
    rw [image, map_inv]
    group
  · rintro ⟨b, hb, coboundary⟩
    refine ⟨x * b⁻¹, ⟨b⁻¹, H.inv_mem hb, rfl⟩, fun i => ?_⟩
    have image : act i x = x * (b⁻¹ * act i b) := by
      calc
        act i x = x * (x⁻¹ * act i x) := by group
        _ = _ := by rw [coboundary i]
    rw [map_mul, map_inv, image]
    group
