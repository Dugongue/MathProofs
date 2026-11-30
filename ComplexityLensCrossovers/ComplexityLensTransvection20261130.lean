import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Algebra.Group.Prod

namespace ComplexityLens

/-- Pointwise trivial transvection cocycles are precisely additive maps with
values in the corresponding operator images. This lemma uses additive groups;
the prime-field linearity in the application follows from additivity. -/
theorem locally_trivial_transvection_cocycle_iff
    {E U X : Type*} [AddGroup E] [AddGroup U] [AddGroup X]
    (step : E → X → U) (hzero : ∀ a, step a 0 = 0)
    (z : E → U × X) :
    ((∀ a b, z (a + b) =
        z a + ((z b).1 + step a (z b).2, (z b).2)) ∧
      (∀ a, ∃ x, z a = (step a x, 0))) ↔
      ∃ f : E →+ U, (∀ a, z a = (f a, 0)) ∧
        (∀ a, ∃ x, f a = step a x) := by
  constructor
  · rintro ⟨hc, hl⟩
    have hz : ∀ a, (z a).2 = 0 := by
      intro a
      obtain ⟨x, hx⟩ := hl a
      rw [hx]
    have hadd : ∀ a b, (z (a + b)).1 = (z a).1 + (z b).1 := by
      intro a b
      have h := congrArg Prod.fst (hc a b)
      change (z (a + b)).1 = (z a).1 + ((z b).1 + step a (z b).2) at h
      simpa only [hz, hzero, add_zero] using h
    let f : E →+ U :=
      { toFun := fun a => (z a).1
        map_zero' := by
          have h := hadd 0 0
          rw [zero_add] at h
          exact add_left_cancel (show (z 0).1 + (z 0).1 = (z 0).1 + 0 by rw [add_zero]; exact h.symm)
        map_add' := hadd }
    refine ⟨f, ?_, ?_⟩
    · intro a
      exact Prod.ext rfl (hz a)
    · intro a
      obtain ⟨x, hx⟩ := hl a
      exact ⟨x, congrArg Prod.fst hx⟩
  · rintro ⟨f, hf, hl⟩
    constructor
    · intro a b
      rw [hf (a + b), hf a, hf b]
      simp only [map_add, hzero, add_zero, Prod.mk_add_mk]
    · intro a
      obtain ⟨x, hx⟩ := hl a
      exact ⟨x, by rw [hf a, hx]⟩

end ComplexityLens

#print axioms ComplexityLens.locally_trivial_transvection_cocycle_iff
