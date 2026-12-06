import Lean

namespace Manin.CheckpointAudit

abbrev Bits := Nat → Bool
abbrev Moves := Nat → Nat
abbrev Test := (n : Nat) → (Fin n → Bool) → (Fin n → Nat) → Bool
abbrev TreeTest := (n : Nat) → (Fin n → Nat) → Bool

def initial (s : Nat → A) (n : Nat) : Fin n → A := fun i => s i

def tail (s : Nat → A) : Nat → A := fun i => s (i + 1)

def prepend (a : A) (s : Nat → A) : Nat → A
  | 0 => a
  | n + 1 => s n

def zeroBits : Bits := fun _ => false

def hasCounterplay (test : Test) (p : Bits) : Prop :=
  ∃ q : Moves, ∀ n, test n (initial p n) (initial q n) = true

/-- Each reply is beaten at a finite checkpoint. In the optional case, every
reply's tail is interpreted as a path attempt, independently of its first move. -/
def winsAt (test : Test) (p : Bits) (q : Moves) (n : Nat) : Prop :=
  if p 0 then test n (initial (tail p) n) (initial (tail q) n) = false
  else q 0 < n ∧ tail p (q 0) = false

def wins (test : Test) (p : Bits) : Prop :=
  ∀ q : Moves, ∃ n, winsAt test p q n

theorem winsAt_finite (test : Test) (p qbits : Bits) (r s : Moves) (n : Nat)
    (hp : ∀ i ≤ n, p i = qbits i)
    (hr : ∀ i ≤ n, r i = s i) :
    winsAt test p r n ↔ winsAt test qbits s n := by
  have hp0 := hp 0 (Nat.zero_le n)
  have hr0 := hr 0 (Nat.zero_le n)
  unfold winsAt
  rw [hp0]
  split
  next =>
    have hpt : initial (tail p) n = initial (tail qbits) n := by
      funext i
      exact hp _ (Nat.succ_le_of_lt i.isLt)
    have hrt : initial (tail r) n = initial (tail s) n := by
      funext i
      exact hr _ (Nat.succ_le_of_lt i.isLt)
    rw [hpt, hrt]
  next =>
    rw [hr0]
    by_cases h : s 0 < n
    · simp [h, tail, hp _ (Nat.succ_le_of_lt h)]
    · simp [h]

theorem wins_default_iff (test : Test) (p : Bits) :
    wins test (prepend false p) ↔ p = zeroBits := by
  constructor
  · intro h
    funext k
    obtain ⟨n, hn⟩ := h (prepend k (fun _ => 0))
    have hk : k < n ∧ p k = false := by
      simpa [winsAt, prepend, tail] using hn
    exact hk.2
  · rintro rfl q
    exact ⟨q 0 + 1, Nat.lt_succ_self _, rfl⟩

theorem wins_optional_iff (test : Test) (p : Bits) :
    wins test (prepend true p) ↔ ¬ hasCounterplay test p := by
  classical
  constructor
  · rintro hw ⟨q, hq⟩
    obtain ⟨n, hn⟩ := hw (prepend 0 q)
    have hf : test n (initial p n) (initial q n) = false := hn
    simp [hq n] at hf
  · intro h q
    have hq : ¬ ∀ n, test n (initial p n) (initial (tail q) n) = true :=
      fun hall => h ⟨tail q, hall⟩
    obtain ⟨n, hn⟩ := Classical.not_forall.mp hq
    refine ⟨n, ?_⟩
    have hf : test n (initial p n) (initial (tail q) n) = false := by
      cases he : test n (initial p n) (initial (tail q) n) <;> simp_all
    exact hf

def default : Bits := prepend false zeroBits

theorem policy_decompose (p : Bits) : prepend (p 0) (tail p) = p := by
  funext i
  cases i <;> rfl

/-- The whole winning fibre is the named default and the optional tails
satisfying the coanalytic condition specified by the finite tests. -/
theorem winning_fibre (test : Test) (p : Bits) :
    wins test p ↔ p = default ∨ ∃ t, p = prepend true t ∧ ¬ hasCounterplay test t := by
  rw [← policy_decompose p]
  cases hp : p 0
  · rw [wins_default_iff]
    constructor
    · intro h
      exact Or.inl (congrArg (prepend false) h)
    · rintro (h | ⟨t, h, _⟩)
      · exact congrArg tail h
      · have h0 := congrFun h 0
        contradiction
  · rw [wins_optional_iff]
    constructor
    · intro h
      exact Or.inr ⟨tail p, rfl, h⟩
    · rintro (h | ⟨t, h, ht⟩)
      · have h0 := congrFun h 0
        contradiction
      · have he : tail p = t := congrArg tail h
        exact he ▸ ht

theorem second_policy_iff (test : Test) :
    (∃ p, p ≠ default ∧ wins test p) ↔ ∃ t, ¬ hasCounterplay test t := by
  constructor
  · rintro ⟨p, hp, hw⟩
    rcases (winning_fibre test p).mp hw with h | ⟨t, _, h⟩
    · exact False.elim (hp h)
    · exact ⟨t, h⟩
  · rintro ⟨t, h⟩
    refine ⟨prepend true t, ?_, (wins_optional_iff test t).mpr h⟩
    intro he
    have h0 := congrFun he 0
    contradiction

theorem second_policy_unique (test : Test)
    (h : ∀ x y, ¬ hasCounterplay test x → ¬ hasCounterplay test y → x = y)
    (x y : Bits) (hx : x ≠ default ∧ wins test x) (hy : y ≠ default ∧ wins test y) :
    x = y := by
  obtain ⟨sx, ex, hsx⟩ := ((winning_fibre test x).mp hx.2).resolve_left hx.1
  obtain ⟨sy, ey, hsy⟩ := ((winning_fibre test y).mp hy.2).resolve_left hy.1
  rw [ex, ey, h sx sy hsx hsy]

/-- The first reply digit either claims a tree branch (zero), or identifies
a nonzero bit of the optional policy tail. The latter test is delayed until
the bit is available. -/
def bootstrap (T : TreeTest) : Test
  | 0, _, _ => true
  | n + 1, p, q =>
    match q ⟨0, Nat.zero_lt_succ _⟩ with
    | 0 => T n (fun i => q i.succ)
    | k + 1 => if h : k < n + 1 then p ⟨k, h⟩ else true

def hasPath (T : TreeTest) : Prop := ∃ s : Moves, ∀ n, T n (initial s n) = true

theorem bootstrap_counterplay (T : TreeTest) (p : Bits) :
    hasCounterplay (bootstrap T) p ↔ (∃ k, p k = true) ∨ hasPath T := by
  constructor
  · rintro ⟨q, hq⟩
    cases htag : q 0 with
    | zero =>
      right
      refine ⟨tail q, fun n => ?_⟩
      change T n (fun i : Fin n => q (i.val + 1)) = true
      simpa [bootstrap, initial, htag] using hq (n + 1)
    | succ k =>
      left
      refine ⟨k, ?_⟩
      simpa [bootstrap, initial, htag] using hq (k + 1)
  · rintro (⟨k, hp⟩ | ⟨q, hq⟩)
    · refine ⟨prepend (k + 1) (fun _ => 0), fun n => ?_⟩
      cases n with
      | zero => rfl
      | succ n =>
        by_cases hk : k < n + 1
        · simpa [bootstrap, initial, prepend, hk] using hp
        · simp [bootstrap, initial, prepend, hk]
    · refine ⟨prepend 0 q, fun n => ?_⟩
      cases n with
      | zero => rfl
      | succ n => simpa [bootstrap, initial, prepend] using (show T n (fun i : Fin n => q i.val) = true from hq n)

theorem bootstrap_optional_iff (T : TreeTest) (p : Bits) :
    ¬ hasCounterplay (bootstrap T) p ↔ p = zeroBits ∧ ¬ hasPath T := by
  rw [bootstrap_counterplay]
  constructor
  · intro h
    refine ⟨?_, fun hp => h (Or.inr hp)⟩
    funext k
    cases he : p k
    · rfl
    · exact False.elim (h (Or.inl ⟨k, he⟩))
  · rintro ⟨rfl, h⟩ (⟨k, hk⟩ | ht)
    · contradiction
    · exact h ht

theorem bootstrap_second_policy_iff (T : TreeTest) :
    (∃ p, p ≠ default ∧ wins (bootstrap T) p) ↔ ¬ hasPath T := by
  rw [second_policy_iff]
  constructor
  · rintro ⟨p, hp⟩
    exact ((bootstrap_optional_iff T p).mp hp).2
  · intro h
    exact ⟨zeroBits, (bootstrap_optional_iff T zeroBits).mpr ⟨rfl, h⟩⟩

theorem bootstrap_second_policy_unique (T : TreeTest) (x y : Bits)
    (hx : x ≠ default ∧ wins (bootstrap T) x)
    (hy : y ≠ default ∧ wins (bootstrap T) y) : x = y :=
  second_policy_unique (bootstrap T)
    (fun a b ha hb =>
      ((bootstrap_optional_iff T a).mp ha).1.trans
        ((bootstrap_optional_iff T b).mp hb).1.symm) x y hx hy

end Manin.CheckpointAudit
