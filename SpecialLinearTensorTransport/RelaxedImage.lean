import Mathlib.Algebra.Group.Subgroup.Ker

namespace TensorTransport

/-- A relaxation can enlarge the fibres, provided every reported value comes
from the original group and the required generator lifts are retained. -/
theorem relaxedImage {G P D : Type*} [Group G] [Group P] [Group D]
    (π : G →* P) (δ : G →* D) (S : Set P) (R : Set D)
    (generate : ∀ g, π g ∈ Subgroup.closure S)
    (sound : ∀ r ∈ R, ∃ g, δ g = r)
    (kernel : ∀ g, π g = 1 → δ g ∈ R)
    (lift : ∀ s ∈ S, ∃ g, π g = s ∧ δ g ∈ R) :
    Subgroup.closure R = δ.range := by
  apply le_antisymm
  · exact (Subgroup.closure_le _).2 (fun r hr => sound r hr)
  · let L := (Subgroup.closure R).comap δ
    have h : Subgroup.closure S ≤ L.map π := by
      apply (Subgroup.closure_le _).2
      intro s hs
      obtain ⟨x, hx, hr⟩ := lift s hs
      exact ⟨x, Subgroup.subset_closure hr, hx⟩
    rintro _ ⟨g, rfl⟩
    obtain ⟨x, hx, he⟩ := Subgroup.mem_map.mp (h (generate g))
    have hz : π (x⁻¹ * g) = 1 := by rw [map_mul, map_inv, he, inv_mul_cancel]
    have ht : x⁻¹ * g ∈ L := Subgroup.subset_closure (kernel _ hz)
    have hg := L.mul_mem hx ht
    rw [mul_inv_cancel_left] at hg
    exact hg

end TensorTransport
