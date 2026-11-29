import Mathlib.Algebra.Field.Basic
import Mathlib.Logic.Function.Iterate

open Function

namespace RootedDifference

variable {ι K : Type*} [DecidableEq ι] [Field K]

def atRootZero (r : ι) (x : {v // v ≠ r} → K) (v : ι) : K :=
  if h : v = r then 0 else x ⟨v, h⟩

def difference (p : ι → ι) (r : ι) (x : {v // v ≠ r} → K) (v : {v // v ≠ r}) : K :=
  atRootZero r x v - atRootZero r x (p v)

/-- The root-deleted successor difference has trivial kernel if every vertex reaches the root. -/
theorem injective_of_reaches (p : ι → ι) (r : ι)
    (reaches : ∀ v, ∃ k : ℕ, (p^[k]) v = r) :
    Function.Injective (difference (K := K) p r) := by
  intro x y hxy
  have agree : ∀ k : ℕ, ∀ v, (p^[k]) v = r → atRootZero r x v = atRootZero r y v := by
    intro k
    induction k with
    | zero =>
      intro v hv
      have heq : v = r := by simpa using hv
      simp [atRootZero, heq]
    | succ k ih =>
      intro v hv
      by_cases heq : v = r
      · simp [atRootZero, heq]
      have hnext : atRootZero r x (p v) = atRootZero r y (p v) :=
        ih (p v) (by simpa only [Function.iterate_succ_apply] using hv)
      have hdiff := congrFun hxy (⟨v, heq⟩ : {v // v ≠ r})
      change atRootZero r x v - atRootZero r x (p v) =
        atRootZero r y v - atRootZero r y (p v) at hdiff
      rw [hnext] at hdiff
      exact sub_left_inj.mp hdiff
  funext v
  obtain ⟨k, hk⟩ := reaches v
  simpa [atRootZero, v.property] using agree k v hk

/-- An unreachable vertex gives a nonzero kernel vector for the same difference map. -/
theorem not_injective_of_unreachable (p : ι → ι) (r v : ι)
    (unreachable : ¬ ∃ k : ℕ, (p^[k]) v = r) :
    ¬ Function.Injective (difference (K := K) p r) := by
  classical
  let val : ι → K := fun u => if ∃ k : ℕ, (p^[k]) u = r then 0 else 1
  have at_root : val r = 0 := by simp [val, show ∃ k : ℕ, (p^[k]) r = r from ⟨0, rfl⟩]
  have stable (u : ι) (hu : u ≠ r) : val u = val (p u) := by
    have steps : (∃ k : ℕ, (p^[k]) u = r) ↔ ∃ k : ℕ, (p^[k]) (p u) = r := by
      constructor
      · rintro ⟨k, hk⟩
        cases k with
        | zero => exact (hu (by simpa using hk)).elim
        | succ k => exact ⟨k, by simpa only [Function.iterate_succ_apply] using hk⟩
      · rintro ⟨k, hk⟩
        exact ⟨k + 1, by simpa only [Function.iterate_succ_apply] using hk⟩
    simp [val, steps]
  let x : {u // u ≠ r} → K := fun u => val u
  let y : {u // u ≠ r} → K := fun _ => 0
  have extend_x (u : ι) : atRootZero r x u = val u := by
    by_cases hu : u = r
    · simpa [atRootZero, hu] using at_root.symm
    · simp [atRootZero, hu, x]
  have extend_y (u : ι) : atRootZero r y u = 0 := by
    by_cases hu : u = r <;> simp [atRootZero, hu, y]
  have hxy : difference p r x = difference p r y := by
    funext u
    simp [difference, extend_x, extend_y, stable u u.property]
  intro inj
  have hv : v ≠ r := by
    intro heq
    exact unreachable ⟨0, heq⟩
  have same := congrFun (inj hxy) (⟨v, hv⟩ : {u // u ≠ r})
  have one_zero : (1 : K) = 0 := by simpa [x, y, val, unreachable] using same
  exact one_ne_zero one_zero

end RootedDifference
