import Mathlib.Data.Finset.Card
import Mathlib.Algebra.Module.Submodule.Lattice
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Zify

open Finset
open scoped BigOperators

namespace PortfolioAlternatingAudit

private theorem pair_of_two_members {X : Type*} [DecidableEq X]
    {E : Finset X} (hE : E.card = 2) {x y : X}
    (hx : x ∈ E) (hy : y ∈ E) (hne : x ≠ y) :
    E = {x,y} := by
  symm
  apply Finset.eq_of_subset_of_card_le
  · intro z hz
    rcases Finset.mem_insert.mp hz with h | h
    · rwa [h]
    · rw [Finset.mem_singleton.mp h]
      exact hy
  · rw [hE, Finset.card_pair_eq_two_iff.mpr hne]

private theorem pair_of_member {X : Type*} [DecidableEq X]
    {E : Finset X} (hE : E.card = 2) {x : X} (hx : x ∈ E) :
    ∃ y : X, x ≠ y ∧ E = {x,y} := by
  obtain ⟨u, hu, v, hv, huv⟩ := Finset.one_lt_card.mp (by omega : 1 < E.card)
  by_cases h : x = u
  · exact ⟨v, h ▸ huv, pair_of_two_members hE hx hv (h ▸ huv)⟩
  · exact ⟨u, h, pair_of_two_members hE hx hu h⟩

/-- The determinant layout argument reduces equality to this precise statement.
Four or more distinct pairwise intersecting pairs form a star. -/
theorem common_vertex_of_intersecting_pairs {X : Type*} [DecidableEq X]
    (family : Finset (Finset X)) (large : 4 ≤ family.card)
    (size : ∀ E ∈ family, E.card = 2)
    (meet : ∀ A ∈ family, ∀ B ∈ family, ∃ x : X, x ∈ A ∧ x ∈ B) :
    ∃ x : X, ∀ A ∈ family, x ∈ A := by
  obtain ⟨A, hA, B, hB, hAB⟩ := Finset.one_lt_card.mp (by omega : 1 < family.card)
  obtain ⟨x, hxA, hxB⟩ := meet A hA B hB
  obtain ⟨a, hxa, rfl⟩ := pair_of_member (size A hA) hxA
  obtain ⟨b, hxb, rfl⟩ := pair_of_member (size B hB) hxB
  have hab : a ≠ b := by
    intro h
    exact hAB (by rw [h])
  by_cases hstar : ∀ E ∈ family, x ∈ E
  · exact ⟨x, hstar⟩
  have haway : ∀ E ∈ family, x ∉ E → E = {a,b} := by
    intro E hE hxE
    obtain ⟨u, huE, huA⟩ := meet E hE _ hA
    obtain ⟨v, hvE, hvB⟩ := meet E hE _ hB
    have hu : u = a := by
      simpa [show u ≠ x from fun h => hxE (h ▸ huE)] using huA
    have hv : v = b := by
      simpa [show v ≠ x from fun h => hxE (h ▸ hvE)] using hvB
    exact pair_of_two_members (size E hE) (hu ▸ huE) (hv ▸ hvE) hab
  push Not at hstar
  obtain ⟨C, hC, hxC⟩ := hstar
  have hC' := haway C hC hxC
  subst C
  let triangle : Finset (Finset X) := {{x,a}, {x,b}, {a,b}}
  have hsmall : family ⊆ triangle := by
    intro E hE
    by_cases hxE : x ∈ E
    · obtain ⟨w, hwE, hwC⟩ := meet E hE _ hC
      have hw : w = a ∨ w = b := by simpa using hwC
      rcases hw with rfl | rfl
      · rw [pair_of_two_members (size E hE) hxE hwE hxa]
        simp [triangle]
      · rw [pair_of_two_members (size E hE) hxE hwE hxb]
        simp [triangle]
    · rw [haway E hE hxE]
      simp [triangle]
  have hbound : triangle.card ≤ 3 := by
    dsimp [triangle]
    have houter := card_insert_le ({x,a} : Finset X) ({{x,b},{a,b}} : Finset (Finset X))
    have hinner := card_insert_le ({x,b} : Finset X) ({{a,b}} : Finset (Finset X))
    rw [card_singleton] at hinner
    omega
  have hle := (Finset.card_le_card hsmall).trans hbound
  omega

/-- Compression of incomparable subspaces strictly increases the squared
dimension potential used in the alternating slice-rank flag argument. -/
theorem compression_increases_dimension_potential {K V : Type*}
    [Field K] [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    (A B : Submodule K V)
    (hA : Module.finrank K ↥(A ⊓ B) < Module.finrank K A)
    (hB : Module.finrank K ↥(A ⊓ B) < Module.finrank K B) :
    Module.finrank K A ^ 2 + Module.finrank K B ^ 2 <
      Module.finrank K ↥(A ⊔ B) ^ 2 + Module.finrank K ↥(A ⊓ B) ^ 2 := by
  have hdim := Submodule.finrank_sup_add_finrank_inf_eq A B
  zify at hA hB hdim ⊢
  have hp := mul_pos (sub_pos.mpr hA) (sub_pos.mpr hB)
  have hsup : (Module.finrank K ↥(A ⊔ B) : ℤ) =
      (Module.finrank K A : ℤ) + (Module.finrank K B : ℤ) -
      (Module.finrank K ↥(A ⊓ B) : ℤ) := by omega
  rw [hsup]
  nlinarith only [hp]

end PortfolioAlternatingAudit