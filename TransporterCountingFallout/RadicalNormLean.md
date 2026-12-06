# Additivity of the radical norm error

The Lean identity checks the ring calculation underlying the norm correction homomorphism.

```lean
import Mathlib.Algebra.Star.Basic
import Mathlib.Tactic.NoncommRing

namespace TransporterCountingFallout

theorem norm_mul_error {A : Type*} [Ring A] [StarRing A] (u v : A)
    (h : star v * (star u * u - 1) * v = star u * u - 1) :
    star (u * v) * (u * v) - 1 =
      (star u * u - 1) + (star v * v - 1) := by
  rw [star_mul]
  calc
    star v * star u * (u * v) - 1 =
        star v * (star u * u - 1) * v + (star v * v - 1) := by noncomm_ring
    _ = (star u * u - 1) + (star v * v - 1) := by rw [h]

end TransporterCountingFallout
```
