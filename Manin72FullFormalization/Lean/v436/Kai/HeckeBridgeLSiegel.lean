import Mathproof.Manin72Full.Kai.HeckeBridgeLExc
import Mathproof.Manin72Full.Kai.Siegel

/-! # F3 bridge to L-functions, part 9: Siegel's bound for the exceptional Grössencharacters

K2's `siegel_zero_free`, applied to the ray class character `χ` with `ψ = N^{it}·χ` of
`HeckeBridgeLExc`: if `ψ ≠ N^{it}` and `ψ² = N^{2it}` on the ideals prime to `𝔪`, then
`heckeLFunctionC χ β ≠ 0` for `1 - c·mN 𝔪^{-ε} < β < 1`, with `c = c(K, ε)` independent of `𝔪`,
`T`, `ψ`, `t`.
-/

namespace ManinKP.Kai

open TauCeti TauCeti.GlobalNumberFields TauCeti.LFunctions NumberField NumberField.InfinitePlace
  IsDedekindDomain

/-- **Siegel's zero-free interval for an exceptional Grössencharacter.** -/
theorem GrossenChar.siegel_zero_free_exceptional (K : Type) [Field K] [NumberField K] {ε : ℝ}
    (hε : 0 < ε) :
    ∃ c > (0 : ℝ), ∀ (𝔪 : Modulus K) (T : InfType K) (ψ : GrossenChar 𝔪 T) (t : ℝ),
      T.IsNormSignType t →
      (∃ J ∈ integralIdealsPrimeTo 𝔪,
        ψ.val J ≠ ((Ideal.absNorm J : ℕ) : ℂ) ^ ((t : ℂ) * Complex.I)) →
      (∀ J ∈ integralIdealsPrimeTo 𝔪,
        ψ.val J ^ 2 = (((Ideal.absNorm J : ℕ) : ℂ) ^ ((t : ℂ) * Complex.I)) ^ 2) →
      ∃ χ : RayClassCharacter (signMod 𝔪 T),
        ψ.unitaryWeight =
          UnitaryIdealWeight.normTwist (-((t : ℂ) * Complex.I)) (by simp)
            χ.toUnitaryIdealWeight ∧
        ∀ β : ℝ, 1 - c * mN 𝔪 ^ (-ε) < β → β < 1 → heckeLFunctionC χ β ≠ 0 := by
  obtain ⟨c, hc0, hc⟩ := siegel_zero_free K hε
  refine ⟨c, hc0, fun 𝔪 T ψ t hT hne hsq => ?_⟩
  obtain ⟨χ, h1, h2, h3⟩ := ψ.exists_rayClassCharacter_exceptional hT
  exact ⟨χ, h1, fun β hβ hβ1 => hc (signMod 𝔪 T) χ (h2.mpr hne) (h3.mpr hsq) β hβ hβ1⟩

end ManinKP.Kai
