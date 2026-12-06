import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Tactic.LinearCombination

namespace Manin.SymbolicDynamicsAudit

/-- Boundary of the two slanted coding strips at time k, expressed on real
lifts of the two torus coordinates. -/
def slantedBoundary (θ u v : ℝ) (k : ℤ) : Prop :=
  ∃ n : ℤ, 2 * v + 4 * k * u + 2 * (k : ℝ)^2 * θ = n

/-- The arrangement has no intersections of three distinct time levels.
The same lemma also applies after substituting x = 2u in the word count. -/
theorem no_three_slanted_boundaries {θ u v : ℝ} (hθ : Irrational θ) {i j k : ℤ}
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (hi : slantedBoundary θ u v i) (hj : slantedBoundary θ u v j) :
    ¬ slantedBoundary θ u v k := by
  rintro ⟨nk, hk⟩
  obtain ⟨ni, hi⟩ := hi
  obtain ⟨nj, hj⟩ := hj
  let c : ℤ := 2 * (j - i) * (k - i) * (k - j)
  let t : ℤ := (k - j) * ni - (k - i) * nj + (j - i) * nk
  have hc : c ≠ 0 :=
    mul_ne_zero (mul_ne_zero (by decide) (sub_ne_zero.mpr hij.symm))
      (sub_ne_zero.mpr hik.symm) |> (fun h => mul_ne_zero h (sub_ne_zero.mpr hjk.symm))
  have hcast : (c : ℝ) * θ = (t : ℝ) := by
    push_cast [c, t]
    linear_combination ((k : ℝ) - j) * hi - ((k : ℝ) - i) * hj + ((j : ℝ) - i) * hk
  have hIrr : Irrational ((c : ℝ) * θ) := irrational_intCast_mul_iff.mpr ⟨hc, hθ⟩
  exact (irrational_iff_ne_rational _).mp hIrr t 1 (by decide) (by simpa using hcast)

end Manin.SymbolicDynamicsAudit
