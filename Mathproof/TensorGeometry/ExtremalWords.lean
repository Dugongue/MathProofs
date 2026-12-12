import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# Directed list separation

This is the two-site version of the column-filter argument in OpenAI's
*An exponential bound for sunflowers* (2026, introduction). A label shared
at two sites has multiplicative price equal to its matrix rank. Each column
can retain one extra symbol if a second symbol is given a negative sign.
-/

namespace DirectedLists

open Finset

variable {I A U : Type} [Fintype I] [Fintype A] [Fintype U]

/-- Local wire dimensions multiply, while a diagonal restriction must still
carry all the distinct labels. -/
theorem shared_label_bound (L R : U → I → A → ℚ)
    (diag : ∀ u i, ∑ a, L u i a * R u i a = 1)
    (kill : ∀ u v, u ≠ v → ∃ i, ∑ a, L u i a * R v i a = 0) :
    Fintype.card U ≤ Fintype.card A ^ Fintype.card I := by
  classical
  let X : Matrix U (I → A) ℚ := Matrix.of fun u t => ∏ i, L u i (t i)
  let Y : Matrix (I → A) U ℚ := Matrix.of fun t u => ∏ i, R u i (t i)
  have h : X * Y = 1 := by
    ext u v
    rw [Matrix.mul_apply, Matrix.one_apply]
    change (∑ t : I → A, (∏ i, L u i (t i)) * ∏ i, R v i (t i)) = _
    simp only [← Finset.prod_mul_distrib]
    rw [← Fintype.prod_sum (fun (i : I) (a : A) => L u i a * R v i a)]
    by_cases e : u = v
    · subst v
      simp [diag]
    · obtain ⟨i, hi⟩ := kill u v e
      rw [if_neg e]
      exact Finset.prod_eq_zero (Finset.mem_univ i) hi
  have b := (Matrix.rank_mul_le_left X Y).trans X.rank_le_card_width
  rwa [h, Matrix.rank_one, Fintype.card_fun] at b

variable [DecidableEq A]

private def unitRow (x : Option A) (a : A) : ℚ := if x = some a then 1 else 0
private def column (y : Option A) (a : A) : ℚ :=
  (if some a = y then 1 else 0) - (if none = y then 1 else 0)

private lemma pair (x y : Option A) :
    ∑ a, unitRow x a * column y a =
      (if x = y then 1 else 0) - (if none = y then 1 else 0) := by
  cases x with
  | none => simp [unitRow]
  | some b => simp [unitRow, ite_mul, column]

/-- Each word chooses one companion symbol in each coordinate. If its
resulting two-symbol box contains no other word, the family has at most
(q - 1)^n words over q symbols. The boxes may vary even between rows
having the same symbol in that coordinate. -/
theorem box_bound (x b : U → I → Option A)
    (other : ∀ u i, b u i ≠ x u i)
    (privateBox : ∀ u v, u ≠ v → ∃ i, x u i ≠ x v i ∧ b u i ≠ x v i) :
    Fintype.card U ≤ Fintype.card A ^ Fintype.card I := by
  refine shared_label_bound (fun u i a => unitRow (x u i) a - unitRow (b u i) a)
    (fun u i => column (x u i)) ?_ ?_
  · intro u i
    simp only [sub_mul, Finset.sum_sub_distrib, pair]
    simp [other]
  · intro u v huv
    obtain ⟨i, hx, hb⟩ := privateBox u v huv
    refine ⟨i, ?_⟩
    simp only [sub_mul, Finset.sum_sub_distrib, pair]
    simp [hx, hb]

/-- All words omitting the extra symbol attain the bound. -/
theorem box_optimal (I A : Type) [DecidableEq I] [Fintype I] [Fintype A] :
    ∃ x b : (I → A) → I → Option A, (∀ u i, b u i ≠ x u i) ∧
      (∀ u v, u ≠ v → ∃ i, x u i ≠ x v i ∧ b u i ≠ x v i) ∧
      Fintype.card (I → A) = Fintype.card A ^ Fintype.card I := by
  refine ⟨fun u i => some (u i), fun _ _ => none, by simp, ?_, Fintype.card_fun⟩
  intro u v h
  obtain ⟨i, hi⟩ := Function.ne_iff.mp h
  exact ⟨i, by simpa using hi, by simp⟩

end DirectedLists

#print axioms DirectedLists.box_bound
#print axioms DirectedLists.box_optimal
