import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Algebra.Ring.Basic

namespace ObservationGeometry

/-- Replacing every target vertex by an independent set of equally many
copies multiplies the homomorphism count by one free choice per vertex. -/
theorem copies_count {X Y I : Type*} [Finite X]
    (E : X → X → Prop) (R : Y → Y → Prop) :
    Nat.card {f : X → Y × I // ∀ a b, E a b → R (f a).1 (f b).1} =
      Nat.card {f : X → Y // ∀ a b, E a b → R (f a) (f b)} *
        Nat.card I ^ Nat.card X := by
  let e : {f : X → Y × I // ∀ a b, E a b → R (f a).1 (f b).1} ≃
      {f : X → Y // ∀ a b, E a b → R (f a) (f b)} × (X → I) :=
    { toFun := fun f => (⟨fun a => (f.val a).1, f.property⟩, fun a => (f.val a).2)
      invFun := fun z => ⟨fun a => (z.1.val a, z.2 a), z.1.property⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  rw [Nat.card_congr e, Nat.card_prod, Nat.card_fun]

/-- Adding a perturbation which vanishes on products and takes values in
the two-sided annihilator preserves multiplicativity. -/
theorem translate_preserves_products {X A : Type*} [Mul X] [NonUnitalNonAssocRing A]
    (f d : X → A) (hf : ∀ x y, f (x * y) = f x * f y)
    (hd : ∀ x y, d (x * y) = 0)
    (hl : ∀ x a, d x * a = 0) (hr : ∀ a x, a * d x = 0) (x y : X) :
    f (x * y) + d (x * y) = (f x + d x) * (f y + d y) := by
  simp [hf, hd, add_mul, mul_add, hl, hr]

/-- An additive family of free choices splits off from a translation-invariant
predicate whenever the ambient additive group has a projection onto the family. -/
theorem translation_factor {M K : Type*} [AddCommGroup M] [AddCommGroup K]
    (i : K →+ M) (r : M →+ K) (split : ∀ k, r (i k) = k)
    (P : M → Prop) (stable : ∀ v k, P v → P (v + i k)) :
    Nat.card {v // P v} = Nat.card {v // P v ∧ r v = 0} * Nat.card K := by
  let e : {v // P v} ≃ {v // P v ∧ r v = 0} × K :=
    { toFun := fun v =>
        (⟨v.val + i (-r v.val), stable _ _ v.property, by simp [split]⟩, r v.val)
      invFun := fun z => ⟨z.1.val + i z.2, stable _ _ z.1.property.1⟩
      left_inv := by
        intro v
        apply Subtype.ext
        simp [add_assoc]
      right_inv := by
        rintro ⟨⟨v, hv, hz⟩, k⟩
        apply Prod.ext
        · apply Subtype.ext
          simp [hz, split, add_assoc]
        · simp [hz, split] }
  exact (Nat.card_congr e).trans (Nat.card_prod _ _)

end ObservationGeometry
