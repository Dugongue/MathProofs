import Mathproof.Manin72Full.Kai.HeckeBridgeLWeight
import Mathproof.Manin72Full.Kai.SiegelBounds

/-! # F3 bridge to L-functions, part 6: the exceptional case in terms of `ψ`

For `ψ : GrossenChar 𝔪 T` with `T` of norm-sign type (`λ_T = |N|^{it}·signs`), the ray class
character `χ` mod `signMod 𝔪 T` with `ψ = N^{it}·χ` satisfies

* `χ ≠ 1` iff `ψ(J) ≠ N(J)^{it}` for some ideal `J` prime to `𝔪`;
* `χ² = 1` iff `ψ(J)² = N(J)^{2it}` for every ideal `J` prime to `𝔪`

(`GrossenChar.exists_rayClassCharacter_exceptional`), and `mN (signMod 𝔪 T) = mN 𝔪`
(`mN_signMod`): K2's `mN` only sees the finite part. So K2's `siegel_zero_free` applies to `χ`
with the constant `1 - c·mN 𝔪^{-ε}`.
-/

namespace ManinKP.Kai

open TauCeti TauCeti.GlobalNumberFields NumberField NumberField.InfinitePlace IsDedekindDomain

/-- K2's norm of a modulus does not see the real places added by `signMod`. -/
theorem mN_signMod {K : Type} [Field K] [NumberField K] (𝔪 : Modulus K) (T : InfType K) :
    mN (signMod 𝔪 T) = mN 𝔪 := rfl

variable {K : Type*} [Field K] [NumberField K] {𝔪 : Modulus K} {T : InfType K}

theorem natCast_cpow_ne_zero {n : ℕ} (hn : n ≠ 0) (z : ℂ) : ((n : ℕ) : ℂ) ^ z ≠ 0 := by
  rw [Complex.cpow_def_of_ne_zero (Nat.cast_ne_zero.mpr hn)]
  exact Complex.exp_ne_zero _

/-- **The exceptional case in terms of `ψ`.** -/
theorem GrossenChar.exists_rayClassCharacter_exceptional (ψ : GrossenChar 𝔪 T) {t : ℝ}
    (hT : T.IsNormSignType t) :
    ∃ χ : RayClassCharacter (signMod 𝔪 T),
      ψ.unitaryWeight =
        UnitaryIdealWeight.normTwist (-((t : ℂ) * Complex.I)) (by simp)
          χ.toUnitaryIdealWeight ∧
      (χ ≠ 1 ↔ ∃ J ∈ integralIdealsPrimeTo 𝔪,
        ψ.val J ≠ ((Ideal.absNorm J : ℕ) : ℂ) ^ ((t : ℂ) * Complex.I)) ∧
      (χ ^ 2 = 1 ↔ ∀ J ∈ integralIdealsPrimeTo 𝔪,
        ψ.val J ^ 2 = (((Ideal.absNorm J : ℕ) : ℂ) ^ ((t : ℂ) * Complex.I)) ^ 2) := by
  obtain ⟨χ, hχ⟩ := ψ.exists_rayClassCharacter_normTwist hT
  -- the pointwise relation on ideals prime to the modulus
  have hval : ∀ (J : Ideal (𝓞 K)) (hJ : J ∈ integralIdealsPrimeTo (signMod 𝔪 T)),
      ψ.val J = ((χ (idealClass (signMod 𝔪 T) ⟨J, hJ⟩) : ℂˣ) : ℂ) *
        ((Ideal.absNorm J : ℕ) : ℂ) ^ ((t : ℂ) * Complex.I) := by
    intro J hJ
    have hJ' : Ideal.IsPrimeTo J ((signMod 𝔪 T).support : Set (HeightOneSpectrum (𝓞 K))) := hJ
    have h := congrArg (fun W : UnitaryIdealWeight K => W.1 J) hχ
    beta_reduce at h
    rw [UnitaryIdealWeight.val_normTwist, MultiplicativeIdealWeight.normTwist_apply,
      RayClassCharacter.val_toUnitaryIdealWeight,
      RayClassCharacter.toMultiplicativeIdealWeight_apply_of_isPrimeTo χ hJ',
      RayClassCharacter.onIdeals_apply, neg_neg] at h
    exact h
  have hc : ∀ (J : Ideal (𝓞 K)), J ∈ integralIdealsPrimeTo (signMod 𝔪 T) →
      ((Ideal.absNorm J : ℕ) : ℂ) ^ ((t : ℂ) * Complex.I) ≠ 0 := by
    intro J hJ
    refine natCast_cpow_ne_zero ?_ _
    rw [Ne, Ideal.absNorm_eq_zero_iff]
    exact ((Modulus.mem_integralIdealsPrimeTo.trans Modulus.isCoprimeTo_iff_sup_eq_top).mp hJ).1
  refine ⟨χ, hχ, ⟨fun hne => ?_, fun ⟨J, hJ, hJne⟩ h1 => ?_⟩, ⟨fun h2 J hJ => ?_, fun h => ?_⟩⟩
  · by_contra hall
    apply hne
    apply MonoidHom.ext
    intro c
    obtain ⟨I, rfl⟩ := idealClass_surjective (signMod 𝔪 T) c
    apply Units.ext
    have hI : ψ.val (I : Ideal (𝓞 K)) =
        ((Ideal.absNorm (I : Ideal (𝓞 K)) : ℕ) : ℂ) ^ ((t : ℂ) * Complex.I) := by
      by_contra hI
      exact hall ⟨I, I.2, hI⟩
    have h := hval I I.2
    rw [hI] at h
    have h' : ((χ (idealClass (signMod 𝔪 T) I) : ℂˣ) : ℂ) = 1 := by
      have h3 : (1 : ℂ) * ((Ideal.absNorm (I : Ideal (𝓞 K)) : ℕ) : ℂ) ^ ((t : ℂ) * Complex.I) =
          ((χ (idealClass (signMod 𝔪 T) ⟨I, I.2⟩) : ℂˣ) : ℂ) *
            ((Ideal.absNorm (I : Ideal (𝓞 K)) : ℕ) : ℂ) ^ ((t : ℂ) * Complex.I) := by
        rw [one_mul]
        exact h
      exact (mul_right_cancel₀ (hc I I.2) h3).symm
    rw [h']
    rfl
  · apply hJne
    have h := hval J hJ
    rw [h1] at h
    rw [h]
    show ((1 : ℂˣ) : ℂ) * _ = _
    rw [Units.val_one, one_mul]
  · have h := hval J hJ
    have h3 : ((χ (idealClass (signMod 𝔪 T) ⟨J, hJ⟩) : ℂˣ) : ℂ) ^ 2 = 1 := by
      have h4 : (χ ^ 2) (idealClass (signMod 𝔪 T) ⟨J, hJ⟩) = 1 := by rw [h2]; rfl
      rw [MonoidHom.pow_apply] at h4
      rw [← Units.val_pow_eq_pow_val, h4, Units.val_one]
    rw [h, mul_pow, h3, one_mul]
  · apply MonoidHom.ext
    intro c
    obtain ⟨I, rfl⟩ := idealClass_surjective (signMod 𝔪 T) c
    apply Units.ext
    have h1 := hval I I.2
    have h2 := h I I.2
    rw [h1, mul_pow] at h2
    have h3 : ((χ (idealClass (signMod 𝔪 T) ⟨I, I.2⟩) : ℂˣ) : ℂ) ^ 2 = 1 := by
      have h4 : ((χ (idealClass (signMod 𝔪 T) ⟨I, I.2⟩) : ℂˣ) : ℂ) ^ 2 *
          (((Ideal.absNorm (I : Ideal (𝓞 K)) : ℕ) : ℂ) ^ ((t : ℂ) * Complex.I)) ^ 2 =
          1 * (((Ideal.absNorm (I : Ideal (𝓞 K)) : ℕ) : ℂ) ^ ((t : ℂ) * Complex.I)) ^ 2 := by
        rw [one_mul]
        exact h2
      exact mul_right_cancel₀ (pow_ne_zero 2 (hc I I.2)) h4
    rw [MonoidHom.pow_apply, Units.val_pow_eq_pow_val]
    exact h3

end ManinKP.Kai
