import Mathlib.Algebra.Group.Hom.Basic
import Mathlib.Data.Fintype.EquivFin

theorem railCommutativity {G : Type} [Group G] [Finite G]
    (P Q : G →* G) (s t : G → G)
    (sep : ∀ a, P a = Q a → a = 1)
    (rail : ∀ a w, P a * w * s a = Q a * w * t a) :
    ∀ x y : G, x * y = y * x := by
  let d : G → G := fun a => (Q a)⁻¹ * P a
  have inj : Function.Injective d := by
    intro a b hab
    have eq : P (a * b⁻¹) = Q (a * b⁻¹) := by
      have replace : P a = Q a * ((Q b)⁻¹ * P b) := by
        change (Q a)⁻¹ * P a = (Q b)⁻¹ * P b at hab
        rw [← hab, mul_inv_cancel_left]
      simp only [map_mul, map_inv, replace, mul_assoc, mul_inv_cancel, mul_one]
    exact mul_inv_eq_one.mp (sep _ eq)
  intro x y
  obtain ⟨a, rfl⟩ := (Finite.surjective_of_injective inj) x
  have aux (w : G) : d a * w = w * (t a * (s a)⁻¹) := by
    have h := congrArg (fun z => (Q a)⁻¹ * z * (s a)⁻¹) (rail a w)
    simpa [d, mul_assoc] using h
  have e : d a = t a * (s a)⁻¹ := by simpa using aux 1
  exact (aux y).trans (congrArg (fun z => y * z) e.symm)

#print axioms railCommutativity
