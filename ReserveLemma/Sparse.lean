import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Max

namespace Reserve
open Finset

/-- Some state has its steps supported on coordinates whose directed
girths multiply to at most the set size. -/
theorem sparse_state {ι α β : Type} (I : Finset ι)
    (p : ι → ℕ) (view : ι → α → β) (arc : ι → β → β → Prop)
    (step : ι → α → α → Prop)
    (girth : ∀ i (T : Finset β), T.Nonempty →
      (∀ a ∈ T, ∃ b ∈ T, arc i a b) → p i ≤ T.card)
    (progress : ∀ i x y, step i x y → arc i (view i x) (view i y))
    (locality : ∀ i j x y, i ≠ j → step j x y → view i y = view i x)
    (R : Finset α) (hr : R.Nonempty) :
    ∃ x ∈ R, ∃ J : Finset ι, J ⊆ I ∧ (∏ j ∈ J, p j) ≤ R.card ∧
      ∀ j ∈ I, ∀ y ∈ R, step j x y → j ∈ J := by
  classical
  induction I using Finset.induction_on generalizing R with
  | empty =>
    obtain ⟨x,hx⟩ := hr
    exact ⟨x,hx,∅,Subset.rfl,by simpa using card_pos.mpr (show R.Nonempty from ⟨x,hx⟩),
      by simp⟩
  | @insert i I hi ih =>
    let T := R.image (view i)
    let F := fun a => R.filter (fun x => view i x = a)
    have ht : T.Nonempty := hr.image _
    have fn : ∀ a ∈ T, (F a).Nonempty := by
      intro a ha
      obtain ⟨x,hx,he⟩ := mem_image.mp ha
      exact ⟨x,mem_filter.mpr ⟨hx,he⟩⟩
    have cut : ∃ a ∈ T, p i * (F a).card ≤ R.card ∨
        ∀ b ∈ T, ¬ arc i a b := by
      by_cases h : ∀ a ∈ T, ∃ b ∈ T, arc i a b
      · obtain ⟨a,ha,hm⟩ := T.exists_min_image (fun a => (F a).card) ht
        refine ⟨a,ha,Or.inl ?_⟩
        calc
          _ ≤ T.card * (F a).card := Nat.mul_le_mul_right _ (girth i T ht h)
          _ = ∑ _b ∈ T, (F a).card := by simp
          _ ≤ ∑ b ∈ T, (F b).card := Finset.sum_le_sum hm
          _ = R.card := (card_eq_sum_card_fiberwise (f := view i)
            (s := R) (t := T) (fun x hx => mem_image_of_mem _ hx)).symm
      · push Not at h
        obtain ⟨a,ha,he⟩ := h
        exact ⟨a,ha,Or.inr he⟩
    obtain ⟨a,ha,caseA⟩ := cut
    obtain ⟨x,hx,J,hJ,hs,he⟩ := ih (F a) (fn a ha)
    obtain ⟨hxr,hxa⟩ := mem_filter.mp hx
    have old : ∀ j ∈ I, ∀ y ∈ R, step j x y → j ∈ J := by
      intro j hj y hy hyx
      have hij : i ≠ j := fun h => hi (h ▸ hj)
      exact he j hj y (mem_filter.mpr ⟨hy,(locality i j x y hij hyx).trans hxa⟩) hyx
    refine ⟨x,hxr,?_⟩
    rcases caseA with h | h
    · refine ⟨insert i J,insert_subset_insert i hJ,?_,?_⟩
      · rw [prod_insert (fun hij => hi (hJ hij))]
        exact (Nat.mul_le_mul_left _ hs).trans h
      · intro j hj y hy hyx
        rcases mem_insert.mp hj with rfl | hj
        · exact mem_insert_self _ _
        · exact mem_insert_of_mem (old j hj y hy hyx)
    · refine ⟨J,hJ.trans (subset_insert _ _),hs.trans (card_le_card (filter_subset _ _)),?_⟩
      intro j hj y hy hyx
      rcases mem_insert.mp hj with rfl | hj
      · exact False.elim (h _ (mem_image_of_mem _ hy) (hxa ▸ progress _ _ _ hyx))
      · exact old j hj y hy hyx

end Reserve
