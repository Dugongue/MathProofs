import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Algebra.Ring.Units

noncomputable def brauerProfile {G R : Type*} [Group G] [CommRing R]
    (H : Subgroup G) (χ : H →* Rˣ) (x : G) : R := by
  classical
  exact if hx : x ∈ H then ↑((χ ⟨x, hx⟩)⁻¹) else 0

theorem brauerProfile_graph {G R : Type*} [Group G] [CommRing R] [Nontrivial R]
    (H : Subgroup G) (χ : H →* Rˣ) (g : G) (u : Rˣ) :
    (∀ x, brauerProfile H χ (g⁻¹ * x) = (u : R) * brauerProfile H χ x) ↔
    ∃ hg : g ∈ H, u = χ ⟨g, hg⟩ := by
  classical
  have hone : (⟨1, H.one_mem⟩ : H) = 1 := rfl
  have hp_one : brauerProfile H χ 1 = 1 := by simp [brauerProfile, H.one_mem, hone]
  constructor
  · intro h
    have he := h g
    rw [inv_mul_cancel, hp_one] at he
    have hg : g ∈ H := by
      by_contra hg
      simp [brauerProfile, hg] at he
    refine ⟨hg, Units.ext ?_⟩
    have he' : (1 : R) = (u : R) * ↑((χ ⟨g, hg⟩)⁻¹) := by
      simpa [brauerProfile, hg] using he
    calc
      (u : R) = ((u : R) * ↑((χ ⟨g, hg⟩)⁻¹)) * ↑(χ ⟨g, hg⟩) := by
        simp [mul_assoc]
      _ = ↑(χ ⟨g, hg⟩) := by rw [← he', one_mul]
  · rintro ⟨hg, rfl⟩ x
    by_cases hx : x ∈ H
    · have hy : g⁻¹ * x ∈ H := H.mul_mem (H.inv_mem hg) hx
      have hsub : (⟨g⁻¹ * x, hy⟩ : H) = (⟨g, hg⟩ : H)⁻¹ * ⟨x, hx⟩ := rfl
      simp [brauerProfile, hy, hx, hsub, mul_comm]
    · have hy : g⁻¹ * x ∉ H := by
        intro hy
        exact hx (by simpa [mul_assoc] using H.mul_mem hg hy)
      simp [brauerProfile, hx, hy]
