import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic

/-! The numerator matrices of a free pair of rational unit quaternions modulo five. -/
namespace QuaternionReduction

abbrev Letter := Fin 4
abbrev F := ZMod 5

private instance : Fact (Nat.Prime 5) := ⟨by decide⟩
abbrev Mat := Matrix (Fin 2) (Fin 2) F

/-- The letters are the first generator and its inverse, then the second pair. -/
def inverseLetter : Letter → Letter := ![1, 0, 3, 2]

def column : Letter → Fin 2 → F := ![![1, 0], ![0, 1], ![3, 1], ![3, 4]]

def row : Letter → Fin 2 → F := ![![1, 0], ![0, 1], ![1, 3], ![1, 2]]

def outer (a b : Letter) : Mat := Matrix.vecMulVec (column a) (row b)

def numerator : Letter → Mat :=
  ![!![1, 0; 0, 0], !![0, 0; 0, 1], !![3, 4; 1, 3], !![3, 1; 4, 3]]

def reducedFrom (a : Letter) : List Letter → Prop
  | [] => True
  | b :: rest => b ≠ inverseLetter a ∧ reducedFrom b rest

private theorem single_outer : ∀ a : Letter, numerator a = outer a a := by decide

private theorem outer_nonzero : ∀ a b : Letter, outer a b ≠ 0 := by decide

private theorem step : ∀ a b c : Letter, b ≠ inverseLetter a →
    ∃ k : F, k ≠ 0 ∧ numerator a * outer b c = k • outer a c := by
  decide

private theorem product_shape (a : Letter) (xs : List Letter) (h : reducedFrom a xs) :
    ∃ (b : Letter) (k : F), k ≠ 0 ∧
      ((a :: xs).map numerator).prod = k • outer a b := by
  induction xs generalizing a with
  | nil =>
    exact ⟨a, 1, by decide, by simpa using single_outer a⟩
  | cons b rest ih =>
    obtain ⟨c, t, ht, hc⟩ := ih b h.2
    obtain ⟨s, hs, he⟩ := step a b c h.1
    refine ⟨c, t * s, mul_ne_zero ht hs, ?_⟩
    change numerator a * ((b :: rest).map numerator).prod = _
    rw [hc, mul_smul_comm, he, smul_smul]

/-- Every nonempty freely reduced word has a nonzero numerator modulo five. -/
theorem reduced_word_nonzero (a : Letter) (xs : List Letter) (h : reducedFrom a xs) :
    ((a :: xs).map numerator).prod ≠ 0 := by
  obtain ⟨b, k, hk, hw⟩ := product_shape a xs h
  rw [hw]
  exact smul_ne_zero hk (outer_nonzero a b)

end QuaternionReduction