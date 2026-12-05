import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Fin
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

open scoped BigOperators

namespace GaloisHypergraph

def Covers (zero : Fin 12 → Bool) : Prop :=
  (zero 2 = true ∨ zero 5 = true ∨ zero 6 = true) ∧
  (zero 2 = true ∨ zero 5 = true ∨ zero 7 = true) ∧
  (zero 3 = true ∨ zero 4 = true ∨ zero 6 = true) ∧
  (zero 3 = true ∨ zero 4 = true ∨ zero 7 = true) ∧
  (zero 0 = true ∨ zero 5 = true ∨ zero 8 = true) ∧
  (zero 0 = true ∨ zero 5 = true ∨ zero 9 = true) ∧
  (zero 1 = true ∨ zero 4 = true ∨ zero 8 = true) ∧
  (zero 1 = true ∨ zero 4 = true ∨ zero 9 = true) ∧
  (zero 0 = true ∨ zero 3 = true ∨ zero 10 = true) ∧
  (zero 0 = true ∨ zero 3 = true ∨ zero 11 = true) ∧
  (zero 1 = true ∨ zero 2 = true ∨ zero 10 = true) ∧
  (zero 1 = true ∨ zero 2 = true ∨ zero 11 = true)

def FlipInvariant (zero : Fin 12 → Bool) : Prop :=
  zero 0 = zero 1 ∧ zero 2 = zero 3 ∧ zero 4 = zero 5

def coverSize (zero : Fin 12 → Bool) : ℕ :=
  ∑ i : Fin 12, if zero i then 1 else 0

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem cover_minimum :
    (∀ zero : Fin 12 → Bool, Covers zero → 3 ≤ coverSize zero) ∧
    (∃ zero : Fin 12 → Bool, Covers zero ∧ coverSize zero = 3) ∧
    (∀ zero : Fin 12 → Bool, FlipInvariant zero → Covers zero → 4 ≤ coverSize zero) ∧
    (∃ zero : Fin 12 → Bool, FlipInvariant zero ∧ Covers zero ∧ coverSize zero = 4) := by
  unfold Covers FlipInvariant coverSize
  exact ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel⟩

end GaloisHypergraph
