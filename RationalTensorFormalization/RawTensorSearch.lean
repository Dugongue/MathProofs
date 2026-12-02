import RationalCode
import Search
import TensorEncoding
import Mathlib.Algebra.BigOperators.Fin

namespace RationalTensorComputability

open Primrec
open scoped BigOperators

abbrev RawMatrix := List (List RationalCode)
abbrev RawTensor := List RawMatrix
abbrev RawInput := ℕ × ℕ × ℕ × RawTensor × RawTensor
abbrev RawWitness := (RawMatrix × RawMatrix) × (RawMatrix × RawMatrix) × (RawMatrix × RawMatrix)

def matrixEntry (A : RawMatrix) (i j : ℕ) : RationalCode :=
  (A.getD i []).getD j RationalCode.zero

def tensorEntry (T : RawTensor) (i j k : ℕ) : RationalCode :=
  matrixEntry (T.getD i []) j k

def decodeMatrix (n : ℕ) (A : RawMatrix) : RationalTensorTI.Square n ℚ :=
  Matrix.of fun i j => (matrixEntry A i j).value

def decodeTensor (n m l : ℕ) (T : RawTensor) : RationalTensorTI.Tensor n m l ℚ :=
  fun i j k => (tensorEntry T i j k).value

/-- A uniform decision statement. The three dimensions are part of the input. -/
def rationalTensorIsomorphism : RawInput → Prop
  | (n, m, l, T, U) => RationalTensorTI.Isomorphic (decodeTensor n m l T) (decodeTensor n m l U)

def sumOver (n : ℕ) (f : ℕ → RationalCode) : RationalCode :=
  Nat.rec RationalCode.zero (fun i a => a.plus (f i)) n

def allOver (n : ℕ) (f : ℕ → Bool) : Bool :=
  Nat.rec true (fun i b => b && f i) n

open RationalCode (value zero one plus times equal)

theorem value_sumOver (n : ℕ) (f : ℕ → RationalCode) :
    value (sumOver n f) = ∑ i : Fin n, value (f i) := by
  induction n with
  | zero => simp [sumOver]
  | succ n ih =>
    rw [Fin.sum_univ_castSucc]
    change value ((sumOver n f).plus (f n)) = _
    rw [RationalCode.value_plus, ih]
    rfl

theorem allOver_true (n : ℕ) (f : ℕ → Bool) :
    allOver n f = true ↔ ∀ i : Fin n, f i = true := by
  induction n with
  | zero => simp [allOver]
  | succ n ih =>
    change (allOver n f && f n) = true ↔ ∀ i : Fin (n + 1), f i = true
    rw [Bool.and_eq_true, ih, Fin.forall_fin_succ']
    rfl

private theorem prim_sumOver {α : Type} [Primcodable α] {n : α → ℕ} {f : α → ℕ → RationalCode}
    (hn : Primrec n) (hf : Primrec₂ f) :
    Primrec (fun x => sumOver (n x) (f x)) := by
  unfold sumOver
  exact nat_rec' hn (const _) (RationalCode.prim_plus.comp
    (snd.comp snd) (hf.comp fst (fst.comp snd))).to₂

private theorem prim_allOver {α : Type} [Primcodable α] {n : α → ℕ} {f : α → ℕ → Bool}
    (hn : Primrec n) (hf : Primrec₂ f) :
    Primrec (fun x => allOver (n x) (f x)) := by
  unfold allOver
  exact nat_rec' hn (const _) (Primrec.and.comp
    (snd.comp snd) (hf.comp fst (fst.comp snd))).to₂

private theorem prim_matrixEntry {α : Type} [Primcodable α]
    {A : α → RawMatrix} {i j : α → ℕ}
    (hA : Primrec A) (hi : Primrec i) (hj : Primrec j) :
    Primrec (fun x => matrixEntry (A x) (i x) (j x)) :=
  (list_getD zero).comp ((list_getD []).comp hA hi) hj

theorem prim_tensorEntry {α : Type} [Primcodable α]
    {T : α → RawTensor} {i j k : α → ℕ}
    (hT : Primrec T) (hi : Primrec i) (hj : Primrec j) (hk : Primrec k) :
    Primrec (fun x => tensorEntry (T x) (i x) (j x) (k x)) :=
  prim_matrixEntry ((list_getD []).comp hT hi) hj hk

def checkRightInverse (n : ℕ) (A B : RawMatrix) : Bool :=
  allOver n fun i => allOver n fun j =>
    equal (sumOver n (fun k => times (matrixEntry A i k) (matrixEntry B k j)))
      (if i = j then one else zero)

theorem checkRightInverse_iff (n : ℕ) (A B : RawMatrix) :
    checkRightInverse n A B = true ↔ decodeMatrix n A * decodeMatrix n B = 1 := by
  simp only [checkRightInverse, allOver_true, RationalCode.equal_true_iff, value_sumOver,
    RationalCode.value_times]
  rw [← Matrix.ext_iff]
  congr! with i j
  rw [Matrix.one_apply]
  by_cases e : i = j
  · subst j
    simp
  · have ev : i.val ≠ j.val := fun h => e (Fin.ext h)
    simp [e, ev]

private theorem prim_checkRightInverse {α : Type} [Primcodable α] {n : α → ℕ}
    {A B : α → RawMatrix} (hn : Primrec n) (hA : Primrec A) (hB : Primrec B) :
    Primrec (fun x => checkRightInverse (n x) (A x) (B x)) := by
  unfold checkRightInverse
  refine prim_allOver hn (prim_allOver (hn.comp fst) ?_)
  refine RationalCode.prim_equal.comp (prim_sumOver (hn.comp (fst.comp fst)) ?_) ?_
  · exact RationalCode.prim_times.comp
      (prim_matrixEntry (hA.comp (fst.comp (fst.comp fst))) (snd.comp (fst.comp fst)) snd)
      (prim_matrixEntry (hB.comp (fst.comp (fst.comp fst))) snd (snd.comp fst))
  · exact Primrec.ite (Primrec.eq.comp (snd.comp fst) snd) (const one) (const zero)

def actionEntry (n m l : ℕ) (T : RawTensor) (A B C : RawMatrix) (i j k : ℕ) : RationalCode :=
  sumOver n fun a => sumOver m fun b => sumOver l fun c =>
    times (times (times (matrixEntry A i a) (matrixEntry B j b)) (matrixEntry C k c))
      (tensorEntry T a b c)

theorem value_actionEntry (n m l : ℕ) (T : RawTensor) (A B C : RawMatrix)
    (i : Fin n) (j : Fin m) (k : Fin l) :
    value (actionEntry n m l T A B C i j k) =
      RationalTensorTI.action (decodeMatrix n A) (decodeMatrix m B) (decodeMatrix l C)
        (decodeTensor n m l T) i j k := by
  simp [actionEntry, value_sumOver, RationalCode.value_times, RationalTensorTI.action,
    decodeMatrix, decodeTensor]

private theorem prim_actionEntry {α : Type} [Primcodable α] {n m l : α → ℕ}
    {T : α → RawTensor} {A B C : α → RawMatrix} {i j k : α → ℕ}
    (hn : Primrec n) (hm : Primrec m) (hl : Primrec l)
    (hT : Primrec T) (hA : Primrec A) (hB : Primrec B) (hC : Primrec C)
    (hi : Primrec i) (hj : Primrec j) (hk : Primrec k) :
    Primrec (fun x => actionEntry (n x) (m x) (l x) (T x) (A x) (B x) (C x)
      (i x) (j x) (k x)) := by
  unfold actionEntry
  refine prim_sumOver hn (prim_sumOver (hm.comp fst) (prim_sumOver (hl.comp (fst.comp fst)) ?_))
  let src : Primrec (fun s : ((α × ℕ) × ℕ) × ℕ => s.1.1.1) := fst.comp (fst.comp fst)
  let a : Primrec (fun s : ((α × ℕ) × ℕ) × ℕ => s.1.1.2) := snd.comp (fst.comp fst)
  let b : Primrec (fun s : ((α × ℕ) × ℕ) × ℕ => s.1.2) := snd.comp fst
  exact RationalCode.prim_times.comp
    (RationalCode.prim_times.comp
      (RationalCode.prim_times.comp
        (prim_matrixEntry (hA.comp src) (hi.comp src) a)
        (prim_matrixEntry (hB.comp src) (hj.comp src) b))
      (prim_matrixEntry (hC.comp src) (hk.comp src) snd))
    (prim_tensorEntry (hT.comp src) a b snd)

def checkAction (n m l : ℕ) (T U : RawTensor) (A B C : RawMatrix) : Bool :=
  allOver n fun i => allOver m fun j => allOver l fun k =>
    equal (actionEntry n m l T A B C i j k) (tensorEntry U i j k)

theorem checkAction_iff (n m l : ℕ) (T U : RawTensor) (A B C : RawMatrix) :
    checkAction n m l T U A B C = true ↔
      RationalTensorTI.action (decodeMatrix n A) (decodeMatrix m B) (decodeMatrix l C)
        (decodeTensor n m l T) = decodeTensor n m l U := by
  simp only [checkAction, allOver_true, RationalCode.equal_true_iff, value_actionEntry,
    funext_iff, decodeTensor]

private theorem prim_checkAction {α : Type} [Primcodable α] {n m l : α → ℕ}
    {T U : α → RawTensor} {A B C : α → RawMatrix}
    (hn : Primrec n) (hm : Primrec m) (hl : Primrec l)
    (hT : Primrec T) (hU : Primrec U) (hA : Primrec A) (hB : Primrec B) (hC : Primrec C) :
    Primrec (fun x => checkAction (n x) (m x) (l x) (T x) (U x) (A x) (B x) (C x)) := by
  unfold checkAction
  refine prim_allOver hn (prim_allOver (hm.comp fst) (prim_allOver (hl.comp (fst.comp fst)) ?_))
  let src : Primrec (fun s : ((α × ℕ) × ℕ) × ℕ => s.1.1.1) := fst.comp (fst.comp fst)
  let i : Primrec (fun s : ((α × ℕ) × ℕ) × ℕ => s.1.1.2) := snd.comp (fst.comp fst)
  let j : Primrec (fun s : ((α × ℕ) × ℕ) × ℕ => s.1.2) := snd.comp fst
  exact RationalCode.prim_equal.comp
    (prim_actionEntry (hn.comp src) (hm.comp src) (hl.comp src)
      (hT.comp src) (hA.comp src) (hB.comp src) (hC.comp src) i j snd)
    (prim_tensorEntry (hU.comp src) i j snd)

def verifyWitness : RawInput × RawWitness → Bool
  | ((n, m, l, T, U), ((A, Ai), (B, Bi), (C, Ci))) =>
    checkRightInverse n A Ai && checkRightInverse m B Bi && checkRightInverse l C Ci &&
      checkAction n m l T U A B C

theorem prim_verifyWitness : Primrec verifyWitness := by
  let X : Primrec (@Prod.fst RawInput RawWitness) := fst
  let W : Primrec (@Prod.snd RawInput RawWitness) := snd
  let na := fst.comp X
  let nb := fst.comp (snd.comp X)
  let nc := fst.comp (snd.comp (snd.comp X))
  let pts := snd.comp (snd.comp (snd.comp X))
  let A := fst.comp (fst.comp W)
  let B := fst.comp (fst.comp (snd.comp W))
  let C := fst.comp (snd.comp (snd.comp W))
  exact Primrec.and.comp
    (Primrec.and.comp
      (Primrec.and.comp
        (prim_checkRightInverse na A (snd.comp (fst.comp W)))
        (prim_checkRightInverse nb B (snd.comp (fst.comp (snd.comp W)))))
      (prim_checkRightInverse nc C (snd.comp (snd.comp (snd.comp W)))))
    (prim_checkAction na nb nc (fst.comp pts) (snd.comp pts) A B C)

theorem decodeMatrix_surjective (n : ℕ) : Function.Surjective (decodeMatrix n) := by
  intro M
  let q (i j : Fin n) := Classical.choose (RationalCode.value_surjective (M i j))
  have hq (i j : Fin n) := Classical.choose_spec (RationalCode.value_surjective (M i j))
  refine ⟨List.ofFn (fun i => List.ofFn (q i)), ?_⟩
  ext i j
  change value (matrixEntry (List.ofFn (fun i => List.ofFn (q i))) i j) = _
  simpa [matrixEntry, List.getD, List.getElem?_ofFn, i.isLt, j.isLt, q] using hq i j

theorem decodeTensor_surjective (n m l : ℕ) : Function.Surjective (decodeTensor n m l) := by
  intro T
  let q (i : Fin n) (j : Fin m) (k : Fin l) :=
    Classical.choose (RationalCode.value_surjective (T i j k))
  have hq (i : Fin n) (j : Fin m) (k : Fin l) :=
    Classical.choose_spec (RationalCode.value_surjective (T i j k))
  refine ⟨List.ofFn (fun i => List.ofFn (fun j => List.ofFn (q i j))), ?_⟩
  funext i j k
  change value (tensorEntry (List.ofFn (fun i => List.ofFn (fun j => List.ofFn (q i j)))) i j k) = _
  simpa [tensorEntry, matrixEntry, List.getD, List.getElem?_ofFn, i.isLt, j.isLt, k.isLt, q]
    using hq i j k

theorem exists_verified_iff (x : RawInput) :
    (∃ w, verifyWitness (x, w) = true) ↔ rationalTensorIsomorphism x := by
  rcases x with ⟨n, m, l, T, U⟩
  change _ ↔ RationalTensorTI.Isomorphic (decodeTensor n m l T) (decodeTensor n m l U)
  constructor
  · rintro ⟨⟨⟨A, Ai⟩, ⟨B, Bi⟩, ⟨C, Ci⟩⟩, h⟩
    simp only [verifyWitness, Bool.and_eq_true, checkRightInverse_iff, checkAction_iff] at h
    rcases h with ⟨⟨⟨ha, hb⟩, hc⟩, h⟩
    refine ⟨_, _, _, ?_, ?_, ?_, h⟩
    all_goals
      intro hz
      first
      | have e := congrArg Matrix.det ha
        rw [Matrix.det_mul, hz, zero_mul, Matrix.det_one] at e
        exact zero_ne_one e
      | have e := congrArg Matrix.det hb
        rw [Matrix.det_mul, hz, zero_mul, Matrix.det_one] at e
        exact zero_ne_one e
      | have e := congrArg Matrix.det hc
        rw [Matrix.det_mul, hz, zero_mul, Matrix.det_one] at e
        exact zero_ne_one e
  · rw [RationalTensorTI.isomorphic_iff_unit_matrices]
    rintro ⟨A, B, C, h⟩
    obtain ⟨a, ha⟩ := decodeMatrix_surjective n (A : RationalTensorTI.Square n ℚ)
    obtain ⟨a', ha'⟩ := decodeMatrix_surjective n (↑A⁻¹ : RationalTensorTI.Square n ℚ)
    obtain ⟨b, hb⟩ := decodeMatrix_surjective m (B : RationalTensorTI.Square m ℚ)
    obtain ⟨b', hb'⟩ := decodeMatrix_surjective m (↑B⁻¹ : RationalTensorTI.Square m ℚ)
    obtain ⟨c, hc⟩ := decodeMatrix_surjective l (C : RationalTensorTI.Square l ℚ)
    obtain ⟨c', hc'⟩ := decodeMatrix_surjective l (↑C⁻¹ : RationalTensorTI.Square l ℚ)
    refine ⟨⟨⟨a, a'⟩, ⟨b, b'⟩, ⟨c, c'⟩⟩, ?_⟩
    simp only [verifyWitness, Bool.and_eq_true, checkRightInverse_iff, checkAction_iff,
      ha, ha', hb, hb', hc, hc']
    exact ⟨⟨⟨A.val_inv, B.val_inv⟩, C.val_inv⟩, h⟩

/-- The uniform rational tensor isomorphism YES predicate is recursively enumerable. -/
theorem rational_tensor_isomorphism_re : REPred rationalTensorIsomorphism :=
  (re_exists_witness prim_verifyWitness.to_comp).of_eq exists_verified_iff

/-- The exact remaining effectivity condition for the uniform rational decision. -/
theorem rational_tensor_isomorphism_computable_iff :
    ComputablePred rationalTensorIsomorphism ↔ REPred (fun x => ¬ rationalTensorIsomorphism x) := by
  rw [ComputablePred.computable_iff_re_compl_re']
  exact and_iff_right rational_tensor_isomorphism_re

end RationalTensorComputability
