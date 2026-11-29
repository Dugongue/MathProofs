import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Group.Basic
import Mathlib.Order.Preorder.Finite

open scoped BigOperators

namespace PartitionCertificate

variable {P R : Type*} [Fintype P] [PartialOrder P] [AddCommGroup R]

noncomputable def zetaSum (f : P → R) (x : P) : R := by
  classical
  exact ∑ y, if x ≤ y then f y else 0

/-- The coarsening coefficient tests determine the weights uniquely on any finite poset. -/
theorem zetaSum_injective : Function.Injective (zetaSum (P := P) (R := R)) := by
  classical
  intro f g h
  by_contra hfg
  have hne : ∃ y, f y ≠ g y := by
    by_contra! hh
    exact hfg (funext hh)
  let s := (Finset.univ : Finset P).filter (fun y => f y ≠ g y)
  obtain ⟨x, hx⟩ := s.exists_maximal (by
    obtain ⟨y, hy⟩ := hne
    exact ⟨y, by simp [s, hy]⟩)
  have hxne : f x ≠ g x := (Finset.mem_filter.mp hx.1).2
  have hsum : (∑ y, ((if x ≤ y then f y else 0) - (if x ≤ y then g y else 0))) = 0 := by
    rw [Finset.sum_sub_distrib]
    exact sub_eq_zero.mpr (congrFun h x)
  rw [Finset.sum_eq_single x] at hsum
  · simp only [le_refl, if_true, sub_eq_zero] at hsum
    exact hxne hsum
  · intro y _ hyx
    by_cases hxy : x ≤ y
    · have heq : f y = g y := by
        by_contra hy
        have hys : y ∈ s := by simp [s, hy]
        exact hx.not_gt hys (lt_of_le_of_ne hxy hyx.symm)
      simp [hxy, heq]
    · simp [hxy]
  · simp

end PartitionCertificate
