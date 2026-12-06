# Lean proofs of mathematical components

## PlanarTernaryGadgets

```lean
namespace PlanarTernaryGadgets

def tab (a b c : Bool) : Bool :=
  (a || b || c) && !(b && c)

def someBit (f : Bool → Bool) : Bool :=
  f false || f true

def binaryEq (x y : Bool) : Bool :=
  someBit fun u => !(tab u x y)

def threeWayEq (x y z : Bool) : Bool :=
  someBit fun u =>
    someBit fun v =>
      someBit fun w => !(tab u v x) && !(tab v w y) && !(tab w u z)

def pinOne (a : Bool) : Bool :=
  someBit fun b =>
    someBit fun c => tab a b c && binaryEq b c

def pinZero (c : Bool) : Bool :=
  someBit fun a =>
    someBit fun b => tab a b c && pinOne b

def disjunction (a b c : Bool) : Bool :=
  someBit fun b' =>
    someBit fun c' =>
      (someBit fun t => !(tab b' b t)) &&
      (someBit fun s => !(tab c' c s)) &&
      tab a b' c'

theorem binary_eq (x y : Bool) : binaryEq x y = (x == y) := by
  cases x <;> cases y <;> decide

theorem three_way_eq (x y z : Bool) :
    threeWayEq x y z = ((x == y) && (y == z)) := by
  cases x <;> cases y <;> cases z <;> decide

theorem pins (x : Bool) : pinOne x = x ∧ pinZero x = !x := by
  cases x <;> decide

theorem disjunction_and_readout (a b c : Bool) :
    disjunction a b c = (a || b || c) ∧
    tab false b c = (b ^^ c) ∧ tab a false false = a := by
  cases a <;> cases b <;> cases c <;> decide

def nand (x y : Bool) : Bool := !(x && y)

def xorNetwork (a b : Bool) : Bool :=
  let t := nand a b
  nand (nand a t) (nand b t)

theorem gates (a b z : Bool) :
    xorNetwork a b = (a ^^ b) ∧
    ((!a || !b || !z) && (a || z) && (b || z)) = (z == nand a b) := by
  cases a <;> cases b <;> cases z <;> decide

end PlanarTernaryGadgets
```

## SymmetricPlanarTables

```lean
namespace SymmetricPlanarTables

def weightGap (w0 w1 w2 w3 : Bool) : Bool :=
  w0 && !w1 && !w2 && w3

theorem exceptional_weight_sets (w0 w1 w2 w3 : Bool) :
    (weightGap w0 w1 w2 w3 || weightGap (!w0) (!w1) (!w2) (!w3)) =
      ((w0 == w3) && (w1 == w2) && !(w0 == w1)) := by
  cases w0 <;> cases w1 <;> cases w2 <;> cases w3 <;> decide

def edge (a b : Bool) : Nat := if a == b then 0 else 1

theorem triangle_score (a b c : Bool) :
    edge a b + edge b c + edge c a =
      if (a == b) && (b == c) then 0 else 2 := by
  cases a <;> cases b <;> cases c <;> decide

end SymmetricPlanarTables
```

## AndParityOwnership

```lean
namespace AndParityOwnership

abbrev Bits := Fin 8
def andVertex (a : Bits) : Prop := a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 7
instance (a : Bits) : Decidable (andVertex a) := inferInstanceAs (Decidable (_ ∨ _))
def difference (a b : Bits) : Nat := a.val ^^^ b.val

set_option maxRecDepth 30000 in
set_option maxHeartbeats 3000000 in
theorem differenceDeterminesPair :
    ∀ a b c d : Bits,
      andVertex a → andVertex b → andVertex c → andVertex d →
      a ≠ b → difference a b = difference c d →
      (a = c ∧ b = d) ∨ (a = d ∧ b = c) := by
  decide

end AndParityOwnership
```

