import VariableAvoidance
import SeriesRankDrop

/-!
# Constant correction for an odd series block

The rank-preserving top block is rational in each choice of maximal
exterior principal minor. Avoiding one endpoint of each marked edge in
turn descends the unique correction to the base field.
-/

open Finset Matrix MvPolynomial

namespace MatchingRank

variable {n F : Type*} [Fintype n] [DecidableEq n] [Field F]

private noncomputable def sectionIndex (X : Finset n) : (↥X ⊕ ↥Xᶜ) ≃ n :=
  (Equiv.sumCongr (Equiv.refl ↥X)
    (Equiv.subtypeEquivRight (fun _ => Finset.mem_compl : ∀ a : n, a ∈ Xᶜ ↔ a ∉ X))).trans
    (Equiv.sumCompl (fun a : n => a ∈ X))

private theorem sectionIndex_inl (X : Finset n) (a : ↥X) :
    sectionIndex X (Sum.inl a) = a.val := rfl

private theorem sectionIndex_inr (X : Finset n) (a : ↥Xᶜ) :
    sectionIndex X (Sum.inr a) = a.val := rfl

/-- An odd full series class with exterior rank equality has an alternating
base-field correction. Substituting that top block gives the exterior rank,
and subtracting it from the original top block gives size minus one. -/
theorem exists_base_field_correction_of_odd_series_class
    (A : Matrix n n F) (hd : ∀ a, A a a = 0) (hs : ∀ a b, A a b = -A b a)
    (es : List (n × n)) (x : n) (X : Finset n)
    (havoid : ∀ a, kernelCoordinate (mixedFractionMatrix A es) a ≠ 0)
    (hX : ∀ a, a ∈ X ↔ Quotient.mk (kernelSeriesSetoid (mixedFractionMatrix A es)) a =
      Quotient.mk (kernelSeriesSetoid (mixedFractionMatrix A es)) x)
    (hodd : Odd X.card)
    (hborder : ((mixedFractionMatrix A es).submatrix id (Subtype.val : ↥Xᶜ → n)).rank =
      (principal (mixedFractionMatrix A es) Xᶜ).rank) :
    ∃ D : Matrix ↥X ↥X F, (∀ i, D i i = 0) ∧ (∀ i j, D i j = -D j i) ∧
      (Matrix.fromBlocks
        (D.map ((algebraMap (MvPolynomial (EdgeVariables es) F) _).comp C))
        ((mixedFractionMatrix A es).submatrix (Subtype.val : ↥X → n) (Subtype.val : ↥Xᶜ → n))
        ((mixedFractionMatrix A es).submatrix (Subtype.val : ↥Xᶜ → n) (Subtype.val : ↥X → n))
        (principal (mixedFractionMatrix A es) Xᶜ)).rank =
        (principal (mixedFractionMatrix A es) Xᶜ).rank ∧
      (principal (mixedFractionMatrix A es) X -
        D.map ((algebraMap (MvPolynomial (EdgeVariables es) F) _).comp C)).rank = X.card-1 := by
  classical
  let P := MvPolynomial (EdgeVariables es) F
  let L := FractionRing P
  let G := mixedFractionMatrix A es
  let U := principal G X
  let B := G.submatrix (Subtype.val : ↥X → n) (Subtype.val : ↥Xᶜ → n)
  let W := principal G Xᶜ
  let e := sectionIndex X
  let θ : F →+* L := (algebraMap (MvPolynomial (EdgeVariables es) F)
    (FractionRing (MvPolynomial (EdgeVariables es) F))).comp C
  have hθ : Function.Injective θ :=     (IsFractionRing.injective (MvPolynomial (EdgeVariables es) F) (FractionRing (MvPolynomial (EdgeVariables es) F))).comp (C_injective _ _)
  have hG0 (a : n) : G a a = 0 := by
    change algebraMap (MvPolynomial (EdgeVariables es) F)
      (FractionRing (MvPolynomial (EdgeVariables es) F)) (mixedEdgeMatrix A es a a) = 0
    rw [mixedEdgeMatrix_diag A hd es a,map_zero]
  have hGs (a b : n) : G a b = -G b a := mixed_fraction_matrix_skew A hs es a b
  have hfrom : Matrix.fromBlocks U B (-Bᵀ) W = G.submatrix e e := by
    apply Matrix.ext
    rintro (i | i) (j | j)
    · rfl
    · rfl
    · change -G j.val i.val = G i.val j.val
      exact (hGs i.val j.val).symm
    · rfl
  have hcols : Matrix.fromRows B W = G.submatrix e (Subtype.val : ↥Xᶜ → n) := by
    apply Matrix.ext
    rintro (i | i) j <;> rfl
  have hQr : (Matrix.fromBlocks U B (-Bᵀ) W).rank =
      W.rank + (Fintype.card ↥X - 1) := by
    rw [hfrom,Matrix.rank_submatrix G e e,Fintype.card_coe]
    exact rank_eq_exterior_add_series_card_sub_one G x (havoid x) X hX hborder
  have hBr : (Matrix.fromRows B W).rank = W.rank := by
    rw [hcols]
    exact (Matrix.rank_submatrix
      (G.submatrix id (Subtype.val : ↥Xᶜ → n)) e (Equiv.refl ↥Xᶜ)).trans hborder
  have hodd' : Odd (Fintype.card ↥X) := by simpa only [Fintype.card_coe] using hodd
  obtain ⟨D,hD0,hDs,hDr,hres⟩ := odd_alternating_rank_split U B W
    (fun i => hG0 i.val) (fun i j => hGs i.val j.val)
    (fun i => hG0 i.val) (fun i j => hGs i.val j.val) hodd' hBr hQr
  have hav (v : EdgeVariables es) :
      ∃ s : Finset ↥Xᶜ, s.card = W.rank ∧ (principal W s).det ≠ 0 ∧
        ∀ (a : n) (b : ↥s), (a ∈ X ∨ ∃ w : ↥s, w.val.val = a) →
          (a,b.val.val) ≠ edgeAt es v ∧
          (b.val.val,a) ≠ edgeAt es v := by
    let p := edgeAt es v
    by_cases h : ∃ y : n, y ∉ X ∧ (y = p.1 ∨ y = p.2)
    · obtain ⟨y,hyX,hy⟩ := h
      obtain ⟨s,hy',hcard,hdet⟩ :=
        exists_exterior_avoiding_principal_of_series_class G hGs x y
          (havoid x) (havoid y) X hX hyX
      refine ⟨s,hcard,hdet,fun a b ha => ?_⟩
      have hz (w : ↥s) : w.val.val ≠ y := by
        intro he
        exact hy' ((Subtype.ext he : w.val = ⟨y,Finset.mem_compl.mpr hyX⟩) ▸ w.property)
      have hza : a ≠ y := by
        intro he
        rcases ha with (ha | ⟨w,hw⟩)
        · exact hyX (he ▸ ha)
        · exact hz w (hw.trans he)
      rcases hy with (hy | hy)
      · exact ⟨fun he => hza ((congrArg Prod.fst he).trans hy.symm),
          fun he => hz b ((congrArg Prod.fst he).trans hy.symm)⟩
      · exact ⟨fun he => hz b ((congrArg Prod.snd he).trans hy.symm),
          fun he => hza ((congrArg Prod.snd he).trans hy.symm)⟩
    · have hp₁ : p.1 ∈ X := by
        by_contra h₁
        exact h ⟨p.1,h₁,Or.inl rfl⟩
      have hp₂ : p.2 ∈ X := by
        by_contra h₂
        exact h ⟨p.2,h₂,Or.inr rfl⟩
      obtain ⟨s,_,hcard,hdet⟩ := exists_full_rank_principal_superset W
        (fun a b => hGs a.val b.val) ∅ (by rw [Matrix.det_isEmpty]; exact one_ne_zero)
      refine ⟨s,hcard,hdet,fun a b _ => ⟨?_,?_⟩⟩
      · intro he
        have he' : b.val.val = p.2 := congrArg Prod.snd he
        exact (Finset.mem_compl.mp b.val.property) (he'.symm ▸ hp₂)
      · intro he
        have he' : b.val.val = p.1 := congrArg Prod.fst he
        exact (Finset.mem_compl.mp b.val.property) (he'.symm ▸ hp₁)
  have hconstant (i j : ↥X) : ∃ c : F, D i j = θ c := by
    change ∃ c : F, D i j = algebraMap (MvPolynomial (EdgeVariables es) F)
      (FractionRing (MvPolynomial (EdgeVariables es) F)) (C c)
    apply rational_constant_of_avoiding_each_variable (σ := EdgeVariables es) (D i j)
    intro v
    obtain ⟨s,hcard,hdet,hentry⟩ := hav v
    let T := avoidingSubfield (F := F) v
    have hmem {a b : n} (he : (a,b) ≠ edgeAt es v ∧ (b,a) ≠ edgeAt es v) :
        G a b ∈ T :=
      algebraMap_mem_avoidingSubfield v _ (edgeVariable_not_mem_entry_vars A es v a b he)
    have hfull : (principal W s).rank = W.rank := by
      rw [Matrix.rank_of_det_ne_zero hdet,Fintype.card_coe,hcard]
    exact avoidingSubfield_rep v
      (top_entries_mem_subfield_of_principal_block D B W Subtype.val T
        (fun a b => hGs a.val b.val) hfull hdet hDr
        (fun a b => hmem (hentry a.val.val b (Or.inr ⟨a,rfl⟩)))
        (fun a b => hmem (hentry a.val b (Or.inl a.property))) i j)
  choose d hmap using hconstant
  let D₀ : Matrix ↥X ↥X F := Matrix.of d
  have hD : D₀.map θ = D := Matrix.ext fun i j => (hmap i j).symm
  refine ⟨D₀,fun i => ?_,fun i j => ?_,?_,?_⟩
  · apply hθ
    change θ (d i i) = θ 0
    rw [← hmap i i,map_zero]
    exact hD0 i
  · apply hθ
    change θ (d i j) = θ (-d j i)
    rw [map_neg,← hmap i j,← hmap j i]
    exact hDs i j
  · change (Matrix.fromBlocks (D₀.map θ) B _ W).rank = W.rank
    rw [hD,show G.submatrix (Subtype.val : ↥Xᶜ → n) (Subtype.val : ↥X → n) = -Bᵀ from
      Matrix.ext fun i j => hGs i.val j.val]
    exact hDr
  · change (U-D₀.map θ).rank = X.card-1
    rwa [hD, ← Fintype.card_coe]

end MatchingRank
