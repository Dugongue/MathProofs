import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Algebra.Polynomial.Degree.Support

/-!
# A polynomial output-length bound for certified TM2 transducers

A TM2 step can execute a finite tree of stack instructions. Count the maximum number of
pushes along one branch, then take the maximum over all program labels. Each outer step
can increase any particular stack by at most this fixed machine-dependent number.
-/

set_option autoImplicit false

namespace FortnowGrochow.TM2Length

open Turing StateTransition

private def pushes {K : Type} {Γ : K → Type} {Λ σ : Type} : TM2.Stmt Γ Λ σ → ℕ
  | .push _ _ q => pushes q + 1
  | .peek _ _ q | .pop _ _ q | .load _ q => pushes q
  | .branch _ q r => max (pushes q) (pushes r)
  | .goto _ | .halt => 0

private theorem stepAux_length {K : Type} {Γ : K → Type} {Λ σ : Type} [DecidableEq K]
    (q : TM2.Stmt Γ Λ σ) (v : σ) (s : ∀ k, List (Γ k)) (j : K) :
    ((TM2.stepAux q v s).stk j).length ≤ (s j).length + pushes q := by
  induction q generalizing v s with
  | push k f q ih =>
    have h := ih v (Function.update s k (f v :: s k))
    have hupdate : ((Function.update s k (f v :: s k)) j).length ≤ (s j).length + 1 := by
      by_cases hj : j = k
      · subst j
        simp
      · simp [Function.update_of_ne hj]
    simp only [TM2.stepAux, pushes]
    exact (h.trans (Nat.add_le_add_right hupdate (pushes q))).trans_eq (by omega)
  | peek k f q ih => simpa only [TM2.stepAux, pushes] using ih (f v (s k).head?) s
  | pop k f q ih =>
    have h := ih (f v (s k).head?) (Function.update s k (s k).tail)
    have hupdate : ((Function.update s k (s k).tail) j).length ≤ (s j).length := by
      by_cases hj : j = k
      · subst j
        simp only [Function.update_self, List.length_tail]
        omega
      · simp [Function.update_of_ne hj]
    simpa only [TM2.stepAux, pushes] using h.trans (Nat.add_le_add_right hupdate (pushes q))
  | load f q ih => simpa only [TM2.stepAux, pushes] using ih (f v) s
  | branch f q r ihq ihr =>
    cases h : f v
    · simpa only [TM2.stepAux, h, Bool.cond_false, pushes] using
        (ihr v s).trans (Nat.add_le_add_left (le_max_right (pushes q) (pushes r)) ((s j).length))
    · simpa only [TM2.stepAux, h, Bool.cond_true, pushes] using
        (ihq v s).trans (Nat.add_le_add_left (le_max_left (pushes q) (pushes r)) ((s j).length))
  | goto f => simp
  | halt => simp

/-- Upper bound on the number of symbol pushes in one outer transition. -/
def stepGrowth (tm : FinTM2) : ℕ :=
  letI := tm.ΛFin
  Finset.univ.sup (fun l => pushes (tm.m l))

theorem step_length (tm : FinTM2) {a b : tm.Cfg} (h : tm.step a = some b) (j : tm.K) :
    (b.stk j).length ≤ (a.stk j).length + stepGrowth tm := by
  rcases a with ⟨l, v, s⟩
  cases l with
  | none => simp [FinTM2.step, TM2.step] at h
  | some l =>
    change some (TM2.stepAux (tm.m l) v s) = some b at h
    cases Option.some.inj h
    have hp : pushes (tm.m l) ≤ stepGrowth tm := by
      letI := tm.ΛFin
      exact Finset.le_sup (f := fun l => pushes (tm.m l)) (Finset.mem_univ l)
    exact (stepAux_length (tm.m l) v s j).trans (Nat.add_le_add_left hp _)

theorem evalsToInTime_length (tm : FinTM2) (step : tm.Cfg → Option tm.Cfg)
    (step_le : ∀ a b : tm.Cfg, step a = some b → ∀ j : tm.K,
      (b.stk j).length ≤ (a.stk j).length + stepGrowth tm)
    {a b : tm.Cfg} {n : ℕ} (h : EvalsToInTime step a (some b) n) (j : tm.K) :
    (b.stk j).length ≤ (a.stk j).length + stepGrowth tm * n := by
  have hnone (t : ℕ) : (flip bind step)^[t] (none : Option tm.Cfg) = none := by
    induction t with
    | zero => rfl
    | succ t ih =>
      rw [Function.iterate_succ_apply]
      exact ih
  have run {a b : tm.Cfg} {s : ℕ} (hs : (flip bind step)^[s] (some a) = some b) :
      (b.stk j).length ≤ (a.stk j).length + stepGrowth tm * s := by
    induction s generalizing a with
    | zero =>
      change some a = some b at hs
      cases Option.some.inj hs
      simp
    | succ s ih =>
      rw [Function.iterate_succ_apply] at hs
      change (flip bind step)^[s] (step a) = some b at hs
      cases ha : step a with
      | none =>
        rw [ha, hnone] at hs
        contradiction
      | some c =>
        rw [ha] at hs
        have hc := ih hs
        have ha := step_le a c ha j
        rw [Nat.mul_succ]
        omega
  exact (run h.evals_in_steps).trans <|
    Nat.add_le_add_left (Nat.mul_le_mul_left _ h.steps_le_m) _

private theorem init_length (tm : FinTM2) (l : List (tm.Γ tm.k₀)) (j : tm.K) :
    ((initList tm l).stk j).length ≤ l.length := by
  by_cases hj : j = tm.k₀
  · subst j
    simp [initList]
  · simp [initList, hj]

/-- The output length is bounded by the input length plus the clock times fixed step growth. -/
theorem output_length_of_step_le (tm : FinTM2) (step : tm.Cfg → Option tm.Cfg)
    (step_le : ∀ a b : tm.Cfg, step a = some b → ∀ j : tm.K,
      (b.stk j).length ≤ (a.stk j).length + stepGrowth tm)
    {l : List (tm.Γ tm.k₀)} {r : List (tm.Γ tm.k₁)} {n : ℕ}
    (h : EvalsToInTime step (initList tm l) (some (haltList tm r)) n) :
    r.length ≤ l.length + stepGrowth tm * n := by
  have hb := evalsToInTime_length tm step step_le h tm.k₁
  simp only [haltList, dite_true] at hb
  exact hb.trans (Nat.add_le_add_right (init_length tm l tm.k₁) _)

/-- The output length of an ordinary TM2 computation, for any supplied clock. -/
theorem output_length (tm : FinTM2) {l : List (tm.Γ tm.k₀)} {r : List (tm.Γ tm.k₁)}
    {n : ℕ} (h : TM2OutputsInTime tm l (some r) n) :
    r.length ≤ l.length + stepGrowth tm * n :=
  output_length_of_step_le tm tm.step (fun _ _ hs j => step_length tm hs j) h

/-- Certified polynomial-time transducers have polynomially bounded output length. -/
theorem poly_output_length {α β Γ₀ Γ₁ : Type} {ea : α → List Γ₀} {eb : β → List Γ₁}
    {f : α → β} (machine : TM2ComputableInPolyTime ea eb f) :
    ∃ p : Polynomial ℕ, ∀ x, (eb (f x)).length ≤ p.eval (ea x).length := by
  refine ⟨Polynomial.X + Polynomial.C (stepGrowth machine.tm) * machine.time, fun x => ?_⟩
  simpa only [List.length_map, Polynomial.eval_add, Polynomial.eval_X, Polynomial.eval_mul,
    Polynomial.eval_C] using output_length machine.tm (machine.outputsFun x)

/-- Put a natural-coefficient polynomial in the fixed-clock form used in length arguments. -/
theorem exists_monomial_bound (p : Polynomial ℕ) :
    ∃ C k : ℕ, 1 ≤ C ∧ 1 ≤ k ∧ ∀ n : ℕ, p.eval n ≤ C * (n + 1) ^ k := by
  refine ⟨p.eval 1 + 1, p.natDegree + 1, by omega, by omega, fun n => ?_⟩
  have hs (i : ℕ) (hi : i ∈ p.support) : n ^ i ≤ (n + 1) ^ (p.natDegree + 1) :=
    (Nat.pow_le_pow_left (Nat.le_succ n) i).trans <|
      Nat.pow_le_pow_right (Nat.succ_pos n)
        ((Polynomial.le_natDegree_of_mem_supp i hi).trans (Nat.le_succ _))
  calc
    p.eval n = ∑ i ∈ p.support, p.coeff i * n ^ i := by
      rw [Polynomial.eval_eq_sum, Polynomial.sum_def]
    _ ≤ ∑ i ∈ p.support, p.coeff i * (n + 1) ^ (p.natDegree + 1) :=
      Finset.sum_le_sum fun i hi => Nat.mul_le_mul_left _ (hs i hi)
    _ = p.eval 1 * (n + 1) ^ (p.natDegree + 1) := by
      rw [← Finset.sum_mul]
      congr 1
      simp [Polynomial.eval_eq_sum, Polynomial.sum_def]
    _ ≤ (p.eval 1 + 1) * (n + 1) ^ (p.natDegree + 1) :=
      Nat.mul_le_mul_right _ (Nat.le_succ _)

end FortnowGrochow.TM2Length