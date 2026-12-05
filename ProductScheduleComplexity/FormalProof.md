# The coefficient criterion in Lean

The entry formula and equivalence hold for square integer matrices of every finite dimension.

```lean
import Mathlib.Data.Matrix.Basic

namespace ProductSchedule

abbrev Mat (n : ℕ) := Matrix (Fin n) (Fin n) ℤ

def assembled {n : ℕ} (c : Fin n → ℤ) (A B : Mat n) : Mat n :=
  A * Matrix.diagonal c * B

theorem assembled_entry {n : ℕ} (c : Fin n → ℤ) (A B : Mat n) (i j : Fin n) :
    assembled c A B i j = ∑ t, (A i t * c t) * B t j := by
  unfold assembled
  rw [Matrix.mul_apply]
  simp only [Matrix.mul_diagonal]

theorem correct_iff {n : ℕ} (c : Fin n → ℤ) :
    (∀ A B : Mat n, assembled c A B = A * B) ↔ ∀ i, c i = 1 := by
  constructor
  · intro h i
    have hI := h 1 1
    simp only [assembled, one_mul, mul_one] at hI
    have hEntry := congrArg (fun M : Mat n => M i i) hI
    simpa using hEntry
  · intro h
    have hc : c = fun _ => 1 := funext h
    simp [assembled, hc, Matrix.diagonal_one]

end ProductSchedule
```
