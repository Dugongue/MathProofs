import Mathlib.Data.Set.Insert
import Mathlib.Data.Nat.Basic

namespace SinkSubtractionObservation

/-- The least nonnegative number absent from the option values. -/
def IsMex (options : Set ℕ) (value : ℕ) : Prop :=
  value ∉ options ∧ ∀ smaller < value, smaller ∈ options

/-- Subtraction at a positive heap is unrestricted. Truncation at zero
represents every move into the terminal sink. -/
def Options (moves : Set ℕ) (value : ℕ → ℕ) (heap : ℕ) : Set ℕ :=
  {optionValue | ∃ take ∈ moves, value (heap - take) = optionValue}

def IsSinkSequence (moves : Set ℕ) (value : ℕ → ℕ) : Prop :=
  value 0 = 0 ∧ ∀ heap, 0 < heap → IsMex (Options moves value heap) (value heap)

def FirstPositiveZero (value : ℕ → ℕ) (heap : ℕ) : Prop :=
  0 < heap ∧ value heap = 0 ∧ ∀ earlier, 0 < earlier → earlier < heap → value earlier ≠ 0

private theorem mex_unique {options : Set ℕ} {x y : ℕ}
    (hx : IsMex options x) (hy : IsMex options y) : x = y := by
  by_contra h
  rcases lt_or_gt_of_ne h with hxy | hyx
  · exact hx.1 (hy.2 _ hxy)
  · exact hy.1 (hx.2 _ hyx)

/-- The first positive sink zero identifies the largest move. No move bound
is assumed in the implication from observations to the rule set. -/
theorem first_zero_iff_largest_move {moves : Set ℕ} {value : ℕ → ℕ}
    (hgame : IsSinkSequence moves value) {c : ℕ} (hc : 0 < c) :
    FirstPositiveZero value (c + 1) ↔ c ∈ moves ∧ ∀ take ∈ moves, take ≤ c := by
  constructor
  · intro hfirst
    have hbound (take : ℕ) (htake : take ∈ moves) : take ≤ c := by
      by_contra hlarge
      have hsub : c + 1 - take = 0 := by omega
      have hzero : value (c + 1) ∈ Options moves value (c + 1) := by
        exact ⟨take, htake, by rw [hsub, hgame.1, hfirst.2.1]⟩
      exact (hgame.2 (c + 1) (by omega)).1 hzero
    have hv : value c ≠ 0 := hfirst.2.2 c hc (by omega)
    obtain ⟨take, ht, htarget⟩ := (hgame.2 c hc).2 0 (by omega)
    have htarget0 : c - take = 0 := by
      by_contra hn
      exact (hfirst.2.2 (c - take) (by omega) (by omega)) htarget
    have : take = c := by have := hbound take ht; omega
    exact ⟨this ▸ ht, hbound⟩
  · rintro ⟨hcm, hbound⟩
    have hprevious (earlier : ℕ) (hp : 0 < earlier) (hl : earlier < c + 1) :
        value earlier ≠ 0 := by
      intro hv
      exact (hgame.2 earlier hp).1
        ⟨c, hcm, by rw [show earlier - c = 0 by omega, hgame.1, hv]⟩
    refine ⟨by omega, ?_, hprevious⟩
    by_contra hzero
    obtain ⟨take, ht, htarget⟩ := (hgame.2 (c + 1) (by omega)).2 0 (by omega)
    have htake := hbound take ht
    by_cases htzero : take = 0
    · apply hzero
      simpa [htzero] using htarget
    · exact hprevious (c + 1 - take) (by omega) (by omega) htarget

/-- An existing subtraction into the sink makes a larger move invisible
through that move's heap size. -/
theorem insert_larger_move_preserves_prefix {moves : Set ℕ} {value addedValue : ℕ → ℕ}
    (hpos : ∀ take ∈ moves, 0 < take) {c t : ℕ} (hc : c ∈ moves) (hct : c ≤ t)
    (hgame : IsSinkSequence moves value)
    (hadded : IsSinkSequence (insert t moves) addedValue) (heap : ℕ) (hh : heap ≤ c) :
    addedValue heap = value heap := by
  induction heap using Nat.strong_induction_on with
  | h heap ih =>
    by_cases hzero : heap = 0
    · subst heap
      exact hadded.1.trans hgame.1.symm
    have hoption : Options (insert t moves) addedValue heap = Options moves value heap := by
      ext optionValue
      constructor
      · rintro ⟨take, htake, hv⟩
        rcases Set.mem_insert_iff.mp htake with heq | htake
        · have hsink : heap - take = 0 := by omega
          have hcSink : heap - c = 0 := by omega
          rw [hsink, hadded.1] at hv
          exact ⟨c, hc, by rw [hcSink, hgame.1, hv]⟩
        · have ht := hpos take htake
          have he := ih (heap - take) (by omega) (by omega)
          exact ⟨take, htake, he.symm.trans hv⟩
      · rintro ⟨take, htake, hv⟩
        have ht := hpos take htake
        have he := ih (heap - take) (by omega) (by omega)
        exact ⟨take, Set.mem_insert_of_mem _ htake, he.trans hv⟩
    have hmex := hadded.2 heap (by omega)
    rw [hoption] at hmex
    exact mex_unique hmex (hgame.2 heap (by omega))

/-- The largest move plus one is the exact first difference after adjoining
that new move. -/
theorem insert_successor_max_first_difference {moves : Set ℕ} {value addedValue : ℕ → ℕ}
    (hpos : ∀ take ∈ moves, 0 < take) {c : ℕ} (hc : c ∈ moves)
    (hbound : ∀ take ∈ moves, take ≤ c)
    (hgame : IsSinkSequence moves value)
    (hadded : IsSinkSequence (insert (c + 1) moves) addedValue) :
    (∀ heap ≤ c, addedValue heap = value heap) ∧ addedValue (c + 1) ≠ value (c + 1) := by
  refine ⟨fun heap hh => insert_larger_move_preserves_prefix hpos hc
    (Nat.le_succ c) hgame hadded heap hh, ?_⟩
  have hmax : (c + 1) ∈ insert (c + 1) moves := Set.mem_insert _ _
  have haddedBound (take : ℕ) (ht : take ∈ insert (c + 1) moves) : take ≤ c + 1 := by
    rcases Set.mem_insert_iff.mp ht with h | h
    · omega
    · have := hbound take h
      omega
  have hbaseZero := (first_zero_iff_largest_move hgame (hpos c hc)).mpr ⟨hc, hbound⟩
  have hnewZero := (first_zero_iff_largest_move hadded (by omega : 0 < c + 1)).mpr
    ⟨hmax, haddedBound⟩
  rw [hbaseZero.2.1]
  exact hnewZero.2.2 _ (by omega) (by omega)


/-- Below an existing maximum, an inserted move preserves the entire sink
sequence exactly when its shift connects no equal positive-heap values. -/
theorem insert_move_iff_positive_shift {moves : Set ℕ} {value addedValue : ℕ → ℕ}
    (hpos : ∀ take ∈ moves, 0 < take) {c t : ℕ} (hc : c ∈ moves)
    (ht : 0 < t) (hct : t ≤ c)
    (hgame : IsSinkSequence moves value)
    (hadded : IsSinkSequence (insert t moves) addedValue) :
    (∀ heap, addedValue heap = value heap) ↔
      ∀ heap, 0 < heap → value (heap + t) ≠ value heap := by
  constructor
  · intro he heap hp hcollision
    have hmember : addedValue (heap+t) ∈ Options (insert t moves) addedValue (heap+t) := by
      refine ⟨t, Set.mem_insert _ _, ?_⟩
      rw [show heap+t-t=heap by omega, he, he, hcollision]
    exact (hadded.2 _ (by omega)).1 hmember
  · intro hshift heap
    induction heap using Nat.strong_induction_on with
    | h heap ih =>
      by_cases hzero : heap = 0
      · subst heap
        exact hadded.1.trans hgame.1.symm
      have hgameMex := hgame.2 heap (by omega)
      have hlift (take : ℕ) (htake : take ∈ insert t moves) :
          addedValue (heap-take) = value (heap-take) := by
        have htakePos : 0 < take := by
          rcases Set.mem_insert_iff.mp htake with h | h
          · omega
          · exact hpos take h
        exact ih _ (by omega)
      have hcand : IsMex (Options (insert t moves) addedValue heap) (value heap) := by
        constructor
        · rintro ⟨take, htake, hv⟩
          rw [hlift take htake] at hv
          rcases Set.mem_insert_iff.mp htake with he | he
          · subst take
            by_cases hb : t < heap
            · have hh := hshift (heap-t) (by omega)
              rw [show heap-t+t=heap by omega] at hh
              exact hh hv.symm
            · have hcSink : heap-c=0 := by omega
              have htSink : heap-t=0 := by omega
              rw [htSink] at hv
              exact hgameMex.1 ⟨c, hc, by rw [hcSink, hv]⟩
          · exact hgameMex.1 ⟨take, he, hv⟩
        · intro j hj
          obtain ⟨take, htake, hv⟩ := hgameMex.2 j hj
          have hin : take ∈ insert t moves := Set.mem_insert_of_mem _ htake
          exact ⟨take, hin, (hlift take hin).trans hv⟩
      exact mex_unique (hadded.2 heap (by omega)) hcand

end SinkSubtractionObservation
