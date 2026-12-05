# Partial-swap normalization

This is the Lean source for the algebraic identity used in the binary clock construction.

```lean
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Module

theorem qmem_partial_swap_normalization {A : Type*} [Ring A] [Algebra ℝ A]
    (P T : A) (hP : P * P = P) (hT : T * T = P) :
    ((1 : A) - (2 / 5 : ℝ) • P) * (1 - (2 / 5 : ℝ) • P) +
      ((4 / 5 : ℝ) • T) * ((4 / 5 : ℝ) • T) = 1 := by
  simp only [sub_mul, mul_sub, one_mul, mul_one, smul_mul_assoc, mul_smul_comm,
    smul_smul, hP, hT]
  module
```
