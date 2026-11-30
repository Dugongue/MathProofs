import Mathlib.Algebra.Group.Subgroup.Lattice
import Mathlib.Tactic.Abel

namespace TernaryTensorSliceTransport

theorem correctionSumIff {A : Type*} [AddCommGroup A]
    (D₁ D₂ D₃ : AddSubgroup A) (b : A) :
    b ∈ D₁ ⊔ D₂ ⊔ D₃ ↔
      ∃ x ∈ D₁, ∃ y ∈ D₂, ∃ z ∈ D₃, b + x + y + z = 0 := by
  constructor
  · intro hb
    have hn := (D₁ ⊔ D₂ ⊔ D₃).neg_mem hb
    obtain ⟨u, hu, z, hz, h⟩ := AddSubgroup.mem_sup.mp hn
    obtain ⟨x, hx, y, hy, rfl⟩ := AddSubgroup.mem_sup.mp hu
    refine ⟨x, hx, y, hy, z, hz, ?_⟩
    calc
      b + x + y + z = b + (x + y + z) := by abel
      _ = 0 := by rw [h, add_neg_cancel]
  · rintro ⟨x, hx, y, hy, z, hz, h⟩
    have hxy : x + y ∈ D₁ ⊔ D₂ := AddSubgroup.mem_sup.mpr ⟨x, hx, y, hy, rfl⟩
    have hxyz : x + y + z ∈ D₁ ⊔ D₂ ⊔ D₃ :=
      AddSubgroup.mem_sup.mpr ⟨x + y, hxy, z, hz, rfl⟩
    have hb : b = -(x + y + z) := by
      calc
        b = (b + x + y + z) - (x + y + z) := by abel
        _ = -(x + y + z) := by rw [h, zero_sub]
    rw [hb]
    exact (D₁ ⊔ D₂ ⊔ D₃).neg_mem hxyz

theorem pairedContribution {A : Type*} [AddCommGroup A]
    (twoZero : ∀ x : A, x + x = 0) (base core repeated : A) :
    base + core + (repeated + repeated) = base + core := by
  rw [twoZero repeated, add_zero]

end TernaryTensorSliceTransport
