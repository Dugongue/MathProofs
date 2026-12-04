# Lean lemmas for paired readout

The Lean file proves the Boolean readout identity and the selector multiplicities, including their product on an arbitrary edge list. The graph encoding and complexity theorem have written proofs.

```lean
import Init

namespace PairedReadout

/-- Measuring the correct basis forces its recorded bit. The other bit is free. -/
def compatible (a c y₀ y₁ : Bool) : Bool :=
  if a ^^ c then a == y₁ else a == y₀

/-- The outcome pair imposes one linear equation over the two-element field. -/
theorem compatible_eq_selected_form (a c y₀ y₁ : Bool) :
    compatible a c y₀ y₁ = ((if y₀ ^^ y₁ then c else a) == y₀) := by
  cases a <;> cases c <;> cases y₀ <;> cases y₁ <;> decide

/-- Number of ways to select a vanishing form from a pair of bit values. -/
def multiplicity (a b : Bool) : Nat :=
  (if a then 0 else 1) + (if b then 0 else 1)

theorem guard_multiplicity (v anchor : Bool) :
    multiplicity v (v ^^ anchor) = (if anchor then 1 else if v then 0 else 2) := by
  cases v <;> cases anchor <;> decide

theorem edge_multiplicity (a b : Bool) :
    multiplicity a b * multiplicity (!a) false * multiplicity (!b) false =
      (if a && b then 0 else 2) := by
  cases a <;> cases b <;> decide

def edgeFactors (edges : List (Bool × Bool)) : List Nat :=
  edges.map fun e =>
    multiplicity e.1 e.2 * multiplicity (!e.1) false * multiplicity (!e.2) false

/-- For a cut with anchor bit one, the number of compatible selectors from the
three-register edge gadgets is two per edge exactly on independent assignments. -/
theorem balanced_edge_product (edges : List (Bool × Bool)) :
    (edgeFactors edges).prod =
      if edges.all (fun e => !(e.1 && e.2)) then 2 ^ edges.length else 0 := by
  induction edges with
  | nil => simp [edgeFactors]
  | cons e es ih =>
    cases e with
    | mk a b =>
      change
        (multiplicity a b * multiplicity (!a) false * multiplicity (!b) false) *
            (edgeFactors es).prod =
          if !(a && b) && es.all (fun pair => !(pair.1 && pair.2)) then
            2 ^ (es.length + 1)
          else 0
      rw [edge_multiplicity, ih]
      cases a <;> cases b <;> cases es.all (fun pair => !(pair.1 && pair.2)) <;>
        simp [Nat.pow_succ, Nat.mul_comm]
end PairedReadout
```
