import Mathproof.H10NumberFields.R7BKMM

/-!
# `Cond63` (condition (6.3) of [KMMSY, Thm 6.2]) is inhabited

The coordinate map `ℤ^n → O_K`, `a ↦ Σ a_i ω_i` of an integral basis, is surjective (trivial
cokernel), and for a single form the kernel condition is vacuous (`i = j` in `Fin 1`).
-/

set_option autoImplicit false

noncomputable section

namespace H10NumberFields
namespace R7B

open NumberField

variable (K : Type) [Field K] [NumberField K]

/-- The integral basis reindexed by `Fin n`. -/
def finBasis : Module.Basis (Fin (Fintype.card (Module.Free.ChooseBasisIndex ℤ (𝓞 K)))) ℤ (𝓞 K) :=
  (RingOfIntegers.basis K).reindex (Fintype.equivFin _)

/-- `a ↦ Σ a_i ω_i`. -/
def coordForm : (Fin (Fintype.card (Module.Free.ChooseBasisIndex ℤ (𝓞 K))) → ℤ) →+ 𝓞 K :=
  (finBasis K).equivFun.symm.toLinearMap.toAddMonoidHom

theorem coordForm_surjective : Function.Surjective (coordForm K) :=
  (finBasis K).equivFun.symm.surjective

/-- **`Cond63` is inhabited** (one surjective form). -/
theorem cond63_inhabited :
    Cond63 K (fun _ : Fin 1 => coordForm K) := by
  refine ⟨fun _ => ?_, fun i j _ => Subsingleton.elim i j⟩
  have : Subsingleton (𝓞 K ⧸ (coordForm K).range) := by
    refine ⟨fun a b => ?_⟩
    induction a using QuotientAddGroup.induction_on with
    | H a =>
      induction b using QuotientAddGroup.induction_on with
      | H b =>
        obtain ⟨x, hx⟩ := coordForm_surjective K (-a + b)
        exact (QuotientAddGroup.eq).2 ⟨x, hx⟩
  exact Finite.of_subsingleton

end R7B
end H10NumberFields

#print axioms H10NumberFields.R7B.cond63_inhabited
