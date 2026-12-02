import Mathlib.LinearAlgebra.Matrix.Rank

namespace LTSRepairRank

variable {F : Type*} [Field F]
variable {n k r : ℕ}

/-- Passing to quotient coordinates leaves exactly the product equation. -/
theorem quotient_equation_iff
    (B : Matrix (Fin k) (Fin n) F) (D : Matrix (Fin n) (Fin k) F)
    (E : Matrix (Fin n) (Fin n) F) (L : Matrix (Fin n) (Fin r) F)
    (M : Matrix (Fin r) (Fin k) F) (hBD : B * D = 1)
    (hE : (B * E * D) * B = B * E) :
    ((B * L) * M) * B = B * E ↔ (B * L) * M = B * E * D := by
  constructor
  · intro h
    calc
      (B * L) * M = (((B * L) * M) * B) * D := by
        simp [Matrix.mul_assoc, hBD]
      _ = (B * E) * D := by rw [h]
  · intro h
    rw [h, hE]

/-- Every repair of the identity with quotient `B` has at least `k` nonzero rows. -/
theorem identity_repair_row_bound
    (B : Matrix (Fin k) (Fin n) F) (D : Matrix (Fin n) (Fin k) F)
    (X : Matrix (Fin n) (Fin n) F) (hBD : B * D = 1)
    (hX : B * X = B) (s : Finset (Fin n))
    (hs : Function.support X.row ⊆ s) : k ≤ s.card := by
  have hRank : (B * X * D).rank = k := by
    rw [hX, hBD, Matrix.rank_one, Fintype.card_fin]
  calc
    k = (B * X * D).rank := hRank.symm
    _ ≤ (B * X).rank := Matrix.rank_mul_le_left _ _
    _ ≤ X.rank := Matrix.rank_mul_le_right _ _
    _ ≤ s.card := Matrix.rank_le_card_of_support_subset X s hs

/-- The factor width must dominate the induced matrix rank. -/
theorem quotient_factor_width
    (P : Matrix (Fin k) (Fin r) F) (M : Matrix (Fin r) (Fin k) F)
    (S : Matrix (Fin k) (Fin k) F) (h : P * M = S) : S.rank ≤ r := by
  rw [← h]
  exact (Matrix.rank_mul_le_left P M).trans P.rank_le_width

end LTSRepairRank
