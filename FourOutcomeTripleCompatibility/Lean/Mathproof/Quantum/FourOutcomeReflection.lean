import Mathlib.Algebra.Star.Module
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Data.Real.Star
import Mathlib.Data.Fin.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

/-!
Sound reflection for cubic scalar coefficients and words in projective measurements.
The finite certificate checks only lists of coefficients. These lemmas interpret
the operations in an arbitrary real algebra.
-/
namespace FourOutcomeTriple.Reflection

abbrev Coeff := ℚ × ℚ × ℚ

namespace Coeff

def zero : Coeff := (0, 0, 0)
def one : Coeff := (1, 0, 0)
def c : Coeff := (0, 1, 0)
def rat (q : ℚ) : Coeff := (q, 0, 0)
def add (a b : Coeff) : Coeff := (a.1+b.1, a.2.1+b.2.1, a.2.2+b.2.2)
def mul (a b : Coeff) : Coeff :=
  let d3 := a.2.1*b.2.2 + a.2.2*b.2.1
  let d4 := a.2.2*b.2.2
  (a.1*b.1 + d3/8, a.1*b.2.1 + a.2.1*b.1 + 3*d3/4 + d4/8,
    a.1*b.2.2 + a.2.1*b.2.1 + a.2.2*b.1 + 3*d4/4)

noncomputable def val (r : ℝ) (a : Coeff) : ℝ :=
  (a.1 : ℝ) + (a.2.1 : ℝ)*r + (a.2.2 : ℝ)*r^2

@[simp] theorem val_zero (r : ℝ) : val r zero = 0 := by simp [val, zero]
@[simp] theorem val_one (r : ℝ) : val r one = 1 := by simp [val, one]
@[simp] theorem val_c (r : ℝ) : val r c = r := by simp [val, c]
@[simp] theorem val_rat (r : ℝ) (q : ℚ) : val r (rat q) = q := by simp [val, rat]
@[simp] theorem val_add (r : ℝ) (a b : Coeff) : val r (add a b) = val r a + val r b := by
  simp only [val, add, Rat.cast_add]
  ring

theorem val_mul (r : ℝ) (hr : 8*r^3 - 6*r - 1 = 0) (a b : Coeff) :
    val r (mul a b) = val r a * val r b := by
  simp only [val, mul, Rat.cast_add, Rat.cast_mul, Rat.cast_div, Rat.cast_ofNat]
  linear_combination
    (-((a.2.1 : ℝ)*(b.2.2 : ℝ)+(a.2.2 : ℝ)*(b.2.1 : ℝ))/8
       -(a.2.2 : ℝ)*(b.2.2 : ℝ)*r/8)*hr

end Coeff

abbrev Letter := Fin 3 × Fin 4
abbrev Word := List Letter
abbrev Poly := List (Word × Coeff)

def constant (a : Coeff) : Poly := [([],a)]
def letter (a : Letter) : Poly := [([a],Coeff.one)]
def plus (p q : Poly) : Poly := p ++ q
def times (p q : Poly) : Poly :=
  p.flatMap fun (u,a) => q.map fun (v,b) => (u ++ v, Coeff.mul a b)
def rev (p : Poly) : Poly := p.map fun (w,a) => (w.reverse,a)
def scale (a : Coeff) (p : Poly) : Poly := times (constant a) p

section Evaluation

variable {A : Type*} [Ring A] [Algebra ℝ A]

def wordVal (X : Letter → A) (w : Word) : A := (w.map X).prod
noncomputable def termVal (r : ℝ) (X : Letter → A) (t : Word × Coeff) : A :=
  algebraMap ℝ A (t.2.val r) * wordVal X t.1
noncomputable def eval (r : ℝ) (X : Letter → A) (p : Poly) : A := (p.map (termVal r X)).sum

@[simp] theorem wordVal_nil (X : Letter → A) : wordVal X [] = 1 := rfl
@[simp] theorem wordVal_cons (X : Letter → A) (a : Letter) (w : Word) :
    wordVal X (a::w) = X a * wordVal X w := rfl
@[simp] theorem wordVal_append (X : Letter → A) (u v : Word) :
    wordVal X (u ++ v) = wordVal X u * wordVal X v := by simp [wordVal]

@[simp] theorem eval_nil (r : ℝ) (X : Letter → A) : eval r X [] = 0 := rfl
@[simp] theorem eval_cons (r : ℝ) (X : Letter → A) (t) (p) :
    eval r X (t::p) = termVal r X t + eval r X p := rfl
@[simp] theorem eval_constant (r : ℝ) (X : Letter → A) (a) :
    eval r X (constant a) = algebraMap ℝ A (a.val r) := by simp [constant, termVal]
@[simp] theorem eval_letter (r : ℝ) (X : Letter → A) (a) : eval r X (letter a) = X a := by
  simp [letter, termVal]
@[simp] theorem eval_plus (r : ℝ) (X : Letter → A) (p q) :
    eval r X (plus p q) = eval r X p + eval r X q := by simp [eval, plus]

theorem termVal_mul (r : ℝ) (hr : 8*r^3 - 6*r - 1 = 0) (X : Letter → A)
    (u v : Word) (a b : Coeff) :
    termVal r X (u ++ v,a.mul b) = termVal r X (u,a) * termVal r X (v,b) := by
  simp only [termVal, Coeff.val_mul r hr, map_mul, wordVal_append]
  let α := algebraMap ℝ A (a.val r)
  let β := algebraMap ℝ A (b.val r)
  let U := wordVal X u
  let V := wordVal X v
  change (α * β) * (U * V) = (α * U) * (β * V)
  calc
    _ = α * ((β * U) * V) := by simp only [mul_assoc]
    _ = α * ((U * β) * V) := by rw [show β * U = U * β from Algebra.commutes _ _]
    _ = _ := by simp only [mul_assoc]

theorem eval_times (r : ℝ) (hr : 8*r^3 - 6*r - 1 = 0) (X : Letter → A) (p q) :
    eval r X (times p q) = eval r X p * eval r X q := by
  induction p with
  | nil => simp [times]
  | cons t p ih =>
    obtain ⟨u,a⟩ := t
    change eval r X (plus (q.map _) (times p q)) = _
    rw [eval_plus, ih, eval_cons, add_mul]
    congr 1
    clear ih
    change eval r X (q.map fun t => (u ++ t.1, a.mul t.2)) = _
    induction q with
    | nil => simp
    | cons s q ihq =>
      obtain ⟨v,b⟩ := s
      simp only [List.map_cons, eval_cons, mul_add, termVal_mul r hr, ihq]

theorem eval_scale (r : ℝ) (hr : 8*r^3 - 6*r - 1 = 0) (X : Letter → A) (a p) :
    eval r X (scale a p) = algebraMap ℝ A (a.val r) * eval r X p := by
  simp [scale, eval_times r hr]

end Evaluation

def reduce : Word → Option Word
  | [] => some []
  | a :: w => match reduce w with
    | none => none
    | some [] => some [a]
    | some (b::v) =>
        if a.1 = b.1 then
          if a.2 = b.2 then some (b::v) else none
        else some (a::b::v)

section Normalization

variable {A : Type*} [Ring A] [Algebra ℝ A]
variable (X : Letter → A)
variable (proj : ∀ s i j, X (s,i) * X (s,j) = if i = j then X (s,i) else 0)

include proj in
theorem reduce_sound (w : Word) :
    wordVal X w = ((reduce w).map (wordVal X)).getD 0 := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    rw [wordVal_cons, ih]
    cases h : reduce w with
    | none => simp [reduce, h]
    | some v =>
      cases v with
      | nil => simp [reduce, h]
      | cons b v =>
        obtain ⟨s,i⟩ := a
        obtain ⟨t,j⟩ := b
        by_cases hs : s = t
        · subst t
          by_cases hi : i = j
          · subst j
            simp [reduce, h, ← mul_assoc, proj]
          · simp [reduce, h, hi, ← mul_assoc, proj]
        · simp [reduce, h, hs]

def reducedTerms (p : Poly) : Poly :=
  p.filterMap fun (w,a) => (reduce w).map fun u => (u,a)

include proj in
theorem eval_reducedTerms (r : ℝ) (p : Poly) :
    eval r X (reducedTerms p) = eval r X p := by
  induction p with
  | nil => rfl
  | cons t p ih =>
    obtain ⟨w,a⟩ := t
    have hw := reduce_sound X proj w
    cases h : reduce w with
    | none => simp [reducedTerms, h, termVal, hw] at *; exact ih
    | some v => simp [reducedTerms, h, termVal, hw] at *; rw [ih]

def wordKey (w : Word) : Nat :=
  w.foldl (fun n t => 13*n + (4*t.1.val + t.2.val + 1)) 0

def wordLE (a b : Word × Coeff) : Bool := wordKey a.1 ≤ wordKey b.1

/-- Combine adjacent terms with the same word in a sorted polynomial. -/
def gatherStep (p : Poly) (t : Word × Coeff) : Poly :=
  match p with
  | [] => [t]
  | u :: q => if t.1 = u.1 then (t.1,t.2.add u.2) :: q else t :: u :: q

def gather (p : Poly) : Poly := p.reverse.foldl gatherStep []

theorem eval_gather (r : ℝ) (p : Poly) : eval r X (gather p) = eval r X p := by
  induction p with
  | nil => rfl
  | cons t p ih =>
    have hg : gather (t :: p) = gatherStep (gather p) t := by
      simp [gather, List.reverse_cons, List.foldl_append]
    rw [hg, eval_cons, ← ih]
    cases h : gather p with
    | nil => rfl
    | cons u q =>
      by_cases heq : t.1 = u.1
      · simp [gatherStep, heq, termVal, add_mul, add_assoc]
      · simp [gatherStep, heq]
def clean (p : Poly) : Poly :=
  (gather ((reducedTerms p).mergeSort wordLE)).filter fun t => t.2 != Coeff.zero

theorem eval_filter (r : ℝ) (p : Poly) :
    eval r X (p.filter fun t => t.2 != Coeff.zero) = eval r X p := by
  induction p with
  | nil => rfl
  | cons t p ih =>
    by_cases h : t.2 = Coeff.zero
    · simp [List.filter_cons, h, eval_cons, termVal, ih]
    · simp [List.filter_cons, h, ih]

include proj in
theorem eval_clean (r : ℝ) (p : Poly) : eval r X (clean p) = eval r X p := by
  unfold clean
  rw [eval_filter, eval_gather]
  have h : eval r X ((reducedTerms p).mergeSort wordLE) = eval r X (reducedTerms p) :=
    ((List.mergeSort_perm (reducedTerms p) wordLE).map (termVal r X)).sum_eq
  exact h.trans (eval_reducedTerms X proj r p)

include proj in
theorem eval_eq_of_clean_eq (r : ℝ) {p q : Poly} (h : clean p = clean q) :
    eval r X p = eval r X q := by
  rw [← eval_clean X proj r p, ← eval_clean X proj r q, h]

end Normalization

end FourOutcomeTriple.Reflection
namespace FourOutcomeTriple.Reflection

def wordSubst (Q : Letter → Poly) : Word → Poly
  | [] => constant Coeff.one
  | a :: w => times (Q a) (wordSubst Q w)

def subst (Q : Letter → Poly) (p : Poly) : Poly :=
  p.flatMap fun (w,a) => scale a (wordSubst Q w)

section

variable {A : Type*} [Ring A] [Algebra ℝ A]
variable (r : ℝ) (hr : 8*r^3 - 6*r - 1 = 0)

include hr in
theorem eval_wordSubst (X : Letter → A) (Q : Letter → Poly) (w : Word) :
    eval r X (wordSubst Q w) = wordVal (fun a => eval r X (Q a)) w := by
  induction w with
  | nil => simp [wordSubst]
  | cons a w ih => simp [wordSubst, eval_times r hr, ih]

include hr in
theorem eval_subst (X : Letter → A) (Q : Letter → Poly) (p : Poly) :
    eval r X (subst Q p) = eval r (fun a => eval r X (Q a)) p := by
  induction p with
  | nil => rfl
  | cons t p ih =>
    obtain ⟨w,a⟩ := t
    change eval r X (plus (scale a (wordSubst Q w)) (subst Q p)) = _
    rw [eval_plus, eval_scale r hr, eval_wordSubst r hr, ih]
    rfl

def eliminateLast (a : Letter) : Poly :=
  if a.2 = 3 then constant Coeff.one ++
    [([(a.1,0)],Coeff.rat (-1)), ([(a.1,1)],Coeff.rat (-1)), ([(a.1,2)],Coeff.rat (-1))]
  else letter a

theorem eval_eliminateLast (X : Letter → A)
    (hX : ∀ s, X (s,0) + X (s,1) + X (s,2) + X (s,3) = 1) (a : Letter) :
    eval r X (eliminateLast a) = X a := by
  obtain ⟨s,i⟩ := a
  by_cases h : i = 3
  · subst i
    simp [eliminateLast, constant, termVal]
    rw [← hX s]
    abel
  · simp [eliminateLast, h]

variable [StarRing A] [StarModule ℝ A]

theorem wordVal_reverse (X : Letter → A) (hX : ∀ a, star (X a) = X a) (w : Word) :
    wordVal X w.reverse = star (wordVal X w) := by
  induction w with
  | nil => simp
  | cons a w ih =>
    simp [List.reverse_cons, ih, hX, star_mul]

theorem eval_rev (X : Letter → A) (hX : ∀ a, star (X a) = X a) (p : Poly) :
    eval r X (rev p) = star (eval r X p) := by
  induction p with
  | nil => simp [rev]
  | cons t p ih =>
    obtain ⟨w,a⟩ := t
    change eval r X ((w.reverse,a) :: rev p) = _
    rw [eval_cons, eval_cons, star_add, ih]
    congr 1
    rw [termVal, termVal, wordVal_reverse X hX, star_mul, ← algebraMap_star_comm]
    exact Algebra.commutes _ _

end
end FourOutcomeTriple.Reflection



