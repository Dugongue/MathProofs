# Lean proofs of mathematical components

## OneRowCofacial

```lean
namespace OneRowCofacial

def row (a b c : Bool) : Bool :=
  (a || b || c) && !(b && c)

def crossing (a b : Bool) : Int :=
  if a == b then 0 else 1

def triangle (a b c : Bool) : Int :=
  crossing a b + crossing b c + crossing c a

def oneScore (a b c p : Bool) : Int :=
  triangle a b c + triangle p b c

def zeroScore (a b c p : Bool) : Int :=
  -crossing a b + crossing a p - crossing b p - crossing b c

theorem scores_bounded (a b c p : Bool) :
    oneScore a b c p ≤ 4 ∧ zeroScore a b c p ≤ 0 := by
  cases a <;> cases b <;> cases c <;> cases p <;> decide

theorem scores_characterize (a b c : Bool) :
    ((oneScore a b c true = 4) ↔ (row a b c = true)) ∧
    ((zeroScore a b c true = 0) ↔ (row a b c = false)) := by
  cases a <;> cases b <;> cases c <;> decide

end OneRowCofacial
```

