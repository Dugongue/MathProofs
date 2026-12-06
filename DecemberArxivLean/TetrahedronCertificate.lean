import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

namespace TetrahedronCertificate

theorem swapPair {R : Type*} [Ring R] (a b c d : R) :
    a * c + b * d = a * d + b * c + (a - b) * (c - d) := by
  noncomm_ring

theorem binomialCoefficientRatio :
    (2 : ℚ) < 1 + 200 / 255 + (200 * 199 / 2) / 255 ^ 2 := by
  norm_num

theorem logarithmNumeratorComparison : (9 : ℕ) ^ 100 < 2 ^ 317 := by
  decide

def leafBound (p : ℚ) : ℚ :=
  let x := 2 - 2 / 25 + (2 / 25) * min p ((1 - p) / 8)
  let y := 1 + (2 / 25) * max p ((1 - p) / 8)
  2 * x + (2 * y - x) ^ 2 / (4 * y) +
    (1 / 100) * (17 / 100 + 3 * p + (2999 / 200) * (1 - p))

theorem leafEndpoints :
    leafBound 0 = 8068133 / 2020000 ∧
    leafBound (1 / 9) = 81680323 / 20430000 ∧
    leafBound 1 = 116551 / 30000 := by
  norm_num [leafBound, min_def, max_def]

theorem leafEndpointBounds :
    leafBound 0 < 199903 / 50000 ∧
    leafBound (1 / 9) < 199903 / 50000 ∧
    leafBound 1 < 199903 / 50000 := by
  rcases leafEndpoints with ⟨h0, hmid, h1⟩
  rw [h0, hmid, h1]
  norm_num

theorem squarePerspective (a b u v t : ℝ)
    (hu : 0 < u) (hv : 0 < v) (ht : 0 ≤ t) (ht' : t ≤ 1) :
    (t * a + (1 - t) * b) ^ 2 / (t * u + (1 - t) * v) ≤
      t * a ^ 2 / u + (1 - t) * b ^ 2 / v := by
  have ht'' : 0 ≤ 1 - t := sub_nonneg.mpr ht'
  have hw : 0 < t * u + (1 - t) * v := by
    by_cases hz : t = 0
    · simpa [hz] using hv
    · exact add_pos_of_pos_of_nonneg
        (mul_pos (lt_of_le_of_ne ht (Ne.symm hz)) hu)
        (mul_nonneg ht'' hv.le)
  apply sub_nonneg.mp
  calc
    0 ≤ t * (1 - t) * (a * v - b * u) ^ 2 / (u * v * (t * u + (1 - t) * v)) :=
        div_nonneg (mul_nonneg (mul_nonneg ht ht'') (sq_nonneg _))
          (mul_pos (mul_pos hu hv) hw).le
    _ = _ := by
      field_simp [hu.ne', hv.ne', hw.ne']
      <;> ring

end TetrahedronCertificate

#print axioms TetrahedronCertificate.swapPair
#print axioms TetrahedronCertificate.binomialCoefficientRatio
#print axioms TetrahedronCertificate.logarithmNumeratorComparison
#print axioms TetrahedronCertificate.leafEndpoints
#print axioms TetrahedronCertificate.leafEndpointBounds
#print axioms TetrahedronCertificate.squarePerspective
