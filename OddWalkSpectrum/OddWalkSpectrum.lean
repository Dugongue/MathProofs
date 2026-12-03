import Mathlib.Data.Nat.Find

namespace OddWalkSpectrum

/-- A walk of the prescribed length in a binary relation. -/
def Walk {V : Type*} (E : V → V → Prop) : Nat → V → V → Prop
  | 0, x, y => x = y
  | n + 1, x, y => ∃ z, E x z ∧ Walk E n z y

def ClosedOdd {V : Type*} (E : V → V → Prop) (k : Nat) : Prop :=
  ∃ x, Walk E (2 * k + 1) x x

theorem extend_two {V : Type*} {E : V → V → Prop}
    (symm : ∀ {x y}, E x y → E y x) {n : Nat} {x y : V}
    (h : Walk E (n + 1) x y) : Walk E (n + 3) x y := by
  obtain ⟨z, hxz, tail⟩ := h
  exact ⟨z, hxz, x, symm hxz, z, hxz, tail⟩

theorem closedOdd_succ {V : Type*} {E : V → V → Prop}
    (symm : ∀ {x y}, E x y → E y x) {k : Nat}
    (h : ClosedOdd E k) : ClosedOdd E (k + 1) := by
  obtain ⟨x, hx⟩ := h
  exact ⟨x, extend_two symm hx⟩

/-- The odd closed-walk lengths of every symmetric relation form an empty set
or a full odd tail, including for relations with loops or infinitely many vertices. -/
theorem odd_walk_spectrum {V : Type*} (E : V → V → Prop)
    (symm : ∀ {x y}, E x y → E y x) :
    (∀ k, ¬ ClosedOdd E k) ∨
      ∃ g, ∀ k, ClosedOdd E k ↔ g ≤ k := by
  classical
  by_cases h : ∃ k, ClosedOdd E k
  · right
    refine ⟨Nat.find h, fun k => ⟨fun hk => Nat.find_min' h hk, ?_⟩⟩
    intro hk
    induction k, hk using Nat.le_induction with
    | base => exact Nat.find_spec h
    | succ k _ ih => exact closedOdd_succ symm ih
  · exact Or.inl (fun k hk => h ⟨k, hk⟩)

end OddWalkSpectrum
