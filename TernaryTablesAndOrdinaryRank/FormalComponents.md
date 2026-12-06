# Lean proofs of mathematical components

## OneRowFiberCounting

```lean
namespace OneRowFiberCounting

def bits : List Bool := [false, true]
def bit (a : Bool) : Nat := if a then 1 else 0
def one (a b c : Bool) : Bool := decide (bit a + bit b + bit c = 1)
def t (a b c : Bool) : Bool := (a || b || c) && !(b && c)

def hiddenAnd : List (Bool × Bool × Bool × Bool × Bool) :=
  bits.flatMap fun p00 =>
  bits.flatMap fun p01 =>
  bits.flatMap fun p10 =>
  bits.flatMap fun p11 =>
  bits.map fun q => (p00,p01,p10,p11,q)

def extensionCount (a b z : Bool) : Nat :=
  (hiddenAnd.filter fun (p00,p01,p10,p11,q) =>
    one p00 p01 q && one p10 p11 (!q) &&
    one p10 p11 (!a) && one p01 p11 (!b) && (p11 == z)).length

theorem and_unique_extension (a b z : Bool) :
    extensionCount a b z = (if z == (a && b) then 1 else 0) := by
  cases a <;> cases b <;> cases z <;> decide

def optionalBits : List (Bool × Bool × Bool) :=
  bits.flatMap fun s => bits.flatMap fun u => bits.map fun v => (s,u,v)

def stretchCount (x y : Bool) : Nat :=
  (optionalBits.filter fun (s,u,v) => !t s x y && !t u s v).length

theorem parity_stretch_count (x y : Bool) :
    stretchCount x y = (if x != y then 0 else if x then 3 else 1) := by
  cases x <;> cases y <;> decide

end OneRowFiberCounting
```

## TernaryClassification

```lean
namespace TernaryClassification

def bit (n i : Nat) : Bool := n.testBit i

def lifted (mask x : Nat) : Bool :=
  bit mask (x % 8) && (bit x 3 == (bit x 0 ^^ bit x 1 ^^ bit x 2))

def exchanged (mask x y i : Nat) : Bool :=
  !bit (x ^^^ y) i ||
    (List.range 4).any (fun j =>
       (i != j) && bit (x ^^^ y) j &&
       lifted mask (x ^^^ (2 ^ i) ^^^ (2 ^ j)))

def exchangeChecks (mask : Nat) : Bool :=
  (List.range 16).all (fun x =>
    (List.range 16).all (fun y =>
      !(lifted mask x && lifted mask y) ||
      (List.range 4).all (exchanged mask x y)))

theorem parity_lift_exchange :
    [6, 249, 9, 246].all exchangeChecks = true := by decide

def tableOf (arity n mask : Nat) (predicate : Nat → Bool) : Bool :=
  (List.range (2 ^ n)).all (fun u =>
     bit mask u == (List.range (2 ^ (arity - n))).any (fun v => predicate (u + (2 ^ n) * v)))

def test (mask u a b c : Nat) : Bool :=
  bit mask ((if bit u a then 1 else 0) +
            (if bit u b then 2 else 0) +
            (if bit u c then 4 else 0))

theorem ordered30_demand_gadgets :
    (tableOf 5 3 31 (fun u => !test 30 u 3 0 4 && test 30 u 4 1 2) &&
    tableOf 5 3 254 (fun u => !test 30 u 3 4 0 && test 30 u 1 2 4)) = true := by decide

theorem ordered45_demand_gadgets :
    (tableOf 5 3 31 (fun u => test 45 u 3 4 0 && test 45 u 4 1 2) &&
    tableOf 6 3 254 (fun u => test 45 u 3 4 0 && test 45 u 1 5 4 && !test 45 u 2 5 3)) = true := by decide

end TernaryClassification
```

