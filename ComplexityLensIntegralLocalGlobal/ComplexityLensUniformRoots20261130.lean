import Mathlib.Data.Matrix.Mul

open scoped Matrix

namespace ComplexityLens.UniformRoots

/-- Incidence in all two-pair tetrads determines the physical pair. -/
theorem tetrad_incidence_iff {I J : Type*}
    (third : ∀ i j : I, i ≠ j → ∃ k : I, k ≠ i ∧ k ≠ j)
    (x y : I × J) :
    (∀ a b : I, a ≠ b → (x.1 = a ∨ x.1 = b ↔ y.1 = a ∨ y.1 = b)) ↔
      x.1 = y.1 := by
  constructor
  · intro h
    by_contra hne
    obtain ⟨k, hkx, hky⟩ := third x.1 y.1 hne
    have hy := (h x.1 k hkx.symm).mp (Or.inl rfl)
    exact hy.elim (fun hx => hne hx.symm) (fun hh => hky hh.symm)
  · intro h a b _
    rw [h]

/-- A diagonal shear between two zero-diagonal graph charts is trivial. -/
theorem zero_diagonal_shear_rigid {I R : Type*} [Fintype I]
    [DecidableEq I] [Semiring R] (A B : Matrix I I R) (d : I → R)
    (hA : ∀ i, A i i = 0) (hB : ∀ i, B i i = 0)
    (h : ∀ u, A *ᵥ u = B *ᵥ u + (fun i => d i * u i)) :
    A = B ∧ ∀ i, d i = 0 := by
  have hd (i : I) : d i = 0 := by
    have hi := congrFun (h (Pi.single i 1)) i
    simpa [Matrix.mulVec_single_one, Matrix.col, hA, hB] using hi.symm
  refine ⟨?_, hd⟩
  ext i j
  have hij := congrFun (h (Pi.single j 1)) i
  simpa [Matrix.mulVec_single_one, Matrix.col, hd] using hij

end ComplexityLens.UniformRoots

#print axioms ComplexityLens.UniformRoots.tetrad_incidence_iff
#print axioms ComplexityLens.UniformRoots.zero_diagonal_shear_rigid
