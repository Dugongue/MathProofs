# The radix cutoff identities in Lean

The first theorem computes the degree forced by an intact prefix of radix-four gates. The second proves that the nonnegative residue is a least absolute representative when it is at most half the modulus. Both have independent Lean kernel and axiom checks. Choosing extensions after a simplex deletion and proving the remaining geometric claims use the written arguments.

~~~lean
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Int.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open scoped BigOperators

theorem radix_prefix (a x : ℕ → ℤ) (k : ℕ)
    (h : ∀ i < k, x i = 4 * x (i + 1) + a i) :
    x 0 = (∑ i ∈ Finset.range k, (4 : ℤ) ^ i * a i) + (4 : ℤ) ^ k * x k := by
  induction k with
  | zero => simp
  | succ k ih =>
    calc
      x 0 = (∑ i ∈ Finset.range k, (4 : ℤ) ^ i * a i) + (4 : ℤ) ^ k * x k :=
        ih (fun i hi => h i (Nat.lt_succ_of_lt hi))
      _ = _ := by
        rw [h k (Nat.lt_succ_self k), Finset.sum_range_succ, pow_succ]
        ring

theorem least_abs_residue (a m t : ℤ) (ha : 0 ≤ a) (hm : 2 * a ≤ m) :
    a ≤ |a + m * t| := by
  have hm0 : 0 ≤ m := by omega
  by_cases ht : 0 ≤ t
  · have hp := mul_nonneg hm0 ht
    have hnonneg : 0 ≤ a + m * t := by omega
    rw [abs_of_nonneg hnonneg]
    omega
  · have ht1 : t ≤ -1 := by omega
    have hp := mul_le_mul_of_nonneg_left ht1 hm0
    rw [mul_neg_one] at hp
    have hn : a + m * t ≤ 0 := by omega
    rw [abs_of_nonpos hn]
    omega
~~~
