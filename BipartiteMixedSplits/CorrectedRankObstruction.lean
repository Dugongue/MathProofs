import MaskMarkedEdges

/-!
# A constant obstruction extracted from a rank-preserving correction

A maximum exterior principal minor yields a disjoint marked matching.
Reusing this matching after adjoining two internal vertices shows that
some nonsingular constant exterior principal block cannot be extended
to those two vertices in the constant correction.
-/

open Finset Matrix MvPolynomial

namespace MatchingRank

variable {n F : Type*} [Fintype n] [DecidableEq n] [Field F]

private noncomputable def splitIndex (X : Finset n) : (↥X ⊕ ↥Xᶜ) ≃ n :=
  (Equiv.sumCongr (Equiv.refl ↥X)
    (Equiv.subtypeEquivRight (fun _ => Finset.mem_compl : ∀ a : n, a ∈ Xᶜ ↔ a ∉ X))).trans
    (Equiv.sumCompl (fun a : n => a ∈ X))

/-- Given a rank-preserving constant correction on a block, every distinct
internal vertex pair has a nonsingular constant exterior minor that becomes
singular after adjoining that pair in the corrected constant matrix. -/
theorem exists_constant_principal_obstruction_of_corrected_rank
    (A K : Matrix n n F)
    (hdA : ∀ a, A a a = 0) (hsA : ∀ a b, A a b = -A b a)
    (hdK : ∀ a, K a a = 0) (hsK : ∀ a b, K a b = -K b a)
    (es : List (n × n)) (X : Finset n)
    (hOff : ∀ a b, ¬(a ∈ X ∧ b ∈ X) → K a b = A a b)
    (hr :
      let G := mixedFractionMatrix A es
      let θ : F →+* FractionRing (MvPolynomial (EdgeVariables es) F) :=
        (algebraMap (MvPolynomial (EdgeVariables es) F)
          (FractionRing (MvPolynomial (EdgeVariables es) F))).comp C
      (Matrix.fromBlocks ((principal K X).map θ)
        (G.submatrix (Subtype.val : ↥X → n) (Subtype.val : ↥Xᶜ → n))
        (G.submatrix (Subtype.val : ↥Xᶜ → n) (Subtype.val : ↥X → n))
        (principal G Xᶜ)).rank = (principal G Xᶜ).rank)
    (x y : n) (hx : x ∈ X) (hy : y ∈ X) (hxy : x ≠ y) :
    ∃ B : Finset n, B ⊆ Xᶜ ∧ (principal A B).det ≠ 0 ∧
      (principal K (insert x (insert y B))).det = 0 := by
  classical
  let G := mixedFractionMatrix A es
  let W := principal G Xᶜ
  let adj := maskInternalMark X
  let ms := es.map adj
  let er := edgeVariablesMapEquiv adj es
  let P := MvPolynomial (EdgeVariables es) F
  let L := FractionRing P
  let φ : MvPolynomial (EdgeVariables ms) F →+* FractionRing (MvPolynomial (EdgeVariables es) F) :=
    (algebraMap (MvPolynomial (EdgeVariables es) F)
      (FractionRing (MvPolynomial (EdgeVariables es) F))).comp (MvPolynomial.rename er).toRingHom
  let θ : F →+* FractionRing (MvPolynomial (EdgeVariables es) F) :=
    (algebraMap (MvPolynomial (EdgeVariables es) F)
      (FractionRing (MvPolynomial (EdgeVariables es) F))).comp C
  let Q := φ.mapMatrix (mixedEdgeMatrix K ms)
  have hφ : Function.Injective φ :=
    (IsFractionRing.injective (MvPolynomial (EdgeVariables es) F)
      (FractionRing (MvPolynomial (EdgeVariables es) F))).comp
      (MvPolynomial.rename_injective _ er.injective)
  have hQ (a b : n) : Q a b =
      if a ∈ X ∧ b ∈ X then θ (K a b) else G a b := by
    change algebraMap (MvPolynomial (EdgeVariables es) F) (FractionRing (MvPolynomial (EdgeVariables es) F))
      (MvPolynomial.rename er (mixedEdgeMatrix K ms a b)) = _
    rw [rename_mixedEdgeMatrix_mask_internal A K X es a b (hOff a b)]
    split <;> rfl
  let e := splitIndex X
  have hQr : Q.rank = W.rank := by
    have hRe : Q.submatrix e e = Matrix.fromBlocks ((principal K X).map θ)
        (G.submatrix (Subtype.val : ↥X → n) (Subtype.val : ↥Xᶜ → n))
        (G.submatrix (Subtype.val : ↥Xᶜ → n) (Subtype.val : ↥X → n)) W := by
      apply Matrix.ext
      rintro (i | i) (j | j)
      · change Q i.val j.val = θ (K i.val j.val)
        rw [hQ,if_pos ⟨i.property,j.property⟩]
      · change Q i.val j.val = G i.val j.val
        rw [hQ,if_neg (fun h => Finset.mem_compl.mp j.property h.2)]
      · change Q i.val j.val = G i.val j.val
        rw [hQ,if_neg (fun h => Finset.mem_compl.mp i.property h.1)]
      · change Q i.val j.val = G i.val j.val
        rw [hQ,if_neg (fun h => Finset.mem_compl.mp i.property h.1)]
    exact (Matrix.rank_submatrix Q e e).symm.trans (congrArg Matrix.rank hRe |>.trans hr)
  obtain ⟨s,_,hcard,hdet⟩ := exists_full_rank_principal_superset W
    (fun a b => mixed_fraction_matrix_skew A hsA es a.val b.val) ∅
    (by rw [Matrix.det_isEmpty]; exact one_ne_zero)
  let f : ↥Xᶜ ↪ n := ⟨Subtype.val,Subtype.val_injective⟩
  let Y := s.map f
  have hY : Y ⊆ Xᶜ := by
    intro a ha
    obtain ⟨w,_,rfl⟩ := Finset.mem_map.mp ha
    exact w.property
  let eY : ↥s ≃ ↥Y := Finset.equivMap f s
  have hYdet : (principal G Y).det ≠ 0 := by
    have heq : (principal G Y).submatrix eY eY = principal W s := by
      apply Matrix.ext
      intro i j
      rfl
    rwa [← heq, Matrix.det_submatrix_equiv_self] at hdet
  have hYcard : Y.card = W.rank := (Finset.card_map f).trans hcard
  have hdeletion := (mixed_fraction_det_iff_edgeDeletion A hdA hsA es Y).mp hYdet
  obtain ⟨M,hM,hdB⟩ := (edgeDeletion_iff_exists_markedMatching A es Y).mp hdeletion
  let U := M.biUnion markedEndpoints
  let B := Y \ U
  let Y₂ := insert x (insert y Y)
  have hU : U ⊆ Y := by
    intro a ha
    obtain ⟨p,hp,ha⟩ := Finset.mem_biUnion.mp ha
    exact (hM.1 p hp).2.2 ha
  have hxY : x ∉ Y := fun h => Finset.mem_compl.mp (hY h) hx
  have hyY : y ∉ Y := fun h => Finset.mem_compl.mp (hY h) hy
  refine ⟨B,(Finset.sdiff_subset).trans hY,hdB,?_⟩
  by_contra hbad
  have hm : IsMarkedMatching ms Y₂ M := by
    refine ⟨?_,hM.2⟩
    intro p hp
    obtain ⟨hpes,hpne,hpsub⟩ := hM.1 p hp
    have hpout : p.1 ∉ X :=
      Finset.mem_compl.mp (hY (hpsub (Finset.mem_insert_self _ _)))
    have he : adj p = p := if_neg (fun h => hpout h.1)
    exact ⟨List.mem_map.mpr ⟨p,hpes,he⟩,hpne,
      hpsub.trans (fun _ h => Finset.mem_insert_of_mem (Finset.mem_insert_of_mem h))⟩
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
  have hD : EdgeDeletion K ms Y₂ :=
    (edgeDeletion_iff_exists_markedMatching K ms Y₂).mpr ⟨M,hm,heq.symm ▸ hbad⟩
  have hdet₂ := (mixed_edge_det_nonzero_iff K hdK hsK ms Y₂).mpr hD
  have hqdet : (principal Q Y₂).det ≠ 0 := by
    change (φ.mapMatrix (principal (mixedEdgeMatrix K ms) Y₂)).det ≠ 0
    rw [← RingHom.map_det]
    exact fun z => hdet₂ (hφ (z.trans (map_zero φ).symm))
  have hq := Matrix.rank_submatrix_le Q (Subtype.val : ↥Y₂ → n) (Subtype.val : ↥Y₂ → n)
  change (principal Q Y₂).rank ≤ Q.rank at hq
  rw [Matrix.rank_of_det_ne_zero hqdet,Fintype.card_coe,hQr,← hYcard] at hq
  rw [show Y₂.card = Y.card + 2 by
    rw [show Y₂ = insert x (insert y Y) from rfl,
      Finset.card_insert_of_notMem (by simp [hxy,hxY]),Finset.card_insert_of_notMem hyY]] at hq
  omega

end MatchingRank
