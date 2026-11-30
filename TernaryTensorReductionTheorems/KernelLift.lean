import Mathlib.Algebra.Group.Subgroup.Ker

namespace TernaryTensorReductionTheorems

theorem kernelCorrectionDecomposition {G H : Type*} [Group G] [Group H]
    (π : G →* H) (L : Subgroup G) (g : G)
    (hg : π g ∈ L.map π) :
    ∃ k ∈ π.ker, ∃ l ∈ L, g = k * l := by
  obtain ⟨l, hl, he⟩ := hg
  refine ⟨g * l⁻¹, ?_, l, hl, ?_⟩
  · change π (g * l⁻¹) = 1
    simp [he]
  · simp [mul_assoc]

end TernaryTensorReductionTheorems
