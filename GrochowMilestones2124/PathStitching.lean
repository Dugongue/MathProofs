import Mathlib.Data.List.Basic

namespace WholePathLabels

def arcList {V : Type*} (u : V) : List V → List (V × V)
  | [] => []
  | v :: more => (u, v) :: arcList v more

def lastVertex {V : Type*} (u : V) : List V → V
  | [] => u
  | v :: more => lastVertex v more

theorem arcList_join {V : Type*} (u v : V) (xs ys : List V) :
    arcList u (xs ++ v :: ys) =
      arcList u xs ++ (lastVertex u xs, v) :: arcList v ys := by
  induction xs generalizing u with
  | nil => rfl
  | cons w ws ih => simp only [List.cons_append, arcList, lastVertex, ih]

theorem lastVertex_rank_le {V : Type*} (rank : V → Nat) (u : V) (xs : List V)
    (increases : ∀ a ∈ arcList u xs, rank a.1 < rank a.2) :
    rank u ≤ rank (lastVertex u xs) := by
  induction xs generalizing u with
  | nil => exact Nat.le_refl _
  | cons v more ih =>
    have first : rank u < rank v :=
      increases (u, v) (List.mem_cons_self)
    have tail : ∀ a ∈ arcList v more, rank a.1 < rank a.2 := by
      intro a ha
      exact increases a (List.mem_cons_of_mem (u, v) ha)
    exact Nat.le_trans (Nat.le_of_lt first) (ih v tail)

theorem restrict_join {V : Type*} (rank : V → Nat) (keep : V × V → Bool)
    (u v : V) (xs ys : List V)
    (headOrder : rank v < rank u)
    (leftOrder : ∀ a ∈ arcList u xs, rank a.1 < rank a.2)
    (supportOrder : ∀ a, keep a = true → rank a.1 < rank a.2) :
    (arcList u (xs ++ v :: ys)).filter keep =
      (arcList u xs).filter keep ++ (arcList v ys).filter keep := by
  have backward : rank v < rank (lastVertex u xs) :=
    Nat.lt_of_lt_of_le headOrder (lastVertex_rank_le rank u xs leftOrder)
  have connector : keep (lastVertex u xs, v) = false := by
    cases h : keep (lastVertex u xs, v) with
    | false => rfl
    | true => exact (Nat.not_lt_of_ge (Nat.le_of_lt backward) (supportOrder _ h)).elim
  rw [arcList_join, List.filter_append]
  simp [connector]

end WholePathLabels
