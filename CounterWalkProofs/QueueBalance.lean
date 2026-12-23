/- deckard -/
import Mathlib.Logic.Function.Iterate
import Mathlib.Data.Set.Finite.Lattice

/-!
# Exact returns and escape for deterministic queues

Both the deletion request and the appended word may depend on the entire queue.
Requests longer than the queue remove all available symbols.
-/

namespace QueueBalance

open Function Set

variable {α : Type*}

structure Rule (α : Type*) where
  request : List α → ℕ
  emit : List α → List α

variable (R : Rule α)

def step (w : List α) := w.drop (R.request w) ++ R.emit w

def trace (f : List α → List α) (w : List α) : ℕ → List α
  | 0 => []
  | n + 1 => trace f w n ++ f ((step R)^[n] w)

def removed := trace R (fun w => w.take (R.request w))

def produced := trace R R.emit

theorem balance (w : List α) (n : ℕ) :
    removed R w n ++ (step R)^[n] w = w ++ produced R w n := by
  unfold removed produced
  induction n with
  | zero => simp [trace]
  | succ n ih =>
    rw [trace, trace, iterate_succ_apply', ← List.append_assoc w, ← ih]
    simp only [step, List.append_assoc, ← List.append_assoc (List.take _ _),
      List.take_append_drop]

theorem length_balance (w : List α) (n : ℕ) :
    (removed R w n).length + ((step R)^[n] w).length =
      w.length + (produced R w n).length := by
  simpa only [List.length_append] using congrArg List.length (balance R w n)

/-- The split point of the two cyclically conjugate words must also describe
the queue left over after removing whole copies of the first word. -/
def Aligned (a w b : List α) : Prop :=
  (a = [] ∧ b = []) ∨ ∃ (u v : List α) (r : ℕ),
    a = u ++ v ∧ b = v ++ u ∧ w = (List.replicate r a).flatten ++ u

private theorem aligned_of_eq (a w b : List α) (h : a ++ w = w ++ b) :
    Aligned a w b := by
  by_cases ha : a = []
  · subst a
    have hb := congrArg List.length h
    simp at hb
    exact Or.inl ⟨rfl, hb⟩
  rcases List.append_eq_append_iff.mp h with ⟨t, h₁, h₂⟩ | ⟨v, h₁, h₂⟩
  · have ht : t.length < w.length := by
      rw [h₁, List.length_append]
      have := List.length_pos_of_ne_nil ha
      omega
    rcases aligned_of_eq a t b (h₁.symm.trans h₂) with ⟨he, _⟩ | ⟨u, v, r, hu, hv, hr⟩
    · exact (ha he).elim
    · refine Or.inr ⟨u, v, r + 1, hu, hv, ?_⟩
      rw [h₁, hr, List.replicate_succ, List.flatten_cons, List.append_assoc]
  · exact Or.inr ⟨w, v, 0, h₁, h₂, rfl⟩
termination_by w.length

private theorem aligned_eq {a w b : List α} (h : Aligned a w b) :
    a ++ w = w ++ b := by
  rcases h with ⟨rfl, rfl⟩ | ⟨u, v, r, rfl, rfl, rfl⟩
  · simp
  · induction r with
    | zero => simp [List.append_assoc]
    | succ r ih =>
      rw [List.replicate_succ, List.flatten_cons, List.append_assoc (u ++ v) _ u,
        List.append_assoc (u ++ v) _ (v ++ u)]
      exact congrArg ((u ++ v) ++ ·) ih

theorem return_iff (w : List α) (n : ℕ) :
    (step R)^[n] w = w ↔ Aligned (removed R w n) w (produced R w n) := by
  constructor
  · intro h
    apply aligned_of_eq
    rw [← balance R w n, h]
  · intro h
    exact List.append_cancel_left ((balance R w n).trans (aligned_eq h).symm)

def orbit (w : List α) := Set.range (fun n : ℕ => (step R)^[n] w)

private theorem injective_of_infinite {w : List α} (h : (orbit R w).Infinite) :
    Injective (fun n : ℕ => (step R)^[n] w) := by
  have no : ∀ i j : ℕ, i < j → (step R)^[i] w ≠ (step R)^[j] w := by
    intro i j lt he
    apply h
    apply ((Finset.range j).finite_toSet.image (fun n : ℕ => (step R)^[n] w)).subset
    rintro _ ⟨n, rfl⟩
    induction n using Nat.strong_induction_on with
    | h n ih =>
      by_cases hn : n < j
      · exact ⟨n, Finset.mem_range.mpr hn, rfl⟩
      · have eq : (step R)^[n - j + i] w = (step R)^[n] w := by
          rw [iterate_add_apply, he, ← iterate_add_apply, Nat.sub_add_cancel (by omega)]
        obtain ⟨k, hk, hk'⟩ := ih _ (by omega : n - j + i < n)
        exact ⟨k, hk, hk'.trans eq⟩
  intro i j hij
  rcases lt_trichotomy i j with lt | eq | gt
  · exact (no i j lt hij).elim
  · exact eq
  · exact (no j i gt hij.symm).elim

theorem finite_iff_aligned (w : List α) :
    (orbit R w).Finite ↔ ∃ i p : ℕ, 0 < p ∧
      Aligned (removed R ((step R)^[i] w) p) ((step R)^[i] w)
        (produced R ((step R)^[i] w) p) := by
  simp only [← return_iff, ← iterate_add_apply]
  constructor
  · intro h
    by_contra hn
    apply Set.infinite_range_of_injective (f := fun n : ℕ => (step R)^[n] w) _ h
    intro i j he
    rcases lt_trichotomy i j with lt | eq | gt
    · exact (hn ⟨i, j - i, by omega, by rw [Nat.sub_add_cancel lt.le]; exact he.symm⟩).elim
    · exact eq
    · exact (hn ⟨j, i - j, by omega, by rw [Nat.sub_add_cancel gt.le]; exact he⟩).elim
  · rintro ⟨i, p, hp, he⟩
    by_contra hinf
    have : p + i = i := injective_of_infinite R hinf he
    omega

private theorem bounded_words [Finite α] (k : ℕ) : {w : List α | w.length ≤ k}.Finite := by
  induction k with
  | zero => simp
  | succ k ih =>
    apply ((Set.finite_singleton ([] : List α)).union
      (Set.finite_univ.biUnion (fun a : α => fun _ => ih.image (List.cons a)))).subset
    intro w hw
    cases w with
    | nil => exact Or.inl rfl
    | cons a t =>
      exact Or.inr (Set.mem_iUnion₂.mpr ⟨a, Set.mem_univ _, t, by simpa using hw, rfl⟩)

/-- No finite alphabet is required in the forward direction. -/
theorem bounded_of_finite {w : List α} (h : (orbit R w).Finite) :
    ∃ B : ℕ, ∀ n, (produced R w n).length ≤ (removed R w n).length + B := by
  obtain ⟨B, hb⟩ := (h.image List.length).bddAbove
  refine ⟨B, fun n => ?_⟩
  have hl : ((step R)^[n] w).length ≤ B := hb ⟨_, ⟨n, rfl⟩, rfl⟩
  have := length_balance R w n
  omega

theorem escape [Finite α] {w : List α} (h : (orbit R w).Infinite) (B : ℕ) :
    ∃ N : ℕ, ∀ n ≥ N, (removed R w n).length + B < (produced R w n).length := by
  have hf := (bounded_words (α := α) (w.length + B)).preimage
    (injective_of_infinite R h).injOn
  obtain ⟨k, hk⟩ := hf.bddAbove
  refine ⟨k + 1, fun n hn => ?_⟩
  have hlen : ¬ ((step R)^[n] w).length ≤ w.length + B := fun he =>
    Nat.not_le_of_gt hn (hk (a := n) he)
  have := length_balance R w n
  omega

theorem finite_iff_recurrent_bound [Finite α] (w : List α) :
    (orbit R w).Finite ↔ ∃ B : ℕ, ∀ N : ℕ, ∃ n ≥ N,
      (produced R w n).length ≤ (removed R w n).length + B := by
  constructor
  · intro h
    obtain ⟨B, hb⟩ := bounded_of_finite R h
    exact ⟨B, fun N => ⟨N, le_rfl, hb N⟩⟩
  · rintro ⟨B, hb⟩
    by_contra hi
    obtain ⟨N, hN⟩ := escape R hi B
    obtain ⟨n, hn, hn'⟩ := hb N
    exact Nat.not_le_of_gt (hN n hn) hn'

theorem finite_iff_bounded [Finite α] (w : List α) :
    (orbit R w).Finite ↔ ∃ B : ℕ, ∀ n,
      (produced R w n).length ≤ (removed R w n).length + B := by
  refine ⟨bounded_of_finite R, ?_⟩
  rintro ⟨B, hb⟩
  exact (finite_iff_recurrent_bound R w).mpr ⟨B, fun N => ⟨N, le_rfl, hb N⟩⟩

end QueueBalance
