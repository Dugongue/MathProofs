import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Option
import Mathlib.Algebra.Field.Defs

/-!
# Concise padding with one new coordinate

The direct sum construction of Alman, Conner, Michałek and Vassilevska
Williams, *The sharp universal exponent for asymptotic tensor rank*
(Hexagon 2612.05793v1, §8), gives each old index a new partner.
Repeating the old index lets all partners coincide. The new diagonal
entry supplies the last pivot, including in characteristic two.
-/

namespace OnePointPadding

variable {A K : Type*} [DecidableEq A] [Field K]

def pad (T : A → A → A → K) : Option A → Option A → Option A → K
  | some i, some j, some k => T i j k
  | some i, some j, none => if i = j then 1 else 0
  | some i, none, some k => if i = k then 1 else 0
  | none, some j, some k => if j = k then 1 else 0
  | none, none, none => 1
  | _, _, _ => 0

theorem restrict (T : A → A → A → K) (i j k : A) :
    pad T (some i) (some j) (some k) = T i j k := rfl

theorem binary (T : A → A → A → K) (h : ∀ i j k, T i j k = 0 ∨ T i j k = 1)
    (i j k : Option A) : pad T i j k = 0 ∨ pad T i j k = 1 := by
  cases i <;> cases j <;> cases k <;> simp only [pad] <;>
    first | exact h _ _ _ | exact Or.inl trivial | exact Or.inr trivial | (split <;> simp)

theorem symmetric (T : A → A → A → K)
    (h : ∀ i j k, T i j k = T j i k ∧ T i j k = T i k j)
    (i j k : Option A) :
    pad T i j k = pad T j i k ∧ pad T i j k = pad T i k j := by
  cases i <;> cases j <;> cases k <;> first | exact h _ _ _ | simp [pad, eq_comm]

/-- Explicit identity submatrices in all three flattenings. -/
theorem pivots (T : A → A → A → K) (i j : Option A) :
    pad T i j none = (if i = j then 1 else 0) ∧
    pad T j i none = (if i = j then 1 else 0) ∧
    pad T j none i = (if i = j then 1 else 0) := by
  cases i <;> cases j <;> simp [pad, eq_comm]

variable [Fintype A]

def unitAt (i j : Option A) : K := if i = j then 1 else 0

def original (T : A → A → A → K) : Option A → Option A → Option A → K
  | some i, some j, some k => T i j k
  | _, _, _ => 0

/-- One pure tensor plus three pure tensors per old index. -/
theorem cost (T : A → A → A → K) (i j k : Option A) :
    pad T i j k = original T i j k +
      unitAt (K := K) none i * unitAt (K := K) none j * unitAt (K := K) none k +
      ∑ a : A, (unitAt (K := K) (some a) i * unitAt (K := K) (some a) j * unitAt (K := K) none k +
        unitAt (K := K) (some a) i * unitAt (K := K) none j * unitAt (K := K) (some a) k +
        unitAt (K := K) none i * unitAt (K := K) (some a) j * unitAt (K := K) (some a) k) := by
  cases i <;> cases j <;> cases k <;>
    simp [pad, original, unitAt, mul_ite, eq_comm]

end OnePointPadding

