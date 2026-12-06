import TM2OutputLength

/-!
# Bit-oracle transducers with finite TM2 control

Queries read the current contents of a designated finite-alphabet stack. The oracle response
selects one of two machine labels and does not replace a stack by an uncharged string.
Writing requests and outputs uses the usual TM2 stack instructions.
-/

set_option autoImplicit false

namespace FortnowGrochow.OracleTM2

open Turing StateTransition
open FortnowGrochow.TM2Length

abbrev Word := List Bool
abbrev Oracle := Word → Bool

structure Machine extends FinTM2 where
  queryStack : K
  queryAlphabet : Γ queryStack ≃ Bool
  queryLabels : Λ → Option (Λ × Λ)

def Machine.step (m : Machine) (A : Oracle) (c : m.toFinTM2.Cfg) :
    Option m.toFinTM2.Cfg :=
  match c.l with
  | none => none
  | some label =>
    match m.queryLabels label with
    | none => m.toFinTM2.step c
    | some (onFalse, onTrue) =>
      some { c with l := some (if A ((c.stk m.queryStack).map m.queryAlphabet) then onTrue
        else onFalse) }

theorem Machine.step_length (m : Machine) (A : Oracle) {c d : m.toFinTM2.Cfg}
    (h : m.step A c = some d) (j : m.K) :
    (d.stk j).length ≤ (c.stk j).length + stepGrowth m.toFinTM2 := by
  cases hl : c.l with
  | none => simp [Machine.step, hl] at h
  | some l =>
    cases hq : m.queryLabels l with
    | none =>
      have h' : m.toFinTM2.step c = some d := by simpa [Machine.step, hl, hq] using h
      exact TM2Length.step_length m.toFinTM2 h' j
    | some branches =>
      rcases branches with ⟨onFalse, onTrue⟩
      simp only [Machine.step, hl, hq] at h
      cases Option.some.inj h
      exact Nat.le_add_right _ _

/-- A relative function certificate uses a finite machine with access to the language oracle and
a polynomial clock in the input length. The function specification is relative to that oracle. -/
structure ComputableInPolyTime {α β : Type} (A : Oracle) (input : α → Word) (output : β → Word)
    (f : α → β) where
  machine : Machine
  inputAlphabet : machine.Γ machine.k₀ ≃ Bool
  outputAlphabet : machine.Γ machine.k₁ ≃ Bool
  time : Polynomial ℕ
  computes : ∀ x, EvalsToInTime (machine.step A)
    (initList machine.toFinTM2 ((input x).map inputAlphabet.symm))
    (some (haltList machine.toFinTM2 ((output (f x)).map outputAlphabet.symm)))
    (time.eval (input x).length)

abbrev FP (A : Oracle) (f : Word → Word) : Prop :=
  Nonempty (ComputableInPolyTime A id id f)

def P (A : Oracle) : Set (Word → Bool) :=
  {L | Nonempty (ComputableInPolyTime A id (fun b => [b]) L)}

theorem ComputableInPolyTime.output_length {α β : Type} {A : Oracle} {input : α → Word}
    {output : β → Word} {f : α → β} (cert : ComputableInPolyTime A input output f) :
    ∃ p : Polynomial ℕ, ∀ x, (output (f x)).length ≤ p.eval (input x).length := by
  refine ⟨Polynomial.X + Polynomial.C (stepGrowth cert.machine.toFinTM2) * cert.time, fun x => ?_⟩
  have h := output_length_of_step_le cert.machine.toFinTM2 (cert.machine.step A)
    (fun _ _ hs j => cert.machine.step_length A hs j) (cert.computes x)
  simpa only [List.length_map, Polynomial.eval_add, Polynomial.eval_X, Polynomial.eval_mul,
    Polynomial.eval_C] using h

def Machine.oracleFree (tm : FinTM2) (e : tm.Γ tm.k₀ ≃ Bool) : Machine where
  toFinTM2 := tm
  queryStack := tm.k₀
  queryAlphabet := e
  queryLabels := fun _ => none

theorem Machine.oracleFree_step (tm : FinTM2) (e : tm.Γ tm.k₀ ≃ Bool) (A : Oracle) :
    (Machine.oracleFree tm e).step A = tm.step := by
  funext c
  rcases c with ⟨l, v, s⟩
  cases l <;> rfl

/-- A certified ordinary bit transducer can be used unchanged relative to any oracle. -/
def ComputableInPolyTime.of_ordinary {α β : Type} {input : α → Word} {output : β → Word}
    {f : α → β} (A : Oracle) (h : TM2ComputableInPolyTime input output f) :
    ComputableInPolyTime A input output f where
  machine := Machine.oracleFree h.tm h.inputAlphabet
  inputAlphabet := h.inputAlphabet
  outputAlphabet := h.outputAlphabet
  time := h.time
  computes := by
    intro x
    rw [Machine.oracleFree_step]
    exact h.outputsFun x

end FortnowGrochow.OracleTM2