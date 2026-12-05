# Lean proofs of two components

## MissingLastUnit

```lean
import Init.Omega

namespace QuadraticSharpness

def basisBit (i : Nat) (b : Bool) : Nat → Bool :=
  fun j => if j = i then b else false

def add (u v : Nat → Bool) : Nat → Bool := fun j => u j ^^ v j

def dot (a b : Nat → Bool) : Nat → Bool
  | 0 => false
  | n + 1 => dot a b n ^^ (a n && b n)

theorem xor_distribute (a b c : Bool) : (a && (b ^^ c)) = ((a && b) ^^ (a && c)) := by
  cases a <;> cases b <;> cases c <;> decide

theorem xor_reorder (a b c d : Bool) : ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem dot_add (a u v : Nat → Bool) (n : Nat) :
    dot a (add u v) n = (dot a u n ^^ dot a v n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [dot, add, xor_distribute, ih]
    exact xor_reorder _ _ _ _

theorem dot_basis (a : Nat → Bool) (i n : Nat) (b : Bool) :
    dot a (basisBit i b) n = if i < n then a i && b else false := by
  induction n with
  | zero => simp [dot]
  | succ n ih =>
    simp only [dot, ih, basisBit]
    by_cases h : n = i
    · subst i
      simp
    · have hh : i < n + 1 ↔ i < n := by omega
      simp [h, hh]

def normal (a : Nat → Bool) (r : Nat) : Nat → Bool :=
  fun j => if j = r then true else a j

inductive Column (a : Nat → Bool) (r : Nat) : (Nat → Bool) → Prop
  | diag (i : Nat) (hi : i < r) (b : Bool) :
      Column a r (basisBit i (b && !a i))
  | tail (i : Nat) (hi : i < r) (b : Bool) :
      Column a r (add (basisBit i b) (basisBit r (b && a i)))
  | edge (i j : Nat) (hi : i < r) (hj : j < r) (b : Bool) :
      Column a r (add (basisBit i (b && a j)) (basisBit j (b && a i)))

theorem column_orthogonal (a : Nat → Bool) (r : Nat) {c : Nat → Bool}
    (h : Column a r c) : dot (normal a r) c (r + 1) = false := by
  cases h with
  | diag i hi b =>
    have hlt : i < r + 1 := by omega
    have hne : i ≠ r := by omega
    simp only [dot_basis, hlt, if_true, normal, hne, if_false]
    cases a i <;> cases b <;> decide
  | tail i hi b =>
    have hlt : i < r + 1 := by omega
    have hr : r < r + 1 := by omega
    have hne : i ≠ r := by omega
    simp only [dot_add, dot_basis, hlt, hr, if_true, normal, hne, if_false]
    cases a i <;> cases b <;> decide
  | edge i j hi hj b =>
    have hli : i < r + 1 := by omega
    have hlj : j < r + 1 := by omega
    have hni : i ≠ r := by omega
    have hnj : j ≠ r := by omega
    simp only [dot_add, dot_basis, hli, hlj, if_true, normal, hni, hnj, if_false]
    cases a i <;> cases a j <;> cases b <;> decide

def combine : List (Nat → Bool) → Nat → Bool
  | [] => fun _ => false
  | c :: cs => add c (combine cs)

theorem dot_zero (a : Nat → Bool) (n : Nat) : dot a (fun _ => false) n = false := by
  induction n with
  | zero => rfl
  | succ n ih => simp [dot, ih]

theorem missing_last_unit (a : Nat → Bool) (r : Nat) (columns : List (Nat → Bool))
    (h : ∀ c, c ∈ columns → Column a r c) : combine columns ≠ basisBit r true := by
  have hz : dot (normal a r) (combine columns) (r + 1) = false := by
    induction columns with
    | nil => exact dot_zero _ _
    | cons c cs ih =>
      have hc := column_orthogonal a r (h c (List.mem_cons_self))
      have ht := ih (fun c' h' => h c' (List.mem_cons_of_mem c h'))
      simp [combine, dot_add, hc, ht]
  intro e
  have hr : r < r + 1 := by omega
  rw [e, dot_basis] at hz
  simp [hr, normal] at hz

end QuadraticSharpness
```

## SparseIndependentSetSignatures

```lean
namespace SparseIndependentSetSignatures

structure Mat₂ where
  a : Int
  b : Int
  c : Int
  d : Int
deriving DecidableEq

def mm (x y : Mat₂) : Mat₂ :=
  ⟨x.a*y.a + x.b*y.c, x.a*y.b + x.b*y.d,
   x.c*y.a + x.d*y.c, x.c*y.b + x.d*y.d⟩

def A : Mat₂ := ⟨1, 1, 1, 0⟩

def D (w : Int) : Mat₂ := ⟨1, 0, 0, w⟩

def edgeStep : Mat₂ := mm A (D (-1))

def power (x : Mat₂) : Nat → Mat₂
  | 0 => ⟨1, 0, 0, 1⟩
  | n + 1 => mm (power x n) x

theorem period_three : power edgeStep 3 = ⟨-1, 0, 0, -1⟩ := by decide

theorem period_six : power edgeStep 6 = ⟨1, 0, 0, 1⟩ := by decide

theorem subdivision_signature (s : Int) :
    mm (mm A (D (s-1))) A = ⟨s, 1, 1, 1⟩ := by
  simp [mm, A, D]
  omega

theorem three_internal_vertices (a c : Int) :
    mm (mm (mm (mm (mm (mm A (D a)) A) (D (-1))) A) (D c)) A =
      ⟨a+(1+a)*c, a, c, 0⟩ := by
  simp [mm, A, D, Int.add_assoc]
  congr 1 <;> omega

end SparseIndependentSetSignatures

#print axioms SparseIndependentSetSignatures.period_three
#print axioms SparseIndependentSetSignatures.period_six
#print axioms SparseIndependentSetSignatures.subdivision_signature
#print axioms SparseIndependentSetSignatures.three_internal_vertices
```

