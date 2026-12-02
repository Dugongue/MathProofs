import RawTensorSearch
import GaloisTransport
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

namespace RationalTensorPresentation

open RationalTensorComputability RationalCode
open scoped BigOperators

abbrev RawVector := List RationalCode

def vectorEntry (x : RawVector) (i : ℕ) : RationalCode := x.getD i zero

def decodeVector (d : ℕ) (x : RawVector) : Fin d → ℚ :=
  fun i => value (vectorEntry x i)

/-- Multiply over an encoded basis. The entry `T i j k` is the `k` coordinate
of the product of basis vectors `i` and `j`. -/
def productVector (d : ℕ) (T : RawTensor) (x y : RawVector) : RawVector :=
  (List.range d).map fun k => sumOver d fun i => sumOver d fun j =>
    times (times (vectorEntry x i) (vectorEntry y j)) (tensorEntry T i j k)

/-- Apply a linear map whose row `i` gives the image of basis vector `i`. -/
def applyVector (d : ℕ) (M : RawMatrix) (x : RawVector) : RawVector :=
  (List.range d).map fun k => sumOver d fun i =>
    times (vectorEntry x i) (matrixEntry M i k)

def equalVector (d : ℕ) (x y : RawVector) : Bool :=
  allOver d fun k => equal (vectorEntry x k) (vectorEntry y k)

def tableProduct (T : RawTensor) (i j : ℕ) : RawVector :=
  (T.getD i []).getD j []

/-- Check a unital multiplicative map against the supplied multiplication table. -/
def checkFieldMap (d : ℕ) (T : RawTensor) (e : RawVector) (M : RawMatrix) : Bool :=
  equalVector d (applyVector d M e) e &&
    allOver d (fun i => allOver d fun j =>
      equalVector d (applyVector d M (tableProduct T i j))
        (productVector d T (M.getD i []) (M.getD j [])))

theorem decodeVector_surjective (d : ℕ) : Function.Surjective (decodeVector d) := by
  intro x
  let code (i : Fin d) := Classical.choose (value_surjective (x i))
  have hc (i : Fin d) := Classical.choose_spec (value_surjective (x i))
  refine ⟨List.ofFn code, ?_⟩
  funext i
  simpa [decodeVector, vectorEntry, List.getD, List.getElem?_ofFn, i.isLt, code] using hc i

theorem decode_productVector (d : ℕ) (T : RawTensor) (x y : RawVector) (k : Fin d) :
    decodeVector d (productVector d T x y) k = ∑ i : Fin d, ∑ j : Fin d,
      (decodeVector d x i * decodeVector d y j) * value (tensorEntry T i j k) := by
  simp [decodeVector, vectorEntry, productVector, List.getD, k.isLt, value_sumOver, value_times]

theorem decode_applyVector (d : ℕ) (M : RawMatrix) (x : RawVector) (k : Fin d) :
    decodeVector d (applyVector d M x) k =
      ∑ i : Fin d, decodeVector d x i * value (matrixEntry M i k) := by
  simp [decodeVector, vectorEntry, applyVector, List.getD, k.isLt, value_sumOver, value_times]

theorem equalVector_iff (d : ℕ) (x y : RawVector) :
    equalVector d x y = true ↔ decodeVector d x = decodeVector d y := by
  simp only [equalVector, allOver_true, equal_true_iff, decodeVector, funext_iff]

open Primrec

private theorem prim_sum {α : Type} [Primcodable α] {n : α → ℕ} {f : α → ℕ → RationalCode}
    (hn : Primrec n) (hf : Primrec₂ f) : Primrec (fun x => sumOver (n x) (f x)) := by
  unfold sumOver
  exact nat_rec' hn (const _) (RationalCode.prim_plus.comp
    (snd.comp snd) (hf.comp fst (fst.comp snd))).to₂

private theorem prim_all {α : Type} [Primcodable α] {n : α → ℕ} {f : α → ℕ → Bool}
    (hn : Primrec n) (hf : Primrec₂ f) : Primrec (fun x => allOver (n x) (f x)) := by
  unfold allOver
  exact nat_rec' hn (const _) (Primrec.and.comp
    (snd.comp snd) (hf.comp fst (fst.comp snd))).to₂

private theorem prim_entry {α : Type} [Primcodable α] {x : α → RawVector} {i : α → ℕ}
    (hx : Primrec x) (hi : Primrec i) : Primrec (fun a => vectorEntry (x a) (i a)) :=
  (list_getD zero).comp hx hi

private theorem prim_matrix_entry {α : Type} [Primcodable α]
    {M : α → RawMatrix} {i j : α → ℕ} (hM : Primrec M) (hi : Primrec i) (hj : Primrec j) :
    Primrec (fun a => matrixEntry (M a) (i a) (j a)) :=
  prim_entry ((list_getD []).comp hM hi) hj

theorem prim_productVector :
    Primrec (fun a : ℕ × RawTensor × RawVector × RawVector =>
      productVector a.1 a.2.1 a.2.2.1 a.2.2.2) := by
  refine list_map (list_range.comp fst) ?_
  unfold Primrec₂
  refine prim_sum (fst.comp fst) (prim_sum (fst.comp (fst.comp fst)) ?_)
  unfold Primrec₂
  let src : Primrec (fun s : (((ℕ × RawTensor × RawVector × RawVector) × ℕ) × ℕ) × ℕ =>
      s.1.1.1) := fst.comp (fst.comp fst)
  let k : Primrec (fun s : (((ℕ × RawTensor × RawVector × RawVector) × ℕ) × ℕ) × ℕ =>
      s.1.1.2) := snd.comp (fst.comp fst)
  let i : Primrec (fun s : (((ℕ × RawTensor × RawVector × RawVector) × ℕ) × ℕ) × ℕ =>
      s.1.2) := snd.comp fst
  exact RationalCode.prim_times.comp
    (RationalCode.prim_times.comp
      (prim_entry (fst.comp (snd.comp (snd.comp src))) i)
      (prim_entry (snd.comp (snd.comp (snd.comp src))) snd))
    (prim_tensorEntry (fst.comp (snd.comp src)) i snd k)

theorem prim_applyVector :
    Primrec (fun a : ℕ × RawMatrix × RawVector => applyVector a.1 a.2.1 a.2.2) := by
  refine list_map (list_range.comp fst) ?_
  unfold Primrec₂
  refine prim_sum (fst.comp fst) ?_
  unfold Primrec₂
  let src : Primrec (fun s : ((ℕ × RawMatrix × RawVector) × ℕ) × ℕ =>
      s.1.1) := fst.comp fst
  exact RationalCode.prim_times.comp
    (prim_entry (snd.comp (snd.comp src)) snd)
    (prim_matrix_entry (fst.comp (snd.comp src)) snd (snd.comp fst))

theorem prim_equalVector :
    Primrec (fun a : ℕ × RawVector × RawVector => equalVector a.1 a.2.1 a.2.2) := by
  refine prim_all fst ?_
  unfold Primrec₂
  exact RationalCode.prim_equal.comp (prim_entry (fst.comp (snd.comp fst)) snd)
    (prim_entry (snd.comp (snd.comp fst)) snd)

set_option maxHeartbeats 3000000 in
theorem prim_checkFieldMap :
    Primrec (fun a : ℕ × RawTensor × RawVector × RawMatrix =>
      checkFieldMap a.1 a.2.1 a.2.2.1 a.2.2.2) := by
  let T : Primrec (fun a : ℕ × RawTensor × RawVector × RawMatrix => a.2.1) := fst.comp snd
  let e : Primrec (fun a : ℕ × RawTensor × RawVector × RawMatrix => a.2.2.1) := fst.comp (snd.comp snd)
  let M : Primrec (fun a : ℕ × RawTensor × RawVector × RawMatrix => a.2.2.2) := snd.comp (snd.comp snd)
  refine Primrec.and.comp (prim_equalVector.comp
    (fst.pair ((prim_applyVector.comp (fst.pair (M.pair e))).pair e))) (prim_all fst ?_)
  unfold Primrec₂
  refine prim_all (fst.comp fst) ?_
  unfold Primrec₂
  let src : Primrec (fun s : ((ℕ × RawTensor × RawVector × RawMatrix) × ℕ) × ℕ =>
    s.1.1) := fst.comp fst
  let n := fst.comp src
  let m := M.comp src
  let i : Primrec (fun s : ((ℕ × RawTensor × RawVector × RawMatrix) × ℕ) × ℕ =>
    s.1.2) := snd.comp fst
  let ij := (list_getD ([] : RawVector)).comp
    ((list_getD ([] : RawMatrix)).comp (T.comp src) i) snd
  exact prim_equalVector.comp (n.pair
    ((prim_applyVector.comp (n.pair (m.pair ij))).pair
     (prim_productVector.comp (n.pair ((T.comp src).pair
       (((list_getD ([] : RawVector)).comp m i).pair ((list_getD ([] : RawVector)).comp m snd)))))))

section Field

variable {L : Type*} [Field L] [Algebra ℚ L] {d : ℕ}

/-- A raw vector represents a field element in a fixed rational basis. -/
def Represents (b : Module.Basis (Fin d) ℚ L) (x : RawVector) (u : L) : Prop :=
  ∀ i, decodeVector d x i = b.repr u i

def IsMultiplicationTable (b : Module.Basis (Fin d) ℚ L) (T : RawTensor) : Prop :=
  ∀ i j : Fin d, Represents b (tableProduct T i j) (b i * b j)

theorem represents_injective (b : Module.Basis (Fin d) ℚ L) {x : RawVector} {u v : L}
    (hu : Represents b x u) (hv : Represents b x v) : u = v :=
  b.repr.injective (Finsupp.ext fun i => (hu i).symm.trans (hv i))

theorem represents_product (b : Module.Basis (Fin d) ℚ L) {T : RawTensor}
    (hT : IsMultiplicationTable b T) {x y : RawVector} {u v : L}
    (hx : Represents b x u) (hy : Represents b y v) :
    Represents b (productVector d T x y) (u * v) := by
  intro k
  rw [decode_productVector, RationalTensorFormal.algebra_mul_coordinates]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  rw [hx i, hy j, ← hT i j k]
  rfl

/-- The linear map with column coordinates stored as rows of the input. -/
noncomputable def fieldLinearMap (b : Module.Basis (Fin d) ℚ L) (M : RawMatrix) : L →ₗ[ℚ] L :=
  (Matrix.transpose (decodeMatrix d M)).toLin b b

private theorem repr_fieldLinearMap (b : Module.Basis (Fin d) ℚ L) (M : RawMatrix)
    (u : L) (k : Fin d) :
    b.repr (fieldLinearMap b M u) k = ∑ i : Fin d, b.repr u i * value (matrixEntry M i k) := by
  rw [fieldLinearMap, Matrix.repr_toLin, Matrix.mulVec, dotProduct]
  simp only [Matrix.transpose_apply, decodeMatrix, Matrix.of_apply]
  apply Finset.sum_congr rfl
  intro i _
  exact mul_comm _ _

theorem represents_apply (b : Module.Basis (Fin d) ℚ L) (M : RawMatrix)
    {x : RawVector} {u : L} (hx : Represents b x u) :
    Represents b (applyVector d M x) (fieldLinearMap b M u) := by
  intro k
  rw [decode_applyVector, repr_fieldLinearMap]
  apply Finset.sum_congr rfl
  intro i _
  rw [hx i]

theorem represents_image (b : Module.Basis (Fin d) ℚ L) (M : RawMatrix) (i : Fin d) :
    Represents b (M.getD i []) (fieldLinearMap b M (b i)) := by
  intro k
  rw [repr_fieldLinearMap]
  simp [Finsupp.single_apply, decodeVector, vectorEntry, matrixEntry, ite_mul]

private theorem map_mul_of_basis (b : Module.Basis (Fin d) ℚ L) (f : L →ₗ[ℚ] L)
    (h : ∀ i j, f (b i * b j) = f (b i) * f (b j)) (x y : L) :
    f (x * y) = f x * f y := by
  let X := fun i : Fin d => b.repr x i • b i
  let Y := fun i : Fin d => b.repr y i • b i
  have hx : ∑ i, X i = x := b.sum_repr x
  have hy : ∑ i, Y i = y := b.sum_repr y
  rw [← hx, ← hy]
  simp only [map_sum, Finset.sum_mul, Finset.mul_sum, map_smul, X, Y,
    Algebra.smul_mul_assoc, Algebra.mul_smul_comm, h]

/-- The supplied code passes exactly when its proposed images of the basis come from
a genuine rational algebra automorphism. The dimension is arbitrary. -/
theorem checkFieldMap_iff (b : Module.Basis (Fin d) ℚ L) (T : RawTensor)
    (e : RawVector) (M : RawMatrix) (hT : IsMultiplicationTable b T)
    (he : Represents b e (1 : L)) :
    checkFieldMap d T e M = true ↔
      ∃ σ : L ≃ₐ[ℚ] L, ∀ i : Fin d, Represents b (M.getD i []) (σ (b i)) := by
  let f := fieldLinearMap b M
  have productRight (i j : Fin d) :
      Represents b (productVector d T (M.getD i []) (M.getD j []))
        (f (b i) * f (b j)) :=
    represents_product b hT (represents_image b M i) (represents_image b M j)
  have productLeft (i j : Fin d) :
      Represents b (applyVector d M (tableProduct T i j)) (f (b i * b j)) :=
    represents_apply b M (hT i j)
  have unitLeft : Represents b (applyVector d M e) (f 1) := represents_apply b M he
  simp only [checkFieldMap, Bool.and_eq_true, allOver_true, equalVector_iff]
  constructor
  · rintro ⟨hunit, hmul⟩
    have hf₁ : f 1 = 1 := represents_injective b unitLeft (fun i => by rw [hunit]; exact he i)
    have hf₂ : ∀ x y, f (x * y) = f x * f y :=
      map_mul_of_basis b f (fun i j =>
        represents_injective b (productLeft i j) (fun k => by
          rw [hmul i j]
          exact productRight i j k))
    let σ : L →ₐ[ℚ] L :=
      { toFun := f
        map_one' := hf₁
        map_zero' := f.map_zero
        map_add' := f.map_add
        map_mul' := hf₂
        commutes' := fun r => by
          change f (algebraMap ℚ L r) = algebraMap ℚ L r
          have hr : algebraMap ℚ L r = r • (1 : L) := by simp [Algebra.smul_def]
          rw [hr, map_smul, hf₁] }
    have : FiniteDimensional ℚ L := Module.Finite.of_basis b
    let ψ := AlgEquiv.ofBijective σ ⟨σ.injective, LinearMap.surjective_of_injective
      (f := f) σ.injective⟩
    exact ⟨ψ, represents_image b M⟩
  · rintro ⟨σ, hσ⟩
    have hf : f = σ.toLinearMap :=
      b.ext fun i => represents_injective b (represents_image b M i) (hσ i)
    constructor
    · funext i
      have h := unitLeft i
      rw [hf] at h
      simp only [AlgEquiv.toLinearMap_apply, map_one] at h
      exact h.trans (he i).symm
    · intro i j
      funext k
      have hl := productLeft i j k
      have hr := productRight i j k
      rw [hf] at hl hr
      simp only [map_mul, AlgEquiv.toLinearMap_apply] at hl hr
      exact hl.trans hr.symm

/-- Every rational-algebra automorphism admits a passing raw coordinate matrix. -/
theorem exists_fieldMap_code (b : Module.Basis (Fin d) ℚ L) (T : RawTensor)
    (e : RawVector) (hT : IsMultiplicationTable b T) (he : Represents b e (1 : L))
    (σ : L ≃ₐ[ℚ] L) :
    ∃ M : RawMatrix, checkFieldMap d T e M = true ∧
      ∀ i : Fin d, Represents b (M.getD i []) (σ (b i)) := by
  obtain ⟨M, hM⟩ := decodeMatrix_surjective d
    (Matrix.of fun i k => b.repr (σ (b i)) k)
  have h : ∀ i : Fin d, Represents b (M.getD i []) (σ (b i)) := by
    intro i k
    exact congrFun (congrFun hM i) k
  exact ⟨M, (checkFieldMap_iff b T e M hT he).2 ⟨σ, h⟩, h⟩

/-- Given an actual rational basis, the relevant finite tables always have rational codes. -/
theorem exists_basis_tables (b : Module.Basis (Fin d) ℚ L) :
    ∃ (T : RawTensor) (e : RawVector), IsMultiplicationTable b T ∧ Represents b e 1 := by
  obtain ⟨T, hT⟩ := decodeTensor_surjective d d d (fun i j k => b.repr (b i * b j) k)
  obtain ⟨e, he⟩ := decodeVector_surjective d (fun i => b.repr (1 : L) i)
  exact ⟨T, e, (fun i j k => congrFun (congrFun (congrFun hT i) j) k),
    fun i => congrFun he i⟩

/-- Test an inverse with multiplication and equality in the supplied table. -/
def checkFieldInverse (d : ℕ) (T : RawTensor) (e x y : RawVector) : Bool :=
  equalVector d (productVector d T x y) e

theorem prim_checkFieldInverse :
    Primrec (fun a : ℕ × RawTensor × RawVector × RawVector × RawVector =>
      checkFieldInverse a.1 a.2.1 a.2.2.1 a.2.2.2.1 a.2.2.2.2) := by
  let n : Primrec (fun a : ℕ × RawTensor × RawVector × RawVector × RawVector => a.1) := fst
  let T : Primrec (fun a : ℕ × RawTensor × RawVector × RawVector × RawVector => a.2.1) := fst.comp snd
  let e : Primrec (fun a : ℕ × RawTensor × RawVector × RawVector × RawVector =>
    a.2.2.1) := fst.comp (snd.comp snd)
  let xy : Primrec (fun a : ℕ × RawTensor × RawVector × RawVector × RawVector =>
    a.2.2.2) := snd.comp (snd.comp snd)
  exact prim_equalVector.comp (n.pair ((prim_productVector.comp (n.pair (T.pair xy))).pair e))

theorem checkFieldInverse_iff (b : Module.Basis (Fin d) ℚ L) {T : RawTensor}
    {e x y : RawVector} {u v : L} (hT : IsMultiplicationTable b T)
    (he : Represents b e 1) (hx : Represents b x u) (hy : Represents b y v) :
    checkFieldInverse d T e x y = true ↔ u * v = 1 := by
  rw [checkFieldInverse, equalVector_iff]
  have hxy := represents_product b hT hx hy
  constructor
  · intro h
    exact represents_injective b hxy (fun i => by rw [h]; exact he i)
  · intro h
    funext i
    have hcoord := hxy i
    rw [h] at hcoord
    exact hcoord.trans (he i).symm

/-- Enumeration of inverse witnesses terminates for every nonzero field element. -/
theorem exists_fieldInverse_code_iff (b : Module.Basis (Fin d) ℚ L)
    {T : RawTensor} {e x : RawVector} {u : L} (hT : IsMultiplicationTable b T)
    (he : Represents b e 1) (hx : Represents b x u) :
    (∃ y, checkFieldInverse d T e x y = true) ↔ u ≠ 0 := by
  constructor
  · rintro ⟨y, h⟩
    obtain ⟨v, hv⟩ : ∃ v, Represents b y v := by
      refine ⟨b.equivFun.symm (decodeVector d y), fun i => ?_⟩
      exact (congrFun (b.equivFun.apply_symm_apply _) i).symm
    have hz := (checkFieldInverse_iff b hT he hx hv).1 h
    intro hu
    rw [hu, zero_mul] at hz
    exact zero_ne_one hz
  · intro hu
    obtain ⟨y, hy⟩ := decodeVector_surjective d (fun i => b.repr u⁻¹ i)
    exact ⟨y, (checkFieldInverse_iff b hT he hx (congrFun hy)).2 (mul_inv_cancel₀ hu)⟩

end Field

end RationalTensorPresentation
