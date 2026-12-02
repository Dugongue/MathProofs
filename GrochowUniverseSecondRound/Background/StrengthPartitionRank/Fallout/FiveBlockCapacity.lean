import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.Card

open scoped BigOperators

namespace StrengthPartitionRank

def alignedCount {r : Nat} (cuts : Fin r → Finset (Fin 4)) (row : Fin 4) : Nat :=
  ∑ term, if row ∈ cuts term then 1 else 0

def exactPairCount {r : Nat} (cuts : Fin r → Finset (Fin 4)) (row : Fin 4) : Nat :=
  ∑ term, if cuts term = {row} then 1 else 0

def cutCharge (cut : Finset (Fin 4)) : Nat :=
  ∑ row, ((if row ∈ cut then 1 else 0) + 2 * (if cut = {row} then 1 else 0))

private theorem sum_membership (cut : Finset (Fin 4)) :
    (∑ row : Fin 4, if row ∈ cut then (1 : Nat) else 0) = cut.card := by
  rw [← Finset.sum_filter]
  simp

private theorem sum_exact_pairs (cut : Finset (Fin 4)) :
    (∑ row : Fin 4, if cut = {row} then (1 : Nat) else 0) =
      if cut.card = 1 then 1 else 0 := by
  by_cases singleton : cut.card = 1
  · obtain ⟨row, rfl⟩ := Finset.card_eq_one.mp singleton
    simp [Finset.sum_ite_eq]
  · have notSingleton (row : Fin 4) : cut ≠ {row} := by
      intro eq
      exact singleton (by simp [eq])
    simp [notSingleton, singleton]

theorem cut_charge_at_most_three (cut : Finset (Fin 4)) (proper : cut.card ≤ 3) :
    cutCharge cut ≤ 3 := by
  rw [cutCharge, Finset.sum_add_distrib, ← Finset.mul_sum, sum_membership, sum_exact_pairs]
  split <;> omega

theorem five_block_capacity {r m : Nat} (cuts : Fin r → Finset (Fin 4))
    (proper : ∀ term, (cuts term).card ≤ 3)
    (rowBound : ∀ row, 3 * m ≤ alignedCount cuts row + 2 * exactPairCount cuts row) :
    4 * m ≤ r := by
  have bound : 4 * (3 * m) ≤ r * 3 := by
    calc
      4 * (3 * m) = ∑ _ : Fin 4, 3 * m := by simp
      _ ≤ ∑ row, (alignedCount cuts row + 2 * exactPairCount cuts row) :=
        Finset.sum_le_sum fun row _ => rowBound row
      _ = ∑ term, cutCharge (cuts term) := by
        simp only [alignedCount, exactPairCount, cutCharge, Finset.mul_sum,
          ← Finset.sum_add_distrib]
        exact Finset.sum_comm
      _ ≤ ∑ _ : Fin r, 3 := Finset.sum_le_sum fun term _ =>
        cut_charge_at_most_three (cuts term) (proper term)
      _ = r * 3 := by simp
  omega

#print axioms cut_charge_at_most_three
#print axioms five_block_capacity

end StrengthPartitionRank