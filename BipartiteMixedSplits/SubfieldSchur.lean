import OddRankSplit
import Mathlib.Algebra.Field.Subfield.Basic

/-!
# Subfield descent for a rank-preserving block completion

A full-rank nonsingular principal minor of the bottom block determines the upper
block. If the chosen minor and border are over a subfield, then so is the upper block.
This is the linear-algebraic input to the indeterminate avoidance in Geelen–Iwata 3.1.3.
-/

open Matrix

namespace MatchingRank

variable {F : Type*} [Field F] {m n k : Type*} [Fintype m] [Fintype n]
  [Fintype k] [DecidableEq k]

/-- A rank-preserving completed top block is defined over every subfield containing
a full-rank principal bottom minor and its border. -/
theorem top_entries_mem_subfield_of_principal_block
    (D : Matrix m m F) (B : Matrix m n F) (C : Matrix n n F)
    (g : k → n) (S : Subfield F)
    (hskew : ∀ i j, C i j = -C j i)
    (hfull : (C.submatrix g g).rank = C.rank)
    (hdet : (C.submatrix g g).det ≠ 0)
    (hr : (Matrix.fromBlocks D B (-Bᵀ) C).rank = C.rank)
    (hC : ∀ i j, C (g i) (g j) ∈ S) (hB : ∀ i j, B i (g j) ∈ S) :
    ∀ i j, D i j ∈ S := by
  let Cs := C.submatrix g g
  let Bs := B.submatrix id g
  let Q := Matrix.fromBlocks D B (-Bᵀ) C
  let R := Matrix.fromBlocks D Bs (-Bsᵀ) Cs
  let e : m ⊕ k → m ⊕ n := Sum.map id g
  have hsub : Q.submatrix e e = R := by
    apply Matrix.ext
    rintro (i | i) (j | j) <;> rfl
  have hR : R.rank = Cs.rank := by
    apply le_antisymm
    · rw [← hsub, hfull, ← hr]
      exact Matrix.rank_submatrix_le Q e e
    · exact Matrix.rank_submatrix_le R Sum.inr Sum.inr
  have hCs : Csᵀ = -Cs := by
    apply Matrix.ext
    intro i j
    exact hskew (g j) (g i)
  let C₀ : Matrix k k S := Matrix.of fun i j => ⟨Cs i j, hC i j⟩
  let B₀ : Matrix m k S := Matrix.of fun i j => ⟨Bs i j, hB i j⟩
  have hCmap : C₀.map S.subtype = Cs := rfl
  have hBmap : B₀.map S.subtype = Bs := rfl
  have hdet₀ : C₀.det ≠ 0 := by
    intro h
    have he : S.subtype C₀.det = Cs.det := S.subtype.map_det C₀
    rw [h, map_zero] at he
    exact hdet he.symm
  let H₀ := B₀ * C₀⁻¹
  have hH₀ : H₀ * C₀ = B₀ := by
    rw [show H₀ = B₀ * C₀⁻¹ from rfl, Matrix.mul_assoc,
      Matrix.nonsing_inv_mul C₀ (isUnit_iff_ne_zero.mpr hdet₀), Matrix.mul_one]
  let H := H₀.map S.subtype
  have hH : H * Cs = Bs := by
    have he := congrArg (fun X : Matrix m k S => X.map S.subtype) hH₀
    simpa only [Matrix.map_mul, hCmap, hBmap] using he
  have hD : D = H * Cs * Hᵀ := top_eq_sandwich_of_rank D Bs Cs H hH hCs hR
  have hv : (H₀ * C₀ * H₀ᵀ).map S.subtype = H * Cs * Hᵀ := by
    rw [Matrix.map_mul, Matrix.map_mul, hCmap]
    rfl
  intro i j
  rw [hD, ← hv]
  exact ((H₀ * C₀ * H₀ᵀ) i j).property

end MatchingRank
