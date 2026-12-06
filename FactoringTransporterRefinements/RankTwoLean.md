# Rank-two prime recovery identity

Lean checks the cross-multiplied identity in the two-prime rank-two proof.

```lean
import Mathlib.Tactic.LinearCombination

namespace FactoringTransporterRefinements

theorem rank_two_rearrangement {R : Type*} [CommRing R] (A B x y : R)
    (h : A * x * y = B * (x + y - 1)) :
    (A * x - B) * y = B * (x - 1) := by
  linear_combination h

end FactoringTransporterRefinements
```
