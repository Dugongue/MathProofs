import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.Polynomial.Eval.Degree

import Mathlib.Order.Extension.Linear

/-!
# Sharp ordered separation for arbitrary lower sets of budgets

For a product of coordinate tests, charging the largest dimension in
each coordinate separately wastes space when high degrees cannot coexist.
The two-site rank argument from the column-filter method counts only the
monomial indices actually available. Every finite lower set of indices
attains this bound, even when the allowed degrees are coupled.

The rectangular case specializes the multipartite two-families theorem
of Noga Alon. The column-filter viewpoint comes from OpenAI's
*An exponential bound for sunflowers* (2026).
-/

namespace LowerSetExclusion

open Finset Polynomial

variable {I U K : Type} [Fintype I] [Fintype U] [LinearOrder U] [Field K]

/-- Each row chooses a vector of exclusion counts from D, survives its
own tests and rejects all earlier words. -/
theorem lower_set_bound (D : Finset (I → ℕ))
    (lower : ∀ a ∈ D, ∀ b : I → ℕ, b ≤ a → b ∈ D)
    (x : U → I → K) (ban : U → I → Finset K)
    (budget : ∀ u, (fun i => (ban u i).card) ∈ D)
    (survive : ∀ u i, x u i ∉ ban u i)
    (separate : ∀ u v, v < u → ∃ i, x v i ∈ ban u i) :
    Fintype.card U ≤ D.card := by
  classical
  let P (u : U) (i : I) : K[X] := ∏ a ∈ ban u i, (X - C a)
  have deg (u : U) (i : I) : (P u i).natDegree ≤ (ban u i).card := by
    refine (natDegree_prod_le _ _).trans ?_
    simp
  let L : Matrix U D K := Matrix.of fun u t => ∏ i, (P u i).coeff (t.val i)
  let R : Matrix D U K := Matrix.of fun t v => ∏ i, x v i ^ t.val i
  have expand (u v : U) :
      (L * R) u v = ∏ i, ∏ a ∈ ban u i, (x v i - a) := by
    let box := Fintype.piFinset fun i => Finset.range ((P u i).natDegree + 1)
    have sub : box ⊆ D := by
      intro t ht
      exact lower _ (budget u) t fun i =>
        (Nat.le_of_lt_succ (mem_range.mp ((Fintype.mem_piFinset.mp ht) i))).trans (deg u i)
    let f (t : I → ℕ) := ∏ i, (P u i).coeff (t i) * x v i ^ t i
    have outside (t : I → ℕ) (_ : t ∈ D) (ht : t ∉ box) : f t = 0 := by
      simp only [box, Fintype.mem_piFinset, mem_range, Nat.lt_succ_iff] at ht
      obtain ⟨i, hi⟩ := not_forall.mp ht
      exact Finset.prod_eq_zero (mem_univ i)
        (mul_eq_zero.mpr (Or.inl (coeff_eq_zero_of_natDegree_lt (lt_of_not_ge hi))))
    rw [Matrix.mul_apply]
    change (∑ t : D, (∏ i, (P u i).coeff (t.val i)) * ∏ i, x v i ^ t.val i) = _
    simp only [← Finset.prod_mul_distrib]
    change (∑ t : D, f t.val) = _
    rw [Finset.sum_coe_sort D f, ← Finset.sum_subset sub outside]
    dsimp only [box, f]
    rw [← Finset.prod_univ_sum _ (fun i (j : ℕ) => (P u i).coeff j * x v i ^ j)]
    simp only [← eval_eq_sum_range, P, eval_prod, eval_sub, eval_X, eval_C]
  have upper : (L * R).IsUpperTriangular := by
    intro u v h
    obtain ⟨i, hi⟩ := separate u v h
    rw [expand]
    exact Finset.prod_eq_zero (Finset.mem_univ i)
      (Finset.prod_eq_zero hi (sub_self _))
  have det : (L * R).det ≠ 0 := by
    rw [Matrix.det_of_isUpperTriangular upper]
    refine Finset.prod_ne_zero_iff.mpr ?_
    intro u _
    rw [expand]
    exact Finset.prod_ne_zero_iff.mpr fun i _ =>
      Finset.prod_ne_zero_iff.mpr fun a ha =>
        sub_ne_zero.mpr fun e => survive u i (e.symm ▸ ha)
  have h := (Matrix.rank_mul_le_left L R).trans L.rank_le_card_width
  simpa only [Matrix.rank_of_det_ne_zero det, Fintype.card_coe] using h

omit [Fintype I] in
/-- Read the budget vectors in any linear extension of coordinate order.
The word for a vector bans every smaller natural number in each column. -/
theorem lower_set_attains (D : Finset (I → ℕ)) :
    ∃ (U : Type) (_ : Fintype U) (_ : LinearOrder U)
      (x : U → I → ℚ) (ban : U → I → Finset ℚ),
      Fintype.card U = D.card ∧
      (∀ u, (fun i => (ban u i).card) ∈ D) ∧
      (∀ u i, x u i ∉ ban u i) ∧
      (∀ u v, v < u → ∃ i, x v i ∈ ban u i) := by
  classical
  let a : LinearExtension D → D := fun t => t
  let _ : Fintype (LinearExtension D) := inferInstanceAs (Fintype D)
  refine ⟨LinearExtension D, inferInstance, inferInstance, fun u i => (a u).val i,
    fun u i => (Finset.range ((a u).val i)).image (fun j : ℕ => (j : ℚ)), ?_, ?_, ?_, ?_⟩
  · exact Fintype.card_coe D
  · intro u
    simp only [Finset.card_image_of_injective _ (Nat.cast_injective (R := ℚ)), card_range]
    exact (a u).property
  · intro u i h
    obtain ⟨j, hj, he⟩ := Finset.mem_image.mp h
    exact (Nat.ne_of_lt (mem_range.mp hj)) (Nat.cast_injective he)
  · intro u v h
    have bad : ¬ ∀ i, (a u).val i ≤ (a v).val i := by
      intro hle
      exact (not_le_of_gt h) ((toLinearExtension (α := ↥D)).monotone (show a u ≤ a v from hle))
    obtain ⟨i, hi⟩ := not_forall.mp bad
    exact ⟨i, Finset.mem_image.mpr ⟨(a v).val i, mem_range.mpr (lt_of_not_ge hi), rfl⟩⟩

end LowerSetExclusion

#print axioms LowerSetExclusion.lower_set_bound
#print axioms LowerSetExclusion.lower_set_attains
