import Mathproof.H10NumberFields.R7DProp314
import Mathproof.H10NumberFields.R7DZShortW
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic

/-!
# Spike: `R7D.Gap_RootNumber` is Deicyde's
`ZInQ.Literature.RootNumberVanishing`, and follows from their proved `FunctionalEquation5`

Deicyde/diophantine-z-q @ f81ade8 (Apache-2.0), local copy
`Deicyde/diophantine-z-q, ZInQKernel`:
* `Hypotheses/CR3Literature.lean`: `IsLContinuation`, `RootNumberVanishing`, `completedL`,
  `FunctionalEquation5`, `rootNumberVanishing_of_functionalEquation` (copied verbatim below);
* `Contrib/GaussFE/FunctionalEquation5.lean`: `theorem ZInQ.Contrib.functionalEquation5 :
  ZInQ.Literature.FunctionalEquation5`, sorry-free (closure: `Contrib/HeckeFE/Basic.lean` 2765 lines,
  `Contrib/GaussFE/*` 516 lines, `RouteK/Rank/LFunctionCd.lean` 686 lines,
  `Model/Field/ShortWeierstrass.lean` = our `R7DZShortW`).

This file checks only that the statements line up: `curveE l` and `ZInQ.shortCurve (-(l:ℚ)^2)` are
definitionally equal, so porting `functionalEquation5` discharges `R7D.Gap_RootNumber` with no
further glue.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R8SD

/-- Verbatim copy of `ZInQ.Literature.IsLContinuation` (Deicyde f81ade8, Apache-2.0). -/
def IsLContinuation (E : WeierstrassCurve ℚ) (F : ℂ → ℂ) : Prop :=
  Differentiable ℂ F ∧ ∀ s : ℂ, 3 / 2 < s.re → F s = E.LSeries s

/-- Verbatim copy of `ZInQ.Literature.RootNumberVanishing`. -/
def RootNumberVanishing : Prop :=
  ∀ d : ℕ, d % 8 = 5 → Squarefree d → ∀ F : ℂ → ℂ,
    IsLContinuation (ZInQ.shortCurve (-(d : ℚ) ^ 2)) F → F 1 = 0

/-- Verbatim copy of `ZInQ.Literature.completedL`. -/
noncomputable def completedL (N : ℕ) (F : ℂ → ℂ) (s : ℂ) : ℂ :=
  (N : ℂ) ^ (s / 2) * (2 * Real.pi : ℂ) ^ (-s) * Complex.Gamma s * F s

/-- Verbatim copy of `ZInQ.Literature.FunctionalEquation5` (proved by Deicyde as
`ZInQ.Contrib.functionalEquation5`). -/
def FunctionalEquation5 : Prop :=
  ∀ d : ℕ, d % 8 = 5 → Squarefree d → ∀ F : ℂ → ℂ,
    IsLContinuation (ZInQ.shortCurve (-(d : ℚ) ^ 2)) F →
      ∀ s : ℂ, 0 < s.re → s.re < 2 →
        completedL (32 * d ^ 2) F (2 - s) = -completedL (32 * d ^ 2) F s

/-- Copy of Deicyde's `rootNumberVanishing_of_functionalEquation`. -/
theorem rootNumberVanishing_of_functionalEquation (h : FunctionalEquation5) :
    RootNumberVanishing := by
  intro d hd hsq F hF
  have h1 := h d hd hsq F hF 1 (by norm_num) (by norm_num)
  norm_num only at h1
  have h2 : completedL (32 * d ^ 2) F 1 = 0 := by linear_combination h1 / 2
  simp only [completedL, Complex.Gamma_one, mul_one] at h2
  have hN : ((32 * d ^ 2 : ℕ) : ℂ) ≠ 0 := by
    have : d ≠ 0 := by omega
    exact_mod_cast (by positivity : 32 * d ^ 2 ≠ 0)
  have hpi : (2 * Real.pi : ℂ) ≠ 0 := by
    exact_mod_cast (by positivity : (2 * Real.pi : ℝ) ≠ 0)
  rcases mul_eq_zero.mp h2 with h3 | h3
  · rcases mul_eq_zero.mp h3 with h4 | h4
    · exact absurd h4 (Complex.cpow_ne_zero_iff_of_exponent_ne_zero (by norm_num) |>.mpr hN)
    · exact absurd h4 (Complex.cpow_ne_zero_iff_of_exponent_ne_zero (by norm_num) |>.mpr hpi)
  · exact h3

/-- The bridge: Deicyde's statement is literally `R7D.Gap_RootNumber`. -/
theorem gap_RootNumber_of_rnv (h : RootNumberVanishing) : R7D.Gap_RootNumber := by
  intro l h5 hsq F hF hL
  exact h l h5 hsq F ⟨hF, hL⟩

theorem gap_RootNumber_of_fe5 (h : FunctionalEquation5) : R7D.Gap_RootNumber :=
  gap_RootNumber_of_rnv (rootNumberVanishing_of_functionalEquation h)

end R8SD
end H10NumberFields

#print axioms H10NumberFields.R8SD.gap_RootNumber_of_fe5
