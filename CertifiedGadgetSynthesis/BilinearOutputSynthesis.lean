import Mathlib.LinearAlgebra.StdBasis
import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Data.List.OfFn
import Mathlib.Tactic.Ring

/-!
Output compression for integral bilinear equation systems.

A system has two independent families of variables and finitely many equations.
Each equation equates an integral linear combination of bilinear values to a
fixed output vector. A certificate reconstructs nonzero multiples of all
output coordinates from a smaller selection of coordinates.
-/

namespace ManinBilinear

abbrev RawTerm := ℤ × ℕ × ℕ
abbrev RawEquation := List RawTerm × List ℤ
abbrev RawSystem := List RawEquation

def rhsVector {p : ℕ} (c : List ℤ) : Fin p → ℤ :=
  fun i => c[i.val]?.getD 0

def evalTerms {U V : Type*} [AddCommGroup U] [AddCommGroup V]
    [Module ℤ U] [Module ℤ V] {p : ℕ}
    (B : U →ₗ[ℤ] V →ₗ[ℤ] (Fin p → ℤ)) (u : ℕ → U) (v : ℕ → V)
    (ts : List RawTerm) : Fin p → ℤ :=
  (ts.map fun t => t.1 • B (u t.2.1) (v t.2.2)).sum

def rawSat {U V : Type*} [AddCommGroup U] [AddCommGroup V]
    [Module ℤ U] [Module ℤ V] {p : ℕ}
    (B : U →ₗ[ℤ] V →ₗ[ℤ] (Fin p → ℤ)) (S : RawSystem) : Prop :=
  ∃ (u : ℕ → U) (v : ℕ → V),
    ∀ e ∈ S, evalTerms B u v e.1 = rhsVector e.2

variable {U V : Type*} [AddCommGroup U] [AddCommGroup V]
  [Module ℤ U] [Module ℤ V] {p : ℕ}
  (B : U →ₗ[ℤ] V →ₗ[ℤ] (Fin p → ℤ))

@[simp] theorem rhsVector_ofFn (w : Fin p → ℤ) : rhsVector (List.ofFn w) = w := by
  funext i
  simp [rhsVector]

def holdsEquation (u : ℕ → U) (v : ℕ → V) (e : RawEquation) : Prop :=
  evalTerms B u v e.1 = rhsVector e.2

end ManinBilinear

namespace ManinBilinear.OutputCompression

open scoped BigOperators

/-- After multiplying by a nonzero scale, each original output coordinate
is recovered as an integral linear combination of selected coordinates. -/
structure Certificate (p q : ℕ) where
  keep : Fin q → Fin p
  scale : Fin p → ℤ
  coeff : Fin p → Fin q → ℤ

variable {m n p q : ℕ}

abbrev Pairing (m n p : ℕ) :=
  (Fin m → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] (Fin p → ℤ)

def project (C : Certificate p q) : (Fin p → ℤ) →ₗ[ℤ] (Fin q → ℤ) where
  toFun x j := x (C.keep j)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

def compressPairing (C : Certificate p q) (B : Pairing m n p) : Pairing m n q :=
  (LinearMap.compRight ℤ (project C)).comp B

def compressEquation (C : Certificate p q) (e : RawEquation) : RawEquation :=
  (e.1, List.ofFn (project C (rhsVector e.2)))

def compressSystem (C : Certificate p q) (S : RawSystem) : RawSystem :=
  S.map (compressEquation C)

def row (C : Certificate p q) (i : Fin p) : (Fin p → ℤ) →ₗ[ℤ] ℤ where
  toFun x := C.scale i * x i - ∑ j, C.coeff i j * x (C.keep j)
  map_add' x y := by
    change C.scale i * (x i + y i) - ∑ j, C.coeff i j * (x (C.keep j) + y (C.keep j)) =
      (C.scale i * x i - ∑ j, C.coeff i j * x (C.keep j)) +
      (C.scale i * y i - ∑ j, C.coeff i j * y (C.keep j))
    simp only [mul_add, Finset.sum_add_distrib]
    ring
  map_smul' k x := by
    change C.scale i * (k * x i) - ∑ j, C.coeff i j * (k * x (C.keep j)) =
      k * (C.scale i * x i - ∑ j, C.coeff i j * x (C.keep j))
    rw [mul_sub, Finset.mul_sum]
    have he : (∑ j, C.coeff i j * (k * x (C.keep j))) =
        ∑ j, k * (C.coeff i j * x (C.keep j)) := by
      apply Finset.sum_congr rfl
      intro j _
      ring
    rw [he]
    ring

def basisVector {d : ℕ} (a : Fin d) : Fin d → ℤ :=
  Pi.single a 1

/-- Check that every nonzero-scaled output dependency holds on all basis pairs. -/
def pairingCheck (C : Certificate p q) (B : Pairing m n p) : Bool :=
  decide (∀ i : Fin p, C.scale i ≠ 0) &&
  decide (∀ (i : Fin p) (a : Fin m) (b : Fin n),
    row C i (B (basisVector a) (basisVector b)) = 0)

/-- Check the same output dependencies on every right hand side. -/
def rhsCheck (C : Certificate p q) (S : RawSystem) : Bool :=
  S.all (fun e => decide (∀ i : Fin p, row C i (rhsVector e.2) = 0))

private theorem row_pairing (C : Certificate p q) (B : Pairing m n p) (i : Fin p)
    (h : ∀ a b, row C i (B (basisVector a) (basisVector b)) = 0)
    (u : Fin m → ℤ) (v : Fin n → ℤ) : row C i (B u v) = 0 := by
  let F : (Fin m → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] ℤ :=
    (LinearMap.compRight ℤ (row C i)).comp B
  have hF : F = 0 := by
    apply (Pi.basisFun ℤ (Fin m)).ext
    intro a
    apply (Pi.basisFun ℤ (Fin n)).ext
    intro b
    simpa [F, basisVector] using h a b
  exact LinearMap.congr_fun (LinearMap.congr_fun hF u) v

private theorem evalTerms_transport {W : Type*} [AddCommGroup W] [Module ℤ W]
    (B : Pairing m n p) (f : (Fin p → ℤ) →ₗ[ℤ] W)
    (u : ℕ → Fin m → ℤ) (v : ℕ → Fin n → ℤ) (ts : List RawTerm) :
    f (evalTerms B u v ts) = (ts.map fun t => t.1 • f (B (u t.2.1) (v t.2.2))).sum := by
  induction ts with
  | nil => simp [evalTerms]
  | cons t ts ih =>
    simp only [evalTerms, List.map_cons, List.sum_cons, map_add, map_zsmul] at *
    rw [ih]

private theorem evalTerms_project (C : Certificate p q) (B : Pairing m n p)
    (u : ℕ → Fin m → ℤ) (v : ℕ → Fin n → ℤ) (ts : List RawTerm) :
    evalTerms (compressPairing C B) u v ts = project C (evalTerms B u v ts) :=
  (evalTerms_transport B (project C) u v ts).symm

private theorem row_evalTerms (C : Certificate p q) (B : Pairing m n p) (i : Fin p)
    (h : ∀ a b, row C i (B (basisVector a) (basisVector b)) = 0)
    (u : ℕ → Fin m → ℤ) (v : ℕ → Fin n → ℤ) (ts : List RawTerm) :
    row C i (evalTerms B u v ts) = 0 := by
  rw [evalTerms_transport]
  simp [row_pairing C B i h]

private theorem eq_of_project_eq (C : Certificate p q)
    (hs : ∀ i, C.scale i ≠ 0) {x y : Fin p → ℤ}
    (hx : ∀ i, row C i x = 0) (hy : ∀ i, row C i y = 0)
    (hp : project C x = project C y) : x = y := by
  funext i
  have hxy : ∀ j, x (C.keep j) = y (C.keep j) := fun j => congrFun hp j
  have hx' : C.scale i * x i = ∑ j, C.coeff i j * x (C.keep j) := sub_eq_zero.mp (hx i)
  have hy' : C.scale i * y i = ∑ j, C.coeff i j * y (C.keep j) := sub_eq_zero.mp (hy i)
  apply mul_left_cancel₀ (hs i)
  rw [hx', hy']
  simp only [hxy]

/-- Each assignment satisfies the original system exactly when it satisfies the
projected system and the right hand sides pass the dependency check. -/
theorem assignment_iff (C : Certificate p q) (B : Pairing m n p) (S : RawSystem)
    (hc : pairingCheck C B = true) (u : ℕ → Fin m → ℤ) (v : ℕ → Fin n → ℤ) :
    (∀ e ∈ S, holdsEquation B u v e) ↔
    rhsCheck C S = true ∧
    (∀ e ∈ compressSystem C S, holdsEquation (compressPairing C B) u v e) := by
  simp only [pairingCheck, Bool.and_eq_true, decide_eq_true_eq] at hc
  have hrow (i : Fin p) (ts : List RawTerm) : row C i (evalTerms B u v ts) = 0 :=
    row_evalTerms C B i (hc.2 i) u v ts
  simp only [rhsCheck, List.all_eq_true, decide_eq_true_eq]
  constructor
  · intro h
    constructor
    · intro e he i
      rw [← h e he]
      exact hrow i e.1
    · intro e he
      obtain ⟨original, hm, rfl⟩ := List.mem_map.mp he
      change evalTerms (compressPairing C B) u v original.1 =
        rhsVector (List.ofFn (project C (rhsVector original.2)))
      rw [evalTerms_project, rhsVector_ofFn]
      exact congrArg (project C) (h original hm)
  · rintro ⟨hr, h⟩ e he
    have he' : compressEquation C e ∈ compressSystem C S := List.mem_map.mpr ⟨e, he, rfl⟩
    have hh := h _ he'
    change evalTerms (compressPairing C B) u v e.1 =
      rhsVector (List.ofFn (project C (rhsVector e.2))) at hh
    rw [evalTerms_project, rhsVector_ofFn] at hh
    exact eq_of_project_eq C hc.1 (fun i => hrow i e.1) (hr e he) hh

theorem rawSat_iff (C : Certificate p q) (B : Pairing m n p) (S : RawSystem)
    (hc : pairingCheck C B = true) :
    rawSat B S ↔ rhsCheck C S = true ∧
      rawSat (compressPairing C B) (compressSystem C S) := by
  constructor
  · rintro ⟨u, v, h⟩
    obtain ⟨hrs, huv⟩ := (assignment_iff C B S hc u v).mp h
    exact ⟨hrs, u, v, huv⟩
  · rintro ⟨hrs, u, v, huv⟩
    exact ⟨u, v, (assignment_iff C B S hc u v).mpr ⟨hrs, huv⟩⟩

/-- A checked output dependency either projects the equations or decides that
the right hand sides are inconsistent. -/
def compile (C : Certificate p q) (S : RawSystem) : Option RawSystem :=
  if rhsCheck C S then some (compressSystem C S) else none

theorem compile_correct (C : Certificate p q) (B : Pairing m n p) (S : RawSystem)
    (hc : pairingCheck C B = true) :
    rawSat B S ↔ (compile C S).elim False (rawSat (compressPairing C B)) := by
  rw [rawSat_iff C B S hc]
  cases h : rhsCheck C S <;> simp [compile, h]

theorem scalarEquationCount_lt (C : Certificate p q) (S : RawSystem)
    (hq : q < p) (hne : S ≠ []) :
    (compressSystem C S).length * q < S.length * p := by
  rw [compressSystem, List.length_map]
  exact Nat.mul_lt_mul_of_pos_left hq (List.length_pos_iff.mpr hne)

section Example

/-- The third output is three halves of the sum of the first two outputs. -/
def exampleValue (u : Fin 2 → ℤ) (v : Fin 1 → ℤ) (i : Fin 3) : ℤ :=
  if i.val = 0 then 2 * u 0 * v 0
  else if i.val = 1 then 6 * u 1 * v 0
  else (3 * u 0 + 9 * u 1) * v 0

def examplePairing : Pairing 2 1 3 :=
  LinearMap.mk₂ ℤ exampleValue
    (by intro u u' v; funext i; simp only [exampleValue, Pi.add_apply]; split_ifs <;> ring)
    (by
      intro k u v
      funext i
      simp only [exampleValue, Pi.smul_apply, smul_eq_mul]
      split_ifs <;> ring)
    (by intro u v v'; funext i; simp only [exampleValue, Pi.add_apply]; split_ifs <;> ring)
    (by
      intro k u v
      funext i
      simp only [exampleValue, Pi.smul_apply, smul_eq_mul]
      split_ifs <;> ring)

def exampleCertificate : Certificate 3 2 where
  keep j := ⟨j.val, Nat.lt_trans j.isLt (by decide)⟩
  scale i := if i.val = 2 then 2 else 1
  coeff i j := if i.val = 2 then 3 else if i.val = j.val then 1 else 0

theorem example_pairing_check : pairingCheck exampleCertificate examplePairing = true := by
  decide

theorem example_compile :
    compile exampleCertificate [([(1, 0, 0)], [4, 18, 33])] =
      some [([(1, 0, 0)], [4, 18])] := by
  decide

theorem example_inconsistent :
    ¬ rawSat examplePairing [([(1, 0, 0)], [4, 18, 34])] := by
  rw [compile_correct exampleCertificate examplePairing _ example_pairing_check]
  have h : compile exampleCertificate [([(1, 0, 0)], [4, 18, 34])] = none := by decide
  simp [h]

end Example

end ManinBilinear.OutputCompression


namespace ManinBilinear.OutputCompression

open scoped BigOperators Matrix

variable {m n p q : ℕ}

/-- The square table of the selected output coordinates on the selected basis pairs. -/
def pivotMinor (B : Pairing m n p) (keep : Fin q → Fin p)
    (sample : Fin q → Fin m × Fin n) : Matrix (Fin q) (Fin q) ℤ :=
  fun i j => B (basisVector (sample j).1) (basisVector (sample j).2) (keep i)

def sampleRow (B : Pairing m n p) (sample : Fin q → Fin m × Fin n) (i : Fin p) : Fin q → ℤ :=
  fun j => B (basisVector (sample j).1) (basisVector (sample j).2) i

/-- Construct coefficients from the adjugate of the selected square table.
All arithmetic is integral, including the common determinant scale. -/
def minorCertificate (B : Pairing m n p) (keep : Fin q → Fin p)
    (sample : Fin q → Fin m × Fin n) : Certificate p q where
  keep := keep
  scale _ := (pivotMinor B keep sample).det
  coeff i := sampleRow B sample i ᵥ* (pivotMinor B keep sample).adjugate

/-- If the selected coordinates span the output rows after denominators are
cleared, any nonsingular sampled minor synthesizes a passing certificate. -/
theorem minorCertificate_check_of_scaled_span (B : Pairing m n p) (keep : Fin q → Fin p)
    (sample : Fin q → Fin m × Fin n) (hdet : (pivotMinor B keep sample).det ≠ 0)
    (hspan : ∀ i : Fin p, ∃ (s : ℤ) (w : Fin q → ℤ), s ≠ 0 ∧
      ∀ (a : Fin m) (b : Fin n), s * B (basisVector a) (basisVector b) i =
        ∑ j, w j * B (basisVector a) (basisVector b) (keep j)) :
    pairingCheck (minorCertificate B keep sample) B = true := by
  simp only [pairingCheck, Bool.and_eq_true, decide_eq_true_eq]
  refine ⟨fun _ => hdet, ?_⟩
  intro i a b
  obtain ⟨s, w, hs, hspan⟩ := hspan i
  let M := pivotMinor B keep sample
  let z := sampleRow B sample i
  have hsamp : s • z = w ᵥ* M := by
    funext j
    exact hspan (sample j).1 (sample j).2
  have hcoeff : s • (z ᵥ* M.adjugate) = M.det • w := by
    rw [← Matrix.smul_vecMul, hsamp, Matrix.vecMul_vecMul, Matrix.mul_adjugate,
      Matrix.vecMul_smul, Matrix.vecMul_one]
  change M.det * B (basisVector a) (basisVector b) i -
    ∑ j, (z ᵥ* M.adjugate) j * B (basisVector a) (basisVector b) (keep j) = 0
  apply sub_eq_zero.mpr
  apply mul_left_cancel₀ hs
  rw [Finset.mul_sum]
  calc
    s * (M.det * B (basisVector a) (basisVector b) i) =
      M.det * (s * B (basisVector a) (basisVector b) i) := by ring
    _ = M.det * ∑ j, w j * B (basisVector a) (basisVector b) (keep j) := by rw [hspan]
    _ = ∑ j, M.det * (w j * B (basisVector a) (basisVector b) (keep j)) := Finset.mul_sum ..
    _ = _ := by
      apply Finset.sum_congr rfl
      intro j _
      have h := congrFun hcoeff j
      change s * (z ᵥ* M.adjugate) j = M.det * w j at h
      rw [← mul_assoc, ← mul_assoc, h]

private def tuples {α : Type*} (xs : List α) : (d : ℕ) → List (Fin d → α)
  | 0 => [Fin.elim0]
  | d + 1 => xs.flatMap fun x => (tuples xs d).map fun f => Fin.cons x f

private theorem mem_tuples {α : Type*} (xs : List α) {d : ℕ} (f : Fin d → α)
    (h : ∀ i, f i ∈ xs) : f ∈ tuples xs d := by
  induction d with
  | zero =>
    apply List.mem_singleton.mpr
    funext i
    exact Fin.elim0 i
  | succ d ih =>
    refine List.mem_flatMap.mpr ⟨f 0, h 0, List.mem_map.mpr ⟨Fin.tail f, ?_, ?_⟩⟩
    · exact ih _ (fun i => h i.succ)
    · exact Fin.cons_self_tail f

private def proposals (B : Pairing m n p) (q : ℕ) : List (Certificate p q) :=
  let coords := List.ofFn (fun i : Fin p => i)
  let pairs := (List.ofFn (fun a : Fin m => a)).flatMap fun a =>
    List.ofFn (fun b : Fin n => (a, b))
  (tuples coords q).flatMap fun keep =>
    (tuples pairs q).map fun sample => minorCertificate B keep sample

/-- Search all selected coordinate and basis-pair lists of the prescribed width. -/
def searchAtWidth (B : Pairing m n p) (q : ℕ) : Option (Certificate p q) :=
  (proposals B q).find? (fun C => pairingCheck C B)

theorem search_compile_correct (B : Pairing m n p) (C : Certificate p q) (S : RawSystem)
    (h : searchAtWidth B q = some C) :
    rawSat B S ↔ (compile C S).elim False (rawSat (compressPairing C B)) :=
  compile_correct C B S (List.find?_some (p := fun cert => pairingCheck cert B) h)

/-- A spanning selection with a nonsingular minor suffices for the search
to return a solution-preserving compiler at this width. -/
theorem searchAtWidth_complete (B : Pairing m n p)
    (keep : Fin q → Fin p) (sample : Fin q → Fin m × Fin n)
    (hdet : (pivotMinor B keep sample).det ≠ 0)
    (hspan : ∀ i : Fin p, ∃ (s : ℤ) (w : Fin q → ℤ), s ≠ 0 ∧
      ∀ (a : Fin m) (b : Fin n), s * B (basisVector a) (basisVector b) i =
        ∑ j, w j * B (basisVector a) (basisVector b) (keep j)) :
    (searchAtWidth B q).isSome := by
  apply List.find?_isSome.mpr
  refine ⟨minorCertificate B keep sample, ?_, minorCertificate_check_of_scaled_span B keep sample hdet hspan⟩
  apply List.mem_flatMap.mpr
  refine ⟨keep, mem_tuples _ keep (fun i => List.mem_ofFn.mpr ⟨keep i, rfl⟩), ?_⟩
  apply List.mem_map.mpr
  refine ⟨sample, mem_tuples _ sample (fun i => ?_), rfl⟩
  exact List.mem_flatMap.mpr ⟨(sample i).1, List.mem_ofFn.mpr ⟨(sample i).1, rfl⟩,
    List.mem_ofFn.mpr ⟨(sample i).2, rfl⟩⟩

def sampleKeep (j : Fin 2) : Fin 3 :=
  ⟨j.val, Nat.lt_trans j.isLt (by decide)⟩

def sampleBasis (j : Fin 2) : Fin 2 × Fin 1 :=
  (j, 0)

theorem minor_example_pairing_check :
    pairingCheck (minorCertificate examplePairing sampleKeep sampleBasis) examplePairing = true := by
  decide

theorem minor_example_compile :
    compile (minorCertificate examplePairing sampleKeep sampleBasis) [([(1, 0, 0)], [4, 18, 33])] =
      some [([(1, 0, 0)], [4, 18])] := by
  decide

theorem search_example :
    (searchAtWidth examplePairing 1).isNone ∧
    ((searchAtWidth examplePairing 2).bind fun C =>
      compile C [([(1, 0, 0)], [4, 18, 33])]) = some [([(1, 0, 0)], [4, 18])] := by
  constructor <;> decide

end ManinBilinear.OutputCompression
