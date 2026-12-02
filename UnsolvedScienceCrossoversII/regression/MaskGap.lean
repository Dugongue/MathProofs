import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace UnlinkedRegression

def weighted (q : ℚ) (d : ℕ → ℚ) : ℕ → ℚ
  | 0 => 0
  | n + 1 => weighted q d n + q ^ n * d n

theorem weighted_bound (q B δ : ℚ) (d : ℕ → ℚ)
    (hq : 0 < q) (hB : ∀ j, |d j| ≤ B) (hgap : B ≤ δ / 2 * (q - 1))
    (n : ℕ) : |weighted q d n| ≤ δ / 2 * (q ^ n - 1) := by
  induction n with
  | zero => simp [weighted]
  | succ n ih =>
    have hp : 0 ≤ q ^ n := (pow_pos hq n).le
    calc
      |weighted q d (n + 1)| ≤ |weighted q d n| + |q ^ n * d n| := abs_add_le _ _
      _ ≤ δ / 2 * (q ^ n - 1) + q ^ n * B := by
        rw [abs_mul, abs_of_nonneg hp]
        exact add_le_add ih (mul_le_mul_of_nonneg_left (hB n) hp)
      _ ≤ δ / 2 * (q ^ n - 1) + q ^ n * (δ / 2 * (q - 1)) := by
        have hmul : q ^ n * B ≤ q ^ n * (δ / 2 * (q - 1)) :=
          mul_le_mul_of_nonneg_left hgap hp
        exact add_le_add le_rfl hmul
      _ = δ / 2 * (q ^ (n + 1) - 1) := by rw [pow_succ]; ring

theorem recover_of_small_difference (q B δ : ℚ) (d : ℕ → ℚ)
    (hq : 0 < q) (hδ : 0 < δ)
    (hB : ∀ j, |d j| ≤ B) (hgap : B ≤ δ / 2 * (q - 1))
    (hsep : ∀ j, d j ≠ 0 → δ ≤ |d j|) (n : ℕ)
    (hnear : |weighted q d n| < δ / 2) : ∀ j < n, d j = 0 := by
  induction n with
  | zero => omega
  | succ n ih =>
    have hp : 0 < q ^ n := pow_pos hq n
    have hprefix := weighted_bound q B δ d hq hB hgap n
    have hzero : d n = 0 := by
      by_contra hne
      have hterm : q ^ n * d n = weighted q d (n + 1) - weighted q d n := by
        simp [weighted]
      have htriangle : q ^ n * |d n| ≤ |weighted q d (n + 1)| + |weighted q d n| := by
        calc
          q ^ n * |d n| = |q ^ n * d n| := by rw [abs_mul, abs_of_nonneg hp.le]
          _ = |weighted q d (n + 1) - weighted q d n| :=
            congrArg (fun t : ℚ => |t|) hterm
          _ ≤ |weighted q d (n + 1)| + |weighted q d n| := by
            rw [sub_eq_add_neg]
            simpa only [abs_neg] using abs_add_le (weighted q d (n + 1)) (-weighted q d n)
      have hmin := mul_le_mul_of_nonneg_left (hsep n hne) hp.le
      have hpositive := mul_pos hp hδ
      nlinarith only [hmin, htriangle, hnear, hprefix, hpositive]
    have hshort : |weighted q d n| < δ / 2 := by simpa [weighted, hzero] using hnear
    intro j hj
    rcases (Nat.lt_succ_iff.mp hj).lt_or_eq with hj | rfl
    · exact ih hshort j hj
    · exact hzero

end UnlinkedRegression
