import BipartiteMixedRankSplit

/-!
# A constant leaf forces a series partner in a saturated mixed graph

Adjoining a nonzero constant edge incident to a leaf preserves nonsingularity
after adjoining its two endpoints. The surviving exterior marked matching
therefore witnesses a two-unit principal rank drop.
-/

open Finset Matrix MvPolynomial

namespace MatchingRank

variable {F : Type*} [Field F]

private theorem paired_det_of_leaf
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (A : Matrix (Fin 2 ⊕ ι) (Fin 2 ⊕ ι) F)
    (hd : ∀ u, A u u = 0) (hs : ∀ u v, A u v = -A v u)
    (hrow : ∀ j : ι, A (Sum.inl 1) (Sum.inr j) = 0)
    (hbot : A.toBlocks₂₂.det ≠ 0) (hxy : A (Sum.inl 0) (Sum.inl 1) ≠ 0) :
    A.det ≠ 0 := by
  let B := Matrix.fromBlocks (0 : Matrix (Fin 2) (Fin 2) F)
    A.toBlocks₁₂ A.toBlocks₂₁ A.toBlocks₂₂
  have hdB (i : Fin 2 ⊕ ι) : B i i = 0 := by
    rcases i with (i | i)
    · rfl
    · exact hd (Sum.inr i)
  have hsB (i j : Fin 2 ⊕ ι) : B i j = -B j i := by
    rcases i with (i | i) <;> rcases j with (j | j)
    · change (0 : F) = -0
      simp
    · exact hs _ _
    · exact hs _ _
    · exact hs _ _
  have hzero (j : Fin 2 ⊕ ι) : B (Sum.inl 1) j = 0 := by
    rcases j with (j | j)
    · rfl
    · exact hrow j
  have hds : B.det = 0 := Matrix.det_eq_zero_of_row_eq_zero (Sum.inl 1) hzero
  have hlu : B.rank < Fintype.card (Fin 2 ⊕ ι) :=
    lt_of_le_of_ne (Matrix.rank_le_card_width B)
      (fun he => det_ne_zero_of_rank_card B he hds)
  have heB := even_rank_of_alternating B hdB hsB
  have heC := even_rank_of_alternating A.toBlocks₂₂
    (fun i => hd (Sum.inr i)) (fun i j => hs (Sum.inr i) (Sum.inr j))
  rw [Matrix.rank_of_det_ne_zero hbot] at heC
  have hdef : B.rank + 1 < Fintype.card (Fin 2 ⊕ ι) := by
    obtain ⟨a,ha⟩ := heB
    obtain ⟨b,hb⟩ := heC
    rw [Fintype.card_sum,Fintype.card_fin] at hlu ⊢
    omega
  let t := A (Sum.inl 0) (Sum.inl 1)
  have he := det_edge_of_rank_defect_two B hdef t
  have hA₁₁ : A.toBlocks₁₁ = t • (!![0,1;-1,0] : Matrix (Fin 2) (Fin 2) F) := by
    apply Matrix.ext
    intro i j
    fin_cases i <;> fin_cases j
    · change A (Sum.inl 0) (Sum.inl 0) = t * 0
      rw [hd,mul_zero]
    · change A (Sum.inl 0) (Sum.inl 1) = t * 1
      rw [mul_one]
    · change A (Sum.inl 1) (Sum.inl 0) = t * (-1)
      rw [mul_neg,mul_one]
      exact hs _ _
    · change A (Sum.inl 1) (Sum.inl 1) = t * 0
      rw [hd,mul_zero]
  change (Matrix.fromBlocks (0 + t • !![0,1;-1,0])
    A.toBlocks₁₂ A.toBlocks₂₁ A.toBlocks₂₂).det = t^2*A.toBlocks₂₂.det at he
  rw [zero_add,← hA₁₁,Matrix.fromBlocks_toBlocks] at he
  rw [he]
  exact mul_ne_zero (pow_ne_zero _ hxy) hbot

variable {n : Type*} [Fintype n] [DecidableEq n]

omit [Fintype n] in
/-- A nonsingular principal block extends across a disjoint nonzero
constant leaf and its neighbor. -/
theorem principal_det_ne_zero_insert_constant_leaf
    (A : Matrix n n F)
    (hd : ∀ u, A u u = 0) (hs : ∀ u v, A u v = -A v u)
    (x y : n) (hxy : x ≠ y)
    (hrow : ∀ z : n, z ≠ x → A y z = 0) (hedge : A x y ≠ 0)
    (B : Finset n) (hxB : x ∉ B) (hyB : y ∉ B)
    (hB : (principal A B).det ≠ 0) :
    (principal A (insert x (insert y B))).det ≠ 0 := by
  classical
  let Y := insert x (insert y B)
  have hxY : x ∈ Y := Finset.mem_insert_self _ _
  have hyY : y ∈ Y := Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)
  have hrem : (Y.erase x).erase y = B := by simp [Y,hxy,hxB,hyB]
  let re : ↥B ≃ ↥((Y.erase x).erase y) :=
    Equiv.subtypeEquivRight (fun _ => by rw [hrem])
  let e : (Fin 2 ⊕ ↥B) ≃ ↥Y :=
    (Equiv.sumCongr (Equiv.refl _) re).trans (endpointEquiv Y x y hxY hyY hxy)
  have he₀ : (e (Sum.inl 0)).val = x := endpointEquiv_zero Y x y hxY hyY hxy
  have he₁ : (e (Sum.inl 1)).val = y := endpointEquiv_one Y x y hxY hyY hxy
  have heB (i : ↥B) : (e (Sum.inr i)).val = i.val :=
    endpointEquiv_inr Y x y hxY hyY hxy (re i)
  let H := (principal A Y).submatrix e e
  have hbottom : H.toBlocks₂₂ = principal A B := by
    ext i j
    change A (e (Sum.inr i)).val (e (Sum.inr j)).val = A i.val j.val
    rw [heB,heB]
  have hrow' (i : ↥B) : H (Sum.inl 1) (Sum.inr i) = 0 := by
    change A (e (Sum.inl 1)).val (e (Sum.inr i)).val = 0
    rw [he₁,heB]
    exact hrow i.val (fun h => hxB (h ▸ i.property))
  have ht : H (Sum.inl 0) (Sum.inl 1) ≠ 0 := by
    change A (e (Sum.inl 0)).val (e (Sum.inl 1)).val ≠ 0
    rwa [he₀,he₁]
  have hdet := paired_det_of_leaf H (fun i => hd _) (fun i j => hs _ _) hrow'
    (by rwa [hbottom]) ht
  change ((principal A Y).submatrix e e).det ≠ 0 at hdet
  rwa [Matrix.det_submatrix_equiv_self] at hdet

/-- In any marked alternating graph, deleting a nonzero constant leaf edge's
two endpoints lowers the principal rank by at least two. -/
theorem principal_rank_drop_of_constant_leaf
    (A : Matrix n n F)
    (hd : ∀ u, A u u = 0) (hs : ∀ u v, A u v = -A v u)
    (es : List (n × n)) (x y : n) (hxy : x ≠ y)
    (hrow : ∀ z : n, z ≠ x → A y z = 0) (hedge : A x y ≠ 0) :
    (principal (mixedFractionMatrix A es) ({x,y} : Finset n)ᶜ).rank + 2 ≤
      (mixedFractionMatrix A es).rank := by
  classical
  let G := mixedFractionMatrix A es
  let X := ({x,y} : Finset n)ᶜ
  let W := principal G X
  obtain ⟨s,_,hcard,hdet⟩ := exists_full_rank_principal_superset W
    (fun a b => mixed_fraction_matrix_skew A hs es a.val b.val) ∅
    (by rw [Matrix.det_isEmpty]; exact one_ne_zero)
  let f : ↥X ↪ n := ⟨Subtype.val,Subtype.val_injective⟩
  let Y := s.map f
  have hY : Y ⊆ X := by
    intro a ha
    obtain ⟨w,_,rfl⟩ := Finset.mem_map.mp ha
    exact w.property
  let e : ↥s ≃ ↥Y := Finset.equivMap f s
  have hYdet : (principal G Y).det ≠ 0 := by
    have he : (principal G Y).submatrix e e = principal W s := by
      apply Matrix.ext
      intro i j
      rfl
    rwa [← he,Matrix.det_submatrix_equiv_self] at hdet
  have hxY : x ∉ Y := fun ha => Finset.mem_compl.mp (hY ha) (by simp)
  have hyY : y ∉ Y := fun ha => Finset.mem_compl.mp (hY ha) (by simp)
  obtain ⟨M,hM,hdB⟩ := (edgeDeletion_iff_exists_markedMatching A es Y).mp
    ((mixed_fraction_det_iff_edgeDeletion A hd hs es Y).mp hYdet)
  let U := M.biUnion markedEndpoints
  let B := Y \ U
  let Y₂ := insert x (insert y Y)
  have hU : U ⊆ Y := by
    intro a ha
    obtain ⟨p,hp,ha⟩ := Finset.mem_biUnion.mp ha
    exact (hM.1 p hp).2.2 ha
  have hxU : x ∉ U := fun h => hxY (hU h)
  have hyU : y ∉ U := fun h => hyY (hU h)
  have heq : Y₂ \ U = insert x (insert y B) := by
    ext a
    by_cases hax : a = x
    · subst a
      simp [Y₂,hxU]
    by_cases hay : a = y
    · subst a
      simp [Y₂,hyU]
    simp [Y₂,B,hax,hay]
  have hm : IsMarkedMatching es Y₂ M := by
    constructor
    · intro p hp
      obtain ⟨hpes,hpne,hpsub⟩ := hM.1 p hp
      exact ⟨hpes,hpne,hpsub.trans
        (fun _ h => Finset.mem_insert_of_mem (Finset.mem_insert_of_mem h))⟩
    · exact hM.2
  have hB := principal_det_ne_zero_insert_constant_leaf A hd hs x y hxy hrow hedge
    B (fun h => hxY (Finset.mem_sdiff.mp h).1) (fun h => hyY (Finset.mem_sdiff.mp h).1) hdB
  have hD := (edgeDeletion_iff_exists_markedMatching A es Y₂).mpr
    ⟨M,hm,heq.symm ▸ hB⟩
  have hdY₂ := (mixed_fraction_det_iff_edgeDeletion A hd hs es Y₂).mpr hD
  have hr := Matrix.rank_submatrix_le G (Subtype.val : ↥Y₂ → n) (Subtype.val : ↥Y₂ → n)
  change (principal G Y₂).rank ≤ G.rank at hr
  rw [Matrix.rank_of_det_ne_zero hdY₂,Fintype.card_coe,
    show Y₂.card = W.rank + 2 by
      rw [show Y₂ = insert x (insert y Y) from rfl,
        Finset.card_insert_of_notMem (by simp [hxy,hxY]),Finset.card_insert_of_notMem hyY,
        show Y.card = W.rank from (Finset.card_map f).trans hcard]] at hr
  exact hr

end MatchingRank
