# Lean statements for the field criterion

The first statement formalizes the fixed-point obstruction used after Frobenius descent. The second verifies the elliptic section equation after clearing the denominator. The geometry and descent have written proofs in the paper.

```lean
import Mathlib.Data.Fintype.EquivFin

theorem no_rigid_ray {V : Type*} (σ step : V → V) (path : ℕ → V)
    [Finite {x : V // σ x = x}]
    (hroot : σ (path 0) = path 0)
    (hedge : ∀ n, path (n + 1) = step (path n))
    (hcomm : ∀ x, σ (step x) = step (σ x)) :
    ¬ Function.Injective path := by
  have fixed : ∀ n, σ (path n) = path n := by
    intro n
    induction n with
    | zero => exact hroot
    | succ n ih => rw [hedge n, hcomm, ih]
  let lift : ℕ → {x : V // σ x = x} := fun n => ⟨path n, fixed n⟩
  intro hinj
  apply not_injective_infinite_finite lift
  intro i j h
  exact hinj (congrArg Subtype.val h)
```

```lean
import Mathlib.Tactic.Ring

theorem manin_seed_equation {R : Type*} [CommRing R] (t : R) :
    (1 + t + t^7)^2 + t * (1 + t) * (1 + t + t^7) - (1 + t)^3 =
      t^6 * (2*t + 3*t^2 + t^3 + t^8) := by
  ring
```
