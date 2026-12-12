import Mathproof.H10NumberFields.R4DBox
import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.NormLeOne

/-!
# `R4D.Gap_UnitAdjust` (arXiv 2612.08971 p. 19, l.1356–1362)

**Proved** (`gap_unitAdjust_proved`). Every totally positive `π ≠ 0` has a totally positive
associate `π' = π s²` (`s` a unit) whose coordinates in `RingOfIntegers.basis K` are
`≤ C · N(π)^{1/d}`.

Route (the paper's, with Mathlib's fundamental cone):
1. Mathlib's fundamental cone (`NumberField.mixedEmbedding.fundamentalCone`) gives a unit `u` with
   `y = u • π` in the cone; the cone is stable under real scaling and its norm-`≤ 1` part
   `normLeOne` is bounded (`isBounded_normLeOne`), so `‖y‖ ≤ R · N(π)^{1/d}`.
2. Totally positive adjustment: write `u = ζ ∏ εᵢ^{eᵢ}` (Dirichlet, `exist_unique_eq_mul_prod`) and
   `s = ∏ εᵢ^{⌊eᵢ/2⌋}`; then `s² = u ζ⁻¹ ∏ εᵢ^{-(eᵢ mod 2)}`, so every `|w(π s²)|` is at most
   `|w(π u)|` times a constant depending only on the fundamental units. `s²` is totally positive.
3. Coordinates in the integral basis are continuous linear functionals of the mixed embedding
   (`latticeBasis_repr_apply`), hence bounded by a constant times `‖·‖`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R5C

open NumberField NumberField.mixedEmbedding NumberField.Units NumberField.InfinitePlace Module
open NumberField.Units.dirichletUnitTheorem NumberField.mixedEmbedding.fundamentalCone

variable {K : Type} [Field K] [NumberField K]

open scoped Classical in
/-- Coordinates in the integral basis are bounded by the sup norm of the mixed embedding. -/
theorem exists_coord_bound : ∃ B : ℝ, 0 ≤ B ∧ ∀ (x : 𝓞 K) (i : Free.ChooseBasisIndex ℤ (𝓞 K)),
    |(((RingOfIntegers.basis K).repr x i : ℤ) : ℝ)| ≤ B * ‖mixedEmbedding K (x : K)‖ := by
  let f : Free.ChooseBasisIndex ℤ (𝓞 K) → (mixedSpace K →L[ℝ] ℝ) :=
    fun i => LinearMap.toContinuousLinearMap ((latticeBasis K).coord i)
  refine ⟨∑ i, ‖f i‖, Finset.sum_nonneg (fun i _ => norm_nonneg _), fun x i => ?_⟩
  have h1 : (((RingOfIntegers.basis K).repr x i : ℤ) : ℝ) = f i (mixedEmbedding K (x : K)) := by
    simp only [f, LinearMap.coe_toContinuousLinearMap', Basis.coord_apply]
    rw [latticeBasis_repr_apply, show (x : K) = algebraMap (𝓞 K) K x from rfl,
      integralBasis_repr_apply]
    simp
  rw [h1, ← Real.norm_eq_abs]
  refine ((f i).le_opNorm _).trans ?_
  refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
  exact Finset.single_le_sum (f := fun j => ‖f j‖) (fun j _ => norm_nonneg _) (Finset.mem_univ i)

/-- The coercion of units to `K` as a monoid hom. -/
noncomputable def unitsCoe : (𝓞 K)ˣ →* K :=
  (Units.coeHom K).comp (Units.map (algebraMap (𝓞 K) K : 𝓞 K →* K))

theorem unitsCoe_apply (u : (𝓞 K)ˣ) : unitsCoe u = (u : K) := rfl

/-- The parity factor of a fundamental unit is bounded at every place. -/
theorem parity_bound (w : InfinitePlace K) (ε : (𝓞 K)ˣ) (e : ℤ) :
    w ((ε ^ (-(e % 2)) : (𝓞 K)ˣ) : K) ≤ 1 + ∑ w' : InfinitePlace K, (w' (ε : K))⁻¹ := by
  have hs : 0 ≤ ∑ w' : InfinitePlace K, (w' (ε : K))⁻¹ :=
    Finset.sum_nonneg (fun _ _ => inv_nonneg.mpr (apply_nonneg _ _))
  rw [coe_zpow, map_zpow₀]
  rcases Int.emod_two_eq_zero_or_one e with h | h
  · rw [h, neg_zero, zpow_zero]; linarith
  · rw [h]
    simp only [Int.reduceNeg, zpow_neg, zpow_one]
    have := Finset.single_le_sum (f := fun w' : InfinitePlace K => (w' (ε : K))⁻¹)
      (fun _ _ => inv_nonneg.mpr (apply_nonneg _ _)) (Finset.mem_univ w)
    linarith

open scoped Classical in
/-- `‖y‖` dominates each `normAtPlace`. -/
theorem normAtPlace_le_norm' (w : InfinitePlace K) (y : mixedSpace K) :
    normAtPlace w y ≤ ‖y‖ := by
  rw [norm_eq_sup'_normAtPlace]
  exact Finset.le_sup' (fun w => normAtPlace w y) (Finset.mem_univ w)

open scoped Classical in
/-- **`R4D.Gap_UnitAdjust` is proved.** -/
theorem gap_unitAdjust_proved : R4D.Gap_UnitAdjust := by
  intro K _ _
  obtain ⟨B, hB0, hB⟩ := exists_coord_bound (K := K)
  obtain ⟨R, hR⟩ := (isBounded_normLeOne K).exists_norm_le
  set d := finrank ℚ K with hd
  have hdpos : 0 < d := finrank_pos
  let cε : Fin (rank K) → ℝ := fun i =>
    1 + ∑ w' : InfinitePlace K, (w' (fundSystem K i : K))⁻¹
  have hcε : ∀ i, 1 ≤ cε i := fun i => by
    have : 0 ≤ ∑ w' : InfinitePlace K, (w' (fundSystem K i : K))⁻¹ :=
      Finset.sum_nonneg (fun _ _ => inv_nonneg.mpr (apply_nonneg _ _))
    simp only [cε]; linarith
  let c : ℝ := ∏ i, cε i
  have hc0 : 0 ≤ c := Finset.prod_nonneg (fun i _ => le_trans zero_le_one (hcε i))
  refine ⟨max 1 (B * c * R), le_max_left _ _, ?_⟩
  intro π hπ htp
  have hπK : (π : K) ≠ 0 := by
    intro h; apply hπ; exact RingOfIntegers.ext (by simpa using h)
  -- the norm
  set x : mixedSpace K := mixedEmbedding K (π : K) with hx
  have hN : (Ideal.absNorm (Ideal.span {π}) : ℝ) = mixedEmbedding.norm x := by
    rw [Ideal.absNorm_span_singleton, Nat.cast_natAbs, ← Rat.cast_intCast, Int.cast_abs,
      Algebra.coe_norm_int, ← norm_eq_norm]
  have hxne : mixedEmbedding.norm x ≠ 0 := by
    rw [mixedEmbedding.norm_ne_zero_iff]
    intro w
    rw [hx, normAtPlace_apply]
    exact (InfinitePlace.pos_iff.mpr hπK).ne'
  set N : ℝ := mixedEmbedding.norm x with hNdef
  have hNpos : 0 < N := lt_of_le_of_ne (mixedEmbedding.norm_nonneg _) (Ne.symm hxne)
  -- the fundamental cone
  obtain ⟨u, hu⟩ := exists_unit_smul_mem hxne
  set y : mixedSpace K := u • x with hy
  have hyN : mixedEmbedding.norm y = N := norm_unit_smul u x
  set t : ℝ := N ^ (-((d : ℝ))⁻¹) with ht
  have htpos : 0 < t := Real.rpow_pos_of_pos hNpos _
  have hty : t • y ∈ normLeOne K := by
    refine ⟨smul_mem_of_mem hu htpos.ne', ?_⟩
    show mixedEmbedding.norm (t • y) ≤ 1
    rw [mixedEmbedding.norm_smul, hyN, abs_of_pos htpos, ht, ← Real.rpow_natCast,
      ← Real.rpow_mul hNpos.le]
    have hd0 : (d : ℝ) ≠ 0 := by exact_mod_cast hdpos.ne'
    rw [neg_mul, inv_mul_cancel₀ hd0, Real.rpow_neg_one, inv_mul_cancel₀ hNpos.ne']
  have hyb : ‖y‖ ≤ R * N ^ ((d : ℝ))⁻¹ := by
    have h1 := hR _ hty
    rw [_root_.norm_smul, Real.norm_eq_abs, abs_of_pos htpos] at h1
    have hinv : N ^ ((d : ℝ))⁻¹ * t = 1 := by
      rw [ht, ← Real.rpow_add hNpos, add_neg_cancel, Real.rpow_zero]
    have hNd : 0 < N ^ ((d : ℝ))⁻¹ := Real.rpow_pos_of_pos hNpos _
    calc ‖y‖ = N ^ ((d : ℝ))⁻¹ * t * ‖y‖ := by rw [hinv, one_mul]
      _ = N ^ ((d : ℝ))⁻¹ * (t * ‖y‖) := by ring
      _ ≤ N ^ ((d : ℝ))⁻¹ * R := mul_le_mul_of_nonneg_left h1 hNd.le
      _ = R * N ^ ((d : ℝ))⁻¹ := by ring
  -- the unit decomposition
  obtain ⟨⟨ζ, e⟩, hue, -⟩ := exist_unique_eq_mul_prod K u
  let s : (𝓞 K)ˣ := ∏ i, fundSystem K i ^ (e i / 2)
  let r : (𝓞 K)ˣ := ∏ i, fundSystem K i ^ (-(e i % 2))
  have hs : s ^ 2 = u * (ζ : (𝓞 K)ˣ)⁻¹ * r := by
    simp only at hue
    rw [hue]
    have : ∏ i, fundSystem K i ^ e i = s ^ 2 * r⁻¹ := by
      simp only [s, r, ← Finset.prod_pow, ← Finset.prod_inv_distrib, ← Finset.prod_mul_distrib]
      refine Finset.prod_congr rfl (fun i _ => ?_)
      rw [← zpow_natCast, ← zpow_mul, ← zpow_neg, neg_neg, ← zpow_add]
      congr 1
      push_cast
      omega
    rw [this, mul_comm (ζ : (𝓞 K)ˣ), mul_inv_cancel_right, inv_mul_cancel_right]
  refine ⟨π * ((s ^ 2 : (𝓞 K)ˣ) : 𝓞 K), ⟨s ^ 2, rfl⟩, ?_, ?_⟩
  · -- total positivity
    intro τ
    have hsne : τ (s : K) ≠ 0 := by
      rw [map_ne_zero]; exact coe_ne_zero s
    have h2 : 0 < τ (s : K) ^ 2 :=
      lt_of_le_of_ne (sq_nonneg _) (Ne.symm (pow_ne_zero 2 hsne))
    have hval : algebraMap (𝓞 K) K (π * ((s ^ 2 : (𝓞 K)ˣ) : 𝓞 K)) =
        algebraMap (𝓞 K) K π * (s : K) ^ 2 := by
      rw [map_mul, ← coe_pow]
    rw [hval, map_mul, map_pow]
    exact mul_pos (htp τ) h2
  · -- the coordinate bound
    intro i
    set π' : 𝓞 K := π * ((s ^ 2 : (𝓞 K)ˣ) : 𝓞 K) with hπ'
    have heq : (π' : K) = ((π : K) * (u : K)) * (((ζ : (𝓞 K)ˣ)⁻¹ : (𝓞 K)ˣ) : K) * (r : K) := by
      have h1 : (π' : K) = (π : K) * ((s ^ 2 : (𝓞 K)ˣ) : K) := rfl
      rw [h1, hs, coe_mul, coe_mul]; ring
    have hζ : ∀ w : InfinitePlace K, w (((ζ : (𝓞 K)ˣ)⁻¹ : (𝓞 K)ˣ) : K) = 1 :=
      (mem_torsion K).mp (Subgroup.inv_mem _ ζ.2)
    have hr : ∀ w : InfinitePlace K, w (r : K) ≤ c := by
      intro w
      rw [← unitsCoe_apply, map_prod, map_prod]
      exact Finset.prod_le_prod₀ (fun i _ => apply_nonneg _ _)
        (fun i _ => parity_bound w (fundSystem K i) (e i))
    have hyw : ∀ w : InfinitePlace K, w ((π : K) * (u : K)) ≤ ‖y‖ := by
      intro w
      have h2 : y = mixedEmbedding K ((π : K) * (u : K)) := by
        rw [hy, unitSMul_smul, hx, ← map_mul, mul_comm]
      have e1 : w ((π : K) * (u : K)) = normAtPlace w y := by
        rw [h2, normAtPlace_apply]
      rw [e1]
      exact normAtPlace_le_norm' w y
    have hplace : ∀ w : InfinitePlace K, normAtPlace w (mixedEmbedding K (π' : K)) ≤ c * ‖y‖ := by
      intro w
      have e1 : normAtPlace w (mixedEmbedding K (π' : K)) = w ((π : K) * (u : K)) * w (r : K) := by
        rw [normAtPlace_apply, heq, map_mul, map_mul, hζ w, mul_one]
      rw [e1, mul_comm c]
      exact mul_le_mul (hyw w) (hr w) (apply_nonneg _ _) (norm_nonneg _)
    have hnorm : ‖mixedEmbedding K (π' : K)‖ ≤ c * ‖y‖ := by
      rw [norm_eq_sup'_normAtPlace]
      exact Finset.sup'_le _ _ (fun w _ => hplace w)
    have hNd : 0 ≤ N ^ ((d : ℝ))⁻¹ := (Real.rpow_pos_of_pos hNpos _).le
    have hfin : B * ‖mixedEmbedding K (π' : K)‖ ≤ max 1 (B * c * R) * N ^ ((d : ℝ))⁻¹ := by
      calc B * ‖mixedEmbedding K (π' : K)‖ ≤ B * (c * (R * N ^ ((d : ℝ))⁻¹)) :=
            mul_le_mul_of_nonneg_left (hnorm.trans (mul_le_mul_of_nonneg_left hyb hc0)) hB0
        _ = (B * c * R) * N ^ ((d : ℝ))⁻¹ := by ring
        _ ≤ max 1 (B * c * R) * N ^ ((d : ℝ))⁻¹ :=
            mul_le_mul_of_nonneg_right (le_max_right _ _) hNd
    rw [hN]
    exact (hB π' i).trans hfin

end R5C
end H10NumberFields

#print axioms H10NumberFields.R5C.gap_unitAdjust_proved
