# Bilinear gate identities in Lean

The four theorems below are verified in Lean. Their axiom dependencies are `propext` and `Quot.sound`.

```lean
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace SparseQuadraticGates

def successorTest {R : Type*} [CommRing R] (x y z : R) : Prop :=
  (z * x + 1) * (z * y + 1) = z * z * (x * y + 1) + 1

theorem successorTest_iff {R : Type*} [CommRing R] (x y z : R) :
    successorTest x y z ↔ z * (x + y - z) = 0 := by
  unfold successorTest
  constructor <;> intro h <;> linear_combination h

theorem addition_gate {R : Type*} [CommRing R] (x y z : R) :
    x + y = z ↔ successorTest x y z ∧ successorTest (x + 1) y (z + 1) := by
  simp only [successorTest_iff]
  have shift : x + 1 + y - (z + 1) = x + y - z := by ring
  rw [shift]
  constructor
  · intro h
    simp [sub_eq_zero.mpr h]
  · rintro ⟨h, h'⟩
    apply sub_eq_zero.mp
    calc
      x + y - z = (z + 1) * (x + y - z) - z * (x + y - z) := by ring
      _ = 0 := by rw [h, h', sub_zero]

theorem equality_gate {R : Type*} [CommRing R] (x y : R) :
    x = y ↔ ∃ u v : R, u * v = 1 ∧ x * v - y * v = 0 := by
  constructor
  · rintro rfl
    exact ⟨1, 1, one_mul 1, sub_self _⟩
  · rintro ⟨u, v, huv, hxy⟩
    have h := sub_eq_zero.mp hxy
    calc
      x = (x * v) * u := by rw [mul_assoc, mul_comm v u, huv, mul_one]
      _ = (y * v) * u := congrArg (· * u) h
      _ = y := by rw [mul_assoc, mul_comm v u, huv, mul_one]

theorem anchor_normalizes_product {R : Type*} [CommRing R]
    (a b x y : R) (h : a * b = 1) : (x * b) * (a * y) = x * y := by
  calc
    (x * b) * (a * y) = (a * b) * (x * y) := by ring
    _ = x * y := by rw [h, one_mul]

end SparseQuadraticGates
```
