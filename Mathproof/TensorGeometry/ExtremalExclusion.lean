import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.Polynomial.Eval.Degree

/-!
# Ordered separation by coordinate exclusions

In the two-site specialization of the column filters from OpenAI's
*An exponential bound for sunflowers* (2026), triangular survival already
preserves the full label rank. A polynomial filter gives a different price
in each coordinate, independent of the size of the ambient alphabet.
-/

namespace OrderedExclusion

open Finset Polynomial

variable {I U K : Type} [Fintype I] [Fintype U] [LinearOrder U] [Field K]

/-- In a sequence of words each word may exclude up to d(i) symbols at
coordinate i. If it survives its own tests and every earlier word fails
one of those tests, its position is bounded by the product of d(i) + 1. -/
theorem sequence_bound (d : I → ℕ) (x : U → I → K) (ban : U → I → Finset K)
    (budget : ∀ u i, (ban u i).card ≤ d i)
    (survive : ∀ u i, x u i ∉ ban u i)
    (separate : ∀ u v, v < u → ∃ i, x v i ∈ ban u i) :
    Fintype.card U ≤ ∏ i, (d i + 1) := by
  classical
  let P (u : U) (i : I) : K[X] := ∏ a ∈ ban u i, (X - C a)
  have deg (u : U) (i : I) : (P u i).natDegree < d i + 1 := by
    apply Nat.lt_succ_of_le
    refine (natDegree_prod_le _ _).trans ?_
    simpa using budget u i
  let L : Matrix U (∀ i, Fin (d i + 1)) K :=
    Matrix.of fun u t => ∏ i, (P u i).coeff (t i).val
  let R : Matrix (∀ i, Fin (d i + 1)) U K :=
    Matrix.of fun t v => ∏ i, x v i ^ (t i).val
  have expand (u v : U) :
      (L * R) u v = ∏ i, ∏ a ∈ ban u i, (x v i - a) := by
    rw [Matrix.mul_apply]
    change (∑ t : ∀ i, Fin (d i + 1),
      (∏ i, (P u i).coeff (t i).val) * ∏ i, x v i ^ (t i).val) = _
    simp only [← Finset.prod_mul_distrib]
    rw [← Fintype.prod_sum (fun i (a : Fin (d i + 1)) =>
      (P u i).coeff a.val * x v i ^ a.val)]
    refine Finset.prod_congr rfl ?_
    intro i _
    rw [Fin.sum_univ_eq_sum_range (fun j => (P u i).coeff j * x v i ^ j),
      ← eval_eq_sum_range' (deg u i)]
    simp [P, eval_prod]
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
  rw [Matrix.rank_of_det_ne_zero det, Fintype.card_pi] at h
  simpa only [Fintype.card_fin] using h

/-- A rational grid attains the product for every budget. In fact each
word can exclude all competitors, including later ones. -/
theorem grid_attains [DecidableEq I] (d : I → ℕ) :
    ∃ (x : (∀ i, Fin (d i + 1)) → I → ℚ) (ban : (∀ i, Fin (d i + 1)) → I → Finset ℚ),
      (∀ u i, (ban u i).card ≤ d i) ∧ (∀ u i, x u i ∉ ban u i) ∧
      (∀ u v, v ≠ u → ∃ i, x v i ∈ ban u i) ∧
      Fintype.card (∀ i, Fin (d i + 1)) = ∏ i, (d i + 1) := by
  refine ⟨fun u i => (u i).val, fun u i =>
    (Finset.univ.erase (u i)).image (fun t => (t.val : ℚ)), ?_, ?_, ?_, ?_⟩
  · intro u i
    refine Finset.card_image_le.trans ?_
    simp [Finset.card_erase_of_mem]
  · intro u i h
    obtain ⟨t, ht, he⟩ := Finset.mem_image.mp h
    exact (Finset.mem_erase.mp ht).1 (Fin.ext (Nat.cast_injective he))
  · intro u v h
    obtain ⟨i, hi⟩ := Function.ne_iff.mp h
    exact ⟨i, Finset.mem_image.mpr ⟨v i, Finset.mem_erase.mpr ⟨hi, mem_univ _⟩, rfl⟩⟩
  · simp

end OrderedExclusion

#print axioms OrderedExclusion.sequence_bound
#print axioms OrderedExclusion.grid_attains
