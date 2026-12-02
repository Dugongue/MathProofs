import Mathproof.Quantum.FourOutcomeCertificate
import Mathlib.Algebra.Group.Fin.Basic
import Mathlib.Tactic.FinCases


/-!
The universal parent normalization can be checked with kernel reduction.
Compress the Gram expansion in one generic outcome, then remove a setting
that occurs once in a word under the sum over all outcome assignments. Each
deletion divides that word's coefficient by four. The remaining exact
calculation is a small rational polynomial computation.
-/

set_option linter.unusedSectionVars false
namespace FourOutcomeTriple.KernelSort

universe u

def mergeFuel {α : Type u} (le : α → α → Bool) : Nat → List α → List α → List α
  | 0, xs, ys => xs ++ ys
  | _ + 1, [], ys => ys
  | _ + 1, xs, [] => xs
  | fuel + 1, x :: xs, y :: ys =>
    if le x y then x :: mergeFuel le fuel xs (y :: ys)
    else y :: mergeFuel le fuel (x :: xs) ys

theorem mergeFuel_perm {α : Type u} (le : α → α → Bool) (fuel : Nat) (xs ys : List α) :
    (mergeFuel le fuel xs ys).Perm (xs ++ ys) := by
  induction fuel generalizing xs ys with
  | zero => exact List.Perm.refl _
  | succ fuel ih =>
    cases xs with
    | nil => exact List.Perm.refl _
    | cons x xs =>
      cases ys with
      | nil => simp [mergeFuel]
      | cons y ys =>
        simp only [mergeFuel]
        split
        · exact (ih _ _).cons x
        · exact ((ih _ _).cons y).trans List.perm_middle.symm

def sortFuel {α : Type u} (le : α → α → Bool) : Nat → List α → List α
  | 0, xs => xs
  | _ + 1, [] => []
  | _ + 1, [x] => [x]
  | fuel + 1, x :: y :: xs =>
    let input := x :: y :: xs
    let half := input.length / 2
    mergeFuel le input.length (sortFuel le fuel (input.take half)) (sortFuel le fuel (input.drop half))

theorem sortFuel_perm {α : Type u} (le : α → α → Bool) (fuel : Nat) (xs : List α) :
    (sortFuel le fuel xs).Perm xs := by
  induction fuel generalizing xs with
  | zero => exact List.Perm.refl _
  | succ fuel ih =>
    cases xs with
    | nil => exact List.Perm.refl _
    | cons x xs =>
      cases xs with
      | nil => exact List.Perm.refl _
      | cons y xs =>
        simp only [sortFuel]
        refine (mergeFuel_perm le _ _ _).trans <| ((ih _).append (ih _)).trans ?_
        rw [List.take_append_drop]

end FourOutcomeTriple.KernelSort



namespace FourOutcomeTriple.Reflection

def cleanKernel (p : Poly) : Poly :=
  (gather (KernelSort.sortFuel wordLE 24 (reducedTerms p))).filter fun t => t.2 != Coeff.zero

theorem eval_cleanKernel {A : Type*} [Ring A] [Algebra ℝ A]
    (X : Letter → A)
    (hp : ∀ s i j, X (s,i) * X (s,j) = if i = j then X (s,i) else 0)
    (r : ℝ) (p : Poly) : eval r X (cleanKernel p) = eval r X p := by
  unfold cleanKernel
  rw [eval_filter, eval_gather]
  have h : eval r X (KernelSort.sortFuel wordLE 24 (reducedTerms p)) = eval r X (reducedTerms p) :=
    ((KernelSort.sortFuel_perm wordLE 24 (reducedTerms p)).map (termVal r X)).sum_eq
  exact h.trans (eval_reducedTerms X hp r p)

end FourOutcomeTriple.Reflection

namespace FourOutcomeTriple.SingletonNormalization

open Reflection
open scoped BigOperators

abbrev Assignment := Fin 3 → Fin 4
abbrev OtherAssignment (s : Fin 3) := {t : Fin 3 // t ≠ s} → Fin 4

private def assignAt (s : Fin 3) (a : Fin 4) (q : OtherAssignment s) : Assignment :=
  fun t => if h : t = s then a else q ⟨t,h⟩

private def splitAxis (s : Fin 3) : Assignment ≃ (OtherAssignment s × Fin 4) where
  toFun q := (fun t => q t.1, q s)
  invFun p := assignAt s p.2 p.1
  left_inv q := by
    funext t
    by_cases h : t = s
    · subst t
      simp [assignAt]
    · simp [assignAt,h]
  right_inv p := by
    rcases p with ⟨q,a⟩
    change (fun t => assignAt s a q t.1, assignAt s a q s) = (q,a)
    congr 1
    · funext t
      simp [assignAt, t.2]
    · simp [assignAt]

variable {A : Type*} [Ring A] [Algebra ℝ A]

private def twist (X : Letter → A) (q : Assignment) : Letter → A :=
  fun t => X (t.1,t.2 + q t.1)

private theorem wordVal_ignores_axis (X : Letter → A) (s : Fin 3)
    (u : Word) (hu : ∀ t ∈ u, t.1 ≠ s) (q : OtherAssignment s) (a b : Fin 4) :
    wordVal (twist X (assignAt s a q)) u = wordVal (twist X (assignAt s b q)) u := by
  unfold wordVal
  congr 1
  apply List.map_congr_left
  intro t ht
  simp [twist, assignAt, hu t ht]

def sumWord (X : Letter → A) (w : Word) : A :=
  ∑ q : Assignment, wordVal (twist X q) w

private theorem sumWord_split (X : Letter → A) (s : Fin 3) (w : Word) :
    sumWord X w =
      ∑ q : OtherAssignment s, ∑ a : Fin 4, wordVal (twist X (assignAt s a q)) w := by
  unfold sumWord
  calc
    (∑ q : Assignment, wordVal (twist X q) w) =
        ∑ p : OtherAssignment s × Fin 4, wordVal (twist X (assignAt s p.2 p.1)) w := by
      refine Fintype.sum_equiv (splitAxis s) _ _ ?_
      intro q
      change wordVal (twist X q) w = wordVal (twist X ((splitAxis s).symm ((splitAxis s) q))) w
      rw [Equiv.symm_apply_apply]
    _ = _ := Fintype.sum_prod_type _

/-- A mode occurring exactly once in a word can be deleted under the sum over all
outcome assignments, at a factor of four. -/
theorem sumWord_delete_singleton (X : Letter → A) (complete : ∀ s, ∑ a, X (s,a) = 1)
    (s : Fin 3) (b : Fin 4) (u v : Word)
    (hu : ∀ t ∈ u, t.1 ≠ s) (hv : ∀ t ∈ v, t.1 ≠ s) :
    (4 : ℕ) • sumWord X (u ++ (s,b) :: v) = sumWord X (u ++ v) := by
  rw [sumWord_split X s, sumWord_split X s, nsmul_eq_mul, Finset.mul_sum]
  refine Finset.sum_congr rfl fun q _ => ?_
  have hU (a : Fin 4) := wordVal_ignores_axis X s u hu q a 0
  have hV (a : Fin 4) := wordVal_ignores_axis X s v hv q a 0
  have hX (a : Fin 4) : twist X (assignAt s a q) (s,b) = X (s,b+a) := by
    simp [twist, assignAt]
  have hC : (∑ a : Fin 4, X (s,b+a)) = 1 :=
    (Equiv.sum_comp (Equiv.addLeft b) (fun t => X (s,t))).trans (complete s)
  simp_rw [wordVal_append, wordVal_cons, hU, hV, hX]
  rw [← Finset.mul_sum, ← Finset.sum_mul, hC, one_mul]
  simp [nsmul_eq_mul]

/-- Reducing successive letters from one setting is sound under the same outcome sum. -/
theorem sumWord_reduce (X : Letter → A)
    (hp : ∀ s i j, X (s,i) * X (s,j) = if i = j then X (s,i) else 0)
    (w : Word) :
    sumWord X w = ((reduce w).map (sumWord X)).getD 0 := by
  have h (q : Assignment) :
      ∀ s i j, (twist X q) (s,i) * (twist X q) (s,j) =
        if i = j then (twist X q) (s,i) else 0 := by
    intro s i j
    simp [twist, hp]
  calc
    sumWord X w = ∑ q : Assignment, ((reduce w).map (wordVal (twist X q))).getD 0 := by
      unfold sumWord
      exact Finset.sum_congr rfl fun q _ => reduce_sound (twist X q) (h q) w
    _ = _ := by cases e : reduce w <;> simp [sumWord]

end FourOutcomeTriple.SingletonNormalization




namespace FourOutcomeTriple.SingletonNormalization

open Reflection
open scoped BigOperators

private abbrev Split := Word × Letter × Word

private def splits : Word → List Split
  | [] => []
  | a :: w => ([], a, w) :: (splits w).map fun (u,b,v) => (a::u,b,v)

private theorem splits_sound (w : Word) (t : Split) (ht : t ∈ splits w) :
    w = t.1 ++ t.2.1 :: t.2.2 := by
  induction w generalizing t with
  | nil => simp [splits] at ht
  | cons a w ih =>
    simp only [splits, List.mem_cons, List.mem_map] at ht
    rcases ht with h | ⟨u,hu,h⟩
    · subst t
      rfl
    · subst t
      simp only [List.cons_append]
      exact congrArg (List.cons a) (ih u hu)

private def usable (t : Split) : Bool :=
  (t.1.all fun a => a.1 != t.2.1.1) &&
    (t.2.2.all fun a => a.1 != t.2.1.1)

private def step (t : Word × Coeff) : Poly :=
  match (splits t.1).find? usable with
  | none => [t]
  | some (u,_b,v) =>
    match reduce (u ++ v) with
    | none => []
    | some w => [(w, t.2.mul (Coeff.rat (1/4)))]

private def compressed : ℕ → Poly → Poly
  | 0, p => p
  | n + 1, p => compressed n (p.flatMap step)

section
variable {A : Type*} [Ring A] [Algebra ℝ A]

private abbrev Proj (X : Letter → A) :=
  ∀ (s : Fin 3) (i j : Fin 4), X (s,i) * X (s,j) = if i = j then X (s,i) else 0
private abbrev Complete (X : Letter → A) :=
  ∀ (s : Fin 3), ∑ (i : Fin 4), X (s,i) = 1

private theorem twist_projective (X : Letter → A) (hp : Proj X) (q : Assignment) :
    Proj (twist X q) := by
  intro s i j
  simp [twist,hp]

private noncomputable def sumEval (r : ℝ) (X : Letter → A) (p : Poly) : A :=
  (p.map fun t => algebraMap ℝ A (t.2.val r) * sumWord X t.1).sum

private theorem sumEval_cons (r : ℝ) (X : Letter → A) (t : Word × Coeff) (p : Poly) :
    sumEval r X (t::p) = algebraMap ℝ A (t.2.val r) * sumWord X t.1 + sumEval r X p := rfl

private theorem sumEval_eq (r : ℝ) (X : Letter → A) (p : Poly) :
    sumEval r X p = ∑ q : Assignment, eval r (twist X q) p := by
  induction p with
  | nil => simp [sumEval]
  | cons t p ih =>
    rw [sumEval_cons, ih]
    simp [termVal, sumWord, Finset.mul_sum, Finset.sum_add_distrib]

private theorem sumEval_clean (r : ℝ) (X : Letter → A) (hp : Proj X) (p : Poly) :
    sumEval r X (cleanKernel p) = sumEval r X p := by
  simp only [sumEval_eq]
  exact Finset.sum_congr rfl fun q _ =>
    eval_cleanKernel (twist X q) (twist_projective X hp q) r p

private theorem sumEval_step (r : ℝ) (hr : 8*r^3 - 6*r - 1 = 0)
    (X : Letter → A) (hp : Proj X) (hc : Complete X) (t : Word × Coeff) :
    sumEval r X (step t) = sumEval r X [t] := by
  rcases t with ⟨w,c⟩
  unfold step
  cases e : (splits w).find? usable with
  | none => rfl
  | some t =>
    rcases t with ⟨u,b,v⟩
    have hsplit := splits_sound w (u,b,v) (List.mem_of_find?_eq_some e)
    have huse := List.find?_some e
    have huv : (∀ a ∈ u, a.1 ≠ b.1) ∧ (∀ a ∈ v, a.1 ≠ b.1) := by
      simpa [usable, List.all_eq_true] using huse
    have hdel : (4 : ℕ) • sumWord X w = sumWord X (u++v) := by
      conv_lhs => rw [hsplit]
      exact sumWord_delete_singleton X hc b.1 b.2 u v huv.1 huv.2
    have hreduce := sumWord_reduce X hp (u ++ v)
    have hscale :
        algebraMap ℝ A ((1 : ℝ)/4) * ((reduce (u++v)).map (sumWord X)).getD 0 =
          sumWord X w := by
      rw [← hreduce, ← hdel, nsmul_eq_mul,
        show ((4 : ℕ) : A) = algebraMap ℝ A ((4 : ℕ) : ℝ) from (map_natCast (algebraMap ℝ A) 4).symm,
        ← mul_assoc, ← map_mul]
      norm_num
    cases er : reduce (u++v) with
    | none =>
      simp [er] at hscale
      simp [sumEval, er, ← hscale]
    | some z =>
      simp [er] at hscale
      simp [sumEval, er, Coeff.val_mul r hr, map_mul, mul_assoc, hscale]

private theorem sumEval_append (r : ℝ) (X : Letter → A) (p q : Poly) :
    sumEval r X (p ++ q) = sumEval r X p + sumEval r X q := by
  simp [sumEval, List.sum_append]

private theorem sumEval_pass (r : ℝ) (hr : 8*r^3 - 6*r - 1 = 0)
    (X : Letter → A) (hp : Proj X) (hc : Complete X) (p : Poly) :
    sumEval r X (p.flatMap step) = sumEval r X p := by
  induction p with
  | nil => rfl
  | cons t p ih =>
    rw [List.flatMap_cons, sumEval_append, ih, sumEval_step r hr X hp hc]
    simp [sumEval]

private theorem sumEval_compressed (r : ℝ) (hr : 8*r^3 - 6*r - 1 = 0)
    (X : Letter → A) (hp : Proj X) (hc : Complete X) (n : ℕ) (p : Poly) :
    sumEval r X (compressed n p) = sumEval r X p := by
  induction n generalizing p with
  | zero => rfl
  | succ n ih =>
    rw [compressed, ih, sumEval_pass r hr X hp hc]

end

private def normalized : Poly :=
  cleanKernel (compressed 6 (cleanKernel (parentExpr (0,0,0))))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 2500000 in
private theorem normalized_check : normalized = constant (Coeff.rat (1/64)) := by
  decide +kernel

#print axioms normalized_check


section

variable {A : Type*} [Ring A] [Algebra ℝ A] [StarRing A] [StarModule ℝ A]

private def outcomeEquiv : Assignment ≃ Outcome where
  toFun q := (q 0,q 1,q 2)
  invFun a := outcomeAt a
  left_inv q := by
    funext s
    fin_cases s <;> rfl
  right_inv a := by
    rcases a with ⟨i,j,k⟩
    rfl

private theorem eval_parent_twist (r : ℝ) (hr : 8*r^3 - 6*r - 1 = 0)
    (X : Letter → A) (hstar : ∀ t, star (X t) = X t) (q : Assignment) :
    eval r (twist X q) (parentExpr (0,0,0)) =
      eval r X (parentExpr (outcomeEquiv q)) := by
  have hAmp (n : Fin 9) :
      eval r (twist X q) (parentAmplitude (0,0,0) n) =
        eval r X (parentAmplitude (outcomeEquiv q) n) := by
    fin_cases n <;>
      simp [parentAmplitude, outcomeAt, outcomeEquiv, eval, termVal, wordVal, twist]
  unfold parentExpr
  rw [eval_gramExpr r hr (twist X q) (fun t => hstar _), eval_gramExpr r hr X hstar]
  simp_rw [hAmp]

theorem exact_normalization_compressed (r : ℝ) (hr : 8*r^3 - 6*r - 1 = 0)
    (X : Letter → A) (hp : Proj X) (hc : Complete X) (hstar : ∀ t, star (X t) = X t) :
    ∑ a : Outcome, eval r X (parentExpr a) = 1 := by
  have hsum : sumEval r X (parentExpr (0,0,0)) = ∑ a : Outcome, eval r X (parentExpr a) := by
    rw [sumEval_eq]
    exact Fintype.sum_equiv outcomeEquiv _ _ (eval_parent_twist r hr X hstar)
  have hnorm : sumEval r X normalized = sumEval r X (parentExpr (0,0,0)) := by
    unfold normalized
    rw [sumEval_clean r X hp, sumEval_compressed r hr X hp hc, sumEval_clean r X hp]
  have h64 : sumWord X [] = algebraMap ℝ A (64 : ℝ) := by
    simp [sumWord]
    exact (map_natCast (algebraMap ℝ A) 64).symm
  rw [← hsum, ← hnorm, normalized_check]
  change algebraMap ℝ A ((Coeff.rat (1/64)).val r) * sumWord X [] + 0 = 1
  rw [add_zero, Coeff.val_rat, h64, ← map_mul]
  norm_num

end

#print axioms exact_normalization_compressed

end FourOutcomeTriple.SingletonNormalization




