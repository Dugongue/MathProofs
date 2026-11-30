import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Erase

open scoped BigOperators

namespace CentroidSignRoutes

/-- A star realizes exactly the local sign demands whose total sign is one. -/
theorem star_parity_iff {V G : Type*} [Fintype V] [DecidableEq V] [CommGroup G]
    (root : V) (demand : V → G) (square_eq_one : ∀ v, demand v * demand v = 1) :
    (∏ v, demand v) = 1 ↔
      ∃ edge : V → G,
        (∀ v, v ≠ root → demand v = edge v) ∧
        demand root = ∏ v ∈ Finset.univ.erase root, edge v := by
  have factored :
      demand root * (∏ v ∈ Finset.univ.erase root, demand v) = ∏ v, demand v :=
    Finset.mul_prod_erase _ _ (Finset.mem_univ root)
  constructor
  · intro total
    refine ⟨demand, fun _ _ ↦ rfl, ?_⟩
    calc
      demand root = demand root * 1 := (mul_one _).symm
      _ = demand root * (demand root * (∏ v ∈ Finset.univ.erase root, demand v)) :=
        congrArg (demand root * ·) (factored.trans total).symm
      _ = ∏ v ∈ Finset.univ.erase root, demand v := by
        rw [← mul_assoc, square_eq_one, one_mul]
  · rintro ⟨edge, at_leaf, at_root⟩
    have same :
        (∏ v ∈ Finset.univ.erase root, demand v) =
          ∏ v ∈ Finset.univ.erase root, edge v :=
      Finset.prod_congr rfl fun v hv ↦ at_leaf v (Finset.ne_of_mem_erase hv)
    calc
      (∏ v, demand v) = demand root * (∏ v ∈ Finset.univ.erase root, demand v) :=
        factored.symm
      _ = 1 := by rw [same, ← at_root, square_eq_one]

end CentroidSignRoutes
