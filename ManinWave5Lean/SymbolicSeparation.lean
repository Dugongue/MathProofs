import SquareWaveApproximation
import SquareWaveCoefficient

/-! Uniform separation for the actual half-circle words. -/

open MeasureTheory

namespace Manin.SquareWave

open Manin.ParabolicFourier Manin.FourierInfrastructure

/-- A fixed finite polynomial and a continuous bound for its pointwise
error, including at the two discontinuities of the square wave. -/
theorem finite_halfCircle_approximation :
    ∃ (S : Finset ℤ) (c : ℤ → ℂ) (G : C(Torus, ℂ)), 1 ∈ S ∧
      (55 : ℝ)/100 ≤ ‖c 1‖ ∧ ‖c 1‖ ≤ 1 ∧
      (∀ z, ‖sign (codingBit z) - trigPoly S c z‖ ≤ (G z).re) ∧
      (haarAverage G).re ≤ (8 : ℝ)/100 := by
  obtain ⟨g, h, hg, hh⟩ := exists_squareWave_smoothing
  obtain ⟨hlo, hhi⟩ := squareWave_coeff_bounds
  have hhi' : ‖firstCoefficient squareSign‖ ≤ (90 : ℝ) / 100 := by
    change ‖(∫ z, charExp (-z) * squareWave z ∂AddCircle.haarAddCircle)‖ ≤ _
    linarith
  exact exists_finite_square_wave_approximation integrable_squareWave hlo hhi' g h hg hh

/-- The empirical absolute error is uniformly bounded once the quadratic
orbit is long enough. The threshold only depends on the irrational angle
and the fixed polynomial and its error envelope. -/
theorem eventual_word_separation (θ : ℝ) (hθ : Irrational θ) :
    ∃ N : ℕ, ∀ n ≥ N, ∀ x v x' v' : Torus,
      word (θ : Torus) n x v = word (θ : Torus) n x' v' → dist x x' < (10 : ℝ) / n := by
  obtain ⟨S, c, G, h1, hc0, hc1, hdom, hint⟩ := finite_halfCircle_approximation
  exact eventual_word_separation_of_continuous_majorant θ hθ S c G h1 hc0 hc1 hdom
    (hint.trans (by norm_num))

end Manin.SquareWave
