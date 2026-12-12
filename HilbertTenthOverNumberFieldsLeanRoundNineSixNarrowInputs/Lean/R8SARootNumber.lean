import Mathproof.H10NumberFields.R7DTYZ
import Mathproof.H10NumberFields.R7DDescent

/-!
# Spike: interface check for discharging `R7D.Gap_RootNumber` (and the continuation half of
`R7D.Gap_TYZ5a`) from Deicyde/diophantine-z-q's proved Hecke development

Deicyde/diophantine-z-q @ f81ade8 (Apache-2.0) proves, with no hypotheses,
`ZInQ.Contrib.functionalEquation5 : ZInQ.Literature.FunctionalEquation5`
(`ZInQKernel/Contrib/GaussFE/FunctionalEquation5.lean`, from Gauss's point count) and
`ZInQ.Contrib.heckeContinuation : ZInQ.Literature.HeckeContinuation`
(`ZInQKernel/Contrib/HeckeAll/Provider.lean`). Their closure (HeckeFE/Basic, GaussFE/*, HeckeAll/*,
RouteK/Rank/LFunctionCd, Model/Field/ShortWeierstrass, and the defs of Hypotheses/CR3Literature)
is about 4.6k lines.

This spike restates their two Props verbatim (with `IsLContinuation` unfolded and `shortCurve` the
already-ported `ZInQ.shortCurve` of `R7DZShortW`) and checks that they discharge our gaps:
* `gap_RootNumber_of_FE : FunctionalEquation5 → R7D.Gap_RootNumber` (Deicyde's own argument,
  `rootNumberVanishing_of_functionalEquation`, copied);
* `gap_TYZ5a_of_all : HeckeContinuation → Gap_TYZ5a_all → R7D.Gap_TYZ5a`, where `Gap_TYZ5a_all`
  is the purely TYZ content (no existence of a continuation).
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R8SA

open R7D

/-- Deicyde's `IsLContinuation`. -/
def IsLCont (E : WeierstrassCurve ℚ) (F : ℂ → ℂ) : Prop :=
  Differentiable ℂ F ∧ ∀ s : ℂ, 3 / 2 < s.re → F s = E.LSeries s

/-- Deicyde's `completedL`. -/
noncomputable def completedL (N : ℕ) (F : ℂ → ℂ) (s : ℂ) : ℂ :=
  (N : ℂ) ^ (s / 2) * (2 * Real.pi : ℂ) ^ (-s) * Complex.Gamma s * F s

/-- Verbatim `ZInQ.Literature.FunctionalEquation5` (proved by Deicyde). -/
def FunctionalEquation5 : Prop :=
  ∀ d : ℕ, d % 8 = 5 → Squarefree d → ∀ F : ℂ → ℂ,
    IsLCont (ZInQ.shortCurve (-(d : ℚ) ^ 2)) F →
      ∀ s : ℂ, 0 < s.re → s.re < 2 →
        completedL (32 * d ^ 2) F (2 - s) = -completedL (32 * d ^ 2) F s

/-- Verbatim `ZInQ.Literature.HeckeContinuation` (proved by Deicyde). -/
def HeckeContinuation : Prop :=
  ∀ d : ℕ, d ≠ 0 → ∃ F : ℂ → ℂ, IsLCont (ZInQ.shortCurve (-(d : ℚ) ^ 2)) F

theorem curveE_nat (d : ℕ) : R7D.curveE (d : ℚ) = ZInQ.shortCurve (-(d : ℚ) ^ 2) :=
  R7D.curveE_eq (d : ℚ)

theorem gap_RootNumber_of_FE (h : FunctionalEquation5) : Gap_RootNumber := by
  intro d hd hsq F hFd hF
  have h1 := h d hd hsq F ⟨hFd, by rw [← curveE_nat]; exact hF⟩ 1 (by norm_num) (by norm_num)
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

/-- The TYZ content of `Gap_TYZ5a` alone: every continuation has order `≤ 1`. -/
def Gap_TYZ5a_all : Prop :=
  ∀ l : ℕ, l % 8 = 5 → Squarefree l → T5a l = 1 → ∀ F : ℂ → ℂ,
    IsLCont (R7D.curveE (l : ℚ)) F → analyticOrderAt F 1 ≤ 1

theorem gap_TYZ5a_of_all (hH : HeckeContinuation) (h : Gap_TYZ5a_all) : Gap_TYZ5a := by
  intro l h5 hsq hT
  obtain ⟨F, hF⟩ := hH l (by omega)
  rw [← curveE_nat] at hF
  exact ⟨F, hF.1, hF.2, h l h5 hsq hT F hF⟩

end R8SA
end H10NumberFields

#print axioms H10NumberFields.R8SA.gap_RootNumber_of_FE
#print axioms H10NumberFields.R8SA.gap_TYZ5a_of_all
