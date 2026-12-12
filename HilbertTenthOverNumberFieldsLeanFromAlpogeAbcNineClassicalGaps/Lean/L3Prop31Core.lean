import Mathproof.H10NumberFields.L3EllipticData

/-!
# L3: the arithmetic core of Proposition 3.1 of arXiv 2612.08971

Interface-free lemmas used in the proof of Proposition 3.1 (p. 20, "Proof of Proposition 3.1"):

* `prod_absNorm_le_of_mem` : if every prime `v` in a finite set contains the rational integer `N ≠ 0`
  (residue characteristic divides `N`), then `∏ N v ≤ |N|^[K:ℚ]`.  This is the step
  "the product of the residue-field sizes of the primes of K over p is at most p^d. Hence
  D_Θ(T) ≤ |δ|^{2d}".
* `rpow_le_sqrt_of_le` : `C·D^κ ≤ C·√N` when `1 ≤ D ≤ N^d`, `0 ≤ κ ≤ 1/(2d)`.
* `prop31_two_core` : "Taking differences gives h(b_i) ≤ h(s) + h(s+b_i) + log 2 ≪ |δ|".
-/

set_option autoImplicit false

namespace H10NumberFields

open NumberField IsDedekindDomain

section Contacts

variable {K : Type} [Field K] [NumberField K]

/-- Distinct primes all containing `N` have product of norms at most `|N|^d`. -/
theorem prod_absNorm_le_of_mem (S : Finset (HeightOneSpectrum (𝓞 K))) (N : ℤ) (hN : N ≠ 0)
    (hS : ∀ v ∈ S, ((N : 𝓞 K)) ∈ v.asIdeal) :
    ∏ v ∈ S, Ideal.absNorm v.asIdeal ≤ N.natAbs ^ Module.finrank ℚ K := by
  classical
  have hdvd : (∏ v ∈ S, v.asIdeal) ∣ Ideal.span {((N : 𝓞 K))} := by
    refine Finset.prod_dvd_of_coprime ?_ ?_
    · intro v _ w _ hvw
      exact HeightOneSpectrum.isCoprime_of_ne v w hvw
    · intro v hv
      exact Ideal.dvd_span_singleton.mpr (hS v hv)
  have hle : Ideal.span {((N : 𝓞 K))} ≤ ∏ v ∈ S, v.asIdeal := Ideal.le_of_dvd hdvd
  have hnorm := Ideal.absNorm_dvd_absNorm_of_le hle
  rw [map_prod, Ideal.absNorm_span_singleton] at hnorm
  have hcast : ((N : 𝓞 K)) = algebraMap ℤ (𝓞 K) N := by simp
  rw [hcast, Algebra.norm_algebraMap, RingOfIntegers.rank, Int.natAbs_pow] at hnorm
  refine Nat.le_of_dvd ?_ hnorm
  exact pow_pos (Int.natAbs_pos.mpr hN) _

end Contacts

section Heights

/-- If `1 ≤ D ≤ N^d`, `1 ≤ N` and `0 ≤ κ ≤ 1/(2d)` then `C·D^κ ≤ C·√N` for `C ≥ 0`. -/
theorem rpow_le_sqrt_of_le {C D N κ : ℝ} {d : ℕ} (hd : 0 < d) (hC : 0 ≤ C) (hD : 1 ≤ D)
    (hN1 : 1 ≤ N) (hDN : D ≤ N ^ d) (hκ0 : 0 ≤ κ) (hκ : κ ≤ 1 / (2 * d)) :
    C * D ^ κ ≤ C * Real.sqrt N := by
  apply mul_le_mul_of_nonneg_left _ hC
  have hDpos : 0 < D := lt_of_lt_of_le zero_lt_one hD
  calc D ^ κ ≤ (N ^ d) ^ κ := Real.rpow_le_rpow hDpos.le hDN hκ0
    _ = N ^ ((d : ℝ) * κ) := by
        rw [← Real.rpow_natCast, ← Real.rpow_mul (by linarith)]
    _ ≤ N ^ ((1 : ℝ) / 2) := by
        apply Real.rpow_le_rpow_of_exponent_le hN1
        have : (d : ℝ) * κ ≤ (d : ℝ) * (1 / (2 * d)) :=
          mul_le_mul_of_nonneg_left hκ (by positivity)
        have hd' : (d : ℝ) ≠ 0 := by exact_mod_cast hd.ne'
        calc (d : ℝ) * κ ≤ (d : ℝ) * (1 / (2 * d)) := this
          _ = 1 / 2 := by field_simp
    _ = Real.sqrt N := (Real.sqrt_eq_rpow N).symm

/-- If `1 ≤ D ≤ N^d`, `1 ≤ N`, `0 ≤ κ` and `d κ ≤ e` then `D^κ ≤ N^e`. -/
theorem rpow_le_rpow_of_le_pow {D N κ e : ℝ} {d : ℕ} (hD : 1 ≤ D)
    (hN1 : 1 ≤ N) (hDN : D ≤ N ^ d) (hκ0 : 0 ≤ κ) (hκ : (d : ℝ) * κ ≤ e) :
    D ^ κ ≤ N ^ e := by
  have hDpos : 0 < D := lt_of_lt_of_le zero_lt_one hD
  calc D ^ κ ≤ (N ^ d) ^ κ := Real.rpow_le_rpow hDpos.le hDN hκ0
    _ = N ^ ((d : ℝ) * κ) := by
        rw [← Real.rpow_natCast, ← Real.rpow_mul (by linarith)]
    _ ≤ N ^ e := Real.rpow_le_rpow_of_exponent_le hN1 hκ

/-- `√√N = N^{1/4}` for `N ≥ 0`. -/
theorem sqrt_sqrt_eq_rpow {N : ℝ} (hN : 0 ≤ N) : Real.sqrt (Real.sqrt N) = N ^ ((1 : ℝ) / 4) := by
  rw [Real.sqrt_eq_rpow, Real.sqrt_eq_rpow, ← Real.rpow_mul hN]
  norm_num

/-- If `1 ≤ D ≤ N^d`, `1 ≤ N` and `0 ≤ κ ≤ 1/(4d)` then `C·D^κ ≤ C·√√N` (`= C |δ|^{1/2}` for
`N = N(δ) = |δ|²`) for `C ≥ 0`: the step "h(T) ≪ D(T)^κ ≤ |δ|^{2dκ} ≤ |δ|^{1/2}". -/
theorem rpow_le_sqrt_sqrt_of_le {C D N κ : ℝ} {d : ℕ} (hd : 0 < d) (hC : 0 ≤ C) (hD : 1 ≤ D)
    (hN1 : 1 ≤ N) (hDN : D ≤ N ^ d) (hκ0 : 0 ≤ κ) (hκ : κ ≤ 1 / (4 * d)) :
    C * D ^ κ ≤ C * Real.sqrt (Real.sqrt N) := by
  apply mul_le_mul_of_nonneg_left _ hC
  rw [sqrt_sqrt_eq_rpow (by linarith)]
  apply rpow_le_rpow_of_le_pow hD hN1 hDN hκ0
  have hd' : (d : ℝ) ≠ 0 := by exact_mod_cast hd.ne'
  calc (d : ℝ) * κ ≤ (d : ℝ) * (1 / (4 * d)) := mul_le_mul_of_nonneg_left hκ (by positivity)
    _ = 1 / 4 := by field_simp

/-- Proposition 3.1(2), last line: differences of two bounded parameters, for any bound `ρ(δ) ≥ 1`. -/
theorem prop31_two_core {K : Type} [Field K] (h : K → ℝ) (c₀ B : ℝ) (hc₀ : 0 ≤ c₀)
    (hsub : ∀ x y : K, h (x - y) ≤ h x + h y + c₀) (ρ : ℤ × ℤ → ℝ)
    (hρ : ∀ p, p ≠ 0 → 1 ≤ ρ p)
    (C : ℤ × ℤ → ℤ × ℤ → K → Prop)
    (hC : ∀ n₁ n₂ T, C n₁ n₂ T → eisDelta n₁ n₂ ≠ 0 → h T ≤ B * ρ (eisDelta n₁ n₂))
    {t : ℕ} (n₁ n₂ : ℤ × ℤ) (b : Fin t → K)
    (hT : ∃ s, C n₁ n₂ s ∧ ∀ i, C n₁ n₂ (s + b i)) (hδ : eisDelta n₁ n₂ ≠ 0) (i : Fin t) :
    h (b i) ≤ (2 * B + c₀) * ρ (eisDelta n₁ n₂) := by
  obtain ⟨s, hs, hsb⟩ := hT
  have h1 := hC _ _ _ hs hδ
  have h2 := hC _ _ _ (hsb i) hδ
  have hsq := hρ _ hδ
  have h3 := hsub (s + b i) s
  rw [add_sub_cancel_left] at h3
  nlinarith

/-- `1 ≤ √√N(p)` for `p ≠ 0`. -/
theorem one_le_sqrt_sqrt_eisNorm {p : ℤ × ℤ} (hp : p ≠ 0) :
    1 ≤ Real.sqrt (Real.sqrt (eisNorm p)) := by
  rw [Real.one_le_sqrt, Real.one_le_sqrt]
  exact_mod_cast one_le_eisNorm hp

end Heights

end H10NumberFields
