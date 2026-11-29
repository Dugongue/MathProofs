import PrincipalBasisGrowth
import KernelSeries

/-!
# Principal deletion and series coordinates

A skew-symmetric principal deletion preserves rank exactly when the
corresponding column deletion does. For alternating matrices, the loss
at a series pair is therefore at least two.
-/

open Finset Matrix Module Function

namespace MatchingRank

variable {F n : Type*} [Field F] [Fintype n] [DecidableEq n]

omit [DecidableEq n] in
/-- A skew-symmetric matrix has a full-rank principal block on s exactly
when its columns on s span the full column space. -/
theorem principal_rank_eq_full_iff_column_rank_eq_full
    (A : Matrix n n F) (hs : ∀ i j, A i j = -A j i) (s : Finset n) :
    (principal A s).rank = A.rank ↔
      (A.submatrix id (Subtype.val : ↥s → n)).rank = A.rank := by
  classical
  let f : ↥s → n := Subtype.val
  let B := A.submatrix id f
  have hPB : (principal A s).rank ≤ B.rank := Matrix.rank_submatrix_le B f id
  have hBA : B.rank ≤ A.rank := Matrix.rank_submatrix_le A id f
  constructor
  · intro h
    exact le_antisymm hBA (h ▸ hPB)
  · intro h
    change B.rank = A.rank at h
    let U := Submodule.span F (Set.range B.col)
    let V := Submodule.span F (Set.range A.col)
    have hUV : U = V := by
      have hsub : U ≤ V := by
        apply Submodule.span_mono
        rintro _ ⟨i,rfl⟩
        exact ⟨i.val,rfl⟩
      apply Submodule.eq_of_le_of_finrank_eq hsub
      exact (Matrix.rank_eq_finrank_span_cols B).symm.trans
        (h.trans (Matrix.rank_eq_finrank_span_cols A))
    obtain ⟨P,g,hg,hspan,hlin⟩ := exists_linearIndependent' F B.col
    let : Fintype P := Fintype.ofInjective g hg
    let k : P → n := f ∘ g
    have hkspan : Submodule.span F (Set.range (A.col ∘ k)) =
        Submodule.span F (Set.range A.col) := hspan.trans hUV
    have hkLin : LinearIndependent F (A.col ∘ k) := hlin
    have hcard : Fintype.card P = A.rank := by
      rw [Matrix.rank_eq_finrank_span_cols, ← hkspan, finrank_span_eq_card hkLin]
    have hminor := (full_column_rank_iff_independent (A.submatrix k k)).mpr
      (independent_principal_cols_of_skew A hs k hkspan hkLin)
    have hle := Matrix.rank_submatrix_le (principal A s) g g
    change (A.submatrix k k).rank ≤ (principal A s).rank at hle
    rw [hminor,hcard] at hle
    exact le_antisymm (hPB.trans hBA) hle

/-- A column is a coloop exactly when its coordinate vanishes identically
on the right kernel. -/
theorem kernelCoordinate_eq_zero_iff_column_deletion_rank_lt
    (A : Matrix n n F) (i : n) :
    kernelCoordinate A i = 0 ↔
      (A.submatrix id (Subtype.val : {j // j ∉ ({i} : Finset n)} → n)).rank < A.rank := by
  let P := (projectCoordinates F ({i} : Finset n)).domRestrict (LinearMap.ker A.mulVecLin)
  have h := rank_omit_columns_add_card A ({i} : Finset n)
  rw [Finset.card_singleton] at h
  change _ + 1 = A.rank + finrank F (LinearMap.range P) at h
  have hker : kernelCoordinate A i = 0 ↔ P = 0 := by
    constructor
    · intro hzero
      apply LinearMap.ext
      intro x
      funext j
      have hj : j.val = i := Finset.mem_singleton.mp j.property
      change x.val j.val = 0
      rw [hj]
      exact DFunLike.congr_fun hzero x
    · intro hzero
      apply LinearMap.ext
      intro x
      exact congrFun (DFunLike.congr_fun hzero x) ⟨i,by simp⟩
  rw [hker]
  constructor
  · intro hP
    rw [hP,LinearMap.range_zero,finrank_bot,add_zero] at h
    omega
  · intro hr
    have hz : finrank F (LinearMap.range P) = 0 := by omega
    exact LinearMap.range_eq_bot.mp (Submodule.finrank_eq_zero.mp hz)

private def omittedIndex (s : Finset n) : {i // i ∉ s} ≃ ↥sᶜ where
  toFun i := ⟨i.val,Finset.mem_compl.mpr i.property⟩
  invFun i := ⟨i.val,Finset.mem_compl.mp i.property⟩
  left_inv _ := rfl
  right_inv _ := rfl

/-- For an alternating matrix, a nonzero right-kernel coordinate is proportional
to another coordinate exactly at a loss of at least two principal rank after
deleting the two vertices. -/
theorem kernel_coordinates_proportional_iff_principal_drop
    (A : Matrix n n F) (hdiag : ∀ i, A i i = 0) (hs : ∀ i j, A i j = -A j i)
    {i j : n} (hij : i ≠ j) (hi : kernelCoordinate A i ≠ 0) :
    (∃ c : F, kernelCoordinate A j = c • kernelCoordinate A i) ↔
      (principal A ({i,j} : Finset n)ᶜ).rank+2 ≤ A.rank := by
  let t : Finset n := {i,j}
  let B := A.submatrix id (Subtype.val : ↥tᶜ → n)
  let e := omittedIndex t
  have hB : (A.submatrix id (Subtype.val : {i // i ∉ t} → n)).rank = B.rank :=
    Matrix.rank_submatrix B (Equiv.refl n) e
  rw [kernel_coordinates_proportional_iff_omit_pair_rank_lt A hij hi]
  change (A.submatrix id (Subtype.val : {i // i ∉ t} → n)).rank < A.rank ↔
    (principal A tᶜ).rank+2 ≤ A.rank
  rw [hB]
  have he := principal_rank_eq_full_iff_column_rank_eq_full A hs tᶜ
  change (principal A tᶜ).rank = A.rank ↔ B.rank = A.rank at he
  have hBnd : B.rank ≤ A.rank := Matrix.rank_submatrix_le A id Subtype.val
  have hPnd : (principal A tᶜ).rank ≤ A.rank :=
    Matrix.rank_submatrix_le A Subtype.val Subtype.val
  have hpa := even_rank_of_alternating (principal A tᶜ)
    (fun a => hdiag a.val) (fun a b => hs a.val b.val)
  have ha := even_rank_of_alternating A hdiag hs
  obtain ⟨p,hp⟩ := hpa
  obtain ⟨q,hq⟩ := ha
  constructor
  · intro hlt
    have hne : (principal A tᶜ).rank ≠ A.rank := fun h => hlt.ne (he.mp h)
    omega
  · intro hlt
    have hne : B.rank ≠ A.rank := fun h => by have hp' := he.mpr h; omega
    omega

end MatchingRank
