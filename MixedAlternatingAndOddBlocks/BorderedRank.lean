import SkewPrincipal
import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.Data.Matrix.ColumnRowPartitioned

/-!
# Principal augmentation by two vertices

If a nonsingular principal minor does not already attain the rank of a specified
bordered rectangular submatrix, one vertex from the row border and one from the
column border extend it to a nonsingular principal minor of an alternating matrix.
This is the rank step used in Geelen–Iwata, Proposition 3.2.
-/

open Matrix Module

namespace MatchingRank

variable {F : Type*} [Field F] {n y x z : Type*}
  [Fintype y] [Fintype x] [Fintype z] [DecidableEq y]

private theorem det_ne_zero_of_full_rank {i : Type*} [Fintype i] [DecidableEq i]
    (A : Matrix i i F) (h : A.rank = Fintype.card i) : A.det ≠ 0 := by
  have hr := LinearMap.finrank_range_add_finrank_ker A.mulVecLin
  change A.rank + finrank F (LinearMap.ker A.mulVecLin) = finrank F (i → F) at hr
  rw [Module.finrank_pi] at hr
  have hk : finrank F (LinearMap.ker A.mulVecLin) = 0 := by omega
  have hz : LinearMap.ker A.mulVecLin = ⊥ := Submodule.finrank_eq_zero.mp hk
  have hu : IsUnit A := Matrix.mulVec_injective_iff_isUnit.mp (LinearMap.ker_eq_bot.mp hz)
  exact isUnit_iff_ne_zero.mp ((Matrix.isUnit_iff_isUnit_det A).mp hu)

/-- A rectangular rank gain over a nonsingular principal minor of an alternating
matrix gives a principal rank gain of two. The row and column witnesses are taken
from the indicated borders. -/
theorem exists_principal_extension_of_bordered_rank (A : Matrix n n F)
    (hdiag : ∀ i, A i i = 0) (hskew : ∀ i j, A i j = -A j i)
    (f : y → n) (u : x → n) (v : z → n)
    (hf : (A.submatrix f f).det ≠ 0)
    (hr : Fintype.card y < (A.submatrix (Sum.elim f u) (Sum.elim f v)).rank) :
    ∃ (i : x) (j : z),
      (A.submatrix (Sum.elim f ![u i,v j]) (Sum.elim f ![u i,v j])).det ≠ 0 := by
  classical
  let K := A.submatrix f f
  let B := A.submatrix f v
  let C := A.submatrix u f
  let D := A.submatrix u v
  let E := C * K⁻¹
  have hk : IsUnit K.det := isUnit_iff_ne_zero.mpr hf
  have he : E * K = C := by
    rw [show E = C*K⁻¹ from rfl, Matrix.mul_assoc, Matrix.nonsing_inv_mul K hk, Matrix.mul_one]
  have hBord : A.submatrix (Sum.elim f u) (Sum.elim f v) =
      Matrix.fromBlocks K B C D := by
    apply Matrix.ext
    rintro (i | i) (j | j) <;> rfl
  have hSchur : D ≠ E * B := by
    intro heq
    have hfac : Matrix.fromBlocks K B C D =
        (Matrix.fromRows (1 : Matrix y y F) E) * (Matrix.fromCols K B) := by
      rw [Matrix.fromRows_mul_fromCols, Matrix.one_mul, Matrix.one_mul, he, heq]
    rw [hBord, hfac] at hr
    have hle := Matrix.rank_mul_le_left
      (Matrix.fromRows (1 : Matrix y y F) E) (Matrix.fromCols K B)
    exact (not_lt_of_ge (hle.trans (Matrix.rank_le_card_width _))) hr
  have hEntry : ∃ (i : x) (j : z), D i j ≠ (E * B) i j := by
    by_contra! h
    exact hSchur (Matrix.ext h)
  obtain ⟨i,j,hij⟩ := hEntry
  let f₀ : y ⊕ Fin 1 → n := Sum.elim f (fun _ => u i)
  let f₁ : y ⊕ Fin 1 → n := Sum.elim f (fun _ => v j)
  let R := A.submatrix f₀ f₁
  have hR : R = Matrix.fromBlocks K (B.submatrix id (fun _ : Fin 1 => j))
      (C.submatrix (fun _ : Fin 1 => i) id)
      (D.submatrix (fun _ : Fin 1 => i) (fun _ : Fin 1 => j)) := by
    apply Matrix.ext
    rintro (a | a) (b | b) <;> rfl
  have hRdet : R.det ≠ 0 := by
    let : Invertible K := Matrix.invertibleOfIsUnitDet K hk
    rw [hR, Matrix.det_fromBlocks₁₁, Matrix.invOf_eq_nonsing_inv, Matrix.det_fin_one]
    exact mul_ne_zero hf (sub_ne_zero.mpr hij)
  let g : y ⊕ Fin 2 → n := Sum.elim f ![u i,v j]
  let Q := A.submatrix g g
  let a : y ⊕ Fin 1 → y ⊕ Fin 2 := Sum.map id (fun _ => 0)
  let b : y ⊕ Fin 1 → y ⊕ Fin 2 := Sum.map id (fun _ => 1)
  have hQR : Q.submatrix a b = R := by
    apply Matrix.ext
    rintro (a | a) (b | b) <;> rfl
  have hlo := Matrix.rank_submatrix_le Q a b
  rw [hQR, Matrix.rank_of_det_ne_zero hRdet, Fintype.card_sum, Fintype.card_fin] at hlo
  have hhi := Matrix.rank_le_card_width Q
  rw [Fintype.card_sum, Fintype.card_fin] at hhi
  have hKpar := even_rank_of_alternating K
    (fun i => hdiag (f i)) (fun i j => hskew (f i) (f j))
  rw [Matrix.rank_of_det_ne_zero (show K.det ≠ 0 from hf)] at hKpar
  have hQpar := even_rank_of_alternating Q
    (fun i => hdiag (g i)) (fun i j => hskew (g i) (g j))
  refine ⟨i,j,det_ne_zero_of_full_rank Q ?_⟩
  rw [Fintype.card_sum, Fintype.card_fin]
  obtain ⟨a, ha⟩ := hKpar
  obtain ⟨b, hb⟩ := hQpar
  omega

end MatchingRank
