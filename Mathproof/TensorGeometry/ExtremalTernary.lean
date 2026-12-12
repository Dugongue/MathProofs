import Mathproof.TensorGeometry.ExtremalPrices
import Mathlib.LinearAlgebra.Matrix.Notation

/-!
# Three-petal sunflowers in ternary words

A column is admissible when its three letters are all equal or all
distinct. This is the admissibility test of OpenAI's *An exponential
bound for sunflowers* (2026), specialized to three letters. Over the
field of order three it is also the zero-sum test. Pricing its seven
monomials gives a finite form of the cap set bound with no prefactor.
The weights form a geometric progression of ratio 16/27.
-/

namespace TernaryFilter

open Finset

variable {I U : Type} [Fintype I] [Fintype U]

private def p : Fin 7 → Fin 3 := ![0, 2, 0, 0, 1, 1, 0]
private def q : Fin 7 → Fin 3 := ![0, 0, 2, 0, 1, 0, 1]
private def r : Fin 7 → Fin 3 := ![0, 0, 0, 2, 0, 1, 1]
private def score (x : ZMod 3) : Fin 3 → ZMod 3 := ![1, x, -(x * x)]
private def weight : Fin 3 → ℕ := ![729, 432, 256]

private theorem unit_cost : ∀ t : Fin 7, 136048896 ≤
    weight (p t) * (weight (q t) * weight (r t)) := by decide

private theorem test (x y z : ZMod 3) :
    (if x + y + z = 0 then (1 : ZMod 3) else 0) =
      ∑ t, score x (p t) * (score y (q t) * score z (r t)) := by
  simp only [Fin.sum_univ_succ, Finset.univ_eq_empty, Finset.sum_empty, add_zero]
  revert x y z
  decide

private theorem budget [DecidableEq I] :
    (∑ s : I → Fin 3, ∏ i, weight (s i)) ≤ 1417 ^ Fintype.card I := by
  rw [← Fintype.prod_sum (fun _ : I => weight)]
  have e : ∑ j, weight j = 1417 := by rw [Fin.sum_univ_three]; decide
  simp [e]

/-- Tricolored sum-free families of ternary words. The three lists need
not coincide. -/
theorem matching_bound (a b c : U → I → ZMod 3)
    (matching : ∀ u v w, (∀ i, a u i + b v i + c w i = 0) ↔ u = v ∧ v = w) :
    Fintype.card U ^ 3 * 136048896 ^ Fintype.card I ≤ (1417 ^ Fintype.card I) ^ 3 := by
  classical
  let f (x : U → I → ZMod 3) (s : I → Fin 3) (u : U) := ∏ i, score (x u i) (s i)
  refine SupportPrices.weight_bound (fun t : I → Fin 7 => p ∘ t)
    (fun t => q ∘ t) (fun t => r ∘ t) (f a) (f b) (f c) ?_
    _ _ _ budget budget budget ?_
  · intro u v w
    simp only [f, Function.comp_apply, ← Finset.prod_mul_distrib]
    rw [← Fintype.prod_sum (fun i t =>
      score (a u i) (p t) * (score (b v i) (q t) * score (c w i) (r t)))]
    simp only [← test]
    by_cases e : u = v ∧ v = w
    · rw [if_pos e]
      simp [(matching u v w).mpr e]
    · obtain ⟨i, hi⟩ := not_forall.mp (fun h => e ((matching u v w).mp h))
      rw [if_neg e]
      exact (Finset.prod_eq_zero (mem_univ i) (if_neg hi)).symm
  · intro t
    simp only [Function.comp_apply, ← Finset.prod_mul_distrib]
    simpa using Finset.prod_le_prod (s := univ) (fun _ _ => Nat.zero_le 136048896)
      (fun i _ => unit_cost (t i))

/-- An admissible column contributes either a core element or three
distinct petal elements. -/
def permitted (x y z : ZMod 3) : Prop := (x = y ∧ y = z) ∨ (x ≠ y ∧ y ≠ z ∧ x ≠ z)

private theorem ternary : ∀ x y z : ZMod 3, x + y + z = 0 ↔ permitted x y z := by
  unfold permitted
  decide

/-- A family with no three distinct words forming a sunflower has size
at most (1417 / 136048896^(1/3))^n, expressed using integers only. -/
theorem sunflower_bound (F : Finset (I → ZMod 3))
    (free : ∀ x ∈ F, ∀ y ∈ F, ∀ z ∈ F, x ≠ y → y ≠ z → x ≠ z →
      ∃ i, ¬ permitted (x i) (y i) (z i)) :
    F.card ^ 3 * 136048896 ^ Fintype.card I ≤ (1417 ^ Fintype.card I) ^ 3 := by
  classical
  rw [← Fintype.card_coe F]
  refine matching_bound (fun x : F => x.val) (fun y : F => y.val) (fun z : F => z.val) ?_
  intro x y z
  constructor
  · intro h
    have ok (i : I) := (ternary _ _ _).mp (h i)
    have eq (i : I) : x.val i = y.val i ∧ y.val i = z.val i := by
      rcases ok i with he | ⟨xy, yz, xz⟩
      · exact he
      obtain ⟨j, hj⟩ := free x.val x.property y.val y.property z.val z.property
        (fun e => xy (congrFun e i)) (fun e => yz (congrFun e i)) (fun e => xz (congrFun e i))
      exact (hj (ok j)).elim
    exact ⟨Subtype.ext (funext fun i => (eq i).1), Subtype.ext (funext fun i => (eq i).2)⟩
  · rintro ⟨rfl, rfl⟩ i
    exact (ternary _ _ _).mpr (.inl ⟨rfl, rfl⟩)

end TernaryFilter

#print axioms TernaryFilter.matching_bound
#print axioms TernaryFilter.sunflower_bound
