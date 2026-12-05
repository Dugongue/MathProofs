# Kernel-checked ternary census

A profile has one bit for each of AND, OR, majority and ternary xor, and a fifth bit for exchange in both output relations. A library passes a tractability test exactly when its profiles have a nonzero bitwise intersection. For majority, failure is a cube center whose three neighbors all have the opposite label. For exchange, a failure uses an antipodal equal-label pair and a forbidden first flip with both allowed directions of repair missing. The affine test follows because two nonempty affine fibers partitioning eight points must be disjoint parallel planes of four points each. Constant tables satisfy the same test. Thus the calculation on the cube computes the operation and exchange profiles used in the written dichotomy. Inclusion-minimal libraries use distinct profiles. The two theorems check the histogram and the sums of profile multiplicities for singletons, pairs and triples.

```lean
import Lean

namespace MixedCensus

def rows : List Nat := List.range 8

def preservesBinary (table : Nat) (op : Nat → Nat → Nat) : Bool :=
  rows.all fun x => rows.all fun y =>
    table.testBit x != table.testBit y || table.testBit (op x y) == table.testBit x

-- In the three-cube a majority obstruction is a row with three opposite neighbors.
def majorityOK (table : Nat) : Bool :=
  rows.all fun x => [1,2,4].any fun j => table.testBit x == table.testBit (x ^^^ j)

-- Both fibers are ternary-xor closed exactly for affine Boolean functions.
-- On three coordinates, affine functions are exactly the tables even on all square faces.
def affineOK (table : Nat) : Bool :=
  ([1,2,4] : List Nat).all fun i => ([1,2,4] : List Nat).all fun j =>
    i >= j || rows.all fun x =>
      (table.testBit x != table.testBit (x ^^^ i)) ==
        (table.testBit (x ^^^ j) != table.testBit (x ^^^ i ^^^ j))

-- A failed exchange in the three-cube uses antipodal equal-output rows.
def exchangeOK (table : Nat) : Bool :=
  rows.all fun x =>
    table.testBit x != table.testBit (x ^^^ 7) ||
    ([1,2,4] : List Nat).all fun i =>
      table.testBit x == table.testBit (x ^^^ i) ||
      ([1,2,4] : List Nat).any fun j =>
        j != i && table.testBit x == table.testBit (x ^^^ i ^^^ j)

def profile (f : Nat) : Nat :=
  (preservesBinary f (· &&& ·)).toNat + 2 * (preservesBinary f (· ||| ·)).toNat +
  4 * (majorityOK f).toNat + 8 * (affineOK f).toNat + 16 * (exchangeOK f).toNat

def block (i : Nat) := (List.range 16).map fun j => profile (16*i+j)
def allProfiles := (List.range 16).flatMap block
def counts (ls : List Nat) := (List.range 32).map fun p => ls.count p

set_option maxRecDepth 40000
set_option maxHeartbeats 12000000

private theorem block0 : block 0 = [31,18,18,22,18,22,16,4,17,16,23,6,23,6,6,31] := by decide
private theorem block1 : block 1 = [18,22,16,4,16,4,16,20,0,0,0,4,0,4,0,4] := by decide
private theorem block2 : block 2 = [17,16,23,6,0,0,0,4,16,16,5,20,0,0,4,5] := by decide
private theorem block3 : block 3 = [23,6,6,31,0,4,0,4,0,0,4,5,28,0,0,21] := by decide
private theorem block4 : block 4 = [17,16,0,0,23,6,0,4,16,16,0,0,5,20,4,5] := by decide
private theorem block5 : block 5 = [23,6,0,4,6,31,0,4,0,0,28,0,4,5,0,21] := by decide
private theorem block6 : block 6 = [16,16,0,0,0,0,28,0,16,24,0,16,0,16,0,16] := by decide
private theorem block7 : block 7 = [5,20,4,5,4,5,0,21,0,16,0,16,0,16,0,17] := by decide
private theorem block8 : block 8 = [17,0,16,0,16,0,16,0,21,0,5,4,5,4,20,5] := by decide
private theorem block9 : block 9 = [16,0,16,0,16,0,24,16,0,28,0,0,0,0,16,16] := by decide
private theorem block10 : block 10 = [21,0,5,4,0,28,0,0,4,0,31,6,4,0,6,23] := by decide
private theorem block11 : block 11 = [5,4,20,5,0,0,16,16,4,0,6,23,0,0,16,17] := by decide
private theorem block12 : block 12 = [21,0,0,28,5,4,0,0,4,0,4,0,31,6,6,23] := by decide
private theorem block13 : block 13 = [5,4,0,0,20,5,16,16,4,0,0,0,6,23,16,17] := by decide
private theorem block14 : block 14 = [4,0,4,0,4,0,0,0,20,16,4,16,4,16,22,18] := by decide
private theorem block15 : block 15 = [31,6,6,23,6,23,16,17,4,16,22,18,22,18,18,31] := by decide

theorem cube_profiles : counts allProfiles = [80,0,0,0,36,18,18,0,0,0,0,0,0,0,0,0,40,8,8,0,8,6,6,12,2,0,0,0,6,0,0,8] := by
  change counts (block 0 ++ block 1 ++ block 2 ++ block 3 ++ block 4 ++ block 5 ++ block 6 ++ block 7 ++ block 8 ++ block 9 ++ block 10 ++ block 11 ++ block 12 ++ block 13 ++ block 14 ++ block 15 ++ []) = _
  rw [block0, block1, block2, block3, block4, block5, block6, block7, block8, block9, block10, block11, block12, block13, block14, block15]
  decide

end MixedCensus

namespace MixedCensus

abbrev Bin := Nat × Nat

def survivingBins (hist : List Nat) : List Bin :=
  ((List.range hist.length).zip hist).filter (fun entry => entry.2 != 0 && entry.1 != 0)

def disjointWeight (p : Nat) (remaining : List Bin) : Nat :=
  (remaining.map fun (q,n) => if (p &&& q) == 0 then n else 0).sum

def pairCount : List Bin → Nat
  | [] => 0
  | (p,n) :: tail => n * disjointWeight p tail + pairCount tail

def thirdWeight (p q : Nat) (remaining : List Bin) : Nat :=
  (remaining.map fun (r,n) =>
    if (p &&& q &&& r) == 0 && (p &&& r) != 0 && (q &&& r) != 0 then n else 0).sum

def pairsCompleting (p : Nat) : List Bin → Nat
  | [] => 0
  | (q,n) :: tail =>
    (if (p &&& q) != 0 then n * thirdWeight p q tail else 0) + pairsCompleting p tail

def tripleCount : List Bin → Nat
  | [] => 0
  | (p,n) :: tail => n * pairsCompleting p tail + tripleCount tail

def obstructions (hist : List Nat) : Nat × Nat × Nat :=
  let bins := survivingBins hist
  (hist.headD 0, pairCount bins, tripleCount bins)

set_option maxRecDepth 30000
set_option maxHeartbeats 5000000
theorem minimal_counts : obstructions (counts allProfiles) = (80,3888,5760) := by
  rw [cube_profiles]
  decide

end MixedCensus
```
