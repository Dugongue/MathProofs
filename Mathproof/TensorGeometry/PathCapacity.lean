import Mathproof.TensorGeometry.PathTilt
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Exact asymptotic shared-label capacity

For positive wire dimensions in any finite nonempty direct sum of paths,
the growth factor in the expanded powers is exactly the minimum line
placement value. This theorem takes the limit of the finite estimates,
including at optimal placements where two sites coincide.
-/

namespace PathCapacity

open Filter Topology Real PathTilt

private theorem penalty (V : ℝ) (hv : 0 ≤ V) :
    Tendsto (fun n : ℕ => (log 2 + √(2*(n : ℝ)*V+1)) / (n : ℝ)) atTop (𝓝 0) := by
  have h := (tendsto_const_div_atTop_nhds_zero_nat (log 2)).add
    (((tendsto_const_div_atTop_nhds_zero_nat (2*V)).add
      ((tendsto_const_div_atTop_nhds_zero_nat (1 : ℝ)).pow 2)).sqrt)
  simp only [zero_pow (by decide : 2 ≠ 0), add_zero, sqrt_zero] at h
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop (0 : ℕ)] with n hn
  have hp : 0 < (n : ℝ) := Nat.cast_pos.mpr hn
  have e : 2*V/n + (1/(n : ℝ))^2 = (2*n*V+1) / (n : ℝ)^2 := by
    field_simp
  rw [e, sqrt_div (by positivity), sqrt_sq hp.le, add_div]

theorem placement_formula {I : Type} [Fintype I] [Nonempty I]
    (a b : I → ℕ) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i) :
    ∃ t ∈ Set.Icc (0 : ℝ) 1,
      (∀ s ∈ Set.Icc (0 : ℝ) 1, price a b t ≤ price a b s) ∧
      Tendsto (fun n : ℕ => (PathTilt.size a b n : ℝ) ^ (1 / (n : ℝ)))
        atTop (𝓝 (price a b t)) := by
  obtain ⟨t, ht, V, hv, h⟩ := tilted_capacity ℚ a b ha hb
  have pos (s : ℝ) : 0 < price a b s :=
    Finset.sum_pos (fun _ _ => Real.exp_pos _) Finset.univ_nonempty
  have hq (n : ℕ) : 0 < (PathTilt.size a b n : ℝ) := by
    by_contra! hz
    have e := (h n).2.2.2
    exact (pow_pos (pos t) n).not_ge (e.trans (mul_nonpos_of_nonneg_of_nonpos
      (by positivity) hz))
  let y (n : ℕ) := log (PathTilt.size a b n) / n
  have up (s : ℝ) (hs : s ∈ Set.Icc (0 : ℝ) 1) :
      ∀ᶠ n in atTop, y n ≤ log (price a b s) := by
    filter_upwards [eventually_gt_atTop (0 : ℕ)] with n hn
    have e := log_le_log (hq n) ((h n).2.2.1 s hs)
    rw [log_pow, mul_comm] at e
    exact (div_le_iff₀ (Nat.cast_pos.mpr hn : 0 < (n : ℝ))).mpr e
  have lower := (tendsto_const_nhds (x := log (price a b t))).sub (penalty V hv)
  rw [sub_zero] at lower
  have hy : Tendsto y atTop (𝓝 (log (price a b t))) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' lower tendsto_const_nhds ?_ (up t ht)
    filter_upwards [eventually_gt_atTop (0 : ℕ)] with n hn
    have e := log_le_log (pow_pos (pos t) n) (h n).2.2.2
    rw [log_pow, log_mul (by positivity) (hq n).ne', log_mul (by norm_num)
      (exp_pos _).ne', log_exp] at e
    unfold y
    rw [sub_le_iff_le_add, ← add_div, le_div_iff₀ (Nat.cast_pos.mpr hn : 0 < (n : ℝ))]
    linarith
  refine ⟨t, ht, ?_, ?_⟩
  · intro s hs
    exact (log_le_log_iff (pos t) (pos s)).mp (le_of_tendsto hy (up s hs))
  · have he := (Real.continuous_exp.tendsto _).comp hy
    rw [exp_log (pos t)] at he
    refine he.congr fun n => ?_
    rw [Function.comp_apply, rpow_def_of_pos (hq n), one_div, ← div_eq_mul_inv]

end PathCapacity
