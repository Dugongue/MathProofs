import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Sum
import Mathlib.Tactic.Ring

namespace InnerTwoMatrixProducts

variable {R : Type*} [CommRing R]
variable {n : Nat}

/-- The right-block correction reused in every output row. -/
def correction (e g : Fin (n + 1) → R) (j : Fin n) : R :=
  g j.succ * (e 0 + e j.succ)

/-- The first product in any output row. -/
def rowAnchor (a b : R) (e : Fin (n + 1) → R) : R :=
  a * (e 0 + b)

theorem firstColumn (a b : R) (e g : Fin (n + 1) → R) :
    rowAnchor a b e + b * (g 0 - a) = a * e 0 + b * g 0 := by
  unfold rowAnchor
  ring

theorem laterColumn (a b : R) (e g : Fin (n + 1) → R) (j : Fin n) :
    (a + g j.succ) * (b + e 0 + e j.succ) - rowAnchor a b e - correction e g j =
      a * e j.succ + b * g j.succ := by
  unfold rowAnchor correction
  ring

/-- The shared products and the two first-column plus one-per-later-column products per row. -/
abbrev Gate (m n : Nat) := Fin n ⊕ (Fin m × (Bool ⊕ Fin n))

theorem gateCount (m n : Nat) :
    Fintype.card (Gate m n) + 1 = m * (n + 1) + m + (n + 1) := by
  simp only [Gate, Fintype.card_sum, Fintype.card_prod, Fintype.card_fin, Fintype.card_bool]
  ring

#print axioms firstColumn
#print axioms laterColumn
#print axioms gateCount

end InnerTwoMatrixProducts