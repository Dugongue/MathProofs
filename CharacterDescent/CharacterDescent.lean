import Mathlib.FieldTheory.Galois.Basic

namespace CharacterDescent

/-- A nonzero eigenvector descends to an intermediate field exactly when
its scalar multiplier is trivial on the fixing subgroup. -/
theorem eigenvector_mem_iff {K L : Type*} [Field K] [Field L] [Algebra K L]
    [FiniteDimensional K L] [IsGalois K L] (E : IntermediateField K L)
    (x : L) (hx : x ≠ 0) (c : (L ≃ₐ[K] L) → L)
    (hc : ∀ g, g x = c g * x) :
    x ∈ E ↔ ∀ g ∈ E.fixingSubgroup, c g = 1 := by
  have hfixed : x ∈ E ↔ ∀ g ∈ E.fixingSubgroup, g x = x := by
    calc
      x ∈ E ↔ x ∈ IntermediateField.fixedField E.fixingSubgroup := by
        rw [IsGalois.fixedField_fixingSubgroup]
      _ ↔ _ := IntermediateField.mem_fixedField_iff _ _
  rw [hfixed]
  constructor
  · intro h g hg
    have hmul : c g * x = 1 * x := by rw [← hc, h g hg, one_mul]
    exact mul_right_cancel₀ hx hmul
  · intro h g hg
    rw [hc, h g hg, one_mul]

end CharacterDescent
