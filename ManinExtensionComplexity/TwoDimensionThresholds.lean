import Mathlib.Data.ZMod.Basic

/-! Finite-field semantics for the two blocks of marked spheres. -/

namespace TwoDimensionThresholds

inductive Gate (Wire : Type) where
  | and (left right output : Wire)
  | xor (left right output : Wire)
  | not (input output : Wire)
  | assertOne (wire : Wire)

/-- The required value of the output wire at each Boolean gate. -/
def Gate.Holds {Wire : Type} (value : Wire → ZMod 2) : Gate Wire → Prop
  | .and i j k => value k = value i * value j
  | .xor i j k => value k = value i + value j
  | .not i k => value k = 1 - value i
  | .assertOne k => value k = 1

/-- Value of the bracket sum for the gate, with separate left and right labels. -/
def Gate.relation {Wire : Type} (left right : Wire → ZMod 2) : Gate Wire → ZMod 2
  | .and i j k => left i * right j + left k
  | .xor i j k => left i + left j + left k
  | .not i k => left i + left k + 1
  | .assertOne k => left k + 1

theorem pairing_agreement (a b : ZMod 2) : a + b = 0 ↔ a = b := by
  rw [add_eq_zero_iff_eq_neg, ZMod.neg_eq_self_mod_two]

theorem relation_iff_gate {Wire : Type} (left right : Wire → ZMod 2)
    (agree : ∀ i, left i = right i) (gate : Gate Wire) :
    gate.relation left right = 0 ↔ gate.Holds left := by
  cases gate with
  | and i j k =>
      rw [Gate.relation, ← agree j, pairing_agreement, Gate.Holds, eq_comm]
  | xor i j k =>
      rw [Gate.relation, pairing_agreement, Gate.Holds, eq_comm]
  | not i k =>
      rw [Gate.relation, pairing_agreement, Gate.Holds, eq_sub_iff_add_eq, add_comm]
  | assertOne k =>
      rw [Gate.relation, pairing_agreement, Gate.Holds]

/-- A full list of bracket constraints is feasible exactly when the circuit is. -/
theorem split_constraints_iff {Wire : Type} (gates : List (Gate Wire)) :
    (∃ left right : Wire → ZMod 2,
      (∀ i, left i + right i = 0) ∧ ∀ gate ∈ gates, gate.relation left right = 0) ↔
    (∃ value : Wire → ZMod 2, ∀ gate ∈ gates, gate.Holds value) := by
  constructor
  · rintro ⟨left, right, agree, constraints⟩
    refine ⟨left, ?_⟩
    intro gate member
    exact (relation_iff_gate left right (fun i => (pairing_agreement _ _).mp (agree i)) gate).mp
      (constraints gate member)
  · rintro ⟨value, holds⟩
    refine ⟨value, value, fun i => (pairing_agreement _ _).mpr rfl, ?_⟩
    intro gate member
    exact (relation_iff_gate value value (fun _ => rfl) gate).mpr (holds gate member)

end TwoDimensionThresholds
