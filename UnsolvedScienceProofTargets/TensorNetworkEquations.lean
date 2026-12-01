import Mathlib.Algebra.MvPolynomial.Monad
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.RingTheory.Ideal.Operations
import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Push
import Mathlib.LinearAlgebra.Eigenspace.Charpoly
import Mathlib.LinearAlgebra.Matrix.Basis
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Data.Complex.Basic
import Mathlib.RingTheory.Polynomial.Resultant.Basic
import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.FieldTheory.Separable
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Ring
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Degree.Defs
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.LinearAlgebra.Projection
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Determinant
import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.RingTheory.Nullstellensatz
import Mathlib.Algebra.Category.ModuleCat.Ext.Basic
import Mathlib.Algebra.Module.Submodule.Union
import Mathlib.Algebra.Order.Antidiag.FinsuppEquiv
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Ideal
import Mathlib.RingTheory.MvPolynomial.Ideal
import Mathlib.RingTheory.Regular.Category
import Mathlib.RingTheory.Regular.LinearMap

/-!
The equal-outer-bond, two-slice triangle tensor network.

The affine Zariski closure of the contractions has an exact finite equation system
from polynomial substitution. The flattening and binary-divisor constraints are
proved on the whole closure. The binary-divisor locus has homogeneous Macaulay
equations at the stated effective degree. The flattening and divisor criterion
is an equivalence when the outer bond dimension is one or two, or the middle
bond dimension is one. The critical-pencil converse in the general dimensions
remains open in Lean.
-/

/-
Adapted from OpenAI's formalization of Problem 336, Apache-2.0.
OAI/Probability/SpanningForest/CauchyBinet.lean, revision
adc7f1241b42e322a6451854ab7e4b4c146bf78a.
-/
namespace TensorCauchyBinet

noncomputable section

open Matrix Polynomial
open scoped BigOperators

variable {R m n : Type*} [CommRing R]
variable [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]

theorem coeff_det_one_add_X_smul_card (M : Matrix n n R) :
    (Matrix.det (1 + (X : R[X]) • M.map C)).coeff (Fintype.card n) = M.det := by
  rw [Matrix.coeff_det_one_add_X_smul_eq_sum_minors]
  have hsets : (Finset.univ : Finset n).powersetCard (Fintype.card n) =
      {Finset.univ} := by
    ext s
    simp only [Finset.mem_powersetCard, Finset.subset_univ, true_and,
      Finset.mem_singleton]
    exact Finset.card_eq_iff_eq_univ s
  rw [hsets, Finset.sum_singleton]
  let e : (Finset.univ : Finset n) ≃ n :=
    { toFun := Subtype.val
      invFun := fun i => ⟨i, Finset.mem_univ i⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  exact Matrix.det_submatrix_equiv_self e M

theorem det_one_add_X_mul_comm (A : Matrix n m R) (B : Matrix m n R) :
    Matrix.det (1 + (X : R[X]) • (A * B).map C) =
      Matrix.det (1 + (X : R[X]) • (B * A).map C) := by
  simpa only [Matrix.smul_mul, Matrix.mul_smul, ← Matrix.map_mul] using
    Matrix.det_one_add_mul_comm ((X : R[X]) • A.map C) (B.map C)

theorem det_mul_eq_sum_principal_minors (A : Matrix n m R) (B : Matrix m n R) :
    Matrix.det (A * B) =
      ∑ s ∈ (Finset.univ : Finset m).powersetCard (Fintype.card n),
        Matrix.det ((B * A).submatrix (Subtype.val : s → m) (Subtype.val : s → m)) := by
  rw [← coeff_det_one_add_X_smul_card (A * B), det_one_add_X_mul_comm A B,
    Matrix.coeff_det_one_add_X_smul_eq_sum_minors]

abbrev ColumnSets (n m : Type*) [Fintype n] [Fintype m] :=
  ((Finset.univ : Finset m).powersetCard (Fintype.card n))

def columnIndexEquiv (s : ColumnSets n m) : (s.val : Finset m) ≃ n :=
  Fintype.equivOfCardEq (by
    rw [Fintype.card_coe]
    exact (Finset.mem_powersetCard.mp s.property).2)

def columnMinor (A : Matrix n m R) (s : ColumnSets n m) :
    Matrix (s.val : Finset m) (s.val : Finset m) R :=
  A.submatrix (columnIndexEquiv s) Subtype.val

theorem det_mul_eq_sum_minors (A : Matrix n m R) (B : Matrix m n R) :
    Matrix.det (A * B) =
      ∑ s : ColumnSets n m,
        (columnMinor A s).det *
          (B.submatrix Subtype.val (columnIndexEquiv s)).det := by
  rw [det_mul_eq_sum_principal_minors, ← Finset.sum_coe_sort]
  apply Finset.sum_congr rfl
  intro s _
  rw [← Matrix.submatrix_mul_equiv B A Subtype.val (columnIndexEquiv s) Subtype.val,
    Matrix.det_mul]
  exact mul_comm _ _

end

end TensorCauchyBinet

namespace TriangleTensorNetwork

open Matrix

private def fullBlock {a b n : ℕ} (r : Fin n → Fin a × Fin b) (k : Fin b) : Prop :=
  ∀ x : Fin a, (x, k) ∈ Set.range r

open scoped Classical in
private theorem card_fullBlock {a b n : ℕ} (r : Fin n → Fin a × Fin b)
    (hr : Function.Injective r) (s : ℕ) (hn : n = a * b - b + s)
    (ha : 0 < a) (hs : s ≤ b) :
    s ≤ (Finset.univ.filter (fullBlock r)).card := by
  classical
  let U : Finset (Fin a × Fin b) := (Finset.univ.image r)ᶜ
  have hm (k : {k : Fin b // ¬ fullBlock r k}) : ∃ x : Fin a, (x, k.1) ∈ U := by
    have hk := k.2
    unfold fullBlock at hk
    push Not at hk
    obtain ⟨x, hx⟩ := hk
    exact ⟨x, by simpa [U] using hx⟩
  let f (k : {k : Fin b // ¬ fullBlock r k}) : U :=
    ⟨((hm k).choose, k.1), (hm k).choose_spec⟩
  have hf : Function.Injective f := by
    intro k l h
    exact Subtype.ext (congrArg (fun z : U => z.val.2) h)
  have h := Fintype.card_le_of_injective f hf
  rw [Fintype.card_subtype, Fintype.card_coe] at h
  have hU : U.card = a * b - n := by
    simp [U, Finset.card_compl, Finset.card_image_of_injective _ hr]
  rw [hU] at h
  have hsum := Finset.card_filter_add_card_filter_not
    (s := (Finset.univ : Finset (Fin b))) (fullBlock r)
  rw [Finset.card_univ, Fintype.card_fin] at hsum
  have hba : b ≤ a * b := by
    simpa using Nat.mul_le_mul_right b (Nat.succ_le_of_lt ha)
  omega

private theorem det_two_equivs_dvd {A m k : Type*} [CommRing A]
    [Fintype m] [Fintype k] [DecidableEq m] [DecidableEq k]
    (M : Matrix m m A) (r c : k ≃ m) :
    M.det ∣ (M.submatrix r c).det := by
  let σ : Equiv.Perm k := c.trans r.symm
  have H : (M.submatrix r r).submatrix id σ = M.submatrix r c := by
    ext i j
    simp [σ, Matrix.submatrix_apply]
  rw [← H, Matrix.det_permute', Matrix.det_submatrix_equiv_self]
  exact dvd_mul_left _ _

/-- Every `(ab - b + s)`-minor of the direct sum of `b` copies of `K` is
divisible by `det K ^ s`, over any commutative ring. -/
theorem repeated_block_minor_dvd {A : Type*} [CommRing A] {a b s : ℕ}
    (ha : 0 < a) (hs : s ≤ b) (K : Matrix (Fin a) (Fin a) A)
    (r c : Fin (a * b - b + s) → Fin a × Fin b) :
    K.det ^ s ∣ ((Matrix.blockDiagonal (fun _ : Fin b => K)).submatrix r c).det := by
  classical
  let n := a * b - b + s
  let B := Matrix.blockDiagonal (fun _ : Fin b => K)
  let M := B.submatrix r c
  change K.det ^ s ∣ M.det
  by_cases hr : Function.Injective r
  swap
  · obtain ⟨i, j, hij, hne⟩ : ∃ i j, r i = r j ∧ i ≠ j := by
      simpa [Function.Injective] using hr
    have hz : M.det = 0 := Matrix.det_zero_of_row_eq hne (by ext k; simp [M, hij])
    rw [hz]
    exact dvd_zero _
  by_cases hc : Function.Injective c
  swap
  · obtain ⟨i, j, hij, hne⟩ : ∃ i j, c i = c j ∧ i ≠ j := by
      simpa [Function.Injective] using hc
    have hz : M.det = 0 := Matrix.det_zero_of_column_eq hne (by intro k; simp [M, hij])
    rw [hz]
    exact dvd_zero _
  by_cases hp : ∃ σ : Equiv.Perm (Fin n), ∀ i, (r (σ i)).2 = (c i).2
  swap
  · push Not at hp
    have hz : M.det = 0 := by
      rw [Matrix.det_apply']
      apply Finset.sum_eq_zero
      intro σ _
      obtain ⟨i, hi⟩ := hp σ
      have hz' : M (σ i) i = 0 := by
        change B (r (σ i)) (c i) = 0
        simp [B, Matrix.blockDiagonal_apply, hi]
      have hpz : (∏ j, M (σ j) j) = 0 :=
        Finset.prod_eq_zero (f := fun j => M (σ j) j) (Finset.mem_univ i) hz'
      rw [hpz, mul_zero]
    rw [hz]
    exact dvd_zero _
  obtain ⟨σ, hσ⟩ := hp
  let N := M.submatrix σ id
  let g (i : Fin n) := (c i).2
  have hn : Matrix.BlockTriangular N g := by
    intro i j hij
    have hne : (r (σ i)).2 ≠ (c j).2 := by
      rw [hσ i]
      exact ne_of_gt hij
    change B (r (σ i)) (c j) = 0
    simp [B, Matrix.blockDiagonal_apply, hne]
  let r' : Fin n → Fin a × Fin b := r ∘ σ
  have hr' : Function.Injective r' := hr.comp σ.injective
  have hfull : s ≤ (Finset.univ.filter (fullBlock r')).card :=
    card_fullBlock r' hr' s rfl ha hs
  have hblock (k : Fin b) (hk : fullBlock r' k) : K.det ∣ (N.toSquareBlock g k).det := by
    let f (i : {i // g i = k}) : Fin a := (r' i.1).1
    let h (i : {i // g i = k}) : Fin a := (c i.1).1
    have hf : Function.Injective f := by
      intro i j hij
      apply Subtype.ext
      apply hr'
      apply Prod.ext hij
      show (r (σ i.1)).2 = (r (σ j.1)).2
      rw [hσ i.1, hσ j.1]
      exact i.2.trans j.2.symm
    have hf' : Function.Surjective f := by
      intro x
      obtain ⟨i, hi⟩ := hk x
      have hi₂ : g i = k := (hσ i).symm.trans (congrArg Prod.snd hi)
      exact ⟨⟨i, hi₂⟩, congrArg Prod.fst hi⟩
    let ef : {i // g i = k} ≃ Fin a := Equiv.ofBijective f ⟨hf, hf'⟩
    have hh : Function.Injective h := by
      intro i j hij
      exact Subtype.ext (hc (Prod.ext hij (i.2.trans j.2.symm)))
    have hh' : Function.Surjective h := by
      intro x
      obtain ⟨y, hy⟩ := Finite.surjective_of_injective (hh.comp ef.symm.injective) x
      exact ⟨ef.symm y, hy⟩
    let eh : {i // g i = k} ≃ Fin a := Equiv.ofBijective h ⟨hh, hh'⟩
    have hm : N.toSquareBlock g k = K.submatrix ef eh := by
      ext i j
      have heq : (r (σ i.1)).2 = (c j.1).2 := (hσ i.1).trans (i.2.trans j.2.symm)
      change B (r (σ i.1)) (c j.1) = K (r' i.1).1 (c j.1).1
      simp [B, Matrix.blockDiagonal_apply, heq, r']
    rw [hm]
    exact det_two_equivs_dvd K ef eh
  have hprod : K.det ^ (Finset.univ.filter (fullBlock r')).card ∣ N.det := by
    rw [Matrix.BlockTriangular.det_fintype hn, ← Finset.prod_const, Finset.prod_filter]
    apply Finset.prod_dvd_prod_of_dvd
    intro k _
    by_cases hk : fullBlock r' k
    · simpa [hk] using hblock k hk
    · simp [hk]
  have hDN := (pow_dvd_pow K.det hfull).trans hprod
  let T : Matrix (Fin n) (Fin n) A := N.submatrix σ.symm id
  have ht : T = M := by ext i j; simp [T, N]
  rw [← ht, show T.det = _ from Matrix.det_permute σ.symm N]
  exact dvd_mul_of_dvd_right hDN _

end TriangleTensorNetwork

namespace TriangleTensorNetwork

open Matrix

variable {𝕜 : Type*} [Field 𝕜]
variable {u v : Type*} [Fintype u] [Fintype v]

abbrev Pencil (u v 𝕜 : Type*) := Fin 2 → Matrix u v 𝕜

/-- The graph tensor on the two equal outer bonds gives `K ⊗ I_b` on each slice. -/
def repeatedBlock {a b : ℕ} (K : Matrix (Fin a) (Fin a) 𝕜) :
    Matrix (Fin a × Fin b) (Fin a × Fin b) 𝕜 :=
  fun i j => if i.2 = j.2 then K i.1 j.1 else 0

/-- Contraction with the three local maps, using their matrix coordinates. -/
def contract {a b : ℕ} (L : Matrix u (Fin a × Fin b) 𝕜)
    (R : Matrix (Fin a × Fin b) v 𝕜) (K : Pencil (Fin a) (Fin a) 𝕜) : Pencil u v 𝕜 :=
  fun s => L * repeatedBlock (K s) * R

def exactNetwork (a b : ℕ) : Set (Pencil u v 𝕜) :=
  { P | ∃ (L : Matrix u (Fin a × Fin b) 𝕜) (R : Matrix (Fin a × Fin b) v 𝕜)
      (K : Pencil (Fin a) (Fin a) 𝕜), contract L R K = P }

abbrev Coordinate (u v : Type*) := Fin 2 × u × v

def coordinates (P : Pencil u v 𝕜) : Coordinate u v → 𝕜 :=
  fun x => P x.1 x.2.1 x.2.2

/-- The affine Zariski closure as the common zero set of the vanishing polynomials. -/
def zariskiClosure (S : Set (Pencil u v 𝕜)) : Set (Pencil u v 𝕜) :=
  { P | ∀ f : MvPolynomial (Coordinate u v) 𝕜,
      (∀ Q ∈ S, MvPolynomial.eval (coordinates Q) f = 0) →
      MvPolynomial.eval (coordinates P) f = 0 }

def network (a b : ℕ) : Set (Pencil u v 𝕜) :=
  zariskiClosure (exactNetwork a b)

omit [Fintype u] [Fintype v] in
theorem exactNetwork_subset_network (a b : ℕ) :
    (exactNetwork a b : Set (Pencil u v 𝕜)) ⊆ network a b := by
  intro P hP f hf
  exact hf P hP

def horizontal (P : Pencil u v 𝕜) : Matrix u (Fin 2 × v) 𝕜 :=
  fun i j => P j.1 i j.2

def vertical (P : Pencil u v 𝕜) : Matrix (Fin 2 × u) v 𝕜 :=
  fun i j => P i.1 i.2 j

omit [Fintype u] in
theorem horizontal_contract_rank_le {a b : ℕ} (L : Matrix u (Fin a × Fin b) 𝕜)
    (R : Matrix (Fin a × Fin b) v 𝕜) (K : Pencil (Fin a) (Fin a) 𝕜) :
    (horizontal (contract L R K)).rank ≤ a * b := by
  let B : Matrix (Fin a × Fin b) (Fin 2 × v) 𝕜 :=
    Matrix.of fun i j => ((repeatedBlock (K j.1) * R) : Matrix (Fin a × Fin b) v 𝕜) i j.2
  have h : horizontal (contract L R K) = L * B := by
    ext i j
    change (((L * repeatedBlock (K j.1)) * R) : Matrix u v 𝕜) i j.2 = (L * B) i j
    rw [Matrix.mul_assoc]
    rfl
  rw [h]
  exact (Matrix.rank_mul_le_left L B).trans (by simpa using L.rank_le_card_width)

omit [Fintype u] in
theorem vertical_contract_rank_le {a b : ℕ} (L : Matrix u (Fin a × Fin b) 𝕜)
    (R : Matrix (Fin a × Fin b) v 𝕜) (K : Pencil (Fin a) (Fin a) 𝕜) :
    (vertical (contract L R K)).rank ≤ a * b := by
  let A : Matrix (Fin 2 × u) (Fin a × Fin b) 𝕜 :=
    Matrix.of fun i j => ((L * repeatedBlock (K i.1)) : Matrix u (Fin a × Fin b) 𝕜) i.2 j
  have h : vertical (contract L R K) = A * R := by
    ext i j
    rfl
  rw [h]
  exact (Matrix.rank_mul_le_right A R).trans (by simpa using R.rank_le_card_height)

theorem det_submatrix_eq_zero_of_rank_lt {i j : Type*} [Fintype j] {n : ℕ}
    (A : Matrix i j 𝕜) (hr : A.rank < n) (r : Fin n → i) (c : Fin n → j) :
    Matrix.det (A.submatrix r c) = 0 := by
  by_contra hn
  have hrank : (A.submatrix r c).rank = n := by
    simpa using Matrix.rank_of_det_ne_zero hn
  have hle := A.rank_submatrix_le r c
  omega

private theorem exists_independent_rows {i j : Type*} [Fintype i] [Fintype j]
    {n : ℕ} (A : Matrix i j 𝕜) (hn : n ≤ A.rank) :
    ∃ r : Fin n → i, LinearIndependent 𝕜 (fun k => A.row (r k)) := by
  classical
  obtain ⟨t, r, hinj, hspan, hind⟩ := exists_linearIndependent' 𝕜 A.row
  let : Finite t := Finite.of_injective r hinj
  let : Fintype t := Fintype.ofFinite t
  have ht : Fintype.card t = A.rank := by
    rw [A.rank_eq_finrank_span_row, ← hspan, finrank_span_eq_card hind]
  let e : t ≃ Fin A.rank := Fintype.equivFinOfCardEq ht
  let emb : Fin n ↪ t := (Fin.castLEEmb hn).trans e.symm.toEmbedding
  exact ⟨r ∘ emb, hind.comp emb emb.injective⟩

private theorem exists_minor_det_ne_zero {i j : Type*} [Fintype i] [Fintype j]
    {n : ℕ} (A : Matrix i j 𝕜) (hn : n ≤ A.rank) :
    ∃ (r : Fin n → i) (c : Fin n → j), Matrix.det (A.submatrix r c) ≠ 0 := by
  classical
  obtain ⟨c, hc⟩ := exists_independent_rows Aᵀ (by simpa using hn)
  let B := A.submatrix id c
  have hB : n ≤ B.rank := by
    have hc' : LinearIndependent 𝕜 Bᵀ.row := by
      change LinearIndependent 𝕜 (fun k => fun i => A i (c k)) at hc ⊢
      exact hc
    simpa using hc'.rank_matrix.ge
  obtain ⟨r, hr⟩ := exists_independent_rows B hB
  let M := A.submatrix r c
  have hm : LinearIndependent 𝕜 Mᵀ.col := by
    change LinearIndependent 𝕜 (fun k : Fin n => fun j : Fin n => A (r k) (c j)) at hr ⊢
    exact hr
  have linInj : Function.Injective (Matrix.toLin' Mᵀ) := Matrix.mulVec_injective_iff.mpr hm
  have ndet : Mᵀ.det ≠ 0 := by
    rw [← LinearMap.det_toLin', ne_eq, LinearMap.det_eq_zero_iff_ker_ne_bot, not_ne_iff]
    exact LinearMap.ker_eq_bot.mpr linInj
  exact ⟨r, c, by simpa using ndet⟩

theorem rank_le_iff_all_minors_eq_zero {i j : Type*} [Fintype i] [Fintype j]
    (A : Matrix i j 𝕜) (n : ℕ) : A.rank ≤ n ↔
      ∀ (r : Fin (n + 1) → i) (c : Fin (n + 1) → j), (A.submatrix r c).det = 0 := by
  constructor
  · exact fun h r c => det_submatrix_eq_zero_of_rank_lt A (Nat.lt_succ_of_le h) r c
  · intro h
    by_contra hn
    obtain ⟨r, c, hne⟩ := exists_minor_det_ne_zero A (by omega : n + 1 ≤ A.rank)
    exact hne (h r c)

noncomputable def horizontalEquation {n : ℕ} (r : Fin n → u) (c : Fin n → Fin 2 × v) :
    MvPolynomial (Coordinate u v) 𝕜 :=
  Matrix.det (Matrix.of (fun i j => MvPolynomial.X (c j |>.1, r i, c j |>.2)) :
    Matrix (Fin n) (Fin n) (MvPolynomial (Coordinate u v) 𝕜))

noncomputable def verticalEquation {n : ℕ} (r : Fin n → Fin 2 × u) (c : Fin n → v) :
    MvPolynomial (Coordinate u v) 𝕜 :=
  Matrix.det (Matrix.of (fun i j => MvPolynomial.X (r i |>.1, r i |>.2, c j)) :
    Matrix (Fin n) (Fin n) (MvPolynomial (Coordinate u v) 𝕜))

omit [Fintype u] [Fintype v] in
theorem eval_horizontalEquation {n : ℕ} (r : Fin n → u) (c : Fin n → Fin 2 × v)
    (P : Pencil u v 𝕜) : MvPolynomial.eval (coordinates P) (horizontalEquation r c) =
      Matrix.det ((horizontal P).submatrix r c) := by
  unfold horizontalEquation
  rw [RingHom.map_det]
  congr 1
  ext i j
  simp [coordinates, horizontal, Matrix.submatrix]

omit [Fintype u] [Fintype v] in
theorem eval_verticalEquation {n : ℕ} (r : Fin n → Fin 2 × u) (c : Fin n → v)
    (P : Pencil u v 𝕜) : MvPolynomial.eval (coordinates P) (verticalEquation r c) =
      Matrix.det ((vertical P).submatrix r c) := by
  unfold verticalEquation
  rw [RingHom.map_det]
  congr 1
  ext i j
  simp [coordinates, vertical, Matrix.submatrix]

omit [Fintype u] in
/-- Each actual triangle-network closure point satisfies every horizontal flattening minor. -/
theorem horizontal_flattening_equations {a b : ℕ} {P : Pencil u v 𝕜} (hP : P ∈ network a b)
    (r : Fin (a * b + 1) → u) (c : Fin (a * b + 1) → Fin 2 × v) :
    Matrix.det ((horizontal P).submatrix r c) = 0 := by
  rw [← eval_horizontalEquation]
  apply hP (horizontalEquation r c)
  rintro Q ⟨L, R, K, rfl⟩
  rw [eval_horizontalEquation]
  exact det_submatrix_eq_zero_of_rank_lt _ (Nat.lt_succ_of_le (horizontal_contract_rank_le L R K)) _ _

omit [Fintype u] in
/-- Each actual triangle-network closure point satisfies every vertical flattening minor. -/
theorem vertical_flattening_equations {a b : ℕ} {P : Pencil u v 𝕜} (hP : P ∈ network a b)
    (r : Fin (a * b + 1) → Fin 2 × u) (c : Fin (a * b + 1) → v) :
    Matrix.det ((vertical P).submatrix r c) = 0 := by
  rw [← eval_verticalEquation]
  apply hP (verticalEquation r c)
  rintro Q ⟨L, R, K, rfl⟩
  rw [eval_verticalEquation]
  exact det_submatrix_eq_zero_of_rank_lt _ (Nat.lt_succ_of_le (vertical_contract_rank_le L R K)) _ _

/-- The two flattening rank bounds for the Zariski closure of all exact contractions. -/
theorem flattening_ranks {a b : ℕ} {P : Pencil u v 𝕜} (hP : P ∈ network a b) :
    (horizontal P).rank ≤ a * b ∧ (vertical P).rank ≤ a * b := by
  exact ⟨(rank_le_iff_all_minors_eq_zero _ _).mpr (horizontal_flattening_equations hP),
    (rank_le_iff_all_minors_eq_zero _ _).mpr (vertical_flattening_equations hP)⟩

private theorem exists_range_projection {i j : Type*} [Fintype i] [Fintype j]
    (A : Matrix i j 𝕜) {a : ℕ} (ha : A.rank ≤ a) :
    ∃ (L : Matrix i (Fin a) 𝕜) (E : Matrix (Fin a) i 𝕜),
      ∀ w ∈ LinearMap.range A.mulVecLin, (L * E) *ᵥ w = w := by
  classical
  let W := LinearMap.range A.mulVecLin
  have hd : Module.finrank 𝕜 W ≤ Module.finrank 𝕜 (Fin a → 𝕜) := by
    change A.rank ≤ _
    simpa using ha
  obtain ⟨ι, hi⟩ := finrank_le_iff_exists_linearMap.mp hd
  obtain ⟨π, hπ⟩ := ι.exists_leftInverse_of_injective (LinearMap.ker_eq_bot.mpr hi)
  obtain ⟨p, hp⟩ := W.subtype.exists_leftInverse_of_injective W.ker_subtype
  let f := W.subtype.comp π
  let g := ι.comp p
  refine ⟨LinearMap.toMatrix' f, LinearMap.toMatrix' g, ?_⟩
  intro w hw
  let x : W := ⟨w, hw⟩
  have h1 : p w = x := LinearMap.ext_iff.mp hp x
  have h2 : π (ι x) = x := LinearMap.ext_iff.mp hπ x
  rw [← LinearMap.toMatrix'_comp, LinearMap.toMatrix'_mulVec]
  change ((π (ι (p w)) : W) : i → 𝕜) = w
  rw [h1, h2]

private theorem projection_mul_of_cols {i j k : Type*} [Fintype i] [Fintype k]
    (T : Matrix i i 𝕜) (B : Matrix i j 𝕜) (A : Matrix i k 𝕜)
    (hp : ∀ w ∈ LinearMap.range A.mulVecLin, T *ᵥ w = w)
    (hB : ∀ j, B.col j ∈ LinearMap.range A.mulVecLin) : T * B = B := by
  ext i j
  simpa [Matrix.mulVec, Matrix.mul_apply, dotProduct, Matrix.col] using
    congrFun (hp (B.col j) (hB j)) i

private theorem flattening_split_sandwich {a : ℕ} {P : Pencil u v 𝕜}
    (hh : (horizontal P).rank ≤ a) (hv : (vertical P).rank ≤ a) :
    ∃ (L : Matrix u (Fin a) 𝕜) (R : Matrix (Fin a) v 𝕜)
      (E : Matrix (Fin a) u 𝕜) (J : Matrix v (Fin a) 𝕜), ∀ s,
        L * (E * P s * J) * R = P s := by
  classical
  obtain ⟨L, E, hL⟩ := exists_range_projection (horizontal P) hh
  obtain ⟨Rt, Jt, hR⟩ := exists_range_projection (vertical P)ᵀ (by simpa using hv)
  have hl (s : Fin 2) : (L * E) * P s = P s := by
    refine projection_mul_of_cols _ _ (horizontal P) hL (fun j => ?_)
    rw [Matrix.range_mulVecLin]
    exact Submodule.subset_span ⟨(s, j), rfl⟩
  have hr (s : Fin 2) : P s * (Jtᵀ * Rtᵀ) = P s := by
    have H : (Rt * Jt) * (P s)ᵀ = (P s)ᵀ := by
      refine projection_mul_of_cols _ _ (vertical P)ᵀ hR (fun j => ?_)
      rw [Matrix.range_mulVecLin]
      exact Submodule.subset_span ⟨(s, j), rfl⟩
    simpa only [Matrix.transpose_mul, Matrix.transpose_transpose] using congrArg Matrix.transpose H
  let K : Pencil (Fin a) (Fin a) 𝕜 := fun s => E * P s * Jtᵀ
  have H (s : Fin 2) : L * K s * Rtᵀ = P s := by
    calc
      L * K s * Rtᵀ = ((L * E) * P s) * (Jtᵀ * Rtᵀ) := by simp [K, Matrix.mul_assoc]
      _ = P s := by rw [hl, hr]
  exact ⟨L, Rtᵀ, E, Jtᵀ, H⟩

private theorem middle_one_factors {a : ℕ} {P : Pencil u v 𝕜}
    (hh : (horizontal P).rank ≤ a) (hv : (vertical P).rank ≤ a) :
    ∃ (L : Matrix u (Fin a) 𝕜) (R : Matrix (Fin a) v 𝕜)
      (K : Pencil (Fin a) (Fin a) 𝕜), ∀ s, L * K s * R = P s := by
  obtain ⟨L, R, E, J, h⟩ := flattening_split_sandwich hh hv
  exact ⟨L, R, fun s => E * P s * J, h⟩

/-- At middle bond dimension one, the rank bounds suffice for an exact contraction. -/
theorem exactNetwork_middle_one_of_ranks {a : ℕ} {P : Pencil u v 𝕜}
    (hh : (horizontal P).rank ≤ a) (hv : (vertical P).rank ≤ a) : P ∈ exactNetwork a 1 := by
  classical
  obtain ⟨L, R, K, H⟩ := middle_one_factors hh hv
  let e : (Fin a × Fin 1) ≃ Fin a := Equiv.prodUnique _ _
  refine ⟨L.submatrix id e, R.submatrix e id, K, ?_⟩
  funext s
  change L.submatrix id e * repeatedBlock (K s) * R.submatrix e id = P s
  have hK : repeatedBlock (b := 1) (K s) = (K s).submatrix e e := by
    ext i j
    simp [repeatedBlock, Matrix.submatrix, e, Subsingleton.elim i.2 j.2]
  rw [hK, Matrix.submatrix_mul_equiv L (K s) id e e,
    Matrix.submatrix_mul_equiv (L * K s) R id e id]
  simpa using H s

/-- Complete membership characterization for the middle-bond-one subfamily. -/
theorem network_middle_one_iff_flattening_ranks {a : ℕ} {P : Pencil u v 𝕜} :
    P ∈ network a 1 ↔ (horizontal P).rank ≤ a ∧ (vertical P).rank ≤ a := by
  constructor
  · intro h
    simpa using flattening_ranks h
  · rintro ⟨h1, h2⟩
    exact exactNetwork_subset_network a 1 (exactNetwork_middle_one_of_ranks h1 h2)

omit [Fintype u] [Fintype v] in
private theorem at_least_s_per_block {a b s : ℕ}
    (r : Fin (a * b - b + s) → Fin a × Fin b) (hr : Function.Injective r) (i : Fin a) :
    s ≤ (Finset.univ.filter (fun j => (r j).1 = i)).card := by
  classical
  have hsub : (Finset.univ.filter (fun j => (r j).1 ≠ i)).image r ⊆
      (Finset.univ.erase i).product (Finset.univ : Finset (Fin b)) := by
    intro w hw
    rcases Finset.mem_image.mp hw with ⟨j, hj, rfl⟩
    have hj' := (Finset.mem_filter.mp hj).2
    simp [hj']
  have hbound := Finset.card_le_card hsub
  have hcard : ((Finset.univ.erase i).product (Finset.univ : Finset (Fin b))).card =
      (Finset.univ.erase i).card * (Finset.univ : Finset (Fin b)).card :=
    Finset.card_product _ _
  rw [Finset.card_image_of_injective _ hr, hcard,
    Finset.card_erase_of_mem (Finset.mem_univ _)] at hbound
  simp only [Finset.card_univ, Fintype.card_fin] at hbound
  have hm : (a - 1) * b = a * b - b := by rw [Nat.sub_mul, Nat.one_mul]
  rw [hm] at hbound
  have hsum := Finset.card_filter_add_card_filter_not
    (s := (Finset.univ : Finset (Fin (a * b - b + s)))) (fun j => (r j).1 = i)
  simp only [Finset.card_univ, Fintype.card_fin] at hsum
  have hsum' : (Finset.univ.filter (fun j => (r j).1 = i)).card +
      (Finset.univ.filter (fun j => (r j).1 ≠ i)).card = a * b - b + s := by
    simpa only [ne_eq] using hsum
  exact (Nat.le_of_add_le_add_right (by omega :
    s + (a * b - b) ≤ (Finset.univ.filter (fun j => (r j).1 = i)).card + (a * b - b)))

private theorem power_prod_dvd_selected {A : Type*} [CommMonoid A] {a b s : ℕ}
    (ℓ : Fin a → A) (r : Fin (a * b - b + s) → Fin a × Fin b)
    (hr : Function.Injective r) : (∏ i, ℓ i) ^ s ∣ ∏ j, ℓ (r j).1 := by
  classical
  rw [← Finset.prod_pow, ← Finset.prod_fiberwise' Finset.univ (fun j => (r j).1) ℓ]
  simp only [Finset.prod_const]
  exact Finset.prod_dvd_prod_of_dvd _ _ (fun i _ => pow_dvd_pow _ (at_least_s_per_block r hr i))

/-- Divisibility for arbitrary local transforms of a pencil whose critical form has
`a` diagonal blocks of size `b`. The scalar ring may be the binary polynomial ring. -/
theorem repeated_diagonal_det_dvd {A : Type*} [CommRing A] {a b s : ℕ}
    (ℓ : Fin a → A)
    (L : Matrix (Fin (a * b - b + s)) (Fin a × Fin b) A)
    (R : Matrix (Fin a × Fin b) (Fin (a * b - b + s)) A) :
    (∏ i, ℓ i) ^ s ∣ (L * Matrix.diagonal (fun i : Fin a × Fin b => ℓ i.1) * R).det := by
  classical
  let f : (Fin (a * b - b + s) → A) [⋀^Fin (a * b - b + s)]→ₗ[A] A :=
    Matrix.detRowAlternating
  let g : Fin (a * b - b + s) → (Fin a × Fin b) → (Fin (a * b - b + s) → A) :=
    fun i k => ((L i k) * ℓ k.1) • R k
  have hexpand : f (fun i => ∑ k, g i k) = ∑ r : Fin (a * b - b + s) → Fin a × Fin b,
      f (fun i => g i (r i)) := f.toMultilinearMap.map_sum g
  have hm : L * Matrix.diagonal (fun i : Fin a × Fin b => ℓ i.1) * R =
      Matrix.of (fun i => ∑ k, g i k) := by
    ext i j
    rw [Matrix.mul_apply]
    simp [g, Pi.smul_apply, smul_eq_mul]
  rw [hm]
  change _ ∣ f (fun i => ∑ k, g i k)
  rw [hexpand]
  apply Finset.dvd_sum
  intro r _
  simp only [g, f.map_smul_univ, smul_eq_mul, Finset.prod_mul_distrib]
  by_cases hi : Function.Injective r
  · exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_right (power_prod_dvd_selected ℓ r hi) _) _
  · obtain ⟨i, j, hrij, hij⟩ : ∃ i j, r i = r j ∧ i ≠ j := by
      simpa [Function.Injective] using hi
    have hz : f (fun i => R (r i)) = 0 := by
      exact f.map_eq_zero_of_eq _ (congrArg R hrij) hij
    rw [hz, mul_zero]
    exact dvd_zero _

omit [Fintype u] [Fintype v] in
/-- The repeated-diagonal divisibility conclusion holds for every selected minor. -/
theorem repeated_diagonal_minor_dvd {A : Type*} [CommRing A] {a b s : ℕ}
    (ℓ : Fin a → A) (L : Matrix u (Fin a × Fin b) A) (R : Matrix (Fin a × Fin b) v A)
    (r : Fin (a * b - b + s) → u) (c : Fin (a * b - b + s) → v) :
    (∏ i, ℓ i) ^ s ∣
      ((L * Matrix.diagonal (fun i : Fin a × Fin b => ℓ i.1) * R).submatrix r c).det := by
  rw [Matrix.submatrix_mul _ R r id c Function.bijective_id,
    Matrix.submatrix_mul L _ r id id Function.bijective_id, Matrix.submatrix_id_id]
  exact repeated_diagonal_det_dvd ℓ _ _

abbrev BinaryPolynomial (𝕜 : Type*) [CommSemiring 𝕜] := MvPolynomial (Fin 2) 𝕜

local notation "binaryC" => (MvPolynomial.C (σ := Fin 2) (R := 𝕜))
local notation "binaryX" => (MvPolynomial.X (σ := Fin 2) (R := 𝕜))

/-- Convert two matrix slices into the corresponding matrix of homogeneous linear forms. -/
noncomputable def binaryPencil {i j : Type*} (P : Pencil i j 𝕜) :
    Matrix i j (BinaryPolynomial 𝕜) :=
  binaryX 0 • (P 0).map binaryC + binaryX 1 • (P 1).map binaryC

omit [Fintype u] [Fintype v] in
private theorem binaryPencil_factors {i j : Type*} [Fintype i] [Fintype j] (P : Pencil u v 𝕜)
    (L : Matrix u i 𝕜) (R : Matrix j v 𝕜)
    (K : Pencil i j 𝕜) (hK : ∀ s, L * K s * R = P s) :
    binaryPencil P = L.map binaryC * binaryPencil K * R.map binaryC := by
  unfold binaryPencil
  simp only [Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul,
    ← Matrix.map_mul, hK]

private theorem homogeneous_binaryPencil_det {a : ℕ}
    (K : Pencil (Fin a) (Fin a) 𝕜) : (binaryPencil K).det.IsHomogeneous a := by
  classical
  have hEntry (i j : Fin a) : ((binaryPencil K) i j).IsHomogeneous 1 := by
    simp only [binaryPencil, Matrix.add_apply, Matrix.smul_apply, Matrix.map_apply, smul_eq_mul]
    rw [mul_comm (binaryX 0), mul_comm (binaryX 1)]
    exact (MvPolynomial.isHomogeneous_C_mul_X _ _).add (MvPolynomial.isHomogeneous_C_mul_X _ _)
  rw [Matrix.det_apply']
  apply MvPolynomial.IsHomogeneous.sum
  intro σ _
  have hp : (∏ i : Fin a, binaryPencil K (σ i) i).IsHomogeneous a := by
    simpa using MvPolynomial.IsHomogeneous.prod Finset.univ
      (fun i => binaryPencil K (σ i) i) (fun _ => 1) (fun i _ => hEntry (σ i) i)
  simpa using hp.C_mul ((Equiv.Perm.sign σ : ℤ) : 𝕜)

/-- The simultaneous divisibility condition from the tensor-network theorem. -/
def HasBinaryDivisor (a b : ℕ) (P : Pencil u v 𝕜) : Prop :=
  ∃ Q : BinaryPolynomial 𝕜, Q ≠ 0 ∧ Q.IsHomogeneous a ∧
    ∀ s : ℕ, 1 ≤ s → s ≤ b →
      ∀ (r : Fin (a * b - b + s) → u) (c : Fin (a * b - b + s) → v),
        Q ^ s ∣ ((binaryPencil P).submatrix r c).det

omit [Fintype u] [Fintype v] in
theorem hasBinaryDivisor_of_repeated_diagonal {a b : ℕ} {P : Pencil u v 𝕜}
    (ℓ : Fin a → BinaryPolynomial 𝕜) (hℓ : ∀ i, ℓ i ≠ 0) (hhom : ∀ i, (ℓ i).IsHomogeneous 1)
    (L : Matrix u (Fin a × Fin b) (BinaryPolynomial 𝕜))
    (R : Matrix (Fin a × Fin b) v (BinaryPolynomial 𝕜))
    (hP : binaryPencil P = L * Matrix.diagonal (fun i : Fin a × Fin b => ℓ i.1) * R) :
    HasBinaryDivisor a b P := by
  classical
  refine ⟨∏ i, ℓ i, Finset.prod_ne_zero_iff.mpr (fun i _ => hℓ i), ?_, ?_⟩
  · simpa using MvPolynomial.IsHomogeneous.prod Finset.univ ℓ (fun _ => 1) (fun i _ => hhom i)
  · intro s _ _ r c
    rw [hP]
    exact repeated_diagonal_minor_dvd ℓ L R r c

private theorem middle_one_has_binary_divisor {a : ℕ} {P : Pencil u v 𝕜} (ha : 0 < a)
    (hh : (horizontal P).rank ≤ a) (hv : (vertical P).rank ≤ a) : HasBinaryDivisor a 1 P := by
  classical
  obtain ⟨L, R, K, hK⟩ := middle_one_factors hh hv
  let T := binaryPencil K
  have hP := binaryPencil_factors P L R K hK
  have hm (r : Fin a → u) (c : Fin a → v) : ((binaryPencil P).submatrix r c).det =
      (((L.map binaryC).submatrix r id).det * T.det) *
        ((R.map binaryC).submatrix id c).det := by
    rw [hP, Matrix.submatrix_mul _ _ r id c Function.bijective_id,
      Matrix.submatrix_mul _ _ r id id Function.bijective_id, Matrix.submatrix_id_id,
      Matrix.det_mul, Matrix.det_mul]
  have ha' : a * 1 - 1 + 1 = a := by omega
  let e : Fin a ≃ Fin (a * 1 - 1 + 1) := finCongr ha'.symm
  have hres (r : Fin (a * 1 - 1 + 1) → u) (c : Fin (a * 1 - 1 + 1) → v) :
      ((binaryPencil P).submatrix r c).det = ((binaryPencil P).submatrix (r ∘ e) (c ∘ e)).det := by
    rw [← Matrix.submatrix_submatrix, Matrix.det_submatrix_equiv_self]
  by_cases hn : T.det = 0
  · refine ⟨binaryX 0 ^ a, pow_ne_zero _ (MvPolynomial.X_ne_zero _),
      MvPolynomial.isHomogeneous_X_pow _ _, ?_⟩
    intro s h₁ h₂
    have hs : s = 1 := by omega
    subst s
    intro r c
    rw [hres, hm, hn, mul_zero, zero_mul]
    exact dvd_zero _
  · refine ⟨T.det, hn, homogeneous_binaryPencil_det K, ?_⟩
    intro s h₁ h₂
    have hs : s = 1 := by omega
    subst s
    intro r c
    rw [pow_one, hres, hm]
    exact ⟨((L.map binaryC).submatrix (r ∘ e) id).det *
        ((R.map binaryC).submatrix id (c ∘ e)).det, by ac_rfl⟩

/-- The full rank-and-binary-divisor statement for middle bond dimension one. -/
theorem network_middle_one_iff {a : ℕ} {P : Pencil u v 𝕜} (ha : 0 < a) : P ∈ network a 1 ↔
    (horizontal P).rank ≤ a ∧ (vertical P).rank ≤ a ∧ HasBinaryDivisor a 1 P := by
  constructor
  · intro h
    obtain ⟨hh, hv⟩ := network_middle_one_iff_flattening_ranks.mp h
    exact ⟨hh, hv, middle_one_has_binary_divisor ha hh hv⟩
  · rintro ⟨hh, hv, _⟩
    exact network_middle_one_iff_flattening_ranks.mpr ⟨hh, hv⟩

/-- The compound-matrix equations cut out the entire middle-bond-one variety. -/
theorem network_middle_one_iff_equations {a : ℕ} {P : Pencil u v 𝕜} : P ∈ network a 1 ↔
    (∀ (r : Fin (a + 1) → u) (c : Fin (a + 1) → Fin 2 × v),
        MvPolynomial.eval (coordinates P) (horizontalEquation r c) = 0) ∧
    (∀ (r : Fin (a + 1) → Fin 2 × u) (c : Fin (a + 1) → v),
        MvPolynomial.eval (coordinates P) (verticalEquation r c) = 0) := by
  simp only [eval_horizontalEquation, eval_verticalEquation, network_middle_one_iff_flattening_ranks,
    rank_le_iff_all_minors_eq_zero]

omit [Fintype u] [Fintype v] in
/-- Qualitative elimination for the homogeneous incidence system. The exponent of
each variable can depend on the system. The effective Macaulay bound is additional. -/
theorem coordinate_powers_iff_no_nonzero_common_zero [IsAlgClosed 𝕜]
    {σ ι : Type*} [Finite σ] (F : ι → MvPolynomial σ 𝕜) :
    (∀ q : σ → 𝕜, (∀ i, MvPolynomial.eval q (F i) = 0) → q = 0) ↔
    ∀ j : σ, ∃ n : ℕ, MvPolynomial.X j ^ n ∈ Ideal.span (Set.range F) := by
  let I := Ideal.span (Set.range F)
  constructor
  · intro h j
    apply Ideal.mem_radical_iff.mp
    change MvPolynomial.X j ∈ I.radical
    rw [← MvPolynomial.vanishingIdeal_zeroLocus_eq_radical (K := 𝕜) I]
    intro q hq
    have hq0 : q = 0 := h q (fun i => hq (F i) (Ideal.subset_span ⟨i, rfl⟩))
    simp [hq0]
  · intro h q hq
    have hsub : I ≤ RingHom.ker (MvPolynomial.eval q) :=
      Ideal.span_le.mpr (by rintro f ⟨i, rfl⟩; exact hq i)
    funext j
    obtain ⟨n, hn⟩ := h j
    have H := hsub hn
    change MvPolynomial.eval q (MvPolynomial.X j ^ n) = 0 at H
    rw [map_pow, MvPolynomial.eval_X] at H
    exact eq_zero_of_pow_eq_zero H


section CriticalReduction

variable {u' v' : Type*} [Fintype u'] [Fintype v']

/-- Independent constant maps on the two matrix coordinates of a pencil. -/
def sandwich (L : Matrix u' u 𝕜) (R : Matrix v v' 𝕜) (P : Pencil u v 𝕜) : Pencil u' v' 𝕜 :=
  fun s => L * P s * R

private noncomputable def sandwichCoordinate (L : Matrix u' u 𝕜) (R : Matrix v v' 𝕜)
    (x : Coordinate u' v') : MvPolynomial (Coordinate u v) 𝕜 :=
  (L.map MvPolynomial.C * Matrix.of (fun (i : u) (j : v) => MvPolynomial.X (x.1, i, j)) *
    R.map MvPolynomial.C : Matrix u' v' (MvPolynomial (Coordinate u v) 𝕜)) x.2.1 x.2.2

omit [Fintype u'] [Fintype v'] in
private theorem eval_sandwichCoordinate (L : Matrix u' u 𝕜) (R : Matrix v v' 𝕜)
    (P : Pencil u v 𝕜) (x : Coordinate u' v') :
    MvPolynomial.eval (coordinates P) (sandwichCoordinate L R x) = coordinates (sandwich L R P) x := by
  classical
  let f := MvPolynomial.eval (coordinates P)
  change ((L.map MvPolynomial.C * Matrix.of (fun (i : u) (j : v) =>
    MvPolynomial.X (x.1, i, j)) * R.map MvPolynomial.C).map f) x.2.1 x.2.2 = _
  rw [Matrix.map_mul, Matrix.map_mul]
  have hL : (L.map MvPolynomial.C).map f = L := by ext i j; simp [f]
  have hR : (R.map MvPolynomial.C).map f = R := by ext i j; simp [f]
  have hP : (Matrix.of (fun (i : u) (j : v) => MvPolynomial.X (x.1, i, j))).map f = P x.1 := by
    ext i j
    simp [f, coordinates]
  rw [hL, hR, hP]
  rfl

omit [Fintype u'] [Fintype v'] in
/-- Matrix sandwiches take network tensors to network tensors, including border points. -/
theorem sandwich_mem_network {a b : ℕ} (L : Matrix u' u 𝕜) (R : Matrix v v' 𝕜)
    {P : Pencil u v 𝕜} (hP : P ∈ network a b) : sandwich L R P ∈ network a b := by
  classical
  intro f hf
  let pullback := MvPolynomial.bind₁ (sandwichCoordinate L R) f
  have heval (Q : Pencil u v 𝕜) :
      MvPolynomial.eval (coordinates Q) pullback = MvPolynomial.eval (coordinates (sandwich L R Q)) f := by
    change MvPolynomial.aeval (coordinates Q) pullback = MvPolynomial.aeval (coordinates (sandwich L R Q)) f
    rw [show pullback = MvPolynomial.bind₁ (sandwichCoordinate L R) f from rfl, MvPolynomial.aeval_bind₁]
    have he : (fun x => MvPolynomial.aeval (coordinates Q) (sandwichCoordinate L R x)) =
        coordinates (sandwich L R Q) := funext (eval_sandwichCoordinate L R Q)
    rw [he]
  refine (heval P).symm.trans (hP pullback fun Q hQ => (heval Q).trans (hf _ ?_))
  obtain ⟨L₀, R₀, K, rfl⟩ := hQ
  refine ⟨L * L₀, R₀ * R, K, ?_⟩
  funext s
  simp [sandwich, contract, Matrix.mul_assoc]

/-- Cauchy–Binet preserves a common divisor of every minor under left multiplication. -/
theorem minor_dvd_mul_left {A : Type*} [CommRing A] {i j k : Type*} [Fintype i] {n : ℕ}
    (d : A) (P : Matrix i j A) (L : Matrix k i A)
    (h : ∀ (r : Fin n → i) (c : Fin n → j), d ∣ (P.submatrix r c).det)
    (r : Fin n → k) (c : Fin n → j) : d ∣ ((L * P).submatrix r c).det := by
  classical
  rw [Matrix.submatrix_mul L P r id c Function.bijective_id, TensorCauchyBinet.det_mul_eq_sum_minors]
  refine Finset.dvd_sum fun s _ => ?_
  apply dvd_mul_of_dvd_right
  let e := TensorCauchyBinet.columnIndexEquiv s
  have he : (P.submatrix id c).submatrix Subtype.val e =
      (P.submatrix (fun q => (e.symm q).val) c).submatrix e e := by
    ext x y
    simp [Matrix.submatrix]
  rw [he, Matrix.det_submatrix_equiv_self]
  exact h _ _

/-- Cauchy–Binet preserves a common divisor of every minor under right multiplication. -/
theorem minor_dvd_mul_right {A : Type*} [CommRing A] {i j k : Type*} [Fintype j] {n : ℕ}
    (d : A) (P : Matrix i j A) (R : Matrix j k A)
    (h : ∀ (r : Fin n → i) (c : Fin n → j), d ∣ (P.submatrix r c).det)
    (r : Fin n → i) (c : Fin n → k) : d ∣ ((P * R).submatrix r c).det := by
  classical
  have ht (r' : Fin n → j) (c' : Fin n → i) : d ∣ (Pᵀ.submatrix r' c').det := by
    rw [show Pᵀ.submatrix r' c' = (P.submatrix c' r')ᵀ from rfl, Matrix.det_transpose]
    exact h c' r'
  have H := minor_dvd_mul_left d Pᵀ Rᵀ ht c r
  rwa [← Matrix.transpose_mul, show (P * R)ᵀ.submatrix c r = ((P * R).submatrix r c)ᵀ from rfl,
    Matrix.det_transpose] at H

/-- The requested family of minor divisibilities for one specified form. -/
abbrev PencilDivisor (a b : ℕ) (Q : BinaryPolynomial 𝕜) (P : Pencil u v 𝕜) :=
  ∀ s : ℕ, 1 ≤ s → s ≤ b →
    ∀ (r : Fin (a * b - b + s) → u) (c : Fin (a * b - b + s) → v),
      Q ^ s ∣ ((binaryPencil P).submatrix r c).det

omit [Fintype u'] [Fintype v'] in
/-- The same form satisfies the divisibilities after any constant rectangular row and column maps. -/
theorem sandwich_pencilDivisor {a b : ℕ} (L : Matrix u' u 𝕜) (R : Matrix v v' 𝕜)
    {P : Pencil u v 𝕜} {Q : BinaryPolynomial 𝕜} (hm : PencilDivisor a b Q P) :
    PencilDivisor a b Q (sandwich L R P) := by
  intro s h₁ h₂ r c
  rw [binaryPencil_factors (sandwich L R P) L R P (fun _ => rfl)]
  exact minor_dvd_mul_right (Q ^ s) (L.map binaryC * binaryPencil P) (R.map binaryC)
    (minor_dvd_mul_left (Q ^ s) (binaryPencil P) (L.map binaryC) (hm s h₁ h₂)) r c

omit [Fintype u'] [Fintype v'] in
theorem sandwich_hasBinaryDivisor {a b : ℕ} (L : Matrix u' u 𝕜) (R : Matrix v v' 𝕜)
    {P : Pencil u v 𝕜} (hP : HasBinaryDivisor a b P) : HasBinaryDivisor a b (sandwich L R P) := by
  obtain ⟨Q, hQ, hh, hm⟩ := hP
  exact ⟨Q, hQ, hh, sandwich_pencilDivisor L R hm⟩

/-- Under the two flattening bounds, the critical compression is split on this pencil. -/
theorem exists_critical_sandwich {a b : ℕ} {P : Pencil u v 𝕜}
    (hh : (horizontal P).rank ≤ a * b) (hv : (vertical P).rank ≤ a * b) :
    ∃ (L : Matrix u (Fin (a * b)) 𝕜) (R : Matrix (Fin (a * b)) v 𝕜)
      (E : Matrix (Fin (a * b)) u 𝕜) (J : Matrix v (Fin (a * b)) 𝕜),
      sandwich L R (sandwich E J P) = P := by
  obtain ⟨L, R, E, J, H⟩ := flattening_split_sandwich hh hv
  exact ⟨L, R, E, J, funext H⟩

/-- Given the critical square characterization, no further geometry is needed in any size. -/
theorem network_iff_of_critical_iff {a b : ℕ}
    (critical : ∀ Q : Pencil (Fin (a * b)) (Fin (a * b)) 𝕜,
      Q ∈ network a b ↔ HasBinaryDivisor a b Q) (P : Pencil u v 𝕜) :
    P ∈ network a b ↔ (horizontal P).rank ≤ a * b ∧ (vertical P).rank ≤ a * b ∧ HasBinaryDivisor a b P := by
  constructor
  · intro h
    obtain ⟨hh, hv⟩ := flattening_ranks h
    obtain ⟨L, R, E, J, he⟩ := exists_critical_sandwich hh hv
    refine ⟨hh, hv, ?_⟩
    rw [← he]
    exact sandwich_hasBinaryDivisor L R ((critical _).mp (sandwich_mem_network E J h))
  · rintro ⟨hh, hv, hd⟩
    obtain ⟨L, R, E, J, he⟩ := exists_critical_sandwich hh hv
    rw [← he]
    exact sandwich_mem_network L R ((critical _).mpr (sandwich_hasBinaryDivisor E J hd))

end CriticalReduction

section OuterBondOne

omit [Fintype u] [Fintype v] in
private theorem pencilEntry_homogeneous (P : Pencil u v 𝕜) (i : u) (j : v) :
    ((binaryPencil P) i j).IsHomogeneous 1 := by
  simp only [binaryPencil, Matrix.add_apply, Matrix.smul_apply, Matrix.map_apply, smul_eq_mul]
  rw [mul_comm (binaryX 0), mul_comm (binaryX 1)]
  exact (MvPolynomial.isHomogeneous_C_mul_X _ _).add (MvPolynomial.isHomogeneous_C_mul_X _ _)

private theorem exists_constant_of_linear_dvd {Q H : BinaryPolynomial 𝕜}
    (hQ : Q ≠ 0) (hQh : Q.IsHomogeneous 1) (hHh : H.IsHomogeneous 1) (h : Q ∣ H) :
    ∃ c : 𝕜, H = Q * binaryC c := by
  by_cases hH : H = 0
  · exact ⟨0, by simp [hH]⟩
  · obtain ⟨V, he⟩ := h
    have hV : V ≠ 0 := fun hz => hH (by simp [he, hz])
    have hd : H.totalDegree = Q.totalDegree + V.totalDegree := by
      rw [he, MvPolynomial.totalDegree_mul_of_isDomain hQ hV]
    have hvdeg : V.totalDegree = 0 := by
      rw [hQh.totalDegree hQ, hHh.totalDegree hH] at hd
      omega
    refine ⟨V.coeff 0, ?_⟩
    exact he.trans (congrArg (fun w => Q * w) (MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp hvdeg))

private def coordinatePoint (s : Fin 2) : Fin 2 → 𝕜 := fun t => if t = s then 1 else 0

omit [Fintype u] [Fintype v] in
private theorem eval_binaryPencil_coordinatePoint (P : Pencil u v 𝕜) (s : Fin 2) (i : u) (j : v) :
    MvPolynomial.eval (coordinatePoint s) (binaryPencil P i j) = P s i j := by
  fin_cases s <;> simp [binaryPencil, coordinatePoint, smul_eq_mul]

omit [Fintype u] [Fintype v] in
/-- At outer bond dimension one, the degree-one divisor forces all entries
of the pencil to share a single pair of coefficients. -/
theorem exists_proportional_slices_of_outer_one {b : ℕ} (hb : 0 < b)
    {P : Pencil u v 𝕜} (hP : HasBinaryDivisor 1 b P) :
    ∃ (coefficient : Fin 2 → 𝕜) (M : Matrix u v 𝕜), ∀ s, P s = coefficient s • M := by
  classical
  obtain ⟨Q, hQ, hQh, hm⟩ := hP
  have he (i : u) (j : v) : ∃ c : 𝕜, binaryPencil P i j = Q * binaryC c := by
    apply exists_constant_of_linear_dvd hQ hQh (pencilEntry_homogeneous P i j)
    have hj : 1 * b - b + 1 = 1 := by simp
    have H := hm 1 le_rfl hb
    rw [hj, pow_one] at H
    have hminor : Q ∣ ((binaryPencil P).submatrix (fun _ : Fin 1 => i) (fun _ : Fin 1 => j)).det := by
      exact H (fun _ => i) (fun _ => j)
    rwa [Matrix.det_fin_one] at hminor
  choose M hM using he
  refine ⟨fun s => MvPolynomial.eval (coordinatePoint s) Q, M, fun s => ?_⟩
  ext i j
  rw [← eval_binaryPencil_coordinatePoint P s i j, hM i j, map_mul, MvPolynomial.eval_C]
  rfl

/-- In critical size, the outer-bond-one divisor test even gives an exact contraction. -/
theorem exact_critical_of_outer_one_divisor {b : ℕ} (hb : 0 < b)
    {P : Pencil (Fin b) (Fin b) 𝕜} (hP : HasBinaryDivisor 1 b P) : P ∈ exactNetwork 1 b := by
  classical
  obtain ⟨c, M, hM⟩ := exists_proportional_slices_of_outer_one hb hP
  let e : (Fin 1 × Fin b) ≃ Fin b := Equiv.uniqueProd _ _
  let K : Pencil (Fin 1) (Fin 1) 𝕜 := fun s _ _ => c s
  refine ⟨M.submatrix id e, (1 : Matrix (Fin b) (Fin b) 𝕜).submatrix e id, K, ?_⟩
  funext s
  have hK : repeatedBlock (b := b) (K s) = (c s • (1 : Matrix (Fin b) (Fin b) 𝕜)).submatrix e e := by
    ext i j
    change (if i.2 = j.2 then c s else 0) = c s * (1 : Matrix (Fin b) (Fin b) 𝕜) i.2 j.2
    by_cases h : i.2 = j.2 <;> simp [Matrix.one_apply, h]
  unfold contract
  rw [hK, Matrix.submatrix_mul_equiv, Matrix.submatrix_mul_equiv, Matrix.mul_one, Matrix.mul_smul, Matrix.mul_one]
  simpa using (hM s).symm

/-- The outer-bond-one divisor and flattening conditions suffice in all local dimensions. -/
theorem network_of_outer_one_divisor_and_ranks {b : ℕ} (hb : 0 < b) {P : Pencil u v 𝕜}
    (hH : (horizontal P).rank ≤ b) (hV : (vertical P).rank ≤ b)
    (hP : HasBinaryDivisor 1 b P) : P ∈ network 1 b := by
  obtain ⟨L, R, E, J, H⟩ := flattening_split_sandwich hH hV
  have h : sandwich L R (sandwich E J P) = P := funext H
  rw [← h]
  apply sandwich_mem_network
  exact exactNetwork_subset_network 1 b (exact_critical_of_outer_one_divisor hb
    (sandwich_hasBinaryDivisor E J hP))

end OuterBondOne


private theorem binaryPencil_repeatedBlock {a b : ℕ} (K : Pencil (Fin a) (Fin a) 𝕜) :
    binaryPencil (fun s => (repeatedBlock (b := b) (K s))) =
      Matrix.blockDiagonal (fun _ : Fin b => binaryPencil K) := by
  ext i j
  by_cases h : i.2 = j.2 <;>
    simp [binaryPencil, repeatedBlock, Matrix.blockDiagonal_apply, h]

omit [Fintype u] [Fintype v] in
/-- An exact contraction satisfies the simultaneous binary divisibility condition.
The determinant of the unrepeated pencil is a witness when it is nonzero. -/
theorem exactNetwork_hasBinaryDivisor {a b : ℕ} {P : Pencil u v 𝕜} (ha : 0 < a)
    (hP : P ∈ exactNetwork a b) : HasBinaryDivisor a b P := by
  classical
  obtain ⟨L, R, K, rfl⟩ := hP
  let T := binaryPencil K
  let B := Matrix.blockDiagonal (fun _ : Fin b => T)
  have hfactor : binaryPencil (contract L R K) = (L.map binaryC) * B * (R.map binaryC) := by
    change binaryPencil (contract L R K) = (L.map binaryC) *
      Matrix.blockDiagonal (fun _ : Fin b => binaryPencil K) * (R.map binaryC)
    rw [← binaryPencil_repeatedBlock K]
    exact binaryPencil_factors _ L R (fun s => repeatedBlock (K s)) (fun _ => rfl)
  have hdiv (s : ℕ) (hs : s ≤ b) (r : Fin (a * b - b + s) → u) (c : Fin (a * b - b + s) → v) :
      T.det ^ s ∣ ((binaryPencil (contract L R K)).submatrix r c).det := by
    rw [hfactor]
    exact minor_dvd_mul_right _ _ (R.map binaryC)
      (minor_dvd_mul_left _ B (L.map binaryC) (repeated_block_minor_dvd ha hs T)) r c
  by_cases hdet : T.det = 0
  · refine ⟨binaryX 0 ^ a, pow_ne_zero _ (MvPolynomial.X_ne_zero _),
      MvPolynomial.isHomogeneous_X_pow _ _, ?_⟩
    intro s hs₁ hs₂ r c
    have H := hdiv s hs₂ r c
    rw [hdet, zero_pow (by omega : s ≠ 0), zero_dvd_iff] at H
    rw [H]
    exact dvd_zero _
  · exact ⟨T.det, hdet, homogeneous_binaryPencil_det K, fun s _ hs r c => hdiv s hs r c⟩

end TriangleTensorNetwork

namespace TriangleTensorNetwork

section MacaulayElimination

open MvPolynomial
open scoped BigOperators

variable {𝕜 σ ι : Type*} [Field 𝕜] [Fintype σ] [Fintype ι]

/-- A column is a monomial multiple of a homogeneous equation with total degree `D`. -/
abbrev MacaulayColumn (d : ι → ℕ) (D : ℕ) :=
  {c : ι × (σ →₀ ℕ) // c.2.degree + d c.1 = D}

/-- The column in the homogeneous polynomial space, before taking its coefficients. -/
noncomputable def macaulayColumnPolynomial (d : ι → ℕ) (D : ℕ)
    (F : ι → MvPolynomial σ 𝕜) (c : MacaulayColumn (σ := σ) d D) : MvPolynomial σ 𝕜 :=
  monomial c.1.2 1 * F c.1.1

/-- The span of the columns of the degree-`D` Macaulay map. -/
noncomputable def macaulaySpan (d : ι → ℕ) (D : ℕ) (F : ι → MvPolynomial σ 𝕜) :
    Submodule 𝕜 (MvPolynomial σ 𝕜) :=
  Submodule.span 𝕜 (Set.range (macaulayColumnPolynomial d D F))

omit [Fintype σ] in
theorem mem_macaulaySpan_iff_mem_ideal {d : ι → ℕ} {D : ℕ}
    (F : ι → MvPolynomial σ 𝕜) (hF : ∀ i, (F i).IsHomogeneous (d i))
    {p : MvPolynomial σ 𝕜} (hp : p.IsHomogeneous D) :
    p ∈ macaulaySpan d D F ↔ p ∈ Ideal.span (Set.range F) := by
  classical
  constructor
  · apply (Submodule.span_le.mpr ?_ : macaulaySpan d D F ≤
      (Ideal.span (Set.range F)).restrictScalars 𝕜)
    rintro _ ⟨⟨⟨i, m⟩, hm⟩, rfl⟩
    change monomial m 1 * F i ∈ Ideal.span (Set.range F)
    exact Ideal.mul_mem_left _ _ (Ideal.mem_span_range_self (f := F))
  · intro h
    obtain ⟨g, hg⟩ := Ideal.mem_span_range_iff_exists_fun.mp h
    have heq : homogeneousComponent D (∑ i, g i * F i) = p := by
      rw [hg, homogeneousComponent_eq_self hp]
    rw [← heq, map_sum]
    apply Submodule.sum_mem
    intro i _
    have hg' : g i * F i = ∑ m ∈ (g i).support, monomial m (coeff m (g i)) * F i := by
      rw [← Finset.sum_mul, ← (g i).as_sum]
    rw [hg', map_sum]
    apply Submodule.sum_mem
    intro m hm
    rw [homogeneousComponent_of_mem ((isHomogeneous_monomial (coeff m (g i)) rfl).mul (hF i))]
    split_ifs with hdeg
    · have hc : macaulayColumnPolynomial d D F ⟨(i, m), hdeg.symm⟩ ∈ macaulaySpan d D F :=
        Submodule.subset_span (Set.mem_range_self _)
      have hsmul := Submodule.smul_mem (macaulaySpan d D F) (coeff m (g i)) hc
      simpa [macaulayColumnPolynomial, smul_eq_C_mul, ← mul_assoc, C_mul_monomial] using hsmul
    · exact Submodule.zero_mem _

/-- Qualitative homogeneous Macaulay elimination. The degree of this certificate may
depend on the system. Every certificate consists of the actual monomial columns. -/
theorem no_nonzero_common_zero_iff_macaulaySpan [IsAlgClosed 𝕜] {d : ι → ℕ}
    (F : ι → MvPolynomial σ 𝕜) (hF : ∀ i, (F i).IsHomogeneous (d i)) :
    (∀ q : σ → 𝕜, (∀ i, eval q (F i) = 0) → q = 0) ↔
    ∃ D, ∀ m : σ →₀ ℕ, m.degree = D → monomial m 1 ∈ macaulaySpan d D F := by
  classical
  let I := Ideal.span (Set.range F)
  constructor
  · intro h
    have powers (j : σ) : ∃ n : ℕ, X j ^ n ∈ I := by
      apply Ideal.mem_radical_iff.mp
      change X j ∈ I.radical
      rw [← MvPolynomial.vanishingIdeal_zeroLocus_eq_radical (K := 𝕜) I]
      intro q hq
      have hq0 : q = 0 := h q (fun i => hq (F i) (Ideal.subset_span ⟨i, rfl⟩))
      simp [hq0]
    choose n hn using powers
    refine ⟨(∑ j, n j) + 1, ?_⟩
    intro m hm
    apply (mem_macaulaySpan_iff_mem_ideal F hF (isHomogeneous_monomial 1 hm)).mpr
    have j_exists : ∃ j : σ, n j ≤ m j := by
      by_contra! hlt
      have hsum : ∑ j, m j ≤ ∑ j, n j := Finset.sum_le_sum (fun j _ => (hlt j).le)
      rw [← Finsupp.degree_eq_sum, hm] at hsum
      omega
    obtain ⟨j, hj⟩ := j_exists
    have hle : Finsupp.single j (n j) ≤ m := by
      intro k
      by_cases hkj : k = j
      · subst k; simpa using hj
      · simp [Finsupp.single_eq_of_ne hkj]
    have hsum : (m - Finsupp.single j (n j)) + Finsupp.single j (n j) = m :=
      tsub_add_cancel_of_le hle
    have H := Ideal.mul_mem_left I (monomial (m - Finsupp.single j (n j)) 1) (hn j)
    rwa [X_pow_eq_monomial, monomial_mul, one_mul, hsum] at H
  · rintro ⟨D, hD⟩ q hq
    have hsub : I ≤ RingHom.ker (eval q) :=
      Ideal.span_le.mpr (by rintro f ⟨i, rfl⟩; exact hq i)
    funext j
    have hm : (Finsupp.single j D).degree = D := Finsupp.degree_single j D
    have hj := (mem_macaulaySpan_iff_mem_ideal F hF (isHomogeneous_monomial 1 hm)).mp
      (hD _ hm)
    rw [← X_pow_eq_monomial] at hj
    have H := hsub hj
    change eval q (X j ^ D) = 0 at H
    rw [map_pow, eval_X] at H
    exact eq_zero_of_pow_eq_zero H

/-- Degree-`D` monomials index the rows of the Macaulay matrix. -/
abbrev MacaulayRow (σ : Type*) (D : ℕ) := {m : σ →₀ ℕ // m.degree = D}

noncomputable instance macaulayRowFintype (D : ℕ) : Fintype (MacaulayRow σ D) :=
  (Finsupp.finite_of_degree_eq (σ := σ) D).fintype

noncomputable instance macaulayColumnFintype (d : ι → ℕ) (D : ℕ) :
    Fintype (MacaulayColumn (σ := σ) d D) := by
  classical
  letI : Fintype {m : σ →₀ ℕ // m.degree ≤ D} := (Finsupp.finite_of_degree_le (σ := σ) D).fintype
  apply Fintype.ofInjective (fun c : MacaulayColumn (σ := σ) d D =>
    (c.1.1, (⟨c.1.2, by have h := c.2; omega⟩ : {m : σ →₀ ℕ // m.degree ≤ D})))
  intro c c' h
  apply Subtype.ext
  exact Prod.ext (congrArg (fun p : ι × {m : σ →₀ ℕ // m.degree ≤ D} => p.1) h)
    (congrArg (fun p : ι × {m : σ →₀ ℕ // m.degree ≤ D} => p.2.1) h)

/-- The monomial-coefficient matrix of the homogeneous multiplication map. This definition
also works with polynomial coefficients, so it can be specialized at a parameter point. -/
noncomputable def macaulayMatrix {R : Type*} [CommSemiring R]
    (d : ι → ℕ) (D : ℕ) (F : ι → MvPolynomial σ R) :
    Matrix (MacaulayRow σ D) (MacaulayColumn (σ := σ) d D) R :=
  fun r c => coeff r.1 (monomial c.1.2 1 * F c.1.1)

omit [Fintype σ] [Fintype ι] in
theorem map_macaulayMatrix {R S : Type*} [CommSemiring R] [CommSemiring S]
    (g : R →+* S) (d : ι → ℕ) (D : ℕ) (F : ι → MvPolynomial σ R) :
    (macaulayMatrix d D F).map g = macaulayMatrix d D (fun i => MvPolynomial.map g (F i)) := by
  ext r c
  simp only [Matrix.map_apply, macaulayMatrix]
  rw [← coeff_map, map_mul, map_monomial, map_one]

private noncomputable def macaulayCoordinates (D : ℕ) :
    MvPolynomial σ 𝕜 →ₗ[𝕜] (MacaulayRow σ D → 𝕜) :=
  LinearMap.pi fun r => lcoeff 𝕜 r.1

private theorem macaulayCoordinates_monomial {D : ℕ} (r : MacaulayRow σ D) :
    macaulayCoordinates D (monomial r.1 1 : MvPolynomial σ 𝕜) =
      Pi.basisFun 𝕜 (MacaulayRow σ D) r := by
  classical
  funext s
  change coeff s.1 (monomial r.1 (1 : 𝕜)) = _
  by_cases h : r = s
  · subst s
    simp
  · have h' : r.1 ≠ s.1 := fun e => h (Subtype.ext e)
    simp [coeff_monomial, Ne.symm h, h']

/-- Full row rank is exactly the condition that the Macaulay columns span every
monomial of the target degree. -/
theorem macaulay_rank_eq_card_iff {d : ι → ℕ} {D : ℕ} (F : ι → MvPolynomial σ 𝕜)
    (hF : ∀ i, (F i).IsHomogeneous (d i)) :
    (macaulayMatrix d D F).rank = Fintype.card (MacaulayRow σ D) ↔
      ∀ m : σ →₀ ℕ, m.degree = D → monomial m 1 ∈ macaulaySpan d D F := by
  classical
  let g : MvPolynomial σ 𝕜 →ₗ[𝕜] (MacaulayRow σ D → 𝕜) := macaulayCoordinates D
  let N := macaulaySpan d D F
  have hhom : N ≤ homogeneousSubmodule σ 𝕜 D := by
    apply Submodule.span_le.mpr
    rintro _ ⟨c, rfl⟩
    change (macaulayColumnPolynomial d D F c).IsHomogeneous D
    have h := (isHomogeneous_monomial (R := 𝕜) (d := c.1.2) 1 rfl).mul (hF c.1.1)
    simpa only [macaulayColumnPolynomial, c.2] using h
  have hmap : N.map g = Submodule.span 𝕜 (Set.range (macaulayMatrix d D F).col) := by
    dsimp only [N]
    rw [macaulaySpan, Submodule.map_span]
    congr 1
    ext z
    constructor
    · rintro ⟨_, ⟨c, rfl⟩, rfl⟩
      exact ⟨c, rfl⟩
    · rintro ⟨c, rfl⟩
      exact ⟨_, ⟨c, rfl⟩, rfl⟩
  have hdim : Module.finrank 𝕜 (MacaulayRow σ D → 𝕜) =
      Fintype.card (MacaulayRow σ D) := by simp
  rw [Matrix.rank_eq_finrank_span_cols, ← hmap, ← hdim]
  constructor
  · intro h m hm
    have htop := Submodule.eq_top_of_finrank_eq h
    have hb : g (monomial m 1) ∈ N.map g := by rw [htop]; exact Submodule.mem_top
    obtain ⟨p, hp, heq⟩ := Submodule.mem_map.mp hb
    have hh : p.IsHomogeneous D := hhom hp
    have hm' := isHomogeneous_monomial (R := 𝕜) 1 hm
    have H : p = monomial m 1 := by
      ext t
      by_cases ht : t.degree = D
      · exact congrFun heq ⟨t, ht⟩
      · rw [hh.coeff_eq_zero ht, hm'.coeff_eq_zero ht]
    rwa [H] at hp
  · intro h
    have htop : N.map g = ⊤ := by
      apply top_unique
      rw [← (Pi.basisFun 𝕜 (MacaulayRow σ D)).span_eq]
      apply Submodule.span_le.mpr
      rintro _ ⟨r, rfl⟩
      rw [← macaulayCoordinates_monomial]
      exact Submodule.mem_map_of_mem (h r.1 r.2)
    rw [htop, finrank_top]

/-- Existence of a projective common zero is equivalent to failure of full row rank
at every homogeneous Macaulay degree. -/
theorem exists_nonzero_common_zero_iff_all_macaulayRanks_lt [IsAlgClosed 𝕜]
    {d : ι → ℕ} (F : ι → MvPolynomial σ 𝕜) (hF : ∀ i, (F i).IsHomogeneous (d i)) :
    (∃ q : σ → 𝕜, q ≠ 0 ∧ ∀ i, eval q (F i) = 0) ↔
      ∀ D, (macaulayMatrix d D F).rank < Fintype.card (MacaulayRow σ D) := by
  classical
  have h : (∀ q : σ → 𝕜, (∀ i, eval q (F i) = 0) → q = 0) ↔
      ∃ D, (macaulayMatrix d D F).rank = Fintype.card (MacaulayRow σ D) :=
    (no_nonzero_common_zero_iff_macaulaySpan F hF).trans
      (exists_congr fun _ => (macaulay_rank_eq_card_iff F hF).symm)
  have hneg : (∃ q : σ → 𝕜, q ≠ 0 ∧ ∀ i, eval q (F i) = 0) ↔
      ¬ (∀ q : σ → 𝕜, (∀ i, eval q (F i) = 0) → q = 0) := by
    push Not
    tauto
  rw [hneg, h, not_exists]
  exact forall_congr' fun D =>
    ⟨fun hn => lt_of_le_of_ne (Matrix.rank_le_card_height _) hn, ne_of_lt⟩

end MacaulayElimination

end TriangleTensorNetwork

namespace TriangleTensorNetwork

section MacaulayParameterElimination

open MvPolynomial

variable {𝕜 σ ι τ : Type*} [Field 𝕜] [Fintype σ] [Fintype ι]

/-- The symbolic maximal minors at degree `D`. These have coefficients in the
base ring and can in particular be polynomials in additional parameters. -/
noncomputable def macaulayEquation {R : Type*} [CommRing R]
    (d : ι → ℕ) (D : ℕ) (F : ι → MvPolynomial σ R)
    (r : Fin (Fintype.card (MacaulayRow σ D)) → MacaulayRow σ D)
    (c : Fin (Fintype.card (MacaulayRow σ D)) → MacaulayColumn (σ := σ) d D) : R :=
  ((macaulayMatrix d D F).submatrix r c).det

omit [Fintype ι] in
/-- Specialization of one maximal minor is the same as the maximal minor
of the specialized matrix. -/
theorem map_macaulayEquation {R S : Type*} [CommRing R] [CommRing S]
    (g : R →+* S) (d : ι → ℕ) (D : ℕ) (F : ι → MvPolynomial σ R)
    (r : Fin (Fintype.card (MacaulayRow σ D)) → MacaulayRow σ D)
    (c : Fin (Fintype.card (MacaulayRow σ D)) → MacaulayColumn (σ := σ) d D) :
    g (macaulayEquation d D F r c) =
      macaulayEquation d D (fun i => MvPolynomial.map g (F i)) r c := by
  unfold macaulayEquation
  rw [g.map_det]
  apply congrArg Matrix.det
  change ((macaulayMatrix d D F).map g).submatrix r c =
    (macaulayMatrix d D (fun i => MvPolynomial.map g (F i))).submatrix r c
  rw [map_macaulayMatrix]

private theorem macaulay_rank_lt_card_iff_equations {d : ι → ℕ} {D : ℕ}
    (F : ι → MvPolynomial σ 𝕜) :
    (macaulayMatrix d D F).rank < Fintype.card (MacaulayRow σ D) ↔
      ∀ r c, macaulayEquation d D F r c = 0 := by
  constructor
  · exact fun h r c => det_submatrix_eq_zero_of_rank_lt _ h r c
  · intro h
    by_contra hn
    obtain ⟨r, c, hn⟩ := exists_minor_det_ne_zero (macaulayMatrix d D F) (Nat.le_of_not_gt hn)
    exact hn (h r c)

/-- Actual polynomial maximal minors, over every Macaulay degree, cut out the
parameter points at which the specialized homogeneous equations have a projective zero. -/
theorem macaulay_projectiveWitness_iff_all_equations [IsAlgClosed 𝕜] {d : ι → ℕ}
    (F : ι → MvPolynomial σ (MvPolynomial τ 𝕜)) (x : τ → 𝕜)
    (hF : ∀ i, (MvPolynomial.map (eval x) (F i)).IsHomogeneous (d i)) :
    (∃ q : σ → 𝕜, q ≠ 0 ∧ ∀ i, eval q (MvPolynomial.map (eval x) (F i)) = 0) ↔
      ∀ (D : ℕ) r c, eval x (macaulayEquation d D F r c) = 0 := by
  rw [exists_nonzero_common_zero_iff_all_macaulayRanks_lt _ hF]
  exact forall_congr' fun D =>
    (macaulay_rank_lt_card_iff_equations _).trans <| by
      simp only [map_macaulayEquation]

/-- Full Macaulay rank persists at every higher degree. -/
theorem macaulay_fullRank_mono {d : ι → ℕ} {D D' : ℕ} (hle : D ≤ D')
    (F : ι → MvPolynomial σ 𝕜) (hF : ∀ i, (F i).IsHomogeneous (d i))
    (hD : (macaulayMatrix d D F).rank = Fintype.card (MacaulayRow σ D)) :
    (macaulayMatrix d D' F).rank = Fintype.card (MacaulayRow σ D') := by
  classical
  apply (macaulay_rank_eq_card_iff F hF).mpr
  intro m hm
  obtain ⟨m₀, hle₀, hdeg₀⟩ := Finsupp.exists_le_degree_eq m D (hm.symm ▸ hle)
  have hmem := (macaulay_rank_eq_card_iff F hF).mp hD m₀ hdeg₀
  have hI := (mem_macaulaySpan_iff_mem_ideal F hF (isHomogeneous_monomial 1 hdeg₀)).mp hmem
  apply (mem_macaulaySpan_iff_mem_ideal F hF (isHomogeneous_monomial 1 hm)).mpr
  have H := (Ideal.span (Set.range F)).mul_mem_left (monomial (m - m₀) 1) hI
  simpa [monomial_mul, tsub_add_cancel_of_le hle₀] using H

/-- The set of symbolic maximal minors used for projective elimination. -/
noncomputable def macaulayEquations {R : Type*} [CommRing R]
    (d : ι → ℕ) (F : ι → MvPolynomial σ R) : Set R :=
  {f | ∃ (D : ℕ) (r : Fin (Fintype.card (MacaulayRow σ D)) → MacaulayRow σ D)
    (c : Fin (Fintype.card (MacaulayRow σ D)) → MacaulayColumn (σ := σ) d D),
      f = macaulayEquation d D F r c}

private theorem exists_finset_generating_ideal_span {R : Type*} [CommRing R]
    [IsNoetherianRing R] (S : Set R) : ∃ T : Finset R, ↑T ⊆ S ∧
      Ideal.span (↑T : Set R) = Ideal.span S := by
  obtain ⟨t, ht⟩ := (Ideal.span S).fg_of_isNoetherianRing
  have hs : (t : Set R) ⊆ Submodule.span R S := by
    rw [← show Submodule.span R (↑t : Set R) = Submodule.span R S from ht]
    exact Submodule.subset_span
  obtain ⟨T, hf, htT⟩ := Submodule.subset_span_finite_of_subset_span hs
  refine ⟨T, hf, le_antisymm (Ideal.span_mono hf) ?_⟩
  change Submodule.span R S ≤ Submodule.span R (↑T : Set R)
  rw [← show Submodule.span R (↑t : Set R) = Submodule.span R S from ht]
  exact Submodule.span_le.mpr htT

/-- A single finite Macaulay degree suffices uniformly for all parameter points of
a finite polynomial family. The theorem gives existence of a degree via Noetherianity. -/
theorem exists_uniform_macaulay_degree [Finite τ] [IsAlgClosed 𝕜] {d : ι → ℕ}
    (F : ι → MvPolynomial σ (MvPolynomial τ 𝕜))
    (hF : ∀ (x : τ → 𝕜) i, (MvPolynomial.map (eval x) (F i)).IsHomogeneous (d i)) :
    ∃ D : ℕ, ∀ x : τ → 𝕜,
      (∃ q : σ → 𝕜, q ≠ 0 ∧ ∀ i, eval q (MvPolynomial.map (eval x) (F i)) = 0) ↔
        ∀ r c, eval x (macaulayEquation d D F r c) = 0 := by
  classical
  obtain ⟨T, hTS, hSpan⟩ := exists_finset_generating_ideal_span (macaulayEquations d F)
  have hD (f : T) : ∃ (D : ℕ)
      (r : Fin (Fintype.card (MacaulayRow σ D)) → MacaulayRow σ D)
      (c : Fin (Fintype.card (MacaulayRow σ D)) → MacaulayColumn (σ := σ) d D),
        f.1 = macaulayEquation d D F r c := hTS f.2
  choose D r c hEq using hD
  let N := Finset.univ.sup D
  refine ⟨N, fun x => ⟨fun h => (macaulay_projectiveWitness_iff_all_equations F x (hF x)).mp h N, ?_⟩⟩
  intro hN
  have hrN : (macaulayMatrix d N (fun i => MvPolynomial.map (eval x) (F i))).rank <
      Fintype.card (MacaulayRow σ N) := by
    apply (macaulay_rank_lt_card_iff_equations _).mpr
    simpa only [map_macaulayEquation] using hN
  have hT : ∀ f ∈ T, eval x f = 0 := by
    intro f hf
    let f' : T := ⟨f, hf⟩
    have hle : D f' ≤ N := Finset.le_sup (Finset.mem_univ f')
    have hrD : (macaulayMatrix d (D f') (fun i => MvPolynomial.map (eval x) (F i))).rank <
        Fintype.card (MacaulayRow σ (D f')) := by
      by_contra! h
      have hfull := le_antisymm (Matrix.rank_le_card_height _) h
      exact (ne_of_lt hrN) (macaulay_fullRank_mono hle _ (hF x) hfull)
    rw [show f = macaulayEquation d (D f') F (r f') (c f') from hEq f', map_macaulayEquation]
    exact (macaulay_rank_lt_card_iff_equations _).mp hrD _ _
  have hS : Ideal.span (macaulayEquations d F) ≤ RingHom.ker (eval x) := by
    rw [← hSpan]
    exact Ideal.span_le.mpr hT
  apply (macaulay_projectiveWitness_iff_all_equations F x (hF x)).mpr
  intro D r c
  exact hS (Ideal.subset_span ⟨D, r, c, rfl⟩)

end MacaulayParameterElimination

end TriangleTensorNetwork



namespace TriangleTensorNetwork

section HomogeneousHilbertRecurrence

open MvPolynomial

variable {𝕜 σ : Type*} [Field 𝕜]
local notation "S" => MvPolynomial σ 𝕜

attribute [local instance] MvPolynomial.gradedAlgebra

private noncomputable def gradeIdealPart (I : Ideal S) (n : ℕ) : Submodule 𝕜 S :=
  homogeneousSubmodule σ 𝕜 n ⊓ I.restrictScalars 𝕜

private instance [Finite σ] (n : ℕ) : FiniteDimensional 𝕜 (homogeneousSubmodule σ 𝕜 n) :=
  Module.Finite.of_fg (homogeneousSubmodule_fg σ 𝕜 n)

private instance [Finite σ] (I : Ideal S) (n : ℕ) : FiniteDimensional 𝕜 (gradeIdealPart I n) := by
  unfold gradeIdealPart
  infer_instance

/-- Dimension of the degree-`n` component of the homogeneous quotient. -/
noncomputable def homogeneousHilbertValue (I : Ideal S) (n : ℕ) : ℕ :=
  Module.finrank 𝕜 (homogeneousSubmodule σ 𝕜 n) - Module.finrank 𝕜 (gradeIdealPart I n)

private theorem homogeneousComponent_mul_right_add {g : S} {e : ℕ}
    (hg : g.IsHomogeneous e) (p : S) (n : ℕ) :
    homogeneousComponent (n + e) (p * g) = homogeneousComponent n p * g := by
  have h := DirectSum.coe_decompose_mul_add_of_right_mem (homogeneousSubmodule σ 𝕜)
    (i := n) (b_mem := hg) (a := p)
  change ((MvPolynomial.decomposition.decompose' (p * g) (n + e) : _) : S) =
    ((MvPolynomial.decomposition.decompose' p n : _) : S) * g at h
  simpa only [MvPolynomial.decomposition.decompose'_apply] using h

private theorem homogeneousComponent_mul_right_lt {g : S} {e n : ℕ}
    (hg : g.IsHomogeneous e) (hlt : n < e) (p : S) :
    homogeneousComponent n (p * g) = 0 := by
  induction p using MvPolynomial.induction_on' with
  | monomial m a =>
    rw [homogeneousComponent_of_mem ((isHomogeneous_monomial a rfl).mul hg)]
    simp only [if_neg (by omega : n ≠ m.degree + e)]
  | add p q hp hq => simp [add_mul, hp, hq]

private theorem gradeIdealPart_sup_of_lt {I : Ideal S}
    (hI : I.IsHomogeneous (homogeneousSubmodule σ 𝕜))
    {g : S} {e n : ℕ} (hg : g.IsHomogeneous e) (hlt : n < e) :
    gradeIdealPart (I ⊔ Ideal.span {g}) n = gradeIdealPart I n := by
  ext p
  change p ∈ homogeneousSubmodule σ 𝕜 n ∧ p ∈ I ⊔ Ideal.span {g} ↔
    p ∈ homogeneousSubmodule σ 𝕜 n ∧ p ∈ I
  constructor
  · rintro ⟨hp, hsup⟩
    obtain ⟨x, hx, y, hy, hxy⟩ := Submodule.mem_sup.mp hsup
    obtain ⟨z, rfl⟩ := Ideal.mem_span_singleton'.mp hy
    have h := congrArg (homogeneousComponent n) hxy
    rw [map_add, homogeneousComponent_eq_self hp, homogeneousComponent_mul_right_lt hg hlt,
      add_zero] at h
    exact ⟨hp, h ▸ homogeneousComponent_mem_of_mem hI hx n⟩
  · exact fun h => ⟨h.1, Ideal.mem_sup_left h.2⟩

private theorem gradeIdealPart_sup_add {I : Ideal S}
    (hI : I.IsHomogeneous (homogeneousSubmodule σ 𝕜))
    {g : S} {e : ℕ} (hg : g.IsHomogeneous e) (n : ℕ) :
    gradeIdealPart (I ⊔ Ideal.span {g}) (n + e) = gradeIdealPart I (n + e) ⊔
      (homogeneousSubmodule σ 𝕜 n).map (LinearMap.mulRight 𝕜 g) := by
  ext p
  change (p ∈ homogeneousSubmodule σ 𝕜 (n + e) ∧ p ∈ I ⊔ Ideal.span {g}) ↔ _
  constructor
  · rintro ⟨hp, hsup⟩
    obtain ⟨x, hx, y, hy, hxy⟩ := Submodule.mem_sup.mp hsup
    obtain ⟨z, rfl⟩ := Ideal.mem_span_singleton'.mp hy
    have h := congrArg (homogeneousComponent (n + e)) hxy
    rw [map_add, homogeneousComponent_eq_self hp, homogeneousComponent_mul_right_add hg] at h
    exact Submodule.mem_sup.mpr
      ⟨_, ⟨homogeneousComponent_mem _ _, homogeneousComponent_mem_of_mem hI hx _⟩, _,
        ⟨_, homogeneousComponent_mem _ _, rfl⟩, h⟩
  · intro h
    obtain ⟨x, hx, y, hy, rfl⟩ := Submodule.mem_sup.mp h
    obtain ⟨z, hz, rfl⟩ := Submodule.mem_map.mp hy
    exact ⟨(homogeneousSubmodule σ 𝕜 (n + e)).add_mem hx.1
      (IsHomogeneous.mul hz hg), Submodule.add_mem _ (Ideal.mem_sup_left hx.2)
        (Ideal.mem_sup_right (Ideal.mem_span_singleton'.mpr ⟨z, rfl⟩))⟩

private theorem gradeIdealPart_inf_mul {I : Ideal S}
    {g : S} {e : ℕ} (hg : g.IsHomogeneous e) (n : ℕ)
    (hreg : ∀ p : S, p * g ∈ I → p ∈ I) :
    gradeIdealPart I (n + e) ⊓ (homogeneousSubmodule σ 𝕜 n).map (LinearMap.mulRight 𝕜 g) =
      (gradeIdealPart I n).map (LinearMap.mulRight 𝕜 g) := by
  ext p
  constructor
  · rintro ⟨hp, hmap⟩
    obtain ⟨z, hz, rfl⟩ := Submodule.mem_map.mp hmap
    exact ⟨z, ⟨hz, hreg z hp.2⟩, rfl⟩
  · intro h
    obtain ⟨z, hz, rfl⟩ := Submodule.mem_map.mp h
    exact ⟨⟨IsHomogeneous.mul hz.1 hg, by simpa [mul_comm] using I.mul_mem_left g hz.2⟩,
      ⟨z, hz.1, rfl⟩⟩

/-- Below the degree of the new homogeneous generator the Hilbert function is unchanged. -/
theorem homogeneousHilbertValue_sup_of_lt {I : Ideal S}
    (hI : I.IsHomogeneous (homogeneousSubmodule σ 𝕜))
    {g : S} {e n : ℕ} (hg : g.IsHomogeneous e) (hlt : n < e) :
    homogeneousHilbertValue (I ⊔ Ideal.span {g}) n = homogeneousHilbertValue I n := by
  unfold homogeneousHilbertValue
  rw [gradeIdealPart_sup_of_lt hI hg hlt]

/-- Hilbert function recurrence for quotienting by a homogeneous nonzero divisor. -/
theorem homogeneousHilbertValue_sup_add [Finite σ] {I : Ideal S}
    (hI : I.IsHomogeneous (homogeneousSubmodule σ 𝕜))
    {g : S} {e : ℕ} (hg : g.IsHomogeneous e) (hg0 : g ≠ 0) (n : ℕ)
    (hreg : ∀ p : S, p * g ∈ I → p ∈ I) :
    homogeneousHilbertValue (I ⊔ Ideal.span {g}) (n + e) + homogeneousHilbertValue I n =
      homogeneousHilbertValue I (n + e) := by
  let f : S →ₗ[𝕜] S := LinearMap.mulRight 𝕜 g
  have hf : Function.Injective f := fun _ _ h => mul_right_cancel₀ hg0 h
  have hdim := Submodule.finrank_sup_add_finrank_inf_eq (gradeIdealPart I (n + e))
    ((homogeneousSubmodule σ 𝕜 n).map f)
  dsimp only [f] at hdim
  rw [← gradeIdealPart_sup_add hI hg n, gradeIdealPart_inf_mul hg n hreg,
    ← (Submodule.equivMapOfInjective f hf (gradeIdealPart I n)).finrank_eq,
    ← (Submodule.equivMapOfInjective f hf (homogeneousSubmodule σ 𝕜 n)).finrank_eq] at hdim
  have hl : Module.finrank 𝕜 (gradeIdealPart I n) ≤
      Module.finrank 𝕜 (homogeneousSubmodule σ 𝕜 n) := Submodule.finrank_mono inf_le_left
  have hr : Module.finrank 𝕜 (gradeIdealPart (I ⊔ Ideal.span {g}) (n + e)) ≤
      Module.finrank 𝕜 (homogeneousSubmodule σ 𝕜 (n + e)) := Submodule.finrank_mono inf_le_left
  unfold homogeneousHilbertValue
  omega

end HomogeneousHilbertRecurrence

end TriangleTensorNetwork


namespace TriangleTensorNetwork

section CoordinatePowers

open MvPolynomial
open scoped BigOperators

variable {σ 𝕜 : Type*} [Field 𝕜]

/-- The ideal generated by common-degree powers of a selected set of coordinates. -/
noncomputable def coordinatePowerIdeal (e : ℕ) (s : Set σ) : Ideal (MvPolynomial σ 𝕜) :=
  Ideal.span ((fun j => X j ^ e) '' s)

theorem mem_coordinatePowerIdeal_iff {e : ℕ} {s : Set σ} {f : MvPolynomial σ 𝕜} :
    f ∈ coordinatePowerIdeal e s ↔ ∀ m ∈ f.support, ∃ j ∈ s, e ≤ m j := by
  classical
  have heq : ((fun m : σ →₀ ℕ => monomial m (1 : 𝕜)) ''
      ((fun j : σ => Finsupp.single j e) '' s)) = (fun j => X j ^ e) '' s := by
    rw [Set.image_image]
    simp [X_pow_eq_monomial]
  rw [coordinatePowerIdeal, ← heq, mem_ideal_span_monomial_image]
  simp only [Set.mem_image]
  constructor
  · intro h m hm
    obtain ⟨_, ⟨j, hj, rfl⟩, hle⟩ := h m hm
    exact ⟨j, hj, Finsupp.single_le_iff.mp hle⟩
  · intro h m hm
    obtain ⟨j, hj, hle⟩ := h m hm
    exact ⟨Finsupp.single j e, ⟨j, hj, rfl⟩, Finsupp.single_le_iff.mpr hle⟩

/-- Multiplication by a power of a fresh coordinate is injective modulo the 
previous coordinate power ideal, expressed by the corresponding colon identity. -/
theorem mem_coordinatePowerIdeal_of_mul_fresh {e : ℕ} {s : Set σ} {j : σ}
    (hj : j ∉ s) {f : MvPolynomial σ 𝕜} (hf : f * X j ^ e ∈ coordinatePowerIdeal e s) :
    f ∈ coordinatePowerIdeal e s := by
  classical
  apply mem_coordinatePowerIdeal_iff.mpr
  intro m hm
  have hsupp : m + Finsupp.single j e ∈ (f * X j ^ e).support := by
    rw [mem_support_iff, X_pow_eq_monomial, coeff_mul_monomial, mul_one]
    exact mem_support_iff.mp hm
  obtain ⟨k, hk, hle⟩ := mem_coordinatePowerIdeal_iff.mp hf _ hsupp
  have hne : k ≠ j := fun h => hj (h ▸ hk)
  exact ⟨k, hk, by simpa [Finsupp.single_eq_of_ne hne] using hle⟩

/-- The standard monomial cutoff for a complete set of coordinate powers. -/
theorem homogeneous_mem_coordinatePowerIdeal_univ [Fintype σ] {e D : ℕ}
    (hD : Fintype.card σ * (e - 1) < D) {f : MvPolynomial σ 𝕜}
    (hf : f.IsHomogeneous D) : f ∈ coordinatePowerIdeal e (Set.univ : Set σ) := by
  classical
  apply mem_coordinatePowerIdeal_iff.mpr
  intro m hm
  have hdeg : m.degree = D := by
    rw [Finsupp.degree_apply]
    exact (hf.degree_eq_sum_deg_support hm).symm
  by_contra! h
  have hle : ∑ j, m j ≤ ∑ _ : σ, (e - 1) :=
    Finset.sum_le_sum (fun j _ => by have := h j (Set.mem_univ _); omega)
  rw [← Finsupp.degree_eq_sum, hdeg] at hle
  simp at hle
  omega

end CoordinatePowers

end TriangleTensorNetwork

namespace TriangleTensorNetwork

section HomogeneousHilbertComparison

open MvPolynomial

variable {𝕜 σ : Type*} [Field 𝕜]
local notation "S" => MvPolynomial σ 𝕜
attribute [local instance] MvPolynomial.gradedAlgebra

/-- Adjoin a finite list of generators to an initial ideal, in order. -/
noncomputable def idealAfterGenerators (I : Ideal S) : List S → Ideal S
  | [] => I
  | g :: tail => idealAfterGenerators (I ⊔ Ideal.span {g}) tail

/-- Each generator has common degree `e` and is regular modulo the preceding ideal. -/
def HomogeneousRegularSteps (e : ℕ) (I : Ideal S) : List S → Prop
  | [] => True
  | g :: tail => g.IsHomogeneous e ∧ g ≠ 0 ∧ (∀ p : S, p * g ∈ I → p ∈ I) ∧
      HomogeneousRegularSteps e (I ⊔ Ideal.span {g}) tail

private theorem singleton_generated_homogeneous {g : S} {e : ℕ} (hg : g.IsHomogeneous e) :
    (Ideal.span {g}).IsHomogeneous (homogeneousSubmodule σ 𝕜) := by
  apply Ideal.homogeneous_span
  intro p hp
  have h : p = g := hp
  subst p
  exact ⟨e, hg⟩

private theorem homogeneous_hilbert_step_eq [Finite σ] {I J : Ideal S}
    (hI : I.IsHomogeneous (homogeneousSubmodule σ 𝕜))
    (hJ : J.IsHomogeneous (homogeneousSubmodule σ 𝕜))
    (hIJ : ∀ n, homogeneousHilbertValue I n = homogeneousHilbertValue J n)
    {e : ℕ} {g h : S} (hg : g.IsHomogeneous e) (hh : h.IsHomogeneous e)
    (hg0 : g ≠ 0) (hh0 : h ≠ 0) (hregg : ∀ p : S, p * g ∈ I → p ∈ I)
    (hregh : ∀ p : S, p * h ∈ J → p ∈ J) :
    ∀ D, homogeneousHilbertValue (I ⊔ Ideal.span {g}) D =
      homogeneousHilbertValue (J ⊔ Ideal.span {h}) D := by
  intro D
  by_cases hlt : D < e
  · rw [homogeneousHilbertValue_sup_of_lt hI hg hlt,
      homogeneousHilbertValue_sup_of_lt hJ hh hlt, hIJ]
  · have hD : D - e + e = D := Nat.sub_add_cancel (Nat.le_of_not_gt hlt)
    have hgD := homogeneousHilbertValue_sup_add hI hg hg0 (D - e) hregg
    have hhD := homogeneousHilbertValue_sup_add hJ hh hh0 (D - e) hregh
    rw [hD] at hgD hhD
    rw [hIJ (D - e), hIJ D] at hgD
    omega

/-- Quotienting by two regular lists of the same length and common degree gives
the same Hilbert function whenever their starting ideals had the same Hilbert function. -/
theorem homogeneous_hilbert_eq_of_regular_steps [Finite σ] {I J : Ideal S} {e : ℕ}
    (hI : I.IsHomogeneous (homogeneousSubmodule σ 𝕜))
    (hJ : J.IsHomogeneous (homogeneousSubmodule σ 𝕜))
    (hIJ : ∀ n, homogeneousHilbertValue I n = homogeneousHilbertValue J n)
    {gs hs : List S} (hlen : gs.length = hs.length)
    (hg : HomogeneousRegularSteps e I gs) (hh : HomogeneousRegularSteps e J hs) :
    ∀ D, homogeneousHilbertValue (idealAfterGenerators I gs) D =
      homogeneousHilbertValue (idealAfterGenerators J hs) D := by
  induction gs generalizing I J hs with
  | nil =>
    have hs0 : hs = [] := List.length_eq_zero_iff.mp hlen.symm
    subst hs
    exact hIJ
  | cons g gs ih =>
    cases hs with
    | nil => simp at hlen
    | cons h hs =>
      obtain ⟨hg, hg0, hgReg, hgTail⟩ := hg
      obtain ⟨hh, hh0, hhReg, hhTail⟩ := hh
      apply ih (hI.sup (singleton_generated_homogeneous hg))
        (hJ.sup (singleton_generated_homogeneous hh))
        (homogeneous_hilbert_step_eq hI hJ hIJ hg hh hg0 hh0 hgReg hhReg)
      · simpa using hlen
      · exact hgTail
      · exact hhTail

private theorem coordinatePowerIdeal_insert (e : ℕ) (s : Set σ) (j : σ) :
    (coordinatePowerIdeal e (insert j s) : Ideal S) =
      coordinatePowerIdeal e s ⊔ Ideal.span {(X j : S) ^ e} := by
  rw [coordinatePowerIdeal, Set.image_insert_eq, ← Set.singleton_union, Ideal.span_union, sup_comm]
  rfl

private theorem coordinatePowerIdeal_empty (e : ℕ) :
    (coordinatePowerIdeal e (∅ : Set σ) : Ideal S) = ⊥ := by
  simp [coordinatePowerIdeal]

private theorem regular_and_finalIdeal_coordinate_powers (e : ℕ) (s : Set σ)
    (ls : List σ) (hls : ls.Nodup) (hdis : ∀ j ∈ ls, j ∉ s) :
    HomogeneousRegularSteps e (coordinatePowerIdeal e s)
      (ls.map fun j => (X j : S) ^ e) ∧
    idealAfterGenerators (coordinatePowerIdeal e s) (ls.map fun j => (X j : S) ^ e) =
      coordinatePowerIdeal e (s ∪ {j | j ∈ ls}) := by
  induction ls generalizing s with
  | nil => simp [HomogeneousRegularSteps, idealAfterGenerators]
  | cons j ls ih =>
    have hj : j ∉ s := hdis j (by simp)
    obtain ⟨hnd, htail⟩ := List.nodup_cons.mp hls
    have hdis' : ∀ k ∈ ls, k ∉ insert j s := by
      intro k hk hks
      rcases hks with h | h
      · exact hnd (h ▸ hk)
      · exact hdis k (by simp [hk]) h
    obtain ⟨hSteps, hIdeal⟩ := ih (insert j s) htail hdis'
    rw [coordinatePowerIdeal_insert] at hSteps hIdeal
    constructor
    · exact ⟨isHomogeneous_X_pow _ _, pow_ne_zero _ (X_ne_zero _),
        fun p h => mem_coordinatePowerIdeal_of_mul_fresh hj h, hSteps⟩
    · rw [List.map_cons, idealAfterGenerators, hIdeal]
      congr 1
      ext k
      simp [List.mem_cons, Set.mem_union, Set.mem_insert_iff]
      tauto

/-- An exact cutoff for an ideal containing a homogeneous regular sequence of
length equal to the number of variables and of common degree `e`. -/
theorem homogeneous_mem_ideal_at_macaulay_cutoff_of_regular_steps [Fintype σ]
    {I : Ideal S} {e D : ℕ} {gs : List S}
    (hlen : gs.length = Fintype.card σ) (hreg : HomogeneousRegularSteps e ⊥ gs)
    (hgens : ∀ g ∈ gs, g ∈ I) (hD : Fintype.card σ * (e - 1) < D)
    {p : S} (hp : p.IsHomogeneous D) : p ∈ I := by
  classical
  let ls : List σ := (Finset.univ : Finset σ).toList
  have hls : ls.Nodup := Finset.nodup_toList _
  have hls_len : (ls.map fun j => (X j : S) ^ e).length = Fintype.card σ := by
    simp [ls, Finset.length_toList]
  obtain ⟨hc, hI⟩ := regular_and_finalIdeal_coordinate_powers (𝕜 := 𝕜) e
    (∅ : Set σ) ls hls (by simp)
  rw [coordinatePowerIdeal_empty] at hc hI
  have huniv : (∅ : Set σ) ∪ {j | j ∈ ls} = Set.univ := by
    ext j
    simp [ls]
  rw [huniv] at hI
  have hBot := Ideal.IsHomogeneous.bot (homogeneousSubmodule σ 𝕜)
  have hd := homogeneous_hilbert_eq_of_regular_steps hBot hBot (fun n => rfl)
    (hlen.trans hls_len.symm) hreg hc D
  rw [hI] at hd
  have hAll : homogeneousSubmodule σ 𝕜 D ≤
      (coordinatePowerIdeal e (Set.univ : Set σ) : Ideal S).restrictScalars 𝕜 := by
    intro f hf
    exact homogeneous_mem_coordinatePowerIdeal_univ hD hf
  have hDim0 : homogeneousHilbertValue (coordinatePowerIdeal e (Set.univ : Set σ) : Ideal S) D = 0 := by
    unfold homogeneousHilbertValue gradeIdealPart
    rw [inf_eq_left.mpr hAll, Nat.sub_self]
  rw [hDim0] at hd
  have hpart : gradeIdealPart (idealAfterGenerators (⊥ : Ideal S) gs) D =
      homogeneousSubmodule σ 𝕜 D := by
    apply Submodule.eq_of_le_of_finrank_le inf_le_left
    exact Nat.sub_eq_zero_iff_le.mp hd
  have hp' : p ∈ gradeIdealPart (idealAfterGenerators (⊥ : Ideal S) gs) D := by rwa [hpart]
  have hFinal : ∀ (js : List S) (J : Ideal S), J ≤ I → (∀ g ∈ js, g ∈ I) →
      idealAfterGenerators J js ≤ I := by
    intro js
    induction js with
    | nil => exact fun J hJ _ => hJ
    | cons j js ih =>
      intro J hJ hjs
      have hspan : Ideal.span {j} ≤ I := by
        apply Ideal.span_le.mpr
        intro f hf
        have hh : f = j := hf
        subst f
        exact hjs j (by simp)
      exact ih _ (sup_le hJ hspan) (fun g hg => hjs g (by simp [hg]))
  exact hFinal _ _ bot_le hgens hp'.2

end HomogeneousHilbertComparison

end TriangleTensorNetwork


namespace TriangleTensorNetwork

section QuotientExt

open CategoryTheory Abelian

universe w
variable {R : Type w} [CommRing R]

local notation "quot" I => ModuleCat.of R (R ⧸ I)

private def idealStep (I : Ideal R) (g : R) : Ideal R := I ⊔ Ideal.span {g}

private def quotientStepMap (I : Ideal R) (g : R) :
    (R ⧸ I) →ₗ[R] (R ⧸ idealStep I g) :=
  Submodule.mapQ I (idealStep I g) LinearMap.id le_sup_left

private theorem quotientStepMap_exact (I : Ideal R) (g : R) :
    Function.Exact (LinearMap.lsmul R (R ⧸ I) g) (quotientStepMap I g) := by
  intro x
  obtain ⟨a, rfl⟩ := Ideal.Quotient.mk_surjective x
  change Ideal.Quotient.mk (idealStep I g) a = 0 ↔ _
  rw [Ideal.Quotient.eq_zero_iff_mem]
  constructor
  · intro ha
    obtain ⟨b, hb, c, hc, hbc⟩ := Submodule.mem_sup.mp ha
    obtain ⟨z, rfl⟩ := Ideal.mem_span_singleton'.mp hc
    refine ⟨Ideal.Quotient.mk I z, ?_⟩
    change Ideal.Quotient.mk I (g * z) = Ideal.Quotient.mk I a
    rw [← hbc, map_add, Ideal.Quotient.eq_zero_iff_mem.mpr hb, zero_add, mul_comm]
  · rintro ⟨y, hy⟩
    obtain ⟨b, rfl⟩ := Ideal.Quotient.mk_surjective y
    change Ideal.Quotient.mk I (g * b) = Ideal.Quotient.mk I a at hy
    have ha : g * b - a ∈ I := by
      apply Ideal.Quotient.eq_zero_iff_mem.mp
      rw [map_sub, hy, sub_self]
    have hgb : g * b ∈ idealStep I g := Ideal.mem_sup_right
      (Ideal.mem_span_singleton'.mpr ⟨b, mul_comm b g⟩)
    simpa using (idealStep I g).sub_mem hgb (Ideal.mem_sup_left ha)

private def quotientStepComplex (I : Ideal R) (g : R) : ShortComplex (ModuleCat R) :=
  ModuleCat.shortComplexOfCompEqZero (LinearMap.lsmul R (R ⧸ I) g) (quotientStepMap I g)
    (quotientStepMap_exact I g).linearMap_comp_eq_zero

private theorem quotientStepComplex_shortExact (I : Ideal R) (g : R)
    (hreg : IsSMulRegular (R ⧸ I) g) : (quotientStepComplex I g).ShortExact where
  exact := ModuleCat.shortComplex_exact _ (quotientStepMap_exact I g)
  mono_f := by simpa [quotientStepComplex, ModuleCat.mono_iff_injective] using! hreg
  epi_g := by
    rw [ModuleCat.epi_iff_surjective]
    intro x
    obtain ⟨a, rfl⟩ := Ideal.Quotient.mk_surjective x
    exact ⟨Ideal.Quotient.mk I a, rfl⟩

private theorem quotientStepComplex_f_eq (I : Ideal R) (g : R) :
    (quotientStepComplex I g).f = g • 𝟙 (quot I) := rfl

private theorem isSMulRegular_quotient_iff (I : Ideal R) (g : R) :
    IsSMulRegular (R ⧸ I) g ↔ ∀ p : R, p * g ∈ I → p ∈ I := by
  rw [isSMulRegular_iff_right_eq_zero_of_smul]
  constructor
  · intro h p hp
    apply Ideal.Quotient.eq_zero_iff_mem.mp
    apply h
    change Ideal.Quotient.mk I (g * p) = 0
    exact Ideal.Quotient.eq_zero_iff_mem.mpr (by rwa [mul_comm])
  · intro h p hp
    obtain ⟨x, rfl⟩ := Ideal.Quotient.mk_surjective p
    apply Ideal.Quotient.eq_zero_iff_mem.mpr
    apply h x
    rw [mul_comm]
    exact Ideal.Quotient.eq_zero_iff_mem.mp hp

/-- Vanishing after quotienting by a regular element implies one more degree
of vanishing before quotienting when the element annihilates the first module. -/
private theorem ext_vanish_before_step (N : ModuleCat.{w} R) (I : Ideal R) (g : R)
    (hreg : IsSMulRegular (R ⧸ I) g) (hann : g ∈ Module.annihilator R N)
    (n : ℕ) (h : ∀ i < n, Subsingleton (Ext N (quot (idealStep I g)) i)) :
    ∀ i < n + 1, Subsingleton (Ext N (quot I) i) := by
  intro i hi
  cases i with
  | zero =>
    apply Ext.addEquiv₀.subsingleton_congr.mpr
    apply ModuleCat.homAddEquiv.subsingleton_congr.mpr
    exact IsSMulRegular.linearMap_subsingleton_of_mem_annihilator hreg hann
  | succ i =>
    have hShort := quotientStepComplex_shortExact I g hreg
    apply subsingleton_of_forall_eq 0
    intro x
    have hz : x.comp (Ext.mk₀ (quotientStepComplex I g).f) (add_zero (i + 1)) = 0 := by
      rw [quotientStepComplex_f_eq]
      have hm := Ext.postcomp_smul_id_eq_zero_of_mem_annihilator
        (M := quot I) hann (i + 1)
      exact DFunLike.congr_fun (congrArg AddCommGrpCat.Hom.hom hm) x
    obtain ⟨y, hy⟩ := Ext.covariant_sequence_exact₁ N hShort x hz rfl
    have hy0 : y = 0 := (h i (by omega)).allEq _ _
    subst y
    rw [Ext.zero_comp] at hy
    exact hy.symm

/-- Quotienting by a regular element drops the length of an initial Ext
vanishing segment by at most one. -/
private theorem ext_vanish_after_step (N : ModuleCat.{w} R) (I : Ideal R) (g : R)
    (hreg : IsSMulRegular (R ⧸ I) g) (n : ℕ)
    (h : ∀ i < n + 1, Subsingleton (Ext N (quot I) i)) :
    ∀ i < n, Subsingleton (Ext N (quot (idealStep I g)) i) := by
  intro i hi
  have hShort := quotientStepComplex_shortExact I g hreg
  apply subsingleton_of_forall_eq 0
  intro x
  have hx : x.comp hShort.extClass (rfl : i + 1 = i + 1) = 0 :=
    (h (i + 1) (by omega)).allEq _ _
  obtain ⟨y, hy⟩ := Ext.covariant_sequence_exact₃ N hShort x rfl hx
  have hy0 : y = 0 := (h i (by omega)).allEq _ _
  subst y
  rw [Ext.zero_comp] at hy
  exact hy.symm

end QuotientExt

end TriangleTensorNetwork

namespace TriangleTensorNetwork

section HomogeneousRegularPivots

open MvPolynomial CategoryTheory Abelian

variable {𝕜 σ ι : Type*} [Field 𝕜] [Fintype σ] [Fintype ι]
local notation "S" => MvPolynomial σ 𝕜
local notation "m" => idealOfVars σ 𝕜
local notation "quot" I => ModuleCat.of S (S ⧸ I)

omit [Fintype σ] in
private theorem X_mem_macaulayOrigin (j : σ) : (X j : S) ∈ m :=
  Ideal.mem_span_range_self

omit [Fintype σ] in
private theorem macaulayOrigin_ne_top : m ≠ (⊤ : Ideal S) := by
  intro hm
  have h : m ≤ RingHom.ker (eval (0 : σ → 𝕜)) := by
    apply Ideal.span_le.mpr
    rintro _ ⟨j, rfl⟩
    simp
  have hz : (eval (0 : σ → 𝕜)) (1 : S) = 0 := h (by rw [hm]; simp)
  simp at hz

omit [Fintype σ] in
private theorem macaulay_pos_homogeneous_mem_origin {e : ℕ} (he : 0 < e)
    {f : S} (hf : f.IsHomogeneous e) : f ∈ m := by
  rw [← pow_one (m : Ideal S), mem_pow_idealOfVars_iff]
  intro t ht
  rw [Finsupp.degree_apply, ← hf.degree_eq_sum_deg_support ht]
  omega

omit [Fintype σ] in
private theorem ext_vanish_before_homogeneous_steps {e : ℕ} {I : Ideal S} {gs : List S}
    (hReg : HomogeneousRegularSteps e I gs) (hAnn : ∀ g ∈ gs, g ∈ (m : Ideal S)) :
    ∀ i < gs.length, Subsingleton (Ext (quot m) (quot I) i) := by
  induction gs generalizing I with
  | nil => simp
  | cons g gs ih =>
    obtain ⟨_, _, hg, htail⟩ := hReg
    have hColon := (isSMulRegular_quotient_iff I g).mpr hg
    have hm : g ∈ Module.annihilator S (quot m) := by
      change g ∈ Module.annihilator S (S ⧸ m)
      rw [Ideal.annihilator_quotient]
      exact hAnn g (by simp)
    have hTail := ih htail (fun f hf => hAnn f (by simp [hf]))
    simpa only [List.length_cons] using ext_vanish_before_step (quot m) I g hColon hm gs.length hTail

omit [Fintype ι] in
private theorem ext_vanish_of_origin_coordinates :
    ∀ i < Fintype.card σ, Subsingleton (Ext (quot m) (quot (⊥ : Ideal S)) i) := by
  classical
  let l : List σ := (Finset.univ : Finset σ).toList
  have hl := Finset.nodup_toList (Finset.univ : Finset σ)
  obtain ⟨hg, _⟩ := regular_and_finalIdeal_coordinate_powers (𝕜 := 𝕜) 1
    (∅ : Set σ) l hl (by simp)
  rw [coordinatePowerIdeal_empty] at hg
  have hAll : ∀ f ∈ (l.map fun j => (X j : S) ^ 1), f ∈ (m : Ideal S) := by
    intro f hf
    obtain ⟨j, -, rfl⟩ := List.mem_map.mp hf
    simpa using X_mem_macaulayOrigin (𝕜 := 𝕜) j
  simpa [l] using ext_vanish_before_homogeneous_steps hg hAll

omit [Fintype ι] in
private theorem exists_regular_pivot [Infinite 𝕜] {I : Ideal S} (hI : I ≤ m)
    (W : Submodule 𝕜 S) (hRad : (m : Ideal S) ≤ (Ideal.span (W : Set S)).radical)
    (hExt : Subsingleton (Ext (quot m) (quot I) 0)) :
    ∃ g ∈ W, g ≠ 0 ∧ IsSMulRegular (S ⧸ I) g := by
  classical
  have hhom : Subsingleton ((S ⧸ m) →ₗ[S] (S ⧸ I)) :=
    ModuleCat.homAddEquiv.subsingleton_congr.mp (Ext.addEquiv₀.subsingleton_congr.mp hExt)
  obtain ⟨x, hx, hX⟩ := (IsSMulRegular.subsingleton_linearMap_iff.mp hhom)
  rw [Ideal.annihilator_quotient] at hx
  let A := associatedPrimes S (S ⧸ I)
  have : Finite A := (associatedPrimes.finite S (S ⧸ I)).to_subtype
  let V (P : A) : Submodule 𝕜 W := (P.1.restrictScalars 𝕜).comap W.subtype
  have hV (P : A) : V P ≠ ⊤ := by
    intro htop
    have hWP : Ideal.span (W : Set S) ≤ P.1 := by
      apply Ideal.span_le.mpr
      intro f hf
      have hmem : (⟨f, hf⟩ : W) ∈ V P := by rw [htop]; trivial
      exact hmem
    have hPrime : P.1.IsPrime := P.2.1
    have hxP : x ∈ P.1 := by
      have hle := Ideal.radical_mono hWP
      rw [hPrime.isRadical.radical] at hle
      exact hle (hRad hx)
    have hbad : x ∈ ⋃ Q ∈ A, (Q : Set S) := Set.mem_iUnion₂.mpr ⟨P.1, P.2, hxP⟩
    rw [show A = associatedPrimes S (S ⧸ I) from rfl,
      biUnion_associatedPrimes_eq_compl_regular] at hbad
    exact hbad hX
  obtain ⟨g, hg⟩ := Submodule.exists_forall_notMem_of_forall_ne_top V hV
  have hgReg : IsSMulRegular (S ⧸ I) (g : S) := by
    by_contra hbad
    have h : (g : S) ∈ { r : S | IsSMulRegular (S ⧸ I) r }ᶜ := hbad
    rw [← biUnion_associatedPrimes_eq_compl_regular] at h
    obtain ⟨P, hP, hmem⟩ := Set.mem_iUnion₂.mp h
    exact hg ⟨P, hP⟩ hmem
  have hIne : I ≠ ⊤ := fun h => macaulayOrigin_ne_top (top_unique (h ▸ hI))
  have : Nontrivial (S ⧸ I) := Ideal.Quotient.nontrivial_iff.mpr hIne
  have hgNe : (g : S) ≠ 0 := by
    intro hg0
    have hinj := hgReg
    rw [hg0] at hinj
    exact zero_ne_one (hinj (show (0 : S) • (0 : S ⧸ I) = (0 : S) • (1 : S ⧸ I) by simp))
  exact ⟨g, g.2, hgNe, hgReg⟩

omit [Fintype ι] in
private theorem select_homogeneous_regular_steps [Infinite 𝕜] {e : ℕ} (he : 0 < e)
    (W : Submodule 𝕜 S) (hW : W ≤ homogeneousSubmodule σ 𝕜 e)
    (hRad : (m : Ideal S) ≤ (Ideal.span (W : Set S)).radical)
    (n : ℕ) (I : Ideal S) (hI : I ≤ m)
    (hVanish : ∀ i < n, Subsingleton (Ext (quot m) (quot I) i)) :
    ∃ gs : List S, gs.length = n ∧ HomogeneousRegularSteps e I gs ∧ ∀ g ∈ gs, g ∈ W := by
  induction n generalizing I with
  | zero => exact ⟨[], rfl, trivial, by simp⟩
  | succ n ih =>
    obtain ⟨g, hg, hg0, hgReg⟩ := exists_regular_pivot hI W hRad (hVanish 0 (by omega))
    have hgHom : g.IsHomogeneous e := hW hg
    have hJ : I ⊔ Ideal.span {g} ≤ m := sup_le hI (Ideal.span_le.mpr (by
      rintro _ rfl
      exact macaulay_pos_homogeneous_mem_origin he hgHom))
    obtain ⟨gs, hlen, hRegList, hgs⟩ := ih (I ⊔ Ideal.span {g}) hJ
      (ext_vanish_after_step (quot m) I g hgReg n hVanish)
    refine ⟨g :: gs, by simp [hlen], ⟨hgHom, hg0, (isSMulRegular_quotient_iff I g).mp hgReg,
      hRegList⟩, ?_⟩
    intro f hf
    rcases List.mem_cons.mp hf with rfl | hf
    · exact hg
    · exact hgs f hf

/-- A homogeneous system with no nonzero common zero surjects onto all
forms in the classical Macaulay degree `card σ * (e - 1) + 1`. -/
theorem exact_macaulay_span_of_no_nonzero_common_zero [IsAlgClosed 𝕜]
    {e : ℕ} (he : 0 < e) {d : ι → ℕ} (hd : ∀ i, d i ≤ e)
    (F : ι → S) (hF : ∀ i, (F i).IsHomogeneous (d i))
    (hzero : ∀ q : σ → 𝕜, (∀ i, eval q (F i) = 0) → q = 0) :
    ∀ p : S, p.IsHomogeneous (Fintype.card σ * (e - 1) + 1) →
      p ∈ macaulaySpan d (Fintype.card σ * (e - 1) + 1) F := by
  classical
  let W := macaulaySpan d e F
  let J := Ideal.span (W : Set S)
  have hW : W ≤ homogeneousSubmodule σ 𝕜 e := by
    apply Submodule.span_le.mpr
    rintro _ ⟨c, rfl⟩
    change (macaulayColumnPolynomial d e F c).IsHomogeneous e
    have h := (isHomogeneous_monomial (R := 𝕜) (d := c.1.2) 1 rfl).mul (hF c.1.1)
    simpa only [macaulayColumnPolynomial, c.2] using h
  have hRad : (m : Ideal S) ≤ J.radical := by
    apply Ideal.span_le.mpr
    rintro _ ⟨j, rfl⟩
    rw [← MvPolynomial.vanishingIdeal_zeroLocus_eq_radical (K := 𝕜) J]
    intro q hq
    change eval q (X j : S) = 0
    have hq0 : q = 0 := by
      by_contra hqNe
      obtain ⟨k, hk⟩ : ∃ k, q k ≠ 0 := by
        by_contra! heq
        exact hqNe (funext heq)
      apply hqNe
      apply hzero q
      intro i
      let c : MacaulayColumn (σ := σ) d e := ⟨(i, Finsupp.single k (e - d i)), by
        rw [Finsupp.degree_single, Nat.sub_add_cancel (hd i)]⟩
      have hw : macaulayColumnPolynomial d e F c ∈ W := Submodule.subset_span (Set.mem_range_self c)
      have H := hq _ (Ideal.subset_span hw)
      change eval q (monomial (Finsupp.single k (e - d i)) 1 * F i) = 0 at H
      rw [← X_pow_eq_monomial, map_mul, map_pow, eval_X] at H
      exact (mul_eq_zero.mp H).resolve_left (pow_ne_zero _ hk)
    rw [hq0, eval_X]
    rfl
  obtain ⟨gs, hlen, hRegular, hgs⟩ := select_homogeneous_regular_steps he W hW hRad
    (Fintype.card σ) ⊥ bot_le (ext_vanish_of_origin_coordinates (𝕜 := 𝕜) (σ := σ))
  intro p hp
  apply (mem_macaulaySpan_iff_mem_ideal F hF hp).mpr
  apply homogeneous_mem_ideal_at_macaulay_cutoff_of_regular_steps hlen hRegular ?_ (by omega) hp
  intro g hg
  exact (mem_macaulaySpan_iff_mem_ideal F hF (hW (hgs g hg))).mp (hgs g hg)

/-- Exact homogeneous Macaulay criterion at the classical cutoff. -/
theorem exists_nonzero_common_zero_iff_exact_macaulay_rank_lt [IsAlgClosed 𝕜]
    {e : ℕ} (he : 0 < e) {d : ι → ℕ} (hd : ∀ i, d i ≤ e)
    (F : ι → S) (hF : ∀ i, (F i).IsHomogeneous (d i)) :
    (∃ q : σ → 𝕜, q ≠ 0 ∧ ∀ i, eval q (F i) = 0) ↔
      (macaulayMatrix d (Fintype.card σ * (e - 1) + 1) F).rank <
        Fintype.card (MacaulayRow σ (Fintype.card σ * (e - 1) + 1)) := by
  refine ⟨fun h => (exists_nonzero_common_zero_iff_all_macaulayRanks_lt F hF).mp h _, ?_⟩
  intro hr
  by_contra hnone
  have hzero : ∀ q : σ → 𝕜, (∀ i, eval q (F i) = 0) → q = 0 := by
    intro q hq
    by_contra hq0
    exact hnone ⟨q, hq0, hq⟩
  apply (ne_of_lt hr)
  apply (macaulay_rank_eq_card_iff F hF).mpr
  intro f hf
  exact exact_macaulay_span_of_no_nonzero_common_zero he hd F hF hzero _
    (isHomogeneous_monomial 1 hf)

end HomogeneousRegularPivots

end TriangleTensorNetwork

namespace TriangleTensorNetwork

section MacaulayExactParameterElimination

open MvPolynomial

variable {𝕜 σ ι τ : Type*} [Field 𝕜] [Fintype σ] [Fintype ι]

/-- The number of degree-`D` monomials in `a+1` variables. -/
theorem macaulayRow_card_fin (a D : ℕ) :
    Fintype.card (MacaulayRow (Fin (a + 1)) D) = (D + a).choose a := by
  classical
  let s : Finset (Fin (a + 1)) := Finset.univ
  let e : MacaulayRow (Fin (a + 1)) D ≃ ↥(s.finsuppAntidiag D) :=
    Equiv.subtypeEquivRight (fun f => by simp [s, Finsupp.degree_eq_sum])
  calc
    _ = (s.finsuppAntidiag D).card := (Fintype.card_congr e).trans (Fintype.card_coe _)
    _ = (D + a).choose D := by
      rw [Finset.card_finsuppAntidiag_nat_eq_choose]
      have h : s.card + D - 1 = D + a := by simp [s]; omega
      rw [h]
    _ = (D + a).choose a := Nat.choose_symm_add

/-- Polynomial equations at the classical explicit homogeneous Macaulay degree
test for a projective common zero of the specialized incidence family. -/
theorem macaulay_projectiveWitness_iff_exact_equations [IsAlgClosed 𝕜]
    {e : ℕ} (he : 0 < e) {d : ι → ℕ} (hd : ∀ i, d i ≤ e)
    (F : ι → MvPolynomial σ (MvPolynomial τ 𝕜)) (x : τ → 𝕜)
    (hF : ∀ i, (MvPolynomial.map (eval x) (F i)).IsHomogeneous (d i)) :
    (∃ q : σ → 𝕜, q ≠ 0 ∧ ∀ i, eval q (MvPolynomial.map (eval x) (F i)) = 0) ↔
      ∀ r c, eval x (macaulayEquation d (Fintype.card σ * (e - 1) + 1) F r c) = 0 := by
  rw [exists_nonzero_common_zero_iff_exact_macaulay_rank_lt he hd _ hF]
  exact (macaulay_rank_lt_card_iff_equations _).trans <| by
    simp only [map_macaulayEquation]

end MacaulayExactParameterElimination

end TriangleTensorNetwork


namespace TriangleTensorNetwork

open Matrix
variable {𝕜 : Type*} [Field 𝕜]

section BinaryDivisorRank

open MvPolynomial

/-- A monomial basis expansion in the space of homogeneous binary forms. -/
noncomputable def binaryFormOfCoeffs {R : Type*} [CommSemiring R] (d : ℕ)
    (c : MacaulayRow (Fin 2) d → R) : MvPolynomial (Fin 2) R :=
  ∑ m, monomial m.1 (c m)

theorem binaryFormOfCoeffs_homogeneous {R : Type*} [CommSemiring R] (d : ℕ)
    (c : MacaulayRow (Fin 2) d → R) : (binaryFormOfCoeffs d c).IsHomogeneous d := by
  apply MvPolynomial.IsHomogeneous.sum
  intro m _
  exact isHomogeneous_monomial _ m.2

@[simp] theorem coeff_binaryFormOfCoeffs {R : Type*} [CommSemiring R] (d : ℕ)
    (c : MacaulayRow (Fin 2) d → R) (m : MacaulayRow (Fin 2) d) :
    coeff m.1 (binaryFormOfCoeffs d c) = c m := by
  classical
  rw [binaryFormOfCoeffs, coeff_sum, Finset.sum_eq_single m]
  · simp
  · intro n _ h
    have h' : n.1 ≠ m.1 := fun he => h (Subtype.ext he)
    simp [coeff_monomial, h']
  · simp

theorem binaryFormOfCoeffs_coeff_eq {R : Type*} [CommSemiring R] {d : ℕ}
    {Q : MvPolynomial (Fin 2) R} (hQ : Q.IsHomogeneous d) :
    binaryFormOfCoeffs d (fun m => coeff m.1 Q) = Q := by
  classical
  apply MvPolynomial.ext
  intro m
  by_cases h : m.degree = d
  · exact coeff_binaryFormOfCoeffs d _ ⟨m, h⟩
  · have hz (H : MvPolynomial (Fin 2) R) (hH : H.IsHomogeneous d) : coeff m H = 0 := by
      by_contra hne
      apply h
      rw [Finsupp.degree_eq_weight_one]
      exact hH hne
    rw [hz _ (binaryFormOfCoeffs_homogeneous d _), hz _ hQ]

/-- The usual degree-filtered column matrix, with the tested form in the last block. -/
noncomputable def divisorMatrix {R : Type*} [CommSemiring R] (s d j : ℕ)
    (Q F : MvPolynomial (Fin 2) R) :
    Matrix (MacaulayRow (Fin 2) j) (Option (MacaulayRow (Fin 2) d)) R :=
  fun r c => coeff r.1 (match c with | none => F | some m => monomial m.1 1 * Q ^ s)

private theorem binaryHomogeneous_eq_of_coeff_subtype {d : ℕ} {A B : BinaryPolynomial 𝕜}
    (hA : A.IsHomogeneous d) (hB : B.IsHomogeneous d)
    (h : ∀ m : MacaulayRow (Fin 2) d, coeff m.1 A = coeff m.1 B) : A = B := by
  rw [← binaryFormOfCoeffs_coeff_eq hA, ← binaryFormOfCoeffs_coeff_eq hB, funext h]

private theorem component_mul_homogeneous_right {G H : BinaryPolynomial 𝕜} {d e : ℕ}
    (hH : H.IsHomogeneous e) :
    homogeneousComponent (d + e) (G * H) = homogeneousComponent d G * H := by
  classical
  rw [G.as_sum, Finset.sum_mul, map_sum, map_sum, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro m _
  have hm := isHomogeneous_monomial (coeff m G) (show m.degree = m.degree from rfl)
  rw [homogeneousComponent_of_mem (hm.mul hH), homogeneousComponent_of_mem hm]
  by_cases h : d = m.degree
  · simp [h]
  · simp [h]

private theorem binaryCoeff_mulVec {Q : BinaryPolynomial 𝕜} {s d j : ℕ}
    (c : MacaulayRow (Fin 2) d → 𝕜) :
    ((divisorMatrix s d j Q 0).submatrix id some) *ᵥ c =
      fun r => coeff r.1 (binaryFormOfCoeffs d c * Q ^ s) := by
  classical
  funext r
  rw [binaryFormOfCoeffs, Finset.sum_mul, coeff_sum]
  simp only [Matrix.mulVec, dotProduct, Matrix.submatrix_apply, divisorMatrix, id_eq]
  apply Finset.sum_congr rfl
  intro m _
  rw [mul_comm, ← coeff_C_mul, ← mul_assoc, C_mul_monomial, mul_one]

/-- For a nonzero divisor candidate, augmentation increases the rank precisely
when the homogeneous test polynomial is outside the multiplication image. -/
theorem divisorMatrix_rank_le_iff_dvd {Q F : BinaryPolynomial 𝕜} {a s d j : ℕ}
    (hj : j = d + a * s) (hQ : Q ≠ 0) (hQhom : Q.IsHomogeneous a) (hF : F.IsHomogeneous j) :
    (divisorMatrix s d j Q F).rank ≤ Fintype.card (MacaulayRow (Fin 2) d) ↔ Q ^ s ∣ F := by
  classical
  let M := divisorMatrix s d j Q F
  let A := M.submatrix id some
  have hQpow : (Q ^ s).IsHomogeneous (a * s) := by
    simpa [Nat.mul_comm] using hQhom.pow s
  have hMul (c : MacaulayRow (Fin 2) d → 𝕜) :
      A *ᵥ c = fun r => coeff r.1 (binaryFormOfCoeffs d c * Q ^ s) :=
    binaryCoeff_mulVec c
  have hHom (c : MacaulayRow (Fin 2) d → 𝕜) :
      (binaryFormOfCoeffs d c * Q ^ s).IsHomogeneous j := by
    rw [hj]
    exact (binaryFormOfCoeffs_homogeneous d c).mul hQpow
  have hinj : Function.Injective A.mulVecLin := by
    apply (LinearMap.ker_eq_bot).mp
    rw [LinearMap.ker_eq_bot']
    intro c hc
    change A *ᵥ c = 0 at hc
    rw [hMul] at hc
    have hz : binaryFormOfCoeffs d c * Q ^ s = 0 :=
      binaryHomogeneous_eq_of_coeff_subtype (hHom c) (MvPolynomial.isHomogeneous_zero (Fin 2) 𝕜 j) (by
        intro m
        simpa using congrFun hc m)
    have hz' : binaryFormOfCoeffs d c = 0 := (mul_eq_zero.mp hz).resolve_right (pow_ne_zero _ hQ)
    funext m
    simpa using congrArg (coeff m.1) hz'
  have hrank : A.rank = Fintype.card (MacaulayRow (Fin 2) d) := by
    rw [Matrix.rank, LinearMap.finrank_range_of_inj hinj]
    simp
  let N := LinearMap.range A.mulVecLin
  let P := LinearMap.range M.mulVecLin
  change M.rank ≤ _ ↔ _
  have hle : N ≤ P := by
    change LinearMap.range A.mulVecLin ≤ LinearMap.range M.mulVecLin
    rw [Matrix.range_mulVecLin, Matrix.range_mulVecLin]
    apply Submodule.span_mono
    rintro _ ⟨c, rfl⟩
    exact ⟨some c, rfl⟩
  have hcol : M.col none ∈ N ↔ Q ^ s ∣ F := by
    constructor
    · rintro ⟨c, hc⟩
      change A *ᵥ c = M.col none at hc
      rw [hMul] at hc
      refine ⟨binaryFormOfCoeffs d c, ?_⟩
      rw [mul_comm]
      exact binaryHomogeneous_eq_of_coeff_subtype hF (hHom c) (fun m => (congrFun hc m).symm)
    · rintro ⟨G, hG⟩
      let G₀ := homogeneousComponent d G
      have hG₀ : G₀.IsHomogeneous d := homogeneousComponent_mem d G
      have hG₀F : G₀ * Q ^ s = F := by
        have h := component_mul_homogeneous_right (G := G) (d := d) hQpow
        rw [mul_comm G, ← hG, ← hj, homogeneousComponent_eq_self hF] at h
        exact h.symm
      let c : MacaulayRow (Fin 2) d → 𝕜 := fun m => coeff m.1 G₀
      refine ⟨c, ?_⟩
      change A *ᵥ c = M.col none
      rw [hMul, show binaryFormOfCoeffs d c = G₀ from binaryFormOfCoeffs_coeff_eq hG₀, hG₀F]
      rfl
  constructor
  · intro h
    have he : N = P := Submodule.eq_of_le_of_finrank_le hle (by
      change M.rank ≤ A.rank
      rwa [hrank])
    apply hcol.mp
    rw [he]
    exact (show M.col none ∈ LinearMap.range M.mulVecLin from by
      rw [Matrix.range_mulVecLin]
      exact Submodule.subset_span (Set.mem_range_self _))
  · intro h
    rw [← hrank]
    apply Submodule.finrank_mono
    change LinearMap.range M.mulVecLin ≤ LinearMap.range A.mulVecLin
    rw [Matrix.range_mulVecLin]
    apply Submodule.span_le.mpr
    rintro _ ⟨c, rfl⟩
    cases c with
    | none => exact hcol.mpr h
    | some m =>
      change A.col m ∈ LinearMap.range A.mulVecLin
      rw [Matrix.range_mulVecLin]
      exact Submodule.subset_span (Set.mem_range_self _)

end BinaryDivisorRank


section DivisorIncidence

open MvPolynomial

variable {𝕜 : Type*} [Field 𝕜]
variable {u v : Type*} [Fintype u] [Fintype v]

abbrev BinaryDegree (d : ℕ) := MacaulayRow (Fin 2) d

theorem card_binaryDegree (d : ℕ) : Fintype.card (BinaryDegree d) = d + 1 := by
  classical
  have hsum (m : BinaryDegree d) : m.1 0 + m.1 1 = d := by
    simpa [Finsupp.degree_eq_sum, Fin.sum_univ_two] using m.2
  let f (m : BinaryDegree d) : Fin (d + 1) := ⟨m.1 1, by have h := hsum m; omega⟩
  have hf : Function.Injective f := by
    intro m n h
    have hn : m.1 1 = n.1 1 := congrArg Fin.val h
    have hm := hsum m
    have hn' := hsum n
    apply Subtype.ext
    ext i
    rcases (show i = 0 ∨ i = 1 from by omega) with rfl | rfl
    · change m.1 0 = n.1 0
      omega
    · exact hn
  have hsurj : Function.Surjective f := by
    intro i
    let m : Fin 2 →₀ ℕ := Finsupp.single 0 (d - i.1) + Finsupp.single 1 i.1
    have hm : m.degree = d := by
      have hi := i.isLt
      simpa [m, Finsupp.degree_eq_sum, Fin.sum_univ_two] using (Nat.sub_add_cancel (by omega : i.1 ≤ d))
    refine ⟨⟨m, hm⟩, ?_⟩
    apply Fin.ext
    simp [f, m]
  simpa using Fintype.card_congr (Equiv.ofBijective f ⟨hf, hsurj⟩)

theorem binaryFormOfCoeffs_ne_zero_iff {R : Type*} [CommSemiring R] {a : ℕ}
    (q : BinaryDegree a → R) : binaryFormOfCoeffs a q ≠ 0 ↔ q ≠ 0 := by
  constructor
  · rintro hn rfl
    exact hn (by simp [binaryFormOfCoeffs])
  · intro hq h0
    apply hq
    funext m
    rw [← coeff_binaryFormOfCoeffs a q m, h0, coeff_zero]
    rfl

theorem map_binaryFormOfCoeffs {R S : Type*} [CommSemiring R] [CommSemiring S] {a : ℕ}
    (f : R →+* S) (q : BinaryDegree a → R) :
    MvPolynomial.map f (binaryFormOfCoeffs a q) = binaryFormOfCoeffs a (fun i => f (q i)) := by
  simp [binaryFormOfCoeffs, map_sum, map_monomial]

private theorem coeff_isHomogeneous_mul {R α β : Type*} [CommSemiring R]
    {P Q : MvPolynomial α (MvPolynomial β R)} {d e : ℕ}
    (hP : ∀ m, (coeff m P).IsHomogeneous d) (hQ : ∀ m, (coeff m Q).IsHomogeneous e)
    (m : α →₀ ℕ) : (coeff m (P * Q)).IsHomogeneous (d + e) := by
  classical
  rw [coeff_mul]
  apply IsHomogeneous.sum
  rintro ⟨n, k⟩ _
  exact (hP n).mul (hQ k)

private theorem coeff_isHomogeneous_pow {R α β : Type*} [CommSemiring R]
    {P : MvPolynomial α (MvPolynomial β R)} {d : ℕ}
    (hP : ∀ m, (coeff m P).IsHomogeneous d) (s : ℕ) (m : α →₀ ℕ) :
    (coeff m (P ^ s)).IsHomogeneous (d * s) := by
  classical
  induction s generalizing m with
  | zero =>
    rw [pow_zero, Nat.mul_zero, coeff_one]
    split_ifs
    · exact isHomogeneous_one _ _
    · exact isHomogeneous_zero _ _ _
  | succ s ih =>
    rw [pow_succ, Nat.mul_succ]
    exact coeff_isHomogeneous_mul ih hP m

private theorem coeff_binaryUniversalForm_homogeneous {R : Type*} [CommSemiring R]
    (a : ℕ) (m : Fin 2 →₀ ℕ) :
    (coeff m (binaryFormOfCoeffs a (fun i : BinaryDegree a => (X i : MvPolynomial (BinaryDegree a) R)))).IsHomogeneous 1 := by
  classical
  by_cases hm : m.degree = a
  · rw [show coeff m _ = X (⟨m, hm⟩ : BinaryDegree a) from
      coeff_binaryFormOfCoeffs a _ ⟨m, hm⟩]
    exact isHomogeneous_X _ _
  · rw [(binaryFormOfCoeffs_homogeneous a _).coeff_eq_zero hm]
    exact isHomogeneous_zero _ _ _

private noncomputable def universalBinaryPencil (R u v : Type*) [CommSemiring R] :
    Matrix u v (MvPolynomial (Fin 2) (MvPolynomial (Coordinate u v) R)) :=
  fun i j => X 0 * C (X (0, i, j)) + X 1 * C (X (1, i, j))

omit [Fintype u] [Fintype v] in
private theorem map_universalBinaryPencil (P : Pencil u v 𝕜) :
    (universalBinaryPencil 𝕜 u v).map (MvPolynomial.map (MvPolynomial.eval (coordinates P))) =
      binaryPencil P := by
  ext i j
  simp [universalBinaryPencil, binaryPencil, coordinates, Matrix.smul_apply, smul_eq_mul]

private theorem map_divisorMatrix {R S : Type*} [CommSemiring R] [CommSemiring S]
    (f : R →+* S) (s d j : ℕ) (Q F : MvPolynomial (Fin 2) R) :
    (divisorMatrix s d j Q F).map f =
      divisorMatrix s d j (MvPolynomial.map f Q) (MvPolynomial.map f F) := by
  ext m c
  cases c <;> simp [divisorMatrix, ← coeff_map, map_mul, map_monomial, map_pow]

private theorem homogeneous_universalDivisorMatrix {R : Type*} [CommSemiring R]
    (a s d j : ℕ) (F : MvPolynomial (Fin 2) R) (m : BinaryDegree j)
    (c : Option (BinaryDegree d)) :
    ((divisorMatrix s d j
      (binaryFormOfCoeffs a (fun i : BinaryDegree a => (X i : MvPolynomial (BinaryDegree a) R)))
      (MvPolynomial.map C F)) m c).IsHomogeneous (if c.isSome then s else 0) := by
  classical
  cases c with
  | none =>
    change (coeff m.1 (MvPolynomial.map C F)).IsHomogeneous 0
    rw [coeff_map]
    exact isHomogeneous_C _ _
  | some t =>
    change (coeff m.1 (monomial t.1 1 * binaryFormOfCoeffs a
      (fun i : BinaryDegree a => (X i : MvPolynomial (BinaryDegree a) R)) ^ s)).IsHomogeneous s
    have hm (p : Fin 2 →₀ ℕ) :
        (coeff p (monomial t.1 (1 : MvPolynomial (BinaryDegree a) R))).IsHomogeneous 0 := by
      rw [coeff_monomial]
      split_ifs
      · exact isHomogeneous_one _ _
      · exact isHomogeneous_zero _ _ _
    have hq (p : Fin 2 →₀ ℕ) := coeff_isHomogeneous_pow
      (coeff_binaryUniversalForm_homogeneous (R := R) a) s p
    simpa only [zero_add, one_mul] using coeff_isHomogeneous_mul hm hq m.1

private theorem sum_divisorColumnDegrees (s d : ℕ) :
    (∑ c : Option (BinaryDegree d), if c.isSome then s else 0) =
      s * Fintype.card (BinaryDegree d) := by
  classical
  rw [Fintype.sum_option]
  simp [Nat.mul_comm]

private theorem homogeneous_universalDivisorMatrix_minor {R : Type*} [CommRing R]
    (a s d j : ℕ) (F : MvPolynomial (Fin 2) R)
    (sel : Option (BinaryDegree d) → BinaryDegree j) :
    (((divisorMatrix s d j
      (binaryFormOfCoeffs a (fun i : BinaryDegree a => (X i : MvPolynomial (BinaryDegree a) R)))
      (MvPolynomial.map C F)).submatrix sel id).det).IsHomogeneous
        (s * Fintype.card (BinaryDegree d)) := by
  classical
  rw [Matrix.det_apply']
  apply IsHomogeneous.sum
  intro σ _
  have hprod := IsHomogeneous.prod Finset.univ
    (fun c : Option (BinaryDegree d) => (divisorMatrix s d j
      (binaryFormOfCoeffs a (fun i : BinaryDegree a => (X i : MvPolynomial (BinaryDegree a) R)))
      (MvPolynomial.map C F)) (sel (σ c)) c)
    (fun c => if c.isSome then s else 0)
    (fun c _ => homogeneous_universalDivisorMatrix a s d j F (sel (σ c)) c)
  rw [sum_divisorColumnDegrees] at hprod
  simpa [Matrix.submatrix_apply] using hprod.C_mul ((Equiv.Perm.sign σ : ℤ) : R)

/-- The choices of a minor of the pencil and of a maximal-row selection in the
corresponding augmented coefficient matrix. The augmented columns are fixed. -/
abbrev DivisorEquationIndex (a b : ℕ) (u v : Type*) := Σ t : Fin b,
    (Fin (a * b - b + (t.1 + 1)) → u) × (Fin (a * b - b + (t.1 + 1)) → v) ×
    (Option (BinaryDegree ((a - 1) * (b - (t.1 + 1)))) → BinaryDegree (a * b - b + (t.1 + 1)))

noncomputable instance divisorEquationIndexFintype (a b : ℕ) (u v : Type*) [Fintype u] [Fintype v] :
    Fintype (DivisorEquationIndex a b u v) := by classical infer_instance

noncomputable def divisorEquationDegree (a b : ℕ) (t : DivisorEquationIndex a b u v) : ℕ :=
  (t.1.1 + 1) * Fintype.card (BinaryDegree ((a - 1) * (b - (t.1.1 + 1))))

omit [Fintype u] [Fintype v] in
theorem divisorEquationDegree_formula (a b : ℕ) (t : DivisorEquationIndex a b u v) :
    divisorEquationDegree a b t = (t.1.1 + 1) * ((a - 1) * (b - (t.1.1 + 1)) + 1) := by
  simp [divisorEquationDegree, card_binaryDegree]

/-- The universal augmented minors in the coefficients of the binary form, with
polynomial coefficients in the entries of the two slices. -/
noncomputable def divisorEquation (a b : ℕ) (t : DivisorEquationIndex a b u v) :
    MvPolynomial (BinaryDegree a) (MvPolynomial (Coordinate u v) 𝕜) := by
  classical
  let s := t.1.1 + 1
  let F := ((universalBinaryPencil 𝕜 u v).submatrix t.2.1 t.2.2.1).det
  exact ((divisorMatrix s ((a - 1) * (b - s)) (a * b - b + s)
    (binaryFormOfCoeffs a (fun i : BinaryDegree a => X i))
    (MvPolynomial.map C F)).submatrix t.2.2.2 id).det

omit [Fintype u] [Fintype v] in
theorem divisorEquation_homogeneous (a b : ℕ) (t : DivisorEquationIndex a b u v) :
    ((divisorEquation a b t : MvPolynomial (BinaryDegree a) (MvPolynomial (Coordinate u v) 𝕜))).IsHomogeneous
      (divisorEquationDegree a b t) := by
  classical
  exact homogeneous_universalDivisorMatrix_minor a _ _ _ _ t.2.2.2

omit [Fintype u] [Fintype v] in
theorem eval_divisorEquation (a b : ℕ) (t : DivisorEquationIndex a b u v)
    (P : Pencil u v 𝕜) (q : BinaryDegree a → 𝕜) :
    MvPolynomial.eval q (MvPolynomial.map (MvPolynomial.eval (coordinates P)) (divisorEquation a b t)) =
      ((divisorMatrix (t.1.1 + 1) ((a - 1) * (b - (t.1.1 + 1))) (a * b - b + (t.1.1 + 1))
        (binaryFormOfCoeffs a q) ((binaryPencil P).submatrix t.2.1 t.2.2.1).det).submatrix
        t.2.2.2 id).det := by
  classical
  let p := MvPolynomial.eval (coordinates P)
  let g : MvPolynomial (BinaryDegree a) (MvPolynomial (Coordinate u v) 𝕜) →+* 𝕜 :=
    (MvPolynomial.eval q).comp (MvPolynomial.map p)
  have hgQ : MvPolynomial.map g (binaryFormOfCoeffs a (fun i : BinaryDegree a => X i)) =
      binaryFormOfCoeffs a q := by
    rw [map_binaryFormOfCoeffs]
    congr 1
    funext i
    simp [g]
  have hgF (f : MvPolynomial (Fin 2) (MvPolynomial (Coordinate u v) 𝕜)) :
      MvPolynomial.map g (MvPolynomial.map C f) = MvPolynomial.map p f := by
    have he : g.comp C = p := by
      apply RingHom.ext
      intro z
      change (MvPolynomial.eval q) ((MvPolynomial.map p) (MvPolynomial.C z)) = p z
      simp
    rw [MvPolynomial.map_map, he]
  change g (divisorEquation a b t) = _
  unfold divisorEquation
  rw [RingHom.map_det, RingHom.mapMatrix_apply, ← Matrix.submatrix_map, map_divisorMatrix, hgQ, hgF,
    RingHom.map_det, RingHom.mapMatrix_apply, ← Matrix.submatrix_map, map_universalBinaryPencil]

theorem rank_lt_card_width_iff_all_fullColumnMinors_zero {i j : Type*}
    [Fintype i] [Fintype j] [DecidableEq j] (A : Matrix i j 𝕜) :
    A.rank < Fintype.card j ↔ ∀ r : j → i, (A.submatrix r id).det = 0 := by
  classical
  constructor
  · intro h r
    let e := (Fintype.equivFin j).symm
    have H := det_submatrix_eq_zero_of_rank_lt A h (r ∘ e) e
    have he : (A.submatrix r id).submatrix e e = A.submatrix (r ∘ e) e := by
      ext i j
      rfl
    rwa [← he, Matrix.det_submatrix_equiv_self] at H
  · intro hall
    by_contra h
    obtain ⟨r, c, hd⟩ := exists_minor_det_ne_zero A (Nat.le_of_not_gt h)
    have hc : Function.Injective c := by
      intro i j hij
      by_contra hne
      apply hd
      exact Matrix.det_zero_of_column_eq hne (by intro k; simp [hij])
    have hcs : Function.Surjective c := by
      intro k
      obtain ⟨x, hx⟩ := Finite.surjective_of_injective (hc.comp (Fintype.equivFin j).injective) k
      exact ⟨(Fintype.equivFin j) x, hx⟩
    let e := Equiv.ofBijective c ⟨hc, hcs⟩
    have hr : (A.submatrix (r ∘ e.symm) id).submatrix e e = A.submatrix r c := by
      ext i j
      change A (r (e.symm (e i))) (e j) = A (r i) (c j)
      rw [e.symm_apply_apply]
      rfl
    rw [← hr, Matrix.det_submatrix_equiv_self] at hd
    exact hd (hall _)

omit [Fintype u] [Fintype v] in
private theorem homogeneous_pencil_minor (P : Pencil u v 𝕜) {j : ℕ}
    (r : Fin j → u) (c : Fin j → v) : ((binaryPencil P).submatrix r c).det.IsHomogeneous j := by
  have h : (binaryPencil P).submatrix r c = binaryPencil (fun i => (P i).submatrix r c) := by
    ext i j
    rfl
  rw [h]
  exact homogeneous_binaryPencil_det _

private theorem binary_quotient_degree {a b s : ℕ} (ha : 0 < a) (hs : s ≤ b) :
    a * b - b + s = (a - 1) * (b - s) + a * s := by
  have h₁ : a = a - 1 + 1 := by omega
  have h₂ : b - s + s = b := Nat.sub_add_cancel hs
  calc
    a * b - b + s = (a - 1) * b + s := by rw [Nat.sub_mul, Nat.one_mul]
    _ = (a - 1) * (b - s + s) + s := by rw [h₂]
    _ = (a - 1) * (b - s) + ((a - 1) + 1) * s := by
      rw [Nat.mul_add, Nat.add_mul, Nat.one_mul, Nat.add_assoc]
    _ = (a - 1) * (b - s) + a * s := by rw [← h₁]

theorem divisorMatrix_fullColumnMinors_zero_iff_dvd {Q F : BinaryPolynomial 𝕜} {a s d j : ℕ}
    (hj : j = d + a * s) (hQ : Q ≠ 0) (hQhom : Q.IsHomogeneous a) (hF : F.IsHomogeneous j) :
    (∀ r : Option (BinaryDegree d) → BinaryDegree j, ((divisorMatrix s d j Q F).submatrix r id).det = 0) ↔
      Q ^ s ∣ F := by
  classical
  have hcard : Fintype.card (Option (BinaryDegree d)) = (Fintype.card (BinaryDegree d)).succ := by simp
  rw [← divisorMatrix_rank_le_iff_dvd hj hQ hQhom hF,
    ← Nat.lt_succ_iff, ← hcard, rank_lt_card_width_iff_all_fullColumnMinors_zero]

omit [Fintype u] [Fintype v] in
theorem hasBinaryDivisor_iff_divisorEquations {a b : ℕ} (ha : 0 < a) (P : Pencil u v 𝕜) :
    HasBinaryDivisor a b P ↔
      ∃ q : BinaryDegree a → 𝕜, q ≠ 0 ∧
        ∀ t : DivisorEquationIndex a b u v,
          MvPolynomial.eval q (MvPolynomial.map (MvPolynomial.eval (coordinates P)) (divisorEquation a b t)) = 0 := by
  classical
  constructor
  · rintro ⟨Q, hQ, hQh, hminor⟩
    let q : BinaryDegree a → 𝕜 := fun i => coeff i.1 Q
    have hform : binaryFormOfCoeffs a q = Q := binaryFormOfCoeffs_coeff_eq hQh
    refine ⟨q, (binaryFormOfCoeffs_ne_zero_iff q).mp (by simpa only [hform] using hQ), ?_⟩
    intro t
    have hs₂ : t.1.1 + 1 ≤ b := t.1.2
    rw [eval_divisorEquation, hform]
    exact (divisorMatrix_fullColumnMinors_zero_iff_dvd (binary_quotient_degree ha hs₂) hQ hQh
      (homogeneous_pencil_minor P t.2.1 t.2.2.1)).mpr (hminor _ (by omega) hs₂ _ _) t.2.2.2
  · rintro ⟨q, hq, hEq⟩
    have hQ := (binaryFormOfCoeffs_ne_zero_iff q).mpr hq
    have hQh := binaryFormOfCoeffs_homogeneous a q
    refine ⟨binaryFormOfCoeffs a q, hQ, hQh, fun s hs₁ hs₂ r c => ?_⟩
    obtain ⟨s, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show s ≠ 0 by omega)
    let t : Fin b := ⟨s, hs₂⟩
    apply (divisorMatrix_fullColumnMinors_zero_iff_dvd (binary_quotient_degree ha hs₂) hQ hQh
      (homogeneous_pencil_minor P r c)).mp
    intro i
    have H := hEq ⟨t, r, c, i⟩
    rwa [eval_divisorEquation] at H

/-- The actual symbolic incidence equations express the simultaneous divisibility
condition using explicit homogeneous Macaulay matrices. -/
theorem hasBinaryDivisor_iff_macaulay_equations [IsAlgClosed 𝕜] {a b : ℕ}
    (ha : 0 < a) (P : Pencil u v 𝕜) :
    HasBinaryDivisor a b P ↔ ∀ (D : ℕ) r c,
      MvPolynomial.eval (coordinates P) (macaulayEquation (divisorEquationDegree a b) D (divisorEquation a b) r c) = 0 := by
  rw [hasBinaryDivisor_iff_divisorEquations ha]
  exact macaulay_projectiveWitness_iff_all_equations (divisorEquation a b) (coordinates P)
    (fun t => (divisorEquation_homogeneous a b t).map _)

/-- One finite Macaulay matrix degree suffices uniformly over all inputs for
fixed bond and local dimensions. The degree here is existential. -/
theorem exists_uniform_divisorMacaulay_degree [IsAlgClosed 𝕜] {a b : ℕ}
    (ha : 0 < a) : ∃ D : ℕ, ∀ P : Pencil u v 𝕜,
      HasBinaryDivisor a b P ↔ ∀ r c,
        MvPolynomial.eval (coordinates P) (macaulayEquation (divisorEquationDegree a b) D (divisorEquation a b) r c) = 0 := by
  obtain ⟨D, hD⟩ := exists_uniform_macaulay_degree
    (divisorEquation a b : DivisorEquationIndex a b u v → MvPolynomial (BinaryDegree a) (MvPolynomial (Coordinate u v) 𝕜))
    (fun p t => (divisorEquation_homogeneous a b t).map (MvPolynomial.eval p))
  exact ⟨D, fun P => (hasBinaryDivisor_iff_divisorEquations ha P).trans (hD (coordinates P))⟩

/-- The simultaneous binary divisibility condition is necessary throughout the
network Zariski closure, with no generic-spectrum hypothesis. -/
theorem network_hasBinaryDivisor [IsAlgClosed 𝕜] {a b : ℕ} {P : Pencil u v 𝕜}
    (ha : 0 < a) (hP : P ∈ network a b) : HasBinaryDivisor a b P := by
  apply (hasBinaryDivisor_iff_macaulay_equations ha P).mpr
  intro D r c
  exact hP (macaulayEquation (divisorEquationDegree a b) D (divisorEquation a b) r c)
    (fun Q hQ => (hasBinaryDivisor_iff_macaulay_equations ha Q).mp (exactNetwork_hasBinaryDivisor ha hQ) D r c)

end DivisorIncidence

end TriangleTensorNetwork


namespace TriangleTensorNetwork

section ExplicitDivisorElimination

open MvPolynomial

variable {𝕜 : Type*} [Field 𝕜]
variable {u v : Type*} [Fintype u] [Fintype v]

private def divisorDegreeAt (a b : ℕ) (s : Fin b) : ℕ :=
  (s.1 + 1) * ((a - 1) * (b - (s.1 + 1)) + 1)

/-- Maximum degree of the augmented minors in the binary-form coefficients. -/
def divisorMaxEquationDegree (a b : ℕ) : ℕ :=
  Finset.univ.sup (divisorDegreeAt a b)

/-- The explicit homogeneous Macaulay cutoff for the divisor incidence. -/
noncomputable def divisorEliminationDegree (a b : ℕ) : ℕ :=
  Fintype.card (BinaryDegree a) * (divisorMaxEquationDegree a b - 1) + 1

theorem divisorEliminationDegree_formula (a b : ℕ) :
    divisorEliminationDegree a b = (a + 1) * (divisorMaxEquationDegree a b - 1) + 1 := by
  rw [divisorEliminationDegree, card_binaryDegree]

private theorem divisorMaxEquationDegree_pos {a b : ℕ} (hb : 0 < b) :
    0 < divisorMaxEquationDegree a b := by
  let s : Fin b := ⟨0, hb⟩
  have hsup : divisorDegreeAt a b s ≤ divisorMaxEquationDegree a b :=
    Finset.le_sup (Finset.mem_univ s)
  apply lt_of_lt_of_le _ hsup
  simp [divisorDegreeAt, s]

omit [Fintype u] [Fintype v] in
private theorem divisorEquationDegree_le_max {a b : ℕ} (t : DivisorEquationIndex a b u v) :
    divisorEquationDegree a b t ≤ divisorMaxEquationDegree a b := by
  rw [divisorEquationDegree_formula]
  exact Finset.le_sup (f := divisorDegreeAt a b) (Finset.mem_univ t.1)

theorem card_macaulayRow_eq_choose {σ : Type*} [Fintype σ] (D : ℕ) :
    Fintype.card (MacaulayRow σ D) = Nat.choose (Fintype.card σ + D - 1) D := by
  classical
  let s : Finset σ := Finset.univ
  let e : MacaulayRow σ D ≃ ↥(s.finsuppAntidiag D) :=
    Equiv.subtypeEquivRight (fun f => by simp [s, Finsupp.degree_eq_sum])
  calc
    _ = (s.finsuppAntidiag D).card := (Fintype.card_congr e).trans (Fintype.card_coe _)
    _ = _ := by rw [Finset.card_finsuppAntidiag_nat_eq_choose]; simp [s]

/-- Number of rows in the explicit elimination matrix. -/
theorem card_exact_divisor_elimination_rows (a b : ℕ) :
    Fintype.card (MacaulayRow (BinaryDegree a) (divisorEliminationDegree a b)) =
      Nat.choose (divisorEliminationDegree a b + a) a := by
  rw [card_macaulayRow_eq_choose, card_binaryDegree]
  have h : a + 1 + divisorEliminationDegree a b - 1 = divisorEliminationDegree a b + a := by omega
  rw [h, Nat.choose_symm_add]

theorem hasBinaryDivisor_iff_exact_macaulay_equations [IsAlgClosed 𝕜] {a b : ℕ}
    (ha : 0 < a) (hb : 0 < b) (P : Pencil u v 𝕜) :
    HasBinaryDivisor a b P ↔ ∀ r c,
      MvPolynomial.eval (coordinates P)
        (macaulayEquation (divisorEquationDegree a b) (divisorEliminationDegree a b) (divisorEquation a b) r c) = 0 := by
  rw [hasBinaryDivisor_iff_divisorEquations ha]
  exact macaulay_projectiveWitness_iff_exact_equations (divisorMaxEquationDegree_pos hb)
    divisorEquationDegree_le_max (divisorEquation a b) (coordinates P)
    (fun t => (divisorEquation_homogeneous a b t).map (MvPolynomial.eval (coordinates P)))

/-- Every network point satisfies both flattening families and the explicit
single-degree Macaulay equations. -/
theorem network_satisfies_exact_equations [IsAlgClosed 𝕜] {a b : ℕ}
    {P : Pencil u v 𝕜} (ha : 0 < a) (hb : 0 < b) (hP : P ∈ network a b) :
    (∀ (r : Fin (a * b + 1) → u) (c : Fin (a * b + 1) → Fin 2 × v),
      MvPolynomial.eval (coordinates P) (horizontalEquation r c) = 0) ∧
    (∀ (r : Fin (a * b + 1) → Fin 2 × u) (c : Fin (a * b + 1) → v),
      MvPolynomial.eval (coordinates P) (verticalEquation r c) = 0) ∧
    (∀ r c, MvPolynomial.eval (coordinates P)
      (macaulayEquation (divisorEquationDegree a b) (divisorEliminationDegree a b) (divisorEquation a b) r c) = 0) :=
  ⟨fun r c => (eval_horizontalEquation r c P).trans (horizontal_flattening_equations hP r c),
    fun r c => (eval_verticalEquation r c P).trans (vertical_flattening_equations hP r c),
    (hasBinaryDivisor_iff_exact_macaulay_equations ha hb P).mp (network_hasBinaryDivisor ha hP)⟩

end ExplicitDivisorElimination

end TriangleTensorNetwork

namespace TriangleTensorNetwork

open Matrix
open scoped Polynomial

variable {𝕜 : Type*} [Field 𝕜]

section Collision

variable {u v : Type*} [Fintype u] [Fintype v]
set_option maxHeartbeats 1000000

/-- Contractions of the normalized, repeated diagonal pencils with distinct roots. -/
def diagonalNetwork (a b : ℕ) : Set (Pencil u v 𝕜) :=
  { P | ∃ (L : Matrix u (Fin a × Fin b) 𝕜) (R : Matrix (Fin a × Fin b) v 𝕜)
      (z : Fin 2 → Fin a → 𝕜), (∀ i, z 0 i = 1) ∧ Function.Injective (z 1) ∧
        contract L R (fun s => diagonal (z s)) = P }

omit [Fintype u] [Fintype v] in
private theorem eval_contractionCurve (γ : Coordinate u v → Polynomial 𝕜)
    (f : MvPolynomial (Coordinate u v) 𝕜) (t : 𝕜) :
    Polynomial.eval t (MvPolynomial.eval₂Hom Polynomial.C γ f) =
      MvPolynomial.eval (fun i => Polynomial.eval t (γ i)) f := by
  change (Polynomial.evalRingHom t) (MvPolynomial.eval₂Hom Polynomial.C γ f) = _
  rw [MvPolynomial.map_eval₂Hom]
  congr 1
  ext a <;> simp

omit [Fintype u] [Fintype v] in
/-- A pencil-valued polynomial curve which is in a set outside the roots of a nonzero polynomial
lies in the Zariski closure at every specialization. -/
theorem pencilCurve_mem_zariskiClosure [Infinite 𝕜]
    (γ : Pencil u v (Polynomial 𝕜)) (d : Polynomial 𝕜) (hd : d ≠ 0)
    (S : Set (Pencil u v 𝕜))
    (h : ∀ t, d.eval t ≠ 0 → (fun s => (γ s).map (Polynomial.evalRingHom t)) ∈ S) (t₀ : 𝕜) :
    (fun s => (γ s).map (Polynomial.evalRingHom t₀)) ∈ zariskiClosure S := by
  intro p hp
  let q := MvPolynomial.eval₂Hom Polynomial.C (coordinates γ) p
  have hqd : q * d = 0 := by
    apply Polynomial.funext
    intro t
    by_cases ht : d.eval t = 0
    · simp [Polynomial.eval_mul, ht]
    · have hq : q.eval t = 0 := by
        dsimp only [q]
        rw [eval_contractionCurve]
        exact hp (fun s => (γ s).map (Polynomial.evalRingHom t)) (h t ht)
      simp [Polynomial.eval_mul, hq]
  have hq : q = 0 := (mul_eq_zero.mp hqd).resolve_right hd
  change MvPolynomial.eval (fun i => Polynomial.eval t₀ (coordinates γ i)) p = 0
  rw [← eval_contractionCurve, show MvPolynomial.eval₂Hom Polynomial.C (coordinates γ) p = q from rfl,
    hq, Polynomial.eval_zero]

theorem repeatedBlock_mul {a b : ℕ} (A B : Matrix (Fin a) (Fin a) 𝕜) :
    repeatedBlock (b := b) (A * B) = repeatedBlock A * repeatedBlock B := by
  classical
  ext ⟨i, j⟩ ⟨k, l⟩
  simp only [repeatedBlock, Matrix.mul_apply, Fintype.sum_prod_type]
  by_cases hjl : j = l
  · subst l
    simp
  · rw [if_neg hjl]
    apply Eq.symm
    apply Finset.sum_eq_zero
    intro x hx
    apply Finset.sum_eq_zero
    intro y hy
    by_cases h : j = y
    · subst y
      simp [hjl]
    · simp [h]

@[simp] theorem repeatedBlock_one {a b : ℕ} :
    repeatedBlock (b := b) (1 : Matrix (Fin a) (Fin a) 𝕜) = 1 := by
  classical
  ext ⟨i, j⟩ ⟨k, l⟩
  by_cases h : j = l <;> simp [repeatedBlock, Matrix.one_apply, h]

/-- An upper-triangular matrix with pairwise distinct diagonal entries is similar to its diagonal.
Both change-of-basis identities are exported for use with rectangular contractions. -/
theorem similarity_of_distinct_charpoly_roots {a : ℕ} (T : Matrix (Fin a) (Fin a) 𝕜)
    (d : Fin a → 𝕜) (dinj : Function.Injective d) (hroot : ∀ i, T.charpoly.IsRoot (d i)) :
    ∃ L R : Matrix (Fin a) (Fin a) 𝕜, L * R = 1 ∧ L * diagonal d * R = T := by
  classical
  let f : Module.End 𝕜 (Fin a → 𝕜) := T.toLin'
  have hr (i : Fin a) : f.HasEigenvalue (d i) := by
    rw [Module.End.hasEigenvalue_iff_isRoot_charpoly, show f.charpoly = T.charpoly from
      Matrix.charpoly_toLin' T]
    exact hroot i
  choose w hw using fun i => (hr i).exists_hasEigenvector
  have hW : LinearIndependent 𝕜 w := f.eigenvectors_linearIndependent' _ dinj w hw
  let B : Module.Basis (Fin a) 𝕜 (Fin a → 𝕜) :=
    basisOfLinearIndependentOfCardEqFinrank' w hW (Module.finrank_fintype_fun_eq_card 𝕜).symm
  have hB : ⇑B = w := coe_basisOfLinearIndependentOfCardEqFinrank' _ _ _
  let E := Pi.basisFun 𝕜 (Fin a)
  let L := E.toMatrix B
  let R := B.toMatrix E
  have hD : LinearMap.toMatrix B B f = diagonal d := by
    ext i j
    rw [LinearMap.toMatrix_apply, show f (B j) = (d j) • B j from
      by simpa only [hB] using Module.End.mem_eigenspace_iff.mp (hw j).1]
    by_cases h : i = j <;> simp [h]
  refine ⟨L, R, Module.Basis.toMatrix_mul_toMatrix_flip E B, ?_⟩
  change E.toMatrix B * diagonal d * B.toMatrix E = T
  rw [← hD, basis_toMatrix_mul_linearMap_toMatrix_mul_basis_toMatrix]
  change LinearMap.toMatrix (Pi.basisFun 𝕜 (Fin a)) (Pi.basisFun 𝕜 (Fin a)) T.toLin' = T
  rw [← Matrix.toLin_eq_toLin', LinearMap.toMatrix_toLin]

/-- An upper-triangular matrix with pairwise distinct diagonal entries is similar to its diagonal. -/
theorem triangular_similarity_of_injective_diagonal {a : ℕ} (T : Matrix (Fin a) (Fin a) 𝕜)
    (hT : T.IsUpperTriangular) (dinj : Function.Injective fun i => T i i) :
    ∃ L R : Matrix (Fin a) (Fin a) 𝕜, L * R = 1 ∧ L * diagonal (fun i => T i i) * R = T := by
  apply similarity_of_distinct_charpoly_roots T _ dinj
  intro i
  rw [Matrix.charpoly_of_isUpperTriangular T hT, Polynomial.isRoot_prod]
  exact ⟨i, Finset.mem_univ _, by simp [Polynomial.IsRoot]⟩

private def splitDiagonal {a : ℕ} (T : Matrix (Fin a) (Fin a) 𝕜) (t : 𝕜) :
    Matrix (Fin a) (Fin a) 𝕜 := T + diagonal (fun i => t * (i.val : 𝕜))

private theorem splitDiagonal_upper {a : ℕ} (T : Matrix (Fin a) (Fin a) 𝕜)
    (hT : T.IsUpperTriangular) (t : 𝕜) : (splitDiagonal T t).IsUpperTriangular := by
  intro i j h
  have hn : i ≠ j := ne_of_gt h
  simp [splitDiagonal, hT h, hn]

private noncomputable def splitDenominator {a : ℕ} (T : Matrix (Fin a) (Fin a) 𝕜) :
    Polynomial 𝕜 :=
  ∏ p ∈ (Finset.univ : Finset (Fin a × Fin a)).filter (fun p => p.1 ≠ p.2),
    (Polynomial.C (T p.1 p.1 - T p.2 p.2) + Polynomial.C ((p.1.val : 𝕜) - p.2.val) * Polynomial.X)

private theorem splitDenominator_ne_zero [CharZero 𝕜] {a : ℕ}
    (T : Matrix (Fin a) (Fin a) 𝕜) : splitDenominator T ≠ 0 := by
  classical
  unfold splitDenominator
  apply Finset.prod_ne_zero_iff.mpr
  intro ⟨i, j⟩ h hzero
  have h' : (i.val : 𝕜) = (j.val : 𝕜) := by
    apply sub_eq_zero.mp
    simpa [Polynomial.coeff_X_mul, Polynomial.coeff_C] using congrArg (fun q : Polynomial 𝕜 => q.coeff 1) hzero
  exact (Finset.mem_filter.mp h).2 (Fin.ext (Nat.cast_injective h'))

private theorem splitDiagonal_injective {a : ℕ} {T : Matrix (Fin a) (Fin a) 𝕜} {t : 𝕜}
    (ht : (splitDenominator T).eval t ≠ 0) : Function.Injective (fun i => splitDiagonal T t i i) := by
  classical
  intro i j hij
  by_contra hneq
  apply ht
  rw [splitDenominator, Polynomial.eval_prod]
  apply Finset.prod_eq_zero (i := (i, j)) (by simp [hneq])
  have he : T i i + t * (i.val : 𝕜) = T j j + t * (j.val : 𝕜) := by
    simpa [splitDiagonal] using hij
  simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C,
    Polynomial.eval_X]
  linear_combination he

private noncomputable def polynomialContraction {a b : ℕ}
    (L : Matrix u (Fin a × Fin b) 𝕜) (R : Matrix (Fin a × Fin b) v 𝕜)
    (K : Pencil (Fin a) (Fin a) (Polynomial 𝕜)) : Pencil u v (Polynomial 𝕜) :=
  fun s => L.map Polynomial.C *
    (Matrix.of fun i j : Fin a × Fin b => if i.2 = j.2 then K s i.1 j.1 else 0) *
    R.map Polynomial.C

private theorem polynomialConstantMatrix_eval {x y : Type*} (t : 𝕜) (M : Matrix x y 𝕜) :
    (M.map Polynomial.C).map (Polynomial.evalRingHom t) = M := by
  ext i j
  simp [Matrix.map_apply]

omit [Fintype u] [Fintype v] in
private theorem polynomialContraction_eval {a b : ℕ} (t : 𝕜)
    (L : Matrix u (Fin a × Fin b) 𝕜) (R : Matrix (Fin a × Fin b) v 𝕜)
    (K : Pencil (Fin a) (Fin a) (Polynomial 𝕜)) :
    (fun s => (polynomialContraction L R K s).map (Polynomial.evalRingHom t)) =
      contract L R (fun s => (K s).map (Polynomial.evalRingHom t)) := by
  funext s
  let B : Matrix (Fin a × Fin b) (Fin a × Fin b) (Polynomial 𝕜) :=
    Matrix.of fun i j : Fin a × Fin b => if i.2 = j.2 then K s i.1 j.1 else 0
  change (L.map Polynomial.C * B * R.map Polynomial.C).map (Polynomial.evalRingHom t) =
    L * repeatedBlock ((K s).map (Polynomial.evalRingHom t)) * R
  rw [Matrix.map_mul, Matrix.map_mul]
  rw [polynomialConstantMatrix_eval t L, polynomialConstantMatrix_eval t R]
  congr 1
  congr 1
  ext i j
  by_cases h : i.2 = j.2 <;> simp [B, Matrix.map_apply, repeatedBlock, h]

omit [Fintype u] [Fintype v] in
/-- A fixed rectangular contraction of an identity/upper-triangular pencil belongs to the
closure of the repeated-diagonal pencils, with no distinctness hypothesis at the specialization. -/
theorem upper_triangular_contraction_mem_diagonal_closure [Infinite 𝕜] [CharZero 𝕜] {a b : ℕ}
    (L : Matrix u (Fin a × Fin b) 𝕜) (R : Matrix (Fin a × Fin b) v 𝕜)
    (T : Matrix (Fin a) (Fin a) 𝕜) (hT : T.IsUpperTriangular) :
    contract L R (fun s => if s = 0 then 1 else T) ∈ zariskiClosure (diagonalNetwork a b) := by
  classical
  let γ := polynomialContraction L R
    (fun s => if s = 0 then 1 else
      T.map Polynomial.C + diagonal (fun i : Fin a => Polynomial.X * Polynomial.C (i.val : 𝕜)))
  have heval (t : 𝕜) : (fun s => (γ s).map (Polynomial.evalRingHom t)) =
      contract L R (fun s => if s = 0 then 1 else splitDiagonal T t) := by
    dsimp only [γ]
    rw [polynomialContraction_eval]
    congr 1
    funext s
    by_cases hs : s = 0
    · simp [hs]
    · ext i j
      by_cases h : i = j <;> simp [hs, splitDiagonal, h]
  have hs : ∀ t, (splitDenominator T).eval t ≠ 0 →
      (fun s => (γ s).map (Polynomial.evalRingHom t)) ∈ diagonalNetwork a b := by
    intro t ht
    rw [heval]
    obtain ⟨A, B, hAB, hdiag⟩ := triangular_similarity_of_injective_diagonal (splitDiagonal T t)
      (splitDiagonal_upper T hT t) (splitDiagonal_injective ht)
    refine ⟨L * repeatedBlock A, repeatedBlock B * R,
      fun s i => if s = 0 then 1 else splitDiagonal T t i i, by simp, ?_, ?_⟩
    · simpa using splitDiagonal_injective ht
    funext s
    simp only [contract]
    let D := diagonal fun i : Fin a => if s = 0 then (1 : 𝕜) else splitDiagonal T t i i
    have hD : repeatedBlock (b := b) A * repeatedBlock D * repeatedBlock B =
        repeatedBlock (if s = 0 then 1 else splitDiagonal T t) := by
      rw [← repeatedBlock_mul, ← repeatedBlock_mul]
      congr 1
      by_cases h : s = 0
      · simpa [D, h, Matrix.diagonal_one] using hAB
      · simpa [D, h] using hdiag
    calc
      _ = L * (repeatedBlock A * repeatedBlock D * repeatedBlock B) * R := by
        simp only [D, Matrix.mul_assoc]
      _ = _ := by rw [hD]
  have h := pencilCurve_mem_zariskiClosure γ (splitDenominator T) (splitDenominator_ne_zero T)
    (diagonalNetwork a b) hs 0
  have hz : splitDiagonal T 0 = T := by simp [splitDiagonal]
  rw [heval, hz] at h
  exact h


private theorem similarity_of_separable_charpoly [IsAlgClosed 𝕜] {a : ℕ}
    (A : Matrix (Fin a) (Fin a) 𝕜) (hA : A.charpoly.Separable) :
    ∃ (L R : Matrix (Fin a) (Fin a) 𝕜) (d : Fin a → 𝕜),
      Function.Injective d ∧ L * R = 1 ∧ L * diagonal d * R = A := by
  classical
  let F := A.charpoly.roots.toFinset
  have hc : Fintype.card F = a := by
    calc
      _ = A.charpoly.roots.card := by
        rw [Fintype.card_coe, Multiset.toFinset_card_of_nodup (Polynomial.nodup_roots hA)]
      _ = a := by
        rw [← (IsAlgClosed.splits _).natDegree_eq_card_roots, Matrix.charpoly_natDegree_eq_dim, Fintype.card_fin]
  let e : Fin a ≃ F := Fintype.equivOfCardEq (by simpa only [Fintype.card_fin] using hc.symm)
  let d : Fin a → 𝕜 := fun i => (e i).1
  have hi : Function.Injective d := Subtype.val_injective.comp e.injective
  have hr (i : Fin a) : A.charpoly.IsRoot (d i) :=
    (Polynomial.mem_roots A.charpoly_monic.ne_zero).mp <| Multiset.mem_toFinset.mp (e i).prop
  obtain ⟨L, R, hLR, hd⟩ := similarity_of_distinct_charpoly_roots A d hi hr
  exact ⟨L, R, d, hi, hLR, hd⟩

omit [Fintype u] [Fintype v] in
private theorem contract_mem_diagonalNetwork_of_separable [IsAlgClosed 𝕜] {a b : ℕ}
    (L : Matrix u (Fin a × Fin b) 𝕜) (R : Matrix (Fin a × Fin b) v 𝕜)
    (K : Pencil (Fin a) (Fin a) 𝕜) (hK : (K 0).det ≠ 0)
    (hsep : (K 1 * (K 0).adjugate).charpoly.Separable) :
    contract L R K ∈ diagonalNetwork a b := by
  classical
  obtain ⟨U, V, d, hi, hUV, hd⟩ := similarity_of_separable_charpoly _ hsep
  let W := V * K 0
  let d' : Fin a → 𝕜 := fun i => (K 0).det⁻¹ * d i
  have hw0 : U * W = K 0 := by
    change U * (V * K 0) = K 0
    rw [← Matrix.mul_assoc, hUV, Matrix.one_mul]
  have hw1 : U * diagonal d' * W = K 1 := by
    have hsm : diagonal d' = (K 0).det⁻¹ • diagonal d := by
      ext i j
      by_cases h : i = j <;> simp [d', h, smul_eq_mul]
    change U * diagonal d' * (V * K 0) = K 1
    rw [hsm, Matrix.mul_smul, Matrix.smul_mul, ← Matrix.mul_assoc, hd,
      Matrix.mul_assoc, Matrix.adjugate_mul, Matrix.mul_smul, Matrix.mul_one, smul_smul,
      inv_mul_cancel₀ hK, one_smul]
  refine ⟨L * repeatedBlock U, repeatedBlock W * R, fun s i => if s = 0 then 1 else d' i, by simp, ?_, ?_⟩
  · intro i j hij
    have he : (K 0).det⁻¹ * d i = (K 0).det⁻¹ * d j := by simpa [d'] using hij
    exact hi (mul_left_cancel₀ (inv_ne_zero hK) he)
  funext s
  let D := diagonal fun i : Fin a => if s = 0 then (1 : 𝕜) else d' i
  have hD : repeatedBlock (b := b) U * repeatedBlock D * repeatedBlock W = repeatedBlock (K s) := by
    rw [← repeatedBlock_mul, ← repeatedBlock_mul]
    congr 1
    fin_cases s
    · simpa [D, Matrix.diagonal_one] using hw0
    · simpa [D] using hw1
  change _ * _ * _ = L * repeatedBlock (K s) * R
  calc
    _ = L * (repeatedBlock U * repeatedBlock D * repeatedBlock W) * R := by
      simp only [D, Matrix.mul_assoc]
    _ = _ := by rw [hD]

private noncomputable def pencilLine {a : ℕ} (K : Pencil (Fin a) (Fin a) 𝕜) :
    Pencil (Fin a) (Fin a) (Polynomial 𝕜) :=
  fun s => ((K s).map Polynomial.C).map (fun c => (1 - Polynomial.X) * c) +
    (if s = 0 then (1 : Matrix (Fin a) (Fin a) (Polynomial 𝕜))
              else diagonal (fun i : Fin a => Polynomial.C (i.val : 𝕜))).map (Polynomial.X * ·)

private theorem pencilLine_eval_zero {a : ℕ} (K : Pencil (Fin a) (Fin a) 𝕜) :
    (fun s => (pencilLine K s).map (Polynomial.evalRingHom 0)) = K := by
  ext s i j
  simp [pencilLine, Matrix.map_apply]

private theorem pencilLine_eval_one {a : ℕ} (K : Pencil (Fin a) (Fin a) 𝕜) (s : Fin 2) :
    (pencilLine K s).map (Polynomial.evalRingHom 1) =
      if s = 0 then 1 else diagonal (fun i : Fin a => (i.val : 𝕜)) := by
  ext i j
  by_cases h : s = 0 <;> by_cases hij : i = j <;>
    simp [pencilLine, Matrix.map_apply, h, hij, Matrix.one_apply]

private noncomputable def pencilLineTest {a : ℕ} (Q : Pencil (Fin a) (Fin a) (Polynomial 𝕜)) :=
  let C := (Q 1 * (Q 0).adjugate).charpoly
  (Q 0).det * C.resultant C.derivative a (a-1)

private theorem pencilLineTest_eval [CharZero 𝕜] {a : ℕ}
    (Q : Pencil (Fin a) (Fin a) (Polynomial 𝕜)) (t : 𝕜) :
    let A := (Q 0).map (Polynomial.evalRingHom t)
    let B := (Q 1).map (Polynomial.evalRingHom t)
    let C := (B * A.adjugate).charpoly
    (pencilLineTest Q).eval t = A.det * C.resultant C.derivative := by
  dsimp only [pencilLineTest]
  let eval := Polynomial.evalRingHom t
  let T := Q 1 * (Q 0).adjugate
  have hT : T.map eval = (Q 1).map eval * ((Q 0).map eval).adjugate := by
    rw [show T = Q 1 * (Q 0).adjugate from rfl, Matrix.map_mul]
    congr 1
    exact eval.map_adjugate _
  change eval ((Q 0).det * T.charpoly.resultant T.charpoly.derivative a (a-1)) = _
  rw [map_mul, show eval (Q 0).det = ((Q 0).map eval).det from eval.map_det _,
    ← Polynomial.resultant_map_map T.charpoly T.charpoly.derivative a (a-1) eval,
    ← Polynomial.derivative_map, ← Matrix.charpoly_map, hT]
  simp [Polynomial.natDegree_derivative, eval]

private theorem pencilLineTest_ne_zero [CharZero 𝕜] {a : ℕ}
    (K : Pencil (Fin a) (Fin a) 𝕜) : pencilLineTest (pencilLine K) ≠ 0 := by
  intro hz
  have he : (pencilLineTest (pencilLine K)).eval 1 = 0 := by rw [hz, Polynomial.eval_zero]
  let D := diagonal (fun i : Fin a => (i.val : 𝕜))
  have h0 : (pencilLine K 0).map (Polynomial.evalRingHom 1) = 1 := by simpa using pencilLine_eval_one K 0
  have h1 : (pencilLine K 1).map (Polynomial.evalRingHom 1) = D := by simpa using pencilLine_eval_one K 1
  rw [pencilLineTest_eval, h0, h1, Matrix.adjugate_one, Matrix.mul_one, Matrix.det_one, one_mul] at he
  have hs : D.charpoly.Separable := by
    rw [Matrix.charpoly_diagonal, Polynomial.separable_prod_X_sub_C_iff]
    exact fun i j he => Fin.ext (Nat.cast_injective he)
  have hd := Polynomial.resultant_ne_zero _ _ ((Polynomial.separable_def _).mp hs)
  apply hd
  exact he

omit [Fintype u] [Fintype v] in
/-- The Zariski closure of the repeated-diagonal family contains every exact triangle
network contraction in arbitrary local dimensions. -/
theorem exactNetwork_subset_diagonal_closure [IsAlgClosed 𝕜] [Infinite 𝕜] [CharZero 𝕜]
    (a b : ℕ) : (exactNetwork a b : Set (Pencil u v 𝕜)) ⊆ zariskiClosure (diagonalNetwork a b) := by
  intro P hP
  obtain ⟨L, R, K, rfl⟩ := hP
  let Q := pencilLine K
  let γ := polynomialContraction L R Q
  have h := pencilCurve_mem_zariskiClosure γ (pencilLineTest Q) (pencilLineTest_ne_zero K)
    (diagonalNetwork a b) ?_ 0
  · rw [polynomialContraction_eval, pencilLine_eval_zero] at h
    exact h
  · intro t ht
    rw [polynomialContraction_eval]
    rw [pencilLineTest_eval] at ht
    let W : Pencil (Fin a) (Fin a) 𝕜 := fun s => (Q s).map (Polynomial.evalRingHom t)
    have hm : (W 0).det ≠ 0 := (mul_ne_zero_iff.mp ht).1
    have hsep : (W 1 * (W 0).adjugate).charpoly.Separable := by
      let f := (W 1 * (W 0).adjugate).charpoly
      rw [Polynomial.separable_def]
      by_contra hn
      have hr := Polynomial.resultant_eq_zero_iff.mpr ⟨Or.inl (Matrix.charpoly_monic _).ne_zero, hn⟩
      exact (mul_ne_zero_iff.mp ht).2 hr
    exact contract_mem_diagonalNetwork_of_separable L R W hm hsep


omit [Fintype u] [Fintype v] in
/-- The full tensor network closure is the Zariski closure of repeated diagonal pencils
whose roots are distinct. The rectangular left and right maps may be singular. -/
theorem network_eq_diagonal_closure [IsAlgClosed 𝕜] [Infinite 𝕜] [CharZero 𝕜] (a b : ℕ) :
    (network a b : Set (Pencil u v 𝕜)) = zariskiClosure (diagonalNetwork a b) := by
  ext P
  constructor
  · intro hP f hf
    exact hP f (fun Q hQ => exactNetwork_subset_diagonal_closure a b hQ f hf)
  · intro hP f hf
    apply hP f
    rintro Q ⟨L, R, z, _, _, h⟩
    exact hf Q ⟨L, R, fun s => diagonal (z s), h⟩


end Collision

end TriangleTensorNetwork

namespace TriangleTensorNetwork

open scoped BigOperators

private theorem sum_range_cut (f : ℕ → ℕ) {j k : ℕ} (h : j ≤ k) :
    (∑ i ∈ Finset.range k, f i) =
      (∑ i ∈ Finset.range j, f i) + ∑ i ∈ Finset.range (k-j), f (j+i) := by
  simpa only [Nat.add_sub_of_le h] using Finset.sum_range_add f j (k-j)

/-- A rectangular source Weyr sequence need only be checked at the end of its equal-height block.
The rank defect subtracts one unit of available block count per missing rank. -/
theorem rectangularWeyr_majorization (w : ℕ → ℕ) (hw : Antitone w) (b h k : ℕ) :
    k * (b-h) ≤ ∑ i ∈ Finset.range k, w i ↔
      ∀ j, b * min j k ≤ h * j + ∑ i ∈ Finset.range j, w i := by
  classical
  constructor
  · intro hk j
    by_cases hjk : j ≤ k
    · rw [min_eq_left hjk]
      by_cases hb : b ≤ h
      · exact (Nat.mul_le_mul_right j hb).trans (Nat.le_add_right _ _)
      have hb' : h ≤ b := by omega
      have he : b = h + (b - h) := by omega
      have hp : j * (b - h) ≤ ∑ i ∈ Finset.range j, w i := by
        by_contra! hc
        have hz : w j < b - h := by
          by_contra! hn
          apply hc.not_ge
          calc
            j * (b - h) = ∑ _i ∈ Finset.range j, (b - h) := by simp
            _ ≤ ∑ i ∈ Finset.range j, w i := by
              apply Finset.sum_le_sum
              intro i hi
              exact hn.trans (hw (Finset.mem_range.mp hi).le)
        have ht : (∑ i ∈ Finset.range (k-j), w (j+i)) ≤ (k-j) * (b-h) := by
          calc
            _ ≤ ∑ _i ∈ Finset.range (k-j), (b-h) := by
              apply Finset.sum_le_sum
              intro i hi
              exact (hw (by omega : j ≤ j+i)).trans hz.le
            _ = _ := by simp [Nat.mul_comm]
        rw [sum_range_cut w hjk] at hk
        have heq : k * (b-h) = j * (b-h) + (k-j) * (b-h) := by
          rw [← Nat.add_mul, Nat.add_sub_of_le hjk]
        omega
      calc
        b * j = h * j + j * (b-h) := by nth_rw 1 [he]; ring
        _ ≤ _ := Nat.add_le_add_left hp _
    · have hkj : k ≤ j := by omega
      rw [min_eq_right hkj]
      have hs : (∑ i ∈ Finset.range k, w i) ≤ ∑ i ∈ Finset.range j, w i := by
        rw [sum_range_cut w hkj]
        exact Nat.le_add_right _ _
      have hb : b ≤ h + (b-h) := by omega
      calc
        b * k ≤ (h + (b-h)) * k := Nat.mul_le_mul_right k hb
        _ = h * k + k * (b-h) := by ring
        _ ≤ h * j + ∑ i ∈ Finset.range j, w i := Nat.add_le_add (Nat.mul_le_mul_left h hkj) (hk.trans hs)
  · intro hW
    have hk := hW k
    rw [min_self] at hk
    by_cases hid : h ≤ b
    · have hb : b = h + (b - h) := by omega
      have he : b * k = h * k + k * (b-h) := by nth_rw 1 [hb]; ring
      omega
    · rw [Nat.sub_eq_zero_of_le (by omega : b ≤ h), Nat.mul_zero]
      exact Nat.zero_le _

private theorem sum_min_eq_weyr (e : ℕ → ℕ) (r k : ℕ) :
    (∑ i ∈ Finset.range r, min (e i) k) =
      ∑ j ∈ Finset.range k, ∑ i ∈ Finset.range r, if j < e i then 1 else 0 := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Finset.sum_range_succ, ← ih, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    by_cases h : k < e i <;> simp [h] <;> omega

/-- In nondecreasing Smith valuation order, the smallest capped sum is attained at the cut where
the valuations first reach the cap. This includes zero rank and an empty Weyr sum. -/
theorem smith_minor_bounds_iff_weyr (e : ℕ → ℕ) (he : Monotone e) (r k c : ℕ) :
    (∀ q ≤ r, k*c ≤ (∑ i ∈ Finset.range q, e i) + k*(r-q)) ↔
      k*c ≤ ∑ j ∈ Finset.range k, ∑ i ∈ Finset.range r, if j < e i then 1 else 0 := by
  rw [← sum_min_eq_weyr]
  have hcut : ∃ q ≤ r, (∀ i < q, e i ≤ k) ∧ (∀ i, q ≤ i → i < r → k ≤ e i) := by
    classical
    by_cases h : ∃ i : ℕ, i < r ∧ k ≤ e i
    · let q := Nat.find h
      have hq : q < r ∧ k ≤ e q := Nat.find_spec h
      refine ⟨q, hq.1.le, ?_, fun _ hi _ => hq.2.trans (he hi)⟩
      intro i hi
      by_contra! hn
      exact (Nat.find_min h hi) ⟨hi.trans hq.1, hn.le⟩
    · push Not at h
      exact ⟨r, le_rfl, fun i hi => (h i hi).le, fun i hi hi' => False.elim (hi'.not_ge hi)⟩
  constructor
  · intro h
    obtain ⟨q, hq, hleft, hright⟩ := hcut
    have hf : (∑ i ∈ Finset.range r, min (e i) k) =
        (∑ i ∈ Finset.range q, e i) + k*(r-q) := by
      rw [sum_range_cut (fun i => min (e i) k) hq]
      congr 1
      · apply Finset.sum_congr rfl
        intro i hi
        exact min_eq_left (hleft i (Finset.mem_range.mp hi))
      · trans ∑ _i ∈ Finset.range (r-q), k
        · apply Finset.sum_congr rfl
          intro i hi
          exact min_eq_right (hright (q+i) (by omega) (by have := Finset.mem_range.mp hi; omega))
        · simp [Nat.mul_comm]
    rw [hf]
    exact h q hq
  · intro h q hq
    apply h.trans
    rw [sum_range_cut (fun i => min (e i) k) hq]
    apply Nat.add_le_add
    · exact Finset.sum_le_sum (fun i _ => min_le_left _ _)
    · calc
        _ ≤ ∑ _i ∈ Finset.range (r-q), k := Finset.sum_le_sum (fun i _ => min_le_right _ _)
        _ = _ := by simp [Nat.mul_comm]


end TriangleTensorNetwork

namespace TriangleTensorNetwork

open Matrix MvPolynomial

section ContractionPullback

variable {𝕜 : Type*} [Field 𝕜]
variable {u v : Type*} [Fintype u] [Fintype v]

abbrev ContractionParameter (a b : ℕ) (u v : Type*) :=
  (u × (Fin a × Fin b)) ⊕ (((Fin a × Fin b) × v) ⊕ Coordinate (Fin a) (Fin a))

/-- The cubic coordinate polynomial of the exact triangle contraction. -/
noncomputable def contractionCoordinate (a b : ℕ) (x : Coordinate u v) :
    MvPolynomial (ContractionParameter a b u v) 𝕜 :=
  ∑ i : Fin a × Fin b, ∑ j : Fin a × Fin b,
    X (Sum.inl (x.2.1, i)) *
      (if i.2 = j.2 then X (Sum.inr (Sum.inr (x.1, i.1, j.1))) else 0) *
      X (Sum.inr (Sum.inl (j, x.2.2)))

/-- Substitute the cubic graph-contraction coordinates in an output equation. -/
noncomputable def contractionPullback (a b : ℕ) :
    MvPolynomial (Coordinate u v) 𝕜 →ₐ[𝕜] MvPolynomial (ContractionParameter a b u v) 𝕜 :=
  MvPolynomial.bind₁ (contractionCoordinate a b)

private def parameterPencil (a b : ℕ) (z : ContractionParameter a b u v → 𝕜) :
    Pencil u v 𝕜 :=
  contract (fun i j => z (Sum.inl (i, j))) (fun i j => z (Sum.inr (Sum.inl (i, j))))
    (fun s i j => z (Sum.inr (Sum.inr (s, i, j))))

omit [Fintype u] [Fintype v] in
private theorem eval_contractionCoordinate (a b : ℕ) (z : ContractionParameter a b u v → 𝕜)
    (x : Coordinate u v) : eval z (contractionCoordinate a b x) = coordinates (parameterPencil a b z) x := by
  let L : Matrix u (Fin a × Fin b) 𝕜 := Matrix.of fun i j => z (Sum.inl (i, j))
  let R : Matrix (Fin a × Fin b) v 𝕜 := Matrix.of fun i j => z (Sum.inr (Sum.inl (i, j)))
  let K : Matrix (Fin a) (Fin a) 𝕜 := Matrix.of fun i j => z (Sum.inr (Sum.inr (x.1, i, j)))
  change _ = ((L * repeatedBlock (b := b) K) * R : Matrix u v 𝕜) x.2.1 x.2.2
  rw [Matrix.mul_apply]
  simp_rw [Matrix.mul_apply]
  simp only [contractionCoordinate, map_sum, map_mul, eval_X, apply_ite, map_zero]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i _
  by_cases h : i.2 = j.2 <;> simp [L, R, K, repeatedBlock, h]

omit [Fintype u] [Fintype v] in
private theorem eval_contractionPullback (a b : ℕ) (z : ContractionParameter a b u v → 𝕜)
    (f : MvPolynomial (Coordinate u v) 𝕜) :
    eval z (contractionPullback a b f) = eval (coordinates (parameterPencil a b z)) f := by
  change aeval z (bind₁ (contractionCoordinate a b) f) = aeval (coordinates (parameterPencil a b z)) f
  rw [aeval_bind₁]
  have h : (fun i => aeval z (contractionCoordinate a b i)) = coordinates (parameterPencil a b z) :=
    funext (eval_contractionCoordinate a b z)
  rw [h]

omit [Fintype u] [Fintype v] in
/-- The vanishing ideal of the exact image is the kernel of symbolic substitution. -/
theorem contractionPullback_eq_zero_iff_vanishes [Infinite 𝕜] (a b : ℕ)
    (f : MvPolynomial (Coordinate u v) 𝕜) :
    contractionPullback a b f = 0 ↔ ∀ P ∈ exactNetwork a b, eval (coordinates P) f = 0 := by
  constructor
  · rintro h P ⟨L, R, K, rfl⟩
    let z : ContractionParameter a b u v → 𝕜 :=
      Sum.elim (fun x => L x.1 x.2) (Sum.elim (fun x => R x.1 x.2) (coordinates K))
    have hP : parameterPencil a b z = contract L R K := by rfl
    rw [← hP, ← eval_contractionPullback, h, map_zero]
  · intro h
    apply MvPolynomial.funext
    intro z
    rw [eval_contractionPullback, map_zero]
    apply h
    exact ⟨_, _, _, rfl⟩

omit [Fintype u] [Fintype v] in
/-- Membership is equivalently checked by polynomial pullback, uniformly in all
local and bond dimensions. -/
theorem network_iff_contractionPullback [Infinite 𝕜] (a b : ℕ) (P : Pencil u v 𝕜) :
    P ∈ network a b ↔ ∀ f : MvPolynomial (Coordinate u v) 𝕜,
      contractionPullback a b f = 0 → eval (coordinates P) f = 0 := by
  change (∀ f, (∀ Q ∈ exactNetwork a b, eval (coordinates Q) f = 0) → eval (coordinates P) f = 0) ↔ _
  exact forall_congr' (fun f => imp_congr_left (contractionPullback_eq_zero_iff_vanishes a b f).symm)

/-- A finite degree suffices for the coefficient-only substitution equations.
The bound here concerns the full substitution kernel. -/
theorem exists_bounded_contractionPullback_equations [Infinite 𝕜] (a b : ℕ) :
    ∃ D : ℕ, ∀ P : Pencil u v 𝕜,
      P ∈ network a b ↔ ∀ f : MvPolynomial (Coordinate u v) 𝕜,
        f.totalDegree ≤ D → (∀ m, coeff m (contractionPullback a b f) = 0) → eval (coordinates P) f = 0 := by
  classical
  let I := RingHom.ker (contractionPullback (𝕜 := 𝕜) (u := u) (v := v) a b).toRingHom
  obtain ⟨T, hT⟩ := (isNoetherianRing_iff_ideal_fg _).mp inferInstance I
  let D := T.sup MvPolynomial.totalDegree
  refine ⟨D, fun P => ⟨?_, ?_⟩⟩
  · intro hn f _ hf
    apply (network_iff_contractionPullback a b P).mp hn f
    ext m
    simpa using hf m
  · intro hbnd
    apply (network_iff_contractionPullback a b P).mpr
    have hI : I ≤ RingHom.ker (eval (coordinates P)) := by
      rw [← hT]
      apply Ideal.span_le.mpr
      intro f hf
      change eval (coordinates P) f = 0
      apply hbnd f (Finset.le_sup hf)
      have hin : f ∈ I := by rw [← hT]; exact Ideal.subset_span hf
      have hz : contractionPullback a b f = 0 := hin
      simp [hz]
    exact fun f hf => hI (show f ∈ I from hf)

end ContractionPullback

end TriangleTensorNetwork

namespace TriangleTensorNetwork

open Matrix MvPolynomial

section ContractionRank

variable {𝕜 : Type*} [Field 𝕜]
variable {u v : Type*} [Fintype u] [Fintype v]

abbrev OutputMonomial (u v : Type*) (D : ℕ) :=
  {m : Coordinate u v →₀ ℕ // m.degree ≤ D}

noncomputable instance outputMonomialFintype (D : ℕ) : Fintype (OutputMonomial u v D) :=
  (Finsupp.finite_of_degree_le (σ := Coordinate u v) D).fintype

private noncomputable def outputCombination (D : ℕ) (x : OutputMonomial u v D → 𝕜) :
    MvPolynomial (Coordinate u v) 𝕜 := ∑ m, monomial m.1 (x m)

private theorem outputCombination_degree (D : ℕ) (x : OutputMonomial u v D → 𝕜) :
    (outputCombination D x).totalDegree ≤ D := by
  classical
  apply (MvPolynomial.totalDegree_finsetSum _ _).trans
  exact Finset.sup_le fun m _ => (totalDegree_monomial_le _ _).trans m.2

private theorem outputCombination_eq_of_degree (D : ℕ) (f : MvPolynomial (Coordinate u v) 𝕜)
    (hf : f.totalDegree ≤ D) : outputCombination D (fun m => coeff m.1 f) = f := by
  classical
  ext m
  rw [outputCombination, coeff_sum]
  by_cases h : m.degree ≤ D
  · rw [Finset.sum_eq_single (⟨m, h⟩ : OutputMonomial u v D)]
    · simp
    · intro n _ hn
      have hn' : n.1 ≠ m := fun H => hn (Subtype.ext H)
      simp [coeff_monomial, hn']
    · simp
  · rw [coeff_eq_zero_of_totalDegree_lt (lt_of_le_of_lt hf (Nat.lt_of_not_ge h))]
    apply Finset.sum_eq_zero
    intro n _
    have hn : n.1 ≠ m := fun he => h (he ▸ n.2)
    simp [coeff_monomial, hn]

private noncomputable def substitutionColumn (a b D : ℕ) (m : OutputMonomial u v D) :
    MvPolynomial (ContractionParameter a b u v) 𝕜 := contractionPullback a b (monomial m.1 1)

/-- Rows are the finitely many parameter monomials that occur in the substitutions. -/
noncomputable def substitutionRows (a b D : ℕ) : Finset (ContractionParameter a b u v →₀ ℕ) := by
  classical
  exact Finset.univ.biUnion (fun m : OutputMonomial u v D => (substitutionColumn (𝕜 := 𝕜) a b D m).support)

/-- The coefficient matrix of substitution restricted to output monomials of degree at most `D`. -/
noncomputable def substitutionMatrix (a b D : ℕ) :
    Matrix (↑(substitutionRows (𝕜 := 𝕜) (u := u) (v := v) a b D)) (OutputMonomial u v D) 𝕜 :=
  fun i m => coeff i.1 (substitutionColumn a b D m)

/-- Append the row evaluating each output monomial on the test pencil. -/
noncomputable def augmentedSubstitutionMatrix (a b D : ℕ) (P : Pencil u v 𝕜) :
    Matrix (Option ↑(substitutionRows (𝕜 := 𝕜) (u := u) (v := v) a b D)) (OutputMonomial u v D) 𝕜 :=
  fun i m => match i with
    | none => eval (coordinates P) (monomial m.1 1)
    | some i => substitutionMatrix a b D i m

private theorem substitutionCombination_coeff (a b D : ℕ) (x : OutputMonomial u v D → 𝕜)
    (r : ContractionParameter a b u v →₀ ℕ) :
    coeff r (contractionPullback a b (outputCombination D x)) =
      ∑ m, coeff r (substitutionColumn a b D m) * x m := by
  classical
  rw [outputCombination, map_sum, coeff_sum]
  apply Finset.sum_congr rfl
  intro m _
  rw [show monomial m.1 (x m) = C (x m) * monomial m.1 1 by simp [C_mul_monomial], map_mul]
  simp [substitutionColumn, coeff_C_mul, mul_comm]

private theorem substitutionMulVec_eq_zero_iff (a b D : ℕ) (x : OutputMonomial u v D → 𝕜) :
    (substitutionMatrix a b D) *ᵥ x = 0 ↔ contractionPullback a b (outputCombination D x) = 0 := by
  classical
  constructor
  · intro h
    ext r
    rw [substitutionCombination_coeff, coeff_zero]
    by_cases hr : r ∈ substitutionRows (𝕜 := 𝕜) (u := u) (v := v) a b D
    · exact congrFun h ⟨r, hr⟩
    · apply Finset.sum_eq_zero
      intro m _
      have hzero : coeff r (substitutionColumn (𝕜 := 𝕜) a b D m) = 0 := by
        apply notMem_support_iff.mp
        intro hm
        exact hr (Finset.mem_biUnion.mpr ⟨m, Finset.mem_univ _, hm⟩)
      rw [hzero, zero_mul]
  · intro h
    funext r
    change (∑ m, coeff r.1 (substitutionColumn a b D m) * x m) = 0
    rw [← substitutionCombination_coeff, h, coeff_zero]

private theorem evaluationCombination (D : ℕ) (P : Pencil u v 𝕜) (x : OutputMonomial u v D → 𝕜) :
    eval (coordinates P) (outputCombination D x) = ∑ m, eval (coordinates P) (monomial m.1 1) * x m := by
  classical
  rw [outputCombination, map_sum]
  apply Finset.sum_congr rfl
  intro m _
  rw [show monomial m.1 (x m) = C (x m) * monomial m.1 1 by simp [C_mul_monomial],
    map_mul, eval_C, mul_comm]

private theorem augmentedSubstitution_rank_iff_ker (a b D : ℕ) (P : Pencil u v 𝕜) :
    (augmentedSubstitutionMatrix a b D P).rank = (substitutionMatrix (𝕜 := 𝕜) (u := u) (v := v) a b D).rank ↔
      ∀ x : OutputMonomial u v D → 𝕜,
        contractionPullback a b (outputCombination D x) = 0 → eval (coordinates P) (outputCombination D x) = 0 := by
  classical
  let M := augmentedSubstitutionMatrix a b D P
  let N := substitutionMatrix (𝕜 := 𝕜) (u := u) (v := v) a b D
  have hle : LinearMap.ker M.mulVecLin ≤ LinearMap.ker N.mulVecLin := by
    intro x hx
    exact funext (fun i => congrFun hx (some i))
  have hEq : M.rank = N.rank ↔ LinearMap.ker M.mulVecLin = LinearMap.ker N.mulVecLin := by
    have hM := LinearMap.finrank_range_add_finrank_ker M.mulVecLin
    have hN := LinearMap.finrank_range_add_finrank_ker N.mulVecLin
    change M.rank + Module.finrank 𝕜 (LinearMap.ker M.mulVecLin) = _ at hM
    change N.rank + Module.finrank 𝕜 (LinearMap.ker N.mulVecLin) = _ at hN
    refine ⟨fun h => Submodule.eq_of_le_of_finrank_le hle (by omega), fun h => ?_⟩
    rw [h] at hM
    omega
  rw [hEq]
  constructor
  · intro he x hx
    have hN : x ∈ LinearMap.ker N.mulVecLin := (substitutionMulVec_eq_zero_iff a b D x).mpr hx
    have hM : x ∈ LinearMap.ker M.mulVecLin := he ▸ hN
    rw [evaluationCombination]
    exact congrFun hM none
  · intro H
    apply le_antisymm hle
    intro x hx
    have hv := H x ((substitutionMulVec_eq_zero_iff a b D x).mp hx)
    rw [evaluationCombination] at hv
    exact funext (fun i => match i with | none => hv | some i => congrFun hx i)

/-- A finite pair of explicit coefficient matrices gives an exact test for the triangle
network. The degree is independent of the pencil. -/
theorem exists_uniform_substitutionRank_test [Infinite 𝕜] (a b : ℕ) :
    ∃ D : ℕ, ∀ P : Pencil u v 𝕜, P ∈ network a b ↔
      (augmentedSubstitutionMatrix a b D P).rank = (substitutionMatrix (𝕜 := 𝕜) (u := u) (v := v) a b D).rank := by
  obtain ⟨D, hD⟩ := exists_bounded_contractionPullback_equations (𝕜 := 𝕜) (u := u) (v := v) a b
  refine ⟨D, fun P => (hD P).trans ((augmentedSubstitution_rank_iff_ker a b D P).trans ?_).symm⟩
  constructor
  · intro h f hf hcoeff
    have hzero : contractionPullback a b f = 0 := by ext m; simpa using hcoeff m
    have he : outputCombination D (fun m => coeff m.1 f) = f := outputCombination_eq_of_degree D f hf
    have hv := h (fun m => coeff m.1 f) (by rwa [he])
    simpa only [he] using hv
  · intro h x hx
    apply h _ (outputCombination_degree D x)
    simp [hx]

/-- The symbolic substitution matrix with the variable evaluation row appended. -/
noncomputable def symbolicSubstitutionMatrix (a b D : ℕ) :
    Matrix (Option ↑(substitutionRows (𝕜 := 𝕜) (u := u) (v := v) a b D)) (OutputMonomial u v D)
      (MvPolynomial (Coordinate u v) 𝕜) :=
  fun i m => match i with
    | none => monomial m.1 1
    | some i => C (substitutionMatrix a b D i m)

private theorem map_symbolicSubstitutionMatrix (a b D : ℕ) (P : Pencil u v 𝕜) :
    (symbolicSubstitutionMatrix a b D).map (eval (coordinates P)) =
      augmentedSubstitutionMatrix a b D P := by
  ext i m
  cases i with
  | none => rfl
  | some i => exact eval_C _

/-- Substitution gives a finite family of actual polynomial equations for the network
in every dimension. All minors use the fixed coefficient-matrix rank as their threshold. -/
theorem exists_uniform_substitution_equations [Infinite 𝕜] (a b : ℕ) :
    ∃ D : ℕ,
      let N := substitutionMatrix (𝕜 := 𝕜) (u := u) (v := v) a b D
      ∀ P : Pencil u v 𝕜, P ∈ network a b ↔
        ∀ (r : Fin (N.rank + 1) → Option ↑(substitutionRows (𝕜 := 𝕜) (u := u) (v := v) a b D))
          (c : Fin (N.rank + 1) → OutputMonomial u v D),
          eval (coordinates P) (((symbolicSubstitutionMatrix a b D).submatrix r c).det) = 0 := by
  classical
  obtain ⟨D, hD⟩ := exists_uniform_substitutionRank_test (𝕜 := 𝕜) (u := u) (v := v) a b
  refine ⟨D, fun P => (hD P).trans ?_⟩
  let N := substitutionMatrix (𝕜 := 𝕜) (u := u) (v := v) a b D
  let M := augmentedSubstitutionMatrix a b D P
  have hle : N.rank ≤ M.rank := by
    have heq : M.submatrix some id = N := rfl
    rw [← heq]
    exact Matrix.rank_submatrix_le M some id
  have hr : M.rank = N.rank ↔ M.rank ≤ N.rank :=
    ⟨fun h => le_of_eq h, fun h => le_antisymm h hle⟩
  refine hr.trans ((rank_le_iff_all_minors_eq_zero _ _).trans ?_)
  apply forall₂_congr
  intro r c
  have heval : eval (coordinates P) (((symbolicSubstitutionMatrix a b D).submatrix r c).det) =
      (M.submatrix r c).det := by
    rw [RingHom.map_det]
    change (((symbolicSubstitutionMatrix a b D).map (eval (coordinates P))).submatrix r c).det = _
    rw [map_symbolicSubstitutionMatrix]
  rw [heval]

end ContractionRank

end TriangleTensorNetwork

namespace TriangleTensorNetwork

open Matrix

section TwoDistinctRoots

variable {𝕜 : Type*} [Field 𝕜]
variable {u v : Type*} [Fintype u] [Fintype v]

/-- Evaluate the homogeneous pencil at fixed binary coordinates. -/
def evaluatePencil (l : Fin 2 → 𝕜) (P : Pencil u v 𝕜) : Matrix u v 𝕜 :=
  l 0 • P 0 + l 1 • P 1

private theorem rank_factor_through {b : ℕ} (M : Matrix u v 𝕜) (hM : M.rank ≤ b) :
    ∃ L : Matrix u (Fin b) 𝕜, ∃ R : Matrix (Fin b) v 𝕜, L * R = M := by
  obtain ⟨L, E, hL⟩ := exists_range_projection M hM
  have h := projection_mul_of_cols (L * E) M M hL (fun j => by
    rw [Matrix.range_mulVecLin]
    exact Submodule.subset_span ⟨j, rfl⟩)
  exact ⟨L, E * M, by rw [← Matrix.mul_assoc, h]⟩

/-- Decomposing a pencil into `a` matrices of rank at most `b`, with an independent
coefficient for each matrix in each slice, produces an exact contraction. -/
theorem exactNetwork_of_rank_decomposition {a b : ℕ} (P : Pencil u v 𝕜)
    (M : Fin a → Matrix u v 𝕜) (z : Fin 2 → Fin a → 𝕜)
    (hM : ∀ k, (M k).rank ≤ b) (hP : ∀ s, ∑ k, z s k • M k = P s) :
    P ∈ exactNetwork a b := by
  classical
  choose L R hLR using fun k => rank_factor_through (M k) (hM k)
  let LL : Matrix u (Fin a × Fin b) 𝕜 := Matrix.of fun i jk => L jk.1 i jk.2
  let RR : Matrix (Fin a × Fin b) v 𝕜 := Matrix.of fun jk i => R jk.1 jk.2 i
  refine ⟨LL, RR, fun s => diagonal (z s), ?_⟩
  funext s
  change LL * repeatedBlock (diagonal (z s)) * RR = P s
  have hmid (i : u) (j : Fin a) (k : Fin b) :
      ((LL * repeatedBlock (diagonal (z s))) : Matrix u (Fin a × Fin b) 𝕜) i (j,k) =
        L j i k * z s j := by
    rw [Matrix.mul_apply, Fintype.sum_prod_type]
    simp only [LL, Matrix.of_apply, repeatedBlock, diagonal_apply, mul_ite, mul_zero]
    simp
  ext i j
  rw [← hP s, Matrix.mul_apply, Fintype.sum_prod_type, Matrix.sum_apply]
  apply Finset.sum_congr rfl
  intro k hk
  rw [Matrix.smul_apply, ← hLR k, Matrix.mul_apply]
  simp only [hmid, RR, Matrix.of_apply, smul_eq_mul, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro l hl
  ring

/-- If two independent evaluations of a pencil each have rank at most `b`, the pencil
is an exact two-outer-bond contraction. This includes genuinely singular pencils. -/
theorem exactNetwork_two_of_independent_evaluation_ranks {b : ℕ} (P : Pencil u v 𝕜)
    (l r : Fin 2 → 𝕜) (hin : l 0 * r 1 - l 1 * r 0 ≠ 0)
    (hl : (evaluatePencil l P).rank ≤ b) (hr : (evaluatePencil r P).rank ≤ b) :
    P ∈ exactNetwork 2 b := by
  classical
  let d : 𝕜 := l 0 * r 1 - l 1 * r 0
  let M : Fin 2 → Matrix u v 𝕜 := fun k => if k = 0 then evaluatePencil l P else evaluatePencil r P
  let z : Fin 2 → Fin 2 → 𝕜 := fun s k =>
    if s = 0 then (if k = 0 then r 1 / d else -(l 1) / d)
    else (if k = 0 then -(r 0) / d else l 0 / d)
  apply exactNetwork_of_rank_decomposition P M z
  · intro k
    fin_cases k
    · simpa [M] using hl
    · simpa [M] using hr
  · intro s
    rw [Fin.sum_univ_two]
    fin_cases s <;> ext i j <;>
      simp [z, M, evaluatePencil, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul] <;>
      field_simp [show d ≠ 0 from hin] <;> simp only [d] <;> ring

private theorem evaluatePencil_rank_of_minor_dvd {n : ℕ} (P : Pencil u v 𝕜)
    (l : Fin 2 → 𝕜) (Q : BinaryPolynomial 𝕜) (hq : MvPolynomial.eval l Q = 0)
    (hminor : ∀ (r : Fin (n + 1) → u) (c : Fin (n + 1) → v),
      Q ∣ ((binaryPencil P).submatrix r c).det) : (evaluatePencil l P).rank ≤ n := by
  apply (rank_le_iff_all_minors_eq_zero _ n).mpr
  intro r c
  have h : (MvPolynomial.eval l).mapMatrix ((binaryPencil P).submatrix r c) =
      (evaluatePencil l P).submatrix r c := by
    ext i j
    simp [evaluatePencil, binaryPencil, Matrix.submatrix_apply,
      Matrix.smul_apply, Matrix.map_apply, smul_eq_mul]
  obtain ⟨F, hF⟩ := hminor r c
  rw [← h, ← RingHom.map_det, hF, map_mul, hq, zero_mul]

/-- The simultaneous-minor divisor criterion suffices for outer bond dimension two
whenever its witness has two distinct projective zeros. Independent homogeneous representatives
of the two zeros allow one to be at infinity. -/
theorem exactNetwork_two_of_divisor_with_distinct_zeros {b : ℕ} (hb : 0 < b)
    (P : Pencil u v 𝕜) (Q : BinaryPolynomial 𝕜) (l r : Fin 2 → 𝕜)
    (hin : l 0 * r 1 - l 1 * r 0 ≠ 0)
    (hl : MvPolynomial.eval l Q = 0) (hr : MvPolynomial.eval r Q = 0)
    (hdiv : ∀ s : ℕ, 1 ≤ s → s ≤ b →
      ∀ (i : Fin (2*b-b+s) → u) (j : Fin (2*b-b+s) → v),
        Q ^ s ∣ ((binaryPencil P).submatrix i j).det) : P ∈ exactNetwork 2 b := by
  have hminor : ∀ (i : Fin (b+1) → u) (j : Fin (b+1) → v),
      Q ∣ ((binaryPencil P).submatrix i j).det := by
    intro i j
    have he : 2*b-b+1 = b+1 := by omega
    let e := finCongr he
    have h := hdiv 1 le_rfl hb (i ∘ e) (j ∘ e)
    change Q ^ 1 ∣ (((binaryPencil P).submatrix i j).submatrix e e).det at h
    simpa only [pow_one, Matrix.det_submatrix_equiv_self] using h
  exact exactNetwork_two_of_independent_evaluation_ranks P l r hin
    (evaluatePencil_rank_of_minor_dvd P l Q hl hminor)
    (evaluatePencil_rank_of_minor_dvd P r Q hr hminor)


end TwoDistinctRoots

section RepeatedTwoRoot

open Matrix
open scoped Polynomial
variable {𝕜 : Type*} [Field 𝕜]

private def twoBlocks {S : Type*} {b : ℕ} (A B C D : Matrix (Fin b) (Fin b) S) :
    Matrix (Fin 2 × Fin b) (Fin 2 × Fin b) S :=
  Matrix.of fun i j => if i.1 = 0 then (if j.1 = 0 then A i.2 j.2 else B i.2 j.2)
    else (if j.1 = 0 then C i.2 j.2 else D i.2 j.2)

private theorem map_twoBlocks {S T : Type*} {b : ℕ} (f : S → T)
    (A B C D : Matrix (Fin b) (Fin b) S) :
    (twoBlocks A B C D).map f = twoBlocks (A.map f) (B.map f) (C.map f) (D.map f) := by
  ext ⟨i, x⟩ ⟨j, y⟩ : 1
  fin_cases i <;> fin_cases j <;> simp [twoBlocks, Matrix.map_apply]

private theorem twoBlocks_mul {b : ℕ} (A B C D E F G H : Matrix (Fin b) (Fin b) 𝕜) :
    twoBlocks A B C D * twoBlocks E F G H =
      twoBlocks (A*E+B*G) (A*F+B*H) (C*E+D*G) (C*F+D*H) := by
  ext ⟨i, x⟩ ⟨j, y⟩ : 1
  rw [Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two]
  fin_cases i <;> fin_cases j <;> simp [twoBlocks, Matrix.mul_apply]

private def jordanOff : Matrix (Fin 2) (Fin 2) 𝕜 :=
  Matrix.of fun i j => if i = 0 ∧ j = 1 then 1 else 0

private theorem repeatedBlock_jordanOff {b : ℕ} :
    repeatedBlock (b := b) (jordanOff : Matrix (Fin 2) (Fin 2) 𝕜) = twoBlocks 0 1 0 0 := by
  ext ⟨i, x⟩ ⟨j, y⟩ : 1
  fin_cases i <;> fin_cases j <;>
    by_cases h : x = y <;> simp [jordanOff, repeatedBlock, twoBlocks, Matrix.one_apply, h]

/-- In coordinates adapted to two spaces of dimension `b`, the first slice preserves
the flag and the second slice has just its upper-right block. -/
def repeatedTwoPencil {b : ℕ} (A B D F : Matrix (Fin b) (Fin b) 𝕜) :
    Pencil (Fin 2 × Fin b) (Fin 2 × Fin b) 𝕜 :=
  fun s => if s = 0 then twoBlocks A B 0 D else twoBlocks 0 F 0 0

private theorem repeatedTwoPencil_mem_exact_of_isUnit {b : ℕ}
    (A B D F : Matrix (Fin b) (Fin b) 𝕜) (hF : IsUnit F.det) :
    repeatedTwoPencil A B D F ∈ exactNetwork 2 b := by
  let L := twoBlocks 1 0 0 (D * F⁻¹)
  let R := twoBlocks A B 0 F
  let K : Pencil (Fin 2) (Fin 2) 𝕜 := fun s => if s = 0 then 1 else jordanOff
  refine ⟨L, R, K, ?_⟩
  funext s
  change twoBlocks 1 0 0 (D * F⁻¹) * repeatedBlock (K s) * twoBlocks A B 0 F =
    repeatedTwoPencil A B D F s
  fin_cases s
  · simp [K, repeatedTwoPencil, twoBlocks_mul, Matrix.mul_assoc, Matrix.nonsing_inv_mul _ hF]
  · simp [K, repeatedTwoPencil, repeatedBlock_jordanOff, twoBlocks_mul]

/-- Every repeated-root two-block pencil in the displayed flag form belongs to the
critical two-slice triangle tensor network, including singular upper-right blocks. -/
theorem repeatedTwoPencil_mem_network [Infinite 𝕜] {b : ℕ}
    (A B D F : Matrix (Fin b) (Fin b) 𝕜) : repeatedTwoPencil A B D F ∈ network 2 b := by
  let γ : Pencil (Fin 2 × Fin b) (Fin 2 × Fin b) (Polynomial 𝕜) :=
    fun s => if s = 0 then twoBlocks (A.map Polynomial.C) (B.map Polynomial.C) 0 (D.map Polynomial.C)
      else twoBlocks 0 (Matrix.scalar _ (Polynomial.X : Polynomial 𝕜) + F.map Polynomial.C) 0 0
  let p := (-F).charpoly
  have hγ (t : 𝕜) : (fun s => (γ s).map (Polynomial.evalRingHom t)) =
      repeatedTwoPencil A B D (Matrix.scalar (Fin b) t + F) := by
    funext s
    by_cases hs : s = 0
    · simp only [γ, repeatedTwoPencil, hs, if_pos, map_twoBlocks, polynomialConstantMatrix_eval,
        Matrix.map_zero, map_zero]
    · simp only [γ, repeatedTwoPencil, hs, if_false, map_twoBlocks]
      congr 1
      · ext i j
        simp [Matrix.map_apply]
      · ext i j
        by_cases hij : i = j <;>
          simp [Matrix.map_apply, Matrix.scalar_apply, hij]
      · ext i j
        simp [Matrix.map_apply]
      · ext i j
        simp [Matrix.map_apply]
  have hp (t : 𝕜) : p.eval t = (Matrix.scalar (Fin b) t + F).det := by
    simp [p, Matrix.eval_charpoly]
  have h := pencilCurve_mem_zariskiClosure γ p (-F).charpoly_monic.ne_zero (exactNetwork 2 b) ?_ 0
  · rw [hγ] at h
    have hzero : Matrix.scalar (Fin b) (0 : 𝕜) + F = F := by
      ext i j
      simp [Matrix.scalar_apply]
    change repeatedTwoPencil A B D F ∈ zariskiClosure (exactNetwork 2 b)
    rw [hzero] at h
    exact h
  · intro t ht
    rw [hγ]
    rw [hp] at ht
    exact repeatedTwoPencil_mem_exact_of_isUnit A B D _ (isUnit_iff_ne_zero.mpr ht)


end RepeatedTwoRoot

end TriangleTensorNetwork

namespace TriangleTensorNetwork

open Matrix
open scoped Polynomial

variable {𝕜 : Type*} [Field 𝕜]

local notation "Xₖ" => (Polynomial.X : Polynomial 𝕜)

/-- A minor containing a full-rank constant block and an invertible first-order complementary
block has precisely the latter block's size as its order of vanishing. -/
theorem block_pencil_minor_power_bound {r t n : ℕ}
    (E A : Matrix (Fin r) (Fin r) 𝕜) (B : Matrix (Fin r) (Fin t) 𝕜)
    (C : Matrix (Fin t) (Fin r) 𝕜) (D : Matrix (Fin t) (Fin t) 𝕜)
    (hE : E.det ≠ 0) (hD : D.det ≠ 0)
    (h : Xₖ ^ n ∣
      (fromBlocks (E.map Polynomial.C + Xₖ • A.map Polynomial.C)
        (Xₖ • B.map Polynomial.C) (Xₖ • C.map Polynomial.C)
        (Xₖ • D.map Polynomial.C)).det) : n ≤ t := by
  let M := fromBlocks (E.map Polynomial.C + Xₖ • A.map Polynomial.C)
    (Xₖ • B.map Polynomial.C) (Xₖ • C.map Polynomial.C)
    (Xₖ • D.map Polynomial.C)
  let N := fromBlocks (E.map Polynomial.C + Xₖ • A.map Polynomial.C)
    (Xₖ • B.map Polynomial.C) (C.map Polynomial.C) (D.map Polynomial.C)
  let S := fromBlocks (1 : Matrix (Fin r) (Fin r) (Polynomial 𝕜)) 0 0
    (Xₖ • (1 : Matrix (Fin t) (Fin t) (Polynomial 𝕜)))
  have hM : M = S * N := by
    simp [M, S, N, Matrix.fromBlocks_multiply, Matrix.smul_mul]
  have hS : S.det = Xₖ ^ t := by
    simp [S]
  have hN : N.det.eval 0 = E.det * D.det := by
    let f := Polynomial.evalRingHom (0 : 𝕜)
    have hmap : f.mapMatrix N = fromBlocks E 0 C D := by
      ext i j : 1
      cases i <;> cases j <;> simp [N, f, Matrix.fromBlocks, Matrix.map_apply, smul_eq_mul]
    change f N.det = _
    rw [RingHom.map_det, hmap, Matrix.det_fromBlocks_zero₁₂]
  change Xₖ ^ n ∣ M.det at h
  obtain ⟨q,hq⟩ := h
  by_contra! hn
  rw [hM, Matrix.det_mul, hS, show n = t + (n-t) from (Nat.add_sub_of_le hn.le).symm,
    pow_add, mul_assoc] at hq
  have heq := mul_left_cancel₀ (pow_ne_zero t Polynomial.X_ne_zero) hq
  have he := congrArg (Polynomial.eval (0 : 𝕜)) heq
  have hp : n-t ≠ 0 := by omega
  simp [Polynomial.eval_mul, hp, hN, hE, hD] at he


end TriangleTensorNetwork

namespace TriangleTensorNetwork

open Module LinearMap

variable {𝕜 : Type*} [Field 𝕜]

private theorem exists_submodule_of_finrank {V : Type*} [AddCommGroup V] [Module 𝕜 V]
    [FiniteDimensional 𝕜 V] {n : ℕ} (hn : n ≤ finrank 𝕜 V) :
    ∃ P : Submodule 𝕜 V, finrank 𝕜 P = n := by
  obtain ⟨f,hf⟩ := exists_linearIndependent_of_le_finrank hn
  exact ⟨Submodule.span 𝕜 (Set.range f), by simpa using finrank_span_eq_card hf⟩

private theorem exists_supermodule_of_finrank {V : Type*} [AddCommGroup V] [Module 𝕜 V]
    [FiniteDimensional 𝕜 V] (P : Submodule 𝕜 V) {n : ℕ}
    (h1 : finrank 𝕜 P ≤ n) (h2 : n ≤ finrank 𝕜 V) :
    ∃ Q : Submodule 𝕜 V, P ≤ Q ∧ finrank 𝕜 Q = n := by
  obtain ⟨C,hC⟩ := Submodule.exists_isCompl P
  have hdim := Submodule.finrank_add_eq_of_isCompl hC
  obtain ⟨S,hS⟩ : ∃ S : Submodule 𝕜 C, finrank 𝕜 S = n - finrank 𝕜 P :=
    exists_submodule_of_finrank (by omega)
  let T := S.map C.subtype
  have hT : T ≤ C := by
    rintro x ⟨y,_,rfl⟩
    exact y.prop
  have hdis : Disjoint P T := hC.disjoint.mono_right hT
  have hsum := Submodule.finrank_sup_add_finrank_inf_eq P T
  rw [hdis.eq_bot, finrank_bot, add_zero, Submodule.finrank_map_subtype_eq, hS] at hsum
  exact ⟨P ⊔ T, le_sup_left, by omega⟩

variable {V W : Type*} [AddCommGroup V] [Module 𝕜 V] [AddCommGroup W] [Module 𝕜 W]

/-- The first-slice map from the kernel of the second slice into its cokernel. -/
def twoFlagReductionMap (A B : V →ₗ[𝕜] W) : (ker B) →ₗ[𝕜] W ⧸ range B :=
  (range B).mkQ.comp (A.comp (ker B).subtype)

/-- Rank and first-order induced rank suffice to construct the two dimension-`b` flags
for the length-two repeated-root degeneration. -/
theorem exists_two_flags_of_rank [FiniteDimensional 𝕜 V] [FiniteDimensional 𝕜 W]
    (A B : V →ₗ[𝕜] W) (b : ℕ) (hV : finrank 𝕜 V = 2*b) (hW : finrank 𝕜 W = 2*b)
    (hB : finrank 𝕜 (range B) ≤ b)
    (hA : 2 * finrank 𝕜 (range B) + finrank 𝕜 (range (twoFlagReductionMap A B)) ≤ 2*b) :
    ∃ (U : Submodule 𝕜 W) (S : Submodule 𝕜 V),
      finrank 𝕜 U = b ∧ finrank 𝕜 S = b ∧ range B ≤ U ∧ S ≤ ker B ∧ S.map A ≤ U := by
  let K := ker B
  let R := range B
  let T := twoFlagReductionMap A B
  let r := finrank 𝕜 R
  have h0 := B.finrank_range_add_finrank_ker
  have hk := T.finrank_range_add_finrank_ker
  have hk' : r ≤ finrank 𝕜 (ker T) := by
    change r + finrank 𝕜 K = finrank 𝕜 V at h0
    change finrank 𝕜 (range T) + finrank 𝕜 (ker T) = finrank 𝕜 K at hk
    change 2*r + finrank 𝕜 (range T) ≤ 2*b at hA
    omega
  have hk'' : b ≤ finrank 𝕜 K := by
    change r + finrank 𝕜 K = finrank 𝕜 V at h0
    change r ≤ b at hB
    omega
  obtain ⟨E,hE⟩ : ∃ E : Submodule 𝕜 (ker T), finrank 𝕜 E = r := exists_submodule_of_finrank hk'
  let E' := E.map (ker T).subtype
  have hE' : finrank 𝕜 E' = r := (Submodule.finrank_map_subtype_eq _ _).trans hE
  obtain ⟨S, hES, hS⟩ := exists_supermodule_of_finrank E' (by simpa [hE', r] using hB) hk''
  let F := T.comp S.subtype
  have hker : E'.comap S.subtype ≤ ker F := by
    intro x hx
    change (x : K) ∈ E' at hx
    obtain ⟨y,_,hy⟩ := hx
    change T (x : K) = 0
    rw [← hy]
    exact y.prop
  have hker' : r ≤ finrank 𝕜 (ker F) := by
    calc
      _ = finrank 𝕜 E' := hE'.symm
      _ = finrank 𝕜 (E'.comap S.subtype) := (Submodule.comapSubtypeEquivOfLe hES).finrank_eq.symm
      _ ≤ _ := Submodule.finrank_mono hker
  have hF : finrank 𝕜 (range F) ≤ b-r := by
    have hd := F.finrank_range_add_finrank_ker
    omega
  have hWQ : b-r ≤ finrank 𝕜 (W ⧸ R) := by
    have h := R.mkQ.finrank_range_add_finrank_ker
    rw [Submodule.range_mkQ, Submodule.ker_mkQ, finrank_top] at h
    change finrank 𝕜 (W ⧸ R) + r = finrank 𝕜 W at h
    omega
  obtain ⟨Q, hFQ, hQ⟩ := exists_supermodule_of_finrank (range F) hF hWQ
  let U := Q.comap R.mkQ
  have hRU : R ≤ U := by
    intro x hx
    change R.mkQ x ∈ Q
    have hx' : R.mkQ x = 0 := by simpa only [← LinearMap.mem_ker, Submodule.ker_mkQ] using hx
    rw [hx']
    exact Q.zero_mem
  let g := R.mkQ.comp U.subtype
  have hRange : range g = Q := by
    ext x
    constructor
    · rintro ⟨u, rfl⟩
      exact u.prop
    · intro hx
      obtain ⟨y,rfl⟩ := R.mkQ_surjective x
      exact ⟨⟨y,hx⟩,rfl⟩
  have hKer : ker g = R.comap U.subtype := by
    rw [show g = R.mkQ.comp U.subtype from rfl, LinearMap.ker_comp, Submodule.ker_mkQ]
  have hU : finrank 𝕜 U = b := by
    have h := g.finrank_range_add_finrank_ker
    rw [hRange, hQ, hKer, (Submodule.comapSubtypeEquivOfLe hRU).finrank_eq] at h
    change b-r+r = finrank 𝕜 U at h
    change r ≤ b at hB
    omega
  let S' := S.map K.subtype
  refine ⟨U, S', hU, (Submodule.finrank_map_subtype_eq _ _).trans hS, hRU, ?_, ?_⟩
  · rintro x ⟨y,_,rfl⟩
    exact y.prop
  · rintro w ⟨x,⟨k,hk,rfl⟩,rfl⟩
    change R.mkQ (A (k : V)) ∈ Q
    exact hFQ ⟨⟨k,hk⟩,rfl⟩


end TriangleTensorNetwork

namespace TriangleTensorNetwork

section NormalizedTwoFlagRank

open Matrix LinearMap Module

variable {𝕜 i j : Type*} [Field 𝕜] [Fintype i] [Fintype j] [DecidableEq i]

/-- For a normalized second slice, the map from its kernel to its cokernel
induced by the first slice is represented by the lower-right block. -/
theorem twoFlagReductionMap_normalized_rank
    (A B : Matrix (i ⊕ j) (i ⊕ j) 𝕜)
    (hB : B = fromBlocks (1 : Matrix i i 𝕜) 0 0 0) :
    finrank 𝕜 (range (twoFlagReductionMap A.mulVecLin B.mulVecLin)) =
      (A.submatrix Sum.inr Sum.inr).rank := by
  classical
  let E := (i ⊕ j) → 𝕜
  let U := j → 𝕜
  let b : E →ₗ[𝕜] E := B.mulVecLin
  let a : E →ₗ[𝕜] E := A.mulVecLin
  let incl : U →ₗ[𝕜] E := LinearMap.pi (Sum.elim (fun _ => 0) fun k => LinearMap.proj k)
  let pr : E →ₗ[𝕜] U := LinearMap.pi fun k => LinearMap.proj (Sum.inr k)
  have hbL (v : E) (k : i) : b v (Sum.inl k) = v (Sum.inl k) := by
    change B.mulVec v (Sum.inl k) = _
    rw [hB]
    simp [Matrix.mulVec, dotProduct, Fintype.sum_sum_type, Matrix.one_apply]
  have hbR (v : E) (k : j) : b v (Sum.inr k) = 0 := by
    change B.mulVec v (Sum.inr k) = _
    rw [hB]
    simp [Matrix.mulVec, dotProduct, Fintype.sum_sum_type]
  have hIn (w : U) : incl w ∈ ker b := by
    rw [LinearMap.mem_ker]
    funext k
    cases k with
    | inl k => rw [hbL]; rfl
    | inr k => exact hbR (incl w) k
  let kIncl : U →ₗ[𝕜] ker b := incl.codRestrict (ker b) hIn
  have hkIncl : Function.Surjective kIncl := by
    intro v
    refine ⟨pr v.1, ?_⟩
    apply Subtype.ext
    funext k
    cases k with
    | inl k =>
      change (0 : 𝕜) = v.1 (Sum.inl k)
      have hc := congrFun (LinearMap.mem_ker.mp v.2) (Sum.inl k)
      rwa [hbL, eq_comm] at hc
    | inr k => rfl
  have hRange : range b = ker pr := by
    apply le_antisymm
    · rintro z ⟨v, rfl⟩
      rw [LinearMap.mem_ker]
      funext k
      exact hbR v k
    · intro v hv
      use v
      funext k
      cases k with
      | inl k => exact hbL v k
      | inr k =>
        rw [hbR]
        exact (congrFun (LinearMap.mem_ker.mp hv) k).symm
  let prQ : (E ⧸ range b) →ₗ[𝕜] U := (range b).liftQ pr hRange.le
  have hpQ : Function.Injective prQ :=
    LinearMap.ker_eq_bot.mp ((range b).ker_liftQ_eq_bot' pr hRange)
  let T := twoFlagReductionMap a b
  have hComp : prQ.comp (T.comp kIncl) = (A.submatrix Sum.inr Sum.inr).mulVecLin := by
    apply LinearMap.ext
    intro w
    funext k
    change (A.mulVec (incl w)) (Sum.inr k) = (A.submatrix Sum.inr Sum.inr).mulVec w k
    have hL (u : i) : incl w (Sum.inl u) = 0 := rfl
    have hR (u : j) : incl w (Sum.inr u) = w u := rfl
    simp [Matrix.mulVec, dotProduct, Fintype.sum_sum_type, hL, hR]
  have hRT : range (T.comp kIncl) = range T :=
    LinearMap.range_comp_of_range_eq_top T (LinearMap.range_eq_top.mpr hkIncl)
  change finrank 𝕜 (range T) = _
  rw [Matrix.rank, ← hComp, LinearMap.range_comp, hRT]
  exact (Submodule.equivMapOfInjective prQ hpQ (range T)).finrank_eq

/-- The normalized second slice has rank equal to the size of its identity block. -/
theorem normalizedSecond_rank (B : Matrix (i ⊕ j) (i ⊕ j) 𝕜)
    (hB : B = fromBlocks (1 : Matrix i i 𝕜) 0 0 0) :
    finrank 𝕜 (range B.mulVecLin) = Fintype.card i := by
  classical
  let E := (i ⊕ j) → 𝕜
  let U := i → 𝕜
  let b : E →ₗ[𝕜] E := B.mulVecLin
  let incl : U →ₗ[𝕜] E := LinearMap.pi (Sum.elim (fun k => LinearMap.proj k) fun _ => 0)
  have hbL (v : E) (k : i) : b v (Sum.inl k) = v (Sum.inl k) := by
    change B.mulVec v (Sum.inl k) = _
    rw [hB]
    simp [Matrix.mulVec, dotProduct, Fintype.sum_sum_type, Matrix.one_apply]
  have hbR (v : E) (k : j) : b v (Sum.inr k) = 0 := by
    change B.mulVec v (Sum.inr k) = _
    rw [hB]
    simp [Matrix.mulVec, dotProduct, Fintype.sum_sum_type]
  have hEq (v : E) : b v = incl (fun k => v (Sum.inl k)) := by
    funext k
    cases k with
    | inl k => exact hbL v k
    | inr k => exact hbR v k
  have hRange : range b = range incl := by
    apply le_antisymm
    · rintro _ ⟨v, rfl⟩
      exact ⟨_, (hEq v).symm⟩
    · rintro _ ⟨v, rfl⟩
      exact ⟨incl v, hEq (incl v)⟩
  have hIn : Function.Injective incl := by
    intro u v h
    funext k
    exact congrFun h (Sum.inl k)
  change finrank 𝕜 (range b) = _
  rw [hRange, ← (LinearEquiv.ofInjective incl hIn).finrank_eq]
  simp [U]

end NormalizedTwoFlagRank

end TriangleTensorNetwork

namespace TriangleTensorNetwork

open Matrix


section NormalizedMinorBound

open Matrix
open scoped Polynomial
variable {𝕜 : Type*} [Field 𝕜]

/-- The normalized pencil used in the first-order rank test at a double root. -/
def doubleRootNormalizedPencil {r d : ℕ}
    (A : Matrix (Fin r ⊕ Fin d) (Fin r ⊕ Fin d) 𝕜) :
    Pencil (Fin r ⊕ Fin d) (Fin r ⊕ Fin d) 𝕜 :=
  fun s => if s = 0 then A else fromBlocks 1 0 0 0

/-- The lower-right block of the first coefficient is the induced map from the kernel
of the second coefficient into its cokernel in the rank-normalized coordinates. -/
theorem doubleRoot_normalized_induced_rank_le {b r d : ℕ} (hr : r ≤ b) (hdim : r+d = 2*b)
    (A : Matrix (Fin r ⊕ Fin d) (Fin r ⊕ Fin d) 𝕜)
    (hdiv : ∀ s : ℕ, 1 ≤ s → s ≤ b →
      ∀ (i j : Fin (2*b-b+s) → Fin r ⊕ Fin d),
        (MvPolynomial.X (R := 𝕜) (0 : Fin 2)) ^ (2*s) ∣
          ((binaryPencil (doubleRootNormalizedPencil A)).submatrix i j).det) :
    2*r + (A.submatrix Sum.inr Sum.inr).rank ≤ 2*b := by
  classical
  let H := A.submatrix Sum.inr Sum.inr
  let t := H.rank
  have ht : t ≤ d := by simpa only [Fintype.card_fin] using H.rank_le_card_width
  by_contra! bad
  let s := r+t-b
  have hs : 1 ≤ s := by change 1 ≤ r+t-b; change 2*b < 2*r+t at bad; omega
  have hsb : s ≤ b := by change r+t-b ≤ b; omega
  have hsz : 2*b-b+s = r+t := by dsimp [s]; omega
  let e : Fin (2*b-b+s) ≃ Fin r ⊕ Fin t := (finCongr hsz).trans finSumFinEquiv.symm
  obtain ⟨row,col,hdet⟩ := exists_minor_det_ne_zero H (le_rfl : t ≤ H.rank)
  let i : Fin r ⊕ Fin t → Fin r ⊕ Fin d := Sum.map id row
  let j : Fin r ⊕ Fin t → Fin r ⊕ Fin d := Sum.map id col
  let f : BinaryPolynomial 𝕜 →+* Polynomial 𝕜 :=
    MvPolynomial.eval₂Hom Polynomial.C (fun a => if a = 0 then Polynomial.X else 1)
  have hx : f (MvPolynomial.X (R := 𝕜) (0 : Fin 2)) = Polynomial.X := by simp [f]
  let P := doubleRootNormalizedPencil A
  let M := (binaryPencil P).submatrix i j
  have hm := hdiv s hs hsb (i ∘ e) (j ∘ e)
  change _ ∣ (M.submatrix e e).det at hm
  rw [Matrix.det_submatrix_equiv_self] at hm
  have hp : (Polynomial.X : Polynomial 𝕜) ^ (2*s) ∣ (f.mapMatrix M).det := by
    have h := map_dvd f hm
    rw [map_pow, hx, RingHom.map_det] at h
    exact h
  let A₁₁ := A.submatrix Sum.inl Sum.inl
  let A₁₂ := A.submatrix Sum.inl (Sum.inr ∘ col)
  let A₂₁ := A.submatrix (Sum.inr ∘ row) Sum.inl
  let A₂₂ := H.submatrix row col
  have hf : f.mapMatrix M =
      fromBlocks (1 + (Polynomial.X : Polynomial 𝕜) • A₁₁.map Polynomial.C)
        ((Polynomial.X : Polynomial 𝕜) • A₁₂.map Polynomial.C)
        ((Polynomial.X : Polynomial 𝕜) • A₂₁.map Polynomial.C)
        ((Polynomial.X : Polynomial 𝕜) • A₂₂.map Polynomial.C) := by
    ext p q : 1
    cases p <;> cases q <;>
      simp [M, P, doubleRootNormalizedPencil, i, j, f, A₁₁, A₁₂, A₂₁, A₂₂, H,
        binaryPencil, Matrix.smul_apply, Matrix.map_apply, Matrix.submatrix_apply,
        smul_eq_mul, Matrix.fromBlocks, Matrix.one_apply, add_comm]
    rename_i x y
    by_cases hh : x = y <;> simp [hh, add_comm]
  rw [hf] at hp
  have hconst : (1 : Matrix (Fin r) (Fin r) 𝕜).map Polynomial.C = 1 := by
    ext i j
    by_cases h : i = j <;> simp [Matrix.map_apply, Matrix.one_apply, h]
  rw [← hconst] at hp
  have hfin := block_pencil_minor_power_bound (1 : Matrix (Fin r) (Fin r) 𝕜)
    A₁₁ A₁₂ A₂₁ A₂₂ (by simp) hdet hp
  change 2*(r+t-b) ≤ t at hfin
  change 2*b < 2*r+t at bad
  omega


end NormalizedMinorBound

section AdaptedTwoFlags

open Matrix Module
variable {𝕜 : Type*} [Field 𝕜]

private def twoSliceLinearEquiv (b : ℕ) : ((Fin 2 × Fin b) → 𝕜) ≃ₗ[𝕜]
    (Fin b → 𝕜) × (Fin b → 𝕜) where
  toFun z := (fun i => z (0,i), fun i => z (1,i))
  invFun z := fun i => if i.1 = 0 then z.1 i.2 else z.2 i.2
  left_inv z := by
    funext ⟨s,i⟩
    fin_cases s <;> simp
  right_inv z := by
    ext i <;> simp
  map_add' z w := rfl
  map_smul' k z := rfl

private theorem complement_coordinates {V : Type*} [AddCommGroup V] [Module 𝕜 V]
    [FiniteDimensional 𝕜 V] (S : Submodule 𝕜 V) {b : ℕ}
    (hS : finrank 𝕜 S = b) (hV : finrank 𝕜 V = 2*b) :
    ∃ E : ((Fin 2 × Fin b) → 𝕜) ≃ₗ[𝕜] V,
      ∀ x : V, (∀ i : Fin b, E.symm x (1,i) = 0) ↔ x ∈ S := by
  obtain ⟨C, hC⟩ := Submodule.exists_isCompl S
  have hCdim : finrank 𝕜 C = b := by
    have h := Submodule.finrank_add_eq_of_isCompl hC
    omega
  let eS : (Fin b → 𝕜) ≃ₗ[𝕜] S := LinearEquiv.ofFinrankEq _ _ (by simp [hS])
  let eC : (Fin b → 𝕜) ≃ₗ[𝕜] C := LinearEquiv.ofFinrankEq _ _ (by simp [hCdim])
  let E0 := Submodule.prodEquivOfIsCompl S C hC
  let E := (twoSliceLinearEquiv b).trans ((eS.prodCongr eC).trans E0)
  refine ⟨E,fun x => ?_⟩
  have hc (i : Fin b) : E.symm x (1,i) = eC.symm (E0.symm x).2 i := by
    change (if (1 : Fin 2) = 0 then eS.symm (E0.symm x).1 i else
      eC.symm (E0.symm x).2 i) = _
    simp
  have he : x ∈ S ↔ (E0.symm x).2 = 0 :=
    (Submodule.prodEquivOfIsCompl_symm_apply_snd_eq_zero S C hC).symm
  rw [he]
  constructor
  · intro h
    apply eC.symm.injective
    rw [map_zero]
    funext i
    exact (hc i).symm.trans (h i)
  · intro h i
    rw [hc i, h, map_zero]
    rfl

variable {u v : Type*} [Fintype u] [Fintype v]

/-- The abstract two-step flags give constant row and column maps from the explicit
repeated-root block model to the supplied pencil. -/
theorem exists_repeatedTwoPencil_factor_of_flags {b : ℕ} (P : Pencil u v 𝕜)
    (hu : Fintype.card u = 2*b) (hv : Fintype.card v = 2*b)
    (U : Submodule 𝕜 (u → 𝕜)) (S : Submodule 𝕜 (v → 𝕜))
    (hU : finrank 𝕜 U = b) (hS : finrank 𝕜 S = b)
    (hbr : LinearMap.range (P 1).mulVecLin ≤ U)
    (hbk : S ≤ LinearMap.ker (P 1).mulVecLin)
    (ha : S.map (P 0).mulVecLin ≤ U) :
    ∃ (L : Matrix u (Fin 2×Fin b) 𝕜) (R : Matrix (Fin 2×Fin b) v 𝕜)
      (A B D F : Matrix (Fin b) (Fin b) 𝕜),
      ∀ s, (L * repeatedTwoPencil A B D F s * R : Matrix u v 𝕜) = P s := by
  classical
  obtain ⟨EU,hEU⟩ := complement_coordinates U hU (by simpa using hu)
  obtain ⟨ES,hES⟩ := complement_coordinates S hS (by simpa using hv)
  let coord : Matrix u v 𝕜 → Matrix (Fin 2×Fin b) (Fin 2×Fin b) 𝕜 := fun M =>
    LinearMap.toMatrix' (EU.symm.toLinearMap.comp (M.mulVecLin.comp ES.toLinearMap))
  have hcoord (M : Matrix u v 𝕜) (i j : Fin 2×Fin b) :
      coord M i j = EU.symm (M.mulVecLin (ES (Pi.single j 1))) i := by
    change (LinearMap.toMatrix' (EU.symm.toLinearMap.comp (M.mulVecLin.comp ES.toLinearMap))) i j = _
    rw [LinearMap.toMatrix'_apply]
    rfl
  have hES0 (j : Fin b) : ES (Pi.single (0,j) 1) ∈ S := by
    apply (hES _).mp
    intro i
    simp [Prod.mk.injEq]
  have hA0 (i j : Fin b) : coord (P 0) (1,i) (0,j) = 0 := by
    rw [hcoord]
    exact (hEU _).mpr (ha ⟨_, hES0 j, rfl⟩) i
  have hB0 (i : Fin 2×Fin b) (j : Fin b) : coord (P 1) i (0,j) = 0 := by
    rw [hcoord]
    have hz := LinearMap.mem_ker.mp (hbk (hES0 j))
    rw [hz, map_zero]
    rfl
  have hB1 (i : Fin b) (j : Fin 2×Fin b) : coord (P 1) (1,i) j = 0 := by
    rw [hcoord]
    exact (hEU _).mpr (hbr ⟨_,rfl⟩) i
  let A := (coord (P 0)).submatrix (fun i => (0,i)) (fun i => (0,i))
  let B := (coord (P 0)).submatrix (fun i => (0,i)) (fun i => (1,i))
  let D := (coord (P 0)).submatrix (fun i => (1,i)) (fun i => (1,i))
  let F := (coord (P 1)).submatrix (fun i => (0,i)) (fun i => (1,i))
  have hForm (s : Fin 2) : repeatedTwoPencil A B D F s = coord (P s) := by
    ext ⟨i,x⟩ ⟨j,y⟩ : 1
    fin_cases s <;> fin_cases i <;> fin_cases j <;>
      simp [A, B, D, F, repeatedTwoPencil, twoBlocks, Matrix.submatrix_apply, hA0, hB0, hB1]
  let L := LinearMap.toMatrix' EU.toLinearMap
  let R := LinearMap.toMatrix' ES.symm.toLinearMap
  refine ⟨L, R, A, B, D, F, fun s => ?_⟩
  rw [hForm]
  dsimp only [L, R, coord]
  rw [← LinearMap.toMatrix'_comp, ← LinearMap.toMatrix'_comp]
  have hcomp : (EU.toLinearMap.comp
      (EU.symm.toLinearMap.comp ((P s).mulVecLin.comp ES.toLinearMap))).comp
      ES.symm.toLinearMap = (P s).mulVecLin := by
    ext x i
    simp
  rw [hcomp]
  exact LinearMap.toMatrix'_toLin' (P s)


end AdaptedTwoFlags

section DoubleRootAssembly

open Matrix LinearMap Module
variable {𝕜 : Type*} [Field 𝕜]

/-- A critical pencil with the normalized second slice belongs to the network if the
double-root power divisibilities hold. This sufficiency includes rank-deficient pencils and
uses the induced first-slice map, without a matrix-pencil orbit classification. -/
theorem doubleRootNormalizedPencil_mem_network [Infinite 𝕜] {b r d : ℕ} (hr : r ≤ b)
    (hdim : r+d = 2*b) (A : Matrix (Fin r ⊕ Fin d) (Fin r ⊕ Fin d) 𝕜)
    (hdiv : ∀ s : ℕ, 1 ≤ s → s ≤ b →
      ∀ (i j : Fin (2*b-b+s) → Fin r ⊕ Fin d),
        (MvPolynomial.X (R := 𝕜) (0 : Fin 2)) ^ (2*s) ∣
          ((binaryPencil (doubleRootNormalizedPencil A)).submatrix i j).det) :
    doubleRootNormalizedPencil A ∈ network 2 b := by
  classical
  let P := doubleRootNormalizedPencil A
  have hP0 : P 0 = A := by simp [P,doubleRootNormalizedPencil]
  have hP1 : P 1 = fromBlocks (1 : Matrix (Fin r) (Fin r) 𝕜) 0 0 0 := by
    simp [P,doubleRootNormalizedPencil]
  have hc : Fintype.card (Fin r ⊕ Fin d) = 2*b := by simpa using hdim
  have hd : finrank 𝕜 ((Fin r ⊕ Fin d) → 𝕜) = 2*b := by simpa using hc
  have hrB : finrank 𝕜 (range (P 1).mulVecLin) = r := by
    simpa using normalizedSecond_rank _ hP1
  have hrT : finrank 𝕜 (range (twoFlagReductionMap (P 0).mulVecLin (P 1).mulVecLin)) =
      (A.submatrix Sum.inr Sum.inr).rank := by
    rw [twoFlagReductionMap_normalized_rank _ _ hP1, hP0]
  have hbound := doubleRoot_normalized_induced_rank_le hr hdim A hdiv
  obtain ⟨U,S,hU,hS,hbr,hbk,hsa⟩ := exists_two_flags_of_rank (P 0).mulVecLin (P 1).mulVecLin b
    hd hd (by rw [hrB]; exact hr) (by rw [hrB,hrT]; exact hbound)
  obtain ⟨L,R,A',B',D',F',h⟩ := exists_repeatedTwoPencil_factor_of_flags P hc hc U S hU hS hbr hbk hsa
  have he : sandwich L R (repeatedTwoPencil A' B' D' F') = P := funext h
  have hn := sandwich_mem_network L R (repeatedTwoPencil_mem_network A' B' D' F')
  rw [he] at hn
  exact hn


end DoubleRootAssembly

end TriangleTensorNetwork

namespace TriangleTensorNetwork

open Matrix

section PencilNormalization

variable {𝕜 : Type*} [Field 𝕜]
variable {u v i j : Type*} [Fintype u] [Fintype v]

private noncomputable def selectionMatrix {α β : Type*} (f : α → β) : Matrix α β 𝕜 := by
  classical
  exact Matrix.of fun i j => if j = f i then 1 else 0

private theorem selection_sandwich (r : i → u) (c : j → v) (P : Pencil u v 𝕜) :
    sandwich (selectionMatrix r) (selectionMatrix c)ᵀ P = fun s => (P s).submatrix r c := by
  classical
  funext s
  have hl : selectionMatrix r * P s = (P s).submatrix r id := by
    ext x y
    simp [selectionMatrix, Matrix.mul_apply, ite_mul]
  change selectionMatrix r * P s * (selectionMatrix c)ᵀ = (P s).submatrix r c
  rw [hl]
  ext x y
  simp [selectionMatrix, Matrix.mul_apply, mul_ite]

/-- Restricting a pencil to any selected rows and columns preserves network membership. -/
theorem submatrix_mem_network {a b : ℕ} (r : i → u) (c : j → v)
    {P : Pencil u v 𝕜} (hP : P ∈ network a b) : (fun s => (P s).submatrix r c) ∈ network a b := by
  rw [← selection_sandwich r c P]
  exact sandwich_mem_network _ _ hP

/-- Restricting a pencil preserves each specified simultaneous binary divisor. -/
theorem submatrix_pencilDivisor {a b : ℕ} (r : i → u) (c : j → v)
    {P : Pencil u v 𝕜} {D : BinaryPolynomial 𝕜} (hP : PencilDivisor a b D P) :
    PencilDivisor a b D (fun s => (P s).submatrix r c) := by
  rw [← selection_sandwich r c P]
  exact sandwich_pencilDivisor _ _ hP

variable {n : Type*} [Fintype n] [DecidableEq n]

private theorem sandwich_unit_inverse (L R : (Matrix n n 𝕜)ˣ) (P : Pencil n n 𝕜) :
    sandwich (↑L⁻¹ : Matrix n n 𝕜) (↑R⁻¹ : Matrix n n 𝕜) (sandwich (↑L) (↑R) P) = P := by
  funext s
  change L.inv * (L.val * P s * R.val) * R.inv = P s
  calc
    _ = (L.inv * L.val) * P s * (R.val * R.inv) := by
      simp only [mul_assoc]
    _ = P s := by rw [L.inv_val, R.val_inv, one_mul, mul_one]

/-- Simultaneously apply invertible row and column changes and reindex the pencil so its
second slice is the rank-normal block matrix. Both predicates are preserved in both directions. -/
theorem exists_rank_normal_second {a b : ℕ} (P : Pencil n n 𝕜) :
    ∃ Q : Pencil (Fin (P 1).rank ⊕ Fin (Fintype.card n - (P 1).rank))
        (Fin (P 1).rank ⊕ Fin (Fintype.card n - (P 1).rank)) 𝕜,
      Q 1 = fromBlocks 1 0 0 0 ∧
      (Q ∈ network a b ↔ P ∈ network a b) ∧
      (∀ D : BinaryPolynomial 𝕜, PencilDivisor a b D Q ↔ PencilDivisor a b D P) := by
  classical
  obtain ⟨L, R, e, hL, hR, he⟩ := Matrix.exists_rank_normal_form (P 1)
  obtain ⟨l, rfl⟩ := hL
  obtain ⟨r, rfl⟩ := hR
  let T : Pencil n n 𝕜 := sandwich l.val r.val P
  let Q := fun s => (T s).submatrix e.symm e.symm
  have hQ1 : Q 1 = fromBlocks 1 0 0 0 := by
    change (l.val * P 1 * r.val).submatrix e.symm e.symm = _
    rw [he]
    ext x y
    simp [Matrix.submatrix]
  have hT : (fun s => (Q s).submatrix e e) = T := by
    funext s
    ext x y
    simp [Q, Matrix.submatrix]
  have hP := sandwich_unit_inverse l r P
  refine ⟨Q, hQ1, ⟨fun h => ?_, fun h => submatrix_mem_network _ _ (sandwich_mem_network _ _ h)⟩,
    fun D => ⟨fun h => ?_, fun h => submatrix_pencilDivisor _ _ (sandwich_pencilDivisor _ _ h)⟩⟩
  · have H := submatrix_mem_network e e h
    rw [hT] at H
    rw [← hP]
    exact sandwich_mem_network _ _ H
  · have H := submatrix_pencilDivisor e e h
    rw [hT] at H
    rw [← hP]
    exact sandwich_pencilDivisor _ _ H

end PencilNormalization

end TriangleTensorNetwork

namespace TriangleTensorNetwork

open Matrix

section SliceCoordinates

variable {𝕜 : Type*} [Field 𝕜]
variable {u v : Type*} [Fintype u] [Fintype v]

/-- Apply a constant linear change to the two slices. -/
def mixSlices (M : Matrix (Fin 2) (Fin 2) 𝕜) (P : Pencil u v 𝕜) : Pencil u v 𝕜 :=
  fun s => ∑ t, M s t • P t

omit [Fintype u] [Fintype v] in
theorem mixSlices_mul (A B : Matrix (Fin 2) (Fin 2) 𝕜) (P : Pencil u v 𝕜) :
    mixSlices A (mixSlices B P) = mixSlices (A * B) P := by
  funext s
  simp only [mixSlices, Fin.sum_univ_two, Matrix.mul_apply, smul_add, add_smul, smul_smul]
  abel

omit [Fintype u] [Fintype v] in
theorem mixSlices_one (P : Pencil u v 𝕜) : mixSlices 1 P = P := by
  funext s
  fin_cases s <;> simp [mixSlices, Matrix.one_apply]

omit [Fintype u] [Fintype v] in
private theorem contract_mixSlices {a b : ℕ} (M : Matrix (Fin 2) (Fin 2) 𝕜)
    (L : Matrix u (Fin a × Fin b) 𝕜) (R : Matrix (Fin a × Fin b) v 𝕜)
    (K : Pencil (Fin a) (Fin a) 𝕜) : mixSlices M (contract L R K) = contract L R (mixSlices M K) := by
  funext s
  have he : repeatedBlock (b := b) (mixSlices M K s) =
      M s 0 • repeatedBlock (K 0) + M s 1 • repeatedBlock (K 1) := by
    ext i j
    by_cases h : i.2 = j.2 <;> simp [mixSlices, Fin.sum_univ_two, repeatedBlock, h]
  simp only [mixSlices, Fin.sum_univ_two, contract] at he ⊢
  rw [he]
  simp [Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul]

omit [Fintype u] [Fintype v] in
/-- Linear changes on the slice pair preserve both exact contractions and their closure. -/
theorem mixSlices_mem_network (M : Matrix (Fin 2) (Fin 2) 𝕜)
    {a b : ℕ} {P : Pencil u v 𝕜} (hP : P ∈ network a b) : mixSlices M P ∈ network a b := by
  classical
  intro f hf
  let G (x : Coordinate u v) : MvPolynomial (Coordinate u v) 𝕜 :=
    ∑ t, MvPolynomial.C (M x.1 t) * MvPolynomial.X (t, x.2.1, x.2.2)
  let g := MvPolynomial.bind₁ G f
  have he (Q : Pencil u v 𝕜) : MvPolynomial.eval (coordinates Q) g =
      MvPolynomial.eval (coordinates (mixSlices M Q)) f := by
    change MvPolynomial.aeval (coordinates Q) (MvPolynomial.bind₁ G f) = _
    rw [MvPolynomial.aeval_bind₁]
    have hc : (fun i => MvPolynomial.aeval (coordinates Q) (G i)) = coordinates (mixSlices M Q) := by
      funext x
      change MvPolynomial.eval (coordinates Q) (G x) = _
      simp [G, Fin.sum_univ_two, coordinates, mixSlices, smul_eq_mul]
    rw [hc]
    rfl
  refine (he P).symm.trans (hP g (fun Q hQ => (he Q).trans (hf _ ?_)))
  obtain ⟨L, R, K, rfl⟩ := hQ
  exact ⟨L, R, _, (contract_mixSlices M L R K).symm⟩

omit [Fintype u] [Fintype v] in
/-- Invertible slice changes preserve membership in both directions. -/
theorem mixSlices_unit_iff (M : (Matrix (Fin 2) (Fin 2) 𝕜)ˣ)
    {a b : ℕ} {P : Pencil u v 𝕜} : mixSlices M.val P ∈ network a b ↔ P ∈ network a b := by
  refine ⟨fun h => ?_, mixSlices_mem_network M.val⟩
  have H := mixSlices_mem_network M.inv h
  rwa [mixSlices_mul, M.inv_val, mixSlices_one] at H

/-- The substitution on binary forms induced by a linear change on the slices. -/
noncomputable def mixBinary (M : Matrix (Fin 2) (Fin 2) 𝕜) : BinaryPolynomial 𝕜 →ₐ[𝕜] BinaryPolynomial 𝕜 :=
  MvPolynomial.bind₁ (fun t => ∑ s, MvPolynomial.C (M s t) * MvPolynomial.X s)

omit [Fintype u] [Fintype v] in
theorem map_binaryPencil_mix (M : Matrix (Fin 2) (Fin 2) 𝕜) (P : Pencil u v 𝕜) :
    (binaryPencil P).map (mixBinary M) = binaryPencil (mixSlices M P) := by
  ext i j
  simp only [binaryPencil, mixBinary, mixSlices, Matrix.map_apply, Matrix.add_apply, Matrix.smul_apply,
    smul_eq_mul, map_add, map_mul, MvPolynomial.bind₁_X_right, MvPolynomial.bind₁_C_right,
    Fin.sum_univ_two]
  ring_nf

omit [Fintype u] [Fintype v] in
theorem mixSlices_pencilDivisor (M : Matrix (Fin 2) (Fin 2) 𝕜)
    {a b : ℕ} {P : Pencil u v 𝕜} {Q : BinaryPolynomial 𝕜} (h : PencilDivisor a b Q P) :
    PencilDivisor a b (mixBinary M Q) (mixSlices M P) := by
  intro s hs hb r c
  have H := map_dvd (mixBinary M).toRingHom (h s hs hb r c)
  rw [map_pow, RingHom.map_det, RingHom.mapMatrix_apply, ← Matrix.submatrix_map] at H
  change (mixBinary M Q) ^ s ∣ (((binaryPencil P).map (mixBinary M)).submatrix r c).det at H
  rwa [map_binaryPencil_mix] at H

omit [Fintype u] [Fintype v] in
private theorem mixBinary_linear (M : Matrix (Fin 2) (Fin 2) 𝕜) (α β : 𝕜) :
    mixBinary M (MvPolynomial.C α * MvPolynomial.X 0 + MvPolynomial.C β * MvPolynomial.X 1) =
      MvPolynomial.C (M 0 0 * α + M 0 1 * β) * MvPolynomial.X 0 +
        MvPolynomial.C (M 1 0 * α + M 1 1 * β) * MvPolynomial.X 1 := by
  simp only [mixBinary, map_add, map_mul, MvPolynomial.bind₁_X_right, MvPolynomial.bind₁_C_right,
    Fin.sum_univ_two]
  ring_nf

omit [Fintype u] [Fintype v] in
theorem exists_sliceChange_linear_to_X (α β : 𝕜) (h : α ≠ 0 ∨ β ≠ 0) :
    ∃ M : (Matrix (Fin 2) (Fin 2) 𝕜)ˣ,
      mixBinary M.val (MvPolynomial.C α * MvPolynomial.X 0 + MvPolynomial.C β * MvPolynomial.X 1) =
        MvPolynomial.X 0 := by
  classical
  by_cases hα : α = 0
  · have hβ := h.resolve_left (fun hn => hn hα)
    let A : Matrix (Fin 2) (Fin 2) 𝕜 := !![0, β⁻¹; -β, 0]
    have hA : A.det = 1 := by rw [Matrix.det_fin_two]; simp [A, hβ]
    obtain ⟨M, hM⟩ := (Matrix.isUnit_iff_isUnit_det A).mpr (by simp [hA])
    refine ⟨M, ?_⟩
    rw [hM, mixBinary_linear]
    simp [A, hα, hβ]
  · let A : Matrix (Fin 2) (Fin 2) 𝕜 := !![α⁻¹, 0; -β, α]
    have hA : A.det = 1 := by rw [Matrix.det_fin_two]; simp [A, hα]
    obtain ⟨M, hM⟩ := (Matrix.isUnit_iff_isUnit_det A).mpr (by simp [hA])
    refine ⟨M, ?_⟩
    rw [hM, mixBinary_linear]
    simp [A, hα, mul_comm β α]

omit [Fintype u] [Fintype v] in
/-- A divisor supported at one projective point can be normalized to a power of the first variable. -/
theorem exists_sliceChange_purePower {a b : ℕ} {P : Pencil u v 𝕜} (c α β : 𝕜)
    (h : α ≠ 0 ∨ β ≠ 0)
    (hd : PencilDivisor a b
      (MvPolynomial.C c * (MvPolynomial.C α * MvPolynomial.X 0 + MvPolynomial.C β * MvPolynomial.X 1) ^ a) P) :
    ∃ M : (Matrix (Fin 2) (Fin 2) 𝕜)ˣ,
      PencilDivisor a b ((MvPolynomial.X 0 : BinaryPolynomial 𝕜) ^ a) (mixSlices M.val P) := by
  obtain ⟨M, hM⟩ := exists_sliceChange_linear_to_X α β h
  refine ⟨M, fun s hs₁ hs₂ r col => ?_⟩
  have H := mixSlices_pencilDivisor M.val hd s hs₁ hs₂ r col
  rw [map_mul, map_pow, hM, mul_pow] at H
  exact (show ((MvPolynomial.X 0 : BinaryPolynomial 𝕜) ^ a) ^ s ∣
    (mixBinary M.val (MvPolynomial.C c)) ^ s * ((MvPolynomial.X 0 : BinaryPolynomial 𝕜) ^ a) ^ s from
      ⟨(mixBinary M.val (MvPolynomial.C c)) ^ s, mul_comm _ _⟩).trans H

end SliceCoordinates

end TriangleTensorNetwork

namespace TriangleTensorNetwork

section BinaryQuadraticDichotomy

open MvPolynomial

variable {𝕜 : Type*} [Field 𝕜]

private theorem binaryQuadratic_expansion (Q : MvPolynomial (Fin 2) 𝕜)
    (hQ : Q.IsHomogeneous 2) : ∃ a b c : 𝕜,
      Q = C a * X 0 ^ 2 + C b * X 0 * X 1 + C c * X 1 ^ 2 := by
  classical
  let x : Fin 2 →₀ ℕ := Finsupp.single 0 2
  let y : Fin 2 →₀ ℕ := Finsupp.single 0 1 + Finsupp.single 1 1
  let z : Fin 2 →₀ ℕ := Finsupp.single 1 2
  have hx : x.degree = 2 := by simp [x]
  have hy : y.degree = 2 := by simp [y]
  have hz : z.degree = 2 := by simp [z]
  have hxy : x ≠ y := by
    intro h
    have H := congrArg (fun f : Fin 2 →₀ ℕ => f 0) h
    norm_num [x, y, Finsupp.single_apply] at H
  have hxz : x ≠ z := by
    intro h
    have H := congrArg (fun f : Fin 2 →₀ ℕ => f 0) h
    norm_num [x, z, Finsupp.single_apply] at H
  have hyz : y ≠ z := by
    intro h
    have H := congrArg (fun f : Fin 2 →₀ ℕ => f 0) h
    norm_num [y, z, Finsupp.single_apply] at H
  let a := coeff x Q
  let b := coeff y Q
  let c := coeff z Q
  refine ⟨a, b, c, ?_⟩
  have hsum : Q = monomial x a + monomial y b + monomial z c := by
    apply MvPolynomial.ext
    intro m
    by_cases hm : m.degree = 2
    · have htotal : m 0 + m 1 = 2 := by
        simpa [Finsupp.degree_eq_sum, Fin.sum_univ_two] using hm
      rcases (show (m 0 = 2 ∧ m 1 = 0) ∨ (m 0 = 1 ∧ m 1 = 1) ∨
                     (m 0 = 0 ∧ m 1 = 2) from by omega) with hm | hm | hm
      · have hmx : m = x := by
          ext i
          fin_cases i <;> simpa [x, Finsupp.single_apply] using (by first | exact hm.1 | exact hm.2)
        subst m
        simp [coeff_monomial, a, Ne.symm hxy, Ne.symm hxz]
      · have hmy : m = y := by
          ext i
          fin_cases i <;> simpa [y, Finsupp.single_apply] using (by first | exact hm.1 | exact hm.2)
        subst m
        simp [coeff_monomial, b, hxy, Ne.symm hyz]
      · have hmz : m = z := by
          ext i
          fin_cases i <;> simpa [z, Finsupp.single_apply] using (by first | exact hm.1 | exact hm.2)
        subst m
        simp [coeff_monomial, c, hxz, hyz]
    · rw [hQ.coeff_eq_zero hm]
      apply ((isHomogeneous_monomial a hx).add (isHomogeneous_monomial b hy)).add
        (isHomogeneous_monomial c hz) |>.coeff_eq_zero hm |>.symm
  rw [hsum]
  have hmid : C b * X 0 * X 1 = monomial y b := by
    change C b * monomial (Finsupp.single 0 1) 1 * monomial (Finsupp.single 1 1) 1 = _
    rw [C_mul_monomial, monomial_mul, mul_one, mul_one]
  rw [hmid, X_pow_eq_monomial, X_pow_eq_monomial, C_mul_monomial, C_mul_monomial,
    mul_one, mul_one]

/-- A nonzero homogeneous binary quadratic over an algebraically closed field
of characteristic zero has two independent zeros or is a scalar times a linear square. -/
theorem binaryQuadratic_distinct_zeros_or_square [IsAlgClosed 𝕜] [CharZero 𝕜]
    (Q : MvPolynomial (Fin 2) 𝕜) (hQ : Q.IsHomogeneous 2) (hQ0 : Q ≠ 0) :
    (∃ l r : Fin 2 → 𝕜, l 0 * r 1 - l 1 * r 0 ≠ 0 ∧ eval l Q = 0 ∧ eval r Q = 0) ∨
      ∃ c α β : 𝕜, c ≠ 0 ∧ (α ≠ 0 ∨ β ≠ 0) ∧
        Q = C c * (C α * X 0 + C β * X 1) ^ 2 := by
  classical
  obtain ⟨a, b, c, hForm⟩ := binaryQuadratic_expansion Q hQ
  have hEval (q : Fin 2 → 𝕜) : eval q Q = a * q 0 ^ 2 + b * q 0 * q 1 + c * q 1 ^ 2 := by
    rw [hForm]
    simp only [map_add, map_mul, map_pow, eval_C, eval_X]
  by_cases ha : a = 0
  · by_cases hb : b = 0
    · have hc : c ≠ 0 := by
        intro hc
        exact hQ0 (by simp [hForm, ha, hb, hc])
      right
      exact ⟨c, 0, 1, hc, Or.inr one_ne_zero, by simp [hForm, ha, hb]⟩
    · left
      let l : Fin 2 → 𝕜 := fun k => if k = 0 then 1 else 0
      let r : Fin 2 → 𝕜 := fun k => if k = 0 then -c else b
      refine ⟨l,r,?_,?_,?_⟩
      · simpa [l, r] using hb
      · rw [hEval]; simp [l, ha]
      · rw [hEval]; simp [r, ha]; ring
  · obtain ⟨s, hs⟩ := IsAlgClosed.exists_pow_nat_eq (b ^ 2 - 4*a*c) (by decide : 0 < (2 : ℕ))
    have htwo : (2 : 𝕜) * a ≠ 0 := mul_ne_zero (by norm_num) ha
    have hfour : (4 : 𝕜) * a ≠ 0 := mul_ne_zero (by norm_num) ha
    by_cases hS : s = 0
    · have hDisc : b ^ 2 - 4*a*c = 0 := by simpa [hS] using hs.symm
      right
      refine ⟨(4*a)⁻¹, 2*a, b, inv_ne_zero hfour, Or.inl htwo, ?_⟩
      apply MvPolynomial.funext
      intro q
      rw [hEval]
      simp only [map_mul, map_add, map_pow, eval_C, eval_X]
      have H : (2*a*q 0 + b*q 1)^2 =
          (4*a)*(a*q 0^2 + b*q 0*q 1 + c*q 1^2) + (b^2-4*a*c)*q 1^2 := by ring
      rw [H, hDisc, zero_mul, add_zero, ← mul_assoc, inv_mul_cancel₀ hfour, one_mul]
    · left
      let l : Fin 2 → 𝕜 := fun k => if k = 0 then -b+s else 2*a
      let r : Fin 2 → 𝕜 := fun k => if k = 0 then -b+(-s) else 2*a
      have hRoot (t : 𝕜) (ht : t^2 = b^2 - 4*a*c) :
          a*(-b+t)^2 + b*(-b+t)*(2*a) + c*(2*a)^2 = 0 := by
        calc
          _ = a*(t^2 - (b^2 - 4*a*c)) := by ring
          _ = 0 := by rw [ht, sub_self, mul_zero]
      refine ⟨l,r,?_,?_,?_⟩
      · have heq : l 0 * r 1 - l 1 * r 0 = (4*a)*s := by
          simp [l, r]
          ring
        rw [heq]
        exact mul_ne_zero hfour hS
      · rw [hEval]; simpa [l] using hRoot s hs
      · rw [hEval]; simpa [r] using hRoot (-s) (by simpa using hs)

end BinaryQuadraticDichotomy

end TriangleTensorNetwork

namespace TriangleTensorNetwork

open Matrix

section FixedDoubleRoot

open Matrix
variable {𝕜 n : Type*} [Field 𝕜] [Fintype n]

/-- For the critical square size, a double-root witness in fixed coordinates yields
network membership even if both slices and the pencil are singular. -/
theorem critical_mem_network_two_of_fixed_double_root [Infinite 𝕜] {b : ℕ}
    (hb : 0 < b) (hn : Fintype.card n = 2*b) (P : Pencil n n 𝕜)
    (hQ : PencilDivisor 2 b ((MvPolynomial.X (R := 𝕜) (0 : Fin 2)) ^ 2) P) :
    P ∈ network 2 b := by
  classical
  let Q : BinaryPolynomial 𝕜 := (MvPolynomial.X (0 : Fin 2)) ^ 2
  let l : Fin 2 → 𝕜 := fun j => if j = 0 then 0 else 1
  have hl : MvPolynomial.eval l Q = 0 := by simp [Q,l]
  have hm : ∀ (i j : Fin (b+1) → n), Q ∣ ((binaryPencil P).submatrix i j).det := by
    intro i j
    let e := finCongr (show 2*b-b+1 = b+1 by omega)
    have h := hQ 1 le_rfl hb (i ∘ e) (j ∘ e)
    change Q ^ 1 ∣ (((binaryPencil P).submatrix i j).submatrix e e).det at h
    simpa only [pow_one, Matrix.det_submatrix_equiv_self] using h
  have hB : (P 1).rank ≤ b := by
    have h := evaluatePencil_rank_of_minor_dvd P l Q hl hm
    simpa [l,evaluatePencil] using h
  obtain ⟨T,hT1,hmem,htransport⟩ := exists_rank_normal_second (a := 2) (b := b) P
  have hd : (P 1).rank + (Fintype.card n - (P 1).rank) = 2*b := by
    rw [Nat.add_sub_of_le (P 1).rank_le_card_width, hn]
  have hT : doubleRootNormalizedPencil (T 0) = T := by
    funext s
    fin_cases s <;> simp [doubleRootNormalizedPencil,hT1]
  apply hmem.mp
  rw [← hT]
  apply doubleRootNormalizedPencil_mem_network hB hd (T 0)
  intro s hs hs' i j
  rw [pow_mul,hT]
  exact (htransport Q).mpr hQ s hs hs' i j


end FixedDoubleRoot


section RegularSquarefreePencils

open Matrix

variable {𝕜 : Type*} [Field 𝕜]

/-- A normalized critical pencil with `a` distinct eigenspaces of dimension at least
`b` is an exact contraction. No choice of Jordan form is needed. -/
theorem exactNetwork_of_distinct_eigenspaces {a b : ℕ}
    (P : Pencil (Fin (a * b)) (Fin (a * b)) 𝕜) (hP : P 0 = 1)
    (roots : Fin a → 𝕜) (hRoots : Function.Injective roots)
    (hdim : ∀ i, b ≤ Module.finrank 𝕜 (Module.End.eigenspace (P 1).toLin' (roots i))) :
    P ∈ exactNetwork a b := by
  classical
  let V := Fin (a * b) → 𝕜
  let f : Module.End 𝕜 V := (P 1).toLin'
  let E (i : Fin a) := f.eigenspace (roots i)
  let T (i : Fin a) := Module.finBasis 𝕜 (E i)
  let v (i : Fin a) (j : Fin b) : V := (T i (Fin.castLE (hdim i) j)).1
  have hiv (i : Fin a) : LinearIndependent 𝕜 (v i) := by
    have hT := (T i).linearIndependent.comp (Fin.castLE (hdim i)) (Fin.castLE_injective _)
    exact hT.map' (E i).subtype (LinearMap.ker_eq_bot.mpr Subtype.val_injective)
  have hsp (i : Fin a) : Submodule.span 𝕜 (Set.range (v i)) ≤ E i :=
    Submodule.span_le.mpr (by rintro _ ⟨j, rfl⟩; exact (T i (Fin.castLE (hdim i) j)).2)
  have hind : iSupIndep E := f.eigenspaces_iSupIndep.comp hRoots
  have hSigma : LinearIndependent 𝕜 (fun p : Σ _ : Fin a, Fin b => v p.1 p.2) := by
    apply linearIndependent_iUnion_finite hiv
    intro i s _ his
    refine (iSupIndep_def.mp hind i).mono (hsp i) ?_
    exact iSup₂_le (fun j hj => (hsp j).trans
      (le_iSup₂ (f := fun j (_ : j ≠ i) => E j) j (fun h => his (h ▸ hj))))
  let w (i : Fin a × Fin b) := v i.1 i.2
  have hw : LinearIndependent 𝕜 w :=
    hSigma.comp (Equiv.sigmaEquivProd (Fin a) (Fin b)).symm
      (Equiv.sigmaEquivProd (Fin a) (Fin b)).symm.injective
  have hcard : Fintype.card (Fin a × Fin b) = Module.finrank 𝕜 V := by simp [V]
  let e := basisOfLinearIndependentOfCardEqFinrank' w hw hcard
  let e₀ := Pi.basisFun 𝕜 (Fin (a * b))
  have he (i : Fin a × Fin b) : e i = w i :=
    congrFun (coe_basisOfLinearIndependentOfCardEqFinrank' w hw hcard) i
  have heig (i : Fin a × Fin b) : f (e i) = roots i.1 • e i := by
    rw [he]
    exact Module.End.mem_eigenspace_iff.mp (T i.1 (Fin.castLE (hdim i.1) i.2)).2
  have hd : LinearMap.toMatrix e e f = Matrix.diagonal (fun i : Fin a × Fin b => roots i.1) := by
    ext i j
    rw [LinearMap.toMatrix_apply, heig, map_smul, Module.Basis.repr_self]
    by_cases h : i = j
    · subst j
      simp
    · simp [h]
  have hrep (d : Fin a → 𝕜) : repeatedBlock (b := b) (.diagonal d) =
      .diagonal (fun i : Fin a × Fin b => d i.1) := by
    ext i j
    by_cases h : i = j
    · subst j
      simp [repeatedBlock]
    · rw [Matrix.diagonal_apply_ne _ h]
      by_cases hs : i.2 = j.2
      · have hf : i.1 ≠ j.1 := fun hf => h (Prod.ext hf hs)
        simp [repeatedBlock, hs, Matrix.diagonal_apply_ne _ hf]
      · simp [repeatedBlock, hs]
  have hrepOne : repeatedBlock (b := b) (1 : Matrix (Fin a) (Fin a) 𝕜) = 1 := by
    simpa only [Matrix.diagonal_one] using hrep (fun _ => 1)
  let K : Pencil (Fin a) (Fin a) 𝕜 := fun s => if s = 0 then 1 else .diagonal roots
  refine ⟨e₀.toMatrix e, e.toMatrix e₀, K, ?_⟩
  funext s
  fin_cases s
  · change e₀.toMatrix e * repeatedBlock (b := b) (1 : Matrix (Fin a) (Fin a) 𝕜) * e.toMatrix e₀ = P 0
    rw [hrepOne, Matrix.mul_one, hP, Module.Basis.toMatrix_mul_toMatrix_flip]
  · change e₀.toMatrix e * repeatedBlock (b := b) (.diagonal roots) * e.toMatrix e₀ = P 1
    rw [hrep, ← hd, basis_toMatrix_mul_linearMap_toMatrix_mul_basis_toMatrix]
    change LinearMap.toMatrix (Pi.basisFun 𝕜 _) (Pi.basisFun 𝕜 _) (Matrix.toLin' (P 1)) = P 1
    rw [← Matrix.toLin_eq_toLin', LinearMap.toMatrix_toLin]

/-- On the normalized critical slice, the first divisibility test suffices when
its witness has `a` distinct roots at `(-λ,1)`. -/
theorem exactNetwork_of_distinct_divisor_roots {a b : ℕ}
    (P : Pencil (Fin (a * b)) (Fin (a * b)) 𝕜) (hP : P 0 = 1)
    (roots : Fin a → 𝕜) (hRoots : Function.Injective roots)
    (Q : BinaryPolynomial 𝕜)
    (hroot : ∀ i, MvPolynomial.eval (fun j : Fin 2 => if j = 0 then -(roots i) else 1) Q = 0)
    (hminor : ∀ (r c : Fin (a * b - b + 1) → Fin (a * b)),
      Q ∣ ((binaryPencil P).submatrix r c).det) : P ∈ exactNetwork a b := by
  classical
  apply exactNetwork_of_distinct_eigenspaces P hP roots hRoots
  intro i
  let n := a * b
  let p : Fin 2 → 𝕜 := fun j => if j = 0 then -(roots i) else 1
  let B := P 1 - roots i • (1 : Matrix (Fin n) (Fin n) 𝕜)
  have hm : (binaryPencil P).map (MvPolynomial.eval p) = B := by
    ext r c
    simp [binaryPencil, B, p, hP, Matrix.smul_apply, smul_eq_mul, sub_eq_add_neg, add_comm]
  have hrank : B.rank ≤ n - b := by
    apply (rank_le_iff_all_minors_eq_zero B _).mpr
    intro r c
    obtain ⟨F, hF⟩ := hminor r c
    have hz := congrArg (MvPolynomial.eval p) hF
    rw [map_mul, hroot i, zero_mul, RingHom.map_det] at hz
    change (((binaryPencil P).map (MvPolynomial.eval p)).submatrix r c).det = 0 at hz
    rwa [hm] at hz
  have hB : B.toLin' = (P 1).toLin' - roots i • (1 : Module.End 𝕜 (Fin n → 𝕜)) := by
    apply LinearMap.ext
    intro z
    funext j
    change (B *ᵥ z) j = ((P 1) *ᵥ z) j - (roots i • z) j
    simp [B, Matrix.sub_mulVec, Matrix.smul_mulVec]
  have hk : Module.End.eigenspace (P 1).toLin' (roots i) = LinearMap.ker B.toLin' := by
    rw [Module.End.eigenspace_def, hB]
  have hnull := LinearMap.finrank_range_add_finrank_ker B.toLin'
  have heq : Module.finrank 𝕜 (LinearMap.range B.toLin') = B.rank := by
    rw [Matrix.toLin'_apply', Matrix.rank]
  rw [heq, ← hk, Module.finrank_fintype_fun_eq_card, Fintype.card_fin] at hnull
  have hb : b ≤ n := by
    have ha := Nat.zero_lt_of_lt i.isLt
    simpa [n] using Nat.mul_le_mul_right b (Nat.succ_le_of_lt ha)
  omega

/-- Invertible first-slice version of the distinct-root sufficiency criterion. -/
theorem exactNetwork_of_unit_first_slice_distinct_roots {a b : ℕ}
    (P : Pencil (Fin (a * b)) (Fin (a * b)) 𝕜) (hP : IsUnit (P 0).det)
    (roots : Fin a → 𝕜) (hRoots : Function.Injective roots)
    (Q : BinaryPolynomial 𝕜)
    (hroot : ∀ i, MvPolynomial.eval (fun j : Fin 2 => if j = 0 then -(roots i) else 1) Q = 0)
    (hminor : ∀ (r c : Fin (a * b - b + 1) → Fin (a * b)),
      Q ∣ ((binaryPencil P).submatrix r c).det) : P ∈ exactNetwork a b := by
  classical
  let E := (P 0)⁻¹
  let P' : Pencil (Fin (a * b)) (Fin (a * b)) 𝕜 := fun s => E * P s
  have hP' : P' 0 = 1 := Matrix.nonsing_inv_mul (P 0) hP
  have hBinary : binaryPencil P' = E.map MvPolynomial.C * binaryPencil P := by
    have h := binaryPencil_factors P' E (1 : Matrix (Fin (a * b)) (Fin (a * b)) 𝕜)
      P (fun s => by simp [P'])
    have hmap : (1 : Matrix (Fin (a * b)) (Fin (a * b)) 𝕜).map
        (MvPolynomial.C (σ := Fin 2)) = 1 := Matrix.map_one _ (map_zero _) (map_one _)
    rwa [hmap, Matrix.mul_one] at h
  have hminor' (r c : Fin (a * b - b + 1) → Fin (a * b)) :
      Q ∣ ((binaryPencil P').submatrix r c).det := by
    rw [hBinary]
    exact minor_dvd_mul_left Q _ _ hminor r c
  obtain ⟨L, R, K, hK⟩ := exactNetwork_of_distinct_divisor_roots P' hP' roots hRoots Q hroot hminor'
  refine ⟨P 0 * L, R, K, ?_⟩
  funext s
  calc
    contract (P 0 * L) R K s = P 0 * contract L R K s := by simp [contract, Matrix.mul_assoc]
    _ = P 0 * (E * P s) := by rw [hK]
    _ = P s := by rw [← Matrix.mul_assoc, Matrix.mul_nonsing_inv _ hP, Matrix.one_mul]

end RegularSquarefreePencils

end TriangleTensorNetwork

namespace TriangleTensorNetwork

section VerifiedNetworkEndpoints

variable {𝕜 : Type*} [Field 𝕜] [IsAlgClosed 𝕜]
variable {u v : Type*} [Fintype u] [Fintype v]

/-- The flattening and simultaneous divisor tests characterize the outer-bond-one network. -/
theorem network_outer_one_iff {b : ℕ} (hb : 0 < b) (P : Pencil u v 𝕜) :
    P ∈ network 1 b ↔ (horizontal P).rank ≤ b ∧ (vertical P).rank ≤ b ∧ HasBinaryDivisor 1 b P := by
  constructor
  · intro hp
    obtain ⟨h, v⟩ := flattening_ranks hp
    exact ⟨by simpa using h, by simpa using v, network_hasBinaryDivisor (by decide) hp⟩
  · rintro ⟨h, v, hd⟩
    exact network_of_outer_one_divisor_and_ranks hb h v hd

variable [CharZero 𝕜] [Infinite 𝕜]

/-- The divisor criterion is sufficient at outer bond dimension two, including repeated
roots and singular pencils in arbitrary local dimensions. -/
theorem network_of_outer_two_divisor_and_ranks {b : ℕ} (hb : 0 < b) {P : Pencil u v 𝕜}
    (hh : (horizontal P).rank ≤ 2*b) (hv : (vertical P).rank ≤ 2*b)
    (hP : HasBinaryDivisor 2 b P) : P ∈ network 2 b := by
  obtain ⟨Q, hQ, hhom, hd⟩ := hP
  rcases binaryQuadratic_distinct_zeros_or_square Q hhom hQ with h | h
  · obtain ⟨l, r, hind, hl, hr⟩ := h
    exact exactNetwork_subset_network 2 b (exactNetwork_two_of_divisor_with_distinct_zeros hb P Q l r hind hl hr hd)
  · obtain ⟨c, α, β, _, hαβ, rfl⟩ := h
    obtain ⟨L, R, E, J, hsplit⟩ := exists_critical_sandwich (a := 2) hh hv
    obtain ⟨M, hM⟩ := exists_sliceChange_purePower c α β hαβ (sandwich_pencilDivisor E J hd)
    have hN : sandwich E J P ∈ network 2 b :=
      mixSlices_unit_iff M |>.mp (critical_mem_network_two_of_fixed_double_root hb (by simp) _ hM)
    rw [← hsplit]
    exact sandwich_mem_network L R hN

/-- Complete divisor and flattening criterion at outer bond dimension two. -/
theorem network_outer_two_iff {b : ℕ} (hb : 0 < b) (P : Pencil u v 𝕜) :
    P ∈ network 2 b ↔ (horizontal P).rank ≤ 2*b ∧ (vertical P).rank ≤ 2*b ∧ HasBinaryDivisor 2 b P := by
  constructor
  · intro hp
    exact ⟨(flattening_ranks hp).1, (flattening_ranks hp).2, network_hasBinaryDivisor (by decide) hp⟩
  · rintro ⟨h, v, hd⟩
    exact network_of_outer_two_divisor_and_ranks hb h v hd

/-- The specified coefficient-only equations define the entire outer-bond-two network. -/
theorem network_outer_two_iff_exact_equations {b : ℕ} (hb : 0 < b) (P : Pencil u v 𝕜) :
    P ∈ network 2 b ↔
      (∀ (r : Fin (2*b + 1) → u) (c : Fin (2*b + 1) → Fin 2 × v),
        MvPolynomial.eval (coordinates P) (horizontalEquation r c) = 0) ∧
      (∀ (r : Fin (2*b + 1) → Fin 2 × u) (c : Fin (2*b + 1) → v),
        MvPolynomial.eval (coordinates P) (verticalEquation r c) = 0) ∧
      (∀ r c, MvPolynomial.eval (coordinates P)
        (macaulayEquation (divisorEquationDegree 2 b) (divisorEliminationDegree 2 b) (divisorEquation 2 b) r c) = 0) := by
  constructor
  · exact network_satisfies_exact_equations (by decide) hb
  · rintro ⟨hh, hv, hm⟩
    apply (network_outer_two_iff hb P).mpr
    exact ⟨(rank_le_iff_all_minors_eq_zero _ _).mpr (fun r c => (eval_horizontalEquation r c P).symm.trans (hh r c)),
      (rank_le_iff_all_minors_eq_zero _ _).mpr (fun r c => (eval_verticalEquation r c P).symm.trans (hv r c)),
      (hasBinaryDivisor_iff_exact_macaulay_equations (by decide) hb P).mpr hm⟩

end VerifiedNetworkEndpoints

end TriangleTensorNetwork
