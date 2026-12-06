# Balanced clique parity

This Lean fragment verifies the signed ternary parity equivalence at a pinned positive reference. The final graph and game theorems are written proofs.

```lean
import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic.FinCases

theorem bell_parity_iff_balance (a b c : Fin 2) :
    (if a = 0 then (1 : ℤ) else -1) *
      (if b = 0 then (1 : ℤ) else -1) *
      (if c = 0 then (1 : ℤ) else -1) = -1 ↔
    ∃ h : Fin 2,
      (if a = 0 then (1 : ℤ) else -1) +
        (if b = 0 then (1 : ℤ) else -1) +
        (if c = 0 then (1 : ℤ) else -1) + 1 =
      2 * (if h = 0 then (1 : ℤ) else -1) := by
  fin_cases a <;> fin_cases b <;> fin_cases c <;> decide
```
