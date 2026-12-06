# Lean proofs of mathematical components

## RankAndOneRowComponents

```lean
namespace RankAndOneRowComponents

def bit (x i : Nat) : Bool := x.testBit i
def wedgeCoord (x v i j : Nat) : Bool :=
  xor (bit x i && bit v j) (bit x j && bit v i)

def exteriorTwo (x v : Nat) : List Bool :=
  [wedgeCoord x v 0 1, wedgeCoord x v 0 2, wedgeCoord x v 0 3,
   wedgeCoord x v 1 2, wedgeCoord x v 1 3, wedgeCoord x v 2 3]

set_option maxRecDepth 4000 in
set_option maxHeartbeats 5000000 in
theorem binary_wedge_fibers :
    ∀ v x y : Fin 16, v.val ≠ 0 →
      ((exteriorTwo x.val v.val = exteriorTwo y.val v.val) ↔
        (x.val = y.val ∨ Nat.xor x.val y.val = v.val)) := by
  decide

def oneRow (a b c : Bool) : Bool := (a || b || c) && !(b && c)

theorem zero_row (a b c : Bool) :
    (oneRow a b c = false) ↔ (b = c ∧ (a = true → b = true)) := by
  cases a <;> cases b <;> cases c <;> decide

theorem first_pin (a b c t : Bool) :
    ((oneRow a b c = true ∧ oneRow t b c = false) →
      (a = true ∧ b = false ∧ c = false)) := by
  cases a <;> cases b <;> cases c <;> cases t <;> decide

theorem long_header (d b c e f t : Bool) :
    ((oneRow d b c = true ∧ oneRow b e f = true ∧ oneRow t e f = false) →
      c = false) := by
  cases d <;> cases b <;> cases c <;> cases e <;> cases f <;> cases t <;> decide

theorem xor_four_nand (a b : Bool) :
    let t := !(a && b)
    let u := !(a && t)
    let v := !(b && t)
    !(u && v) = xor a b := by
  cases a <;> cases b <;> decide

end RankAndOneRowComponents
```

