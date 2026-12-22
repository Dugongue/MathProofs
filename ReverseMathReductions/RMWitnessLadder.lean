import Init

namespace WitnessLadder

/-- Two rays. A positive test installs a rung at the tested height. -/
inductive Walk (p : Nat → Bool) : Bool → Nat → Nat → Prop where
  | start : Walk p false 0 0
  | up : Walk p b i k → Walk p b (i+1) (k+1)
  | down : Walk p b (i+1) k → Walk p b i (k+1)
  | cross : Walk p b i k → p i = true → Walk p (!b) i (k+1)

def Budget (p : Nat → Bool) (k : Nat) := ∃ j ≤ k, Walk p true 0 j

def Answers (R : Nat → Nat → Bool) (a : Nat → Bool) :=
  ∀ x, a x = true ↔ ∃ i, R x i = true

def Components (R : Nat → Nat → Bool) (c : Nat → Bool → Nat → Bool) :=
  ∀ x b i, c x b i = true ↔ ∃ k, Walk (R x) b i k

theorem cost {p : Nat → Bool} {b : Bool} {i k : Nat} (h : Walk p b i k) :
    i ≤ k ∧ (b = true → ∃ n, p n = true ∧ 2*n+1 ≤ k+i) := by
  induction h with
  | start => simp
  | up _ ih =>
    refine ⟨by omega, fun hb => ?_⟩
    obtain ⟨n, hn, _⟩ := ih.2 hb
    exact ⟨n, hn, by omega⟩
  | down _ ih =>
    refine ⟨by omega, fun hb => ?_⟩
    obtain ⟨n, hn, _⟩ := ih.2 hb
    exact ⟨n, hn, by omega⟩
  | cross _ hp ih => exact ⟨by omega, fun _ => ⟨_, hp, by omega⟩⟩

theorem climb (p : Nat → Bool) (i : Nat) : Walk p false i i := by
  induction i with
  | zero => exact .start
  | succ _ ih => exact .up ih

theorem descend {p : Nat → Bool} {k i : Nat} (h : Walk p true i k) :
    Walk p true 0 (k+i) := by
  induction i generalizing k with
  | zero => exact h
  | succ i ih =>
    rw [show k+(i+1) = k+1+i by omega]
    exact ih (.down h)

theorem budget_iff (p : Nat → Bool) (k : Nat) : Budget p k ↔ ∃ i, p i = true ∧ 2*i+1 ≤ k := by
  constructor
  · rintro ⟨j, hj, h⟩
    obtain ⟨i, hi, _⟩ := (cost h).2 rfl
    exact ⟨i, hi, by omega⟩
  · rintro ⟨i, hi, hk⟩
    exact ⟨i+1+i, by omega, descend (.cross (climb p i) hi)⟩

theorem full_fibre (p : Nat → Bool) (i : Nat) :
    (∃ k, Walk p true i k) ↔ ∃ n, p n = true := by
  constructor
  · rintro ⟨k, h⟩
    obtain ⟨n, hn, _⟩ := (cost h).2 rfl
    exact ⟨n, hn⟩
  · rintro ⟨n, hn⟩
    induction i with
    | zero => exact ⟨_, descend (.cross (climb p n) hn)⟩
    | succ _ ih =>
      obtain ⟨k, h⟩ := ih
      exact ⟨_, .up h⟩

theorem encode {R a} (h : Answers R a) :
    Components R (fun x b _ => if b then a x else true) := by
  intro x b i
  cases b with
  | true => exact (h x).trans (full_fibre _ _).symm
  | false => exact ⟨fun _ => ⟨i, climb _ _⟩, fun _ => rfl⟩

theorem decode {R c} (h : Components R c) (height : Nat → Nat) :
    Answers R (fun x => c x true (height x)) :=
  fun x => (h x true _).trans (full_fibre _ _)

theorem finite_observation (p q : Nat → Bool) (k : Nat)
    (h : ∀ i, 2*i+1 ≤ k → p i = q i) : Budget p k ↔ Budget q k := by
  rw [budget_iff, budget_iff]
  constructor <;> rintro ⟨i, hi, hk⟩
  · exact ⟨i, (h i hk).symm.trans hi, hk⟩
  · exact ⟨i, (h i hk).trans hi, hk⟩

end WitnessLadder

