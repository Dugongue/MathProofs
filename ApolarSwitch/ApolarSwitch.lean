import Mathlib.Algebra.Group.Prod
import Mathlib.Data.Set.Basic
import Mathlib.Algebra.Group.Equiv.Basic
import Mathlib.Tactic.Abel

/-! Integral elimination for paired derivative matrices.
The additive equivalences specialize to unimodular changes of basis
on finite free abelian groups. -/
namespace ApolarSwitch

/-- Orient a split of the edited monomial so the new letter lies
on the second side. Only the designated cuts survive. -/
theorem selectCut {V ι : Type*} {X S : Set V} (A : ι → Set V)
    (meet : ∀ i j, ∃ v, v ∈ A i ∧ v ∈ A j)
    (anti : ∀ i j, A i ⊆ A j → A i = A j) (sub : S ⊆ X) :
    ((∃ i, A i ⊆ S) ∧
      ((∃ j, A j ⊆ X \ S) ∨ (∃ j, X \ A j ⊆ X \ S))) ↔
      ∃ i, S = A i := by
  constructor
  · rintro ⟨⟨i, hi⟩, ⟨j, hj⟩ | ⟨j, hj⟩⟩
    · obtain ⟨v, hv, h⟩ := meet i j
      exact ((hj h).2 (hi hv)).elim
    · have sj : S ⊆ A j := fun v hv => Classical.byContradiction fun hn =>
        (hj ⟨sub hv, hn⟩).2 hv
      exact ⟨j, Set.Subset.antisymm sj (anti i j (hi.trans sj) ▸ hi)⟩
  · rintro ⟨i, rfl⟩
    exact ⟨⟨i, Set.Subset.refl _⟩, Or.inr ⟨i, Set.Subset.refl _⟩⟩

/-- Integral elimination of private pivots on both sides. -/
theorem eliminate {X Y Z W : Type*}
    [AddCommGroup X] [AddCommGroup Y] [AddCommGroup Z] [AddCommGroup W]
    (a : X →+ Y) (b : Z →+ Y) (c : X →+ W) (d : Z →+ W) :
    ∃ (L : (Y × X × W) ≃+ (Y × X × W)) (R : (X × Y × Z) ≃+ (X × Y × Z)),
      ∀ (x : X) (y : Y) (z : Z),
        let p := R (x, y, z)
        L (a p.1 + p.2.1 + b p.2.2, p.1, c p.1 + d p.2.2) = (y, x, d z) := by
  let L : (Y × X × W) ≃+ (Y × X × W) :=
    { toFun := fun p => (p.1 - a p.2.1, p.2.1, p.2.2 - c p.2.1)
      invFun := fun p => (p.1 + a p.2.1, p.2.1, p.2.2 + c p.2.1)
      left_inv := by intro p; simp
      right_inv := by intro p; simp
      map_add' := by intro p q; apply Prod.ext <;> simp <;> abel }
  let R : (X × Y × Z) ≃+ (X × Y × Z) :=
    { toFun := fun p => (p.1, p.2.1 - b p.2.2, p.2.2)
      invFun := fun p => (p.1, p.2.1 + b p.2.2, p.2.2)
      left_inv := by intro p; simp
      right_inv := by intro p; simp
      map_add' := by intro p q; apply Prod.ext <;> simp; abel }
  refine ⟨L, R, ?_⟩
  intro x y z
  change (a x + (y - b z) + b z - a x, x, c x + d z - c x) = (y, x, d z)
  simp [add_assoc, add_sub_cancel_left]

/-- Remove an invertible internal block, keeping its exact Schur complement. -/
theorem schur {X Y Z : Type*} [AddCommGroup X] [AddCommGroup Y] [AddCommGroup Z]
    (u : Y →+ Z) (v : X →+ Y) (B : Y ≃+ Y) :
    ∃ (L : (Z × Y) ≃+ (Z × Y)) (R : (X × Y) ≃+ (X × Y)),
      ∀ (x : X) (y : Y),
        let p := R (x, y)
        L (u p.2, v p.1 + B p.2) = (-u (B.symm (v x)), y) := by
  let L : (Z × Y) ≃+ (Z × Y) :=
    { toFun := fun p => (p.1 - u (B.symm p.2), p.2)
      invFun := fun p => (p.1 + u (B.symm p.2), p.2)
      left_inv := by intro p; simp
      right_inv := by intro p; simp
      map_add' := by intro p q; apply Prod.ext <;> simp; abel }
  let R : (X × Y) ≃+ (X × Y) :=
    { toFun := fun p => (p.1, B.symm (p.2 - v p.1))
      invFun := fun p => (p.1, B p.2 + v p.1)
      left_inv := by intro p; simp
      right_inv := by intro p; simp
      map_add' := by intro p q; apply Prod.ext <;> simp; abel }
  refine ⟨L, R, ?_⟩
  intro x y
  change (u (B.symm (y - v x)) - u (B.symm (v x + B (B.symm (y - v x)))),
    v x + B (B.symm (y - v x))) = _
  rw [B.apply_symm_apply, add_sub_cancel, map_sub, map_sub]
  simp

end ApolarSwitch
