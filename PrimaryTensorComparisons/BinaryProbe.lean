import Mathlib.Data.ZMod.Basic


set_option maxRecDepth 8000
set_option maxHeartbeats 3000000

/-- The determinant triples of a rectangular sandwich block over F3,
expressed as exponents in the cyclic group of order two. -/
theorem rectangular_binary_kernel :
    ∀ i j k : ZMod 2, (i ≠ 0 ∨ j ≠ 0 ∨ k ≠ 0) →
    ∀ a b c : ZMod 2,
    (k*a + i*b - j*c = 0 ↔
      ∃ p q r : ZMod 2,
        j*p-i*q=a ∧ k*q-j*r=b ∧ k*p-i*r=c) := by
  decide
