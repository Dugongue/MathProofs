import ConstantLeaf

/-!
# Non-singleton series classes under a mark-or-leaf cover

For example, a paired representation in full-row-rank identity-column
normal form is covered by its original pair marks and its identity leaves.
Every series class in a saturation then contains at least two vertices.
-/

open Finset Matrix

namespace MatchingRank

variable {n F : Type*} [Fintype n] [DecidableEq n] [Field F]

/-- An original marked pair, or a nonzero constant leaf and its neighbor,
supplies a second member of a saturated series class. -/
theorem series_class_card_ge_two_of_mark_or_leaf_cover
    (A : Matrix n n F) (hd : ∀ i, A i i = 0) (hs : ∀ i j, A i j = -A j i)
    (E S : Finset (n × n)) (hsub : E ⊆ S)
    (hn : ∀ a, kernelCoordinate (mixedFractionMatrix A S.toList) a ≠ 0)
    (hmark : ∀ a b : n, a ≠ b →
      ((a,b) ∈ S ↔
        Quotient.mk (kernelSeriesSetoid (mixedFractionMatrix A S.toList)) a =
        Quotient.mk (kernelSeriesSetoid (mixedFractionMatrix A S.toList)) b))
    (hcover : ∀ a : n, ∃ b : n, a ≠ b ∧
      ((a,b) ∈ E ∨ (b,a) ∈ E ∨ (A a b ≠ 0 ∧ ∀ z : n, z ≠ a → A b z = 0)))
    (x : n) (X : Finset n)
    (hX : ∀ a, a ∈ X ↔ Quotient.mk (kernelSeriesSetoid (mixedFractionMatrix A S.toList)) a =
      Quotient.mk (kernelSeriesSetoid (mixedFractionMatrix A S.toList)) x) :
    2 ≤ X.card := by
  obtain ⟨b,hxb,hb⟩ := hcover x
  let G := mixedFractionMatrix A S.toList
  have hG0 (a : n) : G a a = 0 := by
    change algebraMap _ _ (mixedEdgeMatrix A S.toList a a) = 0
    rw [mixedEdgeMatrix_diag A hd S.toList a,map_zero]
  have hbx : Quotient.mk (kernelSeriesSetoid G) b = Quotient.mk (kernelSeriesSetoid G) x := by
    rcases hb with h | h | ⟨h,hrow⟩
    · exact ((hmark x b hxb).mp (hsub h)).symm
    · exact (hmark b x hxb.symm).mp (hsub h)
    · have hr := principal_rank_drop_of_constant_leaf A hd hs S.toList x b hxb hrow h
      obtain ⟨c,hc⟩ := (kernel_coordinates_proportional_iff_principal_drop G hG0
        (mixed_fraction_matrix_skew A hs S.toList) hxb (hn x)).mpr hr
      have hc₀ : c ≠ 0 := by
        intro hz
        rw [hz,zero_smul] at hc
        exact hn b hc
      exact (Quotient.sound (s := kernelSeriesSetoid G) ⟨c,hc₀,hc⟩).symm
  have hpair : ({x,b} : Finset n) ⊆ X := by
    intro a ha
    rcases Finset.mem_insert.mp ha with (hx | hb)
    · rw [hx]
      exact (hX x).mpr rfl
    · rw [Finset.mem_singleton.mp hb]
      exact (hX b).mpr hbx
  simpa only [Finset.card_pair hxb] using Finset.card_le_card hpair

end MatchingRank
