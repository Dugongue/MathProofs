# Positivity of a nonnegative series in Lean

The exact positivity statement and a fresh bridge passed the Lean kernel with the standard axioms. The proofs of the spectral gap, walk counting, and motivic transport are separate written proofs.

~~~lean
import Mathlib.Topology.Algebra.InfiniteSum.ENNReal

open scoped ENNReal

/-- A nonnegative series supports an exact nonzero test by its summands. -/
theorem heatSeriesSupport (a : ℕ → ℝ≥0∞) :
    (0 < ∑' n, a n) ↔ ∃ n, 0 < a n := by
  constructor
  · intro h
    by_contra! hall
    have hz : ∀ n, a n = 0 := fun n => le_antisymm (hall n) bot_le
    exact (ne_of_gt h) (ENNReal.tsum_eq_zero.mpr hz)
  · rintro ⟨n, hn⟩
    exact lt_of_lt_of_le hn (ENNReal.le_tsum n)
~~~
