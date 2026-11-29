import MixedGraphBasics
import SkewPrincipal

/-!
# Principal bases containing a prescribed nonsingular block

These finite-coordinate rank and basis-extension results are used to choose a
rank-realizing principal block containing all the marked pair vertices.
-/

open Finset Matrix Module Function

namespace MatchingRank

variable {F : Type*} [Field F] {m n : Type*} [Fintype m] [Fintype n]

/-- Full column rank is equivalent to independence of the columns. -/
theorem full_column_rank_iff_independent (A : Matrix m n F) :
    A.rank = Fintype.card n ↔ LinearIndependent F A.col := by
  constructor
  · intro h
    have hr := LinearMap.finrank_range_add_finrank_ker A.mulVecLin
    change A.rank + finrank F (LinearMap.ker A.mulVecLin) = finrank F (n → F) at hr
    rw [Module.finrank_pi] at hr
    have hk : finrank F (LinearMap.ker A.mulVecLin) = 0 := by omega
    have hz : LinearMap.ker A.mulVecLin = ⊥ := Submodule.finrank_eq_zero.mp hk
    have hinj := LinearMap.ker_eq_bot.mp hz
    rw [Fintype.linearIndependent_iff]
    intro c hc i
    have hmap : A.mulVecLin c = A.mulVecLin 0 := by
      rw [map_zero, Matrix.mulVecLin_apply, Matrix.mulVec_eq_sum]
      simp only [op_smul_eq_smul]
      exact hc
    exact congrFun (hinj hmap) i
  · intro h
    have hr := LinearIndependent.rank_matrix (M := Aᵀ) h
    rwa [Matrix.rank_transpose] at hr

/-- Full rank of a square matrix implies its determinant is nonzero. -/
theorem det_ne_zero_of_rank_card [DecidableEq n] (A : Matrix n n F)
    (h : A.rank = Fintype.card n) : A.det ≠ 0 := by
  have hr := LinearMap.finrank_range_add_finrank_ker A.mulVecLin
  change A.rank + finrank F (LinearMap.ker A.mulVecLin) = finrank F (n → F) at hr
  rw [Module.finrank_pi] at hr
  have hk : finrank F (LinearMap.ker A.mulVecLin) = 0 := by omega
  have hz : LinearMap.ker A.mulVecLin = ⊥ := Submodule.finrank_eq_zero.mp hk
  have hu : IsUnit A := Matrix.mulVec_injective_iff_isUnit.mp (LinearMap.ker_eq_bot.mp hz)
  exact isUnit_iff_ne_zero.mp ((Matrix.isUnit_iff_isUnit_det A).mp hu)

/-- Select rows making a full-column-rank rectangular matrix square and nonsingular. -/
theorem exists_nonsingular_row_restriction [DecidableEq n] (A : Matrix m n F)
    (h : A.rank = Fintype.card n) :
    ∃ g : n ↪ m, (A.submatrix g id).det ≠ 0 := by
  classical
  obtain ⟨P,a,ha,hspan,hlin⟩ := exists_linearIndependent' F A.row
  let : Fintype P := Fintype.ofInjective a ha
  have hcard : Fintype.card P = Fintype.card n := by
    rw [← h, Matrix.rank_eq_finrank_span_row, ← hspan, finrank_span_eq_card hlin]
  let e := (Fintype.equivOfCardEq hcard).symm
  let g : n ↪ m := e.toEmbedding.trans ⟨a,ha⟩
  have hrows : LinearIndependent F (A.submatrix g id).row := hlin.comp e e.injective
  exact ⟨g,det_ne_zero_of_rank_card _ hrows.rank_matrix⟩

/-- Any nonsingular principal submatrix of a skew-symmetric matrix extends to a
nonsingular principal submatrix whose size equals the entire matrix rank. -/
theorem exists_full_rank_principal_superset [DecidableEq n] (A : Matrix n n F)
    (hs : ∀ i j, A i j = -A j i) (s : Finset n) (hd : (principal A s).det ≠ 0) :
    ∃ t : Finset n, s ⊆ t ∧ t.card = A.rank ∧ (principal A t).det ≠ 0 := by
  classical
  let r : (n → F) →ₗ[F] (↥s → F) := LinearMap.funLeft F F Subtype.val
  have hl : LinearIndepOn F A.col (s : Set n) :=
    (LinearIndependent.of_comp r (Matrix.linearIndependent_cols_of_det_ne_zero hd))
  obtain ⟨T,_,hst,hspan,hind⟩ := exists_linearIndepOn_extension hl (Set.subset_univ _)
  let t := T.toFinset
  have ht : (t : Set n) = T := Set.coe_toFinset T
  have hsub : s ⊆ t := fun i hi => Set.mem_toFinset.mpr (hst hi)
  have hspan' : Submodule.span F (Set.range (A.col ∘ (Subtype.val : ↥t → n))) =
      Submodule.span F (Set.range A.col) := by
    rw [Set.range_comp]
    have hrt : Set.range (Subtype.val : ↥t → n) = (t : Set n) := by
      ext x
      exact ⟨fun ⟨a,ha⟩ => ha ▸ a.property, fun h => ⟨⟨x,h⟩,rfl⟩⟩
    rw [hrt,ht]
    apply le_antisymm
    · apply Submodule.span_mono
      rintro _ ⟨i,_,rfl⟩
      exact ⟨i,rfl⟩
    · apply Submodule.span_le.mpr
      simpa only [Set.image_univ] using hspan
  have hlin : LinearIndependent F (A.col ∘ (Subtype.val : ↥t → n)) := by
    change LinearIndepOn F A.col (t : Set n)
    rwa [ht]
  have hc : t.card = A.rank := by
    rw [Matrix.rank_eq_finrank_span_cols, ← hspan', finrank_span_eq_card hlin, Fintype.card_coe]
  have hrc := independent_principal_cols_of_skew A hs (Subtype.val : ↥t → n) hspan' hlin
  exact ⟨t,hsub,hc,det_ne_zero_of_rank_card _ ((full_column_rank_iff_independent _).mpr hrc)⟩

end MatchingRank
