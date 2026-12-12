import Mathproof.H10NumberFields.R2CExpDioph
import Mathproof.H10NumberFields.R2CIntDioph
import Mathproof.H10NumberFields.R2CFormalGroup
import Mathproof.H10NumberFields.R2DProp313

/-!
# Proposition 4.2 from three classical inputs

`gap_prop42_of_core gD gR gF : L4.Gap_Prop42` where the only remaining inputs are
* `Gap_Prop42_Denef` — Denef [Den75]: `ℤ` is Diophantine in `ℤ[ζ₃]` (through the ring model);
* `Gap_Prop42_Rumely` — Rumely [Rum80, §3]: valuation rings of number fields are Diophantine;
* `Gap_Prop42_FormalGroupCore` — the formal group of `E_a` at a good place.

DPRM for `e = pᵐ` is proved (Mathlib `Dioph.pow_dioph`), the ring-model compilation is proved,
and the torsion facts are proved.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R2C

open NumberField IsDedekindDomain MvPolynomial

/-- R2-D's `Gap_Rumely` (in `IsDiophantine`/`ord` form) implies R2-C's (in `DiophPred`/valuation
form): the two Rumely gaps of round 2 are one gap. -/
theorem gap_prop42_rumely_of_R2D (g : R2D.Gap_Rumely) : Gap_Prop42_Rumely := by
  intro M _ _ w
  obtain ⟨m, k, p, hS⟩ := g M w
  refine ⟨Fin k, Fin m, inferInstance, inferInstance,
    fun i => rename (Sum.map (fun _ => ()) id) (p i), fun x => ?_⟩
  have hmem : (w.valuation M (x ()) ≤ 1) ↔
      (fun _ : Fin 1 => x ()) ∈ {x : Fin 1 → M | 0 ≤ ord M w (x 0)} := by
    show _ ↔ 0 ≤ ord M w (x ())
    unfold ord
    by_cases hx : w.valuation M (x ()) = 0
    · rw [hx, WithZero.log_zero]; simp
    · rw [neg_nonneg, ← WithZero.log_one, WithZero.log_le_log hx one_ne_zero]
  beta_reduce
  rw [hmem, hS]
  simp only [Set.mem_setOf_eq, eval_rename]
  refine exists_congr fun y => forall_congr' fun i => ?_
  have : (Sum.elim x y ∘ Sum.map (fun _ : Fin 1 => ()) id) = Sum.elim (fun _ => x ()) y := by
    funext s; rcases s with s | s <;> rfl
  rw [this]

/-- **Proposition 4.2** (arXiv 2612.08971) from Denef, Rumely and the formal group. -/
theorem gap_prop42_of_core (gD : Gap_Prop42_Denef) (gR : Gap_Prop42_Rumely)
    (gF : Gap_Prop42_FormalGroupCore) : L4.Gap_Prop42 :=
  gap_prop42_of_subgaps (gap_prop42_intDioph_of_denef gD) gap_prop42_expDioph_proved gR
    (gap_prop42_formalGroup_of_core gF)

/-- The final theorem with R2-A's two proofs and Proposition 4.2 reduced to its three classical
inputs. Remaining hypotheses: `Gap_Prop313` (L3), `Gap_NeronTateLower` (R2-B), and the three
Prop 4.2 sub-gaps. -/
theorem undecidable_R2C (g313 : Gap_Prop313) (gN : L4.Gap_NeronTateLower)
    (gD : Gap_Prop42_Denef) (gR : Gap_Prop42_Rumely) (gF : Gap_Prop42_FormalGroupCore)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  undecidable_of_gaps g313 R2A.gap_multipleCoordsDioph_proved R2A.gap_heightBasis_proved gN
    (gap_prop42_of_core gD gR gF) hA K

/-- Proposition 4.2 with the Rumely input shared with R2-D. -/
theorem gap_prop42_of_denef_R2DRumely_fg (gD : Gap_Prop42_Denef) (gR : R2D.Gap_Rumely)
    (gF : Gap_Prop42_FormalGroupCore) : L4.Gap_Prop42 :=
  gap_prop42_of_core gD (gap_prop42_rumely_of_R2D gR) gF

#print axioms gap_prop42_rumely_of_R2D
#print axioms gap_prop42_of_denef_R2DRumely_fg
#print axioms gap_prop42_of_core
#print axioms undecidable_R2C

end R2C
end H10NumberFields
