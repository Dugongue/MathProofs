import Mathproof.H10NumberFields.R8BFinal
import Mathproof.H10NumberFields.R8BMajorant

/-!
# top-level wrapper with the explicit majorant input

`undecidable_PR` is `R8BFinal.undecidable_majorant` with `R8B.Gap_KMM_MajorantOK` replaced by the
pseudorandomness of the explicit majorant, `R8B.Gap_KMM_MajorantPR`
(via `R8B.gap_KMM_MajorantOK_of_PR`).

Non-vacuity (`majorantPR_hyps`): the hypotheses of `Gap_KMM_MajorantPR` are jointly satisfiable for
every number field, every `w` and every prime `N`: `b = 1` is coprime to `primorial w`, and
`π : 𝓞_K ↠ 𝓞_K / N` is a surjective presentation with kernel `N 𝓞_K`, on a `Fintype` ring.
-/

set_option autoImplicit false

noncomputable section

open NumberField

namespace H10NumberFields

namespace R8B

open MathlibExt.NumberTheory.GreenTao (chi)

/-- The atlas cutoff `chi` is an admissible cutoff of [KMMSY] Thm 6.2 (`R7B.SmoothCutoff`), so
`R7B.Gap_KMM_GY` (which quantifies over all cutoffs) applies to the cutoff used in `okMajorant`. -/
theorem smoothCutoff_chi : R7B.SmoothCutoff chi := by
  refine ⟨MathlibExt.NumberTheory.GreenTao.contDiff_chi, MathlibExt.NumberTheory.GreenTao.chi_zero,
    fun x => ⟨MathlibExt.NumberTheory.GreenTao.chi_nonneg x,
      MathlibExt.NumberTheory.GreenTao.chi_le_one x⟩, ?_⟩
  intro x hx
  rw [Function.mem_support] at hx
  have : |x| < 1 := by
    by_contra h
    exact hx (MathlibExt.NumberTheory.GreenTao.chi_eq_zero_of_one_le_abs (not_lt.mp h))
  exact Set.mem_Icc.mpr (abs_le.mp this.le)

/-- The constant `c_χ` of [KMMSY] (6.2) for the atlas cutoff is atlas's `cChi`. -/
theorem cChi_chi : R7B.cChi chi = MathlibExt.NumberTheory.GreenTao.cChi := rfl

/-- **The finite-ring transfer** ([GT08] §9 (proof of Prop 9.8 from the Goldston–Yıldırım
Prop 9.5/9.6 on boxes), [CFZ14] §9 (Prop 8.4 from Prop 8.3); for `ℤ` this is atlas
`PrimeMajorant.primeMajorant_linear_forms`, vendored in `Vendor/Atlas/PrimeMajorant`): the
Goldston–Yıldırım asymptotic for `𝓞_K` ([KMMSY] Thm 6.2 = 7.4, `R7B.Gap_KMM_GY`, applied with
`χ = chi`, `t = 2 n (m + 1)` coordinates and the forms `x ↦ ψ_j^{(ω)}(x)` read in the integral
basis, which satisfy (6.3) for an injective shape and `N` prime large) implies the linear forms
condition of `okMajorant` on `𝓞_K / N`: split `(𝓞_K/N)^{2(m+1)}` into boxes of side `N^{1-ε}`
on which every form value stays inside or outside the region `O_K(β, ⌊N/4⌋)` (up to a
negligible boundary), and apply Thm 6.2 on each box with shifts `b_j ∈ b + W N 𝓞_K`. -/
def Gap_KMM_PRofGY : Prop := R7B.Gap_KMM_GY → Gap_KMM_MajorantPR

end R8B

namespace R8BFinal

/-- Top level with the KMM cluster reduced to [KMMSY] Thm 6.2 and the finite-ring transfer. -/
theorem undecidable_GY (gU : R7C.Gap_A1_SelmerUpper) (gGY : R7B.Gap_KMM_GY)
    (gT : R8B.Gap_KMM_PRofGY)
    (gP : R8SD.Gap_TYZGenusPt5a) (gSm : R7D.Gap_Smith5a)
    (gSB : R7D.Gap_SelmerBound) (g311 : R7D.Gap_Prop311) (gWA : R7D.Gap_WeakApprox)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  undecidable_majorant gU (R8B.gap_KMM_MajorantOK_of_PR (gT gGY)) gP gSm gSB g311 gWA hA K

theorem undecidable_PR (gU : R7C.Gap_A1_SelmerUpper) (gPR : R8B.Gap_KMM_MajorantPR)
    (gP : R8SD.Gap_TYZGenusPt5a) (gSm : R7D.Gap_Smith5a)
    (gSB : R7D.Gap_SelmerBound) (g311 : R7D.Gap_Prop311) (gWA : R7D.Gap_WeakApprox)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  undecidable_majorant gU (R8B.gap_KMM_MajorantOK_of_PR gPR) gP gSm gSB g311 gWA hA K

theorem majorantPR_hyps (K : Type) [Field K] [NumberField K] (w : ℕ) {N : ℕ} (hN : N.Prime) :
    IsCoprime (1 : 𝓞 K) (primorial w : 𝓞 K) ∧
      ∃ (R : Type) (_ : CommRing R) (_ : Fintype R) (_ : DecidableEq R) (π : 𝓞 K →+* R),
        Function.Surjective π ∧ ∀ x : 𝓞 K, π x = 0 ↔ (N : 𝓞 K) ∣ x := by
  classical
  refine ⟨isCoprime_one_left, ?_⟩
  haveI := Ideal.finiteQuotientOfFreeOfNeBot _ (R8B.span_natCast_ne_bot K hN.pos)
  exact ⟨𝓞 K ⧸ Ideal.span {(N : 𝓞 K)}, inferInstance, Fintype.ofFinite _, Classical.decEq _,
    Ideal.Quotient.mk _, Ideal.Quotient.mk_surjective, fun x => by
      rw [Ideal.Quotient.eq_zero_iff_mem, Ideal.mem_span_singleton]⟩

end R8BFinal
end H10NumberFields

#print axioms H10NumberFields.R8B.gap_KMM_MajorantOK_of_PR
#print axioms H10NumberFields.R8BFinal.undecidable_PR
#print axioms H10NumberFields.R8BFinal.majorantPR_hyps
#print axioms H10NumberFields.R8BFinal.undecidable_GY
#print axioms H10NumberFields.R8B.smoothCutoff_chi
