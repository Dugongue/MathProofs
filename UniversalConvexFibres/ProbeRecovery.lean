import Mathlib.Tactic
import Mathlib.Topology.Algebra.InfiniteSum.Real

namespace ConvexFibre

/-- Two equal countable readings force zero discrepancy on an isolated feature. -/
theorem isolated_probe {ι : Type*} (k : ι) (plus minus : ι → ℝ)
    (scale discrepancy : ℝ) (hscale : scale ≠ 0)
    (hp : Summable plus) (hm : Summable minus)
    (hoff : ∀ j, j ≠ k → plus j = minus j)
    (hon : plus k - minus k = scale * discrepancy)
    (heq : (∑' j, plus j) = ∑' j, minus j) : discrepancy = 0 := by
  have hzero : (∑' j, (plus j - minus j)) = 0 := by
    rw [hp.tsum_sub hm, heq, sub_self]
  rw [tsum_eq_single k (fun j hj => sub_eq_zero.mpr (hoff j hj)), hon] at hzero
  exact (mul_eq_zero.mp hzero).resolve_left hscale

end ConvexFibre
