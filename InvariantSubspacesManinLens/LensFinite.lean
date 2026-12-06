import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Matrix.Basis

open scoped BigOperators

namespace LensFinite

/-- An isolated diagonal entry and arrows from a different single column yield
an exact square projection and recover every supplied block by compression. -/
theorem square_and_extract {R ι σ : Type*} [Semiring R] [Fintype ι] [DecidableEq ι]
    [Fintype σ] [DecidableEq σ]
    (marker source : ι) (dest : σ → ι) (G : σ → R)
    (hms : marker ≠ source) (hmd : ∀ i, marker ≠ dest i)
    (hsd : ∀ i, source ≠ dest i) (hinj : Function.Injective dest) :
    let L := Matrix.single marker marker (1 : R) +
      ∑ i, Matrix.single (dest i) source (G i)
    L * L = Matrix.single marker marker (1 : R) ∧
      ∀ i p q,
        Matrix.single p (dest i) 1 * L * Matrix.single source q 1 =
          Matrix.single p q (G i) := by
  dsimp only
  constructor
  · simp [add_mul, mul_add, Finset.mul_sum, Finset.sum_mul, hmd, hms.symm, hsd]
  · intro i p q
    rw [Matrix.single_mul_mul_single]
    have hentry :
        (Matrix.single marker marker (1 : R) +
            ∑ j, Matrix.single (dest j) source (G j)) (dest i) source = G i := by
      rw [Matrix.add_apply, Matrix.sum_apply]
      simp only [Matrix.single, Matrix.of_apply, hmd, hms, false_and, if_false, zero_add,
        and_true]
      rw [Finset.sum_eq_single i]
      · simp
      · intro j _ hj
        exact if_neg (fun h => hj (hinj h))
      · intro hi
        exact (hi (Finset.mem_univ i)).elim
    rw [hentry, one_mul, mul_one]

end LensFinite
