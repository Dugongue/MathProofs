import Mathlib.Logic.Relation

namespace ManinREquivalence

/-- Each related pair gives one edge from the left copy to the right copy. -/
def bipartiteEdge {α : Type*} (r : α → α → Prop) (x y : Bool × α) : Prop :=
  x.1 = false ∧ y.1 = true ∧ r x.2 y.2

/-- Equivalence closure on one side recovers the original equivalence relation. -/
theorem left_copy_iff {α : Type*} {r : α → α → Prop} (hr : Equivalence r) (a b : α) :
    Relation.EqvGen (bipartiteEdge r) (false, a) (false, b) ↔ r a b := by
  have forward {u v : Bool × α} :
      Relation.EqvGen (bipartiteEdge r) u v → r u.2 v.2 := by
    intro h
    induction h with
    | rel _ _ h => exact h.2.2
    | refl _ => exact hr.refl _
    | symm _ _ _ ih => exact hr.symm ih
    | trans _ _ _ _ _ ih₁ ih₂ => exact hr.trans ih₁ ih₂
  refine ⟨forward, ?_⟩
  intro hab
  have hleft : Relation.EqvGen (bipartiteEdge r) (false, a) (true, b) :=
    Relation.EqvGen.rel _ _ ⟨rfl, rfl, hab⟩
  have hdiag : Relation.EqvGen (bipartiteEdge r) (false, b) (true, b) :=
    Relation.EqvGen.rel _ _ ⟨rfl, rfl, hr.refl b⟩
  exact Relation.EqvGen.trans _ _ _ hleft (Relation.EqvGen.symm _ _ hdiag)

end ManinREquivalence

#print axioms ManinREquivalence.left_copy_iff
