import Mathlib.Data.Int.Basic
import Lean.Elab.Tactic.Omega

namespace CheapCopyIncrement

def increaseAt {Agent : Type*} [DecidableEq Agent]
    (x : Agent → ℤ) (recipient : Agent) (i : Agent) : ℤ :=
  if i = recipient then x i + 1 else x i

/-- If every outgoing difference constraint at the recipient has positive
integer slack, one extra cheap copy preserves all the constraints. -/
theorem increment_at_sink {Agent : Type*} [DecidableEq Agent]
    (x : Agent → ℤ) (edgeWeight : Agent → Agent → ℤ) (recipient : Agent)
    (feasible : ∀ i j, i ≠ j → x j + edgeWeight i j ≤ x i)
    (sink : ∀ i, i ≠ recipient → x recipient + edgeWeight i recipient < x i) :
    ∀ i j, i ≠ j →
      increaseAt x recipient j + edgeWeight i j ≤ increaseAt x recipient i := by
  intro i j distinct
  have bound := feasible i j distinct
  by_cases hi : i = recipient
  · have hj : j ≠ recipient := fun equal => distinct (hi.trans equal.symm)
    simp only [increaseAt, hi, hj, if_true, if_false] at *
    omega
  · by_cases hj : j = recipient
    · subst j
      have slack := sink i hi
      simp only [increaseAt, hi, if_true, if_false]
      omega
    · simpa only [increaseAt, hi, hj, if_false] using bound

end CheapCopyIncrement
