import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Card

namespace ComplexityLens

/-- A four-coordinate word at each site. The two differences recover the
input and output ports, independently of the first coordinate. -/
def framedWord {I A : Type*} [Add A]
    (f : (I → A) → (I → A)) (x u : I → A) : I → A × A × A × A :=
  fun i => (x i, x i + u i, x i + f u i, (x i + u i) + f u i)

/-- A word lies in the second framed code exactly when its two-port data
agree in both charts. The ambient coordinate identifications are fixed. -/
theorem framedWord_mem_range_iff {I A : Type*} [AddLeftCancelSemigroup A]
    (f g : (I → A) → (I → A)) (x u : I → A) :
    framedWord f x u ∈ Set.range (fun p : (I → A) × (I → A) =>
      framedWord g p.1 p.2) ↔ f u = g u := by
  constructor
  · rintro ⟨⟨y, v⟩, h⟩
    have hy : y = x := by
      funext i
      exact congrArg (fun w : I → A × A × A × A => (w i).1) h
    subst y
    have hv : v = u := by
      funext i
      apply add_left_cancel (a := x i)
      exact congrArg (fun w : I → A × A × A × A => (w i).2.1) h
    subst v
    funext i
    symm
    apply add_left_cancel (a := x i)
    exact congrArg (fun w : I → A × A × A × A => (w i).2.2.1) h
  · intro h
    refine ⟨(x, u), ?_⟩
    funext i
    have hi := congrFun h i
    simp only [framedWord, hi]

/-- Sitewise norm costs add, even when several coordinates contribute
cost in the same site. -/
theorem cost_ge_twice_active_sites {I : Type*} [DecidableEq I]
    (sites active : Finset I) (w : I → ℕ) (hsub : active ⊆ sites)
    (hw : ∀ i ∈ active, 2 ≤ w i) :
    2 * active.card ≤ sites.sum w := by
  calc
    2 * active.card = active.sum (fun _ => (2 : ℕ)) := by
      simp [Nat.mul_comm]
    _ ≤ active.sum w := Finset.sum_le_sum hw
    _ ≤ sites.sum w := Finset.sum_le_sum_of_subset_of_nonneg hsub (by
      intro i hi hni
      exact Nat.zero_le _)

end ComplexityLens

#print axioms ComplexityLens.framedWord_mem_range_iff
#print axioms ComplexityLens.cost_ge_twice_active_sites
