import Mathproof.Computability.EngineCoverage
import Mathlib.Algebra.Group.Basic

/-!
# Nonadaptive recovery for translation invariant partitions

The cell at the identity of one branch controls all branches. The allowed
error set can be arbitrary and need not be a subgroup or symmetric.
-/

namespace UETranslate
open EngineCoverage

theorem branch {X Q A : Type} (read : Q → X → Bool) (cost : Q → Nat) (x : X)
    (t : Tree Q A) :
    ∃ qs : List Q, (qs.map cost).sum ≤ t.price cost ∧
      ∀ y, (∀ q ∈ qs, read q x = read q y) → t.run read x = t.run read y := by
  induction t with
  | stop a => exact ⟨[], Nat.le_refl 0, fun _ _ => rfl⟩
  | ask q l r ihl ihr =>
    cases h : read q x with
    | false =>
      obtain ⟨qs, hprice, ok⟩ := ihl
      refine ⟨q :: qs, ?_, ?_⟩
      · simp only [List.map_cons, List.sum_cons, Tree.price]
        exact Nat.add_le_add_left (Nat.le_trans hprice (Nat.le_max_left _ _)) _
      · intro y he
        have hy := (he q (by simp)).symm.trans h
        simpa [Tree.run, h, hy] using ok y (fun p hp => he p (by simp [hp]))
    | true =>
      obtain ⟨qs, hprice, ok⟩ := ihr
      refine ⟨q :: qs, ?_, ?_⟩
      · simp only [List.map_cons, List.sum_cons, Tree.price]
        exact Nat.add_le_add_left (Nat.le_trans hprice (Nat.le_max_right _ _)) _
      · intro y he
        have hy := (he q (by simp)).symm.trans h
        simpa [Tree.run, h, hy] using ok y (fun p hp => he p (by simp [hp]))

theorem exactTranslate {G Q : Type} [Group G] (read : Q → G → Bool) (cost : Q → Nat)
    (stable : ∀ q x y, read q x = read q y → read q 1 = read q (x⁻¹ * y))
    (E : G → Prop) (b : Nat) :
    Feasible read cost (fun x a => E (a⁻¹ * x)) (fun _ => True) b ↔
    ∃ (qs : List Q) (a : G), (qs.map cost).sum ≤ b ∧
      ∀ z, (∀ q ∈ qs, read q 1 = read q z) → E (a⁻¹ * z) := by
  constructor
  · intro h
    obtain ⟨t, ht, ok⟩ := (exactBudget _ _ _ _ _).mp h
    obtain ⟨qs, hq, agree⟩ := branch read cost 1 t
    refine ⟨qs, t.run read 1, Nat.le_trans hq ht, ?_⟩
    intro z hz
    rw [agree z hz]
    exact ok z trivial
  · rintro ⟨qs, a, hq, ok⟩
    have h : Feasible read cost (fun x c => E (c⁻¹ * x)) (fun _ => True)
        (qs.map cost).sum := by
      apply scan read cost _ _ qs
      intro x _
      refine ⟨x * a, ?_⟩
      intro y _ he
      simpa only [mul_inv_rev, mul_assoc] using
        ok (x⁻¹ * y) (fun q hq' => stable q x y (he q hq'))
    obtain ⟨t, ht, hw⟩ := (exactBudget _ _ _ _ _).mp h
    exact (exactBudget _ _ _ _ _).mpr ⟨t, Nat.le_trans ht hq, hw⟩

end UETranslate
