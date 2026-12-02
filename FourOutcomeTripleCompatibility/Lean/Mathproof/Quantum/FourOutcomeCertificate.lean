import Mathlib.Algebra.BigOperators.Fin
import Mathproof.Quantum.FourOutcomeReflection
import Mathproof.Quantum.FourOutcomeGramData

namespace FourOutcomeTriple
open Reflection

abbrev Outcome := Fin 4 × Fin 4 × Fin 4

def outcomeAt (a : Outcome) (s : Fin 3) : Fin 4 :=
  ![a.1, a.2.1, a.2.2] s

def zCoeff (i j : Fin 9) : Coeff :=
  let (a,b,c) := (zData[i.val]!)[j.val]!
  ((a : ℚ) / zDen, (b : ℚ) / zDen, (c : ℚ) / zDen)

def wCoeff (i j : Fin 106) : Coeff :=
  let (a,b,c) := (wData[i.val]!)[j.val]!
  ((a : ℚ) / wDen, (b : ℚ) / wDen, (c : ℚ) / wDen)

def bCoeff (i : Fin 170) (j : Fin 106) : Coeff :=
  Coeff.rat ((((bData[i.val]!)[j.val]! : ℤ) : ℚ) / bDen)

def parentAmplitude (a : Outcome) (i : Fin 9) : Poly :=
  let X (j : Fin 3) : Letter := (j, outcomeAt a j)
  let f (x y z : Fin 3) : Poly :=
    [([X x],( -1/4, 0, 1)), ([X x,X y],Coeff.c), ([X x,X z],Coeff.c),
      ([X x,X y,X z],Coeff.one), ([X x,X z,X y],Coeff.one)]
  let h (x y : Fin 3) : Poly :=
    [([X x,X y,X x],Coeff.one), ([X x],Coeff.rat (-1/4))]
  ![f 0 1 2, f 1 0 2, f 2 0 1, h 0 1, h 0 2, h 1 0, h 1 2, h 2 0, h 2 1] i

def polySum {ι : Type*} (xs : List ι) (f : ι → Poly) : Poly := xs.flatMap f

def gramExpr (n : ℕ) (g : Fin n → Fin n → Coeff) (f : Fin n → Poly) : Poly :=
  let fs := Array.ofFn f
  let atF (i : Fin n) := fs[i.val]'(by simpa [fs] using i.isLt)
  polySum (List.finRange n) fun i =>
    polySum (List.finRange n) fun j =>
      if g i j = Coeff.zero then [] else scale (g i j) (times (rev (atF i)) (atF j))

def parentExpr (a : Outcome) : Poly := gramExpr 9 zCoeff (parentAmplitude a)

def alphabet : List Letter := [(0,0),(1,0),(1,1),(1,2),(2,0),(2,1),(2,2)]

def wordsOfLen : ℕ → List Word
  | 0 => [[]]
  | n+1 => alphabet.flatMap fun a => (wordsOfLen n).filterMap fun
      | [] => some [a]
      | b::w => if a.1 = b.1 then none else some (a::b::w)

def words : Array Word :=
  (wordsOfLen 0 ++ wordsOfLen 1 ++ wordsOfLen 2 ++ wordsOfLen 3).toArray

def contactAmplitude (j : Fin 106) : Poly :=
  (List.finRange 170).filterMap fun i =>
    let a := bCoeff i j
    if a = Coeff.zero then none else some (words[i.val]!,a)

def residualExpr : Poly := gramExpr 106 wCoeff contactAmplitude

def allOutcomes : List Outcome :=
  (List.finRange 4).flatMap fun a => (List.finRange 4).flatMap fun b =>
    (List.finRange 4).map fun d => (a,b,d)

def baseMarginalExpr : Poly :=
  polySum (allOutcomes.filter fun a => a.1 == 0) parentExpr

def etaCoeff : Coeff := (1/3,1/3,0)

def elimClean (p : Poly) : Poly := clean (subst eliminateLast (clean p))

section Interpretation

variable {A : Type*} [Ring A] [Algebra ℝ A] [StarRing A] [StarModule ℝ A]
variable (r : ℝ) (hr : 8*r^3 - 6*r - 1 = 0) (X : Letter → A)

theorem eval_polySum {ι : Type*} (xs : List ι) (f : ι → Poly) :
    eval r X (polySum xs f) = (xs.map fun i => eval r X (f i)).sum := by
  induction xs with
  | nil => rfl
  | cons i xs ih =>
    change eval r X (plus (f i) (polySum xs f)) = _
    simp [ih]

include hr in
theorem eval_gramExpr (hX : ∀ a, star (X a) = X a) (n : ℕ)
    (g : Fin n → Fin n → Coeff) (f : Fin n → Poly) :
    eval r X (gramExpr n g f) =
      ∑ i, ∑ j, algebraMap ℝ A ((g i j).val r) * (star (eval r X (f i)) * eval r X (f j)) := by
  unfold gramExpr
  simp only [eval_polySum, ← Fin.sum_univ_def, Array.getElem_ofFn]
  congr 1
  ext i
  congr 1
  ext j
  by_cases h : g i j = Coeff.zero
  · simp [h]
  · simp [h, eval_scale r hr, eval_times r hr, eval_rev r X hX]

include hr in
theorem eval_elimClean
    (hp : ∀ s i j, X (s,i) * X (s,j) = if i = j then X (s,i) else 0)
    (hc : ∀ s, X (s,0) + X (s,1) + X (s,2) + X (s,3) = 1) (p : Poly) :
    eval r X (elimClean p) = eval r X p := by
  unfold elimClean
  rw [eval_clean X hp, eval_subst r hr, show (fun a => eval r X (eliminateLast a)) = X from
    funext (eval_eliminateLast r X hc), eval_clean X hp]

end Interpretation
end FourOutcomeTriple

namespace FourOutcomeTriple
open Reflection

def margExpr (x : Fin 3) (i : Fin 4) : Poly :=
  polySum (allOutcomes.filter fun a => outcomeAt a x == i) parentExpr

def renamedContact (x : Fin 3) (i : Fin 4) (j : Fin 106) : Poly :=
  (contactAmplitude j).map fun (w,a) =>
    (w.map (fun t => (t.1 + x, if t.1 = 0 then t.2 + i else t.2)),a)

def targetMarg (x : Fin 3) (i : Fin 4) : Poly :=
  plus (scale etaCoeff (letter (x,i))) (gramExpr 106 wCoeff (renamedContact x i))

theorem outcomes_nodup : allOutcomes.Nodup := by decide +kernel
theorem outcomes_toFinset : allOutcomes.toFinset = Finset.univ := by decide +kernel

section
variable {A : Type*} [Ring A] [Algebra ℝ A] [StarRing A] [StarModule ℝ A]
variable (r : ℝ) (hr : 8*r^3 - 6*r - 1 = 0) (X : Letter → A)

theorem eval_all (f : Outcome → Poly) :
    eval r X (polySum allOutcomes f) = ∑ a : Outcome, eval r X (f a) := by
  rw [eval_polySum, ← outcomes_toFinset, List.sum_toFinset _ outcomes_nodup]

theorem eval_margExpr (x : Fin 3) (i : Fin 4) :
    eval r X (margExpr x i) = ∑ a ∈ Finset.univ.filter (fun a : Outcome => outcomeAt a x = i),
      eval r X (parentExpr a) := by
  rw [margExpr, eval_polySum]
  have hn := outcomes_nodup.filter (fun a => outcomeAt a x == i)
  rw [← List.sum_toFinset _ hn]
  congr 1
  ext a
  simp [← outcomes_toFinset]

theorem eval_eta : etaCoeff.val r = (1+r)/3 := by
  norm_num [etaCoeff, Coeff.val]
  ring

include hr in
theorem exact_normalization_from_check
    (hp : ∀ s i j, X (s,i) * X (s,j) = if i = j then X (s,i) else 0)
    (hc : ∀ s, X (s,0) + X (s,1) + X (s,2) + X (s,3) = 1)
    (h : elimClean (polySum allOutcomes parentExpr) = elimClean (constant Coeff.one)) :
    (∑ a : Outcome, eval r X (parentExpr a)) = 1 := by
  rw [← eval_all, ← eval_elimClean r hr X hp hc, h, eval_elimClean r hr X hp hc]
  simp

include hr in
theorem exact_marginal_from_check
    (hp : ∀ s i j, X (s,i) * X (s,j) = if i = j then X (s,i) else 0)
    (hc : ∀ s, X (s,0) + X (s,1) + X (s,2) + X (s,3) = 1)
    (x : Fin 3) (i : Fin 4)
    (h : elimClean (margExpr x i) = elimClean (targetMarg x i)) :
    (∑ a ∈ Finset.univ.filter (fun a : Outcome => outcomeAt a x = i),
        eval r X (parentExpr a)) =
      algebraMap ℝ A ((1+r)/3) * X (x,i) +
        eval r X (gramExpr 106 wCoeff (renamedContact x i)) := by
  rw [← eval_margExpr, ← eval_elimClean r hr X hp hc, h, eval_elimClean r hr X hp hc]
  simp [targetMarg, eval_scale r hr, eval_eta]

end
end FourOutcomeTriple




