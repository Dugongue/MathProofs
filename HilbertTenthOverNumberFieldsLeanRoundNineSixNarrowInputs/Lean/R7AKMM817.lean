import Mathproof.H10NumberFields.R4DBox
import TauCeti.NumberTheory.ArithmeticDirichletSeries.Prime.PrimeIdealTheorem

/-!
# `R4D.Gap_KMM817` proved

[KMM+20, Prop 8.17] (Kai–Mimura–Munemasa–Seki–Yoshino, arXiv 2012.15669v2, p. 96–98):
`#(P_K ∩ O_K(ω, M)) ≪ M^n / log M`. We follow the paper's own proof (p. 97–98):

1. *Unit multiplicity* (the role of [KMM+20, Lemma 4.14 (1)]). For a prime element `α` of the box
   `max |a_i| ≤ M`, every conjugate satisfies `|σ α| ≤ A := c₀ M`, and `∏_σ |σ α| = N(α)`, so
   `log |σ α| ∈ [log N(α) − (n−1) log A, log A]`. Two generators of the same prime ideal with the
   same vector `(⌊2 log |σ α|⌋)_σ` differ by an algebraic integer all of whose conjugates are
   `≤ 2`: finitely many (`NumberField.Embeddings.finite_of_norm_le`). Hence
   `#(P_K ∩ box) ≤ #F · ∑_{N𝔭 ≤ X} (2 log (X / N𝔭) + 2)^n`, `X = A^n` (`ncard_primeBox_le`).
2. *Chebyshev upper bound* (the role of [KMM+20, Thm 3.21 (1)], (8.19)): `π_K(y) ≪ y / log y`,
   from TauCeti's prime ideal theorem `TauCeti.primeCount_univ_isEquivalent_div_log`.
3. *Abel summation* (the role of [KMM+20, Lemma 8.18]), done dyadically in `e`-adic levels
   `j = ⌊log (X / N𝔭)⌋`: `∑_j (2j+4)^n π_K(X e^{-j})`, the levels with `X e^{-j} ≥ √X` give
   `≪ X / log X · ∑_j (2j+4)^n e^{-j}`, the others `≪ √X (log X)^{n+2} = o(X / log X)` (`W_le`).

No real places, no sub-gaps. Only the upper bound side of the prime ideal theorem is used.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R7A

open NumberField IsDedekindDomain Filter Asymptotics

/-! ### 1. The level weights are summable -/

theorem weight_le (n j : ℕ) : (2 * (j : ℝ) + 4) ^ n ≤ 6 ^ n * ((j : ℝ) ^ n + 1) := by
  have h6 : (0 : ℝ) < 6 ^ n := by positivity
  rcases Nat.eq_zero_or_pos j with rfl | hj
  · have h0 : (0 : ℝ) ≤ ((0 : ℕ) : ℝ) ^ n := by positivity
    have h46 : (4 : ℝ) ^ n ≤ 6 ^ n := pow_le_pow_left₀ (by norm_num) (by norm_num) n
    calc (2 * ((0 : ℕ) : ℝ) + 4) ^ n = 4 ^ n := by norm_num
      _ ≤ 6 ^ n := h46
      _ ≤ 6 ^ n * (((0 : ℕ) : ℝ) ^ n + 1) := by nlinarith
  · have hj1 : (1 : ℝ) ≤ j := by exact_mod_cast hj
    have hjn : (0 : ℝ) ≤ (j : ℝ) ^ n := by positivity
    calc (2 * (j : ℝ) + 4) ^ n ≤ (6 * (j : ℝ)) ^ n :=
          pow_le_pow_left₀ (by positivity) (by linarith) n
      _ = 6 ^ n * (j : ℝ) ^ n := mul_pow _ _ _
      _ ≤ 6 ^ n * ((j : ℝ) ^ n + 1) := by nlinarith

theorem summable_weight (n : ℕ) :
    Summable (fun j : ℕ => (2 * (j : ℝ) + 4) ^ n * Real.exp (-1) ^ j) := by
  have hr0 : 0 ≤ Real.exp (-1) := (Real.exp_pos _).le
  have hr1 : Real.exp (-1) < 1 := Real.exp_lt_one_iff.mpr (by norm_num)
  have h1 : Summable (fun j : ℕ => (j : ℝ) ^ n * Real.exp (-1) ^ j) :=
    summable_pow_mul_geometric_of_norm_lt_one n (by rwa [Real.norm_eq_abs, abs_of_nonneg hr0])
  have h2 : Summable (fun j : ℕ => Real.exp (-1) ^ j) := summable_geometric_of_lt_one hr0 hr1
  refine Summable.of_nonneg_of_le (fun j => by positivity) (fun j => ?_)
    ((h1.add h2).mul_left (6 ^ n))
  have hrj : 0 ≤ Real.exp (-1) ^ j := pow_nonneg hr0 j
  calc (2 * (j : ℝ) + 4) ^ n * Real.exp (-1) ^ j
      ≤ 6 ^ n * ((j : ℝ) ^ n + 1) * Real.exp (-1) ^ j :=
        mul_le_mul_of_nonneg_right (weight_le n j) hrj
    _ = 6 ^ n * ((j : ℝ) ^ n * Real.exp (-1) ^ j + Real.exp (-1) ^ j) := by ring

/-! ### 2. Chebyshev-type bounds for prime ideals -/

variable (K : Type) [Field K] [NumberField K]

theorem card_primesLE_eq (y : ℝ) :
    TauCeti.primeCount K Set.univ y = ((TauCeti.primesLE K y).card : ℝ) := by
  classical
  rw [TauCeti.primeCount_eq_card]
  simp

/-- `π_K(y) ≤ c · y / log y` for large `y` (from the prime ideal theorem, upper half only). -/
theorem cheb_eventually : ∃ c : ℝ, 0 < c ∧ ∃ Y₀ : ℝ, ∀ y : ℝ, Y₀ ≤ y →
    ((TauCeti.primesLE K y).card : ℝ) ≤ c * (y / Real.log y) := by
  obtain ⟨c, hc⟩ := (TauCeti.primeCount_univ_isEquivalent_div_log K).isBigO.bound
  obtain ⟨Y₀, hY⟩ := eventually_atTop.1 (hc.and (eventually_ge_atTop (2 : ℝ)))
  refine ⟨max c 1, lt_max_of_lt_right one_pos, Y₀, fun y hy => ?_⟩
  obtain ⟨h1, h2⟩ := hY y hy
  have hlog : 0 < Real.log y := Real.log_pos (by linarith)
  have hq : 0 ≤ y / Real.log y := div_nonneg (by linarith) hlog.le
  rw [card_primesLE_eq, Real.norm_of_nonneg (by positivity), Real.norm_of_nonneg hq] at h1
  exact h1.trans (mul_le_mul_of_nonneg_right (le_max_left _ _) hq)

/-- The crude bound `π_K(y) ≤ (n / log 2) · y log y`. -/
theorem card_primesLE_crude {y : ℝ} (hy : 1 ≤ y) :
    ((TauCeti.primesLE K y).card : ℝ) ≤
      Module.finrank ℚ K / Real.log 2 * (y * Real.log y) := by
  rw [← card_primesLE_eq]
  exact TauCeti.primeCount_le_mul_log (K := K) Set.univ hy

/-! ### 3. The weighted prime-ideal sum -/

/-- `W(X) = ∑_{N𝔭 ≤ X} (2 log (X / N𝔭) + 2)^n`, the unit-multiplicity-weighted prime count. -/
noncomputable def W (X : ℝ) : ℝ :=
  ∑ v ∈ TauCeti.primesLE K X,
    (2 * Real.log (X / (Ideal.absNorm v.asIdeal : ℝ)) + 2) ^ Module.finrank ℚ K

/-- Sorting the primes by the level `⌊log (X / N𝔭)⌋`. -/
theorem W_le_levels (X : ℝ) :
    W K X ≤ ∑ j ∈ Finset.range (⌊Real.log X⌋₊ + 1),
      (2 * (j : ℝ) + 4) ^ Module.finrank ℚ K *
        ((TauCeti.primesLE K (X * Real.exp (-1) ^ j)).card : ℝ) := by
  classical
  let N : HeightOneSpectrum (𝓞 K) → ℝ := fun v => (Ideal.absNorm v.asIdeal : ℝ)
  let lev : HeightOneSpectrum (𝓞 K) → ℕ := fun v => ⌊Real.log (X / N v)⌋₊
  have hmem : ∀ v ∈ TauCeti.primesLE K X, 2 ≤ N v ∧ N v ≤ X := fun v hv =>
    ⟨TauCeti.two_le_absNorm_asIdeal_real v, (TauCeti.mem_normLE (fun v : HeightOneSpectrum (𝓞 K) => Ideal.absNorm v.asIdeal)).1 hv⟩
  have hlev : ∀ v ∈ TauCeti.primesLE K X, lev v ∈ Finset.range (⌊Real.log X⌋₊ + 1) := by
    intro v hv
    obtain ⟨h2, hX⟩ := hmem v hv
    have hN0 : 0 < N v := by linarith
    rw [Finset.mem_range, Nat.lt_succ_iff]
    apply Nat.floor_le_floor
    apply Real.log_le_log (div_pos (by linarith) hN0)
    exact div_le_self (by linarith) (by linarith)
  have hterm : ∀ v ∈ TauCeti.primesLE K X,
      (2 * Real.log (X / N v) + 2) ^ Module.finrank ℚ K ≤
        (2 * (lev v : ℝ) + 4) ^ Module.finrank ℚ K := by
    intro v hv
    obtain ⟨h2, hX⟩ := hmem v hv
    have hN0 : 0 < N v := by linarith
    have ht : 0 ≤ Real.log (X / N v) := Real.log_nonneg ((one_le_div hN0).2 hX)
    have hlt : Real.log (X / N v) < (lev v : ℝ) + 1 := Nat.lt_floor_add_one _
    exact pow_le_pow_left₀ (by linarith) (by linarith) _
  have hsub : ∀ j : ℕ, (TauCeti.primesLE K X).filter (fun v => lev v = j) ⊆
      TauCeti.primesLE K (X * Real.exp (-1) ^ j) := by
    intro j v hv
    rw [Finset.mem_filter] at hv
    obtain ⟨hvs, hj⟩ := hv
    obtain ⟨h2, hX⟩ := hmem v hvs
    have hN0 : 0 < N v := by linarith
    have ht : 0 ≤ Real.log (X / N v) := Real.log_nonneg ((one_le_div hN0).2 hX)
    have hjle : (j : ℝ) ≤ Real.log (X / N v) := by
      rw [← hj]; exact Nat.floor_le ht
    have hexp : Real.exp j ≤ X / N v :=
      (Real.le_log_iff_exp_le (div_pos (by linarith) hN0)).1 hjle
    rw [le_div_iff₀ hN0] at hexp
    refine (TauCeti.mem_normLE (fun v : HeightOneSpectrum (𝓞 K) => Ideal.absNorm v.asIdeal)).2 ?_
    show N v ≤ X * Real.exp (-1) ^ j
    have hej : 0 < Real.exp j := Real.exp_pos _
    rw [← Real.exp_nat_mul, mul_neg_one, Real.exp_neg, ← div_eq_mul_inv, le_div_iff₀ hej, mul_comm]
    exact hexp
  calc W K X = ∑ v ∈ TauCeti.primesLE K X, (2 * Real.log (X / N v) + 2) ^ Module.finrank ℚ K := rfl
    _ ≤ ∑ v ∈ TauCeti.primesLE K X, (2 * (lev v : ℝ) + 4) ^ Module.finrank ℚ K :=
        Finset.sum_le_sum hterm
    _ = ∑ j ∈ Finset.range (⌊Real.log X⌋₊ + 1),
          ∑ v ∈ (TauCeti.primesLE K X).filter (fun v => lev v = j),
            (2 * (lev v : ℝ) + 4) ^ Module.finrank ℚ K :=
        (Finset.sum_fiberwise_of_maps_to hlev _).symm
    _ = ∑ j ∈ Finset.range (⌊Real.log X⌋₊ + 1), (2 * (j : ℝ) + 4) ^ Module.finrank ℚ K *
          (((TauCeti.primesLE K X).filter (fun v => lev v = j)).card : ℝ) := by
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [Finset.sum_congr rfl (g := fun _ => (2 * (j : ℝ) + 4) ^ Module.finrank ℚ K)
          (fun v hv => by rw [(Finset.mem_filter.1 hv).2]), Finset.sum_const, nsmul_eq_mul,
          mul_comm]
    _ ≤ _ := by
        refine Finset.sum_le_sum fun j _ => ?_
        exact mul_le_mul_of_nonneg_left (by exact_mod_cast Finset.card_le_card (hsub j))
          (by positivity)

/-- The high levels are negligible: `B √X log X · (J+1)(2J+4)^n ≤ X / log X` eventually,
`J = ⌊log X⌋`. -/
theorem small_part (B : ℝ) (n : ℕ) (hB : 0 < B) : ∀ᶠ X : ℝ in atTop,
    B * (Real.sqrt X * Real.log X) *
        (((⌊Real.log X⌋₊ : ℝ) + 1) * (2 * (⌊Real.log X⌋₊ : ℝ) + 4) ^ n)
      ≤ X / Real.log X := by
  set D : ℝ := 2 * B * 6 ^ n with hD
  have hD0 : 0 < D := by positivity
  have hlo := (isLittleO_log_rpow_rpow_atTop ((n + 3 : ℕ) : ℝ)
    (by norm_num : (0 : ℝ) < 1 / 2)).bound (inv_pos.2 hD0)
  filter_upwards [hlo, eventually_ge_atTop (Real.exp 1)] with X hX hXe
  have hX0 : 0 < X := lt_of_lt_of_le (Real.exp_pos 1) hXe
  have hL1 : 1 ≤ Real.log X := by
    rw [Real.le_log_iff_exp_le hX0]; exact hXe
  have hsq0 : 0 ≤ Real.sqrt X := Real.sqrt_nonneg X
  have hsq : Real.sqrt X * Real.sqrt X = X := Real.mul_self_sqrt hX0.le
  rw [Real.norm_of_nonneg (Real.rpow_nonneg (show (0 : ℝ) ≤ Real.log X by linarith) _),
    Real.norm_of_nonneg (Real.rpow_nonneg hX0.le _), Real.rpow_natCast,
    ← Real.sqrt_eq_rpow] at hX
  have hX' : D * Real.log X ^ (n + 3) ≤ Real.sqrt X := by
    have := mul_le_mul_of_nonneg_left hX hD0.le
    rwa [← mul_assoc, mul_inv_cancel₀ hD0.ne', one_mul] at this
  have hJL : (⌊Real.log X⌋₊ : ℝ) ≤ Real.log X := Nat.floor_le (by linarith)
  have hJ0 : (0 : ℝ) ≤ (⌊Real.log X⌋₊ : ℝ) := Nat.cast_nonneg _
  have h1 : ((⌊Real.log X⌋₊ : ℝ) + 1) ≤ 2 * Real.log X := by linarith
  have h2 : (2 * (⌊Real.log X⌋₊ : ℝ) + 4) ^ n ≤ (6 * Real.log X) ^ n :=
    pow_le_pow_left₀ (by linarith) (by linarith) n
  have hprod : ((⌊Real.log X⌋₊ : ℝ) + 1) * (2 * (⌊Real.log X⌋₊ : ℝ) + 4) ^ n ≤
      2 * Real.log X * (6 * Real.log X) ^ n :=
    mul_le_mul h1 h2 (by positivity) (by linarith)
  have hpre : 0 ≤ B * (Real.sqrt X * Real.log X) :=
    mul_nonneg hB.le (mul_nonneg hsq0 (by linarith))
  rw [le_div_iff₀ (by linarith)]
  calc B * (Real.sqrt X * Real.log X) *
        (((⌊Real.log X⌋₊ : ℝ) + 1) * (2 * (⌊Real.log X⌋₊ : ℝ) + 4) ^ n) * Real.log X
      ≤ B * (Real.sqrt X * Real.log X) * (2 * Real.log X * (6 * Real.log X) ^ n) *
          Real.log X :=
        mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hprod hpre) (by linarith)
    _ = Real.sqrt X * (D * Real.log X ^ (n + 3)) := by rw [hD, mul_pow]; ring
    _ ≤ Real.sqrt X * Real.sqrt X := mul_le_mul_of_nonneg_left hX' hsq0
    _ = X := hsq

/-- **Weighted Chebyshev bound**: `W(X) ≪ X / log X`. -/
theorem W_le : ∃ C : ℝ, 0 < C ∧ ∃ X₀ : ℝ, ∀ X : ℝ, X₀ ≤ X →
    W K X ≤ C * (X / Real.log X) := by
  obtain ⟨c, hc, Y₀, hY⟩ := cheb_eventually K
  have hB0 : 0 < (Module.finrank ℚ K : ℝ) / Real.log 2 :=
    div_pos (by exact_mod_cast Module.finrank_pos) (Real.log_pos one_lt_two)
  set B : ℝ := (Module.finrank ℚ K : ℝ) / Real.log 2 with hB
  set r : ℝ := Real.exp (-1) with hr
  have hr0 : 0 < r := Real.exp_pos _
  have hsum := summable_weight (Module.finrank ℚ K)
  set S : ℝ := ∑' j : ℕ, (2 * (j : ℝ) + 4) ^ Module.finrank ℚ K * r ^ j with hS
  have hS0 : 0 ≤ S := tsum_nonneg fun j => by positivity
  refine ⟨2 * c * S + 1, by positivity, ?_⟩
  obtain ⟨X₀, hX₀⟩ := eventually_atTop.1 ((small_part B (Module.finrank ℚ K) hB0).and
    ((eventually_ge_atTop (Real.exp 1)).and
      (Real.tendsto_sqrt_atTop.eventually (eventually_ge_atTop Y₀))))
  refine ⟨X₀, fun X hX => ?_⟩
  obtain ⟨hsmall, hXe, hXY⟩ := hX₀ X hX
  have hX0 : 0 < X := lt_of_lt_of_le (Real.exp_pos 1) hXe
  have hL1 : 1 ≤ Real.log X := by
    rw [Real.le_log_iff_exp_le hX0]; exact hXe
  have hL0 : 0 < Real.log X := by linarith
  have hlev : ∀ j : ℕ, ((TauCeti.primesLE K (X * r ^ j)).card : ℝ) ≤
      2 * c * (X * r ^ j) / Real.log X + B * (Real.sqrt X * Real.log X) := by
    intro j
    have hrj : r ^ j = Real.exp (-(j : ℝ)) := by rw [hr, ← Real.exp_nat_mul, mul_neg_one]
    have hy0 : 0 < X * r ^ j := by positivity
    have hlogy : Real.log (X * r ^ j) = Real.log X - j := by
      rw [Real.log_mul hX0.ne' (by positivity), hrj, Real.log_exp]; ring
    have hA : 0 ≤ 2 * c * (X * r ^ j) / Real.log X := by positivity
    have hBterm : 0 ≤ B * (Real.sqrt X * Real.log X) := by positivity
    by_cases hj : 2 * (j : ℝ) ≤ Real.log X
    · have hylog : Real.log X / 2 ≤ Real.log (X * r ^ j) := by rw [hlogy]; linarith
      have hyge : Real.sqrt X ≤ X * r ^ j := by
        rw [← Real.log_le_log_iff (Real.sqrt_pos.2 hX0) hy0, Real.log_sqrt hX0.le]
        exact hylog
      have hc' := hY _ (hXY.trans hyge)
      calc ((TauCeti.primesLE K (X * r ^ j)).card : ℝ)
          ≤ c * ((X * r ^ j) / Real.log (X * r ^ j)) := hc'
        _ ≤ c * ((X * r ^ j) / (Real.log X / 2)) :=
          mul_le_mul_of_nonneg_left
            (div_le_div_of_nonneg_left hy0.le (by linarith) hylog) hc.le
        _ = 2 * c * (X * r ^ j) / Real.log X := by rw [div_div_eq_mul_div]; ring
        _ ≤ _ := le_add_of_nonneg_right hBterm
    · push_neg at hj
      by_cases hy1 : X * r ^ j < 2
      · rw [TauCeti.primesLE_eq_empty_of_lt_two (K := K) hy1, Finset.card_empty, Nat.cast_zero]
        exact add_nonneg hA hBterm
      · push_neg at hy1
        have hylt : Real.log (X * r ^ j) ≤ Real.log X / 2 := by rw [hlogy]; linarith
        have hyle : X * r ^ j ≤ Real.sqrt X := by
          rw [← Real.log_le_log_iff hy0 (Real.sqrt_pos.2 hX0), Real.log_sqrt hX0.le]
          exact hylt
        have hcr := card_primesLE_crude K (y := X * r ^ j) (by linarith)
        have hly0 : 0 ≤ Real.log (X * r ^ j) := Real.log_nonneg (by linarith)
        calc ((TauCeti.primesLE K (X * r ^ j)).card : ℝ)
            ≤ B * ((X * r ^ j) * Real.log (X * r ^ j)) := hcr
          _ ≤ B * (Real.sqrt X * Real.log X) := by
            apply mul_le_mul_of_nonneg_left _ hB0.le
            exact mul_le_mul hyle (by linarith) hly0 (Real.sqrt_nonneg _)
          _ ≤ _ := le_add_of_nonneg_left hA
  set J : ℕ := ⌊Real.log X⌋₊ with hJdef
  have hpartial : ∑ j ∈ Finset.range (J + 1), (2 * (j : ℝ) + 4) ^ Module.finrank ℚ K * r ^ j ≤ S :=
    Summable.sum_le_tsum _ (fun j _ => by positivity) hsum
  have hmaxsum : ∑ j ∈ Finset.range (J + 1), (2 * (j : ℝ) + 4) ^ Module.finrank ℚ K ≤
      ((J : ℝ) + 1) * (2 * (J : ℝ) + 4) ^ Module.finrank ℚ K := by
    have := Finset.sum_le_card_nsmul (Finset.range (J + 1))
      (fun j : ℕ => (2 * (j : ℝ) + 4) ^ Module.finrank ℚ K)
      ((2 * (J : ℝ) + 4) ^ Module.finrank ℚ K) (fun j hj => by
        have hjJ : (j : ℝ) ≤ J := by
          exact_mod_cast Nat.lt_succ_iff.1 (Finset.mem_range.1 hj)
        exact pow_le_pow_left₀ (by positivity) (by linarith) _)
    rw [Finset.card_range, nsmul_eq_mul] at this
    push_cast at this
    exact this
  have hc1 : 0 ≤ 2 * c * X / Real.log X := by positivity
  calc W K X ≤ ∑ j ∈ Finset.range (J + 1),
        (2 * (j : ℝ) + 4) ^ Module.finrank ℚ K * ((TauCeti.primesLE K (X * r ^ j)).card : ℝ) :=
        W_le_levels K X
    _ ≤ ∑ j ∈ Finset.range (J + 1), (2 * (j : ℝ) + 4) ^ Module.finrank ℚ K *
          (2 * c * (X * r ^ j) / Real.log X + B * (Real.sqrt X * Real.log X)) :=
        Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_left (hlev j) (by positivity)
    _ = 2 * c * X / Real.log X *
          ∑ j ∈ Finset.range (J + 1), (2 * (j : ℝ) + 4) ^ Module.finrank ℚ K * r ^ j
        + B * (Real.sqrt X * Real.log X) *
          ∑ j ∈ Finset.range (J + 1), (2 * (j : ℝ) + 4) ^ Module.finrank ℚ K := by
        rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun j _ => ?_
        ring
    _ ≤ 2 * c * X / Real.log X * S + B * (Real.sqrt X * Real.log X) *
          (((J : ℝ) + 1) * (2 * (J : ℝ) + 4) ^ Module.finrank ℚ K) :=
        add_le_add (mul_le_mul_of_nonneg_left hpartial hc1)
          (mul_le_mul_of_nonneg_left hmaxsum (by positivity))
    _ ≤ 2 * c * X / Real.log X * S + X / Real.log X := add_le_add le_rfl hsmall
    _ = (2 * c * S + 1) * (X / Real.log X) := by ring

/-! ### 4. Prime elements in a box: the unit multiplicity -/

/-- The constant `c₀` with `|σ α| ≤ c₀ M` on the box `max |a_i| ≤ M`. -/
noncomputable def c0 : ℝ :=
  1 + ∑ σ : K →+* ℂ, ∑ i, ‖σ ((RingOfIntegers.basis K i : 𝓞 K) : K)‖

theorem one_le_c0 : 1 ≤ c0 K := by
  unfold c0
  have : 0 ≤ ∑ σ : K →+* ℂ, ∑ i, ‖σ ((RingOfIntegers.basis K i : 𝓞 K) : K)‖ := by positivity
  linarith

theorem norm_le_of_box {M : ℕ} {α : 𝓞 K}
    (h : ∀ i, |(RingOfIntegers.basis K).repr α i| ≤ (M : ℤ)) (σ : K →+* ℂ) :
    ‖σ (α : K)‖ ≤ c0 K * M := by
  have hα : (α : K) = ∑ i, ((RingOfIntegers.basis K).repr α i : ℤ) •
      ((RingOfIntegers.basis K i : 𝓞 K) : K) := by
    have := congrArg (algebraMap (𝓞 K) K) ((RingOfIntegers.basis K).sum_repr α)
    rw [map_sum] at this
    simp only [map_zsmul] at this
    exact this.symm
  have hM : ∀ i, |(((RingOfIntegers.basis K).repr α i : ℤ) : ℝ)| ≤ M := fun i => by
    exact_mod_cast h i
  have hsingle : (∑ i, ‖σ ((RingOfIntegers.basis K i : 𝓞 K) : K)‖) ≤
      ∑ τ : K →+* ℂ, ∑ i, ‖τ ((RingOfIntegers.basis K i : 𝓞 K) : K)‖ :=
    Finset.single_le_sum (f := fun τ : K →+* ℂ => ∑ i, ‖τ ((RingOfIntegers.basis K i : 𝓞 K) : K)‖)
      (fun τ _ => by positivity) (Finset.mem_univ σ)
  rw [hα, map_sum]
  calc ‖∑ i, σ (((RingOfIntegers.basis K).repr α i : ℤ) • ((RingOfIntegers.basis K i : 𝓞 K) : K))‖
      ≤ ∑ i, ‖σ (((RingOfIntegers.basis K).repr α i : ℤ) •
          ((RingOfIntegers.basis K i : 𝓞 K) : K))‖ := norm_sum_le _ _
    _ = ∑ i, |(((RingOfIntegers.basis K).repr α i : ℤ) : ℝ)| *
          ‖σ ((RingOfIntegers.basis K i : 𝓞 K) : K)‖ := by
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [map_zsmul, zsmul_eq_mul, norm_mul, Complex.norm_intCast]
    _ ≤ ∑ i, (M : ℝ) * ‖σ ((RingOfIntegers.basis K i : 𝓞 K) : K)‖ :=
        Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_right (hM i) (norm_nonneg _)
    _ = M * ∑ i, ‖σ ((RingOfIntegers.basis K i : 𝓞 K) : K)‖ := by rw [Finset.mul_sum]
    _ ≤ M * c0 K := by
        apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg M)
        unfold c0
        linarith
    _ = c0 K * M := mul_comm _ _

/-- `∏_σ |σ x| = |N_{K/ℚ}(x)|` over the complex embeddings. -/
theorem prod_norm_eq (x : K) : ∏ σ : K →+* ℂ, ‖σ x‖ = |(Algebra.norm ℚ x : ℝ)| := by
  have h := congrArg (fun z : ℂ => ‖z‖) (Algebra.norm_eq_prod_embeddings ℚ ℂ x)
  simp only [norm_prod] at h
  rw [← Fintype.prod_equiv (RingHom.equivRatAlgHom K ℂ) (fun f => ‖f x‖) (fun φ => ‖φ x‖)
    fun _ => by simp [RingHom.equivRatAlgHom_apply]] at h
  rw [← h, eq_ratCast, Complex.norm_ratCast]

theorem absNorm_eq_prod (α : 𝓞 K) :
    (Ideal.absNorm (Ideal.span {α}) : ℝ) = ∏ σ : K →+* ℂ, ‖σ (α : K)‖ := by
  rw [prod_norm_eq, Ideal.absNorm_span_singleton, ← Algebra.coe_norm_int, Nat.cast_natAbs,
    Int.cast_abs]
  simp

theorem coe_ne_zero {α : 𝓞 K} (hα : α ≠ 0) : (α : K) ≠ 0 :=
  RingOfIntegers.coe_ne_zero_iff.2 hα

/-- The lower bound `log |σ α| ≥ log N(α) − (n−1) log A` when all conjugates are `≤ A`. -/
theorem log_norm_lower {α : 𝓞 K} (hα : α ≠ 0) {A : ℝ}
    (hle : ∀ τ : K →+* ℂ, ‖τ (α : K)‖ ≤ A) (σ : K →+* ℂ) :
    Real.log (Ideal.absNorm (Ideal.span {α}) : ℝ) -
        ((Module.finrank ℚ K : ℝ) - 1) * Real.log A ≤ Real.log ‖σ (α : K)‖ := by
  classical
  have hne : ∀ τ : K →+* ℂ, ‖τ (α : K)‖ ≠ 0 := fun τ => by
    rw [norm_ne_zero_iff, map_ne_zero]
    exact coe_ne_zero K hα
  rw [absNorm_eq_prod, Real.log_prod (fun τ _ => hne τ),
    ← Finset.add_sum_erase _ _ (Finset.mem_univ σ)]
  have hsum : ∑ τ ∈ Finset.univ.erase σ, Real.log ‖τ (α : K)‖ ≤
      ((Module.finrank ℚ K : ℝ) - 1) * Real.log A := by
    have h1 := Finset.sum_le_card_nsmul (Finset.univ.erase σ) (fun τ => Real.log ‖τ (α : K)‖)
      (Real.log A)
      (fun τ _ => Real.log_le_log (lt_of_le_of_ne (norm_nonneg _) (hne τ).symm) (hle τ))
    rw [Finset.card_erase_of_mem (Finset.mem_univ σ), Finset.card_univ,
      NumberField.Embeddings.card, nsmul_eq_mul] at h1
    rwa [Nat.cast_sub Module.finrank_pos, Nat.cast_one] at h1
  linarith

/-- **Unit multiplicity count**: `#(P_K ∩ box_M) ≤ #F · W((c₀ M)^n)`. -/
theorem ncard_primeBox_le (M : ℕ) (hM : 1 ≤ M) :
    ((R2D.primeBox K M).ncard : ℝ) ≤
      ((Embeddings.finite_of_norm_le K ℂ 2).toFinset.card : ℝ) *
        W K ((c0 K * M) ^ Module.finrank ℚ K) := by
  classical
  set A : ℝ := c0 K * M with hAdef
  have hA1 : 1 ≤ A := one_le_mul_of_one_le_of_one_le (one_le_c0 K) (by exact_mod_cast hM)
  have hA0 : 0 < A := by linarith
  set X : ℝ := A ^ Module.finrank ℚ K with hXdef
  set F := (Embeddings.finite_of_norm_le K ℂ 2).toFinset with hF
  set s := (R4D.primeBox_finite (K := K) M).toFinset with hs
  have hs' : (R2D.primeBox K M).ncard = s.card :=
    Set.ncard_eq_toFinset_card _ (R4D.primeBox_finite (K := K) M)
  let key : 𝓞 K → Ideal (𝓞 K) × ((K →+* ℂ) → ℤ) := fun α =>
    (Ideal.span {α}, fun σ => ⌊2 * Real.log ‖σ (α : K)‖⌋)
  have hbox : ∀ α ∈ s, Prime α ∧ ∀ σ : K →+* ℂ, ‖σ (α : K)‖ ≤ A := by
    intro α hα
    rw [hs, Set.Finite.mem_toFinset] at hα
    exact ⟨hα.1, fun σ => norm_le_of_box K hα.2 σ⟩
  -- the fibres of `key` have at most `#F` elements
  have hfib : ∀ k ∈ s.image key, (s.filter (fun β => key β = k)).card ≤ F.card := by
    intro k hk
    obtain ⟨α, hαs, rfl⟩ := Finset.mem_image.1 hk
    have hα0 : α ≠ 0 := (hbox α hαs).1.ne_zero
    have hαK : (α : K) ≠ 0 := coe_ne_zero K hα0
    refine Finset.card_le_card_of_injOn (fun β : 𝓞 K => (β : K) / (α : K)) ?_ ?_
    · intro β hβ
      rw [Finset.mem_coe, Finset.mem_filter] at hβ
      obtain ⟨hβs, hkey⟩ := hβ
      have hβ0 : β ≠ 0 := (hbox β hβs).1.ne_zero
      have hβK : (β : K) ≠ 0 := coe_ne_zero K hβ0
      have hspan : Ideal.span {β} = Ideal.span {α} := congrArg Prod.fst hkey
      have hfl : (fun σ : K →+* ℂ => ⌊2 * Real.log ‖σ (β : K)‖⌋) =
          (fun σ : K →+* ℂ => ⌊2 * Real.log ‖σ (α : K)‖⌋) := congrArg Prod.snd hkey
      obtain ⟨u, hu⟩ := Ideal.span_singleton_eq_span_singleton.1 hspan.symm
      have hq : (β : K) / (α : K) = ((u : 𝓞 K) : K) := by
        rw [div_eq_iff hαK, ← hu]
        exact (map_mul (algebraMap (𝓞 K) K) α u).trans (mul_comm _ _)
      rw [Finset.mem_coe, hF, Set.Finite.mem_toFinset]
      refine ⟨?_, fun σ => ?_⟩
      · show IsIntegral ℤ ((β : K) / (α : K))
        rw [hq]
        exact RingOfIntegers.isIntegral_coe (u : 𝓞 K)
      · show ‖σ ((β : K) / (α : K))‖ ≤ 2
        have hfσ : ⌊2 * Real.log ‖σ (β : K)‖⌋ = ⌊2 * Real.log ‖σ (α : K)‖⌋ := congrFun hfl σ
        have habs := Int.abs_sub_lt_one_of_floor_eq_floor hfσ
        have hpa : 0 < ‖σ (α : K)‖ := norm_pos_iff.2 ((map_ne_zero σ).2 hαK)
        have hpb : 0 < ‖σ (β : K)‖ := norm_pos_iff.2 ((map_ne_zero σ).2 hβK)
        have hlt : Real.log ‖σ (β : K)‖ - Real.log ‖σ (α : K)‖ < 1 / 2 := by
          have := (abs_lt.1 habs).2; linarith
        have hl2 := Real.log_two_gt_d9
        rw [map_div₀, norm_div, div_le_iff₀ hpa,
          ← Real.log_le_log_iff hpb (by positivity), Real.log_mul (by norm_num) hpa.ne']
        linarith
    · intro β₁ _ β₂ _ h
      have h2 : (β₁ : K) / (α : K) = (β₂ : K) / (α : K) := h
      exact RingOfIntegers.coe_injective ((div_left_inj₀ hαK).1 h2)
  -- the image of `key`
  let hi : ℤ := ⌊2 * Real.log A⌋
  let lo : HeightOneSpectrum (𝓞 K) → ℤ := fun v =>
    ⌊2 * (Real.log (Ideal.absNorm v.asIdeal : ℝ) - ((Module.finrank ℚ K : ℝ) - 1) * Real.log A)⌋
  let T : HeightOneSpectrum (𝓞 K) → Finset (Ideal (𝓞 K) × ((K →+* ℂ) → ℤ)) := fun v =>
    (Fintype.piFinset (fun _ : K →+* ℂ => Finset.Icc (lo v) hi)).image (fun z => (v.asIdeal, z))
  have himg : s.image key ⊆ (TauCeti.primesLE K X).biUnion T := by
    intro k hk
    obtain ⟨α, hαs, rfl⟩ := Finset.mem_image.1 hk
    obtain ⟨hpr, hle⟩ := hbox α hαs
    have hα0 : α ≠ 0 := hpr.ne_zero
    have hαK : (α : K) ≠ 0 := coe_ne_zero K hα0
    let v : HeightOneSpectrum (𝓞 K) :=
      ⟨Ideal.span {α}, (Ideal.span_singleton_prime hα0).2 hpr, by
        rw [Ne, Ideal.span_singleton_eq_bot]; exact hα0⟩
    rw [Finset.mem_biUnion]
    refine ⟨v, ?_, ?_⟩
    · refine (TauCeti.mem_normLE (fun v : HeightOneSpectrum (𝓞 K) => Ideal.absNorm v.asIdeal)).2 ?_
      show (Ideal.absNorm (Ideal.span {α}) : ℝ) ≤ X
      rw [absNorm_eq_prod, hXdef]
      calc ∏ σ : K →+* ℂ, ‖σ (α : K)‖ ≤ ∏ _σ : K →+* ℂ, A :=
            Finset.prod_le_prod₀ (fun σ _ => norm_nonneg _) (fun σ _ => hle σ)
        _ = A ^ Module.finrank ℚ K := by
            rw [Finset.prod_const, Finset.card_univ, NumberField.Embeddings.card]
    · refine Finset.mem_image.2 ⟨fun σ => ⌊2 * Real.log ‖σ (α : K)‖⌋, ?_, rfl⟩
      rw [Fintype.mem_piFinset]
      intro σ
      rw [Finset.mem_Icc]
      have hpos : 0 < ‖σ (α : K)‖ := norm_pos_iff.2 ((map_ne_zero σ).2 hαK)
      constructor
      · apply Int.floor_le_floor
        have := log_norm_lower K hα0 hle σ
        show 2 * (Real.log (Ideal.absNorm (Ideal.span {α}) : ℝ) -
          ((Module.finrank ℚ K : ℝ) - 1) * Real.log A) ≤ 2 * Real.log ‖σ (α : K)‖
        linarith
      · apply Int.floor_le_floor
        have := Real.log_le_log hpos (hle σ)
        linarith
  have hcardT : ∀ v ∈ TauCeti.primesLE K X, ((T v).card : ℝ) ≤
      (2 * Real.log (X / (Ideal.absNorm v.asIdeal : ℝ)) + 2) ^ Module.finrank ℚ K := by
    intro v hv
    have hN2 := TauCeti.two_le_absNorm_asIdeal_real v
    have hNX : (Ideal.absNorm v.asIdeal : ℝ) ≤ X := (TauCeti.mem_normLE (fun v : HeightOneSpectrum (𝓞 K) => Ideal.absNorm v.asIdeal)).1 hv
    have hN0 : (0 : ℝ) < Ideal.absNorm v.asIdeal := by linarith
    have hX0 : 0 < X := by positivity
    have hlogX : Real.log X = (Module.finrank ℚ K : ℝ) * Real.log A := by
      rw [hXdef, Real.log_pow]
    have hlogq : Real.log (X / (Ideal.absNorm v.asIdeal : ℝ)) =
        Real.log X - Real.log (Ideal.absNorm v.asIdeal : ℝ) :=
      Real.log_div hX0.ne' hN0.ne'
    have hq0 : 0 ≤ Real.log (X / (Ideal.absNorm v.asIdeal : ℝ)) :=
      Real.log_nonneg ((one_le_div hN0).2 hNX)
    have hT : (T v).card ≤ (Finset.Icc (lo v) hi).card ^ Module.finrank ℚ K := by
      refine (Finset.card_image_le).trans ?_
      rw [Fintype.card_piFinset, Finset.prod_const, Finset.card_univ, NumberField.Embeddings.card]
    have hIcc : ((Finset.Icc (lo v) hi).card : ℝ) ≤
        2 * Real.log (X / (Ideal.absNorm v.asIdeal : ℝ)) + 2 := by
      rw [Int.card_Icc]
      have h1 : ((hi : ℤ) : ℝ) ≤ 2 * Real.log A := Int.floor_le _
      have h2 : 2 * (Real.log (Ideal.absNorm v.asIdeal : ℝ) -
          ((Module.finrank ℚ K : ℝ) - 1) * Real.log A) - 1 < ((lo v : ℤ) : ℝ) :=
        Int.sub_one_lt_floor _
      rcases le_or_gt (hi + 1 - lo v) 0 with hz | hz
      · rw [Int.toNat_of_nonpos hz, Nat.cast_zero]; linarith
      · have hc : (((hi + 1 - lo v).toNat : ℕ) : ℝ) = ((hi + 1 - lo v : ℤ) : ℝ) := by
          rw [← Int.cast_natCast (R := ℝ), Int.toNat_of_nonneg hz.le]
        rw [hc]; push_cast; linarith
    calc ((T v).card : ℝ) ≤ ((Finset.Icc (lo v) hi).card : ℝ) ^ Module.finrank ℚ K := by
          exact_mod_cast hT
      _ ≤ _ := pow_le_pow_left₀ (Nat.cast_nonneg _) hIcc _
  have himgcard : ((s.image key).card : ℝ) ≤ W K X := by
    have h1 : (s.image key).card ≤ ∑ v ∈ TauCeti.primesLE K X, (T v).card :=
      (Finset.card_le_card himg).trans Finset.card_biUnion_le
    calc ((s.image key).card : ℝ) ≤ ∑ v ∈ TauCeti.primesLE K X, ((T v).card : ℝ) := by
          exact_mod_cast h1
      _ ≤ W K X := Finset.sum_le_sum hcardT
  have hmain : s.card ≤ F.card * (s.image key).card := Finset.card_le_mul_card_image s F.card hfib
  rw [hs']
  calc (s.card : ℝ) ≤ (F.card : ℝ) * ((s.image key).card : ℝ) := by exact_mod_cast hmain
    _ ≤ F.card * W K X := mul_le_mul_of_nonneg_left himgcard (Nat.cast_nonneg _)

end R7A

open R7A in
/-- **[KMM+20, Prop 8.17] proved**: `R4D.Gap_KMM817`. -/
theorem R7A.gap_KMM817_proved : R4D.Gap_KMM817 := by
  intro K _ _
  obtain ⟨CW, hCW, X₀, hW⟩ := W_le K
  have hd : 0 < Module.finrank ℚ K := Module.finrank_pos
  have hc0 := one_le_c0 K
  have hCpos : 0 < ((NumberField.Embeddings.finite_of_norm_le K ℂ 2).toFinset.card : ℝ) * CW *
      c0 K ^ Module.finrank ℚ K + 1 := by
    have := mul_nonneg (mul_nonneg (Nat.cast_nonneg
      (NumberField.Embeddings.finite_of_norm_le K ℂ 2).toFinset.card) hCW.le)
      (pow_nonneg (by linarith : (0 : ℝ) ≤ c0 K) (Module.finrank ℚ K))
    linarith
  refine ⟨((NumberField.Embeddings.finite_of_norm_le K ℂ 2).toFinset.card : ℝ) * CW *
    c0 K ^ Module.finrank ℚ K + 1, hCpos, max 2 ⌈X₀⌉₊, fun M hM => ?_⟩
  have hM2 : 2 ≤ M := le_of_max_le_left hM
  have hMR : (2 : ℝ) ≤ M := by exact_mod_cast hM2
  have hMX : X₀ ≤ M := (Nat.le_ceil X₀).trans (by exact_mod_cast le_of_max_le_right hM)
  have hAM : (M : ℝ) ≤ c0 K * M := le_mul_of_one_le_left (by linarith) hc0
  have hA1 : 1 ≤ c0 K * M := by linarith
  have hA0 : 0 < c0 K * M := by linarith
  have hAX : c0 K * M ≤ (c0 K * M) ^ Module.finrank ℚ K := le_self_pow₀ hA1 hd.ne'
  have hX0 : 0 < (c0 K * M) ^ Module.finrank ℚ K := by positivity
  have hXge : X₀ ≤ (c0 K * M) ^ Module.finrank ℚ K := by linarith
  have hcount := ncard_primeBox_le K M (by omega)
  have hWX := hW _ hXge
  have hlogM : 0 < Real.log M := Real.log_pos (by linarith)
  have hlogX : Real.log M ≤ Real.log ((c0 K * M) ^ Module.finrank ℚ K) :=
    Real.log_le_log (by linarith) (by linarith)
  have hXq : (c0 K * M) ^ Module.finrank ℚ K / Real.log ((c0 K * M) ^ Module.finrank ℚ K) ≤
      c0 K ^ Module.finrank ℚ K * (M : ℝ) ^ Module.finrank ℚ K / Real.log M := by
    rw [← mul_pow]
    exact div_le_div_of_nonneg_left hX0.le hlogM hlogX
  set Fc : ℝ := ((NumberField.Embeddings.finite_of_norm_le K ℂ 2).toFinset.card : ℝ)
  have hFc : 0 ≤ Fc := Nat.cast_nonneg _
  have hMn : 0 ≤ (M : ℝ) ^ Module.finrank ℚ K / Real.log M := by positivity
  calc ((R2D.primeBox K M).ncard : ℝ)
      ≤ Fc * W K ((c0 K * M) ^ Module.finrank ℚ K) := hcount
    _ ≤ Fc * (CW * ((c0 K * M) ^ Module.finrank ℚ K /
          Real.log ((c0 K * M) ^ Module.finrank ℚ K))) := mul_le_mul_of_nonneg_left hWX hFc
    _ ≤ Fc * (CW * (c0 K ^ Module.finrank ℚ K * (M : ℝ) ^ Module.finrank ℚ K / Real.log M)) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hXq hCW.le) hFc
    _ = (Fc * CW * c0 K ^ Module.finrank ℚ K) * ((M : ℝ) ^ Module.finrank ℚ K / Real.log M) := by
        ring
    _ ≤ (Fc * CW * c0 K ^ Module.finrank ℚ K + 1) *
          ((M : ℝ) ^ Module.finrank ℚ K / Real.log M) :=
        mul_le_mul_of_nonneg_right (by linarith) hMn
    _ = (Fc * CW * c0 K ^ Module.finrank ℚ K + 1) * (M : ℝ) ^ Module.finrank ℚ K / Real.log M := by
        ring

end H10NumberFields

#print axioms H10NumberFields.R7A.gap_KMM817_proved
