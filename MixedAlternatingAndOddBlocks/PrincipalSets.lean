import MixedGraphBasics
import BorderedRank

/-!
# Finite-set principal minor augmentation

Convert the bordered rank argument to the finite-set indexing used in the
critical-series-class decomposition.
-/

open Finset Matrix Module

namespace MatchingRank

variable {n : Type*} [DecidableEq n]

/-- On disjoint sets, the subtype of their union is equivalent to their sum. -/
noncomputable def unionIndex (s t : Finset n) (h : Disjoint s t) : (↥s ⊕ ↥t) ≃ ↥(s ∪ t) :=
  Equiv.ofBijective (Sum.elim
    (fun i : ↥s => (⟨i.val, Finset.mem_union_left _ i.property⟩ : ↥(s ∪ t)))
    (fun j : ↥t => ⟨j.val, Finset.mem_union_right _ j.property⟩)) <| by
    constructor
    · intro p q he
      have hh := congrArg (fun w : ↥(s ∪ t) => w.val) he
      rcases p with i | i <;> rcases q with j | j
      · exact congrArg Sum.inl (Subtype.ext hh)
      · exact (Finset.disjoint_left.mp h i.property (hh ▸ j.property)).elim
      · exact (Finset.disjoint_left.mp h (hh ▸ j.property) i.property).elim
      · exact congrArg Sum.inr (Subtype.ext hh)
    · intro i
      rcases Finset.mem_union.mp i.property with (hi | hi)
      · exact ⟨Sum.inl ⟨i.val,hi⟩, rfl⟩
      · exact ⟨Sum.inr ⟨i.val,hi⟩, rfl⟩

@[simp] theorem unionIndex_inl_val (s t : Finset n) (h : Disjoint s t) (i : ↥s) :
    (unionIndex s t h (Sum.inl i)).val = i.val := rfl

@[simp] theorem unionIndex_inr_val (s t : Finset n) (h : Disjoint s t) (i : ↥t) :
    (unionIndex s t h (Sum.inr i)).val = i.val := rfl

private noncomputable def pairIndex (a b : n) (h : a ≠ b) : Fin 2 ≃ ↥({a,b} : Finset n) :=
  Equiv.ofBijective
    (fun i => if i = 0 then ⟨a, by simp⟩ else ⟨b, by simp⟩) <| by
    constructor
    · intro i j he
      have hh := congrArg (fun v : ↥({a,b} : Finset n) => v.val) he
      fin_cases i <;> fin_cases j <;> simp [h,h.symm] at hh ⊢
    · intro v
      rcases Finset.mem_insert.mp v.property with (hv | hv)
      · exact ⟨0, Subtype.ext hv.symm⟩
      · exact ⟨1, Subtype.ext (Finset.mem_singleton.mp hv).symm⟩

/-- Bordered rank augmentation stated for three pairwise disjoint sets of vertices. -/
theorem exists_principal_extension_finset {F : Type*} [Field F]
    (A : Matrix n n F) (hdiag : ∀ i, A i i = 0) (hskew : ∀ i j, A i j = -A j i)
    (s u v : Finset n) (hsu : Disjoint s u) (hsv : Disjoint s v) (huv : Disjoint u v)
    (hs : (principal A s).det ≠ 0)
    (hr : s.card < (A.submatrix (Subtype.val : ↥(s∪u) → n)
      (Subtype.val : ↥(s∪v) → n)).rank) :
    ∃ i ∈ u, ∃ j ∈ v, (principal A (s ∪ {i,j})).det ≠ 0 := by
  let fu : ↥s ⊕ ↥u → n := Sum.elim Subtype.val Subtype.val
  let fv : ↥s ⊕ ↥v → n := Sum.elim Subtype.val Subtype.val
  let C := A.submatrix (Subtype.val : ↥(s∪u) → n) (Subtype.val : ↥(s∪v) → n)
  have he : A.submatrix fu fv = C.submatrix (unionIndex s u hsu) (unionIndex s v hsv) := by
    apply Matrix.ext
    rintro (i | i) (j | j) <;> rfl
  have hr' : Fintype.card ↥s < (A.submatrix fu fv).rank := by
    rw [he, Matrix.rank_submatrix, Fintype.card_coe]
    exact hr
  obtain ⟨i,j,hij⟩ := exists_principal_extension_of_bordered_rank A hdiag hskew
    (Subtype.val : ↥s → n) (Subtype.val : ↥u → n) (Subtype.val : ↥v → n) hs hr'
  have hne : i.val ≠ j.val := fun h =>
    Finset.disjoint_left.mp huv i.property (h ▸ j.property)
  let t : Finset n := {i.val,j.val}
  have hst : Disjoint s t := by
    rw [Finset.disjoint_left]
    intro k hk ht
    rcases Finset.mem_insert.mp ht with (rfl | ht)
    · exact Finset.disjoint_left.mp hsu hk i.property
    · have he := Finset.mem_singleton.mp ht
      exact Finset.disjoint_left.mp hsv (he ▸ hk) j.property
  let e : (↥s ⊕ Fin 2) ≃ ↥(s ∪ t) :=
    (Equiv.sumCongr (Equiv.refl ↥s) (pairIndex i.val j.val hne)).trans (unionIndex s t hst)
  let f : ↥s ⊕ Fin 2 → n := Sum.elim Subtype.val ![i.val,j.val]
  have hf (x : ↥s ⊕ Fin 2) : f x = (e x).val := by
    rcases x with x | x
    · rfl
    · fin_cases x <;> rfl
  have hm : A.submatrix f f = (principal A (s ∪ t)).submatrix e e := by
    apply Matrix.ext
    intro a b
    simp only [Matrix.submatrix_apply, hf]
  change (A.submatrix f f).det ≠ 0 at hij
  rw [hm, Matrix.det_submatrix_equiv_self] at hij
  exact ⟨i.val,i.property,j.val,j.property,hij⟩

/-- If the exterior rows indexed by a nonsingular principal set already account for
the border rows, deleting the latter rows preserves the exterior-column rank. -/
theorem exterior_rank_eq_of_border_rank_le {F : Type*} [Field F] [Fintype n]
    (A : Matrix n n F) (x s : Finset n) (hsx : s ⊆ xᶜ)
    (hs : (principal A s).det ≠ 0)
    (hr : (A.submatrix (Subtype.val : ↥(s∪x) → n) (Subtype.val : ↥xᶜ → n)).rank ≤ s.card) :
    (A.submatrix id (Subtype.val : ↥xᶜ → n)).rank = (principal A xᶜ).rank := by
  let B := A.submatrix id (Subtype.val : ↥xᶜ → n)
  let Bₛ := B.submatrix (Subtype.val : ↥s → n) id
  let Bₓ := B.submatrix (Subtype.val : ↥(s ∪ x) → n) id
  let Bs := Submodule.span F (Set.range Bₛ.row)
  let Bx := Submodule.span F (Set.range Bₓ.row)
  let bt := principal A xᶜ
  have hrs : s.card ≤ Bₛ.rank := by
    let e : ↥s → ↥xᶜ := fun i => ⟨i.val, hsx i.property⟩
    have hle := Matrix.rank_submatrix_le Bₛ id e
    change (principal A s).rank ≤ Bₛ.rank at hle
    rw [Matrix.rank_of_det_ne_zero hs, Fintype.card_coe] at hle
    exact hle
  have hle : Bs ≤ Bx := by
    apply Submodule.span_le.mpr
    rintro _ ⟨i, rfl⟩
    exact Submodule.subset_span ⟨⟨i.val, Finset.mem_union_left _ i.property⟩, rfl⟩
  have he : Bs = Bx := by
    apply Submodule.eq_of_le_of_finrank_eq hle
    have h₁ : s.card ≤ finrank F Bs := (Matrix.rank_eq_finrank_span_row Bₛ) ▸ hrs
    have h₂ : finrank F Bx ≤ s.card := (Matrix.rank_eq_finrank_span_row Bₓ) ▸ hr
    have h₃ := Submodule.finrank_mono hle
    omega
  have hst : Bs ≤ Submodule.span F (Set.range bt.row) := by
    apply Submodule.span_le.mpr
    rintro _ ⟨i, rfl⟩
    exact Submodule.subset_span ⟨⟨i.val, hsx i.property⟩, rfl⟩
  have hall : Submodule.span F (Set.range B.row) ≤ Submodule.span F (Set.range bt.row) := by
    apply Submodule.span_le.mpr
    rintro _ ⟨i, rfl⟩
    by_cases hi : i ∈ x
    · apply hst
      rw [he]
      exact Submodule.subset_span ⟨⟨i, Finset.mem_union_right _ hi⟩, rfl⟩
    · exact Submodule.subset_span ⟨⟨i, Finset.mem_compl.mpr hi⟩, rfl⟩
  apply le_antisymm
  · rw [show (A.submatrix id (Subtype.val : ↥xᶜ → n)) = B from rfl,
      show principal A xᶜ = bt from rfl, Matrix.rank_eq_finrank_span_row B,
      Matrix.rank_eq_finrank_span_row bt]
    exact Submodule.finrank_mono hall
  · exact Matrix.rank_submatrix_le B Subtype.val id

end MatchingRank
