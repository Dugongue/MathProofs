import Mathlib

namespace OMA.S_mo_277106

abbrev R := MvPolynomial (Fin 8) ℤ
noncomputable def x (i : Fin 8) : R := MvPolynomial.X i
def Allowed (f : R) : Prop := ∃ i j : Fin 8, f = x i + x j ∨ f = -(x i + x j)

end OMA.S_mo_277106

open OMA.S_mo_277106

theorem OMA.solution : ∃ M : Matrix (Fin 2) (Fin 2) R,
    (∀ i j, Allowed (M i j)) ∧
      M.det = (x 0 + x 1) * (x 2 + x 3) + (x 4 + x 5) * (x 6 + x 7) := by
  refine ⟨!![x 0 + x 1, x 4 + x 5; -(x 6 + x 7), x 2 + x 3], ?_, ?_⟩
  · intro i j
    fin_cases i <;> fin_cases j
    · exact ⟨0, 1, Or.inl rfl⟩
    · exact ⟨4, 5, Or.inl rfl⟩
    · exact ⟨6, 7, Or.inr rfl⟩
    · exact ⟨2, 3, Or.inl rfl⟩
  · rw [Matrix.det_fin_two]
    simp <;> ring

#print axioms OMA.solution
