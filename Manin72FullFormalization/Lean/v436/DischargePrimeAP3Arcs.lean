import Mathproof.Manin72Full.DischargePrimeAP3Fourier

/-! # Lane P4c: geometric-sum decay (model sums off the major arcs, singular-integral tails)

`‖Σ_{j<L} e(j t)‖ ≤ 2 / ‖e(t) − 1‖` and the box version: for a box of side lengths `L i`,
`‖Σ_{k ∈ box} e(⟨t, k⟩)‖ ≤ (2 / ‖e(t i₀) − 1‖) · ∏_{i ≠ i₀} L i`.
-/

namespace ManinKP.PrimeAP3

open Finset

theorem norm_geom_eC_le (L : ℕ) (t : ℝ) (ht : eC t ≠ 1) :
    ‖∑ j ∈ range L, eC (j * t)‖ ≤ 2 / ‖eC t - 1‖ := by
  simp_rw [eC_nat_mul]
  rw [geom_sum_eq ht, norm_div]
  have hpos : 0 < ‖eC t - 1‖ := norm_pos_iff.2 (sub_ne_zero.2 ht)
  apply div_le_div_of_nonneg_right _ hpos.le
  calc ‖eC t ^ L - 1‖ ≤ ‖eC t ^ L‖ + ‖(1 : ℂ)‖ := norm_sub_le _ _
    _ = 2 := by rw [norm_pow, norm_eC]; norm_num

theorem norm_geom_eC_le_card (L : ℕ) (t : ℝ) : ‖∑ j ∈ range L, eC (j * t)‖ ≤ L := by
  calc _ ≤ ∑ j ∈ range L, ‖eC (j * t)‖ := norm_sum_le _ _
    _ = L := by simp [norm_eC]

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Box exponential sum factorises over coordinates. -/
theorem box_expSum_eq (L : ι → ℕ) (t : ι → ℝ) :
    ∑ k ∈ Fintype.piFinset (fun i => range (L i)), eC (∑ i, t i * k i) =
      ∏ i, ∑ j ∈ range (L i), eC (j * t i) := by
  rw [Finset.prod_univ_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [eC_sum]
  refine Finset.prod_congr rfl fun i _ => ?_
  rw [mul_comm]

/-- Decay of a box exponential sum in one coordinate. -/
theorem norm_box_expSum_le (L : ι → ℕ) (t : ι → ℝ) (i₀ : ι) (ht : eC (t i₀) ≠ 1) :
    ‖∑ k ∈ Fintype.piFinset (fun i => range (L i)), eC (∑ i, t i * k i)‖ ≤
      2 / ‖eC (t i₀) - 1‖ * ∏ i ∈ univ.erase i₀, (L i : ℝ) := by
  rw [box_expSum_eq, norm_prod, ← Finset.mul_prod_erase _ _ (mem_univ i₀)]
  apply mul_le_mul (norm_geom_eC_le _ _ ht)
    (Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) fun i _ => norm_geom_eC_le_card _ _)
    (Finset.prod_nonneg fun _ _ => norm_nonneg _) (by positivity)

end ManinKP.PrimeAP3
