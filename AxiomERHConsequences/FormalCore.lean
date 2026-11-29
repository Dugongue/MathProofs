import Mathlib.Order.Basic

theorem lower_profiles_separated_iff_all_observed {α : Type*} [PartialOrder α] (observed : α → Prop) :
    (∀ (P Q : α → Prop),
      (∀ a b, a ≤ b → P b → P a) →
      (∀ a b, a ≤ b → Q b → Q a) →
      (∀ a, observed a → (P a ↔ Q a)) →
      ∀ a, P a ↔ Q a) ↔ ∀ a, observed a := by
  classical
  constructor
  · intro separate x
    by_contra hx
    have eqEverywhere := separate (fun y => y ≤ x) (fun y => y < x)
      (fun _ _ hab hbx => hab.trans hbx)
      (fun _ _ hab hbx => lt_of_le_of_lt hab hbx)
      (fun y hy => ⟨fun hyx => lt_of_le_of_ne hyx (fun h => hx (h ▸ hy)), le_of_lt⟩)
    exact (lt_irrefl x) ((eqEverywhere x).mp le_rfl)
  · intro hall P Q _ _ agree a
    exact agree a (hall a)
