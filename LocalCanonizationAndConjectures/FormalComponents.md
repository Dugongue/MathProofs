# Lean proofs of mathematical components

## CanonizationNAE

```lean
namespace CanonizationNAE

def nae (a b c : Bool) : Bool := !(a == b && b == c)

def nae4 (a b c d : Bool) : Bool := !(a == b && b == c && c == d)

theorem nae_identities (a b c d p : Bool) :
    (nae a b c = false ↔ a = b ∧ b = c) ∧
    nae a b c = (a ^^ b ^^ c ^^ (a && b) ^^ (a && c) ^^ (b && c)) ∧
    nae4 a b c d = ((nae a b false && nae true c d) ||
      (nae a b true && nae false c d)) ∧
    nae4 a b c p = ((a ^^ p) || (b ^^ p) || (c ^^ p)) ∧
    nae a p p = (a ^^ p) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases p <;> decide

theorem output_parity
    (short long output bound : Nat)
    (hshort : short % 2 = 1) (hlong : long % 2 = 0)
    (hclock : bound < long)
    (hvalid : output = short ∨ output = long)
    (hforce : output ≤ bound) : output % 2 = 1 := by
  rcases hvalid with h | h
  · rw [h, hshort]
  · exact False.elim ((Nat.not_le_of_gt hclock) (h ▸ hforce))

end CanonizationNAE
```

## LocalListIntersection

```lean
namespace LocalListIntersection

inductive Vertex (α : Type) where
  | short (a : α)
  | long (first second : Option α)

def entries {α : Type} : Vertex α → List (Option α)
  | .short a => [some a]
  | .long (some a) (some b) => [some a, some b]
  | .long (some a) none => [none, some a]
  | .long none (some b) => [none, some b]
  | .long none none => [none]

theorem exists_entry {α : Type} (v : Vertex α) : ∃ a, a ∈ entries v := by
  cases v with
  | short a => exact ⟨some a, by simp [entries]⟩
  | long a b =>
    cases a <;> cases b <;> simp [entries]

theorem covers_pair {α : Type} (a b : Option α) :
    ∃ w : Vertex α, a ∈ entries w ∧ b ∈ entries w := by
  refine ⟨.long a b, ?_⟩
  cases a <;> cases b <;> simp [entries]

def Intersects {α : Type} (u v : Vertex α) : Prop :=
  ∃ a, a ∈ entries u ∧ a ∈ entries v

theorem at_most_two {α : Type} (u v : Vertex α) :
    ∃ w, Intersects u w ∧ Intersects w v := by
  obtain ⟨a, ha⟩ := exists_entry u
  obtain ⟨b, hb⟩ := exists_entry v
  obtain ⟨w, hw₁, hw₂⟩ := covers_pair a b
  exact ⟨w, ⟨a, ha, hw₁⟩, ⟨b, hw₂, hb⟩⟩

end LocalListIntersection
```

## SixDimensionalQuadraticPencil

```lean
namespace SixDimensionalQuadraticPencil

def matrices : List (List Nat) :=
  [[44, 32, 9, 21, 8, 3], [52, 16, 25, 20, 15, 1], [36, 8, 49, 34, 4, 13]]

def parity6 (n : Nat) : Bool :=
  (List.range 6).foldl (fun p j => p ^^ n.testBit j) false

def applyMatrix (matrix : List Nat) (v : Nat) : Nat :=
  (matrix.zipIdx).foldl (fun u row =>
    u + (if parity6 (row.1 &&& v) then 2 ^ row.2 else 0)) 0

def dot (v w : Nat) : Bool := parity6 (v &&& w)

def value (v w : Nat) : Nat :=
  (matrices.zipIdx).foldl (fun out mat =>
    out + (if dot v (applyMatrix mat.1 w) then 2 ^ mat.2 else 0)) 0

def nonzeroCoordinates : List Nat := (List.range 64).drop 1

def nonsingular (coefficient : Nat) : Bool :=
  nonzeroCoordinates.all fun v =>
    (matrices.zipIdx).foldl (fun acc mat =>
      acc ^^^ (if coefficient.testBit mat.2 then applyMatrix mat.1 v else 0)) 0 != 0

def notIsotropicKernel (v : Nat) : Bool :=
  let ker := (List.range 64).filter (fun x => value v x == 0)
  match ker.find? (fun x => x != 0 && x != v) with
  | none => false
  | some x =>
    match ker.find? (fun y => y != 0 && y != v && y != x && y != (v ^^^ x)) with
    | none => false
    | some y => value x y != 0

set_option maxRecDepth 20000 in
set_option maxHeartbeats 2000000 in
theorem allSevenNondegenerate : ((List.range 8).drop 1).all nonsingular = true := by
  decide

set_option maxRecDepth 20000 in
set_option maxHeartbeats 2000000 in
theorem allAnnihilatorsFailIsotropy : nonzeroCoordinates.all notIsotropicKernel = true := by
  decide

end SixDimensionalQuadraticPencil
```

## FibonacciResiduePeriod

```lean
import Init.Omega

namespace SparseFibonacci

def fib : Nat → Int
  | 0 => 0
  | 1 => 1
  | n + 2 => fib (n + 1) + fib n

def norm (a b : Int) : Int := a*a - a*b - b*b

theorem norm_step (a b : Int) : norm (a+b) a = - norm a b := by
  simp only [norm, Int.add_mul, Int.mul_add, Int.mul_comm b a]
  omega

theorem alternating (n : Nat) : norm (fib (n+2)) (fib (n+1)) = - norm (fib (n+1)) (fib n) := by
  rw [show fib (n+2) = fib (n+1) + fib n by rfl]
  exact norm_step _ _

theorem norm_even (n : Nat) : norm (fib (2*n+1)) (fib (2*n)) = 1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    have step := alternating (2*n + 1)
    have prior := alternating (2*n)
    rw [prior, ih] at step
    rw [show 2 * (n + 1) + 1 = 2 * n + 1 + 2 by omega,
      show 2 * (n + 1) = 2 * n + 1 + 1 by omega]
    simpa using step

theorem residue_period_entries (n : Nat) :
    let a := fib (2*n+3)
    let b := fib (2*n+2)
    let c := fib (2*n+1)
    (a*a+b*b-1 = b*(a+b+b)) ∧
    (a*b+b*c = b*(a+c)) ∧
    (c*c+b*b-1 = b*(b+b-c)) := by
  dsimp
  let c := fib (2*n+1)
  let b := fib (2*n+2)
  change ((b+c)*(b+c)+b*b-1 = b*((b+c)+b+b)) ∧
    ((b+c)*b+b*c = b*((b+c)+c)) ∧
    (c*c+b*b-1 = b*(b+b-c))
  have h := norm_even (n+1)
  have hn : 2*(n+1)+1 = 2*n+3 := by omega
  have hm : 2*(n+1) = 2*n+2 := by omega
  rw [hn,hm] at h
  change norm (b+c) b = 1 at h
  simp only [norm, Int.add_mul, Int.mul_add, Int.mul_comm c b] at h
  simp only [Int.add_mul, Int.mul_add, Int.mul_sub, Int.mul_comm c b]
  exact ⟨by omega, True.intro, by omega⟩

end SparseFibonacci

#print axioms SparseFibonacci.residue_period_entries
```

