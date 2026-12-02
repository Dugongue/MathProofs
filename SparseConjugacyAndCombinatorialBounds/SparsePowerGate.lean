import Mathlib.Tactic.NoncommRing

namespace SparsePowerGate

theorem intertwining_product {R : Type*} [Ring R] (x a b c d : R) :
    x * (a * b) - (c * d) * x = (x * a - c * x) * b + c * (x * b - d * x) := by
  noncomm_ring

theorem reverse_intertwining {R : Type*} [Ring R] (x y d e : R) :
    d * y - y * e =
      y * (x * d - e * x) * y + (1 - y * x) * d * y + y * e * (x * y - 1) := by
  noncomm_ring

end SparsePowerGate
