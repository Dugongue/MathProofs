import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.MvPolynomial

/-!
# local lemmas for Lemma 5.1 of Bhargava–Burungale (arXiv 2612.08971)

Lemma 5.1 (text l.1652) derives from `abc_K` the bound `h(T) ≪ 1 + log D_Θ(T)`.  The paper
quotes the truncated height inequality on `ℙ¹` obtained from `abc_K` through Belyi's
construction (Elkies 1991, Granville 1998, Pasten–Vidaux §2).  Here the Belyi map is explicit:

  `f(T) = (T - 1) (T - 4)² / (2 (T - 2)³)`,   `1 - f(T) = T² (T - 3) / (2 (T - 2)³)`.

It is the Chebyshev polynomial `T₃` composed with the Möbius map `T ↦ 1/(T - 2)` and the affine
map `u ↦ (1 + u)/2`; it is defined over `ℚ`, has degree 3, is unramified outside `{0, 1, ∞}` and
`f⁻¹{0,1,∞} = {0,1,2,3,4}` (five marks, `∞ ↦ 1/2`).  So `abc_K` applied to `x = f(T) ∈ K`
is exactly the Belyi step, with no auxiliary field.

Contents.
* `exists_logHeight_belyiVal_ge` : `h(f(T)) ≥ 3 h(T - 2) - C`, from Mathlib's
  `Height.logHeight_eval_ge'` and an explicit Bézout certificate.
* `contact_of_rad` : away from the primes above 2, a prime in the radical of `f(T)` or of
  `f(T) - 1` is a prime where `T` meets one of the marks `0,…,4`.
* `log_absNorm_le_half` : at a prime where `T` meets a mark with valuation `k ≥ 1`,
  `log N v ≤ ½ k log N v + ½ [k odd] log N v` (the odd-valuation argument of Lemma 5.1).
* `radSum_le` and `logHeight_le_of_abc` : the assembled inequality
  `h(T) ≤ (11/5) Σ_{odd contact primes ∉ S0} log N v + B`.
-/

set_option autoImplicit false

noncomputable section

namespace H10NumberFields.L2

open NumberField IsDedekindDomain Height Real

/-! ### The Belyi map -/

section Belyi

variable {K : Type*} [Field K]

/-- Numerator `(T-1)(T-4)²` of the Belyi map. -/
def belyiNum (T : K) : K := (T - 1) * (T - 4) ^ 2

/-- Denominator `2(T-2)³` of the Belyi map. -/
def belyiDen (T : K) : K := 2 * (T - 2) ^ 3

/-- The Belyi map `f(T) = (T-1)(T-4)²/(2(T-2)³)`. -/
def belyiVal (T : K) : K := belyiNum T / belyiDen T

lemma belyiDen_sub_belyiNum (T : K) : belyiDen T - belyiNum T = T ^ 2 * (T - 3) := by
  unfold belyiDen belyiNum; ring

lemma belyiVal_sub_one (T : K) (h : belyiDen T ≠ 0) :
    belyiVal T - 1 = -(T ^ 2 * (T - 3)) / belyiDen T := by
  rw [belyiVal, div_sub_one h, ← belyiDen_sub_belyiNum, neg_sub]

variable [CharZero K]

lemma belyiDen_ne_zero {T : K} (h2 : T ≠ 2) : belyiDen T ≠ 0 := by
  unfold belyiDen
  exact mul_ne_zero two_ne_zero (pow_ne_zero _ (sub_ne_zero.mpr h2))

lemma belyiNum_ne_zero {T : K} (h1 : T ≠ 1) (h4 : T ≠ 4) : belyiNum T ≠ 0 := by
  unfold belyiNum
  exact mul_ne_zero (sub_ne_zero.mpr h1) (pow_ne_zero _ (sub_ne_zero.mpr h4))

lemma belyiVal_ne_zero {T : K} (h1 : T ≠ 1) (h2 : T ≠ 2) (h4 : T ≠ 4) : belyiVal T ≠ 0 :=
  div_ne_zero (belyiNum_ne_zero h1 h4) (belyiDen_ne_zero h2)

lemma belyiVal_ne_one {T : K} (h0 : T ≠ 0) (h2 : T ≠ 2) (h3 : T ≠ 3) : belyiVal T ≠ 1 := by
  intro h
  have hd := belyiDen_ne_zero h2
  have h' : belyiDen T - belyiNum T = 0 := by
    rw [belyiVal, div_eq_one_iff_eq hd] at h
    rw [h, sub_self]
  rw [belyiDen_sub_belyiNum] at h'
  exact mul_ne_zero (pow_ne_zero _ h0) (sub_ne_zero.mpr h3) h'

end Belyi

/-! ### Height of `f(T)`: the lower bound `h(f(T)) ≥ 3 h(T-2) - C` -/

section HeightLower

open MvPolynomial

variable {K : Type*} [Field K]

/-- Bézout certificate for the homogenised pair `p = (X₀³ - 3X₀²X₁ + 4X₁³, 2X₀³)`
(which is `(belyiNum, belyiDen)` in the coordinate `y = T - 2`):
`Σ_j q(k,j) p_j = X_k⁵`. -/
def certQ : Fin 2 × Fin 2 → MvPolynomial (Fin 2) K := fun a =>
  if a.1 = 0 then
    (if a.2 = 0 then 0 else C (1 / 2 : K) * X 0 ^ 2)
  else
    (if a.2 = 0 then C (1 / 4 : K) * X 1 ^ 2 + C (3 / 16 : K) * X 0 ^ 2
     else C (-1 / 8 : K) * X 1 ^ 2 + C (-3 / 32 : K) * X 0 ^ 2 + C (9 / 32 : K) * (X 0 * X 1))

/-- The homogenised Belyi pair in the coordinate `y = T - 2`. -/
def certP : Fin 2 → MvPolynomial (Fin 2) K := fun j =>
  if j = 0 then X 0 ^ 3 - C (3 : K) * (X 0 ^ 2 * X 1) + C (4 : K) * X 1 ^ 3
  else C (2 : K) * X 0 ^ 3

lemma certQ_isHomogeneous (a : Fin 2 × Fin 2) : (certQ (K := K) a).IsHomogeneous 2 := by
  have hXX : (X 0 * X 1 : MvPolynomial (Fin 2) K).IsHomogeneous 2 :=
    (isHomogeneous_X K (0 : Fin 2)).mul (isHomogeneous_X K (1 : Fin 2))
  unfold certQ
  split_ifs
  · exact isHomogeneous_zero ..
  · exact isHomogeneous_C_mul_X_pow _ _ _
  · exact (isHomogeneous_C_mul_X_pow _ _ _).add (isHomogeneous_C_mul_X_pow _ _ _)
  · exact ((isHomogeneous_C_mul_X_pow _ _ _).add (isHomogeneous_C_mul_X_pow _ _ _)).add
      (hXX.C_mul _)

lemma cert_eval [CharZero K] (y : K) (k : Fin 2) :
    ∑ j, (certQ (k, j)).eval ![y, 1] * (certP j).eval ![y, 1] =
      (![y, 1] : Fin 2 → K) k ^ (2 + 3) := by
  fin_cases k <;> simp [certQ, certP, Fin.sum_univ_two] <;> ring

variable [NumberField K]

/-- `h(f(T)) ≥ 3 h(T - 2) - C` for the (non-normalised) logarithmic height `logHeight₁`. -/
theorem exists_logHeight_belyiVal_ge :
    ∃ C : ℝ, ∀ T : K, C + 3 * logHeight₁ (T - 2) ≤ logHeight₁ (belyiVal T) := by
  obtain ⟨C, hC⟩ := logHeight_eval_ge' (K := K) (N := 3) (certQ_isHomogeneous (K := K))
  refine ⟨C, fun T => ?_⟩
  have h := hC certP (x := ![T - 2, 1]) (cert_eval (T - 2))
  have hp : (fun j => (certP j).eval ![T - 2, 1]) = ![belyiNum T, belyiDen T] := by
    funext j
    fin_cases j <;> simp [certP, belyiNum, belyiDen] <;> ring
  rw [hp, ← logHeight₁_eq_logHeight, ← logHeight₁_div_eq_logHeight] at h
  simpa [belyiVal] using h

end HeightLower

/-! ### Valuations at a finite place -/

section Valuation

variable {K : Type*} [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

lemma val_natCast_le_one (n : ℕ) : v.valuation K (n : K) ≤ 1 := by
  simpa [map_natCast] using v.valuation_le_one (K := K) (n : 𝓞 K)

/-- If `T` meets none of the marks `0,…,4` at `v`, then `T - n` has the same valuation as `T`
for every mark `n`, and that valuation is nonzero. -/
lemma val_sub_eq_of_noContact {T : K} (hT : ∀ n : ℕ, n ≤ 4 → 1 ≤ v.valuation K (T - n)) :
    v.valuation K T ≠ 0 ∧ ∀ n : ℕ, n ≤ 4 → v.valuation K (T - n) = v.valuation K T := by
  have h0 : 1 ≤ v.valuation K T := by simpa using hT 0 (by norm_num)
  refine ⟨ne_of_gt (lt_of_lt_of_le zero_lt_one h0), fun n hn => ?_⟩
  rcases lt_or_ge 1 (v.valuation K T) with hlt | hle
  · exact Valuation.map_sub_eq_of_lt_left _ (lt_of_le_of_lt (val_natCast_le_one v n) hlt)
  · have hT1 : v.valuation K T = 1 := le_antisymm hle h0
    rw [hT1]
    refine le_antisymm ?_ (hT n hn)
    exact Valuation.map_sub_le _ (hT1 ▸ le_refl _) (val_natCast_le_one v n)

lemma val_belyi_eq_one {T : K} (h2 : v.valuation K 2 = 1) (hT2 : T ≠ 2)
    (hT : ∀ n : ℕ, n ≤ 4 → 1 ≤ v.valuation K (T - n)) :
    v.valuation K (belyiVal T) = 1 ∧ v.valuation K (belyiVal T - 1) = 1 := by
  obtain ⟨ht, key⟩ := val_sub_eq_of_noContact v hT
  set t := v.valuation K T
  have e0 : v.valuation K T = t := rfl
  have e1 : v.valuation K (T - 1) = t := by simpa using key 1 (by norm_num)
  have e2 : v.valuation K (T - 2) = t := by simpa using key 2 (by norm_num)
  have e3 : v.valuation K (T - 3) = t := by simpa using key 3 (by norm_num)
  have e4 : v.valuation K (T - 4) = t := by simpa using key 4 (by norm_num)
  have h3 : t * t ^ 2 = t ^ 3 := (pow_succ' t 2).symm
  have h3' : t ^ 2 * t = t ^ 3 := (pow_succ t 2).symm
  have hd : belyiDen T ≠ 0 := belyiDen_ne_zero hT2
  constructor
  · rw [belyiVal, belyiNum, belyiDen, map_div₀, map_mul, map_mul, map_pow, map_pow, e1, e4, e2,
      h2, one_mul, h3, div_self (pow_ne_zero _ ht)]
  · rw [belyiVal_sub_one T hd, map_div₀, Valuation.map_neg, belyiDen, map_mul, map_mul, map_pow,
      map_pow, e0, e3, e2, h2, one_mul, h3', div_self (pow_ne_zero _ ht)]

/-- Away from the primes above `2`, a prime of the radical of `f(T)(f(T) - 1)` is a prime where
`T` meets one of the marks `0,…,4`. -/
lemma contact_of_rad {T : K} (h2 : v.valuation K 2 = 1) (hT2 : T ≠ 2)
    (h : v.valuation K (belyiVal T) ≠ 1 ∨ v.valuation K (belyiVal T - 1) ≠ 1) :
    ∃ n : ℕ, n ≤ 4 ∧ v.valuation K (T - n) < 1 := by
  by_contra hc
  push_neg at hc
  obtain ⟨e1, e2⟩ := val_belyi_eq_one v h2 hT2 hc
  rcases h with h | h
  · exact h e1
  · exact h e2

/-- The `v`-adic contribution `log⁺ |z⁻¹|_v` at a prime with `v(z) < 1` equals
`k log N v`, `k = -log v(z) ≥ 1`. -/
lemma posLog_mk_inv_eq {z : K} (hz : z ≠ 0) (hc : v.valuation K z < 1) :
    log⁺ (FinitePlace.mk v z⁻¹) =
        ((-WithZero.log (v.valuation K z) : ℤ) : ℝ) * log (Ideal.absNorm v.asIdeal : ℝ) ∧
      1 ≤ -WithZero.log (v.valuation K z) := by
  have ha : v.valuation K z ≠ 0 := (Valuation.ne_zero_iff _).mpr hz
  have hk : 1 ≤ -WithZero.log (v.valuation K z) := by
    have : WithZero.log (v.valuation K z) < 0 := by
      rw [WithZero.log_lt_iff_lt_exp ha]; simpa using hc
    omega
  refine ⟨?_, hk⟩
  have hai : v.valuation K z⁻¹ ≠ 0 := (Valuation.ne_zero_iff _).mpr (inv_ne_zero hz)
  have hN : (1 : ℝ) ≤ (Ideal.absNorm v.asIdeal : ℝ) := by
    exact_mod_cast (NumberField.HeightOneSpectrum.one_lt_absNorm v).le
  rw [FinitePlace.mk_apply, FinitePlace.norm_embedding',
    WithZeroMulInt.toNNReal_neg_apply _ hai, NNReal.coe_zpow, map_inv₀, WithZero.log_inv]
  push_cast
  rw [Real.posLog_eq_log, Real.log_zpow]
  · push_cast; ring
  · rw [abs_of_pos (zpow_pos (by linarith) _)]
    exact one_le_zpow₀ hN (by omega)

lemma log_absNorm_pos : 0 < log (Ideal.absNorm v.asIdeal : ℝ) :=
  Real.log_pos (by exact_mod_cast NumberField.HeightOneSpectrum.one_lt_absNorm v)

lemma log_absNorm_le_posLog_inv {z : K} (hz : z ≠ 0) (hc : v.valuation K z < 1) :
    log (Ideal.absNorm v.asIdeal : ℝ) ≤ log⁺ (FinitePlace.mk v z⁻¹) := by
  obtain ⟨he, hk⟩ := posLog_mk_inv_eq v hz hc
  rw [he]
  have hp := log_absNorm_pos v
  have hk' : (1 : ℝ) ≤ ((-WithZero.log (v.valuation K z) : ℤ) : ℝ) := by exact_mod_cast hk
  nlinarith

/-- The odd-valuation argument of Lemma 5.1: at a prime where `v(z) < 1` with
`k = -log v(z)`, `log N v ≤ ½ log⁺|z⁻¹|_v + ½ [k odd] log N v`. -/
lemma log_absNorm_le_half {z : K} (hz : z ≠ 0) (hc : v.valuation K z < 1) :
    log (Ideal.absNorm v.asIdeal : ℝ) ≤
      (1 / 2) * log⁺ (FinitePlace.mk v z⁻¹) +
        (1 / 2) * (if Odd (-WithZero.log (v.valuation K z)) then
          log (Ideal.absNorm v.asIdeal : ℝ) else 0) := by
  obtain ⟨he, hk⟩ := posLog_mk_inv_eq v hz hc
  rw [he]
  have hp := log_absNorm_pos v
  set k := -WithZero.log (v.valuation K z)
  split_ifs with hodd
  · have hk' : (1 : ℝ) ≤ (k : ℝ) := by exact_mod_cast hk
    nlinarith
  · have hk2 : 2 ≤ k := by
      rcases Int.not_odd_iff_even.mp hodd with ⟨m, hm⟩
      omega
    have hk' : (2 : ℝ) ≤ (k : ℝ) := by exact_mod_cast hk2
    nlinarith

/-- Only finitely many primes have `v(z) < 1`, for `z ≠ 0`. -/
lemma finite_val_lt_one {z : K} (hz : z ≠ 0) :
    {v : HeightOneSpectrum (𝓞 K) | v.valuation K z < 1}.Finite := by
  have hf : (Function.mulSupport fun w : FinitePlace K => w z).Finite :=
    FinitePlace.hasFiniteMulSupport hz
  refine (Set.Finite.preimage
    (FinitePlace.equivHeightOneSpectrum.symm.injective.injOn) hf).subset ?_
  intro w hw
  simp only [Set.mem_setOf_eq] at hw
  simp only [Set.mem_preimage, Function.mem_mulSupport]
  rw [FinitePlace.equivHeightOneSpectrum_symm_apply, FinitePlace.norm_embedding']
  intro h
  have h' : WithZeroMulInt.toNNReal (NumberField.HeightOneSpectrum.absNorm_ne_zero w)
      (w.valuation K z) = 1 := by exact_mod_cast h
  rw [WithZeroMulInt.toNNReal_eq_one_iff _ _
    (ne_of_gt (NumberField.HeightOneSpectrum.one_lt_absNorm_nnreal w))] at h'
  exact (ne_of_lt hw) h'

/-- The finite part of the height dominates any finite sum of local contributions. -/
lemma sum_posLog_le_logHeight₁ (z : K) (G : Finset (HeightOneSpectrum (𝓞 K))) :
    ∑ v ∈ G, log⁺ (FinitePlace.mk v z) ≤ logHeight₁ z := by
  classical
  rw [NumberField.logHeight₁_eq]
  have h1 : 0 ≤ ∑ w : InfinitePlace K, (w.mult : ℝ) * log⁺ (w z) :=
    Finset.sum_nonneg fun _ _ => mul_nonneg (Nat.cast_nonneg _) posLog_nonneg
  suffices h2 : ∑ v ∈ G, log⁺ (FinitePlace.mk v z) ≤ ∑ᶠ w : FinitePlace K, log⁺ (w z) by
    linarith
  rcases eq_or_ne z 0 with rfl | hz
  · simp only [map_zero, Real.posLog_zero, Finset.sum_const_zero]
    exact finsum_nonneg fun _ => le_refl _
  rw [← finsum_comp_equiv FinitePlace.equivHeightOneSpectrum.symm]
  set f : HeightOneSpectrum (𝓞 K) → ℝ :=
    fun v => log⁺ ((FinitePlace.equivHeightOneSpectrum.symm v) z) with hfdef
  have hfin : (Function.support f).Finite := by
    have hf : (Function.mulSupport fun w : FinitePlace K => w z).Finite :=
      FinitePlace.hasFiniteMulSupport hz
    refine (Set.Finite.preimage
      (FinitePlace.equivHeightOneSpectrum.symm.injective.injOn) hf).subset ?_
    intro v hv
    simp only [Function.mem_support, hfdef] at hv
    simp only [Set.mem_preimage, Function.mem_mulSupport]
    intro h
    exact hv (by rw [h]; simp)
  rw [finsum_eq_sum_of_support_subset f (s := G ∪ hfin.toFinset) (by
    intro x hx; simp [hx])]
  exact Finset.sum_le_sum_of_subset_of_nonneg Finset.subset_union_left
    (fun _ _ _ => posLog_nonneg)

end Valuation

/-! ### Assembly: the radical of `f(T)` and the height bound -/

section Assembly

open Classical

variable {K : Type*} [Field K] [NumberField K]

/-- Alpöge's radical numerator (`AbcInequalityFields.AbcStatement.logarithmicRadical` times the
degree): the sum of `log N v` over the primes dividing `x`, `1/x` or `x - 1`. -/
def radSum (x : K) : ℝ :=
  ∑ᶠ (v : HeightOneSpectrum (𝓞 K)) (_ : v.valuation K x ≠ 1 ∨ v.valuation K (x - 1) ≠ 1),
    log (Ideal.absNorm v.asIdeal : ℝ)

/-- `T` meets one of the marks `0,…,4` at `v` with odd positive valuation. -/
def OddContact (v : HeightOneSpectrum (𝓞 K)) (T : K) : Prop :=
  ∃ n : ℕ, n ≤ 4 ∧ v.valuation K (T - n) < 1 ∧ Odd (-WithZero.log (v.valuation K (T - n)))

/-- `Σ log N v` over the odd-contact primes outside `S0`, i.e. `log` of the part of `D_Θ(T)`
coming from the marks `0,…,4`. -/
def oddContactSum (S0 : Finset (HeightOneSpectrum (𝓞 K))) (T : K) : ℝ :=
  ∑ᶠ v ∈ {v : HeightOneSpectrum (𝓞 K) | v ∉ S0 ∧ OddContact v T},
    log (Ideal.absNorm v.asIdeal : ℝ)

lemma finite_contact {T : K} (hT : ∀ n : ℕ, n ≤ 4 → T ≠ n) :
    {v : HeightOneSpectrum (𝓞 K) | ∃ n : ℕ, n ≤ 4 ∧ v.valuation K (T - n) < 1}.Finite := by
  refine (Set.Finite.biUnion (Finset.range 5).finite_toSet fun n hn =>
    finite_val_lt_one (sub_ne_zero.mpr (hT n ?_))).subset ?_
  · have := Finset.mem_range.mp hn; omega
  · rintro v ⟨n, hn, hc⟩
    simp only [Set.mem_iUnion, Finset.coe_range, Set.mem_Iio, Set.mem_setOf_eq, exists_prop]
    exact ⟨n, by omega, hc⟩

lemma sum_ite_le_oddContactSum (S0 : Finset (HeightOneSpectrum (𝓞 K))) {T : K}
    (hT : ∀ n : ℕ, n ≤ 4 → T ≠ n) (G : Finset (HeightOneSpectrum (𝓞 K))) :
    ∑ v ∈ G, (if v ∉ S0 ∧ OddContact v T then log (Ideal.absNorm v.asIdeal : ℝ) else 0) ≤
      oddContactSum S0 T := by
  have hQ : {v : HeightOneSpectrum (𝓞 K) | v ∉ S0 ∧ OddContact v T}.Finite := by
    refine (finite_contact hT).subset ?_
    rintro v ⟨_, n, hn, hc, _⟩
    exact ⟨n, hn, hc⟩
  unfold oddContactSum
  rw [finsum_mem_eq_finite_toFinset_sum _ hQ, ← Finset.sum_filter]
  refine Finset.sum_le_sum_of_subset_of_nonneg ?_ (fun v _ _ => (log_absNorm_pos v).le)
  intro v hv
  simp only [Finset.mem_filter] at hv
  simpa using hv.2

lemma rad_local (S0 : Finset (HeightOneSpectrum (𝓞 K))) {T : K}
    (hT : ∀ n : ℕ, n ≤ 4 → T ≠ n) (v : HeightOneSpectrum (𝓞 K))
    (hv : v.valuation K (belyiVal T) ≠ 1 ∨ v.valuation K (belyiVal T - 1) ≠ 1) :
    log (Ideal.absNorm v.asIdeal : ℝ) ≤
      log⁺ (FinitePlace.mk v (2 : K)⁻¹) +
        (if v ∈ S0 then log (Ideal.absNorm v.asIdeal : ℝ) else 0) +
        (1 / 2) * ∑ n ∈ Finset.range 5, log⁺ (FinitePlace.mk v (T - n)⁻¹) +
        (1 / 2) * (if v ∉ S0 ∧ OddContact v T then log (Ideal.absNorm v.asIdeal : ℝ) else 0) := by
  have hp := log_absNorm_pos v
  have hA : 0 ≤ log⁺ (FinitePlace.mk v (2 : K)⁻¹) := posLog_nonneg
  have hS : 0 ≤ ∑ n ∈ Finset.range 5, log⁺ (FinitePlace.mk v (T - n)⁻¹) :=
    Finset.sum_nonneg fun _ _ => posLog_nonneg
  have hI1 : 0 ≤ (if v ∈ S0 then log (Ideal.absNorm v.asIdeal : ℝ) else 0) := by
    split_ifs <;> linarith
  have hI2 : 0 ≤ (if v ∉ S0 ∧ OddContact v T then log (Ideal.absNorm v.asIdeal : ℝ) else 0) := by
    split_ifs <;> linarith
  by_cases h2 : v.valuation K 2 < 1
  · have := log_absNorm_le_posLog_inv v (two_ne_zero) h2
    linarith
  by_cases hS0 : v ∈ S0
  · rw [if_pos hS0] at hI1 ⊢
    linarith
  have h2le : v.valuation K 2 ≤ 1 := by simpa using val_natCast_le_one v 2
  have h2' : v.valuation K 2 = 1 := le_antisymm h2le (not_lt.mp h2)
  have hT2 : T ≠ 2 := by simpa using hT 2 (by norm_num)
  obtain ⟨n, hn, hc⟩ := contact_of_rad v h2' hT2 hv
  have hz : T - n ≠ 0 := sub_ne_zero.mpr (hT n hn)
  have hhalf := log_absNorm_le_half v hz hc
  have hsingle : log⁺ (FinitePlace.mk v (T - n)⁻¹) ≤
      ∑ m ∈ Finset.range 5, log⁺ (FinitePlace.mk v (T - m)⁻¹) :=
    Finset.single_le_sum (f := fun m : ℕ => log⁺ (FinitePlace.mk v (T - m)⁻¹))
      (fun _ _ => posLog_nonneg) (Finset.mem_range.mpr (by omega))
  have hodd : (if Odd (-WithZero.log (v.valuation K (T - n))) then
        log (Ideal.absNorm v.asIdeal : ℝ) else 0) ≤
      (if v ∉ S0 ∧ OddContact v T then log (Ideal.absNorm v.asIdeal : ℝ) else 0) := by
    by_cases ho : Odd (-WithZero.log (v.valuation K (T - n)))
    · rw [if_pos ho, if_pos ⟨hS0, n, hn, hc, ho⟩]
    · rw [if_neg ho]; exact hI2
  linarith

theorem radSum_belyi_le (S0 : Finset (HeightOneSpectrum (𝓞 K))) {T : K}
    (hT : ∀ n : ℕ, n ≤ 4 → T ≠ n) :
    radSum (belyiVal T) ≤ logHeight₁ (2 : K) + ∑ v ∈ S0, log (Ideal.absNorm v.asIdeal : ℝ) +
      (1 / 2) * ∑ n ∈ Finset.range 5, logHeight₁ (T - n) + (1 / 2) * oddContactSum S0 T := by
  have hT2 : T ≠ 2 := by simpa using hT 2 (by norm_num)
  have hPfin : {v : HeightOneSpectrum (𝓞 K) |
      v.valuation K (belyiVal T) ≠ 1 ∨ v.valuation K (belyiVal T - 1) ≠ 1}.Finite := by
    refine ((finite_val_lt_one (two_ne_zero (α := K))).union (finite_contact hT)).subset ?_
    intro v hv
    by_cases h2 : v.valuation K 2 < 1
    · exact Or.inl h2
    · right
      have h2le : v.valuation K 2 ≤ 1 := by simpa using val_natCast_le_one v 2
      exact contact_of_rad v (le_antisymm h2le (not_lt.mp h2)) hT2 hv
  have hR : radSum (belyiVal T) = ∑ v ∈ hPfin.toFinset, log (Ideal.absNorm v.asIdeal : ℝ) := by
    unfold radSum
    exact finsum_mem_eq_finite_toFinset_sum _ hPfin
  rw [hR]
  set G := hPfin.toFinset with hG
  have hloc : ∑ v ∈ G, log (Ideal.absNorm v.asIdeal : ℝ) ≤
      ∑ v ∈ G, log⁺ (FinitePlace.mk v (2 : K)⁻¹) +
        ∑ v ∈ G, (if v ∈ S0 then log (Ideal.absNorm v.asIdeal : ℝ) else 0) +
        (1 / 2) * ∑ v ∈ G, ∑ n ∈ Finset.range 5, log⁺ (FinitePlace.mk v (T - n)⁻¹) +
        (1 / 2) * ∑ v ∈ G,
          (if v ∉ S0 ∧ OddContact v T then log (Ideal.absNorm v.asIdeal : ℝ) else 0) := by
    calc ∑ v ∈ G, log (Ideal.absNorm v.asIdeal : ℝ)
        ≤ ∑ v ∈ G, (log⁺ (FinitePlace.mk v (2 : K)⁻¹) +
            (if v ∈ S0 then log (Ideal.absNorm v.asIdeal : ℝ) else 0) +
            (1 / 2) * ∑ n ∈ Finset.range 5, log⁺ (FinitePlace.mk v (T - n)⁻¹) +
            (1 / 2) * (if v ∉ S0 ∧ OddContact v T then
              log (Ideal.absNorm v.asIdeal : ℝ) else 0)) :=
          Finset.sum_le_sum fun v hv => rad_local S0 hT v (by simpa [hG] using hv)
      _ = _ := by
          rw [Finset.sum_add_distrib, Finset.sum_add_distrib, Finset.sum_add_distrib,
            ← Finset.mul_sum, ← Finset.mul_sum]
  have hA : ∑ v ∈ G, log⁺ (FinitePlace.mk v (2 : K)⁻¹) ≤ logHeight₁ (2 : K) := by
    simpa [logHeight₁_inv] using sum_posLog_le_logHeight₁ (2 : K)⁻¹ G
  have hB : ∑ v ∈ G, (if v ∈ S0 then log (Ideal.absNorm v.asIdeal : ℝ) else 0) ≤
      ∑ v ∈ S0, log (Ideal.absNorm v.asIdeal : ℝ) := by
    rw [← Finset.sum_filter]
    refine Finset.sum_le_sum_of_subset_of_nonneg ?_ (fun v _ _ => (log_absNorm_pos v).le)
    intro v hv
    exact (Finset.mem_filter.mp hv).2
  have hC : ∑ v ∈ G, ∑ n ∈ Finset.range 5, log⁺ (FinitePlace.mk v (T - n)⁻¹) ≤
      ∑ n ∈ Finset.range 5, logHeight₁ (T - n) := by
    rw [Finset.sum_comm]
    refine Finset.sum_le_sum fun n _ => ?_
    simpa [logHeight₁_inv] using sum_posLog_le_logHeight₁ (T - n)⁻¹ G
  have hD := sum_ite_le_oddContactSum S0 hT G
  linarith

/-- The height bound obtained from `abc_K` (in the normalised-away form
`h(x) ≤ (11/10) rad(x) + C`, non-normalised heights) through the Belyi map. -/
theorem logHeight_le_of_abc (S0 : Finset (HeightOneSpectrum (𝓞 K)))
    (hAbc : ∃ C : ℝ, ∀ x : K, x ≠ 0 → x ≠ 1 → logHeight₁ x ≤ (11 / 10) * radSum x + C) :
    ∃ B : ℝ, ∀ T : K, (∀ n : ℕ, n ≤ 4 → T ≠ n) →
      logHeight₁ T ≤ (11 / 5) * oddContactSum S0 T + B := by
  obtain ⟨C, hC⟩ := hAbc
  obtain ⟨C1, hC1⟩ := exists_logHeight_belyiVal_ge (K := K)
  set c2 : ℝ := totalWeight K * log 2 + logHeight₁ (2 : K)
  set c3 : ℝ := logHeight₁ (2 : K) + ∑ v ∈ S0, log (Ideal.absNorm v.asIdeal : ℝ)
  set c4 : ℝ := ∑ n ∈ Finset.range 5, (totalWeight K * log 2 + logHeight₁ (n : K))
  refine ⟨4 * (11 / 10 * c3 + 11 / 20 * c4 + C + 3 * c2 - C1), fun T hT => ?_⟩
  have hT0 : T ≠ 0 := by simpa using hT 0 (by norm_num)
  have hT1 : T ≠ 1 := by simpa using hT 1 (by norm_num)
  have hT2 : T ≠ 2 := by simpa using hT 2 (by norm_num)
  have hT3 : T ≠ 3 := by simpa using hT 3 (by norm_num)
  have hT4 : T ≠ 4 := by simpa using hT 4 (by norm_num)
  have ha := hC1 T
  have hb : logHeight₁ T ≤ c2 + logHeight₁ (T - 2) := by
    have := logHeight₁_add_le (T - 2) (2 : K)
    rw [sub_add_cancel] at this
    simp only [c2]; linarith
  have hc := hC (belyiVal T) (belyiVal_ne_zero hT1 hT2 hT4) (belyiVal_ne_one hT0 hT2 hT3)
  have hd := radSum_belyi_le S0 hT
  have he : ∑ n ∈ Finset.range 5, logHeight₁ (T - n) ≤ c4 + 5 * logHeight₁ T := by
    calc ∑ n ∈ Finset.range 5, logHeight₁ (T - n)
        ≤ ∑ n ∈ Finset.range 5, ((totalWeight K * log 2 + logHeight₁ (n : K)) + logHeight₁ T) :=
          Finset.sum_le_sum fun n _ => by linarith [logHeight₁_sub_le T (n : K)]
      _ = c4 + 5 * logHeight₁ T := by
          rw [Finset.sum_add_distrib]; simp [c4]
  linarith

end Assembly

end H10NumberFields.L2
