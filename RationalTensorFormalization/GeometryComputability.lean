import Geometry
import RationalCode
import Mathlib.Data.List.GetD

open scoped Polynomial BigOperators

namespace RationalTensorGeometry.Raw
open RationalTensorComputability
open Primrec

set_option maxHeartbeats 500000

abbrev RawExponent := List ℕ
abbrev RawTerm := RawExponent × RationalCode
abbrev RawPolynomial := List RawTerm
abbrev RawSystem := ℕ × List RawPolynomial

/-- An exponent vector reads the specified number of coordinates, padding omitted
coordinates by zero. Extra coordinates do not enter the polynomial. -/
def exponentAt (e : RawExponent) (i : ℕ) : ℕ :=
  e.getD i 0

def equalExponent (n : ℕ) (e d : RawExponent) : Bool :=
  (List.range n).foldr (fun i b ↦ decide (exponentAt e i = exponentAt d i) && b) true

def addExponent (n : ℕ) (e d : RawExponent) : RawExponent :=
  (List.range n).map fun i ↦ exponentAt e i + exponentAt d i

def multiply (n : ℕ) (p q : RawPolynomial) : RawPolynomial :=
  p.flatMap fun a ↦ q.map fun b ↦ (addExponent n a.1 b.1, RationalCode.times a.2 b.2)

def coefficient (n : ℕ) (p : RawPolynomial) (e : RawExponent) : RationalCode :=
  p.foldr (fun term c ↦
    if equalExponent n term.1 e then RationalCode.plus term.2 c else c) RationalCode.zero

def equal (n : ℕ) (p q : RawPolynomial) : Bool :=
  (p ++ q).foldr (fun term b ↦
    RationalCode.equal (coefficient n p term.1) (coefficient n q term.1) && b) true

def sumProducts (n : ℕ) (P A : List RawPolynomial) : RawPolynomial :=
  (List.range P.length).flatMap fun i ↦ multiply n (A.getD i []) (P.getD i [])

def checkNegative (P : RawSystem) (A : List RawPolynomial) : Bool :=
  equal P.1 (sumProducts P.1 P.2 A) [([], RationalCode.one)]

private theorem prim_exponentAt : Primrec₂ exponentAt :=
  Primrec.list_getD 0

abbrev ExponentInput := ℕ × RawExponent × RawExponent
abbrev PolynomialInput := ℕ × RawPolynomial × RawPolynomial
abbrev CoefficientInput := ℕ × RawPolynomial × RawExponent
abbrev SystemInput := ℕ × List RawPolynomial × List RawPolynomial

private theorem prim_equalExponent :
    Primrec fun x : ExponentInput ↦ equalExponent x.1 x.2.1 x.2.2 := by
  unfold equalExponent
  refine Primrec.list_foldr
    (h := fun (a : ExponentInput) (s : ℕ × Bool) ↦
      decide (exponentAt a.2.1 s.1 = exponentAt a.2.2 s.1) && s.2) ?_ ?_ ?_
  · exact Primrec.list_range.comp fst
  · exact const true
  · change Primrec (fun x : ExponentInput × ℕ × Bool ↦
      decide (exponentAt x.1.2.1 x.2.1 = exponentAt x.1.2.2 x.2.1) && x.2.2)
    have p : Primrec (fun x : ExponentInput × ℕ × Bool ↦ exponentAt x.1.2.1 x.2.1) :=
      prim_exponentAt.comp (fst.comp (snd.comp fst)) (fst.comp snd)
    have q : Primrec (fun x : ExponentInput × ℕ × Bool ↦ exponentAt x.1.2.2 x.2.1) :=
      prim_exponentAt.comp (snd.comp (snd.comp fst)) (fst.comp snd)
    exact Primrec.and.comp (Primrec.eq.comp p q).decide (snd.comp snd)

private theorem prim_addExponent :
    Primrec fun x : ExponentInput ↦ addExponent x.1 x.2.1 x.2.2 := by
  unfold addExponent
  apply Primrec.list_map
  · exact Primrec.list_range.comp fst
  · change Primrec (fun x : ExponentInput × ℕ ↦
      exponentAt x.1.2.1 x.2 + exponentAt x.1.2.2 x.2)
    exact Primrec.nat_add.comp
      (prim_exponentAt.comp (fst.comp (snd.comp fst)) snd)
      (prim_exponentAt.comp (snd.comp (snd.comp fst)) snd)

theorem prim_multiply :
    Primrec fun x : PolynomialInput ↦ multiply x.1 x.2.1 x.2.2 := by
  unfold multiply
  apply Primrec.list_flatMap
  · exact fst.comp snd
  · change Primrec (fun x : PolynomialInput × RawTerm ↦
      x.1.2.2.map (fun b ↦ (addExponent x.1.1 x.2.1 b.1, RationalCode.times x.2.2 b.2)))
    apply Primrec.list_map
    · exact snd.comp (snd.comp fst)
    · change Primrec (fun x : (PolynomialInput × RawTerm) × RawTerm ↦
        (addExponent x.1.1.1 x.1.2.1 x.2.1, RationalCode.times x.1.2.2 x.2.2))
      exact (prim_addExponent.comp
        ((fst.comp (fst.comp fst)).pair ((fst.comp (snd.comp fst)).pair (fst.comp snd)))).pair
        (RationalCode.prim_times.comp (snd.comp (snd.comp fst)) (snd.comp snd))

private theorem prim_coefficient :
    Primrec fun x : CoefficientInput ↦ coefficient x.1 x.2.1 x.2.2 := by
  unfold coefficient
  refine Primrec.list_foldr
    (h := fun (a : CoefficientInput) (s : RawTerm × RationalCode) ↦
      if equalExponent a.1 s.1.1 a.2.2 then RationalCode.plus s.1.2 s.2 else s.2) ?_ ?_ ?_
  · exact fst.comp snd
  · exact const RationalCode.zero
  · change Primrec (fun x : CoefficientInput × RawTerm × RationalCode ↦
      if equalExponent x.1.1 x.2.1.1 x.1.2.2 then RationalCode.plus x.2.1.2 x.2.2 else x.2.2)
    have condition : Primrec (fun x : CoefficientInput × RawTerm × RationalCode ↦
        equalExponent x.1.1 x.2.1.1 x.1.2.2) :=
      prim_equalExponent.comp
        ((fst.comp fst).pair ((fst.comp (fst.comp snd)).pair (snd.comp (snd.comp fst))))
    have step : Primrec (fun x : CoefficientInput × RawTerm × RationalCode ↦
        RationalCode.plus x.2.1.2 x.2.2) :=
      RationalCode.prim_plus.comp (snd.comp (fst.comp snd)) (snd.comp snd)
    simpa [Bool.cond_eq_ite] using condition.cond step (snd.comp snd)

theorem prim_equal :
    Primrec fun x : PolynomialInput ↦ equal x.1 x.2.1 x.2.2 := by
  unfold equal
  refine Primrec.list_foldr
    (h := fun (a : PolynomialInput) (s : RawTerm × Bool) ↦
      RationalCode.equal (coefficient a.1 a.2.1 s.1.1)
        (coefficient a.1 a.2.2 s.1.1) && s.2) ?_ ?_ ?_
  · exact Primrec.list_append.comp (fst.comp snd) (snd.comp snd)
  · exact const true
  · change Primrec (fun x : PolynomialInput × RawTerm × Bool ↦
      RationalCode.equal (coefficient x.1.1 x.1.2.1 x.2.1.1)
        (coefficient x.1.1 x.1.2.2 x.2.1.1) && x.2.2)
    have leftCoeff : Primrec (fun x : PolynomialInput × RawTerm × Bool ↦
        coefficient x.1.1 x.1.2.1 x.2.1.1) :=
      prim_coefficient.comp
        ((fst.comp fst).pair ((fst.comp (snd.comp fst)).pair (fst.comp (fst.comp snd))))
    have rightCoeff : Primrec (fun x : PolynomialInput × RawTerm × Bool ↦
        coefficient x.1.1 x.1.2.2 x.2.1.1) :=
      prim_coefficient.comp
        ((fst.comp fst).pair ((snd.comp (snd.comp fst)).pair (fst.comp (fst.comp snd))))
    exact Primrec.and.comp (RationalCode.prim_equal.comp leftCoeff rightCoeff) (snd.comp snd)

theorem prim_sumProducts :
    Primrec fun x : SystemInput ↦ sumProducts x.1 x.2.1 x.2.2 := by
  unfold sumProducts
  apply Primrec.list_flatMap
  · exact Primrec.list_range.comp (Primrec.list_length.comp (fst.comp snd))
  · change Primrec (fun x : SystemInput × ℕ ↦
      multiply x.1.1 (x.1.2.2.getD x.2 []) (x.1.2.1.getD x.2 []))
    have a : Primrec (fun x : SystemInput × ℕ ↦ x.1.2.2.getD x.2 []) :=
      (Primrec.list_getD ([] : RawPolynomial)).comp (snd.comp (snd.comp fst)) snd
    have p : Primrec (fun x : SystemInput × ℕ ↦ x.1.2.1.getD x.2 []) :=
      (Primrec.list_getD ([] : RawPolynomial)).comp (fst.comp (snd.comp fst)) snd
    exact prim_multiply.comp ((fst.comp fst).pair (a.pair p))

/-- Interpret the first n exponent coordinates, with trailing coordinates filled by zero. -/
def toExponent (n : ℕ) (e : RawExponent) : Fin n →₀ ℕ :=
  Sparse.exponentVector (fun i ↦ exponentAt e i.val)

@[simp] theorem coe_exponent (n : ℕ) (e : RawExponent) (i : Fin n) :
    toExponent n e i = e.getD i.val 0 := rfl

def toSparse (n : ℕ) (p : RawPolynomial) : Sparse.Terms (Fin n →₀ ℕ) ℚ :=
  p.map (fun t ↦ (toExponent n t.1, RationalCode.value t.2))

noncomputable def toPolynomial (n : ℕ) (p : RawPolynomial) : MvPolynomial (Fin n) ℚ :=
  Sparse.interpret (toSparse n p)

def geometricSolvable (P : RawSystem) : Prop :=
  GeometricSolvable (fun i : Fin P.2.length ↦ toPolynomial P.1 (P.2.get i))

@[simp] theorem toPolynomial_nil (n : ℕ) :
    toPolynomial n [] = 0 := rfl

@[simp] theorem toPolynomial_cons (n : ℕ) (t : RawTerm) (p : RawPolynomial) :
    toPolynomial n (t :: p) =
      MvPolynomial.monomial (toExponent n t.1) (RationalCode.value t.2) + toPolynomial n p :=
  rfl

theorem toPolynomial_append (n : ℕ) (p q : RawPolynomial) :
    toPolynomial n (p ++ q) = toPolynomial n p + toPolynomial n q := by
  simp [toPolynomial, toSparse, Sparse.interpret_append]

private theorem foldr_and_iff {A : Type*} (xs : List A) (f : A → Bool) :
    xs.foldr (fun x b ↦ f x && b) true = true ↔ ∀ x ∈ xs, f x = true := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih]

theorem equalExponent_iff (n : ℕ) (e d : RawExponent) :
    equalExponent n e d = true ↔ toExponent n e = toExponent n d := by
  rw [equalExponent, foldr_and_iff, Finsupp.ext_iff]
  simp only [List.mem_range, decide_eq_true_eq, coe_exponent]
  exact ⟨fun h i => h i.val i.isLt, fun h i hi => h ⟨i, hi⟩⟩

theorem toExponent_add (n : ℕ) (e d : RawExponent) :
    toExponent n (addExponent n e d) = toExponent n e + toExponent n d := by
  ext i
  simp only [coe_exponent, Finsupp.add_apply, addExponent]
  have hi : i.val < ((List.range n).map fun j ↦ exponentAt e j + exponentAt d j).length := by
    simp
  rw [List.getD_eq_getElem _ _ hi, List.getElem_map, List.getElem_range]
  rfl

theorem toSparse_multiply (n : ℕ) (p q : RawPolynomial) :
    toSparse n (multiply n p q) = Sparse.multiply (toSparse n p) (toSparse n q) := by
  simp [toSparse, multiply, Sparse.multiply, List.map_flatMap, List.flatMap_map, List.map_map,
    Function.comp_def, toExponent_add, RationalCode.value_times]

theorem toPolynomial_multiply (n : ℕ) (p q : RawPolynomial) :
    toPolynomial n (multiply n p q) = toPolynomial n p * toPolynomial n q := by
  simp [toPolynomial, toSparse_multiply, Sparse.interpret_multiply]

private theorem value_coefficient (n : ℕ) (p : RawPolynomial) (e : RawExponent) :
    RationalCode.value (coefficient n p e) =
      Sparse.coefficient (toSparse n p) (toExponent n e) := by
  induction p with
  | nil => simp [coefficient, toSparse, Sparse.coefficient]
  | cons t p ih =>
    change (RationalCode.value (if equalExponent n t.1 e then
      RationalCode.plus t.2 (coefficient n p e) else coefficient n p e)) =
        (if toExponent n t.1 = toExponent n e then RationalCode.value t.2 else 0) +
          Sparse.coefficient (toSparse n p) (toExponent n e)
    by_cases he : toExponent n t.1 = toExponent n e
    · have ht := (equalExponent_iff n t.1 e).mpr he
      simp [he, ht, RationalCode.value_plus, ih]
    · have hn : equalExponent n t.1 e = false := by
        apply Bool.eq_false_iff.mpr
        exact fun hh ↦ he ((equalExponent_iff n t.1 e).mp hh)
      simp [he, hn, ih]

theorem equal_iff (n : ℕ) (p q : RawPolynomial) :
    equal n p q = true ↔ toPolynomial n p = toPolynomial n q := by
  rw [toPolynomial, toPolynomial, ← Sparse.equal_iff, equal, foldr_and_iff, Sparse.equal,
    List.all_eq_true, toSparse, toSparse, ← List.map_append]
  simp only [RationalCode.equal_true_iff, value_coefficient, decide_eq_true_eq, List.mem_map]
  constructor
  · rintro h t ⟨raw, hraw, rfl⟩
    exact h raw hraw
  · intro h t ht
    exact h _ ⟨t, ht, rfl⟩

private theorem toExponent_surjective (n : ℕ) :
    Function.Surjective (toExponent n) := by
  intro e
  refine ⟨List.ofFn (fun i : Fin n ↦ e i), ?_⟩
  ext i
  have hi : i.val < (List.ofFn fun j : Fin n ↦ e j).length := by simp
  rw [coe_exponent, List.getD_eq_getElem _ _ hi, List.getElem_ofFn]

private theorem toSparse_surjective (n : ℕ) : Function.Surjective (toSparse n) := by
  intro p
  induction p with
  | nil => exact ⟨[], rfl⟩
  | cons t p ih =>
    obtain ⟨e, he⟩ := toExponent_surjective n t.1
    obtain ⟨c, hc⟩ := RationalCode.value_surjective t.2
    obtain ⟨q, hq⟩ := ih
    exact ⟨(e, c) :: q, by simp [toSparse, he, hc, ← hq]⟩

theorem toPolynomial_surjective (n : ℕ) : Function.Surjective (toPolynomial n) :=
  Sparse.interpret_surjective.comp (toSparse_surjective n)

theorem toPolynomial_flatten (n : ℕ) (ps : List RawPolynomial) :
    toPolynomial n ps.flatten = (ps.map (toPolynomial n)).sum := by
  induction ps with
  | nil => rfl
  | cons p ps ih => simp [toPolynomial_append, ih]

private theorem range_eq_ofFn (n : ℕ) : List.range n = List.ofFn (fun i : Fin n ↦ i.val) :=
  List.ext_getElem (by simp) (by simp)

theorem toPolynomial_sumProducts (n : ℕ) (P A : List RawPolynomial) :
    toPolynomial n (sumProducts n P A) =
      ∑ i : Fin P.length, toPolynomial n (A.getD i.val []) * toPolynomial n (P.get i) := by
  rw [sumProducts, List.flatMap, range_eq_ofFn, List.map_ofFn, toPolynomial_flatten,
    List.map_ofFn, List.sum_ofFn]
  simp [toPolynomial_multiply]

theorem checkNegative_iff (P : RawSystem) (A : List RawPolynomial) :
    checkNegative P A = true ↔
      ∑ i : Fin P.2.length, toPolynomial P.1 (A.getD i.val []) * toPolynomial P.1 (P.2.get i) = 1 := by
  rw [checkNegative, equal_iff, toPolynomial_sumProducts]
  have hzero : toExponent P.1 [] = 0 := by ext i; simp
  rw [toPolynomial_cons, toPolynomial_nil, add_zero, hzero, RationalCode.value_one]
  rfl

theorem not_geometricSolvable_iff_exists_checkNegative (P : RawSystem) :
    ¬ geometricSolvable P ↔ ∃ A, checkNegative P A = true := by
  rw [geometricSolvable, not_geometricSolvable_iff_negativeCertificate]
  constructor
  · rintro ⟨a, ha⟩
    have h (i : Fin P.2.length) := toPolynomial_surjective P.1 (a i)
    choose raw hraw using h
    use List.ofFn raw
    rw [checkNegative_iff]
    simpa [List.getD_eq_getElem, Fin.isLt, hraw] using ha
  · rintro ⟨A, hA⟩
    exact ⟨fun i ↦ toPolynomial P.1 (A.getD i.val []), (checkNegative_iff P A).mp hA⟩

end RationalTensorGeometry.Raw
