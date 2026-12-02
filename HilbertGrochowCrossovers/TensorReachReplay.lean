import TensorReach

open MvPolynomial

theorem tensor_reach_independent_restatement {σ R : Type*} [Fintype σ]
    [CommSemiring R] [IsDomain R] (f g : MvPolynomial σ R)
    (α β : σ →₀ ℕ) (h Q : ℕ) (hf : coeff α f ≠ 0) (hg : coeff β g ≠ 0)
    (hα : ∀ i, α i < h) (hβ : ∀ i, β i < h)
    (hQ : 2 * (Fintype.card σ * (h - 1)) + 2 < Q) :
    ∃ d : σ →₀ ℕ, coeff d (f * g) ≠ 0 ∧
      ∀ i, 2 ≤ Q - 1 - d i ∧ Q - 1 - d i < Q ∧ d i + (Q - 1 - d i) = Q - 1 :=
  TensorReach.exists_tensor_reach_shift f g α β h Q hf hg hα hβ hQ

#print axioms TensorReach.lowest_component_mul
#print axioms TensorReach.exists_low_product_coeff
#print axioms TensorReach.exists_product_coeff_in_box
#print axioms TensorReach.exists_tensor_reach_shift
#print axioms tensor_reach_independent_restatement
