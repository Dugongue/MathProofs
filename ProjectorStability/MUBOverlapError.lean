import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

open Finset

namespace OverlapError

theorem centered_entry {n : ℕ} (x : Fin n → ℝ) (hx : ∑ i, x i = 0) (a : Fin n) :
    (n : ℝ) * x a ^ 2 ≤ (n - 1 : ℝ) * ∑ i, x i ^ 2 := by
  have h : (∑ i ∈ univ.erase a, x i) ^ 2 ≤
      ((univ.erase a).card : ℝ) * ∑ i ∈ univ.erase a, x i ^ 2 :=
    sq_sum_le_card_mul_sum_sq
  have hn : 1 ≤ n := Nat.succ_le_of_lt (Nat.zero_le _ |>.trans_lt a.isLt)
  rw [sum_erase_eq_sub (mem_univ a), hx, zero_sub, neg_sq,
    sum_erase_eq_sub (mem_univ a), card_erase_of_mem (mem_univ a),
    card_univ, Fintype.card_fin, Nat.cast_sub hn, Nat.cast_one] at h
  linear_combination h

/-- A uniform entrywise bound for any doubly centered overlap error matrix. -/
theorem entry_bound {n : ℕ} (E : Fin n → Fin n → ℝ)
    (hr : ∀ i, ∑ j, E i j = 0) (hc : ∀ j, ∑ i, E i j = 0) (a b : Fin n) :
    (n : ℝ) ^ 2 * E a b ^ 2 ≤ (n - 1 : ℝ) ^ 2 * ∑ i, ∑ j, E i j ^ 2 := by
  have hn : (1 : ℝ) ≤ n := by exact_mod_cast (Nat.zero_le _ |>.trans_lt a.isLt : 0 < n)
  have h := sum_le_sum (s := univ) fun i _ => centered_entry (E i) (hr i) b
  rw [← mul_sum, ← mul_sum] at h
  have k := centered_entry (fun i => E i b) (hc b) a
  linear_combination (n : ℝ) * k + (n - 1 : ℝ) * h

end OverlapError

#print axioms OverlapError.entry_bound
