import Mathlib.Algebra.Ring.Equiv
import Mathlib.Data.Finite.Card

/-!
# The centralizer obstruction at finite width

In the matrix application the automorphism is conjugation by a change of basis.
The argument only needs a finite ring and inclusion of centralizers.
-/

namespace IndexWidth

theorem centralizer_backwards {R : Type*} [Ring R] [Finite R]
    (f : R ≃+* R) (x a : R) (hx : f x = x * x)
    (ha : a * (x * x) = (x * x) * a) : a * x = x * a := by
  let C := {b : R // b * x = x * b}
  have lift : ∀ b : C, f.symm b.val * x = x * f.symm b.val := by
    intro b
    apply f.injective
    rw [map_mul, map_mul, f.apply_symm_apply, hx, ← mul_assoc, b.property,
      mul_assoc, b.property, mul_assoc]
  let g : C → C := fun b => ⟨_, lift b⟩
  have inj : Function.Injective g := by
    intro b c h
    exact Subtype.ext (f.symm.injective (congrArg Subtype.val h))
  have h : f.symm a * x = x * f.symm a := by
    apply f.injective
    rw [map_mul, map_mul, f.apply_symm_apply, hx, ha]
  obtain ⟨b,hb⟩ := Finite.surjective_of_injective inj (⟨_, h⟩ : C)
  have eq : b.val = a := f.symm.injective (congrArg Subtype.val hb)
  rw [← eq]
  exact b.property

end IndexWidth
