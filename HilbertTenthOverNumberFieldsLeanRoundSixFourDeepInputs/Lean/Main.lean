import Mathproof.H10NumberFields.Interfaces

/-!
# Endgame: abc over number fields ⇒ H10 undecidable over every number field

Assembly of arXiv 2612.08971, proof of Corollary 1.4 (l.1678): marks `Θ = {0,…,5}`, `H = K`,
no prescribed poles; Lemma 5.1 gives (1.1) with `κ = 1/(4[K:ℚ])`; Theorem B gives `ℤ`
Diophantine in `K`; DPRM transfers undecidability.

`undecidable_of_interfaces` takes the three interface propositions of `Interfaces.lean`
(`TheoremB`, `Lemma51`, `DPRMTransfer`) as explicit hypotheses; they are proved in lanes
L2–L4. The anti-vacuity section checks that the data used are genuine (the admissible set is
non-empty, the height hypothesis is a real constraint, the mark data are valid).
-/

set_option autoImplicit false

namespace H10NumberFields

open NumberField IsDedekindDomain Module

section Data

variable (K : Type) [Field K] [NumberField K]

theorem sixty_ne_zero : (60 : 𝓞 K) ≠ 0 := by
  intro h
  have := congrArg (algebraMap (𝓞 K) K) h
  simp at this

theorem span60_ne_zero : Ideal.span {(60 : 𝓞 K)} ≠ 0 := by
  rw [Ne, Ideal.zero_eq_bot, Ideal.span_singleton_eq_bot]
  exact sixty_ne_zero K

/-- `S₀` = the finite places dividing `60` (the primes above `2, 3, 5`). -/
noncomputable def S60 : Finset (HeightOneSpectrum (𝓞 K)) :=
  (Ideal.finite_factors (span60_ne_zero K)).toFinset

theorem mem_S60 {v : HeightOneSpectrum (𝓞 K)} :
    v ∈ S60 K ↔ v.asIdeal ∣ Ideal.span {(60 : 𝓞 K)} := by
  simp [S60]

theorem ord_algebraMap_nonneg (v : HeightOneSpectrum (𝓞 K)) (r : 𝓞 K) :
    0 ≤ ord K v (algebraMap (𝓞 K) K r) := by
  unfold ord
  by_cases hr : r = 0
  · simp [hr]
  · have hne : v.valuation K (algebraMap (𝓞 K) K r) ≠ 0 := by
      rw [Ne, map_eq_zero]
      exact (map_ne_zero_iff _ (FaithfulSMul.algebraMap_injective (𝓞 K) K)).mpr hr
    have hle : v.valuation K (algebraMap (𝓞 K) K r) ≤ 1 :=
      HeightOneSpectrum.valuation_le_one (K := K) v r
    have := (WithZero.log_le_log hne one_ne_zero).mpr hle
    simp only [WithZero.log_one] at this
    omega

theorem ord_intCast_nonneg (v : HeightOneSpectrum (𝓞 K)) (k : ℤ) : 0 ≤ ord K v (k : K) := by
  simpa using ord_algebraMap_nonneg K v (k : 𝓞 K)

theorem ord_intCast_eq_zero (v : HeightOneSpectrum (𝓞 K)) (hv : v ∉ S60 K) (k : ℤ)
    (hk : k ∣ 60) : ord K v (k : K) = 0 := by
  have hnot : ((k : 𝓞 K)) ∉ v.asIdeal := by
    intro hmem
    apply hv
    rw [mem_S60, Ideal.dvd_iff_le, Ideal.span_singleton_le_iff_mem]
    obtain ⟨c, hc⟩ := hk
    have h60 : (60 : 𝓞 K) = (k : 𝓞 K) * (c : 𝓞 K) := by
      have := congrArg (fun z : ℤ => (z : 𝓞 K)) hc
      push_cast at this
      exact this
    rw [h60]
    exact v.asIdeal.mul_mem_right _ hmem
  have h1 : v.valuation K (algebraMap (𝓞 K) K (k : 𝓞 K)) = 1 :=
    (HeightOneSpectrum.valuation_eq_one_iff_notMem (K := K) v).mpr hnot
  unfold ord
  rw [← map_intCast (algebraMap (𝓞 K) K), h1]
  simp

/-- The marks `Θ = {0,1,2,3,4,5}` with `S₀` = places above `2, 3, 5`. -/
def theta06 : Finset K := (Finset.range 6).map ⟨fun n : ℕ => (n : K), Nat.cast_injective⟩

theorem mem_theta06 {θ : K} : θ ∈ theta06 K ↔ ∃ n : ℕ, n < 6 ∧ (n : K) = θ := by
  simp [theta06]

theorem card_theta06 : (theta06 K).card = 6 := by simp [theta06]

noncomputable def marks06 : Marks K where
  Θ := theta06 K
  S₀ := S60 K
  zero_mem := (mem_theta06 K).mpr ⟨0, by norm_num, by simp⟩
  integral := by
    intro v _ θ hθ
    obtain ⟨n, -, rfl⟩ := (mem_theta06 K).mp hθ
    simpa using ord_intCast_nonneg K v n
  distinct := by
    intro v hv θ hθ θ' hθ' hne
    obtain ⟨a, ha, rfl⟩ := (mem_theta06 K).mp hθ
    obtain ⟨b, hb, rfl⟩ := (mem_theta06 K).mp hθ'
    have hab : a ≠ b := fun h => hne (by rw [h])
    have hcast : (a : K) - b = (((a : ℤ) - b : ℤ) : K) := by push_cast; ring
    rw [hcast]
    apply ord_intCast_eq_zero K v hv
    exact (by decide : ∀ a : ℕ, a < 6 → ∀ b : ℕ, b < 6 → a ≠ b → ((a : ℤ) - b) ∣ 60) a ha b hb hab

theorem marks06_card : (marks06 K).Θ.card = 6 := by
  exact card_theta06 K

theorem marks06_rational : ∀ θ ∈ (marks06 K).Θ, ∃ q : ℚ, θ = algebraMap ℚ K q := by
  intro θ hθ
  obtain ⟨n, -, rfl⟩ := (mem_theta06 K).mp hθ
  exact ⟨n, by simp⟩

/-- No prescribed poles: `S_p = ∅`. -/
def noPoles (M : Marks K) : PoleBounds K M :=
  ⟨∅, Finset.empty_subset _, fun _ => 1, by simp⟩

theorem one_le_contactNorm (M : Marks K) (T : K) : 1 ≤ contactNorm M T := by
  unfold contactNorm
  apply one_le_finprod'
  intro v
  apply one_le_finprod'
  intro _
  rw [Nat.one_le_iff_ne_zero, Ne, Ideal.absNorm_eq_zero_iff]
  exact v.ne_bot

end Data

/-! ## The assembly -/

/-- **Corollary 1.4 of arXiv 2612.08971 + DPRM**, from the three interfaces. -/
theorem undecidable_of_interfaces (hB : TheoremB) (h51 : Lemma51) (hD : DPRMTransfer)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K := by
  apply hD K
  obtain ⟨C, hC⟩ := h51 hA K (marks06 K) (marks06_rational K) (by rw [marks06_card]; norm_num)
  have hd : (0 : ℝ) < (finrank ℚ K : ℝ) := by exact_mod_cast Module.finrank_pos
  set κ : ℝ := 1 / (4 * (finrank ℚ K : ℝ)) with hκdef
  have hκ : 0 < κ := by positivity
  have hm : 0 < max C 1 := lt_of_lt_of_le one_pos (le_max_right _ _)
  refine hB K K (marks06 K) (noPoles K _) (max C 1 * (1 + 1 / κ)) κ (by positivity) hκ ?_
  intro T hT
  have h1 := hC T hT.1
  have hD1 : (1 : ℝ) ≤ (contactNorm (marks06 K) T : ℝ) := by
    exact_mod_cast one_le_contactNorm K _ T
  set D : ℝ := (contactNorm (marks06 K) T : ℝ)
  have hlog0 : 0 ≤ Real.log D := Real.log_nonneg hD1
  have hlog : Real.log D ≤ D ^ κ / κ := Real.log_le_rpow_div (by linarith) hκ
  have hDk : 1 ≤ D ^ κ := Real.one_le_rpow hD1 hκ.le
  have e : D ^ κ / κ = (1 / κ) * D ^ κ := by ring
  have step1 : 1 + Real.log D ≤ (1 + 1 / κ) * D ^ κ := by nlinarith
  calc h T ≤ C * (1 + Real.log D) := h1
    _ ≤ max C 1 * (1 + Real.log D) :=
        mul_le_mul_of_nonneg_right (le_max_left _ _) (by linarith)
    _ ≤ max C 1 * ((1 + 1 / κ) * D ^ κ) := mul_le_mul_of_nonneg_left step1 hm.le
    _ = max C 1 * (1 + 1 / κ) * D ^ κ := by ring

/-- Lemma 5.1 for mark sets `Θ ⊇ {0,…,4}` (the form proved here, via the explicit degree-3
Belyi map; textually identical to `H10NumberFields.L2.Lemma51Belyi`). This is all that
Corollary 1.4 needs, since `Θ = {0,…,5}`. -/
def Lemma51Std : Prop :=
  AbcInequalityFields.Statement →
    ∀ (K : Type) [Field K] [NumberField K] (M : Marks K),
      (∀ n : ℕ, n ≤ 4 → (n : K) ∈ M.Θ) →
        ∃ C : ℝ, ∀ T : K, T ∉ M.Θ → h T ≤ C * (1 + Real.log (contactNorm M T : ℝ))

theorem lemma51Std_of_lemma51 (h51 : Lemma51) : ∀ hA : AbcInequalityFields.Statement,
    ∀ (K : Type) [Field K] [NumberField K],
      ∃ C : ℝ, ∀ T : K, T ∉ (marks06 K).Θ →
        h T ≤ C * (1 + Real.log (contactNorm (marks06 K) T : ℝ)) :=
  fun hA K _ _ => h51 hA K (marks06 K) (marks06_rational K) (by rw [marks06_card]; norm_num)

theorem marks06_contains : ∀ (K : Type) [Field K] [NumberField K],
    ∀ n : ℕ, n ≤ 4 → (n : K) ∈ (marks06 K).Θ :=
  fun K _ _ n hn => (mem_theta06 K).mpr ⟨n, by omega, rfl⟩

/-- The assembly with L2's form of Lemma 5.1. -/
theorem undecidable_of_interfaces' (hB : TheoremB) (h51 : Lemma51Std) (hD : DPRMTransfer)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K := by
  apply hD K
  obtain ⟨C, hC⟩ := h51 hA K (marks06 K) (marks06_contains K)
  have hd : (0 : ℝ) < (finrank ℚ K : ℝ) := by exact_mod_cast Module.finrank_pos
  set κ : ℝ := 1 / (4 * (finrank ℚ K : ℝ)) with hκdef
  have hκ : 0 < κ := by positivity
  have hm : 0 < max C 1 := lt_of_lt_of_le one_pos (le_max_right _ _)
  refine hB K K (marks06 K) (noPoles K _) (max C 1 * (1 + 1 / κ)) κ (by positivity) hκ ?_
  intro T hT
  have h1 := hC T hT.1
  have hD1 : (1 : ℝ) ≤ (contactNorm (marks06 K) T : ℝ) := by
    exact_mod_cast one_le_contactNorm K _ T
  set D : ℝ := (contactNorm (marks06 K) T : ℝ)
  have hlog0 : 0 ≤ Real.log D := Real.log_nonneg hD1
  have hlog : Real.log D ≤ D ^ κ / κ := Real.log_le_rpow_div (by linarith) hκ
  have hDk : 1 ≤ D ^ κ := Real.one_le_rpow hD1 hκ.le
  have e : D ^ κ / κ = (1 / κ) * D ^ κ := by ring
  have step1 : 1 + Real.log D ≤ (1 + 1 / κ) * D ^ κ := by nlinarith
  calc h T ≤ C * (1 + Real.log D) := h1
    _ ≤ max C 1 * (1 + Real.log D) :=
        mul_le_mul_of_nonneg_right (le_max_left _ _) (by linarith)
    _ ≤ max C 1 * ((1 + 1 / κ) * D ^ κ) := mul_le_mul_of_nonneg_left step1 hm.le
    _ = max C 1 * (1 + 1 / κ) * D ^ κ := by ring

/-! ## Anti-vacuity -/

section AntiVacuity

variable (K : Type) [Field K] [NumberField K]

theorem not_contact_six (v : HeightOneSpectrum (𝓞 K)) : ¬ IsContactPrime (marks06 K) 6 v := by
  rintro ⟨hv, θ, hθ, hpos, -⟩
  obtain ⟨n, hn, rfl⟩ := (mem_theta06 K).mp hθ
  have hcast : (6 : K) - n = (((6 : ℤ) - n : ℤ) : K) := by push_cast; ring
  rw [hcast, ord_intCast_eq_zero K v hv _
    ((by decide : ∀ n : ℕ, n < 6 → ((6 : ℤ) - n) ∣ 60) n hn)] at hpos
  exact lt_irrefl _ hpos

/-- `T = 6` is admissible for the data used in the assembly (`Θ = {0,…,5}`, `H = K`, no poles):
the admissible set is non-empty, so (1.1) is not vacuous. -/
theorem admissible_six : Admissible K (marks06 K) (noPoles K _) (6 : K) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro h6
    obtain ⟨n, hn, h⟩ := (mem_theta06 K).mp h6
    have : (n : K) = ((6 : ℕ) : K) := by rw [h]; norm_num
    have := Nat.cast_injective this
    omega
  · intro τ
    rw [map_ofNat]
    norm_num
  · intro v hv
    simp [noPoles] at hv
  · intro v hv
    exact absurd hv (not_contact_six K v)

theorem h_nonneg (x : K) : 0 ≤ h x := by
  unfold h AbcInequalityFields.AbcStatement.absoluteLogHeight Height.logHeight₁
  exact div_nonneg (Real.log_nonneg (Height.one_le_mulHeight₁ x)) (Nat.cast_nonneg _)

/-- (1.1) is a genuine constraint: it fails for `C = -1`. -/
theorem not_heightHypothesis_neg :
    ¬ HeightHypothesis K (marks06 K) (noPoles K _) (-1) 1 := by
  intro hH
  have h6 := hH 6 (admissible_six K)
  have h0 := h_nonneg K (6 : K)
  have hD1 : (1 : ℝ) ≤ (contactNorm (marks06 K) (6 : K) : ℝ) := by
    exact_mod_cast one_le_contactNorm K _ _
  rw [Real.rpow_one] at h6
  linarith

end AntiVacuity

end H10NumberFields

#print axioms H10NumberFields.undecidable_of_interfaces
#print axioms H10NumberFields.admissible_six
#print axioms H10NumberFields.not_heightHypothesis_neg
#print axioms H10NumberFields.exists_primitive_integral
#print axioms H10NumberFields.not_solvable_one
#print axioms H10NumberFields.undecidable_of_interfaces'
