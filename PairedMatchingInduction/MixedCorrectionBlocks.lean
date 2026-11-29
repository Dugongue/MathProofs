import MixedCorrectionSpecialization
import BipartiteMixedRankSplit

/-!
# Identifying the two ranks of a corrected principal split
-/

open Finset Matrix MvPolynomial

namespace MatchingRank

variable {n F : Type*} [Fintype n] [DecidableEq n] [Field F]

private noncomputable def splitIndex (X : Finset n) : (↥X ⊕ ↥Xᶜ) ≃ n :=
  (Equiv.sumCongr (Equiv.refl ↥X)
    (Equiv.subtypeEquivRight (fun _ => Finset.mem_compl : ∀ i : n, i ∈ Xᶜ ↔ i ∉ X))).trans
    (Equiv.sumCompl (fun i : n => i ∈ X))

omit [Fintype n] in
theorem mixedCorrectionFraction_apply_inside
    (A K : Matrix n n F) (X : Finset n) (es : List (n × n)) (i j : ↥X) :
    mixedCorrectionFraction A K X es i.val j.val =
      ((algebraMap (MvPolynomial (EdgeVariables es) F)
        (FractionRing (MvPolynomial (EdgeVariables es) F))).comp C) (K i.val j.val) := by
  change (algebraMap (MvPolynomial (EdgeVariables es) F) (FractionRing (MvPolynomial (EdgeVariables es) F))) (if i.val ∈ X ∧ j.val ∈ X then C (K i.val j.val) else mixedEdgeMatrix A es i.val j.val) = _
  rw [if_pos ⟨i.property,j.property⟩]
  rfl

omit [Fintype n] in
theorem mixedCorrectionFraction_apply_outside
    (A K : Matrix n n F) (X : Finset n) (es : List (n × n)) (i j : n)
    (hout : ¬(i ∈ X ∧ j ∈ X)) :
    mixedCorrectionFraction A K X es i j = mixedFractionMatrix A es i j := by
  change (algebraMap (MvPolynomial (EdgeVariables es) F) (FractionRing (MvPolynomial (EdgeVariables es) F))) (if i ∈ X ∧ j ∈ X then C (K i j) else mixedEdgeMatrix A es i j) = _
  rw [if_neg hout]
  rfl

/-- The rank of the corrected full matrix is the rank of the corresponding
four-block matrix. Its difference from the original has only the chosen
principal block, and has that block's rank. -/
theorem mixedCorrectionFraction_rank_blocks
    (A K : Matrix n n F) (X : Finset n) (es : List (n × n)) :
    let G := mixedFractionMatrix A es
    let Q := mixedCorrectionFraction A K X es
    let θ : F →+* FractionRing (MvPolynomial (EdgeVariables es) F) :=
      (algebraMap (MvPolynomial (EdgeVariables es) F)
        (FractionRing (MvPolynomial (EdgeVariables es) F))).comp C
    Q.rank =
      (Matrix.fromBlocks ((principal K X).map θ)
        (G.submatrix (Subtype.val : ↥X → n) (Subtype.val : ↥Xᶜ → n))
        (G.submatrix (Subtype.val : ↥Xᶜ → n) (Subtype.val : ↥X → n))
        (principal G Xᶜ)).rank ∧
    (G-Q).rank = (principal G X - (principal K X).map θ).rank := by
  intro G Q θ
  let e := splitIndex X
  have hQ : Q.submatrix e e =
      Matrix.fromBlocks ((principal K X).map θ)
        (G.submatrix (Subtype.val : ↥X → n) (Subtype.val : ↥Xᶜ → n))
        (G.submatrix (Subtype.val : ↥Xᶜ → n) (Subtype.val : ↥X → n))
        (principal G Xᶜ) := by
    apply Matrix.ext
    rintro (i | i) (j | j)
    · exact mixedCorrectionFraction_apply_inside A K X es i j
    · exact mixedCorrectionFraction_apply_outside A K X es i.val j.val
        (fun h => (Finset.mem_compl.mp j.property) h.2)
    · exact mixedCorrectionFraction_apply_outside A K X es i.val j.val
        (fun h => (Finset.mem_compl.mp i.property) h.1)
    · exact mixedCorrectionFraction_apply_outside A K X es i.val j.val
        (fun h => (Finset.mem_compl.mp i.property) h.1)
  have hminus : (G-Q).submatrix e e =
      Matrix.fromBlocks (principal G X - (principal K X).map θ) 0 0
        (0 : Matrix ↥Xᶜ ↥Xᶜ _) := by
    apply Matrix.ext
    rintro (i | i) (j | j)
    · change G i.val j.val - Q i.val j.val = G i.val j.val - θ (K i.val j.val)
      have h : Q i.val j.val = θ (K i.val j.val) := mixedCorrectionFraction_apply_inside A K X es i j
      rw [h]
    · change G i.val j.val - Q i.val j.val = 0
      exact sub_eq_zero.mpr (mixedCorrectionFraction_apply_outside A K X es i.val j.val
        (fun h => (Finset.mem_compl.mp j.property) h.2)).symm
    · change G i.val j.val - Q i.val j.val = 0
      exact sub_eq_zero.mpr (mixedCorrectionFraction_apply_outside A K X es i.val j.val
        (fun h => (Finset.mem_compl.mp i.property) h.1)).symm
    · change G i.val j.val - Q i.val j.val = 0
      exact sub_eq_zero.mpr (mixedCorrectionFraction_apply_outside A K X es i.val j.val
        (fun h => (Finset.mem_compl.mp i.property) h.1)).symm
  constructor
  · rw [← hQ, Matrix.rank_submatrix Q e e]
  · rw [← Matrix.rank_submatrix (G-Q) e e, hminus,
      rank_fromBlocks_rect_diagonal, Matrix.rank_zero, add_zero]

end MatchingRank

