import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Data.Finset.Card

namespace MarkedGroup

variable {G : Type*} [AddGroup G]

/-- Among the first card(S)+1 natural multiples of an infinite-order point,
one lies outside the marked set. -/
theorem exists_bounded_unmarked_multiple (S : Finset G) (P : G)
    (hP : ¬ IsOfFinAddOrder P) : ∃ n : ℕ, n ≤ S.card ∧ n • P ∉ S := by
  classical
  by_contra! h
  have hmap : Set.MapsTo (fun n : ℕ => n • P)
      (↑(Finset.range (S.card+1)) : Set ℕ) (↑S : Set G) := by
    intro n hn
    exact h n (Nat.lt_succ_iff.mp (Finset.mem_range.mp hn))
  have hi : Function.Injective (fun n : ℕ => n • P) :=
    injective_nsmul_iff_not_isOfFinAddOrder.mpr hP
  have hbad := Finset.card_le_card_of_injOn _ hmap hi.injOn
  simp at hbad

/-- If the origin and the infinite-order point itself are marked, the
search may start at two and end at the number of marks. -/
theorem exists_bounded_unmarked_multiple_from_two (S : Finset G) (P : G)
    (hO : 0 ∈ S) (hmark : P ∈ S) (hP : ¬ IsOfFinAddOrder P) :
    ∃ n : ℕ, 2 ≤ n ∧ n ≤ S.card ∧ n • P ∉ S := by
  obtain ⟨n,hn,hu⟩ := exists_bounded_unmarked_multiple S P hP
  refine ⟨n,?_,hn,hu⟩
  cases n with
  | zero => simp [hO] at hu
  | succ n =>
    cases n with
    | zero => simp [hmark] at hu
    | succ n => exact Nat.succ_le_succ (Nat.succ_le_succ (Nat.zero_le n))

/-- Finite marking leaves a point precisely when it misses a torsion point
or the group contains an infinite-order point anywhere. -/
theorem unmarked_iff_torsion_outside_or_infinite_order (S : Finset G) :
    (∃ Q : G, Q ∉ S) ↔
    (∃ Q : G, IsOfFinAddOrder Q ∧ Q ∉ S) ∨ (∃ P : G, ¬ IsOfFinAddOrder P) := by
  constructor
  · rintro ⟨Q,hQ⟩
    by_cases h : IsOfFinAddOrder Q
    · exact Or.inl ⟨Q,h,hQ⟩
    · exact Or.inr ⟨Q,h⟩
  · rintro (⟨Q,_,hQ⟩ | ⟨P,hP⟩)
    · exact ⟨Q,hQ⟩
    · obtain ⟨n,_,hn⟩ := exists_bounded_unmarked_multiple S P hP
      exact ⟨n • P,hn⟩

/-- When the marked set contains every torsion point, existence outside
it is equivalent to the existence of an infinite-order element. -/
theorem unmarked_iff_infinite_order (S : Finset G)
    (hcov : ∀ P : G, IsOfFinAddOrder P → P ∈ S) :
    (∃ Q : G, Q ∉ S) ↔ ∃ P : G, ¬ IsOfFinAddOrder P := by
  rw [unmarked_iff_torsion_outside_or_infinite_order S]
  exact or_iff_right (by rintro ⟨Q,hQ,hu⟩; exact hu (hcov Q hQ))

end MarkedGroup