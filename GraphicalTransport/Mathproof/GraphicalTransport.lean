import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-!
# Support of a transporter between graphical matrix spaces

Two invertible factors carrying all edge units into a pattern of equal size
contain a pair of permutation matchings. Removing these leaves precisely
the support conditions imposed by inclusion of neighborhoods.
-/

namespace GraphicalTransport

variable {I J K : Type} [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J] [Field K]

private theorem matching (M : Matrix I I K) (h : M.det ≠ 0) :
    ∃ σ : Equiv.Perm I, ∀ i, M (σ i) i ≠ 0 := by
  classical
  by_contra! hn
  apply h
  rw [Matrix.det_apply]
  apply Finset.sum_eq_zero
  intro σ _
  obtain ⟨i, hi⟩ := hn σ
  rw [Finset.prod_eq_zero (f := fun j => M (σ j) j) (Finset.mem_univ i) hi, smul_zero]

theorem classify {I J K : Type} [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J] [Field K]
    (E F : Finset (I × J)) (hsize : E.card = F.card)
    (A : Matrix I I K) (B : Matrix J J K) (ha : A.det ≠ 0) (hb : B.det ≠ 0) :
    (∀ i j x y, (i, j) ∈ E → A x i * B y j ≠ 0 → (x, y) ∈ F) ↔
    ∃ (σ : Equiv.Perm I) (τ : Equiv.Perm J),
      (∀ i, A (σ i) i ≠ 0) ∧ (∀ j, B (τ j) j ≠ 0) ∧
      (∀ i j, (i, j) ∈ E ↔ (σ i, τ j) ∈ F) ∧
      (∀ i x, A (σ x) i ≠ 0 → ∀ j, (i, j) ∈ E → (x, j) ∈ E) ∧
      (∀ j y, B (τ y) j ≠ 0 → ∀ i, (i, j) ∈ E → (i, y) ∈ E) := by
  constructor
  · intro h
    obtain ⟨σ, hs⟩ := matching A ha
    obtain ⟨τ, ht⟩ := matching B hb
    let e := (Equiv.prodCongr σ τ).toEmbedding
    have sub : E.map e ⊆ F := by
      intro z hz
      obtain ⟨⟨i, j⟩, hij, rfl⟩ := Finset.mem_map.mp hz
      exact h i j (σ i) (τ j) hij (mul_ne_zero (hs i) (ht j))
    have eq : E.map e = F := Finset.eq_of_subset_of_card_le sub (by rw [Finset.card_map, hsize])
    have iso : ∀ i j, (i, j) ∈ E ↔ (σ i, τ j) ∈ F := by
      intro i j
      rw [← eq]
      change (i, j) ∈ E ↔ e (i, j) ∈ E.map e
      constructor
      · intro h
        exact Finset.mem_map.mpr ⟨_, h, rfl⟩
      · intro h
        obtain ⟨z, hz, he⟩ := Finset.mem_map.mp h
        rwa [← e.injective he]
    refine ⟨σ, τ, hs, ht, iso, ?_, ?_⟩
    · intro i x hx j hij
      exact (iso x j).mpr (h i j _ _ hij (mul_ne_zero hx (ht j)))
    · intro j y hy i hij
      exact (iso i y).mpr (h i j _ _ hij (mul_ne_zero (hs i) hy))
  · rintro ⟨σ, τ, _, _, iso, left, right⟩ i j x y hij hxy
    obtain ⟨u, rfl⟩ := σ.surjective x
    obtain ⟨v, rfl⟩ := τ.surjective y
    exact (iso u v).mp (right j v (right_ne_zero_of_mul hxy) u
      (left i u (left_ne_zero_of_mul hxy) j hij))

end GraphicalTransport
