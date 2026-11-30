import Mathlib.Data.Finset.Card

/-!
The support loss in one Cartesian block is absorbed by support already
present outside the block. This lemma checks the finite-set counting step.
-/

namespace ComplexityLensHighDistanceGI

theorem supportAccount {α : Type*} [DecidableEq α]
    (input before after perturbation : Finset α) (outside : ℕ)
    (hchange : before ⊆ after ∪ perturbation)
    (houtside : perturbation.card ≤ outside) :
    (input ∪ before).card ≤ (input ∪ after).card + outside := by
  calc
    (input ∪ before).card ≤ ((input ∪ after) ∪ perturbation).card := by
      apply Finset.card_le_card
      intro i hi
      simp only [Finset.mem_union] at hi ⊢
      rcases hi with hi | hi
      · exact Or.inl (Or.inl hi)
      · have hin := hchange hi
        rw [Finset.mem_union] at hin
        exact hin.elim (fun ha => Or.inl (Or.inr ha)) Or.inr
    _ ≤ (input ∪ after).card + perturbation.card := Finset.card_union_le _ _
    _ ≤ (input ∪ after).card + outside := Nat.add_le_add_left houtside _

end ComplexityLensHighDistanceGI
