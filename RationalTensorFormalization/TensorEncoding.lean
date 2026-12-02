import Mathlib.Algebra.Algebra.Rat
import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

open scoped BigOperators
open MvPolynomial

namespace RationalTensorTI

noncomputable section

abbrev Tensor (n m l : ℕ) (K : Type*) := Fin n → Fin m → Fin l → K

abbrev Square (n : ℕ) (K : Type*) := Matrix (Fin n) (Fin n) K

inductive Var (n m l : ℕ)
  | first (i a : Fin n)
  | second (j b : Fin m)
  | third (k c : Fin l)
  | invFirst
  | invSecond
  | invThird
  deriving DecidableEq

inductive EqIndex (n m l : ℕ)
  | entry (i : Fin n) (j : Fin m) (k : Fin l)
  | detFirst
  | detSecond
  | detThird
  deriving DecidableEq

abbrev Poly (n m l : ℕ) := MvPolynomial (Var n m l) ℚ

def action {R : Type*} [CommSemiring R] {n m l : ℕ}
    (A : Square n R) (B : Square m R) (C : Square l R)
    (T : Tensor n m l R) : Tensor n m l R :=
  fun i j k => ∑ a : Fin n, ∑ b : Fin m, ∑ c : Fin l,
    A i a * B j b * C k c * T a b c

theorem map_action {R S : Type*} [CommSemiring R] [CommSemiring S] {n m l : ℕ}
    (f : R →+* S) (A : Square n R) (B : Square m R) (C : Square l R)
    (T : Tensor n m l R) (i : Fin n) (j : Fin m) (k : Fin l) :
    f (action A B C T i j k) =
      action (A.map f) (B.map f) (C.map f) (fun a b c => f (T a b c)) i j k := by
  simp [action, map_sum]

def Isomorphic {K : Type*} [Field K] {n m l : ℕ} (T U : Tensor n m l K) : Prop :=
  ∃ (A : Square n K) (B : Square m K) (C : Square l K),
    A.det ≠ 0 ∧ B.det ≠ 0 ∧ C.det ≠ 0 ∧ action A B C T = U

theorem isomorphic_iff_unit_matrices {K : Type*} [Field K] {n m l : ℕ}
    (T U : Tensor n m l K) :
    Isomorphic T U ↔
      ∃ (A : (Square n K)ˣ) (B : (Square m K)ˣ) (C : (Square l K)ˣ),
        action (A : Square n K) (B : Square m K) (C : Square l K) T = U := by
  constructor
  · rintro ⟨A, B, C, hA, hB, hC, h⟩
    obtain ⟨a, rfl⟩ := (Matrix.isUnit_iff_isUnit_det A).mpr (isUnit_iff_ne_zero.mpr hA)
    obtain ⟨b, rfl⟩ := (Matrix.isUnit_iff_isUnit_det B).mpr (isUnit_iff_ne_zero.mpr hB)
    obtain ⟨c, rfl⟩ := (Matrix.isUnit_iff_isUnit_det C).mpr (isUnit_iff_ne_zero.mpr hC)
    exact ⟨a, b, c, h⟩
  · rintro ⟨A, B, C, h⟩
    exact ⟨A, B, C, (Matrix.isUnit_iff_isUnit_det _ |>.mp A.isUnit).ne_zero,
      (Matrix.isUnit_iff_isUnit_det _ |>.mp B.isUnit).ne_zero,
      (Matrix.isUnit_iff_isUnit_det _ |>.mp C.isUnit).ne_zero, h⟩

def baseChange {K : Type*} [Field K] [Algebra ℚ K] {n m l : ℕ}
    (T : Tensor n m l ℚ) : Tensor n m l K :=
  fun i j k => algebraMap ℚ K (T i j k)

def first {R : Type*} {n m l : ℕ} (x : Var n m l → R) : Square n R :=
  Matrix.of fun i a => x (.first i a)

def second {R : Type*} {n m l : ℕ} (x : Var n m l → R) : Square m R :=
  Matrix.of fun j b => x (.second j b)

def third {R : Type*} {n m l : ℕ} (x : Var n m l → R) : Square l R :=
  Matrix.of fun k c => x (.third k c)

def assignment {R : Type*} {n m l : ℕ}
    (A : Square n R) (B : Square m R) (C : Square l R) (a b c : R) :
    Var n m l → R
  | .first i j => A i j
  | .second i j => B i j
  | .third i j => C i j
  | .invFirst => a
  | .invSecond => b
  | .invThird => c

def equations {n m l : ℕ} (T U : Tensor n m l ℚ) : EqIndex n m l → Poly n m l
  | .entry i j k =>
      action (first X) (second X) (third X) (fun a b c => C (T a b c)) i j k - C (U i j k)
  | .detFirst => X .invFirst * (first X).det - 1
  | .detSecond => X .invSecond * (second X).det - 1
  | .detThird => X .invThird * (third X).det - 1

def evalPolynomial {K : Type*} [Field K] [Algebra ℚ K] {n m l : ℕ}
    (x : Var n m l → K) : Poly n m l →+* K :=
  eval₂Hom (algebraMap ℚ K) x

theorem eval_equations {K : Type*} [Field K] [Algebra ℚ K] {n m l : ℕ}
    (T U : Tensor n m l ℚ) (x : Var n m l → K) (e : EqIndex n m l) :
    evalPolynomial x (equations T U e) =
      match e with
      | .entry i j k => action (first x) (second x) (third x) (baseChange T) i j k -
          baseChange U i j k
      | .detFirst => x .invFirst * (first x).det - 1
      | .detSecond => x .invSecond * (second x).det - 1
      | .detThird => x .invThird * (third x).det - 1 := by
  have evalDet {p : ℕ} (v : Fin p → Fin p → Var n m l) :
      eval₂ (algebraMap ℚ K) x (Matrix.of (fun i j => X (v i j))).det =
        (Matrix.of (fun i j => x (v i j))).det := by
    change evalPolynomial x (Matrix.of (fun i j => X (v i j))).det = _
    rw [(evalPolynomial x).map_det]
    congr 1
    ext i j
    simp [evalPolynomial]
  cases e <;>
    simp [equations, action, first, second, third, baseChange, evalPolynomial, evalDet]

def Solvable (K : Type*) [Field K] [Algebra ℚ K] {n m l : ℕ}
    (T U : Tensor n m l ℚ) : Prop :=
  ∃ x : Var n m l → K, ∀ e, evalPolynomial x (equations T U e) = 0

theorem exists_equations_solution_iff {K : Type*} [Field K] [Algebra ℚ K]
    {n m l : ℕ} (T U : Tensor n m l ℚ) :
    Solvable K T U ↔ Isomorphic (baseChange (K := K) T) (baseChange U) := by
  constructor
  · rintro ⟨x, hx⟩
    have hdet : ∀ (a d : K), a * d - 1 = 0 → d ≠ 0 := by
      intro a d hd hn
      subst d
      simp at hd
    refine ⟨first x, second x, third x, ?_, ?_, ?_, ?_⟩
    · apply hdet (x .invFirst)
      simpa only [eval_equations] using hx .detFirst
    · apply hdet (x .invSecond)
      simpa only [eval_equations] using hx .detSecond
    · apply hdet (x .invThird)
      simpa only [eval_equations] using hx .detThird
    · funext i j k
      apply sub_eq_zero.mp
      simpa only [eval_equations] using hx (.entry i j k)
  · rintro ⟨A, B, C, hA, hB, hC, h⟩
    refine ⟨assignment A B C A.det⁻¹ B.det⁻¹ C.det⁻¹, fun e => ?_⟩
    rw [eval_equations]
    cases e with
    | entry i j k =>
        change action A B C (baseChange T) i j k - baseChange U i j k = 0
        rw [h, sub_self]
    | detFirst =>
        change A.det⁻¹ * A.det - 1 = 0
        simp [hA]
    | detSecond =>
        change B.det⁻¹ * B.det - 1 = 0
        simp [hB]
    | detThird =>
        change C.det⁻¹ * C.det - 1 = 0
        simp [hC]

theorem rational_equations_solution_iff {n m l : ℕ} (T U : Tensor n m l ℚ) :
    Solvable ℚ T U ↔ Isomorphic T U := by
  have id (V : Tensor n m l ℚ) : baseChange (K := ℚ) V = V := by
    funext i j k
    exact Algebra.algebraMap_self_apply _
  rw [exists_equations_solution_iff, id, id]

end

/-- Polynomial syntax with executable construction and evaluation. -/
inductive Expr (V : Type*)
  | const (q : ℚ)
  | var (v : V)
  | add (a b : Expr V)
  | mul (a b : Expr V)
  | neg (a : Expr V)

namespace Expr

def eval {V R : Type*} [CommRing R] (f : ℚ →+* R) (x : V → R) : Expr V → R
  | .const a => f a
  | .var v => x v
  | .add a b => eval f x a + eval f x b
  | .mul a b => eval f x a * eval f x b
  | .neg a => -eval f x a

def sum {V : Type*} : (n : ℕ) → (Fin n → Expr V) → Expr V
  | 0, _ => .const 0
  | _ + 1, terms => .add (terms 0) (sum _ (fun i => terms i.succ))

@[simp] theorem eval_sum {V R : Type*} [CommRing R] (f : ℚ →+* R) (x : V → R)
    (n : ℕ) (terms : Fin n → Expr V) :
    eval f x (sum n terms) = ∑ i, eval f x (terms i) := by
  induction n with
  | zero => simp [sum, eval]
  | succ n ih => simp only [sum, eval, ih, Fin.sum_univ_succ]

/-- Laplace expansion along the first row gives a polynomial expression for the determinant. -/
def det {V : Type*} : (n : ℕ) → Square n (Expr V) → Expr V
  | 0, _ => .const 1
  | n + 1, A => sum (n + 1) fun j =>
      .mul (.mul (.const ((-1 : ℚ) ^ j.val)) (A 0 j))
        (det n (A.submatrix Fin.succ j.succAbove))

@[simp] theorem eval_det {V R : Type*} [CommRing R] (f : ℚ →+* R) (x : V → R)
    (n : ℕ) (A : Square n (Expr V)) :
    eval f x (det n A) = (Matrix.of fun i j => eval f x (A i j)).det := by
  induction n with
  | zero => simp [det, eval, Matrix.det_fin_zero]
  | succ n ih =>
      rw [det, eval_sum, Matrix.det_succ_row_zero]
      apply Finset.sum_congr rfl
      intro j _
      simp only [eval, map_pow, map_neg, map_one, ih, Matrix.of_apply]
      rfl

end Expr

def equationExpr {n m l : ℕ} (T U : Tensor n m l ℚ) :
    EqIndex n m l → Expr (Var n m l)
  | .entry i j k => .add
      (Expr.sum n fun a => Expr.sum m fun b => Expr.sum l fun c =>
        .mul (.mul (.mul (.var (.first i a)) (.var (.second j b))) (.var (.third k c)))
          (.const (T a b c)))
      (.neg (.const (U i j k)))
  | .detFirst => .add (.mul (.var .invFirst) (Expr.det n (first Expr.var))) (.const (-1))
  | .detSecond => .add (.mul (.var .invSecond) (Expr.det m (second Expr.var))) (.const (-1))
  | .detThird => .add (.mul (.var .invThird) (Expr.det l (third Expr.var))) (.const (-1))

theorem equationExpr_eq {n m l : ℕ} (T U : Tensor n m l ℚ) (e : EqIndex n m l) :
    Expr.eval C X (equationExpr T U e) = equations T U e := by
  cases e <;>
    simp [equationExpr, Expr.eval, equations, action, first, second, third, sub_eq_add_neg]

theorem eval_equationExpr {K : Type*} [Field K] [Algebra ℚ K] {n m l : ℕ}
    (T U : Tensor n m l ℚ) (x : Var n m l → K) (e : EqIndex n m l) :
    Expr.eval (algebraMap ℚ K) x (equationExpr T U e) =
      evalPolynomial x (equations T U e) := by
  rw [← equationExpr_eq]
  generalize equationExpr T U e = expr
  induction expr <;> simp [Expr.eval, evalPolynomial, *]

def equationIndices (n m l : ℕ) : List (EqIndex n m l) :=
  (List.finRange n).flatMap (fun i =>
    (List.finRange m).flatMap (fun j =>
      (List.finRange l).map (fun k => .entry i j k))) ++
    [.detFirst, .detSecond, .detThird]

theorem mem_equationIndices {n m l : ℕ} (e : EqIndex n m l) :
    e ∈ equationIndices n m l := by
  cases e with
  | entry i j k =>
      apply List.mem_append_left
      exact List.mem_flatMap.mpr ⟨i, List.mem_finRange i, List.mem_flatMap.mpr
        ⟨j, List.mem_finRange j, List.mem_map.mpr ⟨k, List.mem_finRange k, rfl⟩⟩⟩
  | detFirst => simp [equationIndices]
  | detSecond => simp [equationIndices]
  | detThird => simp [equationIndices]

/-- A single rational assignment can be checked using only rational arithmetic. -/
def checkAssignment {n m l : ℕ} (T U : Tensor n m l ℚ) (x : Var n m l → ℚ) : Bool :=
  (equationIndices n m l).all (fun e => decide (Expr.eval (RingHom.id ℚ) x (equationExpr T U e) = 0))

theorem checkAssignment_eq_true_iff {n m l : ℕ} (T U : Tensor n m l ℚ) (x : Var n m l → ℚ) :
    checkAssignment T U x = true ↔
      ∀ e, evalPolynomial x (equations T U e) = 0 := by
  change (equationIndices n m l).all
    (fun e => decide (Expr.eval (algebraMap ℚ ℚ) x (equationExpr T U e) = 0)) = true ↔ _
  simp only [List.all_eq_true, decide_eq_true_eq, eval_equationExpr]
  exact ⟨fun h e => h e (mem_equationIndices e), fun h e _ => h e⟩

theorem exists_assignment_iff {n m l : ℕ} (T U : Tensor n m l ℚ) :
    (∃ x : Var n m l → ℚ, checkAssignment T U x = true) ↔ Isomorphic T U := by
  simp only [checkAssignment_eq_true_iff]
  exact rational_equations_solution_iff T U

end RationalTensorTI
