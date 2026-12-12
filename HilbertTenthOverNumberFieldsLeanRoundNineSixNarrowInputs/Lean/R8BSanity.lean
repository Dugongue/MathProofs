import Mathproof.H10NumberFields.R7BCond63
import Mathproof.H10NumberFields.R8BLift

/-!
# non-vacuity checks

* `exists_quotient_model`: the ring data required by `Gap_KMM_MajorantOK` exist for every `N ≥ 1`
  (`R = 𝓞_K / N`, finite, `π` the quotient map with kernel `N 𝓞_K`); together with
  `isShapePseudorandom_one` (`ν = 1` satisfies the linear forms condition for every `η ≥ 0`), the
  structural clauses of the majorant input are jointly satisfiable.
* `cond63_two_forms`: the two-form question left open in R7-B — condition (6.3) of [KMMSY,
  Thm 6.2] (`R7B.Cond63`, the hypothesis of `R7B.Gap_KMM_GY`) holds for two forms
  `ℤ^{n+n} → 𝓞_K` (the two coordinate halves), so `Gap_KMM_GY` is not vacuous for `m = 2`.
  (As R7-B noted, `t > n` is needed: with `t = n` both kernels are `0`.)
-/

set_option autoImplicit false

noncomputable section

namespace H10NumberFields
namespace R8B

open NumberField

variable (K : Type) [Field K] [NumberField K]

theorem exists_quotient_model {N : ℕ} (hN : 0 < N) :
    ∃ (R : Type) (_ : CommRing R) (_ : Fintype R) (π : 𝓞 K →+* R),
      ∀ x : 𝓞 K, π x = 0 ↔ (N : 𝓞 K) ∣ x := by
  have hI : Ideal.span {(N : 𝓞 K)} ≠ ⊥ := by
    rw [Ne, Ideal.span_singleton_eq_bot]
    exact_mod_cast hN.ne'
  haveI := Ideal.finiteQuotientOfFreeOfNeBot _ hI
  exact ⟨𝓞 K ⧸ Ideal.span {(N : 𝓞 K)}, inferInstance, Fintype.ofFinite _,
    Ideal.Quotient.mk (Ideal.span {(N : 𝓞 K)}), fun x => by
      rw [Ideal.Quotient.eq_zero_iff_mem, Ideal.mem_span_singleton]⟩

/-- The number of basis vectors. -/
abbrev nB : ℕ := Fintype.card (Module.Free.ChooseBasisIndex ℤ (𝓞 K))

/-- The form reading the first half of the coordinates. -/
def formLeft : (Fin (nB K + nB K) → ℤ) →+ 𝓞 K :=
  (R7B.coordForm K).comp (LinearMap.funLeft ℤ ℤ (Fin.castAdd (nB K))).toAddMonoidHom

/-- The form reading the second half of the coordinates. -/
def formRight : (Fin (nB K + nB K) → ℤ) →+ 𝓞 K :=
  (R7B.coordForm K).comp (LinearMap.funLeft ℤ ℤ (Fin.natAdd (nB K))).toAddMonoidHom

theorem formLeft_append (u v : Fin (nB K) → ℤ) :
    formLeft K (Fin.append u v) = R7B.coordForm K u := by
  simp only [formLeft, AddMonoidHom.comp_apply, LinearMap.toAddMonoidHom_coe,
    LinearMap.funLeft_apply]
  congr 1
  funext i
  exact Fin.append_left u v i

theorem formRight_append (u v : Fin (nB K) → ℤ) :
    formRight K (Fin.append u v) = R7B.coordForm K v := by
  simp only [formRight, AddMonoidHom.comp_apply, LinearMap.toAddMonoidHom_coe,
    LinearMap.funLeft_apply]
  congr 1
  funext i
  exact Fin.append_right u v i

theorem coordForm_one : R7B.coordForm K ((R7B.finBasis K).equivFun 1) = 1 :=
  (R7B.finBasis K).equivFun.symm_apply_apply 1

theorem coordForm_zero : R7B.coordForm K 0 = 0 := map_zero _

theorem finite_coker_of_surjective (ψ : (Fin (nB K + nB K) → ℤ) →+ 𝓞 K)
    (hψ : Function.Surjective ψ) : Finite (𝓞 K ⧸ ψ.range) := by
  have : Subsingleton (𝓞 K ⧸ ψ.range) := by
    refine ⟨fun a b => ?_⟩
    induction a using QuotientAddGroup.induction_on with
    | H a =>
      induction b using QuotientAddGroup.induction_on with
      | H b =>
        obtain ⟨x, hx⟩ := hψ (-a + b)
        exact (QuotientAddGroup.eq).2 ⟨x, hx⟩
  exact Finite.of_subsingleton

/-- **Condition (6.3) for two forms** (`t = 2n`). -/
theorem cond63_two_forms : R7B.Cond63 K ![formLeft K, formRight K] := by
  set e := (R7B.finBasis K).equivFun 1 with he
  refine ⟨fun j => ?_, fun i j hij => ?_⟩
  · apply finite_coker_of_surjective
    intro y
    obtain ⟨u, hu⟩ := R7B.coordForm_surjective K y
    fin_cases j
    · exact ⟨Fin.append u 0, by simpa [formLeft_append] using hu⟩
    · exact ⟨Fin.append 0 u, by simpa [formRight_append] using hu⟩
  · fin_cases i <;> fin_cases j
    · rfl
    · exfalso
      have h0 : Fin.append e 0 ∈ (formLeft K).ker := by
        apply hij
        simp [AddMonoidHom.mem_ker, formRight_append, coordForm_zero]
      rw [AddMonoidHom.mem_ker, formLeft_append, coordForm_one] at h0
      exact one_ne_zero h0
    · exfalso
      have h0 : Fin.append 0 e ∈ (formRight K).ker := by
        apply hij
        simp [AddMonoidHom.mem_ker, formLeft_append, coordForm_zero]
      rw [AddMonoidHom.mem_ker, formRight_append, coordForm_one] at h0
      exact one_ne_zero h0
    · rfl

end R8B
end H10NumberFields

#print axioms H10NumberFields.R8B.exists_quotient_model
#print axioms H10NumberFields.R8B.cond63_two_forms
