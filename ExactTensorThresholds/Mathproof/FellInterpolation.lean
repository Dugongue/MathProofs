import Mathlib.Algebra.BigOperators.Field
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp

/-!
# Interpolation on two independent sign orbits

An affine equation on the coordinates u, v, and their pairwise products
cannot vanish on the orbit of a point with full support unless it is zero.
The proof only needs changes in a single coordinate in each factor.
-/

namespace SignInterpolation
open Finset
variable {K I J : Type} [Field K] [NeZero (2 : K)] [Fintype I] [Fintype J]

theorem affine (u : I → K) (hu : ∀ i, u i ≠ 0) (c : K) (a : I → K)
    (h : ∀ x : I → K, (∀ i, x i = u i ∨ x i = -u i) →
        c + ∑ i, a i * x i = 0) : c = 0 ∧ ∀ i, a i = 0 := by
  classical
  have base := h u (fun _ => Or.inl rfl)
  have ha : ∀ i, a i = 0 := by
    intro i
    let x : I → K := fun j => if j = i then -u j else u j
    have hx := h x (by intro j; unfold x; split <;> simp)
    have he : (∑ j, (a j * u j - a j * x j)) = 0 := by
      rw [sum_sub_distrib]
      linear_combination base - hx
    rw [sum_eq_single i] at he
    · simp only [x, if_pos rfl] at he
      have hz : a i * (2 * u i) = 0 := by linear_combination he
      exact (mul_eq_zero.mp hz).resolve_right (mul_ne_zero (NeZero.ne _) (hu i))
    · intro j _ hj
      simp [x, hj]
    · simp
  exact ⟨by simpa [ha] using base, ha⟩

theorem orbit (u : I → K) (v : J → K)
    (hu : ∀ i, u i ≠ 0) (hv : ∀ j, v j ≠ 0)
    (c : K) (a : I → K) (b : J → K) (d : I → J → K)
    (h : ∀ x : I → K, (∀ i, x i = u i ∨ x i = -u i) →
         ∀ y : J → K, (∀ j, y j = v j ∨ y j = -v j) →
         c + (∑ j, b j * y j) + ∑ i, (a i + ∑ j, d i j * y j) * x i = 0) :
    c = 0 ∧ (∀ i, a i = 0) ∧ (∀ j, b j = 0) ∧ (∀ i j, d i j = 0) := by
  have aux := fun (y : J → K) (hy : ∀ j, y j = v j ∨ y j = -v j) =>
    affine u hu (c + ∑ j, b j * y j) (fun i => a i + ∑ j, d i j * y j)
      (fun x hx => h x hx y hy)
  have cb := affine v hv c b (fun y hy => (aux y hy).1)
  have ad := fun i => affine v hv (a i) (d i) (fun y hy => (aux y hy).2 i)
  exact ⟨cb.1, fun i => (ad i).1, cb.2, fun i => (ad i).2⟩

end SignInterpolation
