import Mathlib.Tactic

namespace EffectiveCongruence

/-- Iteration of a transition through a family whose ambient type depends on
the number of refinements. -/
def refinementIterate {A : ℕ → Type*} (step : ∀ i, A i → A (i + 1)) (i : ℕ) :
    (n : ℕ) → A i → A (i + n)
  | 0, x => x
  | n + 1, x => step (i + n) (refinementIterate step i n x)

/-- If each refinement lowers the page of disappearance, the upper page bound
gives an exact number of refinements needed to kill the original class. -/
theorem refinement_kills_edge_kernel {A : ℕ → Type*} [∀ i, Zero (A i)]
    (step : ∀ i, A i → A (i + 1)) (dies : ∀ i, ℕ → A i → Prop)
    (pageOne : ∀ i x, dies i 1 x → x = 0)
    (lowerPage : ∀ i r x, dies i (r + 1) x → dies (i + 1) r (step i x))
    (i k : ℕ) (hk : 1 ≤ k) (x : A i) (hx : dies i k x) :
    refinementIterate step i (k - 1) x = 0 := by
  have aux (n r : ℕ) (h : dies i (r + n) x) :
      dies (i + n) r (refinementIterate step i n x) := by
    induction n generalizing r with
    | zero => simpa [refinementIterate] using h
    | succ n ih =>
      have h' : dies i ((r + 1) + n) x := by
        rwa [show (r + 1) + n = r + (n + 1) by omega]
      exact lowerPage (i + n) r _ (ih (r + 1) h')
  apply pageOne
  apply aux
  rwa [show 1 + (k - 1) = k by omega]

/-- With an unchanged abutment, killing every positive row at each refinement
raises the filtration successively until the class belongs to the edge image. -/
theorem refinement_lifts_from_edge {A M : Type*} (filtration : ℕ → ℕ → Set A)
    (k : ℕ) (edge : M → A)
    (raise : ∀ i p, p < k → ∀ x ∈ filtration i p, x ∈ filtration (i + 1) (p + 1))
    (bottomRow : Set.range edge = filtration k k)
    (x : A) (hx : x ∈ filtration 0 0) : ∃ y, edge y = x := by
  have aux (i : ℕ) (hi : i ≤ k) : x ∈ filtration i i := by
    induction i with
    | zero => exact hx
    | succ i ih =>
      exact raise i i (Nat.lt_of_succ_le hi) x (ih (Nat.le_of_succ_le hi))
  have h : x ∈ Set.range edge := bottomRow.symm ▸ aux k (le_refl k)
  exact h

end EffectiveCongruence
