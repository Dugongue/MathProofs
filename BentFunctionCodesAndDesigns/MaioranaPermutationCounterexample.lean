import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.CharP.Two
import Mathlib.Algebra.Module.Equiv.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

open scoped BigOperators

/-!
The five-variable permutation pair used to disprove Conjecture 1 of Langevin
and Polujan, “Some classification results on Maiorana–McFarland bent functions”.
The finite checks use kernel reduction. The affine-inequivalence proof uses
the transformation law of second differences.
-/

namespace MaioranaPermutationCounterexample

abbrev Bit := ZMod 2
abbrev V := Fin 5 → Bit

def original (x : V) : V :=
  ![x 0 + x 1 * x 3 + x 2 * x 4, x 1, x 2, x 3, x 4]

def transposed (x : V) : V :=
  ![x 0, x 1 + x 0 * x 3, x 2 + x 0 * x 4, x 3, x 4]

def axis (i : Fin 5) : V := fun j => if j = i then 1 else 0

def dot (x y : V) : Bit := ∑ i : Fin 5, x i * y i

def headSwap (x y : V) : V := ![y 0, y 1, y 2, x 3, x 4]

def swap : V × V → V × V := fun (x, y) => (headSwap x y, headSwap y x)

theorem original_involutive : ∀ x : V, original (original x) = x := by
  decide +kernel

theorem transposed_involutive : ∀ x : V, transposed (transposed x) = x := by
  decide +kernel

theorem swap_involutive (x y : V) : swap (swap (x, y)) = (x, y) := by
  apply Prod.ext <;> funext i <;> fin_cases i <;> rfl

theorem supports_swap (x y : V) :
    dot x (original y) = dot (headSwap x y) (transposed (headSwap y x)) := by
  simp [dot, original, transposed, headSwap, Fin.sum_univ_succ]; ring

def secondDiff (p : V → V) (z a b : V) : V :=
  p z + p (z + a) + (p (z + b) + p (z + a + b))

def AffineDoubleEquiv (p q : V → V) : Prop :=
  ∃ (A B : V ≃ₗ[Bit] V) (c d : V), ∀ z, q z = B (p (A z + c)) + d

theorem affine_secondDiff {p q : V → V} {A B : V ≃ₗ[Bit] V} {c d : V}
    (h : ∀ z, q z = B (p (A z + c)) + d) (z a b : V) :
    secondDiff q z a b = B (secondDiff p (A z + c) (A a) (A b)) := by
  have ha : A (z + a) + c = A z + c + A a := by
    rw [map_add]
    abel
  have hb : A (z + b) + c = A z + c + A b := by
    rw [map_add]
    abel
  have hab : A (z + a + b) + c = A z + c + A a + A b := by
    simp only [map_add]
    abel
  have hd : d + d = 0 := by
    funext i
    exact CharTwo.add_self_eq_zero (d i)
  unfold secondDiff
  rw [h z, h (z + a), h (z + b), h (z + a + b), ha, hb, hab]
  simp only [map_add]
  calc
    _ = (B (p (A z + c)) + B (p (A z + c + A a)) +
          (B (p (A z + c + A b)) + B (p (A z + c + A a + A b)))) +
          ((d + d) + (d + d)) := by abel
    _ = _ := by simp only [hd, add_zero]

private theorem cancelAffine (u v w : Bit) :
    u + (u + v) + ((u + w) + (u + v + w)) = 0 := by
  calc
    _ = (u + u) + (u + u) + (v + v) + (w + w) := by abel
    _ = 0 := by simp only [CharTwo.add_self_eq_zero]

private theorem bit_cases (u : Bit) : u = 0 ∨ u = 1 :=
  (show ∀ v : Bit, v = 0 ∨ v = 1 by decide +kernel) u

theorem original_secondDiff (z a b : V) :
    secondDiff original z a b = 0 ∨ secondDiff original z a b = axis 0 := by
  have htail (i : Fin 5) (hi : i ≠ 0) : secondDiff original z a b i = 0 := by
    fin_cases i
    · exact (hi rfl).elim
    all_goals exact cancelAffine _ _ _
  rcases bit_cases (secondDiff original z a b 0) with h | h
  · left
    funext i
    by_cases hi : i = 0
    · subst i
      exact h
    · exact htail i hi
  · right
    funext i
    by_cases hi : i = 0
    · subst i
      simpa [axis] using h
    · simpa only [axis, if_neg hi] using htail i hi

theorem transposed_axis_one : secondDiff transposed 0 (axis 0) (axis 3) = axis 1 := by
  decide +kernel

theorem transposed_axis_two : secondDiff transposed 0 (axis 0) (axis 4) = axis 2 := by
  decide +kernel

theorem no_affine_double_equiv : ¬ AffineDoubleEquiv original transposed := by
  rintro ⟨A, B, c, d, h⟩
  have h1 := affine_secondDiff h 0 (axis 0) (axis 3)
  have h2 := affine_secondDiff h 0 (axis 0) (axis 4)
  rw [transposed_axis_one, map_zero, zero_add] at h1
  rw [transposed_axis_two, map_zero, zero_add] at h2
  have ne1 : axis 1 ≠ (0 : V) := by decide +kernel
  have ne2 : axis 2 ≠ (0 : V) := by decide +kernel
  have ne12 : axis 1 ≠ axis 2 := by decide +kernel
  rcases original_secondDiff c (A (axis 0)) (A (axis 3)) with h0 | he1
  · exact ne1 (by simpa only [h0, map_zero] using h1)
  · rcases original_secondDiff c (A (axis 0)) (A (axis 4)) with h0 | he2
    · exact ne2 (by simpa only [h0, map_zero] using h2)
    · rw [he1] at h1
      rw [he2] at h2
      exact ne12 (h1.trans h2.symm)

theorem counterexample :
    Function.Bijective original ∧ Function.Bijective transposed ∧
      (∀ x y : V, dot x (original y) =
        dot (headSwap x y) (transposed (headSwap y x))) ∧
      ¬ AffineDoubleEquiv original transposed :=
  ⟨(show Function.Involutive original from original_involutive).bijective,
    (show Function.Involutive transposed from transposed_involutive).bijective,
    supports_swap, no_affine_double_equiv⟩


def swapLinear : (V × V) ≃ₗ[Bit] (V × V) where
  toFun := swap
  invFun := swap
  left_inv := fun ⟨x, y⟩ => swap_involutive x y
  right_inv := fun ⟨x, y⟩ => swap_involutive x y
  map_add' := by
    rintro ⟨x, y⟩ ⟨u, v⟩
    apply Prod.ext <;> funext i <;> fin_cases i <;> rfl
  map_smul' := by
    rintro a ⟨x, y⟩
    apply Prod.ext <;> funext i <;> fin_cases i <;> rfl

theorem linear_counterexample :
    Function.Bijective original ∧ Function.Bijective transposed ∧
      (∃ T : (V × V) ≃ₗ[Bit] (V × V), ∀ x y : V,
        dot x (original y) = dot (T (x, y)).1 (transposed (T (x, y)).2)) ∧
      ¬ AffineDoubleEquiv original transposed := by
  exact ⟨counterexample.1, counterexample.2.1,
    ⟨swapLinear, supports_swap⟩, counterexample.2.2.2⟩

#print axioms counterexample
#print axioms linear_counterexample

end MaioranaPermutationCounterexample
