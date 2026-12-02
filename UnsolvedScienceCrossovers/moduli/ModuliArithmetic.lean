import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace UnsolvedScienceModuli

/-- The exact bounded interval for the allowable first Chern classes. -/
theorem weighted_length_nonnegative_iff (u v a b c : ℤ) (hu : 0 < u) (hv : 0 < v) :
    0 ≤ a * b - c ↔
      (2 * v * a - (v * a + u * b)) ^ 2 ≤ (v * a + u * b) ^ 2 - 4 * u * v * c := by
  have huv : 0 < 4 * u * v := mul_pos (mul_pos (by decide) hu) hv
  have he : (v * a + u * b) ^ 2 - 4 * u * v * c -
      (2 * v * a - (v * a + u * b)) ^ 2 = (4 * u * v) * (a * b - c) := by ring
  calc
    0 ≤ a * b - c ↔ 0 ≤ (4 * u * v) * (a * b - c) :=
      (mul_nonneg_iff_of_pos_left huv).symm
    _ ↔ (2 * v * a - (v * a + u * b)) ^ 2 ≤ (v * a + u * b) ^ 2 - 4 * u * v * c := by
      rw [← he]
      exact sub_nonneg

/-- Each Hilbert-scheme length has at most two possible weighted first coordinates. -/
theorem equal_length_two_roots (a b a' b' s : ℤ)
    (h : a + b = s) (h' : a' + b' = s) (hp : a * b = a' * b') :
    a' = a ∨ a' = b := by
  have hzero : (a' - a) * (a' - b) = 0 := by
    calc
      (a' - a) * (a' - b) = a' * (a' - (a + b)) + a * b := by ring
      _ = a' * (-b') + a * b := by rw [h, ← h']; ring_nf
      _ = 0 := by linarith
  rcases mul_eq_zero.mp hzero with hl | hr
  · exact Or.inl (sub_eq_zero.mp hl)
  · exact Or.inr (sub_eq_zero.mp hr)

/-- Base-four growth makes the count of all shorter components smaller than one next component. -/
theorem shorter_sum_bound (w : ℕ → ℕ) (hw : 0 < w 0)
    (hg : ∀ n, 4 * w n ≤ w (n + 1)) (d : ℕ → ℕ) (hd : ∀ n, d n ≤ 2) (n : ℕ) :
    (∑ i ∈ Finset.range n, d i * w i) < w n := by
  induction n with
  | zero => simpa using hw
  | succ n ih =>
    rw [Finset.sum_range_succ]
    have hmul : d n * w n ≤ 2 * w n := Nat.mul_le_mul_right _ (hd n)
    have hgrow := hg n
    omega

/-- One point count determines the full multiplicities of component lengths. -/
theorem weighted_counts_injective (w : ℕ → ℕ) (hw : 0 < w 0)
    (hg : ∀ n, 4 * w n ≤ w (n + 1)) (d e : ℕ → ℕ)
    (hd : ∀ n, d n ≤ 2) (he : ∀ n, e n ≤ 2) (n : ℕ)
    (h : (∑ i ∈ Finset.range n, d i * w i) = ∑ i ∈ Finset.range n, e i * w i) :
    ∀ i < n, d i = e i := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [Finset.sum_range_succ, Finset.sum_range_succ] at h
    have bd := shorter_sum_bound w hw hg d hd n
    have be := shorter_sum_bound w hw hg e he n
    have heq : d n = e n := by
      rcases lt_trichotomy (d n) (e n) with hl | heq | hr
      · have hle : (d n + 1) * w n ≤ e n * w n := Nat.mul_le_mul_right _ hl
        rw [Nat.add_mul, one_mul] at hle
        omega
      · exact heq
      · have hle : (e n + 1) * w n ≤ d n * w n := Nat.mul_le_mul_right _ hr
        rw [Nat.add_mul, one_mul] at hle
        omega
    have hshort : (∑ i ∈ Finset.range n, d i * w i) =
        ∑ i ∈ Finset.range n, e i * w i := by
      rw [heq] at h
      exact Nat.add_right_cancel h
    intro i hi
    rcases Nat.lt_succ_iff.mp hi |>.lt_or_eq with hlt | hii
    · exact ih hshort i hlt
    · simpa [hii] using heq

end UnsolvedScienceModuli

#print axioms UnsolvedScienceModuli.weighted_length_nonnegative_iff
#print axioms UnsolvedScienceModuli.equal_length_two_roots
#print axioms UnsolvedScienceModuli.shorter_sum_bound
#print axioms UnsolvedScienceModuli.weighted_counts_injective
