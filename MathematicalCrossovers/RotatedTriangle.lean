import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace RandomGhStructure

noncomputable section

/-- Cyclic permutations of the spin response (1, -1, a). -/
def rotatedResponse (a : ℝ) (k i : Fin 3) : ℝ :=
  if i = k then 1 else if i = k + 1 then -1 else a

theorem rotatedResponse_bounded (a : ℝ) (ha : |a| ≤ 1) (k i : Fin 3) :
    |rotatedResponse a k i| ≤ 1 := by
  unfold rotatedResponse
  split
  · norm_num
  · split
    · norm_num
    · exact ha

theorem rotatedResponse_correlation (a : ℝ) (i j : Fin 3) :
    (∑ k : Fin 3, (1 / 3 : ℝ) * (rotatedResponse a k i * rotatedResponse a k j)) =
      if i = j then (2 + a ^ 2) / 3 else -(1 / 3) := by
  fin_cases i <;> fin_cases j
  all_goals
    simp (disch := decide) only [rotatedResponse, Fin.sum_univ_three, if_pos, if_neg]
    ring

theorem scaled_triangle_attainment (t : ℝ) (ht₀ : 2 / 3 ≤ t) (ht₁ : t ≤ 1) :
    ∃ r : Fin 3 → Fin 3 → ℝ, (∀ k i, |r k i| ≤ 1) ∧ ∀ i j,
      |(∑ k : Fin 3, (1 / 3 : ℝ) * (r k i * r k j)) -
        (if i = j then t else -t / 2)| ≤ t / 2 - 1 / 3 := by
  let a := Real.sqrt (3 * t - 2)
  have hnonneg : 0 ≤ 3 * t - 2 := by linarith
  have ha₂ : a ^ 2 = 3 * t - 2 := Real.sq_sqrt hnonneg
  have ha₀ : 0 ≤ a := Real.sqrt_nonneg _
  have habdd : a ≤ 1 := by
    by_contra! h
    nlinarith only [h, ha₂, ht₁, sq_nonneg (a - 1)]
  refine ⟨rotatedResponse a, fun k i => rotatedResponse_bounded a ?_ k i, ?_⟩
  · rwa [abs_of_nonneg ha₀]
  · intro i j
    rw [rotatedResponse_correlation, ha₂]
    split
    · have hdiag : (2 + (3 * t - 2)) / 3 - t = 0 := by ring
      rw [hdiag, abs_zero]
      linarith
    · rw [abs_of_nonneg (by linarith : 0 ≤ -(1 / 3 : ℝ) - -t / 2)]
      exact le_of_eq (by ring)

theorem scaled_triangle_lower_bound (D : Fin 3 → Fin 3 → ℝ)
    (hD : -1 ≤ D 0 1 + D 0 2 + D 1 2) (t : ℝ) :
    ∃ i j : Fin 3, i ≠ j ∧ t / 2 - 1 / 3 ≤ |D i j - (if i = j then t else -t / 2)| := by
  by_contra! h
  have h01 := (abs_lt.mp (h 0 1 (by decide))).2
  have h02 := (abs_lt.mp (h 0 2 (by decide))).2
  have h12 := (abs_lt.mp (h 1 2 (by decide))).2
  norm_num [Fin.ext_iff] at h01 h02 h12
  linarith

theorem scaled_triangle_synchronized (t : ℝ) (ht₀ : 0 ≤ t) (ht₁ : t ≤ 2 / 3) :
    ∃ r : Fin 3 → Fin 3 → ℝ, (∀ k i, |r k i| ≤ 1) ∧ ∀ i j,
      (∑ k : Fin 3, (1 / 3 : ℝ) * (r k i * r k j)) =
        (if i = j then t else -t / 2) := by
  let s := Real.sqrt (3 * t / 2)
  have hs₂ : s ^ 2 = 3 * t / 2 := Real.sq_sqrt (by linarith)
  have hs₀ : 0 ≤ s := Real.sqrt_nonneg _
  have hsbdd : s ≤ 1 := by
    by_contra! h
    nlinarith only [h, hs₂, ht₁, sq_nonneg (s - 1)]
  refine ⟨fun k i => s * rotatedResponse 0 k i, ?_, ?_⟩
  · intro k i
    rw [abs_mul, abs_of_nonneg hs₀]
    exact mul_le_one₀ hsbdd (abs_nonneg _) (rotatedResponse_bounded 0 (by norm_num) k i)
  · intro i j
    calc
      _ = s ^ 2 * (∑ k : Fin 3, (1 / 3 : ℝ) *
            (rotatedResponse 0 k i * rotatedResponse 0 k j)) := by
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro k _
        ring
      _ = _ := by
        rw [rotatedResponse_correlation, hs₂]
        split <;> ring

end

#print axioms rotatedResponse_correlation
#print axioms scaled_triangle_attainment
#print axioms scaled_triangle_lower_bound
#print axioms scaled_triangle_synchronized

end RandomGhStructure
