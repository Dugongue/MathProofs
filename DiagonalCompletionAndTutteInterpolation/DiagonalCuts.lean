import DiagonalSharpness

/-!
# Diagonal rank and balanced cuts

A disjoint submatrix is unaffected by diagonal changes. Every square matrix of positive
size has a singular diagonal completion. A disjoint submatrix of a matrix of order 2n
can be replaced by a balanced cut of at least the same rank.
-/

open Finset Function Matrix

namespace DiagonalRank

variable {F : Type*} [Field F] {N : ℕ}

theorem cut_rank_le_completion (A : Matrix (Fin N) (Fin N) F) (I J : Finset (Fin N))
    (hIJ : Disjoint I J) (d : Fin N → F) :
    (cut A I J).rank ≤ (A + Matrix.diagonal d).rank := by
  have heq : cut (A + Matrix.diagonal d) I J = cut A I J := by
    ext i j
    have hne : i.val ≠ j.val := by
      intro he
      exact Finset.disjoint_left.mp hIJ i.property (he ▸ j.property)
    change A i.val j.val + Matrix.diagonal d i.val j.val = A i.val j.val
    rw [Matrix.diagonal_apply_ne _ hne, add_zero]
  rw [← heq]
  exact Matrix.rank_submatrix_le _ _ _

theorem exists_completion_rank_le_pred (A : Matrix (Fin N) (Fin N) F) (hN : 0 < N) :
    ∃ d : Fin N → F, (A + Matrix.diagonal d).rank ≤ N - 1 := by
  let d : Fin N → F := fun i => -(∑ j, A i j)
  let B : Matrix (Fin N) (Fin 1) F := Matrix.of fun _ _ => 1
  have hAB : (A + Matrix.diagonal d) * B = 0 := by
    ext i j
    simp [Matrix.mul_apply, B, d, Matrix.diagonal_apply, Finset.sum_add_distrib]
  let f : Fin 1 → Fin N := fun _ => ⟨0, hN⟩
  have hB : B.submatrix f id = 1 := by
    ext i j
    rw [Subsingleton.elim j i, Matrix.one_apply_eq]
    rfl
  have h₁ := Matrix.rank_submatrix_le B f id
  rw [hB, Matrix.rank_one, Fintype.card_fin] at h₁
  have h₂ := Matrix.rank_add_rank_le_card_of_mul_eq_zero hAB
  rw [Fintype.card_fin] at h₂
  exact ⟨d, by omega⟩

private theorem select_rows {M C : Type*} [Fintype M] [Fintype C]
    (A : Matrix M C F) (k : ℕ) (hk : k = A.rank) :
    ∃ f : Fin k ↪ M, (A.submatrix f id).rank = k := by
  classical
  obtain ⟨P, a, ha, hspan, hlin⟩ := exists_linearIndependent' F A.row
  let : Fintype P := Fintype.ofInjective a ha
  have hcard : Fintype.card P = k := by
    rw [hk, Matrix.rank_eq_finrank_span_row, ← hspan, finrank_span_eq_card hlin]
  let e := (Fintype.equivFinOfCardEq hcard).symm
  let f : Fin k ↪ M := e.toEmbedding.trans ⟨a, ha⟩
  refine ⟨f, ?_⟩
  have hrow : LinearIndependent F (A.submatrix f id).row := hlin.comp e e.injective
  simpa only [Fintype.card_fin] using hrow.rank_matrix

private theorem select_square {M C : Type*} [Fintype M] [Fintype C]
    (A : Matrix M C F) :
    ∃ f : Fin A.rank ↪ M, ∃ g : Fin A.rank ↪ C, (A.submatrix f g).rank = A.rank := by
  obtain ⟨f, hf⟩ := select_rows A A.rank rfl
  let X := A.submatrix f id
  obtain ⟨g, hg⟩ := select_rows Xᵀ A.rank (by rw [Matrix.rank_transpose]; exact hf.symm)
  refine ⟨f, g, ?_⟩
  rw [← Matrix.rank_transpose]
  exact hg

theorem exists_balanced_cut_ge (n : ℕ) (A : Matrix (Fin (2*n)) (Fin (2*n)) F)
    (I J : Finset (Fin (2*n))) (hIJ : Disjoint I J) :
    ∃ S : Finset (Fin (2*n)), S.card = n ∧ (cut A I J).rank ≤ (cut A S Sᶜ).rank := by
  classical
  let X := cut A I J
  obtain ⟨f, g, hfg⟩ := select_square X
  let φ : Fin X.rank ↪ Fin (2*n) := f.trans ⟨Subtype.val, Subtype.val_injective⟩
  let ψ : Fin X.rank ↪ Fin (2*n) := g.trans ⟨Subtype.val, Subtype.val_injective⟩
  let I' := univ.map φ
  let J' := univ.map ψ
  have hI' : I' ⊆ I := by
    intro i hi
    obtain ⟨j, _, rfl⟩ := Finset.mem_map.mp hi
    exact (f j).property
  have hJ' : J' ⊆ J := by
    intro i hi
    obtain ⟨j, _, rfl⟩ := Finset.mem_map.mp hi
    exact (g j).property
  have hd' : Disjoint I' J' := Finset.disjoint_left.mpr fun _ hi hj =>
    (Finset.disjoint_left.mp hIJ (hI' hi) (hJ' hj))
  have hIcard : I'.card = X.rank := by simp [I']
  have hJcard : J'.card = X.rank := by simp [J']
  have hsum := Finset.card_le_univ (I' ∪ J')
  rw [Finset.card_union_of_disjoint hd', hIcard, hJcard, Fintype.card_fin] at hsum
  have hr : X.rank ≤ n := by omega
  have hJcompl : n ≤ J'ᶜ.card := by
    rw [Finset.card_compl, Fintype.card_fin, hJcard]
    omega
  have hdisj : I' ⊆ J'ᶜ := by
    intro i hi
    exact mem_compl.mpr fun hj => Finset.disjoint_left.mp hd' hi hj
  obtain ⟨S, hIS, hSC, hS⟩ := Finset.exists_subsuperset_card_eq hdisj
    (hIcard.trans_le hr) hJcompl
  let f' : Fin X.rank → {x // x ∈ S} := fun i =>
    ⟨φ i, hIS (Finset.mem_map.mpr ⟨i, mem_univ _, rfl⟩)⟩
  let g' : Fin X.rank → {x // x ∈ Sᶜ} := fun j =>
    ⟨ψ j, mem_compl.mpr fun hj => (mem_compl.mp (hSC hj))
      (Finset.mem_map.mpr ⟨j, mem_univ _, rfl⟩)⟩
  have hk := Matrix.rank_submatrix_le (cut A S Sᶜ) f' g'
  change (X.submatrix f g).rank ≤ (cut A S Sᶜ).rank at hk
  rw [hfg] at hk
  exact ⟨S, hS, hk⟩

/-- A completion of rank at most twice the disjoint rank yields the balanced cut in
Helfgott's question, with the sharper rank threshold. -/
theorem exists_balanced_cut_ge_half_defect (n k : ℕ)
    (A : Matrix (Fin (2*n)) (Fin (2*n)) F)
    (h : ∀ d : Fin (2*n) → F, 2*n-k ≤ (A + Matrix.diagonal d).rank)
    (hD : ∃ (I J : Finset (Fin (2*n))) (d : Fin (2*n) → F),
      Disjoint I J ∧ (A + Matrix.diagonal d).rank ≤ 2*(cut A I J).rank) :
    ∃ S : Finset (Fin (2*n)), S.card = n ∧ n-k/2 ≤ (cut A S Sᶜ).rank := by
  obtain ⟨I, J, d, hIJ, hd⟩ := hD
  obtain ⟨S, hS, hcut⟩ := exists_balanced_cut_ge n A I J hIJ
  have hlow := h d
  exact ⟨S, hS, by omega⟩

end DiagonalRank
