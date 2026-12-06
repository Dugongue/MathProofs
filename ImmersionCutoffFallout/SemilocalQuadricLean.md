# The semilocal quadric has no integral point

Lean checks the elementary integral exclusion used in the local-lift examples.

```lean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Lean.Elab.Tactic.Omega

namespace ImmersionCutoffFallout

theorem semilocal_quadric_no_integral_point (x y z : ℤ) :
    x ^ 2 + y ^ 2 + 10 * z ^ 2 ≠ 3 := by
  intro h
  have bound : ∀ t : ℤ, t ^ 2 < 4 → t = -1 ∨ t = 0 ∨ t = 1 := by
    intro t ht
    by_cases hlow : t ≤ -2
    · nlinarith [mul_nonneg (show 0 ≤ -t - 2 by omega)
        (show 0 ≤ -t + 2 by omega)]
    by_cases hhigh : 2 ≤ t
    · nlinarith [mul_nonneg (show 0 ≤ t - 2 by omega)
        (show 0 ≤ t + 2 by omega)]
    omega
  have hz : z = 0 := by
    by_contra hne
    by_cases hn : z ≤ -1
    · nlinarith [sq_nonneg x, sq_nonneg y,
        mul_nonneg (show 0 ≤ -z - 1 by omega) (show 0 ≤ -z + 1 by omega)]
    · nlinarith [sq_nonneg x, sq_nonneg y,
        mul_nonneg (show 0 ≤ z - 1 by omega) (show 0 ≤ z + 1 by omega)]
  subst z
  have hx : x = -1 ∨ x = 0 ∨ x = 1 := bound _ (by nlinarith [sq_nonneg y])
  have hy : y = -1 ∨ y = 0 ∨ y = 1 := bound _ (by nlinarith [sq_nonneg x])
  rcases hx with rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl <;> norm_num at h

end ImmersionCutoffFallout
```
