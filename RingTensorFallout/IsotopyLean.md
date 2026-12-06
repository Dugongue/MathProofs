# Multiplicativity in the normalization of algebra isotopies

Lean checks the following algebraic step with propext as its sole axiom dependency. The headline results in these notes are written mathematical proofs.

```lean
import Mathlib.Algebra.Group.Units.Basic

namespace RingTensorFallout

/-- Associativity turns the normalized output of a unital multiplication isotopy
into a multiplicative map. -/
theorem normalized_isotopy_mul {A B : Type*} [Monoid A] [Monoid B]
    (a b : Bˣ) (P Q H : A → B)
    (hP : ∀ x, P x = H x * (↑(b⁻¹) : B))
    (hQ : ∀ y, Q y = (↑(a⁻¹) : B) * H y)
    (hH : ∀ x y, H (x * y) = P x * Q y)
    (x y : A) :
    (↑(a⁻¹) : B) * H (x * y) * (↑(b⁻¹) : B) =
      ((↑(a⁻¹) : B) * H x * (↑(b⁻¹) : B)) *
        ((↑(a⁻¹) : B) * H y * (↑(b⁻¹) : B)) := by
  rw [hH, hP x, hQ y]
  simp only [mul_assoc]

#print axioms normalized_isotopy_mul

end RingTensorFallout
```
