import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Nat.Basic

open scoped BigOperators

/-- A large error order forces a high-contact parameter invisible to every
protected order, once their nonnegative coefficient rows have been added. -/
theorem exists_unprotected_contact_of_order
    {ι : Type*} [Fintype ι] (error guard contact : ι → ℕ)
    (bound precision : ℕ)
    (hbound : ∀ i, 0 < guard i → error i ≤ bound * guard i)
    (horder : bound * (∑ i, guard i * contact i) +
        (∑ i, if guard i = 0 then error i else 0) * (precision - 1) <
      ∑ i, error i * contact i) :
    ∃ i, guard i = 0 ∧ 0 < error i ∧ precision ≤ contact i := by
  classical
  by_contra hnone
  have hterm (i : ι) :
      error i * contact i ≤ bound * (guard i * contact i) +
        (if guard i = 0 then error i else 0) * (precision - 1) := by
    by_cases hprotected : guard i = 0
    · by_cases herror : error i = 0
      · simp [herror]
      · have hshort : contact i < precision :=
          Nat.lt_of_not_ge fun hprecision =>
            hnone ⟨i, hprotected, Nat.pos_of_ne_zero herror, hprecision⟩
        have htrunc : contact i ≤ precision - 1 := by omega
        simpa [hprotected] using Nat.mul_le_mul_left (error i) htrunc
    · simpa [hprotected, Nat.mul_assoc] using
        Nat.mul_le_mul_right (contact i) (hbound i (Nat.pos_of_ne_zero hprotected))
  have hsum := Finset.sum_le_sum fun i (_ : i ∈ Finset.univ) => hterm i
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.sum_mul] at hsum
  exact (not_lt_of_ge hsum) horder
