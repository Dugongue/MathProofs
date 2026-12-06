import Mathlib.Data.Finset.Max
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic

open scoped BigOperators

namespace MeridianParking

theorem nonnegative_script {V : Type*} [Fintype V] [DecidableEq V]
    (edge : V → V → ℤ) (sink a h : V → ℤ)
    (weights : ∀ i j, 0 ≤ edge i j) (sinkWeight : ∀ i, 0 ≤ sink i)
    (parking : ∀ S : Finset V, S.Nonempty → ∃ i ∈ S,
      a i < sink i + ∑ j : V, (if j ∈ S then 0 else edge i j))
    (effective : ∀ i, 0 ≤ a i + sink i * h i +
      ∑ j : V, edge i j * (h i - h j)) :
    ∀ i, 0 ≤ h i := by
  classical
  intro v
  by_contra! hv
  obtain ⟨k, _, hk⟩ := Finset.exists_min_image (Finset.univ : Finset V) h
    ⟨v, Finset.mem_univ v⟩
  have hmin (j : V) : h k ≤ h j := hk j (Finset.mem_univ j)
  let S := Finset.univ.filter (fun j : V => h j = h k)
  have memS (j : V) : j ∈ S ↔ h j = h k := by simp [S]
  obtain ⟨i, hi, ha⟩ := parking S ⟨k, (memS k).2 rfl⟩
  have hi' := (memS i).1 hi
  have hneg : h i ≤ -1 := by have := hmin v; omega
  have hs : sink i * h i ≤ -(sink i) := by
    simpa using (mul_le_mul_of_nonneg_left hneg (sinkWeight i))
  have hterm (j : V) : edge i j * (h i - h j) ≤
      -(if j ∈ S then 0 else edge i j) := by
    by_cases hj : j ∈ S
    · simp [hj, hi', (memS j).1 hj]
    · have hneq : h j ≠ h k := fun eq => hj ((memS j).2 eq)
      have hd : h i - h j ≤ -1 := by have := hmin j; omega
      simpa [hj] using (mul_le_mul_of_nonneg_left hd (weights i j))
  have ht := Finset.sum_le_sum (s := (Finset.univ : Finset V)) (fun j _ => hterm j)
  rw [Finset.sum_neg_distrib] at ht
  have he := effective i
  omega

end MeridianParking
