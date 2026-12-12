import Mathproof.H10NumberFields.R4BNormPoly

/-!
# non-vacuity of `R4B.Gap_NormPolySplit`

The body of `Gap_NormPolySplit` holds for `F = ℚ` (`n = 1`, `ω = 1`, `G = (1, Y₀)`, `L = ℚ`,
`w = v`, `M = M' = 1`, `S_ram = ∅`), so the gap is not trivially false.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R4B

open NumberField IsDedekindDomain MvPolynomial

theorem normPolySplit_rat : ∃ (n : ℕ) (ω : Fin n → ℚ) (m : ℕ)
    (G : Fin m → MvPolynomial (Fin n) ℤ) (Sram : Finset (HeightOneSpectrum (𝓞 ℚ))),
    (∀ u : 𝓞 ℚ, ∃ y : Fin n → ℤ, algebraMap (𝓞 ℚ) ℚ u = ∑ j, (y j : ℚ) * ω j) ∧
    ∀ v ∉ Sram, ∃ (L : Type) (_ : Field L) (ι : ℚ →+* L)
      (w : Valuation L (WithZero (Multiplicative ℤ))) (M M' : Matrix (Fin n) (Fin n) L)
      (σ₀ : Fin n),
      (∀ z : ℚ, w (ι z) = v.valuation ℚ z) ∧ (∀ i j, w (M i j) ≤ 1) ∧
      (∀ i j, w (M' i j) ≤ 1) ∧ M * M' = 1 ∧ (∀ j, M σ₀ j = ι (ω j)) ∧
      ∀ (y : Fin n → ℚ) (β : Fin n →₀ ℕ),
        (PT (fun σ => ∑ j, M σ j * ι (y j)) M).coeff β ≠ 0 →
          ∃ i, (PT (fun σ => ∑ j, M σ j * ι (y j)) M).coeff β =
            ι (eval₂ (Int.castRingHom ℚ) y (G i)) := by
  classical
  refine ⟨1, fun _ => 1, 2, ![1, X 0], ∅, fun u => ⟨fun _ => Rat.ringOfIntegersEquiv u, ?_⟩,
    fun v _ => ⟨ℚ, inferInstance, RingHom.id ℚ, v.valuation ℚ, 1, 1, 0, fun z => rfl, ?_, ?_,
      by rw [mul_one], fun j => ?_, ?_⟩⟩
  · simp [Rat.ringOfIntegersEquiv_apply_coe]
  · intro i j; rw [Matrix.one_apply]; split_ifs <;> simp
  · intro i j; rw [Matrix.one_apply]; split_ifs <;> simp
  · rw [Subsingleton.elim j 0]; simp
  · intro y β hβ
    have hP : PT (fun σ => ∑ j, (1 : Matrix (Fin 1) (Fin 1) ℚ) σ j * (RingHom.id ℚ) (y j))
        (1 : Matrix (Fin 1) (Fin 1) ℚ) = 1 + C (y 0) * X 0 := by
      simp [PT, linForm, Matrix.one_apply]
    rw [hP] at hβ ⊢
    rw [MvPolynomial.coeff_add, coeff_one, coeff_C_mul, coeff_X] at hβ ⊢
    by_cases h0 : (0 : Fin 1 →₀ ℕ) = β
    · refine ⟨0, ?_⟩
      have h1 : Finsupp.single (0 : Fin 1) 1 ≠ β := by
        rw [← h0]; exact Finsupp.single_ne_zero.mpr one_ne_zero
      simp [h0, h1]
    · refine ⟨1, ?_⟩
      by_cases h1 : Finsupp.single (0 : Fin 1) 1 = β
      · simp [h0, h1]
      · simp [h0, h1] at hβ

end R4B
end H10NumberFields

#print axioms H10NumberFields.R4B.normPolySplit_rat
