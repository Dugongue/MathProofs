import Mathlib.Computability.Halting
import Mathlib.Logic.Function.Iterate

open Nat.Partrec (Code)
open Nat.Partrec.Code

namespace ReflectingRays

abbrev State := Code × ℕ × Bool

def wall (c : Code) (n : ℕ) := (evaln n c 0).isSome

/-- Exchange the two ends of each open edge. Closed edges fix both ends. -/
def edge (s : State) : State :=
  let c := s.1
  let n := s.2.1
  cond s.2.2
    (cond (wall c n) s (c, n.succ, false))
    (cond (n == 0) s (cond (wall c n.pred) s (c, n.pred, true)))

def turn (s : State) : State := (s.1, s.2.1, !s.2.2)

def step := turn ∘ edge

theorem edge_twice : Function.Involutive edge := by
  rintro ⟨c, n, b⟩
  cases b
  · cases n with
    | zero => rfl
    | succ n => cases h : wall c n <;> simp [edge, h]
  · cases h : wall c n <;> simp [edge, h]

theorem turn_twice : Function.Involutive turn := by
  rintro ⟨c, n, b⟩
  cases b <;> rfl

open Primrec in
theorem edge_rule : Primrec edge := by
  have c : Primrec (fun s : State => s.1) := fst
  have n : Primrec (fun s : State => s.2.1) := fst.comp snd
  have b : Primrec (fun s : State => s.2.2) := snd.comp snd
  have w : ∀ {u : State → ℕ}, Primrec u → Primrec (fun s => wall s.1 (u s)) :=
    fun hu => option_isSome.comp (primrec_evaln.comp ((hu.pair c).pair (const 0)))
  have p := pred.comp n
  exact Primrec.cond b
    (Primrec.cond (w n) Primrec.id (c.pair ((succ.comp n).pair (const false))))
    (Primrec.cond (Primrec.beq.comp n (const 0)) Primrec.id
      (Primrec.cond (w p) Primrec.id (c.pair (p.pair (const true)))))

open Primrec in
theorem turn_rule : Primrec turn :=
  fst.pair ((fst.comp snd).pair (Primrec.not.comp (snd.comp snd)))

theorem out (c : Code) (n : ℕ) (h : ∀ i < n, wall c i = false) :
    step^[n] (c, 0, true) = (c, n, true) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih (fun i hi => h i (by omega))]
    simp [step, turn, edge, h n (by omega)]

theorem back (c : Code) (k : ℕ) (h : ∀ i < k, wall c i = false)
    (hk : wall c k = true) (j : ℕ) (hj : j ≤ k) :
    step^[k + 1 + j] (c, 0, true) = (c, k - j, false) := by
  induction j with
  | zero =>
    rw [Nat.add_zero, Function.iterate_succ_apply', out c k h]
    simp [step, edge, turn, hk]
  | succ j ih =>
    rw [Nat.add_succ, Function.iterate_succ_apply', ih (by omega),
      show k - j = (k - (j + 1)).succ by omega]
    simp [step, edge, turn, h (k - (j + 1)) (by omega)]

theorem first_return (c : Code) (k : ℕ) (h : ∀ i < k, wall c i = false)
    (hk : wall c k = true) :
    step^[2 * (k + 1)] (c, 0, true) = (c, 0, true) ∧
    ∀ t, 0 < t → t < 2 * (k + 1) → step^[t] (c, 0, true) ≠ (c, 0, true) := by
  constructor
  · rw [show 2 * (k + 1) = (k + 1 + k).succ by omega,
        Function.iterate_succ_apply', back c k h hk k le_rfl, Nat.sub_self]
    rfl
  · intro t ht ht'
    by_cases e : t ≤ k
    · rw [out c t (fun i hi => h i (by omega))]
      simp [Nat.ne_of_gt ht]
    · rw [show t = k + 1 + (t - (k + 1)) by omega, back c k h hk _ (by omega)]
      simp

theorem exists_wall (c : Code) : (∃ n, wall c n = true) ↔ (eval c 0).Dom := by
  simp only [wall, Option.isSome_iff_exists, Part.dom_iff_mem, evaln_complete]
  exact exists_comm

theorem returns (c : Code) :
    (∃ t : ℕ, 0 < t ∧ step^[t] (c, 0, true) = (c, 0, true)) ↔ (eval c 0).Dom := by
  rw [← exists_wall]
  constructor
  · rintro ⟨t, ht, eq⟩
    by_contra hn
    have h : ∀ i < t, wall c i = false := by
      intro i _
      cases e : wall c i
      · rfl
      · exact (hn ⟨i, e⟩).elim
    rw [out c t h] at eq
    simp [Nat.ne_of_gt ht] at eq
  · intro h
    have h' : ∀ i < Nat.find h, wall c i = false := by
      intro i hi
      cases e : wall c i
      · rfl
      · exact (Nat.find_min h hi e).elim
    exact ⟨2 * (Nat.find h + 1), by omega, (first_return c _ h' (Nat.find_spec h)).1⟩

end ReflectingRays

open ReflectingRays

theorem fixed_permutation :
    ∃ f g : (Code × ℕ × Bool) → (Code × ℕ × Bool),
      Primrec f ∧ Primrec g ∧ Function.LeftInverse g f ∧ Function.RightInverse g f ∧
      (∀ c : Code, (∃ t : ℕ, 0 < t ∧ f^[t] (c, 0, true) = (c, 0, true)) ↔ (eval c 0).Dom) ∧
      ¬ComputablePred (fun c : Code => ∃ t : ℕ, 0 < t ∧ f^[t] (c, 0, true) = (c, 0, true)) := by
  refine ⟨step, edge ∘ turn, turn_rule.comp edge_rule, edge_rule.comp turn_rule,
    ?_, ?_, returns, ?_⟩
  · intro s
    simp only [step, Function.comp_apply, turn_twice _, edge_twice _]
  · intro s
    simp only [step, Function.comp_apply, edge_twice _, turn_twice _]
  · intro h
    exact ComputablePred.halting_problem 0 (h.of_eq returns)
