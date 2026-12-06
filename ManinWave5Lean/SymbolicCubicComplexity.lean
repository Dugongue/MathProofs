import ActualWordAverage
import ParabolicOrbitDensity
import SymbolicOrbitLanguage

/-! The factor complexity of the two-coordinate coded parabolic orbit is cubic. -/

open Set

namespace Manin.SymbolicOrbit

open Manin.SymbolicLower Manin.ParabolicOrbit

private theorem normalizedOrbitWords_subset (θ : ℝ) (n : ℕ) :
    wordSet θ n (range fun j : ℕ => (2 • (j • (θ : UnitAddCircle)), j^2 • (θ : UnitAddCircle))) ⊆
      (language θ n).image (fun w k => (w k).2) := by
  classical
  intro w hw
  simp only [wordSet, Finset.mem_filter, Finset.mem_univ, true_and] at hw
  obtain ⟨p, ⟨j, rfl⟩, hj⟩ := hw
  exact Finset.mem_image.mpr ⟨block n (itinerary θ) (j : ℤ),
    mem_language_iff.mpr ⟨(j : ℤ), rfl⟩, (orbit_block_snd θ n j).trans hj⟩

/-- A uniform cubic coefficient works for all irrational angles, with
an angle-dependent threshold. -/
theorem language_card_eventually_cubic (θ : ℝ) (hθ : Irrational θ) :
    ∃ N : ℕ, ∀ n ≥ N,
      (n : ℝ)^3 / (25*6*160^3) ≤ ((language θ n).card : ℝ) := by
  obtain ⟨N, hN⟩ := wordSet_card_cubic θ hθ _ (denseRange_normalizedOrbit θ hθ)
  refine ⟨N, fun n hn => (hN n hn).trans ?_⟩
  exact_mod_cast (Finset.card_le_card (normalizedOrbitWords_subset θ n)).trans
    Finset.card_image_le

/-- The two-coordinate half-open coding of the parabolic skew shift has
factor complexity bounded above and below by positive multiples of n^3
for every positive length. -/
theorem cubic_factor_complexity (θ : ℝ) (hθ : Irrational θ) :
    ∃ c : ℝ, 0 < c ∧ ∀ n : ℕ, 0 < n →
      c * (n : ℝ)^3 ≤ ((language θ n).card : ℝ) ∧
      ((language θ n).card : ℝ) ≤ 37 * (n : ℝ)^3 := by
  obtain ⟨N, hN⟩ := language_card_eventually_cubic θ hθ
  let c : ℝ := min (1/(25*6*160^3)) (1/((N+1 : ℕ) : ℝ)^3)
  refine ⟨c, lt_min (by norm_num) (by positivity), fun n hn => ⟨?_, ?_⟩⟩
  · by_cases h : N ≤ n
    · calc
        _ ≤ (1/(25*6*160^3) : ℝ) * (n : ℝ)^3 :=
          mul_le_mul_of_nonneg_right (min_le_left _ _) (by positivity)
        _ = (n : ℝ)^3 / (25*6*160^3) := by ring
        _ ≤ _ := hN n h
    · have hnN : (n : ℝ) ≤ ((N+1 : ℕ) : ℝ) := by exact_mod_cast (show n ≤ N+1 by omega)
      have hp : (n : ℝ)^3 ≤ ((N+1 : ℕ) : ℝ)^3 :=
        pow_le_pow_left₀ (by positivity) hnN 3
      have hcard : 1 ≤ (language θ n).card :=
        Finset.card_pos.mpr ⟨_, mem_language_iff.mpr ⟨0, rfl⟩⟩
      calc
        _ ≤ (1/((N+1 : ℕ) : ℝ)^3) * (n : ℝ)^3 :=
          mul_le_mul_of_nonneg_right (min_le_right _ _) (by positivity)
        _ ≤ 1 := by
          rw [one_div, ← div_eq_inv_mul, div_le_iff₀ (by positivity)]
          simpa using hp
        _ ≤ _ := by exact_mod_cast hcard
  · exact_mod_cast language_card_le θ hn

end Manin.SymbolicOrbit
