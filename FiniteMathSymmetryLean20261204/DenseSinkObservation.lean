import Mathlib.Data.Set.Insert
import Mathlib.Data.Nat.Basic

namespace DenseSinkObservation

def IsMex (options : Set ℕ) (value : ℕ) : Prop :=
  value ∉ options ∧ ∀ smaller < value, smaller ∈ options

def SinkOptions (moves : Set ℕ) (value : ℕ → ℕ) (heap : ℕ) : Set ℕ :=
  {v | ∃ take ∈ moves, value (heap - take) = v}

def WallOptions (moves : Set ℕ) (value : ℕ → ℕ) (heap : ℕ) : Set ℕ :=
  {v | ∃ take ∈ moves, take ≤ heap ∧ value (heap - take) = v}

def IsSinkSequence (moves : Set ℕ) (value : ℕ → ℕ) : Prop :=
  value 0 = 0 ∧ ∀ heap, 0 < heap → IsMex (SinkOptions moves value heap) (value heap)

def IsWallSequence (moves : Set ℕ) (value : ℕ → ℕ) : Prop :=
  ∀ heap, IsMex (WallOptions moves value heap) (value heap)

private theorem zero_iff {options : Set ℕ} {v : ℕ} (h : IsMex options v) :
    v = 0 ↔ 0 ∉ options := by
  constructor
  · rintro rfl
    exact h.1
  · intro hz
    by_contra hv
    exact hz (h.2 0 (by omega))

private theorem sink_nonzero_before_max {moves : Set ℕ} {sink : ℕ → ℕ}
    (hgame : IsSinkSequence moves sink) {c : ℕ} (hc : c ∈ moves)
    {x : ℕ} (hx : 0 < x) (hxc : x ≤ c) : sink x ≠ 0 := by
  intro hv
  exact (hgame.2 x hx).1 ⟨c, hc, by rw [show x-c=0 by omega, hgame.1, hv]⟩

/-- Translation of the entire wall outcome sequence into the sink sequence. -/
theorem wall_zero_iff_shifted_sink_zero {moves : Set ℕ} {wall sink : ℕ → ℕ}
    (hpos : ∀ s ∈ moves, 0 < s) {c : ℕ} (hc : c ∈ moves)
    (hbound : ∀ s ∈ moves, s ≤ c)
    (hwall : IsWallSequence moves wall) (hsink : IsSinkSequence moves sink) (n : ℕ) :
    wall n = 0 ↔ sink (n+c+1) = 0 := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    rw [zero_iff (hwall n), zero_iff (hsink.2 _ (by omega))]
    have hoptions : 0 ∈ WallOptions moves wall n ↔
        0 ∈ SinkOptions moves sink (n+c+1) := by
      constructor
      · rintro ⟨take, htake, hlegal, htarget⟩
        have ht := hpos take htake
        have hv := (ih (n-take) (by omega)).mp htarget
        exact ⟨take, htake, by rwa [show n+c+1-take=(n-take)+c+1 by omega]⟩
      · rintro ⟨take, htake, htarget⟩
        have ht := hpos take htake
        have hb := hbound take htake
        by_cases hlegal : take ≤ n
        · have hv := ih (n-take) (by omega)
          rw [show n+c+1-take=(n-take)+c+1 by omega] at htarget
          exact ⟨take, htake, hlegal, hv.mpr htarget⟩
        · exact False.elim (sink_nonzero_before_max hsink hc
            (x:=n+c+1-take) (by omega) (by omega) htarget)
    exact not_congr hoptions

/-- The first zero run has length equal to the minimum move. -/
theorem first_zero_run {moves : Set ℕ} {sink : ℕ → ℕ}
    {a c : ℕ} (ha : 0 < a) (haM : a ∈ moves) (hcM : c ∈ moves)
    (hmin : ∀ s ∈ moves, a ≤ s) (hmax : ∀ s ∈ moves, s ≤ c)
    (hgame : IsSinkSequence moves sink) :
    (∀ j < a, sink (c+1+j) = 0) ∧ sink (c+1+a) ≠ 0 := by
  have hzero (j : ℕ) (hj : j < a) : sink (c+1+j) = 0 := by
    apply (zero_iff (hgame.2 _ (by omega))).mpr
    rintro ⟨s, hs, hv⟩
    have hsa := hmin s hs
    have hsc := hmax s hs
    exact (sink_nonzero_before_max hgame hcM (x:=c+1+j-s)
      (by omega) (by omega)) hv
  refine ⟨hzero, ?_⟩
  intro hv
  exact (hgame.2 (c+1+a) (by omega)).1
    ⟨a, haM, by rw [show c+1+a-a=c+1 by omega, show sink (c+1)=0 from hzero 0 ha, hv]⟩

/-- The prescribed first interval of colors, followed by its first zero. -/
def InitialBlock (a c x : ℕ) : ℕ :=
  if x ≤ c then (x - 1) / a + 1 else 0

/-- A finite sink observation identifies both move extrema and forces every
interval of length a whose lower endpoint is in [1,c] to meet the ruleset. -/
theorem full_prefix_forces_extrema_and_windows {moves : Set ℕ} {sink : ℕ → ℕ}
    (hpos : ∀ s ∈ moves, 0 < s) {a c : ℕ} (ha : 0 < a) (hac : a ≤ c)
    (hgame : IsSinkSequence moves sink)
    (hprefix : ∀ x, 0 < x → x ≤ c+1 → sink x = InitialBlock a c x) :
    (a ∈ moves ∧ ∀ s ∈ moves, a ≤ s) ∧
    (c ∈ moves ∧ ∀ s ∈ moves, s ≤ c) ∧
    ∀ b, 0 < b → b ≤ c → ∃ s ∈ moves, b ≤ s ∧ s < b+a := by
  have hc : 0 < c := by omega
  have before (y : ℕ) (hy : 0 < y) (hyc : y ≤ c) :
      sink y = (y-1)/a+1 := by simp [hprefix y hy (by omega), InitialBlock, hyc]
  have behind : sink (c+1) = 0 := by
    rw [hprefix _ (by omega) (by omega)]
    simp [InitialBlock]
  have hmax (s : ℕ) (hs : s ∈ moves) : s ≤ c := by
    by_contra hz
    apply (hgame.2 (c+1) (by omega)).1
    exact ⟨s, hs, by rw [show c+1-s=0 by omega, hgame.1, behind]⟩
  have hcM : c ∈ moves := by
    have hval : 0 < sink c := by
      rw [before c hc (by omega)]
      exact Nat.zero_lt_succ _
    obtain ⟨s, hs, hv⟩ := (hgame.2 c hc).2 0 hval
    have hsbound := hmax s hs
    by_cases ht : c-s=0
    · have he : s=c := by omega
      exact he ▸ hs
    · rw [before _ (by omega) (by omega)] at hv
      exact False.elim ((Nat.succ_ne_zero _) hv)
  have hmin (s : ℕ) (hs : s ∈ moves) : a ≤ s := by
    by_contra hz
    have hspos := hpos s hs
    have hon (y : ℕ) (hy : 0 < y) (hya : y ≤ a) : sink y = 1 := by
      rw [before y hy (by omega), Nat.div_eq_of_lt (by omega : y-1<a)]
    apply (hgame.2 (s+1) (by omega)).1
    exact ⟨s, hs, by rw [show s+1-s=1 by omega, hon 1 (by omega) ha,
      hon (s+1) (by omega) (by omega)]⟩
  have lowerWitness (b : ℕ) (hb : 0 < b) (hbc : b+a ≤ c) :
      ∃ s ∈ moves, b ≤ s ∧ s < b+a := by
    have hdiv : 1 ≤ (b+a-1)/a := by
      apply (Nat.le_div_iff_mul_le ha).mpr
      omega
    have hgt : 1 < sink (b+a) := by rw [before _ (by omega) hbc]; omega
    obtain ⟨s, hs, hv⟩ := (hgame.2 (b+a) (by omega)).2 1 hgt
    have hnat : 0 < b+a-s := by
      by_contra hn
      have hz : b+a-s=0 := by omega
      rw [hz, hgame.1] at hv
      omega
    rw [before _ hnat (by omega)] at hv
    have hle : b+a-s ≤ a := by
      by_contra hbad
      have hh : 1 ≤ (b+a-s-1)/a := by
        apply (Nat.le_div_iff_mul_le ha).mpr
        omega
      omega
    exact ⟨s, hs, by omega, by omega⟩
  have haM : a ∈ moves := by
    by_cases heq : a=c
    · exact heq.symm ▸ hcM
    · obtain ⟨s, hs, _, hsa⟩ := lowerWitness 1 (by omega) (by omega)
      have h : s=a := by have := hmin s hs; omega
      exact h ▸ hs
  refine ⟨⟨haM,hmin⟩,⟨hcM,hmax⟩,?_⟩
  intro b hb hbc
  by_cases h : b+a ≤ c
  · exact lowerWitness b hb h
  · exact ⟨c,hcM,hbc,by omega⟩

end DenseSinkObservation
