import Mathproof.H10NumberFields.Interfaces
import Mathproof.H10NumberFields.L2BelyiLocal

/-!
# Lemma 5.1 of Bhargava–Burungale (arXiv 2612.08971, l.1652) from Alpöge's abc

Against L1's `Interfaces.lean`.

* `abc_radSum` : Alpöge's `AbcInequalityFields.Statement` (first conjunct, `d = [K:ℚ]`,
  `ε = 1/10`) in un-normalised form `logHeight₁ x ≤ (11/10) · radSum x + C`.
* `oddContactSum_le_log_contactNorm` : the odd-contact primes of `T` with the marks `0,…,4`
  are contact primes in the sense of Definition 1.2, so their `Σ log N v ≤ log D_Θ(T)`.
* `lemma51Belyi` : **Lemma 5.1** for every mark set `Θ ⊇ {0,1,2,3,4}` (any `S₀`):
  `h(T) ≤ C (1 + log D_Θ(T))` for all `T ∈ K \ Θ`.
* `heightHypothesis_of_abc` : the height hypothesis (1.1) with `κ = 1/(4[K:ℚ])`, `C > 0`,
  for any `H`, pole data, under abc. This is what Corollary 1.4 (l.1678) feeds to Theorem B.

The Belyi map, the height lower bound and the odd-valuation count are in `L2BelyiLocal`.
L1's general `Lemma51` (arbitrary `m ≥ 5` rational marks) needs the general Belyi algorithm and
is not proved here; Corollary 1.4 uses `Θ = {0,…,5}` only.
-/

set_option autoImplicit false

noncomputable section

namespace H10NumberFields.L2

open NumberField IsDedekindDomain Height Real Module

/-- **Lemma 5.1, Belyi form** (L2's interface): under Alpöge's abc, for every number field `K`
and every mark set `Θ ⊇ {0,1,2,3,4}`, `h(T) ≤ C (1 + log D_Θ(T))` on `K \ Θ`. -/
def Lemma51Belyi : Prop :=
  AbcInequalityFields.Statement →
    ∀ (K : Type) [Field K] [NumberField K] (M : Marks K),
      (∀ n : ℕ, n ≤ 4 → (n : K) ∈ M.Θ) →
        ∃ C : ℝ, ∀ T : K, T ∉ M.Θ → h T ≤ C * (1 + Real.log (contactNorm M T : ℝ))

section

variable {K : Type} [Field K] [NumberField K]

lemma finrank_pos_real : (0 : ℝ) < finrank ℚ K := by
  exact_mod_cast Module.finrank_pos

/-- Alpöge's abc (first conjunct, degree `[K:ℚ]`, `n = 9`, i.e. `ε = 1/10`), un-normalised. -/
theorem abc_radSum (hA : AbcInequalityFields.Statement) :
    ∃ C : ℝ, ∀ x : K, x ≠ 0 → x ≠ 1 → logHeight₁ x ≤ (11 / 10) * radSum x + C := by
  obtain ⟨hAll, -, -⟩ := hA
  obtain ⟨C, hC⟩ : ∃ C : ℝ, AbcInequalityFields.AbcStatement.SharpInequalityAt (finrank ℚ K)
      (1 / ((9 : ℕ) + 1)) C := ⟨_, hAll _ 9⟩
  have hD := finrank_pos_real (K := K)
  refine ⟨(11 / 10) * Real.log |(discr K : ℝ)| + (finrank ℚ K : ℝ) * C,
    fun x hx0 hx1 => ?_⟩
  have h := hC K rfl x hx0 hx1
  have e1 : (1 + 1 / (((9 : ℕ) : ℝ) + 1)) = 11 / 10 := by norm_num
  have eH : AbcInequalityFields.AbcStatement.absoluteLogHeight x =
      logHeight₁ x / finrank ℚ K := rfl
  have eR : AbcInequalityFields.AbcStatement.logarithmicRadical x =
      radSum x / finrank ℚ K := rfl
  rw [e1, eH, eR] at h
  set D : ℝ := (finrank ℚ K : ℝ)
  have hm := mul_le_mul_of_nonneg_left h hD.le
  have e2 : D * (logHeight₁ x / D) = logHeight₁ x := mul_div_cancel₀ _ hD.ne'
  have e3 : D * (11 / 10 * (radSum x / D + Real.log |(discr K : ℝ)| / D) + C) =
      11 / 10 * radSum x + (11 / 10 * Real.log |(discr K : ℝ)| + D * C) := by
    field_simp
    ring
  linarith

lemma val_lt_one_of_ord_pos {v : HeightOneSpectrum (𝓞 K)} {z : K} (hz : z ≠ 0)
    (h : 0 < ord K v z) : v.valuation K z < 1 := by
  have ha : v.valuation K z ≠ 0 := (Valuation.ne_zero_iff _).mpr hz
  unfold ord at h
  have : WithZero.log (v.valuation K z) < 0 := by omega
  rw [WithZero.log_lt_iff_lt_exp ha] at this
  simpa using this

lemma finite_isContactPrime (M : Marks K) {T : K} (hT : T ∉ M.Θ) :
    {v : HeightOneSpectrum (𝓞 K) | IsContactPrime M T v}.Finite := by
  refine (Set.Finite.biUnion M.Θ.finite_toSet fun θ hθ =>
    finite_val_lt_one (K := K) (z := T - θ) (sub_ne_zero.mpr ?_)).subset ?_
  · rintro rfl; exact hT hθ
  · rintro v ⟨_, θ, hθ, hpos, _⟩
    simp only [Set.mem_iUnion, Set.mem_setOf_eq, exists_prop]
    refine ⟨θ, hθ, val_lt_one_of_ord_pos (sub_ne_zero.mpr ?_) hpos⟩
    rintro rfl; exact hT hθ

lemma log_contactNorm_eq (M : Marks K) {T : K} (hT : T ∉ M.Θ) :
    Real.log (contactNorm M T : ℝ) =
      ∑ v ∈ (finite_isContactPrime M hT).toFinset, Real.log (Ideal.absNorm v.asIdeal : ℝ) := by
  have hfin := finite_isContactPrime M hT
  have e : (contactNorm M T : ℝ) =
      ∏ v ∈ hfin.toFinset, (Ideal.absNorm v.asIdeal : ℝ) := by
    unfold contactNorm
    rw [show (∏ᶠ (v : HeightOneSpectrum (𝓞 K)) (_ : IsContactPrime M T v),
        Ideal.absNorm v.asIdeal) =
        ∏ᶠ v ∈ {v : HeightOneSpectrum (𝓞 K) | IsContactPrime M T v}, Ideal.absNorm v.asIdeal
        from rfl, finprod_mem_eq_finite_toFinset_prod _ hfin]
    push_cast
    rfl
  rw [e, Real.log_prod]
  intro v _
  exact_mod_cast (ne_of_gt (lt_trans zero_lt_one
    (NumberField.HeightOneSpectrum.one_lt_absNorm v)))

/-- The odd-contact primes with the marks `0,…,4` are contact primes (Definition 1.2). -/
theorem oddContactSum_le_log_contactNorm (M : Marks K) (hM : ∀ n : ℕ, n ≤ 4 → (n : K) ∈ M.Θ)
    {T : K} (hT : T ∉ M.Θ) :
    oddContactSum M.S₀ T ≤ Real.log (contactNorm M T : ℝ) := by
  have hT' : ∀ n : ℕ, n ≤ 4 → T ≠ n := fun n hn h => hT (h ▸ hM n hn)
  have hQ : {v : HeightOneSpectrum (𝓞 K) | v ∉ M.S₀ ∧ OddContact v T} ⊆
      {v | IsContactPrime M T v} := by
    rintro v ⟨hS, n, hn, hc, hodd⟩
    have hz : T - n ≠ 0 := sub_ne_zero.mpr (hT' n hn)
    obtain ⟨-, hk⟩ := posLog_mk_inv_eq v hz hc
    refine ⟨hS, n, hM n hn, ?_, hodd⟩
    show 0 < -WithZero.log (v.valuation K (T - n))
    omega
  have hfin := finite_isContactPrime M hT
  have hQfin := hfin.subset hQ
  rw [log_contactNorm_eq M hT]
  unfold oddContactSum
  rw [finsum_mem_eq_finite_toFinset_sum _ hQfin]
  refine Finset.sum_le_sum_of_subset_of_nonneg ?_ (fun v _ _ => (log_absNorm_pos v).le)
  intro v hv
  simp only [Set.Finite.mem_toFinset] at hv ⊢
  exact hQ hv

lemma one_le_contactNorm' (M : Marks K) (T : K) : (1 : ℝ) ≤ (contactNorm M T : ℝ) := by
  have : 1 ≤ contactNorm M T := by
    unfold contactNorm
    apply one_le_finprod'
    intro v
    apply one_le_finprod'
    intro _
    rw [Nat.one_le_iff_ne_zero, Ne, Ideal.absNorm_eq_zero_iff]
    exact v.ne_bot
  exact_mod_cast this

end

/-- **Lemma 5.1** (arXiv 2612.08971, l.1652) for mark sets `Θ ⊇ {0,1,2,3,4}`, from Alpöge's abc. -/
theorem lemma51Belyi : Lemma51Belyi := by
  intro hA K _ _ M hM
  obtain ⟨B, hB⟩ := logHeight_le_of_abc M.S₀ (abc_radSum (K := K) hA)
  have hD := finrank_pos_real (K := K)
  refine ⟨(11 / 5 + max B 0) / finrank ℚ K, fun T hT => ?_⟩
  have hT' : ∀ n : ℕ, n ≤ 4 → T ≠ n := fun n hn h => hT (h ▸ hM n hn)
  have h1 := hB T hT'
  have h2 := oddContactSum_le_log_contactNorm M hM hT
  have hlog : 0 ≤ Real.log (contactNorm M T : ℝ) := Real.log_nonneg (one_le_contactNorm' M T)
  have hBm : B ≤ max B 0 := le_max_left _ _
  have hB0 : 0 ≤ max B 0 := le_max_right _ _
  have hnum : logHeight₁ T ≤ (11 / 5 + max B 0) * (1 + Real.log (contactNorm M T : ℝ)) := by
    nlinarith
  show logHeight₁ T / finrank ℚ K ≤ _
  rw [div_mul_eq_mul_div, div_le_div_iff_of_pos_right hD]
  exact hnum

/-- **(1.1) for Corollary 1.4**: under Alpöge's abc, for `Θ ⊇ {0,…,4}`, any `H` and any pole
data, the height hypothesis holds with `κ = 1/(4[K:ℚ])` and some `C > 0`. -/
theorem heightHypothesis_of_abc (hA : AbcInequalityFields.Statement)
    (K : Type) [Field K] [NumberField K] (M : Marks K) (hM : ∀ n : ℕ, n ≤ 4 → (n : K) ∈ M.Θ)
    (H : Type) [Field H] [Algebra K H] (B : PoleBounds K M) :
    ∃ C : ℝ, 0 < C ∧ HeightHypothesis H M B C (1 / (4 * finrank ℚ K)) := by
  obtain ⟨C0, hC0⟩ := lemma51Belyi hA K M hM
  have hD := finrank_pos_real (K := K)
  set κ : ℝ := 1 / (4 * finrank ℚ K) with hκ
  have hκpos : 0 < κ := by rw [hκ]; positivity
  refine ⟨(max C0 0 + 1) * (1 + 1 / κ), by positivity, fun T hT => ?_⟩
  have hT := hT.1
  set D : ℝ := (contactNorm M T : ℝ)
  have hD1 : 1 ≤ D := one_le_contactNorm' M T
  have hlog0 : 0 ≤ Real.log D := Real.log_nonneg hD1
  have hlog : Real.log D ≤ D ^ κ / κ := Real.log_le_rpow_div (by linarith) hκpos
  have hDk : 1 ≤ D ^ κ := Real.one_le_rpow hD1 hκpos.le
  have h1 := hC0 T hT
  have hC : C0 * (1 + Real.log D) ≤ (max C0 0 + 1) * (1 + Real.log D) := by
    apply mul_le_mul_of_nonneg_right _ (by linarith)
    linarith [le_max_left C0 0]
  have h2 : (1 + Real.log D) ≤ (1 + 1 / κ) * D ^ κ := by
    have : D ^ κ / κ = (1 / κ) * D ^ κ := by ring
    nlinarith
  have hpos : 0 ≤ max C0 0 + 1 := by linarith [le_max_right C0 0]
  calc h T ≤ C0 * (1 + Real.log D) := h1
    _ ≤ (max C0 0 + 1) * (1 + Real.log D) := hC
    _ ≤ (max C0 0 + 1) * ((1 + 1 / κ) * D ^ κ) := mul_le_mul_of_nonneg_left h2 hpos
    _ = (max C0 0 + 1) * (1 + 1 / κ) * D ^ κ := by ring

end H10NumberFields.L2
