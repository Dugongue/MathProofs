# Cut capacity

This Lean fragment checks the row-cut arithmetic used by the geometric border partition proof.

```lean
import Lean.Elab.Tactic.Omega

theorem paired_cut_capacity (p k : Nat) (hk : k ≤ p) :
    k + (if k = 1 then p - 1 else 0) ≤ p := by
  by_cases h : k = 1
  · simp [h] at hk ⊢
    omega
  · simp [h, hk]
```
