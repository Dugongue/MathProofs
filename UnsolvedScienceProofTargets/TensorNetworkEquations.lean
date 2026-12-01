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
import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.Data.Nat.Find
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.DirectSum.Module
import Mathlib.Algebra.Polynomial.RingDivision
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Matrix.Block
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Eigenspace.Pi
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
import Mathlib.Tactic.Tauto
import Mathlib.LinearAlgebra.Dimension.OrzechProperty
import Mathlib.Data.Matrix.ColumnRowPartitioned
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
import Mathlib.Data.Fin.Rev
import Mathlib.Order.WithBot
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.Fintype.Card
import Mathlib.LinearAlgebra.Matrix.Nonsingular
import Mathlib.LinearAlgebra.Basis.Prod
import Mathlib.LinearAlgebra.Prod
import Mathlib.RingTheory.PowerSeries.Basic

/-!
The equal-outer-bond, two-slice triangle tensor network.

The affine Zariski closure of the contractions has an exact finite equation system
from polynomial substitution. The flattening and binary-divisor constraints are
proved on the whole closure. The binary-divisor locus has homogeneous Macaulay
equations at the stated effective degree. The flattening and divisor criterion
is an equivalence when the outer bond dimension is one or two, or the middle
bond dimension is one. The theorems `network_iff_flattening_ranks_and_binary_divisor`
and `network_iff_exact_equations` give the criterion and its effective equations
in all positive bond dimensions, including singular pencils.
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

section

namespace TriangleTensorNetwork

open Matrix Polynomial

section RegularAdjugate

variable {𝕜 : Type*} [Field 𝕜]

/-- Affine chart with the second binary coordinate equal to one. -/
noncomputable def affineBinary : BinaryPolynomial 𝕜 →+* Polynomial 𝕜 :=
  MvPolynomial.eval₂Hom Polynomial.C (fun i : Fin 2 => if i = 0 then Polynomial.X else 1)

private theorem binaryPencil_affine_charmatrix {n : ℕ} (P : Pencil (Fin n) (Fin n) 𝕜)
    (h0 : P 0 = 1) : (binaryPencil P).map affineBinary = (-P 1).charmatrix := by
  ext1 i j
  by_cases h : i = j
  · subst j
    simp [binaryPencil, h0, affineBinary, Matrix.charmatrix_apply_eq, smul_eq_mul]
  · simp [binaryPencil, h0, affineBinary, Matrix.one_apply_ne h, h, smul_eq_mul]

private theorem binary_det_ne_zero {n : ℕ} (P : Pencil (Fin n) (Fin n) 𝕜) (h0 : P 0 = 1) :
    (binaryPencil P).det ≠ 0 := by
  intro h
  have hmap := congrArg (affineBinary (𝕜 := 𝕜)) h
  rw [RingHom.map_det, RingHom.mapMatrix_apply, binaryPencil_affine_charmatrix P h0, map_zero] at hmap
  exact (Matrix.charpoly_monic (-P 1)).ne_zero hmap

private theorem homogeneous_eq_constant_mul_of_dvd {A B : BinaryPolynomial 𝕜} {d : ℕ}
    (hA : A ≠ 0) (hB : B ≠ 0) (hAd : A.IsHomogeneous d) (hBd : B.IsHomogeneous d)
    (hd : A ∣ B) : ∃ c : 𝕜, B = MvPolynomial.C c * A := by
  obtain ⟨V, hV⟩ := hd
  have hV0 : V ≠ 0 := fun h => hB (by rw [hV, h, mul_zero])
  have hDegree : B.totalDegree = A.totalDegree + V.totalDegree := by
    rw [hV, MvPolynomial.totalDegree_mul_of_isDomain hA hV0]
  rw [hAd.totalDegree hA, hBd.totalDegree hB] at hDegree
  have hv : V.totalDegree = 0 := by omega
  refine ⟨V.coeff 0, hV.trans ?_⟩
  rw [mul_comm]
  exact congrArg (fun f => f * A) (MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp hv)

private theorem dvd_adjugate_of_all_minors {R : Type*} [CommRing R] {n : ℕ}
    (A : Matrix (Fin (n+1)) (Fin (n+1)) R) (p : R)
    (h : ∀ i j : Fin n → Fin (n+1), p ∣ (A.submatrix i j).det) :
    ∀ i j, p ∣ A.adjugate i j := by
  intro i j
  rw [Matrix.adjugate_fin_succ_eq_det_submatrix]
  exact dvd_mul_of_dvd_right (h j.succAbove i.succAbove) _

private theorem normalize_monic_power {p : Polynomial 𝕜} {c : 𝕜} {b a n : ℕ}
    (hp : p ≠ 0) (hb : 0 < b) (hn : n = a*b) (T : Matrix (Fin n) (Fin n) 𝕜)
    (he : T.charpoly = Polynomial.C c * p^b) :
    ∃ q : Polynomial 𝕜, q.Monic ∧ q.natDegree = a ∧ T.charpoly = q^b ∧ q = Polynomial.C p.leadingCoeff⁻¹ * p := by
  let l := p.leadingCoeff
  have hl : l ≠ 0 := Polynomial.leadingCoeff_ne_zero.mpr hp
  have hc : c ≠ 0 := fun h => (Matrix.charpoly_monic T).ne_zero (by simp [he, h])
  have hd := congrArg Polynomial.natDegree he
  rw [Matrix.charpoly_natDegree_eq_dim, Fintype.card_fin, Polynomial.natDegree_C_mul hc,
    Polynomial.natDegree_pow] at hd
  have hdeg : p.natDegree = a := by
    apply Nat.eq_of_mul_eq_mul_right hb
    simpa [Nat.mul_comm, hn] using hd.symm
  have hlead := congrArg Polynomial.leadingCoeff he
  rw [(Matrix.charpoly_monic T).leadingCoeff, Polynomial.leadingCoeff_mul, Polynomial.leadingCoeff_C,
    Polynomial.leadingCoeff_pow] at hlead
  let q := Polynomial.C l⁻¹ * p
  have hq : q.Monic := by
    change q.leadingCoeff = 1
    simp [q, l, hl]
  refine ⟨q, hq, (Polynomial.natDegree_C_mul (inv_ne_zero hl)).trans hdeg, ?_, rfl⟩
  have hsc : l⁻¹ ^ b = c := by
    apply mul_right_cancel₀ (pow_ne_zero b hl)
    rw [← mul_pow, inv_mul_cancel₀ hl, one_pow]
    exact hlead
  rw [he, show q = Polynomial.C l⁻¹ * p from rfl, mul_pow, ← Polynomial.C_pow, hsc]

private theorem annihilation_of_characteristic_matrix_factor {n : ℕ}
    (T : Matrix (Fin n) (Fin n) 𝕜) (p : Polynomial 𝕜)
    (B : Matrix (Fin n) (Fin n) (Polynomial 𝕜))
    (h : p • (1 : Matrix (Fin n) (Fin n) (Polynomial 𝕜)) = B * T.charmatrix) :
    Polynomial.aeval T p = 0 := by
  apply_fun matPolyEquiv at h
  simp only [map_mul, Matrix.matPolyEquiv_charmatrix] at h
  apply_fun fun q => Polynomial.eval T q at h
  rw [Polynomial.eval_mul_X_sub_C, matPolyEquiv_smul_one, Polynomial.eval_map] at h
  exact h

/-- On the normalized regular chart the exact minor powers produce a monic annihilating
polynomial of degree `a` whose `b`-th power is the characteristic polynomial. -/
theorem regular_divisor_monic_annihilator {a b : ℕ} (ha : 0 < a) (hb : 1 < b)
    (P : Pencil (Fin (a*b)) (Fin (a*b)) 𝕜) (h0 : P 0 = 1) (hP : HasBinaryDivisor a b P) :
    ∃ q : Polynomial 𝕜, q.Monic ∧ q.natDegree = a ∧ (-P 1).charpoly = q^b ∧
      Polynomial.aeval (-P 1) q = 0 := by
  classical
  obtain ⟨Q, hQ, hQh, hminor⟩ := hP
  have hab : b ≤ a*b := Nat.le_mul_of_pos_left b ha
  let T := -P 1
  let C₀ := binaryPencil P
  have hsq : a*b-b+b = a*b := Nat.sub_add_cancel hab
  let eb := finCongr hsq
  have hdet : Q^b ∣ C₀.det := by
    simpa only [Matrix.det_submatrix_equiv_self] using hminor b (by omega) le_rfl eb eb
  have hQpow : (Q ^ b).IsHomogeneous (a*b) := by simpa [Nat.mul_comm] using hQh.pow b
  obtain ⟨c, hcharBinary⟩ := homogeneous_eq_constant_mul_of_dvd (pow_ne_zero _ hQ)
    (binary_det_ne_zero P h0) hQpow (homogeneous_binaryPencil_det P) hdet
  let p := affineBinary Q
  have hchar : T.charpoly = Polynomial.C c * p^b := by
    have H := congrArg (affineBinary (𝕜 := 𝕜)) hcharBinary
    change affineBinary C₀.det = _ at H
    rw [RingHom.map_det, RingHom.mapMatrix_apply, binaryPencil_affine_charmatrix P h0,
      map_mul, map_pow] at H
    simpa [affineBinary, p, T, Matrix.charpoly] using H
  have hp : p ≠ 0 := fun h => (Matrix.charpoly_monic T).ne_zero (by simp [hchar, h, ne_of_gt (lt_trans Nat.zero_lt_one hb)])
  have hdivMin (i j : Fin (a*b-1) → Fin (a*b)) :
      p^(b-1) ∣ (T.charmatrix.submatrix i j).det := by
    have hSize : a*b-b+(b-1) = a*b-1 := by omega
    let e := finCongr hSize
    have H := hminor (b-1) (by omega) (by omega) (i ∘ e) (j ∘ e)
    change Q^(b-1) ∣ (((binaryPencil P).submatrix i j).submatrix e e).det at H
    rw [Matrix.det_submatrix_equiv_self] at H
    have H' := map_dvd (affineBinary (𝕜 := 𝕜)) H
    rw [map_pow, RingHom.map_det, RingHom.mapMatrix_apply, ← Matrix.submatrix_map,
      binaryPencil_affine_charmatrix P h0] at H'
    exact H'
  have hadj : ∀ i j, p^(b-1) ∣ T.charmatrix.adjugate i j := by
    have hPositive : 0 < a*b := Nat.mul_pos ha (by omega)
    let n := a*b-1
    have he : a*b = n+1 := by omega
    let e := finCongr he
    let A := T.charmatrix.submatrix e.symm e.symm
    have hm (i j : Fin n → Fin (n+1)) : p^(b-1) ∣ (A.submatrix i j).det :=
      hdivMin (e.symm ∘ i) (e.symm ∘ j)
    have hs := dvd_adjugate_of_all_minors A (p^(b-1)) hm
    intro i j
    have H := hs (e i) (e j)
    change p^(b-1) ∣ (T.charmatrix.submatrix e.symm e.symm).adjugate (e i) (e j) at H
    rwa [Matrix.adjugate_submatrix_equiv_self e.symm, Matrix.submatrix_apply,
      e.symm_apply_apply, e.symm_apply_apply] at H
  choose f hf using hadj
  let B : Matrix (Fin (a*b)) (Fin (a*b)) (Polynomial 𝕜) := Matrix.of f
  have hB : T.charmatrix.adjugate = p^(b-1) • B := by
    ext1 i j
    exact hf i j
  have hfactor : (Polynomial.C c * p) • (1 : Matrix (Fin (a*b)) (Fin (a*b)) (Polynomial 𝕜)) = B * T.charmatrix := by
    have hpower : p^b = p^(b-1) * p := by
      conv_lhs => rw [show b = (b-1)+1 by omega]
      exact pow_succ p (b-1)
    have hside : T.charpoly = p^(b-1) * (Polynomial.C c * p) := by
      rw [hchar, hpower]
      ring
    have H := Matrix.adjugate_mul T.charmatrix
    rw [hB, Matrix.smul_mul, ← Matrix.charpoly, hside, ← smul_smul] at H
    ext1 i j
    have H' := congrArg (fun M : Matrix (Fin (a*b)) (Fin (a*b)) (Polynomial 𝕜) => M i j) H
    exact (mul_left_cancel₀ (pow_ne_zero _ hp) H').symm
  have hvan := annihilation_of_characteristic_matrix_factor T (Polynomial.C c * p) B hfactor
  have hpvan : Polynomial.aeval T p = 0 := by
    have hc : c ≠ 0 := fun h => (Matrix.charpoly_monic T).ne_zero (by simp [hchar, h])
    rw [map_mul, Polynomial.aeval_C, ← Algebra.smul_def] at hvan
    exact (smul_eq_zero.mp hvan).resolve_left hc
  obtain ⟨q, hqm, hqd, hqt, hq⟩ := normalize_monic_power hp (by omega) rfl T hchar
  refine ⟨q, hqm, hqd, hqt, ?_⟩
  change Polynomial.aeval T q = 0
  rw [hq, map_mul, hpvan, mul_zero]

end RegularAdjugate

end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

open Matrix MvPolynomial

section RegularNormalization

variable {𝕜 : Type*} [Field 𝕜]

private theorem mixBinary_mul_apply (A B : Matrix (Fin 2) (Fin 2) 𝕜) (q : BinaryPolynomial 𝕜) :
    mixBinary A (mixBinary B q) = mixBinary (A * B) q := by
  have h : (mixBinary A).comp (mixBinary B) = mixBinary (A * B) := by
    apply MvPolynomial.algHom_ext
    intro t
    simp only [AlgHom.comp_apply, mixBinary, bind₁_X_right, bind₁_C_right, map_add, map_mul,
      Fin.sum_univ_two, Matrix.mul_apply]
    ring_nf
  exact DFunLike.congr_fun h q

private theorem mixBinary_one_apply (q : BinaryPolynomial 𝕜) :
    mixBinary (1 : Matrix (Fin 2) (Fin 2) 𝕜) q = q := by
  have h : mixBinary (1 : Matrix (Fin 2) (Fin 2) 𝕜) = AlgHom.id 𝕜 (BinaryPolynomial 𝕜) := by
    apply MvPolynomial.algHom_ext
    intro i
    fin_cases i <;> simp [mixBinary, Matrix.one_apply]
  exact DFunLike.congr_fun h q

private theorem mixBinary_preserves_homogeneous (M : Matrix (Fin 2) (Fin 2) 𝕜) {a : ℕ}
    {q : BinaryPolynomial 𝕜} (h : q.IsHomogeneous a) : (mixBinary M q).IsHomogeneous a := by
  let f (i : Fin 2) : BinaryPolynomial 𝕜 := ∑ j, C (M j i) * X j
  have hf (i : Fin 2) : (f i).IsHomogeneous 1 := by
    apply IsHomogeneous.sum
    intro j _
    exact isHomogeneous_C_mul_X _ _
  change (bind₁ f q).IsHomogeneous a
  rw [q.as_sum, map_sum]
  apply IsHomogeneous.sum
  intro m hm
  rw [bind₁_monomial]
  have hg : (∏ i ∈ m.support, f i ^ m i).IsHomogeneous (∑ i ∈ m.support, m i) := by
    exact IsHomogeneous.prod m.support (fun i => f i ^ m i) (fun i => m i)
      (fun i _ => by simpa using (hf i).pow (m i))
  have ha : m.degree = a := by rw [Finsupp.degree_eq_weight_one]; exact h (mem_support_iff.mp hm)
  simpa only [← Finsupp.degree_apply, ha] using hg.C_mul (coeff m q)

/-- Invertible changes of binary coordinates preserve the whole simultaneous divisor test. -/
theorem mixSlices_hasBinaryDivisor {u v : Type*} {a b : ℕ} (M : (Matrix (Fin 2) (Fin 2) 𝕜)ˣ)
    {P : Pencil u v 𝕜} (hP : HasBinaryDivisor a b P) : HasBinaryDivisor a b (mixSlices M.val P) := by
  obtain ⟨q, hq, hqm, hd⟩ := hP
  refine ⟨mixBinary M.val q, ?_, mixBinary_preserves_homogeneous M.val hqm, mixSlices_pencilDivisor M.val hd⟩
  intro hz
  have H := congrArg (mixBinary M.inv) hz
  rw [mixBinary_mul_apply, M.inv_val, mixBinary_one_apply, map_zero] at H
  exact hq H

theorem exists_slice_basis_first_row (l : Fin 2 → 𝕜) (hl : l ≠ 0) :
    ∃ M : (Matrix (Fin 2) (Fin 2) 𝕜)ˣ, ∀ i, M.val 0 i = l i := by
  classical
  by_cases h : l 0 = 0
  · have h₁ : l 1 ≠ 0 := by
      intro hh
      apply hl
      funext i
      fin_cases i <;> simp [h, hh]
    let A : Matrix (Fin 2) (Fin 2) 𝕜 := !![0,l 1; -(l 1)⁻¹,0]
    have hA : A.det = 1 := by rw [Matrix.det_fin_two]; simp [A, h₁]
    obtain ⟨M, hM⟩ := (Matrix.isUnit_iff_isUnit_det A).mpr (by simp [hA])
    refine ⟨M, fun i => ?_⟩
    rw [hM]
    fin_cases i <;> simp [A, h]
  · let A : Matrix (Fin 2) (Fin 2) 𝕜 := !![l 0,l 1;0,(l 0)⁻¹]
    have hA : A.det = 1 := by rw [Matrix.det_fin_two]; simp [A, h]
    obtain ⟨M, hM⟩ := (Matrix.isUnit_iff_isUnit_det A).mpr (by simp [hA])
    refine ⟨M, fun i => ?_⟩
    rw [hM]
    fin_cases i <;> simp [A]

theorem eval_binaryPencil_as_matrix {u v : Type*} (P : Pencil u v 𝕜) (l : Fin 2 → 𝕜) :
    (binaryPencil P).map (MvPolynomial.eval l) = evaluatePencil l P := by
  ext1 i j
  simp [binaryPencil, evaluatePencil, smul_eq_mul]

/-- Every regular square pencil may be put in a first-slice-identity chart while preserving
the binary minor witness and network membership. -/
theorem exists_regular_identity_chart [Infinite 𝕜] {a b n : ℕ} (hn : 0 < n)
    (P : Pencil (Fin n) (Fin n) 𝕜) (hdet : (binaryPencil P).det ≠ 0) (hdiv : HasBinaryDivisor a b P) :
    ∃ P' : Pencil (Fin n) (Fin n) 𝕜,
      P' 0 = 1 ∧ HasBinaryDivisor a b P' ∧ (P' ∈ network a b ↔ P ∈ network a b) := by
  classical
  obtain ⟨l, hl⟩ : ∃ l : Fin 2 → 𝕜, (evaluatePencil l P).det ≠ 0 := by
    by_contra! H
    apply hdet
    apply MvPolynomial.funext
    intro l
    rw [map_zero, RingHom.map_det, RingHom.mapMatrix_apply, eval_binaryPencil_as_matrix P l, H]
  have hl₀ : l ≠ 0 := by
    intro h
    have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
    apply hl
    simp [h, evaluatePencil]
  obtain ⟨M, hM⟩ := exists_slice_basis_first_row l hl₀
  let S := mixSlices M.val P
  have hS : S 0 = evaluatePencil l P := by
    change (∑ i, M.val 0 i • P i) = _
    simp [hM, Fin.sum_univ_two, evaluatePencil]
  have hu : IsUnit (S 0).det := isUnit_iff_ne_zero.mpr (by rw [hS]; exact hl)
  let P' := sandwich (S 0)⁻¹ (1 : Matrix (Fin n) (Fin n) 𝕜) S
  have hP' : P' 0 = 1 := by
    change (S 0)⁻¹ * S 0 * 1 = 1
    rw [mul_one, Matrix.nonsing_inv_mul _ hu]
  have he : sandwich (S 0) (1 : Matrix (Fin n) (Fin n) 𝕜) P' = S := by
    funext i
    change S 0 * ((S 0)⁻¹ * S i * 1) * 1 = S i
    simp only [mul_one, ← mul_assoc, Matrix.mul_nonsing_inv _ hu, one_mul]
  refine ⟨P', hP', sandwich_hasBinaryDivisor _ _ (mixSlices_hasBinaryDivisor M hdiv), ⟨?_, ?_⟩⟩
  · intro h
    apply (mixSlices_unit_iff M).mp
    change S ∈ network a b
    rw [← he]
    exact sandwich_mem_network _ _ h
  · intro h
    exact sandwich_mem_network _ _ (mixSlices_mem_network M.val h)

end RegularNormalization

end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

open Matrix MvPolynomial

section MaximalMinorChart

variable {𝕜 : Type*} [Field 𝕜]
variable {u v : Type*} [Fintype u] [Fintype v]

/-- Choose a nonzero projective coordinate of maximal evaluation rank. -/
theorem exists_maximal_pencilEvaluation (P : Pencil u v 𝕜) :
    ∃ l : Fin 2 → 𝕜, l ≠ 0 ∧ ∀ z : Fin 2 → 𝕜, (evaluatePencil z P).rank ≤ (evaluatePencil l P).rank := by
  classical
  let pr (r : ℕ) := ∃ l : Fin 2 → 𝕜, (evaluatePencil l P).rank = r
  let top := Nat.findGreatest pr (Fintype.card u)
  have htop : pr top := Nat.findGreatest_spec (Matrix.rank_le_card_height (evaluatePencil (0 : Fin 2 → 𝕜) P))
    (show pr (evaluatePencil (0 : Fin 2 → 𝕜) P).rank from ⟨0, rfl⟩)
  have hmax (z : Fin 2 → 𝕜) : (evaluatePencil z P).rank ≤ top :=
    Nat.le_findGreatest (Matrix.rank_le_card_height _) (show pr (evaluatePencil z P).rank from ⟨z, rfl⟩)
  obtain ⟨l, hl⟩ := htop
  by_cases h : l = 0
  · have htop0 : top = 0 := by simpa [h, evaluatePencil] using hl.symm
    let p : Fin 2 → 𝕜 := Pi.single 0 1
    have hp : p ≠ 0 := by
      intro hx
      have he := congrFun hx 0
      simp [p] at he
    refine ⟨p, hp, fun z => ?_⟩
    have hz := hmax z
    rw [htop0] at hz
    exact hz.trans (Nat.zero_le _)
  · exact ⟨l, h, fun z => by rw [hl]; exact hmax z⟩

omit [Fintype u] [Fintype v] in
private theorem evaluatePencil_mixSlices (P : Pencil u v 𝕜) (M : Matrix (Fin 2) (Fin 2) 𝕜) (l : Fin 2 → 𝕜) :
    evaluatePencil l (mixSlices M P) = evaluatePencil (fun i => ∑ j, l j * M j i) P := by
  simp only [evaluatePencil, mixSlices, Fin.sum_univ_two, smul_add, add_smul, smul_smul]
  abel

/-- Moving a point of maximal rank to the first slice makes every oversized minor
vanish identically on the binary pencil. -/
theorem exists_maximal_first_slice_chart [Infinite 𝕜] (P : Pencil u v 𝕜) :
    ∃ M : (Matrix (Fin 2) (Fin 2) 𝕜)ˣ,
      let S := mixSlices M.val P
      ∀ r : ℕ, (S 0).rank < r →
        ∀ (i : Fin r → u) (j : Fin r → v), ((binaryPencil S).submatrix i j).det = 0 := by
  classical
  obtain ⟨l, hl, hmax⟩ := exists_maximal_pencilEvaluation P
  obtain ⟨M, hM⟩ := exists_slice_basis_first_row l hl
  let S := mixSlices M.val P
  have hS : S 0 = evaluatePencil l P := by
    change (∑ k, M.val 0 k • P k) = _
    simp [hM, Fin.sum_univ_two, evaluatePencil]
  refine ⟨M, fun r hr i j => ?_⟩
  change ((binaryPencil S).submatrix i j).det = 0
  apply MvPolynomial.funext
  intro x
  change (S 0).rank < r at hr
  rw [hS] at hr
  rw [map_zero, RingHom.map_det, RingHom.mapMatrix_apply, ← Matrix.submatrix_map,
    eval_binaryPencil_as_matrix, evaluatePencil_mixSlices]
  exact det_submatrix_eq_zero_of_rank_lt _ ((hmax _).trans_lt hr) i j

end MaximalMinorChart

section FirstSliceNormalization

variable {𝕜 : Type*} [Field 𝕜]

/-- Dehomogenization at the chart in which the first slice is the constant term. -/
noncomputable def firstSliceAffine : BinaryPolynomial 𝕜 →+* Polynomial 𝕜 :=
  MvPolynomial.eval₂Hom Polynomial.C (fun i : Fin 2 => if i = 0 then 1 else Polynomial.X)

private theorem binaryPencil_map_sandwich {u v i j : Type*} [Fintype u] [Fintype v]
    (P : Pencil u v 𝕜) (L : Matrix i u 𝕜) (R : Matrix v j 𝕜) :
    binaryPencil (sandwich L R P) = L.map C * binaryPencil P * R.map C := by
  unfold binaryPencil
  simp only [Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul, ← Matrix.map_mul, sandwich]

private theorem inverse_sandwich_units {n : ℕ} (L R : (Matrix (Fin n) (Fin n) 𝕜)ˣ)
    (P : Pencil (Fin n) (Fin n) 𝕜) : sandwich L.inv R.inv (sandwich L.val R.val P) = P := by
  funext s
  change L.inv * (L.val * P s * R.val) * R.inv = P s
  calc
    _ = (L.inv * L.val) * P s * (R.val * R.inv) := by simp only [mul_assoc]
    _ = P s := by rw [L.inv_val, R.val_inv, one_mul, mul_one]

/-- A square pencil has a maximal-rank constant chart `diag(Iᵣ,0)`. Every oversized
affine minor is then identically zero, and the chart preserves network membership. -/
theorem exists_firstSlice_normalized_maximal_chart [Infinite 𝕜] {a b n : ℕ}
    (P : Pencil (Fin n) (Fin n) 𝕜) :
    ∃ r ≤ n, ∃ Q : Pencil (Fin r ⊕ Fin (n-r)) (Fin r ⊕ Fin (n-r)) 𝕜,
      Q 0 = fromBlocks 1 0 0 0 ∧
      (Q ∈ network a b ↔ P ∈ network a b) ∧
      (HasBinaryDivisor a b P → HasBinaryDivisor a b Q) ∧
      ∀ (i j : Fin (r+1) → Fin r ⊕ Fin (n-r)),
        (((binaryPencil Q).map (firstSliceAffine (𝕜 := 𝕜))).submatrix i j).det = 0 := by
  classical
  obtain ⟨M, hM⟩ := exists_maximal_first_slice_chart P
  let S := mixSlices M.val P
  let r := (S 0).rank
  have hr : r ≤ n := by simpa [r] using Matrix.rank_le_card_height (S 0)
  have hz (i j : Fin (r+1) → Fin n) : ((binaryPencil S).submatrix i j).det = 0 :=
    hM (r+1) (Nat.lt_succ_self r) i j
  obtain ⟨L, R, e₀, hL, hR, he⟩ := Matrix.exists_rank_normal_form (S 0)
  obtain ⟨l, rfl⟩ := hL
  obtain ⟨v, rfl⟩ := hR
  let e : Fin n ≃ Fin r ⊕ Fin (n-r) := e₀.trans
    ((Equiv.refl _).sumCongr (finCongr (by rw [Fintype.card_fin])))
  let T := sandwich l.val v.val S
  let Q : Pencil (Fin r ⊕ Fin (n-r)) (Fin r ⊕ Fin (n-r)) 𝕜 := fun s => (T s).submatrix e.symm e.symm
  have hQ0 : Q 0 = fromBlocks 1 0 0 0 := by
    change (l.val * S 0 * v.val).submatrix e.symm e.symm = _
    rw [he]
    ext i j
    rcases i with i|i <;> rcases j with j|j <;> simp [e, Matrix.submatrix, Matrix.fromBlocks]
  have hT : (fun s => (Q s).submatrix e e) = T := by
    funext s
    ext i j
    simp [Q, Matrix.submatrix]
  have hSback := inverse_sandwich_units l v S
  have hn : Q ∈ network a b ↔ P ∈ network a b := by
    constructor
    · intro h
      have H := submatrix_mem_network e e h
      rw [hT] at H
      apply (mixSlices_unit_iff M).mp
      change S ∈ network a b
      rw [← hSback]
      exact sandwich_mem_network _ _ H
    · intro h
      exact submatrix_mem_network e.symm e.symm (sandwich_mem_network l.val v.val (mixSlices_mem_network _ h))
  have hdiv (h : HasBinaryDivisor a b P) : HasBinaryDivisor a b Q := by
    obtain ⟨D, hD, hDh, hP⟩ := mixSlices_hasBinaryDivisor M h
    exact ⟨D, hD, hDh, submatrix_pencilDivisor e.symm e.symm (sandwich_pencilDivisor l.val v.val hP)⟩
  refine ⟨r, hr, Q, hQ0, hn, hdiv, fun i j => ?_⟩
  have hbin (i j : Fin (r+1) → Fin n) : ((binaryPencil T).submatrix i j).det = 0 := by
    change ((binaryPencil (sandwich l.val v.val S)).submatrix i j).det = 0
    rw [binaryPencil_map_sandwich]
    apply zero_dvd_iff.mp
    exact minor_dvd_mul_right 0 _ (v.val.map C)
      (minor_dvd_mul_left 0 (binaryPencil S) (l.val.map C) (fun i j => zero_dvd_iff.mpr (hz i j))) i j
  have hsub : (binaryPencil Q).submatrix i j = (binaryPencil T).submatrix (e.symm ∘ i) (e.symm ∘ j) := by
    ext1 x y
    rfl
  have H := congrArg (firstSliceAffine (𝕜 := 𝕜)) (hbin (e.symm ∘ i) (e.symm ∘ j))
  rw [RingHom.map_det, RingHom.mapMatrix_apply, ← hsub, ← Matrix.submatrix_map, map_zero] at H
  exact H

end FirstSliceNormalization

end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

section ColoredJordanCurve

open Matrix
open scoped Polynomial

variable {𝕜 : Type*} [Field 𝕜]

/-- A Jordan shift with a freely specified diagonal on one chain. -/
def chainMatrix {R : Type*} [Zero R] [One R] {n : ℕ} (d : Fin n → R) :
    Matrix (Fin n) (Fin n) R :=
  Matrix.of fun i j => if i = j then d i else if i.val = j.val + 1 then 1 else 0

private theorem map_chainMatrix {R S : Type*} [CommSemiring R] [CommSemiring S]
    (g : R →+* S) {n : ℕ} (d : Fin n → R) :
    (chainMatrix d).map g = chainMatrix (g ∘ d) := by
  ext i j
  by_cases hij : i = j <;> by_cases hs : i.val = j.val + 1 <;>
    simp [chainMatrix, Matrix.map_apply, hij, hs]

theorem chainMatrix_charpoly {n : ℕ} (d : Fin n → 𝕜) :
    (chainMatrix d).charpoly = ∏ i, (Polynomial.X - Polynomial.C (d i)) := by
  have hT : (chainMatrix d)ᵀ.IsUpperTriangular := by
    intro i j h
    have hij : j ≠ i := by exact ne_of_lt h
    have hs : j.val ≠ i.val + 1 := by have hn : j.val < i.val := h; omega
    simp [chainMatrix, hij, hs]
  rw [← Matrix.charpoly_transpose, Matrix.charpoly_of_isUpperTriangular _ hT]
  simp [chainMatrix]

private theorem chainMatrix_similar_diagonal {n : ℕ} (d : Fin n → 𝕜)
    (hd : Function.Injective d) :
    ∃ L R : Matrix (Fin n) (Fin n) 𝕜, L * R = 1 ∧ L * diagonal d * R = chainMatrix d := by
  apply similarity_of_distinct_charpoly_roots _ d hd
  intro j
  rw [chainMatrix_charpoly, Polynomial.isRoot_prod]
  exact ⟨j, Finset.mem_univ _, by simp [Polynomial.IsRoot]⟩

/-- The critical pencil with first slice the identity and a specified second slice. -/
def identityFirstPencil {R n : Type*} [Zero R] [One R] [DecidableEq n]
    (T : Matrix n n R) : Pencil n n R := fun s => if s = 0 then 1 else T

private theorem map_identityFirstPencil {R S n : Type*} [CommSemiring R] [CommSemiring S]
    [DecidableEq n] (g : R →+* S) (T : Matrix n n R) :
    (fun s => (identityFirstPencil T s).map g) = identityFirstPencil (T.map g) := by
  funext s
  by_cases hs : s = 0
  · simp [identityFirstPencil, hs, Matrix.map_one _ (map_zero _) (map_one _)]
  · simp [identityFirstPencil, hs]

private theorem sandwich_mem_exactNetwork {u u' v v' : Type*}
    [Fintype u] [Fintype u'] [Fintype v] [Fintype v']
    {a b : ℕ} (U : Matrix u' u 𝕜) (V : Matrix v v' 𝕜)
    {P : Pencil u v 𝕜} (hP : P ∈ exactNetwork a b) : sandwich U V P ∈ exactNetwork a b := by
  obtain ⟨L, R, K, rfl⟩ := hP
  refine ⟨U * L, R * V, K, ?_⟩
  funext s
  simp [sandwich, contract, Matrix.mul_assoc]

private theorem exactNetwork_of_repeated_diagonal {a b : ℕ} {n : Type*} [Fintype n]
    [DecidableEq n] (e : n ≃ Fin a × Fin b) (d : Fin a → 𝕜) :
    identityFirstPencil (diagonal fun i => d (e i).1) ∈ exactNetwork a b := by
  classical
  let Q : Pencil (Fin a × Fin b) (Fin a × Fin b) 𝕜 :=
    identityFirstPencil (repeatedBlock (diagonal d))
  have hQ : Q ∈ exactNetwork a b := by
    refine ⟨1, 1, identityFirstPencil (diagonal d), ?_⟩
    funext s
    by_cases hs : s = 0 <;> simp [contract, Q, identityFirstPencil, hs]
  have H := sandwich_mem_exactNetwork (selectionMatrix e) (selectionMatrix e)ᵀ hQ
  rw [selection_sandwich] at H
  convert H using 1
  funext s
  by_cases hs : s = 0
  · simp [Q, identityFirstPencil, hs, Matrix.submatrix_one_equiv e]
  · simp only [Q, identityFirstPencil, hs, if_false]
    ext i j
    by_cases hij : i = j
    · subst j; simp [repeatedBlock]
    · rw [Matrix.diagonal_apply_ne _ hij]
      have heq : e i ≠ e j := fun h => hij (e.injective h)
      by_cases hb' : (e i).2 = (e j).2
      · have ha' : (e i).1 ≠ (e j).1 := fun hh => heq (Prod.ext hh hb')
        simp [repeatedBlock, hb', Matrix.diagonal_apply_ne _ ha']
      · simp [repeatedBlock, hb']

/-- An arbitrary block Jordan pencil belongs to the critical triangle variety if
each of the `a` colors occurs `b` times, the color determines the eigenvalue,
and two positions in the same chain have different colors. -/
theorem coloredJordanPencil_mem_network [CharZero 𝕜] {a b k : ℕ}
    (sz : Fin k → ℕ) (eigenBlock : Fin k → 𝕜) (eigenColor : Fin a → 𝕜)
    (e : (Σ j : Fin k, Fin (sz j)) ≃ Fin a × Fin b)
    (heig : ∀ j i, eigenColor (e ⟨j,i⟩).1 = eigenBlock j)
    (hInjective : ∀ j : Fin k, Function.Injective fun i : Fin (sz j) => (e ⟨j,i⟩).1) :
    identityFirstPencil (blockDiagonal' fun j => chainMatrix (fun _ : Fin (sz j) => eigenBlock j)) ∈
      network a b := by
  classical
  let n := Σ j : Fin k, Fin (sz j)
  let d (t : 𝕜) (c : Fin a) := eigenColor c + t * (c.val : 𝕜)
  let δ (j : Fin k) (i : Fin (sz j)) : Polynomial 𝕜 :=
    Polynomial.C (eigenBlock j) + Polynomial.X * Polynomial.C (((e ⟨j,i⟩).1).val : 𝕜)
  let J (t : 𝕜) : Matrix n n 𝕜 :=
    blockDiagonal' fun j => chainMatrix (fun i : Fin (sz j) => d t (e ⟨j,i⟩).1)
  let γ : Pencil n n (Polynomial 𝕜) := identityFirstPencil (blockDiagonal' fun j => chainMatrix (δ j))
  have hγ (t : 𝕜) : (fun s => (γ s).map (Polynomial.evalRingHom t)) = identityFirstPencil (J t) := by
    change (fun s => (identityFirstPencil (blockDiagonal' fun j => chainMatrix (δ j)) s).map
        (Polynomial.evalRingHom t)) = _
    rw [map_identityFirstPencil, Matrix.blockDiagonal'_map _ _ (map_zero _)]
    simp only [map_chainMatrix]
    congr 2
    funext j i l
    simp [δ, d, heig, chainMatrix]
  have hzero : J 0 = blockDiagonal' (fun j => chainMatrix (fun _ : Fin (sz j) => eigenBlock j)) := by
    simp [J, d, heig]
  have hExact (t : 𝕜) (ht : t ≠ 0) : identityFirstPencil (J t) ∈ exactNetwork a b := by
    let w (j : Fin k) (i : Fin (sz j)) := d t (e ⟨j,i⟩).1
    have hinj (j : Fin k) : Function.Injective (w j) := by
      intro x y h
      apply hInjective j
      have H : t * (((e ⟨j,x⟩).1).val : 𝕜) = t * (((e ⟨j,y⟩).1).val : 𝕜) :=
        add_left_cancel (a := eigenBlock j) (by simpa [w, d, heig] using h)
      exact Fin.ext (Nat.cast_injective (mul_left_cancel₀ ht H))
    choose L R hLR hD using fun j => chainMatrix_similar_diagonal (w j) (hinj j)
    let U : Matrix n n 𝕜 := blockDiagonal' L
    let V : Matrix n n 𝕜 := blockDiagonal' R
    let D : Matrix n n 𝕜 := diagonal fun i => d t (e i).1
    have hId : U * V = 1 := by
      rw [show U = blockDiagonal' L from rfl, show V = blockDiagonal' R from rfl,
        ← Matrix.blockDiagonal'_mul]
      simp only [hLR]; exact Matrix.blockDiagonal'_one
    have hBlock : blockDiagonal' (fun j => diagonal (w j)) = D := by
      ext ⟨i,x⟩ ⟨j,y⟩ : 1
      by_cases h : i = j
      · subst j
        rw [Matrix.blockDiagonal'_apply_eq]
        by_cases hc : x = y
        · subst y; simp [D, w]
        · have hs : (⟨i,x⟩ : n) ≠ ⟨i,y⟩ := fun h => hc (eq_of_heq (Sigma.mk.inj h).2)
          simp [Matrix.diagonal_apply_ne _ hc, Matrix.diagonal_apply_ne _ hs, D]
      · have hs : (⟨i,x⟩ : n) ≠ ⟨j,y⟩ := fun hh => h (congrArg Sigma.fst hh)
        simp [Matrix.blockDiagonal'_apply_ne _ _ _ h, Matrix.diagonal_apply_ne _ hs, D]
    have hDiag : U * D * V = J t := by
      change blockDiagonal' L * D * blockDiagonal' R = _
      rw [← hBlock, ← Matrix.blockDiagonal'_mul, ← Matrix.blockDiagonal'_mul]
      simp [hD, J, w]
    have hS : sandwich U V (identityFirstPencil D) = identityFirstPencil (J t) := by
      funext s
      by_cases hs : s = 0 <;> simp [sandwich, identityFirstPencil, hs, hId, hDiag]
    rw [← hS]
    exact sandwich_mem_exactNetwork U V (exactNetwork_of_repeated_diagonal e (d t))
  let : Infinite 𝕜 := Infinite.of_injective (fun x : ℕ => (x : 𝕜)) Nat.cast_injective
  have H := pencilCurve_mem_zariskiClosure γ Polynomial.X Polynomial.X_ne_zero
    (exactNetwork a b) (fun t ht => by rw [hγ]; exact hExact t (by simpa using ht)) 0
  rw [hγ, hzero] at H
  exact H

end ColoredJordanCurve

end TriangleTensorNetwork

namespace TriangleTensorNetwork

section JordanColoring

/-- Enumerate chain slots in consecutive intervals and take their residue modulo `k`.
When each chain has length at most `k`, the color is injective on that chain. -/
theorem exists_balanced_chain_coloring {J : Type*} [Fintype J] {k b : ℕ}
    (sz : J → ℕ) (htot : ∑ j, sz j = b * k) (hcap : ∀ j, sz j ≤ k) :
    ∃ e : (Σ j : J, Fin (sz j)) ≃ Fin k × Fin b,
      ∀ j : J, Function.Injective fun i : Fin (sz j) => (e ⟨j,i⟩).1 := by
  classical
  let eJ := Fintype.equivFin J
  let sz' (j : Fin (Fintype.card J)) := sz (eJ.symm j)
  let eSigma : (Σ j : J, Fin (sz j)) ≃ Σ j : Fin (Fintype.card J), Fin (sz' j) :=
    Equiv.sigmaCongr eJ (fun j => finCongr (congrArg sz (eJ.symm_apply_apply j).symm))
  have hcard : ∑ j, sz' j = b * k := by
    have hc := Fintype.card_congr eSigma
    simpa only [Fintype.card_sigma, Fintype.card_fin, htot, eq_comm] using hc
  let e := eSigma.trans (finSigmaFinEquiv.trans ((finCongr hcard).trans
    ((@finProdFinEquiv b k).symm.trans (Equiv.prodComm _ _))))
  refine ⟨e, ?_⟩
  intro j x y h
  let off := ∑ i : Fin (eJ j).val, sz' (Fin.castLE (eJ j).isLt.le i)
  have hval (i : Fin (sz j)) : (e ⟨j,i⟩).1.val = (off + i.val) % k := by
    change (finSigmaFinEquiv (eSigma ⟨j,i⟩)).val % k = _
    rw [finSigmaFinEquiv_apply]
    rfl
  have hm : Nat.ModEq k (off + x.val) (off + y.val) := by
    show (off + x.val) % k = (off + y.val) % k
    rw [← hval, ← hval]
    exact congrArg Fin.val h
  have H := Nat.ModEq.add_left_cancel' off hm
  apply Fin.ext
  change x.val % k = y.val % k at H
  rwa [Nat.mod_eq_of_lt (x.isLt.trans_le (hcap j)), Nat.mod_eq_of_lt (y.isLt.trans_le (hcap j))] at H

/-- Simultaneously color all chains, grouping them by a label and using a fixed
number `b` of copies of each color. -/
theorem exists_grouped_balanced_chain_coloring
    {J M : Type*} [Fintype J] [Fintype M] [DecidableEq M] {a b : ℕ}
    (label : J → M) (sz : J → ℕ) (k : M → ℕ)
    (htot : ∀ m, ∑ j : {j : J // label j = m}, sz j.1 = b * k m)
    (hcap : ∀ j, sz j ≤ k (label j)) (hcard : ∑ m, k m = a) :
    ∃ (e : (Σ j : J, Fin (sz j)) ≃ Fin a × Fin b) (colorLabel : Fin a → M),
      (∀ j i, colorLabel (e ⟨j,i⟩).1 = label j) ∧
      ∀ j : J, Function.Injective fun i : Fin (sz j) => (e ⟨j,i⟩).1 := by
  classical
  have fibers (m : M) := exists_balanced_chain_coloring
    (fun j : {j : J // label j = m} => sz j.1) (htot m)
    (fun j => by simpa only [j.prop] using hcap j.1)
  choose fiber hfiber using fibers
  let G : (Σ j : J, Fin (sz j)) ≃ Σ m : M, Σ j : {j : J // label j = m}, Fin (sz j.1) :=
    { toFun := fun p => ⟨label p.1, ⟨⟨p.1,rfl⟩,p.2⟩⟩
      invFun := fun p => ⟨p.2.1.1,p.2.2⟩
      left_inv := fun _ => rfl
      right_inv := by rintro ⟨m, ⟨⟨j,hj⟩,i⟩⟩; subst m; rfl }
  let P : (Σ m : M, Fin (k m) × Fin b) ≃ (Σ m : M, Fin (k m)) × Fin b :=
    { toFun := fun p => (⟨p.1,p.2.1⟩,p.2.2)
      invFun := fun p => ⟨p.1.1,(p.1.2,p.2)⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  let C : (Σ m : M, Fin (k m)) ≃ Fin a := Fintype.equivFinOfCardEq (by simpa using hcard)
  let E := G.trans ((Equiv.sigmaCongrRight fiber).trans (P.trans (Equiv.prodCongr C (Equiv.refl _))))
  have hE (p : Σ j : J, Fin (sz j)) : (E p).1 =
      C ⟨label p.1, (fiber (label p.1) ⟨⟨p.1,rfl⟩,p.2⟩).1⟩ := rfl
  refine ⟨E, fun c => (C.symm c).1, ?_, ?_⟩
  · intro j i
    change (C.symm (E ⟨j,i⟩).1).1 = label j
    rw [hE, C.symm_apply_apply]
  · intro j x y h
    change (E ⟨j,x⟩).1 = (E ⟨j,y⟩).1 at h
    rw [hE, hE] at h
    have hx := congrArg (fun p : Σ m : M, Fin (k m) => p.2.val) (C.injective h)
    exact hfiber (label j) ⟨j,rfl⟩ (Fin.ext hx)

end JordanColoring

end TriangleTensorNetwork

namespace TriangleTensorNetwork

section JordanMultiplicity

open Matrix Polynomial

variable {𝕜 : Type*} [Field 𝕜]

private theorem chain_shift_apply {n : ℕ} (i j : Fin n) :
    chainMatrix (fun _ : Fin n => (0 : 𝕜)) i j = if i.val = j.val + 1 then 1 else 0 := by
  by_cases h : i = j
  · subst j
    simp [chainMatrix]
  · simp [chainMatrix, h]

private theorem chain_shift_pow_apply {n : ℕ} (m : ℕ) (i j : Fin n) :
    (chainMatrix (fun _ : Fin n => (0 : 𝕜)) ^ m) i j =
      if i.val = j.val + m then 1 else 0 := by
  induction m generalizing j with
  | zero =>
    simp [Fin.ext_iff, Matrix.one_apply]
  | succ m ih =>
    rw [pow_succ, Matrix.mul_apply]
    simp only [chain_shift_apply, ih]
    by_cases hj : j.val + 1 < n
    · let k : Fin n := ⟨j.val + 1,hj⟩
      rw [Finset.sum_eq_single k]
      · have he : (j.val + 1) + m = j.val + (m + 1) := by omega
        simp [k, he]
      · intro l hl hne
        have hq : l.val ≠ j.val + 1 := fun h => hne (Fin.ext h)
        simp [hq]
      · simp
    · have hq (l : Fin n) : l.val ≠ j.val + 1 := by
        have := l.isLt
        omega
      have hi : i.val ≠ j.val + (m + 1) := by
        have := i.isLt
        omega
      simp [hq, hi]

private theorem chainMatrix_eq_shift_add {n : ℕ} (z : 𝕜) :
    chainMatrix (fun _ : Fin n => z) =
      chainMatrix (fun _ : Fin n => (0 : 𝕜)) + algebraMap 𝕜 (Matrix (Fin n) (Fin n) 𝕜) z := by
  ext i j
  by_cases h : i = j
  · subst j
    simp [chainMatrix, Matrix.algebraMap_eq_diagonal]
  · simp [chainMatrix, Matrix.algebraMap_eq_diagonal, h]

/-- A polynomial annihilating one Jordan block vanishes at its eigenvalue
to order at least the size of the block. -/
theorem chainMatrix_le_rootMultiplicity {n : ℕ} (z : 𝕜) (q : 𝕜[X]) (hq : q ≠ 0)
    (h : Polynomial.aeval (chainMatrix (fun _ : Fin n => z)) q = 0) :
    n ≤ q.rootMultiplicity z := by
  rw [Polynomial.le_rootMultiplicity_iff hq]
  let N := chainMatrix (fun _ : Fin n => (0 : 𝕜))
  let p := q.comp (X + C z)
  have ha : Polynomial.aeval N p = 0 := by
    rw [show p = q.comp (X + C z) from rfl, Polynomial.aeval_comp]
    simpa only [map_add, aeval_X, aeval_C, N, ← chainMatrix_eq_shift_add] using h
  have hc : (X : 𝕜[X]) ^ n ∣ p := by
    rw [Polynomial.X_pow_dvd_iff]
    intro l hl
    let i : Fin n := ⟨l,hl⟩
    let j : Fin n := ⟨0,by omega⟩
    have H (f : 𝕜[X]) : (Polynomial.aeval N f) i j = f.coeff l := by
      induction f using Polynomial.induction_on' with
      | add f g hf hg =>
        simp [map_add, coeff_add, hf, hg]
      | monomial m r =>
        rw [Polynomial.aeval_monomial, Matrix.algebraMap_eq_diagonal,
          Matrix.diagonal_mul, chain_shift_pow_apply, Polynomial.coeff_monomial]
        simp [i, j, eq_comm]
    rw [← H p, ha, Matrix.zero_apply]
  have hp := map_dvd (Polynomial.compRingHom (X - C z)) hc
  simpa only [Polynomial.coe_compRingHom_apply, Polynomial.pow_comp, Polynomial.X_comp, p,
    Polynomial.comp_assoc, Polynomial.add_comp, Polynomial.C_comp, sub_add_cancel,
    Polynomial.comp_X] using hp

private def blockDiagonalAlgHom {ι : Type*} [Fintype ι] [DecidableEq ι] (sz : ι → ℕ) :
    (∀ i : ι, Matrix (Fin (sz i)) (Fin (sz i)) 𝕜) →ₐ[𝕜]
      Matrix (Σ i : ι, Fin (sz i)) (Σ i : ι, Fin (sz i)) 𝕜 where
  __ := Matrix.blockDiagonal'RingHom (fun i : ι => Fin (sz i)) 𝕜
  commutes' r := by
    ext ⟨i,x⟩ ⟨j,y⟩ : 1
    change blockDiagonal' (fun i => algebraMap 𝕜 (Matrix (Fin (sz i)) (Fin (sz i)) 𝕜) r)
      ⟨i,x⟩ ⟨j,y⟩ = _
    by_cases hij : i = j
    · subst j
      rw [Matrix.blockDiagonal'_apply_eq]
      by_cases hxy : x = y
      · subst y; simp [Matrix.algebraMap_eq_diagonal]
      · have hs : (⟨i,x⟩ : Σ i : ι, Fin (sz i)) ≠ ⟨i,y⟩ :=
          fun h => hxy (eq_of_heq (Sigma.mk.inj h).2)
        simp [Matrix.algebraMap_eq_diagonal, Matrix.diagonal_apply_ne _ hxy,
          Matrix.diagonal_apply_ne _ hs]
    · have hs : (⟨i,x⟩ : Σ i : ι, Fin (sz i)) ≠ ⟨j,y⟩ :=
        fun h => hij (congrArg Sigma.fst h)
      simp [Matrix.blockDiagonal'_apply_ne _ _ _ hij, Matrix.algebraMap_eq_diagonal,
        Matrix.diagonal_apply_ne _ hs]

theorem aeval_blockDiagonal'_eq {ι : Type*} [Fintype ι] [DecidableEq ι] (sz : ι → ℕ)
    (A : ∀ j : ι, Matrix (Fin (sz j)) (Fin (sz j)) 𝕜) (q : 𝕜[X]) :
    Polynomial.aeval (blockDiagonal' A) q =
      blockDiagonal' (fun j => Polynomial.aeval (A j) q) := by
  let f := blockDiagonalAlgHom (𝕜 := 𝕜) sz
  have H (j : ι) : (Polynomial.aeval A q) j = Polynomial.aeval (A j) q := by
    exact (Polynomial.aeval_algHom_apply (Pi.evalAlgHom 𝕜 (fun i => Matrix (Fin (sz i)) (Fin (sz i)) 𝕜) j) A q).symm
  have hf (B : ∀ j : ι, Matrix (Fin (sz j)) (Fin (sz j)) 𝕜) : f B = blockDiagonal' B := rfl
  rw [← hf A, ← hf]
  rw [Polynomial.aeval_algHom_apply f]
  congr 1
  exact funext H

private theorem det_dependentBlockDiagonal {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι] (sz : ι → ℕ)
    (A : ∀ j : ι, Matrix (Fin (sz j)) (Fin (sz j)) R) :
    (blockDiagonal' A).det = ∏ j, (A j).det := by
  let e := Fintype.equivFin ι
  let : LinearOrder ι := LinearOrder.lift' e e.injective
  let J := Σ j : ι, Fin (sz j)
  let label : J → ι := Sigma.fst
  have hb : (blockDiagonal' A).BlockTriangular label := by
    intro p q h
    exact Matrix.blockDiagonal'_apply_ne _ _ _ (ne_of_gt h)
  rw [hb.det_fintype]
  apply Finset.prod_congr rfl
  intro j _
  let e : Fin (sz j) ≃ {p : J // label p = j} :=
    { toFun := fun x => ⟨⟨j,x⟩,rfl⟩
      invFun := fun p => Fin.cast (congrArg sz p.prop) p.1.2
      left_inv := fun _ => rfl
      right_inv := by
        rintro ⟨⟨l,x⟩,h⟩
        change l = j at h
        subst l
        rfl }
  rw [← Matrix.det_submatrix_equiv_self e]
  apply congrArg Matrix.det
  ext x y : 1
  change blockDiagonal' A ⟨j,x⟩ ⟨j,y⟩ = A j x y
  exact Matrix.blockDiagonal'_apply_eq A j x y

theorem charpoly_blockDiagonal'_eq {ι : Type*} [Fintype ι] [DecidableEq ι] (sz : ι → ℕ)
    (A : ∀ j : ι, Matrix (Fin (sz j)) (Fin (sz j)) 𝕜) :
    (blockDiagonal' A).charpoly = ∏ j, (A j).charpoly := by
  unfold Matrix.charpoly Matrix.charmatrix
  change ((diagonal fun _ => (X : 𝕜[X])) - (blockDiagonal' A).map C).det =
    ∏ j, ((diagonal fun _ => (X : 𝕜[X])) - (A j).map C).det
  have hD : blockDiagonal' (fun i : ι => diagonal (fun _ : Fin (sz i) => (X : 𝕜[X]))) =
      diagonal (fun _ => (X : 𝕜[X])) := Matrix.blockDiagonal'_diagonal _
  rw [Matrix.blockDiagonal'_map _ _ (map_zero _), ← hD,
    ← Matrix.blockDiagonal'_sub, det_dependentBlockDiagonal]
  rfl

end JordanMultiplicity

end TriangleTensorNetwork

namespace TriangleTensorNetwork

section JordanRootGroups

open Matrix Polynomial

variable {𝕜 : Type*} [Field 𝕜]

/-- Characteristic root multiplicities of a Jordan matrix count the lengths of
the chains at the relevant eigenvalue. -/
theorem jordanBlockMultiplicity {k : ℕ} (sz : Fin k → ℕ) (eig : Fin k → 𝕜)
    (z : 𝕜) :
    letI := Classical.decEq 𝕜
    (blockDiagonal' fun j => chainMatrix (fun _ : Fin (sz j) => eig j)).charpoly.roots.count z =
      ∑ j ∈ Finset.univ.filter (fun j => eig j = z), sz j := by
  classical
  rw [charpoly_blockDiagonal'_eq]
  have hb (j : Fin k) :
      (chainMatrix (fun _ : Fin (sz j) => eig j)).charpoly = (X - C (eig j)) ^ sz j := by
    rw [chainMatrix_charpoly]
    simp
  simp_rw [hb]
  have hnz : (∏ j, (X - C (eig j)) ^ sz j) ≠ 0 :=
    Finset.prod_ne_zero_iff.mpr fun j _ => pow_ne_zero _ (Polynomial.X_sub_C_ne_zero _)
  rw [Polynomial.roots_prod _ _ hnz, Multiset.count_bind]
  change (∑ j, (((X - C (eig j)) ^ sz j).roots.count z)) =
    ∑ j ∈ Finset.univ.filter (fun j => eig j = z), sz j
  rw [Finset.sum_filter]
  simp only [Polynomial.roots_pow, Polynomial.roots_X_sub_C, Multiset.count_nsmul,
    Multiset.count_singleton]
  congr 1
  funext j
  by_cases hj : eig j = z
  · simp [hj]
  · simp [hj, Ne.symm hj]

/-- A Jordan matrix whose characteristic polynomial is the `b`-th power of
an annihilator of degree `a` yields a point in the critical tensor variety. -/
theorem jordan_mem_network_of_charpoly_and_aeval [CharZero 𝕜] [IsAlgClosed 𝕜]
    {a b k : ℕ} (sz : Fin k → ℕ) (eig : Fin k → 𝕜) (hpos : ∀ j, 0 < sz j)
    (q : 𝕜[X]) (hq : q ≠ 0) (hdeg : q.natDegree = a)
    (hchar : (blockDiagonal' fun j => chainMatrix (fun _ : Fin (sz j) => eig j)).charpoly = q ^ b)
    (ha : Polynomial.aeval (blockDiagonal' fun j => chainMatrix (fun _ : Fin (sz j) => eig j)) q = 0) :
    identityFirstPencil (blockDiagonal' fun j => chainMatrix (fun _ : Fin (sz j) => eig j)) ∈
      network a b := by
  classical
  have ha' (j : Fin k) : Polynomial.aeval (chainMatrix (fun _ : Fin (sz j) => eig j)) q = 0 := by
    rw [aeval_blockDiagonal'_eq] at ha
    ext i l : 1
    have H := congrArg (fun M : Matrix _ _ 𝕜 => M ⟨j,i⟩ ⟨j,l⟩) ha
    simpa only [Matrix.blockDiagonal'_apply_eq, Matrix.zero_apply] using H
  have hcap (j : Fin k) : sz j ≤ q.rootMultiplicity (eig j) :=
    chainMatrix_le_rootMultiplicity _ _ hq (ha' j)
  let M := {z : 𝕜 // z ∈ q.roots.toFinset}
  let label (j : Fin k) : M := ⟨eig j, by
    rw [Multiset.mem_toFinset, ← Multiset.count_pos, Polynomial.count_roots]
    exact lt_of_lt_of_le (hpos j) (hcap j)⟩
  let size (m : M) := q.rootMultiplicity m.1
  have hcount : ∑ m : M, size m = a := by
    rw [← hdeg, ← Polynomial.splits_iff_card_roots.mp (IsAlgClosed.splits q)]
    simp only [M, size, ← Polynomial.count_roots]
    rw [← Multiset.toFinset_sum_count_eq q.roots]
    exact (Finset.sum_subtype (p := fun z => z ∈ q.roots.toFinset) q.roots.toFinset
      (fun _ => Iff.rfl) (fun z => q.roots.count z)).symm
  have hs (m : M) : ∑ j : {j : Fin k // label j = m}, sz j.1 = b * size m := by
    have H := jordanBlockMultiplicity sz eig m.1
    rw [hchar, Polynomial.roots_pow, Multiset.count_nsmul, Polynomial.count_roots] at H
    change (∑ j : {j : Fin k // label j = m}, sz j.1) = b * q.rootMultiplicity m.1
    rw [H]
    exact (Finset.sum_subtype (p := fun j => label j = m) _ (fun j => by
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      change (label j).1 = m.1 ↔ label j = m
      exact ⟨fun h => Subtype.ext h, fun h => congrArg Subtype.val h⟩) sz).symm
  obtain ⟨e, lab, he, hi⟩ :=
    exists_grouped_balanced_chain_coloring label sz size hs (fun j => hcap j) hcount
  exact coloredJordanPencil_mem_network sz eig (fun c => (lab c).1) e
    (fun j i => congrArg Subtype.val (he j i)) hi

end JordanRootGroups

end TriangleTensorNetwork

/-
The following HefferonLinAlg Jordan-form port derives from FormalPedia,
https://github.com/prove2me/formalpedia (Apache License, Version 2.0).
The submitted proof fragments are credited in place. For this port, module
imports were consolidated and the accepted theorem bodies were named.

Apache License
                           Version 2.0, January 2004
                        http://www.apache.org/licenses/

   TERMS AND CONDITIONS FOR USE, REPRODUCTION, AND DISTRIBUTION

   1. Definitions.

      "License" shall mean the terms and conditions for use, reproduction,
      and distribution as defined by Sections 1 through 9 of this document.

      "Licensor" shall mean the copyright owner or entity authorized by
      the copyright owner that is granting the License.

      "Legal Entity" shall mean the union of the acting entity and all
      other entities that control, are controlled by, or are under common
      control with that entity. For the purposes of this definition,
      "control" means (i) the power, direct or indirect, to cause the
      direction or management of such entity, whether by contract or
      otherwise, or (ii) ownership of fifty percent (50%) or more of the
      outstanding shares, or (iii) beneficial ownership of such entity.

      "You" (or "Your") shall mean an individual or Legal Entity
      exercising permissions granted by this License.

      "Source" form shall mean the preferred form for making modifications,
      including but not limited to software source code, documentation
      source, and configuration files.

      "Object" form shall mean any form resulting from mechanical
      transformation or translation of a Source form, including but
      not limited to compiled object code, generated documentation,
      and conversions to other media types.

      "Work" shall mean the work of authorship, whether in Source or
      Object form, made available under the License, as indicated by a
      copyright notice that is included in or attached to the work
      (an example is provided in the Appendix below).

      "Derivative Works" shall mean any work, whether in Source or Object
      form, that is based on (or derived from) the Work and for which the
      editorial revisions, annotations, elaborations, or other modifications
      represent, as a whole, an original work of authorship. For the purposes
      of this License, Derivative Works shall not include works that remain
      separable from, or merely link (or bind by name) to the interfaces of,
      the Work and Derivative Works thereof.

      "Contribution" shall mean any work of authorship, including
      the original version of the Work and any modifications or additions
      to that Work or Derivative Works thereof, that is intentionally
      submitted to Licensor for inclusion in the Work by the copyright owner
      or by an individual or Legal Entity authorized to submit on behalf of
      the copyright owner. For the purposes of this definition, "submitted"
      means any form of electronic, verbal, or written communication sent
      to the Licensor or its representatives, including but not limited to
      communication on electronic mailing lists, source code control systems,
      and issue tracking systems that are managed by, or on behalf of, the
      Licensor for the purpose of discussing and improving the Work, but
      excluding communication that is conspicuously marked or otherwise
      designated in writing by the copyright owner as "Not a Contribution."

      "Contributor" shall mean Licensor and any individual or Legal Entity
      on behalf of whom a Contribution has been received by Licensor and
      subsequently incorporated within the Work.

   2. Grant of Copyright License. Subject to the terms and conditions of
      this License, each Contributor hereby grants to You a perpetual,
      worldwide, non-exclusive, no-charge, royalty-free, irrevocable
      copyright license to reproduce, prepare Derivative Works of,
      publicly display, publicly perform, sublicense, and distribute the
      Work and such Derivative Works in Source or Object form.

   3. Grant of Patent License. Subject to the terms and conditions of
      this License, each Contributor hereby grants to You a perpetual,
      worldwide, non-exclusive, no-charge, royalty-free, irrevocable
      (except as stated in this section) patent license to make, have made,
      use, offer to sell, sell, import, and otherwise transfer the Work,
      where such license applies only to those patent claims licensable
      by such Contributor that are necessarily infringed by their
      Contribution(s) alone or by combination of their Contribution(s)
      with the Work to which such Contribution(s) was submitted. If You
      institute patent litigation against any entity (including a
      cross-claim or counterclaim in a lawsuit) alleging that the Work
      or a Contribution incorporated within the Work constitutes direct
      or contributory patent infringement, then any patent licenses
      granted to You under this License for that Work shall terminate
      as of the date such litigation is filed.

   4. Redistribution. You may reproduce and distribute copies of the
      Work or Derivative Works thereof in any medium, with or without
      modifications, and in Source or Object form, provided that You
      meet the following conditions:

      (a) You must give any other recipients of the Work or
          Derivative Works a copy of this License; and

      (b) You must cause any modified files to carry prominent notices
          stating that You changed the files; and

      (c) You must retain, in the Source form of any Derivative Works
          that You distribute, all copyright, patent, trademark, and
          attribution notices from the Source form of the Work,
          excluding those notices that do not pertain to any part of
          the Derivative Works; and

      (d) If the Work includes a "NOTICE" text file as part of its
          distribution, then any Derivative Works that You distribute must
          include a readable copy of the attribution notices contained
          within such NOTICE file, excluding those notices that do not
          pertain to any part of the Derivative Works, in at least one
          of the following places: within a NOTICE text file distributed
          as part of the Derivative Works; within the Source form or
          documentation, if provided along with the Derivative Works; or,
          within a display generated by the Derivative Works, if and
          wherever such third-party notices normally appear. The contents
          of the NOTICE file are for informational purposes only and
          do not modify the License. You may add Your own attribution
          notices within Derivative Works that You distribute, alongside
          or as an addendum to the NOTICE text from the Work, provided
          that such additional attribution notices cannot be construed
          as modifying the License.

      You may add Your own copyright statement to Your modifications and
      may provide additional or different license terms and conditions
      for use, reproduction, or distribution of Your modifications, or
      for any such Derivative Works as a whole, provided Your use,
      reproduction, and distribution of the Work otherwise complies with
      the conditions stated in this License.

   5. Submission of Contributions. Unless You explicitly state otherwise,
      any Contribution intentionally submitted for inclusion in the Work
      by You to the Licensor shall be under the terms and conditions of
      this License, without any additional terms or conditions.
      Notwithstanding the above, nothing herein shall supersede or modify
      the terms of any separate license agreement you may have executed
      with Licensor regarding such Contributions.

   6. Trademarks. This License does not grant permission to use the trade
      names, trademarks, service marks, or product names of the Licensor,
      except as required for reasonable and customary use in describing the
      origin of the Work and reproducing the content of the NOTICE file.

   7. Disclaimer of Warranty. Unless required by applicable law or
      agreed to in writing, Licensor provides the Work (and each
      Contributor provides its Contributions) on an "AS IS" BASIS,
      WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or
      implied, including, without limitation, any warranties or conditions
      of TITLE, NON-INFRINGEMENT, MERCHANTABILITY, or FITNESS FOR A
      PARTICULAR PURPOSE. You are solely responsible for determining the
      appropriateness of using or redistributing the Work and assume any
      risks associated with Your exercise of permissions under this License.

   8. Limitation of Liability. In no event and under no legal theory,
      whether in tort (including negligence), contract, or otherwise,
      unless required by applicable law (such as deliberate and grossly
      negligent acts) or agreed to in writing, shall any Contributor be
      liable to You for damages, including any direct, indirect, special,
      incidental, or consequential damages of any character arising as a
      result of this License or out of the use or inability to use the
      Work (including but not limited to damages for loss of goodwill,
      work stoppage, computer failure or malfunction, or any and all
      other commercial damages or losses), even if such Contributor
      has been advised of the possibility of such damages.

   9. Accepting Warranty or Additional Liability. While redistributing
      the Work or Derivative Works thereof, You may choose to offer,
      and charge a fee for, acceptance of support, warranty, indemnity,
      or other liability obligations and/or rights consistent with this
      License. However, in accepting such obligations, You may act only
      on Your own behalf and on Your sole responsibility, not on behalf
      of any other Contributor, and only if You agree to indemnify,
      defend, and hold each Contributor harmless for any liability
      incurred by, or claims asserted against, such Contributor by reason
      of your accepting any such warranty or additional liability.

   END OF TERMS AND CONDITIONS

   APPENDIX: How to apply the Apache License to your work.

      To apply the Apache License to your work, attach the following
      boilerplate notice, with the fields enclosed by brackets "[]"
      replaced with your own identifying information. (Don't include
      the brackets!)  The text should be enclosed in the appropriate
      comment syntax for the file format. We also recommend that a
      file or class name and description of purpose be included on the
      same "printed page" as the copyright notice for easier
      identification within third-party archives.

   Copyright [yyyy] [name of copyright owner]

   Licensed under the Apache License, Version 2.0 (the "License");
   you may not use this file except in compliance with the License.
   You may obtain a copy of the License at

       http://www.apache.org/licenses/LICENSE-2.0

   Unless required by applicable law or agreed to in writing, software
   distributed under the License is distributed on an "AS IS" BASIS,
   WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
   See the License for the specific language governing permissions and
   limitations under the License.
-/

section FormalPediaJordanPort

/- Jordan form and its proof adapted from FormalPedia (Apache-2.0).
Source and author credits appear with the included fragments. -/

-- Prove2me | Definitions.hex_cc.hex_fd.Def_HefferonLinAlg_jordan
-- name    : HefferonLinAlg_jordan
-- status  : Definition
-- author  : @tianyipeng
-- created : 2026-08-07T03:56:45.148005+00:00
-- url     : https://prove2.me/theorems/ccfdda51-f5b1-4be1-bf01-d8ccfd233dcc
-- title:
--   Matrix similarity, Jordan blocks, and Jordan matrices
-- statement:
--   The vocabulary of Hefferon's Chapter Five, Section IV.2, stated over an arbitrary commutative ring and an arbitrary finite index type so that later work can reuse it: only the theorems need $\mathbb{C}$. **Similarity** is factored out as its own definition ($B = P^{-1}AP$ for some $P$ of unit determinant), so statements about similarity alone can be phrased against it. A **Jordan block** of size $m$ with eigenvalue $\lambda$ is the $m \times m$ matrix carrying $\lambda$ down the diagonal and $1$ on the subdiagonal; Hefferon places the ones *below* the diagonal, matching his convention that a nilpotent map carries each string basis vector to the next. A **Jordan matrix** is assembled from finitely many such blocks: given a block count $k$, sizes $sz : \mathrm{Fin}\,k \to \mathbb{N}$ and eigenvalues $\lambda : \mathrm{Fin}\,k \to \mathbb{C}$, it is indexed by $\Sigma\, i,\ \mathrm{Fin}(sz\,i)$ and is the block diagonal of those blocks. The block data is a **Jordan form of** $A$ when every block is nonempty and, after a reindexing of the coordinates, some change of basis carries $A$ to that Jordan matrix; $A$ **has a Jordan form** when such data exists. Nonemptiness is what makes the data an invariant -- without it one could pad any Jordan form with empty blocks carrying arbitrary eigenvalues. Finally `jordanBlocks` is the multiset of $(\text{size}, \text{eigenvalue})$ pairs, which is what discards the ordering of the blocks.
-- source:
--   Jim Hefferon, *Linear Algebra*, Saint Michael's College, 2020 printing, Chapter Five, Section IV.2, printed pp. 448-463 (PDF pp. 458-473)


namespace HefferonLinAlg

open Matrix

variable {R : Type*}

/-- Two square matrices are **similar** when a change of basis carries one to the
other: `B = P⁻¹ A P` for some `P` with unit determinant.  Kept separate from the
Jordan-form vocabulary below so that any statement about matrix similarity — that
it is an equivalence relation, that it preserves the determinant, trace, rank or
characteristic polynomial — can be phrased against it. -/
def IsSimilar [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι]
    (A B : Matrix ι ι R) : Prop :=
  ∃ P : Matrix ι ι R, IsUnit P.det ∧ P⁻¹ * A * P = B

/-- The `m × m` **Jordan block** with eigenvalue `lam`: `lam` down the diagonal and
`1` on the subdiagonal.  Hefferon puts the ones *below* the diagonal (Five.IV.2),
matching the book's convention that a nilpotent map carries each string basis
vector to the next one.  Stated over an arbitrary scalar type so that the same
block is available for real, rational or general-field Jordan theory. -/
def jordanBlock [Zero R] [One R] (m : ℕ) (lam : R) : Matrix (Fin m) (Fin m) R :=
  Matrix.of fun i j => if i = j then lam else if (i : ℕ) = (j : ℕ) + 1 then 1 else 0

@[simp] theorem jordanBlock_apply [Zero R] [One R] {m : ℕ} (lam : R) (i j : Fin m) :
    jordanBlock m lam i j =
      if i = j then lam else if (i : ℕ) = (j : ℕ) + 1 then 1 else 0 :=
  rfl

/-- The index type of a Jordan matrix with `k` blocks of sizes `sz`. -/
abbrev jordanIndex {k : ℕ} (sz : Fin k → ℕ) : Type := Σ i : Fin k, Fin (sz i)

/-- The block-diagonal **Jordan matrix** with `k` blocks, the `i`-th of size `sz i`
and eigenvalue `lam i`. -/
def jordanMatrix [Zero R] [One R] {k : ℕ} (sz : Fin k → ℕ) (lam : Fin k → R) :
    Matrix (jordanIndex sz) (jordanIndex sz) R :=
  Matrix.blockDiagonal' fun i => jordanBlock (sz i) (lam i)

@[simp] theorem jordanMatrix_apply_same [Zero R] [One R] {k : ℕ}
    (sz : Fin k → ℕ) (lam : Fin k → R) (i : Fin k) (a b : Fin (sz i)) :
    jordanMatrix sz lam ⟨i, a⟩ ⟨i, b⟩ = jordanBlock (sz i) (lam i) a b := by
  simp [jordanMatrix, Matrix.blockDiagonal'_apply_eq]

@[simp] theorem jordanMatrix_apply_ne [Zero R] [One R] {k : ℕ}
    (sz : Fin k → ℕ) (lam : Fin k → R) {i j : Fin k}
    (a : Fin (sz i)) (b : Fin (sz j)) (h : i ≠ j) :
    jordanMatrix sz lam ⟨i, a⟩ ⟨j, b⟩ = 0 := by
  simp [jordanMatrix, Matrix.blockDiagonal'_apply_ne _ _ _ h]

/-- The block data `(sz, lam)` **is a Jordan form of** `A`: every block is nonempty,
and after reindexing the coordinates by `e`, `A` is similar to the corresponding
block-diagonal Jordan matrix.

Nonemptiness (`0 < sz i`) is what makes the block data an invariant: without it one
could pad any Jordan form with empty blocks carrying arbitrary eigenvalues, and no
uniqueness statement could hold. -/
def IsJordanFormOf [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι] {k : ℕ}
    (A : Matrix ι ι R) (sz : Fin k → ℕ) (lam : Fin k → R) : Prop :=
  (∀ i, 0 < sz i) ∧
    ∃ e : ι ≃ jordanIndex sz,
      IsSimilar A (Matrix.reindex e.symm e.symm (jordanMatrix sz lam))

/-- `A` **has a Jordan form**: it is similar to a block-diagonal Jordan matrix.
Note this says `A` is *similar to* a Jordan matrix, not that `A` is one. -/
def HasJordanForm [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι]
    (A : Matrix ι ι R) : Prop :=
  ∃ (k : ℕ) (sz : Fin k → ℕ) (lam : Fin k → R), IsJordanFormOf A sz lam

/-- The multiset of `(block size, eigenvalue)` pairs of a Jordan form. Passing to a
multiset is exactly what discards the ordering of the blocks, which is the sense in
which Jordan form is unique (Hefferon, Five.IV.2, Remark 2.9). -/
def jordanBlocks {k : ℕ} (sz : Fin k → ℕ) (lam : Fin k → R) : Multiset (ℕ × R) :=
  (Finset.univ : Finset (Fin k)).val.map fun i => (sz i, lam i)

/-- The dimension of the kernel of `(A - lam)^r`.  As `r` grows these dimensions
determine how many Jordan blocks of each size carry the eigenvalue `lam`, so they
are the invariant behind uniqueness of the Jordan form; they are also the standard
way to read block structure off a matrix in practice. -/
noncomputable def kerDim {K : Type*} [Field K] {n : ℕ}
    (A : Matrix (Fin n) (Fin n) K) (lam : K) (r : ℕ) : ℕ :=
  Module.finrank K (LinearMap.ker (Matrix.toLin' ((A - lam • 1) ^ r)))

end HefferonLinAlg



-- Prove2me | solution 1 for HefferonLinAlg.nilpotent_string_basis
-- status  : ACCEPTED   (prove)
-- author  : @tianyipeng
-- created : 2026-08-07T15:27:42.277945+00:00
-- url     : https://prove2.me/submissions/556e2ffb-1f9d-494a-bac8-e8a09ca1ebbb


open Module

universe u

/-- The vector family of the extended string basis: each old string gains a new top vector,
and each complementary kernel vector becomes a string of length one. -/
private def stringVec {V : Type u} {ι' τ : Type u} (sz' : ι' → ℕ) (top : ι' → V) (mid : ∀ i, Fin (sz' i) → V) (ext : τ → V) :
    (Σ i : ι' ⊕ τ, Fin (Sum.elim (fun i => sz' i + 1) (fun _ => 1) i)) → V
  | ⟨Sum.inl i, a⟩ =>
      if h : (a : ℕ) = 0 then top i else mid i ⟨(a : ℕ) - 1, by have := a.isLt; simp at this; omega⟩
  | ⟨Sum.inr s, _⟩ => ext s

private theorem stringVec_inl {V : Type u} {ι' τ : Type u} (sz' : ι' → ℕ) (top : ι' → V) (mid : ∀ i, Fin (sz' i) → V) (ext : τ → V)
    (i : ι') (a : Fin (sz' i + 1)) :
    stringVec sz' top mid ext ⟨Sum.inl i, a⟩ =
      if h : (a : ℕ) = 0 then top i
      else mid i ⟨(a : ℕ) - 1, by have := a.isLt; omega⟩ := rfl

private theorem stringVec_inr {V : Type u} {ι' τ : Type u} (sz' : ι' → ℕ) (top : ι' → V) (mid : ∀ i, Fin (sz' i) → V) (ext : τ → V)
    (s : τ) (a : Fin 1) :
    stringVec sz' top mid ext ⟨Sum.inr s, a⟩ = ext s := rfl

private theorem stringVec_inl' {V : Type u} {ι' τ : Type u} (sz' : ι' → ℕ) (top : ι' → V) (mid : ∀ i, Fin (sz' i) → V) (ext : τ → V)
    (i : ι') (a : Fin (Sum.elim (fun i => sz' i + 1) (fun _ => 1) (Sum.inl i))) :
    stringVec sz' top mid ext ⟨Sum.inl i, a⟩ =
      if h : (a : ℕ) = 0 then top i
      else mid i ⟨(a : ℕ) - 1, by have := a.isLt; simp at this; omega⟩ := rfl

private theorem stringVec_inr' {V : Type u} {ι' τ : Type u} (sz' : ι' → ℕ) (top : ι' → V) (mid : ∀ i, Fin (sz' i) → V) (ext : τ → V)
    (s : τ) (a : Fin (Sum.elim (fun i => sz' i + 1) (fun _ => 1) (Sum.inr s))) :
    stringVec sz' top mid ext ⟨Sum.inr s, a⟩ = ext s := rfl

private theorem hasStringBasis_aux (K : Type*) [Field K] (n : ℕ) :
    ∀ {V : Type u} [AddCommGroup V] [Module K V] [FiniteDimensional K V]
      (f : Module.End K V), Module.finrank K V = n → IsNilpotent f →
    ∃ (ι : Type u) (_ : Fintype ι) (sz : ι → ℕ)
      (b : Module.Basis (Σ i : ι, Fin (sz i)) K V),
      (∀ i, 0 < sz i) ∧
        ∀ (i : ι) (a : Fin (sz i)),
          f (b ⟨i, a⟩) = if h : (a : ℕ) + 1 < sz i then b ⟨i, ⟨(a : ℕ) + 1, h⟩⟩ else 0 := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro V _ _ _ f hdim hnil
  classical
  by_cases hV : Module.finrank K V = 0
  · refine ⟨PEmpty.{u+1}, inferInstance, fun i => i.elim, ?_, fun i => i.elim, fun i => i.elim⟩
    refine Module.Basis.mk (v := fun p => p.1.elim) ?_ ?_
    · exact linearIndependent_empty_type
    · have : (⊤ : Submodule K V) = ⊥ := by
        rw [← Submodule.finrank_eq_zero (S := (⊤ : Submodule K V))]
        simpa using hV
      simp [this]
  have hWmaps : Set.MapsTo f ↑(LinearMap.range f) ↑(LinearMap.range f) := by
    intro x _
    exact LinearMap.mem_range_self f x
  set W := LinearMap.range f with hW
  set g : Module.End K W := f.restrict hWmaps with hg
  have hpow : ∀ (j : ℕ) (y : W), ((g ^ j) y : V) = ((f ^ j) (y : V)) := by
    intro j
    induction j with
    | zero => intro y; simp
    | succ j ihj =>
        intro y
        rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply, ihj (g y)]
        rfl
  have hgnil : IsNilpotent g := by
    obtain ⟨m, hm⟩ := hnil
    refine ⟨m, ?_⟩
    apply LinearMap.ext
    intro x
    apply Subtype.ext
    rw [hpow m x, hm]
    simp
  have hWlt : W ≠ ⊤ := by
    intro htop
    obtain ⟨m, hm⟩ := hnil
    have hr : ∀ j : ℕ, LinearMap.range (f ^ j) = ⊤ := by
      intro j
      induction j with
      | zero => simp [Module.End.one_eq_id]
      | succ j ihj =>
          rw [pow_succ, Module.End.mul_eq_comp, LinearMap.range_comp, ← hW, htop,
            Submodule.map_top]
          exact ihj
    have h0 := hr m
    rw [hm, LinearMap.range_zero] at h0
    apply hV
    rw [← finrank_top K V, ← h0, finrank_bot]
  have hWdim : Module.finrank K W < n := by
    rw [← hdim]
    exact Submodule.finrank_lt hWlt
  obtain ⟨ι', instι', sz', b', hpos', hstr'⟩ := ih _ hWdim g rfl hgnil
  letI : Fintype ι' := instι'
  -- preimages of the string tops
  have htops : ∀ i : ι', ∃ x : V, f x = ((b' ⟨i, ⟨0, hpos' i⟩⟩ : W) : V) := by
    intro i
    exact (b' ⟨i, ⟨0, hpos' i⟩⟩).2
  choose u hu using htops
  have hlast : ∀ i : ι', sz' i - 1 < sz' i := fun i => Nat.sub_lt (hpos' i) one_pos
  -- the middle vectors of the new strings are the old basis vectors
  set mid : ∀ i : ι', Fin (sz' i) → V := fun i c => ((b' ⟨i, c⟩ : W) : V) with hmid
  have hfmid : ∀ (i : ι') (c : Fin (sz' i)),
      f (mid i c) = if h : (c : ℕ) + 1 < sz' i then mid i ⟨(c : ℕ) + 1, h⟩ else 0 := by
    intro i c
    have h1 := hstr' i c
    have h2 : f (mid i c) = ((g (b' ⟨i, c⟩) : W) : V) := rfl
    rw [h1] at h2
    rw [h2]
    by_cases h : (c : ℕ) + 1 < sz' i
    · rw [dif_pos h, dif_pos h]
    · rw [dif_neg h, dif_neg h]
      simp
  have hfbot : ∀ i : ι', f (mid i ⟨sz' i - 1, hlast i⟩) = 0 := by
    intro i
    rw [hfmid i ⟨sz' i - 1, hlast i⟩, dif_neg]
    have := hpos' i
    simp
    omega
  set N := LinearMap.ker f with hN
  set Bot : ι' → N := fun i => ⟨mid i ⟨sz' i - 1, hlast i⟩, hfbot i⟩ with hBot
  have hBotLI : LinearIndependent K Bot := by
    apply LinearIndependent.of_comp N.subtype
    have h1 : LinearIndependent K (fun i : ι' => b' ⟨i, ⟨sz' i - 1, hlast i⟩⟩) :=
      b'.linearIndependent.comp
        (fun i : ι' => (⟨i, ⟨sz' i - 1, hlast i⟩⟩ : Σ i : ι', Fin (sz' i)))
        (fun p q hpq => by simpa using congrArg Sigma.fst hpq)
    exact h1.map' W.subtype (Submodule.ker_subtype W)
  set P : Submodule K N := Submodule.span K (Set.range Bot) with hP
  obtain ⟨C, hC⟩ := Submodule.exists_isCompl P
  set τ := Module.Basis.ofVectorSpaceIndex K (C : Type u) with hτ
  set cB : Module.Basis τ K C := Module.Basis.ofVectorSpace K C with hcB
  letI : Fintype τ := FiniteDimensional.fintypeBasisIndex cB
  set ext : τ → V := fun s => (((cB s : C) : N) : V) with hext
  have hfext : ∀ s : τ, f (ext s) = 0 := by
    intro s
    exact ((cB s : C) : N).2
  set vv := stringVec sz' u mid ext with hvv
  have hfvv2 : ∀ (i : ι') (a : Fin (sz' i + 1)),
      f (vv ⟨Sum.inl i, a⟩) = if h : (a : ℕ) < sz' i then mid i ⟨(a : ℕ), h⟩ else 0 := by
    intro i a
    have ha := a.isLt
    have hp := hpos' i
    rw [hvv, stringVec_inl]
    by_cases h0 : (a : ℕ) = 0
    · rw [dif_pos h0, hu i, dif_pos (by omega)]
      exact congrArg (fun cc : Fin (sz' i) => ((b' ⟨i, cc⟩ : W) : V)) (Fin.ext (by simp [h0]))
    · rw [dif_neg h0, hfmid]
      by_cases h1 : (a : ℕ) - 1 + 1 < sz' i
      · rw [dif_pos h1, dif_pos (by omega)]
        exact congrArg (fun cc : Fin (sz' i) => ((b' ⟨i, cc⟩ : W) : V)) (Fin.ext (by simp; omega))
      · rw [dif_neg h1, dif_neg (by omega)]
  have hvvlast : ∀ i : ι', vv ⟨Sum.inl i, Fin.last (sz' i)⟩ = ((Bot i : N) : V) := by
    intro i
    rw [hvv, stringVec_inl, dif_neg (by simp; exact (hpos' i).ne')]
    rfl
  have hLI : LinearIndependent K vv := by
    rw [Fintype.linearIndependent_iff]
    intro c hc
    have happ : ∑ p, c p • f (vv p) = 0 := by
      have h := congrArg (fun x => f x) hc
      simp only [map_sum, map_smul, map_zero] at h
      exact h
    rw [Fintype.sum_sigma, Fintype.sum_sum_type] at happ
    have hA : ∀ i : ι', ∑ a : Fin (sz' i + 1), c ⟨Sum.inl i, a⟩ • f (vv ⟨Sum.inl i, a⟩)
        = ∑ a : Fin (sz' i), c ⟨Sum.inl i, a.castSucc⟩ • mid i a := by
      intro i
      rw [Fin.sum_univ_castSucc]
      have hl : f (vv ⟨Sum.inl i, Fin.last (sz' i)⟩) = 0 := by
        rw [hfvv2, dif_neg]; simp
      rw [hl, smul_zero, add_zero]
      refine Finset.sum_congr rfl (fun a _ => ?_)
      rw [hfvv2, dif_pos (by simpa using a.isLt)]
      exact congrArg _ (congrArg (fun cc : Fin (sz' i) => mid i cc) (Fin.ext (by simp)))
    have hB : ∀ s : τ, ∑ a : Fin 1, c ⟨Sum.inr s, a⟩ • f (vv ⟨Sum.inr s, a⟩) = 0 := by
      intro s
      refine Finset.sum_eq_zero (fun a _ => ?_)
      rw [hvv, stringVec_inr, hfext, smul_zero]
    have happ2 : (∑ i : ι', ∑ a : Fin (sz' i + 1), c ⟨Sum.inl i, a⟩ • f (vv ⟨Sum.inl i, a⟩))
        + (∑ s : τ, ∑ a : Fin 1, c ⟨Sum.inr s, a⟩ • f (vv ⟨Sum.inr s, a⟩)) = 0 := happ
    simp only [hA, hB, Finset.sum_const_zero, add_zero] at happ2
    have hW0 : ∑ q : (Σ i : ι', Fin (sz' i)), c ⟨Sum.inl q.1, q.2.castSucc⟩ • b' q = 0 := by
      apply Submodule.injective_subtype W
      rw [map_sum, map_zero]
      simp only [map_smul, Submodule.subtype_apply]
      rw [Fintype.sum_sigma]
      exact happ2
    have hc1 : ∀ (i : ι') (a : Fin (sz' i)), c ⟨Sum.inl i, a.castSucc⟩ = 0 := by
      have h := (Fintype.linearIndependent_iff.mp b'.linearIndependent)
        (fun q => c ⟨Sum.inl q.1, q.2.castSucc⟩) hW0
      intro i a
      exact h ⟨i, a⟩
    rw [Fintype.sum_sigma, Fintype.sum_sum_type] at hc
    have hA2 : ∀ i : ι', ∑ a : Fin (sz' i + 1), c ⟨Sum.inl i, a⟩ • vv ⟨Sum.inl i, a⟩
        = c ⟨Sum.inl i, Fin.last (sz' i)⟩ • ((Bot i : N) : V) := by
      intro i
      rw [Fin.sum_univ_castSucc, hvvlast,
        Finset.sum_eq_zero (fun a _ => by rw [hc1 i a, zero_smul]), zero_add]
    have hB2 : ∀ s : τ, ∑ a : Fin 1, c ⟨Sum.inr s, a⟩ • vv ⟨Sum.inr s, a⟩
        = c ⟨Sum.inr s, (0 : Fin 1)⟩ • (((cB s : C) : N) : V) := by
      intro s
      rw [Fin.sum_univ_one, hvv, stringVec_inr, hext]
    have hc' : (∑ i : ι', ∑ a : Fin (sz' i + 1), c ⟨Sum.inl i, a⟩ • vv ⟨Sum.inl i, a⟩)
        + (∑ s : τ, ∑ a : Fin 1, c ⟨Sum.inr s, a⟩ • vv ⟨Sum.inr s, a⟩) = 0 := hc
    simp only [hA2, hB2] at hc'
    set x : N := ∑ i : ι', c ⟨Sum.inl i, Fin.last (sz' i)⟩ • Bot i with hx
    set y : C := ∑ s : τ, c ⟨Sum.inr s, (0 : Fin 1)⟩ • cB s with hy
    have hxy : x + (C.subtype y : N) = 0 := by
      apply Submodule.injective_subtype N
      rw [map_zero, map_add, hx, hy]
      simp only [map_sum, map_smul, Submodule.subtype_apply]
      exact hc'
    have hxP : x ∈ P := by
      rw [hx]
      exact Submodule.sum_mem _ (fun i _ =>
        Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩))
    have hzC : (C.subtype y : N) ∈ C := y.2
    have hx0 : x = 0 := by
      have hxC : x ∈ C := by
        have hxe : x = -(C.subtype y : N) := by
          rw [eq_neg_iff_add_eq_zero]; exact hxy
        rw [hxe]
        exact Submodule.neg_mem _ hzC
      exact (Submodule.disjoint_def.mp hC.disjoint) x hxP hxC
    have hy0 : y = 0 := by
      apply Submodule.injective_subtype C
      rw [map_zero]
      have := hxy
      rw [hx0, zero_add] at this
      exact this
    have hcLast : ∀ i : ι', c ⟨Sum.inl i, Fin.last (sz' i)⟩ = 0 :=
      (Fintype.linearIndependent_iff.mp hBotLI) _ (by rw [← hx]; exact hx0)
    have hcExt : ∀ (s : τ) (a : Fin 1), c ⟨Sum.inr s, a⟩ = 0 := by
      intro s a
      rw [Subsingleton.elim a (0 : Fin 1)]
      exact (Fintype.linearIndependent_iff.mp cB.linearIndependent) _
        (by rw [← hy]; exact hy0) s
    rintro ⟨(i | s), a⟩
    · refine Fin.lastCases ?_ ?_ a
      · exact hcLast i
      · intro d; exact hc1 i d
    · exact hcExt s a
  have hcard : Fintype.card
      (Σ i : ι' ⊕ τ, Fin (Sum.elim (fun i => sz' i + 1) (fun _ => 1) i))
      = Module.finrank K V := by
    have h1 : Module.finrank K (W : Type u) = ∑ i : ι', sz' i := by
      rw [Module.finrank_eq_card_basis b', Fintype.card_sigma]
      simp
    have h2 : Module.finrank K (N : Type u) = Fintype.card ι' + Fintype.card τ := by
      rw [← Submodule.finrank_add_eq_of_isCompl hC, hP, finrank_span_eq_card hBotLI,
        Module.finrank_eq_card_basis cB]
    have h3 := LinearMap.finrank_range_add_finrank_ker f
    rw [← hW, ← hN] at h3
    have hsum : (∑ _i : ι', Fintype.card (Fin (sz' _i + 1)))
        + (∑ _s : τ, Fintype.card (Fin 1)) = Module.finrank K V := by
      simp only [Fintype.card_fin]
      rw [Finset.sum_add_distrib]
      simp only [Finset.sum_const, Finset.card_univ, smul_eq_mul, mul_one]
      omega
    rw [Fintype.card_sigma, Fintype.sum_sum_type]
    exact hsum
  refine ⟨ι' ⊕ τ, inferInstance, Sum.elim (fun i => sz' i + 1) (fun _ => 1),
    basisOfLinearIndependentOfCardEqFinrank' vv hLI hcard, ?_, ?_⟩
  · rintro (i | s) <;> simp [hpos']
  · rintro (i | s) a
    · rw [coe_basisOfLinearIndependentOfCardEqFinrank', hvv, stringVec_inl']
      by_cases h0 : (a : ℕ) = 0
      · rw [dif_pos h0, hu i, dif_pos (by simp; have := hpos' i; omega), stringVec_inl',
          dif_neg (by simp)]
        exact congrArg (fun c : Fin (sz' i) => ((b' ⟨i, c⟩ : W) : V)) (Fin.ext (by simp [h0]))
      · rw [dif_neg h0, hfmid]
        by_cases h1 : (a : ℕ) - 1 + 1 < sz' i
        · rw [dif_pos h1, dif_pos (by simp; omega), stringVec_inl', dif_neg (by simp)]
          exact congrArg (fun c : Fin (sz' i) => ((b' ⟨i, c⟩ : W) : V)) (Fin.ext (by simp; omega))
        · rw [dif_neg h1, dif_neg (by simp; omega)]
    · rw [coe_basisOfLinearIndependentOfCardEqFinrank', hvv, stringVec_inr', hfext,
        dif_neg (by simp)]

theorem HefferonLinAlg.nilpotent_string_basis {K : Type*} [Field K] {V : Type*} [AddCommGroup V] [Module K V]
    [FiniteDimensional K V] (f : Module.End K V) (hf : IsNilpotent f) :
    ∃ (k : ℕ) (sz : Fin k → ℕ) (b : Module.Basis (Σ i : Fin k, Fin (sz i)) K V),
      (∀ i, 0 < sz i) ∧
        ∀ (i : Fin k) (a : Fin (sz i)),
          f (b ⟨i, a⟩) =
            if h : (a : ℕ) + 1 < sz i then b ⟨i, ⟨(a : ℕ) + 1, h⟩⟩ else 0 := by
  classical
  obtain ⟨ι, instι, sz, b, hpos, hstr⟩ := hasStringBasis_aux K (Module.finrank K V) f rfl hf
  letI : Fintype ι := instι
  set e := Fintype.equivFin ι with he
  refine ⟨Fintype.card ι, fun j => sz (e.symm j), ?_⟩
  set E := Equiv.sigmaCongrLeft (β := fun i : ι => Fin (sz i)) e.symm with hE
  refine ⟨b.reindex E.symm, fun j => hpos _, ?_⟩
  intro j a
  rw [Module.Basis.reindex_apply, Equiv.symm_symm]
  have hEa : E ⟨j, a⟩ = ⟨e.symm j, a⟩ := rfl
  rw [hEa, hstr]
  by_cases h : (a : ℕ) + 1 < sz (e.symm j)
  · rw [dif_pos h, dif_pos h, Module.Basis.reindex_apply, Equiv.symm_symm]
    rfl
  · rw [dif_neg h, dif_neg h]

-- Prove2me | solution 1 for HefferonLinAlg.jordan_string_basis
-- status  : ACCEPTED   (prove)
-- author  : @tianyipeng
-- created : 2026-08-07T15:13:18.777987+00:00
-- url     : https://prove2.me/submissions/39e0cffc-4fb5-451d-9ffb-d2e5b3823417


open Module

theorem HefferonLinAlg.jordan_string_basis {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    (f : Module.End ℂ V) :
    ∃ (k : ℕ) (sz : Fin k → ℕ) (lam : Fin k → ℂ)
      (b : Module.Basis (Σ i : Fin k, Fin (sz i)) ℂ V),
      (∀ i, 0 < sz i) ∧
        ∀ (i : Fin k) (a : Fin (sz i)),
          f (b ⟨i, a⟩) =
            lam i • b ⟨i, a⟩ +
              (if h : (a : ℕ) + 1 < sz i then b ⟨i, ⟨(a : ℕ) + 1, h⟩⟩ else 0) := by
  classical
  have hint : DirectSum.IsInternal (fun μ : ℂ => f.maxGenEigenspace μ) := by
    rw [DirectSum.isInternal_submodule_iff_iSupIndep_and_iSup_eq_top]
    exact ⟨f.independent_maxGenEigenspace, f.iSup_maxGenEigenspace_eq_top⟩
  have hmaps : ∀ μ : ℂ, Set.MapsTo (f - algebraMap ℂ (Module.End ℂ V) μ)
      ↑(f.maxGenEigenspace μ) ↑(f.maxGenEigenspace μ) := fun μ =>
    Module.End.mapsTo_maxGenEigenspace_of_comm (Algebra.mul_sub_algebraMap_commutes f μ) μ
  have hnil : ∀ μ : ℂ,
      IsNilpotent ((f - algebraMap ℂ (Module.End ℂ V) μ).restrict (hmaps μ)) := fun μ =>
    Module.End.isNilpotent_restrict_maxGenEigenspace_sub_algebraMap f μ
  choose kk ss bb hpos0 hstr0 using fun μ : ℂ =>
    HefferonLinAlg.nilpotent_string_basis _ (hnil μ)
  set B := hint.collectedBasis bb with hB
  letI : Fintype (Σ μ : ℂ, Σ i : Fin (kk μ), Fin (ss μ i)) :=
    FiniteDimensional.fintypeBasisIndex B
  letI : Fintype (Σ μ : ℂ, Fin (kk μ)) :=
    Fintype.ofInjective
      (fun p : Σ μ : ℂ, Fin (kk μ) =>
        (⟨p.1, ⟨p.2, ⟨0, hpos0 p.1 p.2⟩⟩⟩ : Σ μ : ℂ, Σ i : Fin (kk μ), Fin (ss μ i)))
      (by
        rintro ⟨μ, i⟩ ⟨ν, j⟩ h
        simp only [Sigma.mk.injEq] at h
        obtain ⟨rfl, h2⟩ := h
        simp only [heq_eq_eq, Sigma.mk.injEq] at h2
        obtain ⟨rfl, -⟩ := h2
        rfl)
  set eS := Fintype.equivFin (Σ μ : ℂ, Fin (kk μ)) with heS
  refine ⟨Fintype.card (Σ μ : ℂ, Fin (kk μ)),
    fun j => ss (eS.symm j).1 (eS.symm j).2, fun j => (eS.symm j).1, ?_⟩
  set E := (Equiv.sigmaCongrLeft
      (β := fun p : (Σ μ : ℂ, Fin (kk μ)) => Fin (ss p.1 p.2)) eS.symm).trans
      (Equiv.sigmaAssoc (fun (μ : ℂ) (i : Fin (kk μ)) => Fin (ss μ i))) with hE
  refine ⟨B.reindex E.symm, fun j => hpos0 _ _, ?_⟩
  intro j a
  have hcoe : ∀ (c : Fin (Fintype.card (Σ μ : ℂ, Fin (kk μ))))
      (d : Fin (ss (eS.symm c).1 (eS.symm c).2)),
      (B.reindex E.symm) ⟨c, d⟩ = ((bb (eS.symm c).1 ⟨(eS.symm c).2, d⟩ : _) : V) := by
    intro c d
    rw [Module.Basis.reindex_apply, Equiv.symm_symm, hB,
      DirectSum.IsInternal.collectedBasis_coe]
    rfl
  rw [hcoe]
  have hs := hstr0 (eS.symm j).1 (eS.symm j).2 a
  have key : ∀ w : f.maxGenEigenspace (eS.symm j).1,
      (((f - algebraMap ℂ (Module.End ℂ V) (eS.symm j).1).restrict (hmaps _) w : _) : V)
        = f (w : V) - (eS.symm j).1 • (w : V) := fun w => rfl
  by_cases h : (a : ℕ) + 1 < ss (eS.symm j).1 (eS.symm j).2
  · rw [dif_pos h] at hs
    have := congrArg Subtype.val hs
    rw [key] at this
    rw [dif_pos h, hcoe, ← this]
    abel
  · rw [dif_neg h] at hs
    have := congrArg Subtype.val hs
    rw [key] at this
    rw [dif_neg h, add_zero, ← sub_eq_zero]
    exact this

-- Prove2me | solution 1 for HefferonLinAlg.change_of_basis_gives_similar_matrices
-- status  : ACCEPTED   (prove)
-- author  : @Harry_Xu
-- created : 2026-08-05T15:45:23.931521+00:00
-- url     : https://prove2.me/submissions/b87ce30e-0382-4e3e-9618-631025c219d4


open Matrix

theorem HefferonLinAlg.change_of_basis_gives_similar_matrices
    {K : Type*} [Field K] {n : ℕ} {V : Type*} [AddCommGroup V] [Module K V]
    (B C : Module.Basis (Fin n) K V) (t : V →ₗ[K] V) :
    ∃ P : Matrix (Fin n) (Fin n) K, IsUnit P.det ∧
      LinearMap.toMatrix C C t = P⁻¹ * LinearMap.toMatrix B B t * P := by
  classical
  refine ⟨B.toMatrix C, ?_, ?_⟩
  · exact Matrix.isUnit_det_of_left_inverse
      (Module.Basis.toMatrix_mul_toMatrix_flip C B)
  · rw [Matrix.inv_eq_left_inv (Module.Basis.toMatrix_mul_toMatrix_flip C B)]
    exact (basis_toMatrix_mul_linearMap_toMatrix_mul_basis_toMatrix C B C B t).symm

-- Prove2me | solution 1 for HefferonLinAlg.jordan_form_exists
-- status  : ACCEPTED   (prove)
-- author  : @tianyipeng
-- created : 2026-08-07T15:08:21.660363+00:00
-- url     : https://prove2.me/submissions/44d5d463-2d23-47f4-925f-099af167ce5d


open Matrix
open HefferonLinAlg

private theorem toMatrix_reindex_basis {K : Type*} [Field K] {n : ℕ}
    {J : Type*} [Fintype J] [DecidableEq J] {V : Type*} [AddCommGroup V] [Module K V]
    (b : Module.Basis J K V) (e : Fin n ≃ J) (g : V →ₗ[K] V) :
    LinearMap.toMatrix (b.reindex e.symm) (b.reindex e.symm) g
      = Matrix.reindex e.symm e.symm (LinearMap.toMatrix b b g) := by
  ext i j
  simp [LinearMap.toMatrix_apply, Module.Basis.reindex_apply,
    Matrix.reindex_apply, Matrix.submatrix_apply]

private theorem jsigma_eq_iff {k : ℕ} {sz : Fin k → ℕ} (i j : Fin k)
    (x : Fin (sz i)) (y : Fin (sz j)) :
    ((⟨i, x⟩ : Σ i : Fin k, Fin (sz i)) = ⟨j, y⟩) ↔ (i = j ∧ (x : ℕ) = (y : ℕ)) := by
  rw [Sigma.mk.injEq]
  constructor
  · rintro ⟨rfl, h⟩
    exact ⟨rfl, congrArg Fin.val (eq_of_heq h)⟩
  · rintro ⟨rfl, h⟩
    exact ⟨rfl, heq_of_eq (Fin.ext h)⟩

theorem HefferonLinAlg.jordan_form_exists {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ) : HasJordanForm A := by
  classical
  obtain ⟨k, sz, lam, b, hpos, hstr⟩ :=
    HefferonLinAlg.jordan_string_basis (Matrix.toLinAlgEquiv' A)
  refine ⟨k, sz, lam, hpos, ?_⟩
  have hcard : Fintype.card (jordanIndex sz) = n := by
    have h := Module.finrank_eq_card_basis b
    rw [Module.finrank_pi, Fintype.card_fin] at h
    exact h.symm
  refine ⟨(Fintype.equivFinOfCardEq hcard).symm, ?_⟩
  set e : Fin n ≃ jordanIndex sz := (Fintype.equivFinOfCardEq hcard).symm with he
  obtain ⟨P, hP, hPeq⟩ := HefferonLinAlg.change_of_basis_gives_similar_matrices
      (Pi.basisFun ℂ (Fin n)) (b.reindex e.symm) (Matrix.toLinAlgEquiv' A)
  refine ⟨P, hP, ?_⟩
  have hBA : LinearMap.toMatrix (Pi.basisFun ℂ (Fin n)) (Pi.basisFun ℂ (Fin n))
      (Matrix.toLinAlgEquiv' A) = A := by
    rw [LinearMap.toMatrix_eq_toMatrix']
    exact LinearMap.toMatrix'_toLin' A
  rw [hBA] at hPeq
  rw [← hPeq, toMatrix_reindex_basis]
  congr 1
  ext p q
  obtain ⟨i, x⟩ := p
  obtain ⟨j, y⟩ := q
  rw [LinearMap.toMatrix_apply, hstr]
  by_cases hij : i = j
  · subst hij
    rw [jordanMatrix_apply_same, jordanBlock_apply]
    by_cases hy : (y : ℕ) + 1 < sz i
    · rw [dif_pos hy]
      simp only [map_add, Finsupp.add_apply, map_smul, Finsupp.smul_apply,
        Module.Basis.repr_self, Finsupp.single_apply, smul_eq_mul, jsigma_eq_iff,
        Fin.ext_iff, true_and, and_true, eq_self_iff_true]
      split_ifs with h1 h2 h3 <;> first
        | (exfalso; omega)
        | simp
        | ring
    · rw [dif_neg hy, add_zero]
      have hx : ¬ ((x : ℕ) = (y : ℕ) + 1) := by
        have := x.2
        omega
      simp only [map_add, Finsupp.add_apply, map_smul, Finsupp.smul_apply,
        Module.Basis.repr_self, Finsupp.single_apply, smul_eq_mul, jsigma_eq_iff,
        Fin.ext_iff, true_and, Finsupp.coe_zero, Pi.zero_apply, add_zero]
      split_ifs with h1 h2 <;> first
        | (exfalso; omega)
        | simp
        | ring
  · rw [jordanMatrix_apply_ne _ _ _ _ hij]
    by_cases hy : (y : ℕ) + 1 < sz j
    · rw [dif_pos hy]
      simp only [map_add, Finsupp.add_apply, map_smul, Finsupp.smul_apply,
        Module.Basis.repr_self, Finsupp.single_apply, smul_eq_mul, jsigma_eq_iff]
      rw [if_neg (by tauto), if_neg (by tauto)]
      ring
    · rw [dif_neg hy, add_zero]
      simp only [map_add, Finsupp.add_apply, map_smul, Finsupp.smul_apply,
        Module.Basis.repr_self, Finsupp.single_apply, smul_eq_mul, jsigma_eq_iff,
        Finsupp.coe_zero, Pi.zero_apply, add_zero]
      rw [if_neg (by tauto)]
      ring

end FormalPediaJordanPort

namespace TriangleTensorNetwork

section RegularEndpoint

open Matrix Polynomial

private def basisConjugationAlgHom {n : ℕ}
    (V U : Matrix (Fin n) (Fin n) ℂ) (hVU : V * U = 1) (hUV : U * V = 1) :
    Matrix (Fin n) (Fin n) ℂ →ₐ[ℂ] Matrix (Fin n) (Fin n) ℂ where
  toFun T := U * T * V
  map_one' := by simpa using hUV
  map_mul' T S := by
    calc
      U * (T * S) * V = U * T * (V * U) * S * V := by
        rw [hVU, Matrix.mul_one, Matrix.mul_assoc U T S]
      _ = (U * T * V) * (U * S * V) := by simp only [Matrix.mul_assoc]
  map_zero' := by simp
  map_add' T S := by simp [Matrix.mul_add, Matrix.add_mul]
  commutes' c := by
    rw [← Algebra.commutes c U, Matrix.mul_assoc, hUV, Matrix.mul_one]

/-- A regular pencil in identity chart belongs to the triangle tensor variety
when its characteristic polynomial is a power of a degree-`a` annihilator. -/
theorem identityFirstPencil_mem_network_of_charpoly_and_aeval {n a b : ℕ}
    (T : Matrix (Fin n) (Fin n) ℂ) (q : ℂ[X]) (hq : q ≠ 0) (hdeg : q.natDegree = a)
    (hchar : T.charpoly = q ^ b) (ha : Polynomial.aeval T q = 0) :
    identityFirstPencil T ∈ network a b := by
  classical
  obtain ⟨k, sz, eig, hpos, e, V, hV, hconj⟩ := HefferonLinAlg.jordan_form_exists T
  let J := blockDiagonal' (fun j => chainMatrix (fun _ : Fin (sz j) => eig j))
  let E := Matrix.reindexAlgEquiv ℂ ℂ e.symm
  have hr : V⁻¹ * T * V = E J := hconj
  have hVU : V * V⁻¹ = 1 := Matrix.mul_nonsing_inv _ hV
  have hUV : V⁻¹ * V = 1 := Matrix.nonsing_inv_mul _ hV
  have hJchar : J.charpoly = q ^ b := by
    calc
      J.charpoly = (E J).charpoly := (Matrix.charpoly_reindex e.symm J).symm
      _ = q ^ b := by
        rw [← hr, Matrix.charpoly_mul_comm (V⁻¹ * T) V, ← Matrix.mul_assoc,
          hVU, Matrix.one_mul, hchar]
  have hJa : Polynomial.aeval J q = 0 := by
    apply E.injective
    rw [map_zero, ← Polynomial.aeval_algHom_apply E, ← hr]
    let F := basisConjugationAlgHom V V⁻¹ hVU hUV
    change Polynomial.aeval (F T) q = 0
    rw [Polynomial.aeval_algHom_apply F, ha, map_zero]
  have hJ := jordan_mem_network_of_charpoly_and_aeval sz eig hpos q hq hdeg hJchar hJa
  have hE : (fun s => (identityFirstPencil J s).submatrix e e) =
      identityFirstPencil (E J) := by
    funext s
    by_cases hs : s = 0
    · simp [identityFirstPencil, hs, Matrix.submatrix_one_equiv e]
    · simp only [identityFirstPencil, hs, if_false]
      rfl
  have hE' := submatrix_mem_network e e hJ
  rw [hE] at hE'
  have hS : sandwich V V⁻¹ (identityFirstPencil (E J)) = identityFirstPencil T := by
    funext s
    by_cases hs : s = 0
    · simp [identityFirstPencil, sandwich, hs, hVU]
    · simp only [identityFirstPencil, sandwich, hs, if_false]
      rw [← hr]
      calc
        V * (V⁻¹ * T * V) * V⁻¹ = (V * V⁻¹) * T * (V * V⁻¹) := by
          simp only [Matrix.mul_assoc]
        _ = T := by simp [hVU]
  rw [← hS]
  exact sandwich_mem_network V V⁻¹ hE'

/-- The normalized regular divisor criterion over the complex numbers. -/
theorem normalized_regular_divisor_mem_network {a b : ℕ} (ha : 0 < a) (hb : 1 < b)
    (P : Pencil (Fin (a*b)) (Fin (a*b)) ℂ) (hP : P 0 = 1)
    (hDiv : HasBinaryDivisor a b P) : P ∈ network a b := by
  classical
  obtain ⟨q, hq, hdeg, hchar, hann⟩ := regular_divisor_monic_annihilator ha hb P hP hDiv
  have hT := identityFirstPencil_mem_network_of_charpoly_and_aeval (-P 1) q
    hq.ne_zero hdeg hchar hann
  have h := mixSlices_mem_network (Matrix.diagonal (![1,-1] : Fin 2 → ℂ)) hT
  have he : mixSlices (Matrix.diagonal (![1,-1] : Fin 2 → ℂ))
      (identityFirstPencil (-P 1)) = P := by
    funext s
    fin_cases s
    · simp [mixSlices, identityFirstPencil, Fin.sum_univ_two, hP]
    · simp [mixSlices, identityFirstPencil, Fin.sum_univ_two]
  rwa [he] at h

end RegularEndpoint

end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

open Matrix

/-- The stated divisor test suffices for every regular critical square pencil over ℂ. -/
theorem critical_regular_divisor_mem_network {a b : ℕ} (ha : 0 < a) (hb : 0 < b)
    (P : Pencil (Fin (a*b)) (Fin (a*b)) ℂ) (hreg : (binaryPencil P).det ≠ 0)
    (hdiv : HasBinaryDivisor a b P) : P ∈ network a b := by
  by_cases h : b = 1
  · subst b
    apply (network_middle_one_iff_flattening_ranks).mpr
    exact ⟨by simpa using Matrix.rank_le_card_height (horizontal P),
      by simpa using Matrix.rank_le_card_width (vertical P)⟩
  · obtain ⟨Q, hQ0, hQd, hN⟩ := exists_regular_identity_chart (Nat.mul_pos ha hb) P hreg hdiv
    exact hN.mp (normalized_regular_divisor_mem_network ha (by omega) Q hQ0 hQd)

/-- In critical size with a nonzero determinant, the stated effective Macaulay
equations characterize the entire network. The flattening bounds hold by size. -/
theorem critical_regular_iff_exact_equations {a b : ℕ} (ha : 0 < a) (hb : 0 < b)
    (P : Pencil (Fin (a*b)) (Fin (a*b)) ℂ) (hreg : (binaryPencil P).det ≠ 0) :
    P ∈ network a b ↔ ∀ r c, MvPolynomial.eval (coordinates P)
      (macaulayEquation (divisorEquationDegree a b) (divisorEliminationDegree a b)
        (divisorEquation a b) r c) = 0 := by
  constructor
  · intro h
    exact (network_satisfies_exact_equations ha hb h).2.2
  · intro h
    exact critical_regular_divisor_mem_network ha hb P hreg
      ((hasBinaryDivisor_iff_exact_macaulay_equations ha hb P).mpr h)

end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

open Matrix
open scoped Polynomial

variable {𝕜 : Type*} [Field 𝕜]

section SingularPair

/-- A subdiagonal shift sends the j-th coordinate vector to the (j+1)-st. -/
def chainShift (n : ℕ) : Matrix (Fin n) (Fin n) 𝕜 :=
  Matrix.of fun i j => if i.val = j.val + 1 then 1 else 0

/-- The singular pair of a left chain of length `u` and a right chain of length `v`,
on their common square size `u+v+1`. Row and column `u` are the two unpaired coordinates. -/
def markedSingularPair (u v : ℕ) : Pencil (Fin (u+v+1)) (Fin (u+v+1)) 𝕜 :=
  fun s => if s = 0 then diagonal (fun i => if i.val = u then 0 else 1) else chainShift _

/-- The normalized regular staircase pencil with feedback `F`. -/
def staircasePencil {n : ℕ} (F : Matrix (Fin n) (Fin n) 𝕜) : Pencil (Fin n) (Fin n) 𝕜 :=
  fun s => if s = 0 then 1 else chainShift n + F

/-- `F` has feedback from the marked coordinate onward to that coordinate or earlier. -/
def IsStaircaseFeedback {n : ℕ} (u : ℕ) (F : Matrix (Fin n) (Fin n) 𝕜) : Prop :=
  ∀ i j, F i j ≠ 0 → i.val ≤ u ∧ u ≤ j.val

private def staircaseLeft {n : ℕ} (u : ℕ) (t : 𝕜) : Matrix (Fin n) (Fin n) 𝕜 :=
  diagonal (fun i => if i.val ≤ u then t else 1)

private def staircaseRight {n : ℕ} (u : ℕ) (t : 𝕜) : Matrix (Fin n) (Fin n) 𝕜 :=
  diagonal (fun j => if j.val < u then t⁻¹ else 1)

private theorem staircaseLeft_isUnit {n u : ℕ} {t : 𝕜} (ht : t ≠ 0) :
    IsUnit (staircaseLeft (n := n) u t) := by
  classical
  rw [staircaseLeft, Matrix.isUnit_iff_isUnit_det, Matrix.det_diagonal, isUnit_iff_ne_zero]
  apply Finset.prod_ne_zero_iff.mpr
  intro i _
  by_cases h : i.val ≤ u <;> simp [h, ht]

private theorem staircaseRight_isUnit {n u : ℕ} {t : 𝕜} (ht : t ≠ 0) :
    IsUnit (staircaseRight (n := n) u t) := by
  classical
  rw [staircaseRight, Matrix.isUnit_iff_isUnit_det, Matrix.det_diagonal, isUnit_iff_ne_zero]
  apply Finset.prod_ne_zero_iff.mpr
  intro i _
  by_cases h : i.val < u <;> simp [h, ht]

private noncomputable def staircaseCurve {n : ℕ} (u : ℕ) (F : Matrix (Fin n) (Fin n) 𝕜) :
    Pencil (Fin n) (Fin n) (Polynomial 𝕜) :=
  fun s => if s = 0 then diagonal (fun i => if i.val = u then Polynomial.X else 1)
    else (chainShift n : Matrix (Fin n) (Fin n) 𝕜).map Polynomial.C +
      (Polynomial.X : Polynomial 𝕜) • F.map Polynomial.C

private theorem staircaseCurve_eval {n u : ℕ} (F : Matrix (Fin n) (Fin n) 𝕜) (t : 𝕜) :
    (fun s => (staircaseCurve u F s).map (Polynomial.evalRingHom t)) =
      fun s => if s = 0 then diagonal (fun i => if i.val = u then t else 1)
        else chainShift n + t • F := by
  funext s
  by_cases hs : s = 0
  · ext i j : 1
    by_cases hij : i = j
    · subst j
      by_cases hi : i.val = u <;> simp [staircaseCurve, hs, Matrix.map_apply, hi]
    · simp [staircaseCurve, hs, Matrix.map_apply, hij]
  · ext i j : 1
    simp [staircaseCurve, hs, Matrix.map_apply, smul_eq_mul]
    exact mul_comm _ _

private theorem staircaseCurve_sandwich {n u : ℕ} (F : Matrix (Fin n) (Fin n) 𝕜)
    (hF : IsStaircaseFeedback u F) (t : 𝕜) (ht : t ≠ 0) :
    (fun s => (staircaseCurve u F s).map (Polynomial.evalRingHom t)) =
      sandwich (staircaseLeft u t) (staircaseRight u t) (staircasePencil F) := by
  rw [staircaseCurve_eval]
  funext s
  by_cases hs : s = 0
  · simp only [hs, if_pos, sandwich, staircaseLeft, staircaseRight, staircasePencil,
      Matrix.mul_one, Matrix.diagonal_mul_diagonal]
    congr 1
    funext i
    by_cases h₁ : i.val = u
    · simp [h₁]
    · by_cases h₂ : i.val < u
      · have h₃ : i.val ≤ u := by omega
        simp [h₁,h₂,h₃, ht]
      · have h₃ : ¬ i.val ≤ u := by omega
        simp [h₁,h₂,h₃]
  · ext i j : 1
    simp only [hs, if_false, sandwich, staircaseLeft, staircaseRight, staircasePencil,
      Matrix.diagonal_mul, Matrix.mul_diagonal, Matrix.add_apply, Matrix.smul_apply,
      mul_add, add_mul, smul_eq_mul]
    have hshift : (if i.val ≤ u then t else 1) * chainShift n i j *
        (if j.val < u then t⁻¹ else 1) = chainShift n i j := by
      by_cases h : i.val = j.val+1
      · by_cases hj : j.val < u
        · simp [chainShift,h,hj,ht]
        · simp [chainShift,h,hj]
      · simp [chainShift,h]
    have hfeedback : (if i.val ≤ u then t else 1) * F i j *
        (if j.val < u then t⁻¹ else 1) = t * F i j := by
      by_cases h : F i j = 0
      · simp [h]
      · obtain ⟨hi,hj⟩ := hF i j h
        simp [hi, Nat.not_lt.mpr hj]
    rw [hshift,hfeedback]

/-- One singular-chain pair is a specialization of strict sandwiches of the same
regular staircase pencil. This proof uses a single polynomial curve. -/
theorem markedSingularPair_mem_staircase_orbit_closure [Infinite 𝕜] (u v : ℕ)
    (F : Matrix (Fin (u+v+1)) (Fin (u+v+1)) 𝕜) (hF : IsStaircaseFeedback u F) :
    markedSingularPair u v ∈ zariskiClosure
      { P | ∃ L R : (Matrix (Fin (u+v+1)) (Fin (u+v+1)) 𝕜)ˣ,
          sandwich L.val R.val (staircasePencil F) = P } := by
  let S : Set (Pencil (Fin (u+v+1)) (Fin (u+v+1)) 𝕜) :=
    { P | ∃ L R : (Matrix (Fin (u+v+1)) (Fin (u+v+1)) 𝕜)ˣ,
        sandwich L.val R.val (staircasePencil F) = P }
  have hcurve := pencilCurve_mem_zariskiClosure (staircaseCurve u F)
    (Polynomial.X : Polynomial 𝕜) Polynomial.X_ne_zero S ?_ 0
  · rw [staircaseCurve_eval] at hcurve
    change markedSingularPair u v ∈ zariskiClosure S
    unfold markedSingularPair
    simpa only [zero_smul, add_zero] using hcurve
  · intro t ht
    have ht' : t ≠ 0 := by simpa using ht
    rw [staircaseCurve_sandwich F hF t ht']
    obtain ⟨L,hL⟩ := staircaseLeft_isUnit (n := u+v+1) (u := u) ht'
    obtain ⟨R,hR⟩ := staircaseRight_isUnit (n := u+v+1) (u := u) ht'
    exact ⟨L,R,by rw [hL,hR]⟩

end SingularPair


end TriangleTensorNetwork


namespace TriangleTensorNetwork

open Matrix
open scoped BigOperators

variable {𝕜 V : Type*} [Field 𝕜] [AddCommGroup V] [Module 𝕜 V]

private def staircaseHorner (u n : ℕ) (w : ℕ → V) (c : ℕ → 𝕜) (j : ℕ) : V :=
  w j - ∑ k ∈ Finset.Ico u j, c (n - j + k) • w k

private theorem staircaseHorner_le {u n j : ℕ} (w : ℕ → V) (c : ℕ → 𝕜) (hj : j ≤ u) :
    staircaseHorner u n w c j = w j := by
  simp [staircaseHorner, Finset.Ico_eq_empty_of_le hj]

private theorem map_staircaseHorner {u n j : ℕ} (f : Module.End 𝕜 V) (w : ℕ → V)
    (c : ℕ → 𝕜) (hw : ∀ i, f (w i) = w (i + 1)) (hu : u ≤ j) (hj : j + 1 ≤ n) :
    f (staircaseHorner u n w c j) = staircaseHorner u n w c (j+1) +
      c (n - (j+1) + u) • w u := by
  have hreindex : (∑ k ∈ Finset.Ico u j, c (n-j+k) • w (k+1)) =
      ∑ k ∈ Finset.Ico (u+1) (j+1), c (n-(j+1)+k) • w k := by
    rw [← Finset.sum_Ico_add' (fun k => c (n-(j+1)+k) • w k) u j 1]
    apply Finset.sum_congr rfl
    intro k _
    congr 2
    omega
  simp only [staircaseHorner, map_sub, map_sum, map_smul, hw]
  rw [hreindex, Finset.sum_eq_sum_Ico_succ_bot (by omega : u < j+1)]
  abel

private theorem staircaseHorner_last {u n : ℕ} (w : ℕ → V) (c : ℕ → 𝕜)
    (hu : u < n) (hw : w n = ∑ k ∈ Finset.range n, c k • w k) :
    staircaseHorner u n w c n = ∑ k ∈ Finset.range u, c k • w k := by
  have hsplit := Finset.sum_range_add (fun k => c k • w k) u (n-u)
  rw [Nat.add_sub_of_le hu.le] at hsplit
  have htail : (∑ x ∈ Finset.range (n-u), c (u+x) • w (u+x)) =
      ∑ x ∈ Finset.Ico u n, c x • w x := by
    simpa only [zero_add, Nat.sub_add_cancel hu.le, Nat.Ico_zero_eq_range] using
      (Finset.sum_Ico_add (fun k => c k • w k) 0 (n-u) u)
  -- Split the original coordinate expansion at the marked position.
  simp only [staircaseHorner, Nat.sub_self, zero_add]
  rw [hw,hsplit,htail]
  abel

/-- A cyclic endomorphism admits a basis in which only the specified feedback
rectangle can differ from the subdiagonal shift. -/
theorem exists_staircase_cyclic_basis (u v : ℕ) (f : Module.End 𝕜 V) (z : V)
    (B : Module.Basis (Fin (u+v+1)) 𝕜 V)
    (hB : ∀ i, B i = (f ^ (i : ℕ)) z) :
    ∃ B' : Module.Basis (Fin (u+v+1)) 𝕜 V,
      IsStaircaseFeedback u (LinearMap.toMatrix B' B' f - chainShift (u+v+1)) := by
  classical
  let n := u+v+1
  let w : ℕ → V := fun j => (f ^ j) z
  let c : ℕ → 𝕜 := fun k => if hk : k < n then B.repr (w n) ⟨k,hk⟩ else 0
  let e : ℕ → V := staircaseHorner u n w c
  have hgu : u < n := by dsimp [n]; omega
  have hshift (i : ℕ) : f (w i) = w (i+1) := by simp [w,pow_succ']
  have hexpand : w n = ∑ k ∈ Finset.range n, c k • w k := by
    rw [← Fin.sum_univ_eq_sum_range]
    rw [← B.sum_repr (w n)]
    apply Finset.sum_congr rfl
    intro i _
    rw [hB i]
    simp [c,w]
  let W := Submodule.span 𝕜 (Set.range fun i : Fin n => e i.val)
  have hemem (j : ℕ) (hj : j < n) : e j ∈ W :=
    Submodule.subset_span ⟨⟨j,hj⟩,rfl⟩
  have hwmem : ∀ j < n, w j ∈ W := by
    intro j
    induction j using Nat.strong_induction_on with
    | h j ih =>
      intro hn
      have hsum : (∑ k ∈ Finset.Ico u j, c (n-j+k) • w k) ∈ W := by
        apply Submodule.sum_mem
        intro k hk
        have hkj := (Finset.mem_Ico.mp hk).2
        exact W.smul_mem _ (ih k hkj (hkj.trans hn))
      convert W.add_mem (hemem j hn) hsum using 1
      dsimp [e,staircaseHorner]
      abel
  have hspan : ⊤ ≤ W := by
    rw [← B.span_eq]
    apply Submodule.span_le.mpr
    rintro _ ⟨i, rfl⟩
    rw [hB i]
    exact hwmem i.val i.isLt
  let B' : Module.Basis (Fin n) 𝕜 V := basisOfTopLeSpanOfCardEqFinrank
     (fun i : Fin n => e i.val) hspan (Module.finrank_eq_card_basis B).symm
  have hB' (i : Fin n) : B' i = e i.val := by
    exact congrFun (coe_basisOfTopLeSpanOfCardEqFinrank _ _ _) i
  refine ⟨B',?_⟩
  intro i j hij
  by_contra! h
  apply hij
  rw [Matrix.sub_apply, sub_eq_zero, LinearMap.toMatrix_apply, chainShift, Matrix.of_apply, hB']
  by_cases hj : j.val + 1 < n
  · let j' : Fin n := ⟨j.val+1,hj⟩
    have hji : i.val = j.val+1 ↔ j' = i := by
      constructor
      · intro he; exact Fin.ext he.symm
      · intro he; exact (congrArg Fin.val he).symm
    rw [if_congr hji rfl rfl]
    by_cases hjle : j.val < u
    · have he : f (e j.val) = e (j.val+1) := by
        dsimp only [e]
        rw [staircaseHorner_le w c hjle.le, hshift, staircaseHorner_le w c (by omega)]
      rw [he, ← hB' j', Module.Basis.repr_self, Finsupp.single_apply]
    · have hi : u < i.val := by omega
      have hback := map_staircaseHorner f w c hshift (show u ≤ j.val by omega) hj.le
      let u' : Fin n := ⟨u,hgu⟩
      have hu' : u' ≠ i := by exact fun he => hi.ne (congrArg Fin.val he)
      have hwu : w u = B' u' := by rw [hB']; exact (staircaseHorner_le w c le_rfl).symm
      change f (e j.val) = e (j.val+1) + _ at hback
      rw [hback, ← hB' j', hwu, map_add, Finsupp.add_apply, map_smul,
        Finsupp.smul_apply, Module.Basis.repr_self, Module.Basis.repr_self, Finsupp.single_apply,
        Finsupp.single_eq_of_ne' hu', smul_zero, add_zero]
  · have hj' : j.val + 1 = n := by have := j.isLt; omega
    have hi : u < i.val := by have := j.isLt; omega
    have hfalse : i.val ≠ j.val+1 := by have := i.isLt; omega
    rw [if_neg hfalse]
    have hback := map_staircaseHorner f w c hshift (show u ≤ j.val by omega) (show j.val+1 ≤ n by omega)
    change f (e j.val) = e (j.val+1) + _ at hback
    rw [hback,hj']
    have helast : e n = ∑ k ∈ Finset.range u, c k • w k :=
      staircaseHorner_last w c hgu hexpand
    rw [helast,map_add,Finsupp.add_apply]
    have hwrepr (k : ℕ) (hk : k ≤ u) : B'.repr (w k) i = 0 := by
      let k' : Fin n := ⟨k,hk.trans_lt hgu⟩
      have hki : k' ≠ i := by
        intro he
        have heq : k = i.val := congrArg Fin.val he
        omega
      have hwk : w k = B' k' := by rw [hB']; exact (staircaseHorner_le w c hk).symm
      rw [hwk, Module.Basis.repr_self, Finsupp.single_eq_of_ne' hki]
    rw [map_smul,Finsupp.smul_apply,hwrepr u le_rfl,smul_zero,add_zero,map_sum]
    rw [Finsupp.finsetSum_apply]
    exact Finset.sum_eq_zero fun k hk => by
      rw [map_smul,Finsupp.smul_apply,hwrepr k (Finset.mem_range.mp hk).le,smul_zero]


end TriangleTensorNetwork


namespace TriangleTensorNetwork

open Matrix

variable {𝕜 i j r s k l : Type*} [Field 𝕜]

/-- Two pencils are strictly equivalent if one is obtained from the other by
invertible constant operations on the row and column spaces. -/
def strictOrbit [Fintype i] [Fintype j] [DecidableEq i] [DecidableEq j]
    (P : Pencil i j 𝕜) : Set (Pencil i j 𝕜) :=
  { Q | ∃ L : (Matrix i i 𝕜)ˣ, ∃ R : (Matrix j j 𝕜)ˣ, sandwich L.val R.val P = Q }

theorem zariskiClosure_mono {S T : Set (Pencil i j 𝕜)} (h : S ⊆ T) :
    zariskiClosure S ⊆ zariskiClosure T := by
  intro P hP f hf
  exact hP f fun Q hQ => hf Q (h hQ)

theorem zariskiClosure_of_subset_closed {S T : Set (Pencil i j 𝕜)}
    (h : S ⊆ zariskiClosure T) : zariskiClosure S ⊆ zariskiClosure T := by
  intro P hP f hf
  exact hP f fun Q hQ => h hQ f hf

/-- Polynomial substitutions of pencil coordinates respect closure. -/
theorem pencilSubstitution_mem_zariskiClosure (φ : Pencil i j 𝕜 → Pencil r s 𝕜)
    (lift : Coordinate r s → MvPolynomial (Coordinate i j) 𝕜)
    (hlift : ∀ P x, MvPolynomial.eval (coordinates P) (lift x) = coordinates (φ P) x)
    {S : Set (Pencil i j 𝕜)} {T : Set (Pencil r s 𝕜)}
    (hST : ∀ P ∈ S, φ P ∈ T) {P : Pencil i j 𝕜} (hP : P ∈ zariskiClosure S) :
    φ P ∈ zariskiClosure T := by
  intro f hf
  have heval (Q : Pencil i j 𝕜) :
      MvPolynomial.eval (coordinates Q) (MvPolynomial.bind₁ lift f) =
        MvPolynomial.eval (coordinates (φ Q)) f := by
    change MvPolynomial.aeval (coordinates Q) (MvPolynomial.bind₁ lift f) =
      MvPolynomial.aeval (coordinates (φ Q)) f
    rw [MvPolynomial.aeval_bind₁, show (fun x => MvPolynomial.aeval (coordinates Q) (lift x)) =
      coordinates (φ Q) from funext (hlift Q)]
  exact (heval P).symm.trans (hP _ fun Q hQ => (heval Q).trans (hf _ (hST Q hQ)))

/-- Constant row and column operations preserve closure whenever they preserve
the source set. -/
theorem sandwich_mem_zariskiClosure [Fintype i] [Fintype j]
    (L : Matrix r i 𝕜) (R : Matrix j s 𝕜)
    {S : Set (Pencil i j 𝕜)} {T : Set (Pencil r s 𝕜)}
    (hST : ∀ P ∈ S, sandwich L R P ∈ T)
    {P : Pencil i j 𝕜} (hP : P ∈ zariskiClosure S) :
    sandwich L R P ∈ zariskiClosure T := by
  let lift (x : Coordinate r s) : MvPolynomial (Coordinate i j) 𝕜 :=
    (L.map MvPolynomial.C * Matrix.of (fun (i₀ : i) (j₀ : j) => MvPolynomial.X (x.1, i₀, j₀)) *
      R.map MvPolynomial.C : Matrix r s (MvPolynomial (Coordinate i j) 𝕜)) x.2.1 x.2.2
  refine pencilSubstitution_mem_zariskiClosure (sandwich L R) lift ?_ hST hP
  intro Q x
  let f := MvPolynomial.eval (coordinates Q)
  change ((L.map MvPolynomial.C * Matrix.of (fun (i₀ : i) (j₀ : j) =>
    MvPolynomial.X (x.1, i₀, j₀)) * R.map MvPolynomial.C).map f) x.2.1 x.2.2 = _
  rw [Matrix.map_mul, Matrix.map_mul]
  have hL : (L.map MvPolynomial.C).map f = L := by ext; simp [f]
  have hR : (R.map MvPolynomial.C).map f = R := by ext; simp [f]
  have hQ : (Matrix.of (fun (i₀ : i) (j₀ : j) => MvPolynomial.X (x.1, i₀, j₀))).map f = Q x.1 := by
    ext
    simp [f, coordinates]
  rw [hL,hR,hQ]
  rfl

theorem strictOrbit_subset_of_mem [Fintype i] [Fintype j] [DecidableEq i] [DecidableEq j]
    {P Q : Pencil i j 𝕜} (h : Q ∈ strictOrbit P) : strictOrbit Q ⊆ strictOrbit P := by
  obtain ⟨A,B,rfl⟩ := h
  rintro T ⟨L,R,rfl⟩
  refine ⟨L*A,B*R,?_⟩
  funext x
  simp [sandwich, Matrix.mul_assoc]

theorem strictOrbit_mem_symm [Fintype i] [Fintype j] [DecidableEq i] [DecidableEq j]
    {P Q : Pencil i j 𝕜} (h : Q ∈ strictOrbit P) : P ∈ strictOrbit Q := by
  obtain ⟨L,R,rfl⟩ := h
  refine ⟨L⁻¹,R⁻¹,?_⟩
  funext x
  change L.inv * (L.val * P x * R.val) * R.inv = P x
  rw [← Matrix.mul_assoc L.inv (L.val * P x) R.val,
    ← Matrix.mul_assoc L.inv L.val (P x), L.inv_val, Matrix.one_mul,
    Matrix.mul_assoc, R.val_inv, Matrix.mul_one]

theorem strictOrbitClosure_trans [Fintype i] [Fintype j] [DecidableEq i] [DecidableEq j]
    {P Q T : Pencil i j 𝕜} (hT : T ∈ zariskiClosure (strictOrbit Q))
    (hQ : Q ∈ zariskiClosure (strictOrbit P)) : T ∈ zariskiClosure (strictOrbit P) := by
  apply zariskiClosure_of_subset_closed _ hT
  rintro W ⟨L,R,rfl⟩
  exact sandwich_mem_zariskiClosure L.val R.val
    (fun A hA => strictOrbit_subset_of_mem hA ⟨L,R,rfl⟩) hQ

/-- Block direct sum of pencils, keeping the two matrix coordinates separate. -/
def directSumPencil (P : Pencil i j 𝕜) (W : Pencil k l 𝕜) : Pencil (i ⊕ k) (j ⊕ l) 𝕜 :=
  fun x => Matrix.fromBlocks (P x) 0 0 (W x)

theorem directSum_mem_zariskiClosure (W : Pencil k l 𝕜)
    {S : Set (Pencil i j 𝕜)} {T : Set (Pencil (i ⊕ k) (j ⊕ l) 𝕜)}
    (hST : ∀ P ∈ S, directSumPencil P W ∈ T)
    {P : Pencil i j 𝕜} (hP : P ∈ zariskiClosure S) :
    directSumPencil P W ∈ zariskiClosure T := by
  let lift (x : Coordinate (i ⊕ k) (j ⊕ l)) : MvPolynomial (Coordinate i j) 𝕜 :=
    match x.2.1, x.2.2 with
    | .inl a, .inl b => MvPolynomial.X (x.1,a,b)
    | .inr a, .inr b => MvPolynomial.C (W x.1 a b)
    | _, _ => 0
  refine pencilSubstitution_mem_zariskiClosure (fun P => directSumPencil P W) lift ?_ hST hP
  rintro Q ⟨x,a,b⟩
  cases a <;> cases b <;> simp [lift, coordinates, directSumPencil]

private def extendBlockUnit [Fintype i] [Fintype k] [DecidableEq i] [DecidableEq k]
    (U : (Matrix i i 𝕜)ˣ) : (Matrix (i ⊕ k) (i ⊕ k) 𝕜)ˣ where
  val := Matrix.fromBlocks U.val 0 0 1
  inv := Matrix.fromBlocks U.inv 0 0 1
  val_inv := by
    simp [fromBlocks_multiply]
  inv_val := by
    simp [fromBlocks_multiply]

theorem directSum_strictOrbitClosure [Fintype i] [Fintype j] [Fintype k] [Fintype l]
    [DecidableEq i] [DecidableEq j] [DecidableEq k] [DecidableEq l]
    (W : Pencil k l 𝕜) {P Q : Pencil i j 𝕜} (h : Q ∈ zariskiClosure (strictOrbit P)) :
    directSumPencil Q W ∈ zariskiClosure (strictOrbit (directSumPencil P W)) := by
  apply directSum_mem_zariskiClosure W _ h
  rintro A ⟨L,R,rfl⟩
  refine ⟨extendBlockUnit L,extendBlockUnit R,?_⟩
  funext x
  simp [extendBlockUnit,directSumPencil,sandwich,fromBlocks_multiply]

theorem strictOrbitClosure_mem_network [Fintype i] [Fintype j] [DecidableEq i] [DecidableEq j]
    {P Q : Pencil i j 𝕜} {a b : ℕ} (hQ : Q ∈ zariskiClosure (strictOrbit P))
    (hP : P ∈ network a b) : Q ∈ network a b := by
  apply zariskiClosure_of_subset_closed _ hQ
  rintro T ⟨L,R,rfl⟩
  exact sandwich_mem_network L.val R.val hP


end TriangleTensorNetwork


namespace TriangleTensorNetwork

variable {𝕜 V i : Type*} [Field 𝕜] [AddCommGroup V] [Module 𝕜 V]

/-- Slice matrices of the normalized pencil for an endomorphism. -/
noncomputable def endPencil [Fintype i] [DecidableEq i]
    (B : Module.Basis i 𝕜 V) (f : Module.End 𝕜 V) : Pencil i i 𝕜 :=
  fun s => if s = 0 then 1 else LinearMap.toMatrix B B f

theorem endPencil_mem_strictOrbit_of_basis [Fintype i] [DecidableEq i]
    (B B' : Module.Basis i 𝕜 V) (f : Module.End 𝕜 V) :
    endPencil B' f ∈ strictOrbit (endPencil B f) := by
  let L : (Matrix i i 𝕜)ˣ :=
    ⟨B'.toMatrix B, B.toMatrix B', B'.toMatrix_mul_toMatrix_flip B, B.toMatrix_mul_toMatrix_flip B'⟩
  refine ⟨L,L⁻¹,?_⟩
  funext s
  by_cases hs : s = 0
  · simp only [endPencil, sandwich, hs, if_pos, Matrix.mul_one]
    change L.val * L.inv = 1
    exact L.val_inv
  · simp [endPencil, sandwich, hs,L]

/-- A regular cyclic pencil degenerates to any singular pair of the same total size. -/
theorem markedSingularPair_mem_cyclic_orbit_closure [Infinite 𝕜]
    (u v : ℕ) (B : Module.Basis (Fin (u+v+1)) 𝕜 V) (f : Module.End 𝕜 V)
    (z : V) (Bcyc : Module.Basis (Fin (u+v+1)) 𝕜 V)
    (hcyc : ∀ i, Bcyc i = (f ^ (i : ℕ)) z) :
    markedSingularPair u v ∈ zariskiClosure (strictOrbit (endPencil B f)) := by
  obtain ⟨D,hD⟩ := exists_staircase_cyclic_basis u v f z Bcyc hcyc
  let F := LinearMap.toMatrix D D f - chainShift (u+v+1)
  have heq : staircasePencil F = endPencil D f := by
    funext s
    by_cases hs : s = 0
    · simp [staircasePencil,endPencil,hs]
    · simp [staircasePencil,endPencil,hs,F]
  have h := markedSingularPair_mem_staircase_orbit_closure u v F hD
  change markedSingularPair u v ∈ zariskiClosure (strictOrbit (staircasePencil F)) at h
  rw [heq] at h
  exact zariskiClosure_mono (strictOrbit_subset_of_mem (endPencil_mem_strictOrbit_of_basis B D f)) h


end TriangleTensorNetwork


namespace TriangleTensorNetwork

open Matrix

variable {𝕜 i j r s : Type*} [Field 𝕜]

/-- Relabel the row and column coordinates of both pencil slices. -/
def reindexPencil (er : r ≃ i) (ec : s ≃ j) (P : Pencil i j 𝕜) : Pencil r s 𝕜 :=
  fun t => (P t).submatrix er ec

theorem reindexPencil_mem_zariskiClosure (er : r ≃ i) (ec : s ≃ j)
    {S : Set (Pencil i j 𝕜)} {T : Set (Pencil r s 𝕜)}
    (hST : ∀ P ∈ S, reindexPencil er ec P ∈ T)
    {P : Pencil i j 𝕜} (hP : P ∈ zariskiClosure S) :
    reindexPencil er ec P ∈ zariskiClosure T := by
  apply pencilSubstitution_mem_zariskiClosure (reindexPencil er ec)
    (fun x => MvPolynomial.X (x.1,er x.2.1,ec x.2.2)) _ hST hP
  intro P x
  simp [coordinates, reindexPencil]

theorem reindexPencil_strictOrbit [Fintype i] [Fintype j] [Fintype r] [Fintype s]
    [DecidableEq i] [DecidableEq j] [DecidableEq r] [DecidableEq s]
    (er : r ≃ i) (ec : s ≃ j) {P Q : Pencil i j 𝕜} (hQ : Q ∈ strictOrbit P) :
    reindexPencil er ec Q ∈ strictOrbit (reindexPencil er ec P) := by
  obtain ⟨L,R,rfl⟩ := hQ
  refine ⟨Units.map (Matrix.reindexAlgEquiv 𝕜 𝕜 er.symm).toMonoidHom L,
    Units.map (Matrix.reindexAlgEquiv 𝕜 𝕜 ec.symm).toMonoidHom R,?_⟩
  funext t
  change L.val.submatrix er er * (P t).submatrix er ec * R.val.submatrix ec ec =
    (L.val * P t * R.val).submatrix er ec
  rw [Matrix.submatrix_mul_equiv,Matrix.submatrix_mul_equiv]

theorem reindexPencil_strictOrbitClosure [Fintype i] [Fintype j] [Fintype r] [Fintype s]
    [DecidableEq i] [DecidableEq j] [DecidableEq r] [DecidableEq s]
    (er : r ≃ i) (ec : s ≃ j) {P Q : Pencil i j 𝕜} (hQ : Q ∈ zariskiClosure (strictOrbit P)) :
    reindexPencil er ec Q ∈ zariskiClosure (strictOrbit (reindexPencil er ec P)) :=
  reindexPencil_mem_zariskiClosure er ec (fun _ h => reindexPencil_strictOrbit er ec h) hQ

/-- Applying transpose to both slices swaps the row and column roles. -/
def transposePencil (P : Pencil i j 𝕜) : Pencil j i 𝕜 := fun t => (P t)ᵀ

private def transposeUnit (u : Type*) [Fintype u] [DecidableEq u] (U : (Matrix u u 𝕜)ˣ) :
    (Matrix u u 𝕜)ˣ := ⟨U.valᵀ, U.invᵀ,
      by rw [← Matrix.transpose_mul, U.inv_val, Matrix.transpose_one],
      by rw [← Matrix.transpose_mul, U.val_inv, Matrix.transpose_one]⟩

theorem transposePencil_strictOrbit [Fintype i] [Fintype j] [DecidableEq i] [DecidableEq j]
    {P Q : Pencil i j 𝕜} (hQ : Q ∈ strictOrbit P) :
    transposePencil Q ∈ strictOrbit (transposePencil P) := by
  obtain ⟨L,R,rfl⟩ := hQ
  refine ⟨transposeUnit j R,transposeUnit i L,?_⟩
  funext t
  simp [transposeUnit, transposePencil, sandwich, Matrix.transpose_mul, Matrix.mul_assoc]

theorem transposePencil_strictOrbitClosure [Fintype i] [Fintype j] [DecidableEq i] [DecidableEq j]
    {P Q : Pencil i j 𝕜} (hQ : Q ∈ zariskiClosure (strictOrbit P)) :
    transposePencil Q ∈ zariskiClosure (strictOrbit (transposePencil P)) := by
  apply pencilSubstitution_mem_zariskiClosure transposePencil
    (fun x => MvPolynomial.X (x.1,x.2.2,x.2.1)) _
    (fun _ h => transposePencil_strictOrbit h) hQ
  intro P x
  simp [coordinates, transposePencil]


end TriangleTensorNetwork


namespace TriangleTensorNetwork

open Matrix

variable {𝕜 i j p q : Type*} [Field 𝕜] [Infinite 𝕜]
  [Fintype i] [Fintype j] [Fintype p] [Fintype q]
  [DecidableEq i] [DecidableEq j] [DecidableEq p] [DecidableEq q]

/-- A lower block coupling joins two pencils while retaining their diagonal blocks. -/
def lowerCoupledPencil (A : Pencil i j 𝕜) (B : Pencil p q 𝕜) (C : Pencil p j 𝕜) :
    Pencil (i ⊕ p) (j ⊕ q) 𝕜 := fun x => fromBlocks (A x) 0 (C x) (B x)

private def scalarMatrixUnit (ι : Type*) [Fintype ι] [DecidableEq ι] (t : 𝕜) (ht : t ≠ 0) :
    (Matrix ι ι 𝕜)ˣ where
  val := t • 1
  inv := t⁻¹ • 1
  val_inv := by rw [Matrix.smul_mul, Matrix.mul_smul, Matrix.one_mul, smul_smul,
    mul_inv_cancel₀ ht, one_smul]
  inv_val := by rw [Matrix.smul_mul, Matrix.mul_smul, Matrix.one_mul, smul_smul,
    inv_mul_cancel₀ ht, one_smul]

private def lowerScale (ι κ : Type*) [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]
    (t : 𝕜) (ht : t ≠ 0) : (Matrix (ι ⊕ κ) (ι ⊕ κ) 𝕜)ˣ where
  val := fromBlocks 1 0 0 (scalarMatrixUnit κ t ht).val
  inv := fromBlocks 1 0 0 (scalarMatrixUnit κ t ht).inv
  val_inv := by simp [fromBlocks_multiply]
  inv_val := by simp [fromBlocks_multiply]

/-- Scaling the off-diagonal block gives a degeneration from any coupled pencil
to the direct sum of its diagonal blocks. -/
theorem directSum_mem_lowerCoupled_orbit_closure (A : Pencil i j 𝕜) (B : Pencil p q 𝕜)
    (C : Pencil p j 𝕜) :
    directSumPencil A B ∈ zariskiClosure (strictOrbit (lowerCoupledPencil A B C)) := by
  let γ : Pencil (i ⊕ p) (j ⊕ q) (Polynomial 𝕜) := fun x =>
    fromBlocks ((A x).map Polynomial.C) 0 ((Polynomial.X : Polynomial 𝕜) • (C x).map Polynomial.C)
      ((B x).map Polynomial.C)
  have heval (t : 𝕜) : (fun x => (γ x).map (Polynomial.evalRingHom t)) =
      lowerCoupledPencil A B (fun x => t • C x) := by
    funext x
    ext a b : 1
    cases a <;> cases b <;> simp [γ, lowerCoupledPencil, Matrix.map_apply, smul_eq_mul]
    exact mul_comm _ _
  have h := pencilCurve_mem_zariskiClosure γ (Polynomial.X : Polynomial 𝕜) Polynomial.X_ne_zero
    (strictOrbit (lowerCoupledPencil A B C)) ?_ 0
  · rw [heval] at h
    change lowerCoupledPencil A B (fun _ => 0) ∈ _
    simpa only [zero_smul] using h
  · intro t ht
    have ht' : t ≠ 0 := by simpa using ht
    rw [heval]
    refine ⟨lowerScale i p t ht', lowerScale j q (t⁻¹) (inv_ne_zero ht'),?_⟩
    funext x
    simp [sandwich,lowerCoupledPencil,lowerScale,scalarMatrixUnit,fromBlocks_multiply,
      Matrix.smul_mul,Matrix.mul_smul,smul_smul,inv_mul_cancel₀ ht']


end TriangleTensorNetwork


namespace TriangleTensorNetwork

variable {𝕜 : Type*} [Field 𝕜]

/-- Prefix of length v and a suffix of length n+1. -/
abbrev ErosionOldStates (v n : ℕ) := Fin v ⊕ Fin (n+1)

/-- After transferring one state from the suffix to the prefix. -/
abbrev ErosionNewStates (v n : ℕ) := Fin (v+1) ⊕ Fin n

noncomputable def erodeStd (ι : Type*) [Fintype ι] (i : ι) : ι → 𝕜 :=
  Pi.basisFun 𝕜 ι i

noncomputable def oldShort (v n j : ℕ) : ErosionOldStates v n → 𝕜 :=
  if h : j < v then erodeStd _ (.inl ⟨j,h⟩) else 0

noncomputable def oldLong (v n j : ℕ) : ErosionOldStates v n → 𝕜 :=
  if h : j < n+1 then erodeStd _ (.inr ⟨j,h⟩) else 0

noncomputable def newShort (v n j : ℕ) : ErosionOldStates v n → 𝕜 :=
  if j = v then oldLong v n n else oldShort v n j

private noncomputable def newLong (v n j : ℕ) : ErosionOldStates v n → 𝕜 :=
  oldLong v n j - if n ≤ v+j then oldShort v n (v+j-n) else 0

private noncomputable def colState (v n : ℕ) : (ErosionOldStates v n → 𝕜) →ₗ[𝕜]
    (Option (ErosionOldStates v n) → 𝕜) :=
  (Pi.basisFun 𝕜 _).constr 𝕜 (fun i => erodeStd _ (some i))

noncomputable def erodeA (v n : ℕ) : (Option (ErosionOldStates v n) → 𝕜) →ₗ[𝕜]
    (ErosionOldStates v n → 𝕜) :=
  (Pi.basisFun 𝕜 _).constr 𝕜 (fun
    | none => 0
    | some i => erodeStd _ i)

noncomputable def erodeB (v n : ℕ) : (Option (ErosionOldStates v n) → 𝕜) →ₗ[𝕜]
    (ErosionOldStates v n → 𝕜) :=
  (Pi.basisFun 𝕜 _).constr 𝕜 (fun
    | none => newShort v n 0
    | some (.inl j) => newShort v n (j.val+1)
    | some (.inr j) => oldLong v n (j.val+1))

private theorem erodeA_state (v n : ℕ) (x : ErosionOldStates v n → 𝕜) :
    erodeA v n (colState v n x) = x := by
  change ((erodeA v n).comp (colState v n)) x = (LinearMap.id (R := 𝕜)) x
  congr 1
  apply (Pi.basisFun 𝕜 _).ext
  intro i
  simp [erodeA,colState,erodeStd]

private theorem erodeA_input (v n : ℕ) :
    erodeA v n (erodeStd _ none) = (0 : ErosionOldStates v n → 𝕜) := by
  simp [erodeA,erodeStd]

private theorem erodeB_input (v n : ℕ) :
    erodeB v n (erodeStd _ none) = (newShort v n 0 : ErosionOldStates v n → 𝕜) := by
  simp [erodeB,erodeStd]

private theorem erodeB_short (v n j : ℕ) (hj : j < v) :
    erodeB v n (colState v n (oldShort v n j)) = (newShort v n (j+1) : ErosionOldStates v n → 𝕜) := by
  simp [oldShort,hj,erodeB,colState,erodeStd]

private theorem erodeB_long (v n j : ℕ) (hj : j < n+1) :
    erodeB v n (colState v n (oldLong v n j)) = (oldLong v n (j+1) : ErosionOldStates v n → 𝕜) := by
  simp [oldLong,hj,erodeB,colState,erodeStd]

private noncomputable def erodeRowFamily (v n : ℕ) (i : ErosionNewStates v n) :
    ErosionOldStates v n → 𝕜 := match i with
  | .inl j => newShort v n j.val
  | .inr j => newLong v n j.val

private noncomputable def erodeColFamily (v n : ℕ) (i : Option (ErosionNewStates v n)) :
    Option (ErosionOldStates v n) → 𝕜 := match i with
  | none => erodeStd _ none
  | some (.inl j) => colState v n (newShort v n j.val)
  | some (.inr j) => colState v n (newLong v n j.val) -
    if v+j.val+1 = n then erodeStd _ none else 0

def erodeSuccessor (v n : ℕ) : Option (ErosionNewStates v n) →
    Option (ErosionNewStates v n)
  | none => some (.inl ⟨0,Nat.zero_lt_succ _⟩)
  | some (.inl j) => if h : j.val+1 < v+1 then some (.inl ⟨j.val+1,h⟩) else none
  | some (.inr j) => if h : j.val+1 < n then some (.inr ⟨j.val+1,h⟩) else none

private theorem erodeA_colFamily (v n : ℕ) (j : Option (ErosionNewStates v n)) :
    erodeA v n (erodeColFamily v n j) =
      j.elim (0 : ErosionOldStates v n → 𝕜) (erodeRowFamily v n) := by
  match j with
  | none => exact erodeA_input v n
  | some (.inl j) => exact erodeA_state _ _ _
  | some (.inr j) =>
    simp only [erodeColFamily,erodeRowFamily,Option.elim, map_sub,erodeA_state]
    split_ifs <;> simp [erodeA_input]

private theorem erodeB_colFamily_short (v n : ℕ) (j : Fin (v+1)) :
    erodeB v n (erodeColFamily v n (some (.inl j))) =
      (erodeSuccessor v n (some (.inl j))).elim (0 : ErosionOldStates v n → 𝕜) (erodeRowFamily v n) := by
  have hj := j.isLt
  by_cases h : j.val < v
  · have hsucc : j.val+1 < v+1 := by omega
    have hne : j.val ≠ v := by omega
    simpa only [erodeColFamily, newShort, if_neg hne, erodeSuccessor, dif_pos hsucc,
      Option.elim, erodeRowFamily] using (erodeB_short (𝕜 := 𝕜) v n j.val h)
  · have heq : j.val = v := by omega
    have hsucc : ¬ j.val+1 < v+1 := by omega
    change erodeB v n (colState v n (newShort v n j.val)) = _
    rw [heq, newShort, if_pos rfl, erodeB_long _ _ _ (Nat.lt_succ_self _)]
    simp [erodeSuccessor, hsucc, oldLong]

private theorem erodeB_colFamily_long (v n : ℕ) (j : Fin n) :
    erodeB v n (erodeColFamily v n (some (.inr j))) =
      (erodeSuccessor v n (some (.inr j))).elim (0 : ErosionOldStates v n → 𝕜) (erodeRowFamily v n) := by
  have hj := j.isLt
  simp only [erodeColFamily, newLong, map_sub, erodeB_long _ _ _ (by omega : j.val < n+1),
    erodeSuccessor]
  by_cases h : n ≤ v+j.val
  · have hnot : v+j.val+1 ≠ n := by omega
    have hs : v+j.val-n < v := by omega
    have hsucc : n ≤ v+(j.val+1) := by omega
    have hindex : v+j.val-n+1 = v+(j.val+1)-n := by omega
    simp only [h,if_true,if_neg hnot,map_zero,sub_zero,erodeB_short _ _ _ hs,hindex]
    by_cases hj' : j.val+1 < n
    · have hne : v+(j.val+1)-n ≠ v := by omega
      simp [hj',erodeRowFamily,newLong,hsucc,newShort,hne]
    · have heq : j.val+1 = n := by omega
      simp [heq,newShort]
  · simp only [h,if_false,map_zero,sub_zero]
    by_cases hcross : v+j.val+1 = n
    · simp only [hcross,if_true,erodeB_input]
      by_cases hj' : j.val+1 < n
      · have hv : v ≠ 0 := by omega
        have heq : v+(j.val+1)-n = 0 := by omega
        have hsucc : n ≤ v+(j.val+1) := by omega
        simp [hj',erodeRowFamily,newLong,newShort,Ne.symm hv,heq,hsucc]
      · have heq : j.val+1 = n := by omega
        have hv : v = 0 := by omega
        simp [heq,hv,newShort]
    · have hsucc : ¬ n ≤ v+(j.val+1) := by omega
      have hj' : j.val+1 < n := by omega
      simp [hcross,hj',erodeRowFamily,newLong,hsucc]

private theorem erodeB_colFamily (v n : ℕ) (j : Option (ErosionNewStates v n)) :
    erodeB v n (erodeColFamily v n j) =
      (erodeSuccessor v n j).elim (0 : ErosionOldStates v n → 𝕜) (erodeRowFamily v n) := by
  match j with
  | none => exact erodeB_input v n
  | some (.inl j) => exact erodeB_colFamily_short v n j
  | some (.inr j) => exact erodeB_colFamily_long v n j

private theorem erodeRowFamily_spans (v n : ℕ) :
    ⊤ ≤ Submodule.span 𝕜 (Set.range (erodeRowFamily (𝕜 := 𝕜) v n)) := by
  let W := Submodule.span 𝕜 (Set.range (erodeRowFamily (𝕜 := 𝕜) v n))
  have hmem (i : ErosionNewStates v n) : erodeRowFamily v n i ∈ W :=
    Submodule.subset_span ⟨i,rfl⟩
  have hshort (j : ℕ) : oldShort v n j ∈ W := by
    by_cases hj : j < v
    · have hj' : j < v+1 := by omega
      have hne : j ≠ v := by omega
      simpa only [erodeRowFamily,newShort,if_neg hne] using hmem (.inl ⟨j,hj'⟩)
    · simp [oldShort,hj,W]
  change ⊤ ≤ W
  rw [← (Pi.basisFun 𝕜 (ErosionOldStates v n)).span_eq]
  apply Submodule.span_le.mpr
  rintro x ⟨i,rfl⟩
  change (Pi.basisFun 𝕜 _ i) ∈ W
  cases i with
  | inl j =>
    simpa only [oldShort, dif_pos j.isLt, erodeStd,Fin.eta] using hshort j.val
  | inr j =>
    by_cases hj : j.val < n
    · have hminus : (if n ≤ v+j.val then oldShort v n (v+j.val-n) else 0) ∈ W := by
        split_ifs
        · apply hshort
        · exact W.zero_mem
      have hsum := W.add_mem (hmem (.inr ⟨j.val,hj⟩)) hminus
      simpa only [erodeRowFamily,newLong,sub_add_cancel,oldLong,dif_pos j.isLt,
        erodeStd,Fin.eta] using hsum
    · have hj' := j.isLt
      have heq : (⟨n,Nat.lt_succ_self _⟩ : Fin (n+1)) = j := Fin.ext (show n = j.val by omega)
      have hlast := hmem (.inl ⟨v,Nat.lt_succ_self v⟩)
      change newShort v n v ∈ W at hlast
      rw [newShort,if_pos rfl,oldLong,dif_pos (Nat.lt_succ_self n),heq] at hlast
      exact hlast

private theorem erodeColFamily_spans (v n : ℕ) :
    ⊤ ≤ Submodule.span 𝕜 (Set.range (erodeColFamily (𝕜 := 𝕜) v n)) := by
  let W := Submodule.span 𝕜 (Set.range (erodeColFamily (𝕜 := 𝕜) v n))
  have hmem (i : Option (ErosionNewStates v n)) : erodeColFamily v n i ∈ W :=
    Submodule.subset_span ⟨i,rfl⟩
  have hinput : erodeStd _ none ∈ W := hmem none
  have hrow (i : ErosionNewStates v n) : colState v n (erodeRowFamily v n i) ∈ W := by
    cases i with
    | inl j => exact hmem (some (.inl j))
    | inr j =>
      have hminus : (if v+j.val+1=n then erodeStd _ none else 0) ∈ W := by
        split_ifs
        · exact hinput
        · exact W.zero_mem
      simpa only [erodeColFamily,erodeRowFamily,sub_add_cancel] using
        W.add_mem (hmem (some (.inr j))) hminus
  have hstates : Submodule.span 𝕜 (Set.range (erodeRowFamily (𝕜 := 𝕜) v n)) ≤
      W.comap (colState v n) := by
    apply Submodule.span_le.mpr
    rintro _ ⟨i,rfl⟩
    exact hrow i
  change ⊤ ≤ W
  rw [← (Pi.basisFun 𝕜 (Option (ErosionOldStates v n))).span_eq]
  apply Submodule.span_le.mpr
  rintro x ⟨i,rfl⟩
  change (Pi.basisFun 𝕜 _ i) ∈ W
  cases i with
  | none => exact hinput
  | some i =>
    have hi : erodeStd (ErosionOldStates v n) i ∈ (⊤ : Submodule 𝕜 (ErosionOldStates v n → 𝕜)) :=
      Submodule.mem_top
    have h := hstates (erodeRowFamily_spans v n hi)
    change colState v n (erodeStd _ i) ∈ W at h
    simpa only [colState,erodeStd,Module.Basis.constr_basis] using h

/-- Splitting the rank-normalized coupled two-chain system into a right chain
one longer and a regular nilpotent chain one shorter. -/
theorem erosion_exists_chain_bases (v n : ℕ) :
    ∃ (R : Module.Basis (ErosionNewStates v n) 𝕜 (ErosionOldStates v n → 𝕜))
      (C : Module.Basis (Option (ErosionNewStates v n)) 𝕜 (Option (ErosionOldStates v n) → 𝕜)),
      (∀ j, erodeA v n (C j) = j.elim 0 R) ∧
      (∀ j, erodeB v n (C j) = (erodeSuccessor v n j).elim 0 R) ∧
      (∀ h : v < n, R (.inr ⟨0, Nat.zero_lt_of_lt h⟩) = oldLong v n 0) := by
  have hcard : Fintype.card (ErosionNewStates v n) = Fintype.card (ErosionOldStates v n) := by
    simp [ErosionNewStates,ErosionOldStates]
    omega
  have hcardR := hcard.trans (Module.finrank_fintype_fun_eq_card 𝕜).symm
  have hcardC : Fintype.card (Option (ErosionNewStates v n)) =
      Module.finrank 𝕜 (Option (ErosionOldStates v n) → 𝕜) := by
    simp [Module.finrank_fintype_fun_eq_card,hcard]
  let R := basisOfTopLeSpanOfCardEqFinrank (erodeRowFamily v n) (erodeRowFamily_spans v n) hcardR
  let C := basisOfTopLeSpanOfCardEqFinrank (erodeColFamily v n) (erodeColFamily_spans v n) hcardC
  refine ⟨R,C,?_,?_,?_⟩
  · simpa only [R,C,coe_basisOfTopLeSpanOfCardEqFinrank] using erodeA_colFamily (𝕜 := 𝕜) v n
  · simpa only [R,C,coe_basisOfTopLeSpanOfCardEqFinrank] using erodeB_colFamily (𝕜 := 𝕜) v n
  · intro h
    have hne : ¬ n ≤ v := Nat.not_le.mpr h
    simp [R,erodeRowFamily,newLong,hne]


end TriangleTensorNetwork


namespace TriangleTensorNetwork

open Matrix

variable {𝕜 : Type*} [Field 𝕜]

/-- A right singular chain in its forward state-and-input presentation. -/
def controlRightChain (v : ℕ) : Pencil (Fin v) (Option (Fin v)) 𝕜 := fun s =>
  Matrix.of fun i j => if s = 0 then (if j = some i then 1 else 0)
    else match j with
    | none => if i.val = 0 then 1 else 0
    | some j => if i.val = j.val + 1 then 1 else 0

/-- A regular nilpotent chain normalized to the identity in its first slice. -/
def nilpotentChain (n : ℕ) : Pencil (Fin n) (Fin n) 𝕜 :=
  fun s => if s = 0 then 1 else chainShift n

private def erodeLink (v n : ℕ) : Pencil (Fin (n+1)) (Option (Fin v)) 𝕜 := fun s =>
  Matrix.of fun i j => if s = 0 then 0 else
    match j with
    | none => if i.val = n ∧ v = 0 then 1 else 0
    | some j => if i.val = n ∧ j.val + 1 = v then 1 else 0

/-- Put the input coordinate into the right-chain summand. -/
def erodeColPartition (v n : ℕ) : (Option (Fin v) ⊕ Fin n) ≃ Option (Fin v ⊕ Fin n) where
  toFun
    | .inl none => none
    | .inl (some i) => some (.inl i)
    | .inr i => some (.inr i)
  invFun
    | none => .inl none
    | some (.inl i) => .inl (some i)
    | some (.inr i) => .inr i
  left_inv := by
    intro x
    rcases x with (x|x)
    · cases x <;> rfl
    · rfl
  right_inv := by
    intro x
    cases x with
    | none => rfl
    | some x => cases x <;> rfl

private noncomputable def linearPencil {i j U V : Type*} [Finite i] [Fintype j]
    [DecidableEq j] [AddCommGroup U]
    [Module 𝕜 U] [AddCommGroup V] [Module 𝕜 V] (C : Module.Basis j 𝕜 U)
    (R : Module.Basis i 𝕜 V) (A B : U →ₗ[𝕜] V) : Pencil i j 𝕜 :=
  fun s => LinearMap.toMatrix C R (if s = 0 then A else B)

private theorem linearPencil_mem_strictOrbit_of_basis {i j U V : Type*} [Fintype i] [Fintype j]
    [DecidableEq i] [DecidableEq j] [AddCommGroup U] [Module 𝕜 U] [AddCommGroup V] [Module 𝕜 V]
    (C C' : Module.Basis j 𝕜 U) (R R' : Module.Basis i 𝕜 V) (A B : U →ₗ[𝕜] V) :
    linearPencil C' R' A B ∈ strictOrbit (linearPencil C R A B) := by
  let LU : (Matrix i i 𝕜)ˣ :=
    ⟨R'.toMatrix R, R.toMatrix R', R'.toMatrix_mul_toMatrix_flip R, R.toMatrix_mul_toMatrix_flip R'⟩
  let RU : (Matrix j j 𝕜)ˣ :=
    ⟨C.toMatrix C', C'.toMatrix C, C.toMatrix_mul_toMatrix_flip C', C'.toMatrix_mul_toMatrix_flip C⟩
  refine ⟨LU,RU,?_⟩
  funext s
  change R'.toMatrix R * LinearMap.toMatrix C R (if s = 0 then A else B) * C.toMatrix C' =
    LinearMap.toMatrix C' R' (if s = 0 then A else B)
  rw [basis_toMatrix_mul_linearMap_toMatrix_mul_basis_toMatrix]

private theorem reindexPencil_linearPencil {i j i' j' U V : Type*} [Finite i] [Finite i']
    [Fintype j] [Fintype j'] [DecidableEq j] [DecidableEq j']
    [AddCommGroup U] [Module 𝕜 U] [AddCommGroup V] [Module 𝕜 V]
    (er : i' ≃ i) (ec : j' ≃ j) (C : Module.Basis j 𝕜 U) (R : Module.Basis i 𝕜 V)
    (A B : U →ₗ[𝕜] V) :
    reindexPencil er ec (linearPencil C R A B) = linearPencil (C.reindex ec.symm) (R.reindex er.symm) A B := by
  funext s
  ext i j : 1
  simp [reindexPencil,linearPencil,LinearMap.toMatrix_apply,Module.Basis.repr_reindex]

omit [Field 𝕜] in
private theorem reindexPencil_reindexPencil {i j r s u w : Type*} (a : r ≃ i) (b : s ≃ j)
    (c : u ≃ r) (d : w ≃ s) (P : Pencil i j 𝕜) :
    reindexPencil c d (reindexPencil a b P) = reindexPencil (c.trans a) (d.trans b) P := rfl

private theorem erodeA_repr (v n : ℕ) {i : ErosionOldStates v n}
    (j : Option (ErosionOldStates v n)) :
    (LinearMap.toMatrix (Pi.basisFun 𝕜 _) (Pi.basisFun 𝕜 _) (erodeA v n)) i j =
      if j = some i then 1 else 0 := by
  cases j <;> simp [erodeA, erodeStd, LinearMap.toMatrix_apply, Pi.single_apply, eq_comm]

private theorem erodeOld_is_coupled (v n : ℕ) :
    reindexPencil (.refl _) (erodeColPartition v (n+1))
      (linearPencil (Pi.basisFun 𝕜 _) (Pi.basisFun 𝕜 _) (erodeA v n) (erodeB v n)) =
      lowerCoupledPencil (controlRightChain v) (nilpotentChain (n+1)) (erodeLink v n) := by
  funext s
  ext i j : 1
  by_cases hs : s = 0
  · cases i <;> rcases j with (_|_)
    all_goals try cases ‹Option (Fin v)›
    all_goals simp [hs,linearPencil,reindexPencil,erodeColPartition,erodeA_repr,lowerCoupledPencil,
      controlRightChain,nilpotentChain,erodeLink,Matrix.one_apply,eq_comm]
  · cases i with
    | inl i =>
      rcases j with (j|j)
      · cases j with
        | none =>
          by_cases hv : v = 0
          · have := i.isLt; omega
          · have hv' : 0 < v := Nat.zero_lt_of_ne_zero hv
            have he (a b : Fin v) : a = b ↔ a.val = b.val := ⟨fun e => congrArg Fin.val e,Fin.ext⟩
            simp [hs,linearPencil,reindexPencil,erodeColPartition,lowerCoupledPencil,controlRightChain,
              LinearMap.toMatrix_apply,erodeB,erodeStd,newShort,oldShort,hv,Ne.symm hv,hv',Pi.single_apply,he]
        | some j =>
          by_cases hj : j.val+1 = v
          · have hi := i.isLt
            have hne : i.val ≠ v := by omega
            simp [hs,linearPencil,reindexPencil,erodeColPartition,lowerCoupledPencil,controlRightChain,
              LinearMap.toMatrix_apply,erodeB,erodeStd,newShort,oldLong,hj,hne]
          · have hlt : j.val+1 < v := by have := j.isLt; omega
            have he (a b : Fin v) : a = b ↔ a.val = b.val := ⟨fun e => congrArg Fin.val e,Fin.ext⟩
            simp [hs,linearPencil,reindexPencil,erodeColPartition,lowerCoupledPencil,controlRightChain,
              LinearMap.toMatrix_apply,erodeB,erodeStd,newShort,oldShort,hj,Ne.symm hj,hlt,he,Pi.single_apply]
      · by_cases hj : j.val < n <;>
          simp [hs,linearPencil,reindexPencil,erodeColPartition,lowerCoupledPencil,
            LinearMap.toMatrix_apply,erodeB,erodeStd,oldLong,hj,Pi.single_apply]
    | inr i =>
      rcases j with (j|j)
      · cases j with
        | none =>
          by_cases hv : v = 0
          · have he (a b : Fin (n+1)) : a = b ↔ a.val = b.val := ⟨fun e => congrArg Fin.val e,Fin.ext⟩
            simp [hs,linearPencil,reindexPencil,erodeColPartition,lowerCoupledPencil,erodeLink,
              LinearMap.toMatrix_apply,erodeB,erodeStd,newShort,oldLong,hv,he,Pi.single_apply]
          · have hv' : 0 < v := Nat.zero_lt_of_ne_zero hv
            simp [hs,linearPencil,reindexPencil,erodeColPartition,lowerCoupledPencil,erodeLink,
              LinearMap.toMatrix_apply,erodeB,erodeStd,newShort,oldShort,hv,Ne.symm hv,hv',Pi.single_apply]
        | some j =>
          by_cases hj : j.val+1 = v
          · have he (a b : Fin (n+1)) : a = b ↔ a.val = b.val := ⟨fun e => congrArg Fin.val e,Fin.ext⟩
            simp [hs,linearPencil,reindexPencil,erodeColPartition,lowerCoupledPencil,erodeLink,
              LinearMap.toMatrix_apply,erodeB,erodeStd,newShort,oldLong,hj,he,Pi.single_apply]
          · by_cases hlt : j.val+1 < v <;>
              simp [hs,linearPencil,reindexPencil,erodeColPartition,lowerCoupledPencil,erodeLink,
                LinearMap.toMatrix_apply,erodeB,erodeStd,newShort,oldShort,hj,hlt]
      · by_cases hj : j.val < n
        · have he (a b : Fin (n+1)) : a = b ↔ a.val = b.val := ⟨fun e => congrArg Fin.val e,Fin.ext⟩
          simp [hs,linearPencil,reindexPencil,erodeColPartition,lowerCoupledPencil,nilpotentChain,chainShift,
            LinearMap.toMatrix_apply,erodeB,erodeStd,oldLong,hj,he,Pi.single_apply]
        · have hi := i.isLt
          have hne : i.val ≠ j.val+1 := by omega
          simp [hs,linearPencil,reindexPencil,erodeColPartition,lowerCoupledPencil,nilpotentChain,chainShift,
            LinearMap.toMatrix_apply,erodeB,erodeStd,oldLong,hj,hne]


private def stateProjectionPencil {i : Type*} [DecidableEq i] (σ : Option i → Option i) :
    Pencil i (Option i) 𝕜 :=
  fun s => Matrix.of fun i j => if (if s = 0 then j else σ j) = some i then 1 else 0

private theorem erodeNew_is_projection (v n : ℕ) (R : Module.Basis (ErosionNewStates v n) 𝕜
      (ErosionOldStates v n → 𝕜))
    (C : Module.Basis (Option (ErosionNewStates v n)) 𝕜 (Option (ErosionOldStates v n) → 𝕜))
    (hA : ∀ j, erodeA v n (C j) = j.elim 0 R)
    (hB : ∀ j, erodeB v n (C j) = (erodeSuccessor v n j).elim 0 R) :
    linearPencil C R (erodeA v n) (erodeB v n) = stateProjectionPencil (erodeSuccessor v n) := by
  funext s
  ext i j : 1
  by_cases hs : s = 0
  · simp only [linearPencil,hs,if_pos,LinearMap.toMatrix_apply,hA,stateProjectionPencil,Matrix.of_apply]
    cases j <;> simp [Finsupp.single_apply]
  · simp only [linearPencil,hs,if_false,LinearMap.toMatrix_apply,hB,stateProjectionPencil,Matrix.of_apply]
    cases erodeSuccessor v n j <;> simp [Finsupp.single_apply]

private theorem erodeProjection_is_directSum (v n : ℕ) :
    reindexPencil (.refl _) (erodeColPartition (v+1) n)
      (stateProjectionPencil (𝕜 := 𝕜) (erodeSuccessor v n)) =
      directSumPencil (controlRightChain (v+1)) (nilpotentChain n) := by
  funext s
  ext i j : 1
  cases i <;> rcases j with (_|_)
  all_goals try cases ‹Option (Fin (v+1))›
  all_goals by_cases hs : s = 0
  all_goals simp [hs, reindexPencil, erodeColPartition, stateProjectionPencil, directSumPencil,
    controlRightChain, nilpotentChain, erodeSuccessor, chainShift, Matrix.one_apply]
  all_goals
    split_ifs <;> try rfl
    all_goals simp only [Fin.ext_iff, Fin.val_zero, Fin.val_mk, exists_prop] at *
    all_goals omega

private noncomputable def erodeStateEquiv (v n : ℕ) : ErosionOldStates v n ≃ ErosionNewStates v n :=
  Fintype.equivOfCardEq (by simp [ErosionOldStates,ErosionNewStates]; omega)

private noncomputable def erodeColumnEquiv (v n : ℕ) :
    (Option (Fin v) ⊕ Fin (n+1)) ≃ (Option (Fin (v+1)) ⊕ Fin n) :=
  (erodeColPartition v (n+1)).trans
    ((Equiv.optionCongr (erodeStateEquiv v n)).trans (erodeColPartition (v+1) n).symm)

/-- Move a single state from the regular nilpotent chain to the right singular chain.
The displayed direct sum is a degeneration of the resulting two blocks. -/
theorem nilpotent_erosion_orbit_closure [Infinite 𝕜] (v n : ℕ) :
    directSumPencil (controlRightChain (𝕜 := 𝕜) v) (nilpotentChain (n+1)) ∈ zariskiClosure (strictOrbit
      (reindexPencil (erodeStateEquiv v n) (erodeColumnEquiv v n)
        (directSumPencil (controlRightChain (v+1)) (nilpotentChain n)))) := by
  obtain ⟨R,C,hA,hB,_⟩ := erosion_exists_chain_bases (𝕜 := 𝕜) v n
  let er := erodeStateEquiv v n
  let ec := Equiv.optionCongr er
  let D := (Pi.basisFun 𝕜 (Option (ErosionOldStates v n)))
  let E := (Pi.basisFun 𝕜 (ErosionOldStates v n))
  have h := linearPencil_mem_strictOrbit_of_basis D (C.reindex ec.symm) E (R.reindex er.symm)
    (erodeA v n) (erodeB v n)
  rw [← reindexPencil_linearPencil er ec, erodeNew_is_projection v n R C hA hB] at h
  have h' := reindexPencil_strictOrbit (.refl _) (erodeColPartition v (n+1)) h
  rw [erodeOld_is_coupled] at h'
  have hidx : reindexPencil (.refl _) (erodeColPartition v (n+1))
      (reindexPencil er ec (stateProjectionPencil (𝕜 := 𝕜) (erodeSuccessor v n))) =
      reindexPencil er (erodeColumnEquiv v n) (directSumPencil (controlRightChain (v+1)) (nilpotentChain n)) := by
    rw [← erodeProjection_is_directSum, reindexPencil_reindexPencil, reindexPencil_reindexPencil]
    have hec : (erodeColPartition v (n+1)).trans ec =
        (erodeColumnEquiv v n).trans (erodeColPartition (v+1) n) := by
      ext x : 1
      simp [erodeColumnEquiv, ec, er]
    rw [hec]
    rfl
  rw [hidx] at h'
  exact zariskiClosure_mono (strictOrbit_subset_of_mem (strictOrbit_mem_symm h'))
    (directSum_mem_lowerCoupled_orbit_closure _ _ _)


/-- Supply an extra input whose first slice vanishes and whose second slice
is the first coordinate of the longer chain. -/
private noncomputable def balanceInput (v n : ℕ) (s : Fin 2) : ErosionOldStates v n → 𝕜 :=
  if s = 0 then 0 else oldLong v n 0

private noncomputable def appendLinearInput {i j U V : Type*} [Finite i] [Fintype j]
    [DecidableEq j] [AddCommGroup U] [Module 𝕜 U] [AddCommGroup V] [Module 𝕜 V]
    (C : Module.Basis j 𝕜 U) (R : Module.Basis i 𝕜 V) (A B : U →ₗ[𝕜] V) (y : Fin 2 → V) :
    Pencil i (j ⊕ Unit) 𝕜 :=
  fun s => Matrix.fromCols (linearPencil C R A B s) (R.toMatrix (fun _ => y s))

private theorem appendLinearInput_mem_strictOrbit_of_basis {i j U V : Type*}
    [Fintype i] [Fintype j] [DecidableEq i] [DecidableEq j]
    [AddCommGroup U] [Module 𝕜 U] [AddCommGroup V] [Module 𝕜 V]
    (C C' : Module.Basis j 𝕜 U) (R R' : Module.Basis i 𝕜 V) (A B : U →ₗ[𝕜] V)
    (y : Fin 2 → V) :
    appendLinearInput C' R' A B y ∈ strictOrbit (appendLinearInput C R A B y) := by
  let L : (Matrix i i 𝕜)ˣ :=
    ⟨R'.toMatrix R, R.toMatrix R', R'.toMatrix_mul_toMatrix_flip R, R.toMatrix_mul_toMatrix_flip R'⟩
  let U : (Matrix (j ⊕ Unit) (j ⊕ Unit) 𝕜)ˣ :=
    ⟨Matrix.fromBlocks (C.toMatrix C') 0 0 1, Matrix.fromBlocks (C'.toMatrix C) 0 0 1,
      by simp [Matrix.fromBlocks_multiply], by simp [Matrix.fromBlocks_multiply]⟩
  refine ⟨L,U,?_⟩
  funext s
  change R'.toMatrix R * Matrix.fromCols (linearPencil C R A B s) (R.toMatrix (fun _ : Unit => y s)) *
    Matrix.fromBlocks (C.toMatrix C') 0 0 (1 : Matrix Unit Unit 𝕜) =
    Matrix.fromCols (linearPencil C' R' A B s) (R'.toMatrix (fun _ : Unit => y s))
  rw [Matrix.mul_fromCols, Matrix.fromCols_mul_fromBlocks]
  simp only [Matrix.mul_zero, zero_add, add_zero, Matrix.mul_one,
    Module.Basis.toMatrix_mul_toMatrix]
  unfold linearPencil
  rw [basis_toMatrix_mul_linearMap_toMatrix_mul_basis_toMatrix]

private theorem reindexPencil_appendLinearInput {i j i' j' U V : Type*} [Finite i] [Finite i']
    [Fintype j] [Fintype j'] [DecidableEq j] [DecidableEq j']
    [AddCommGroup U] [Module 𝕜 U] [AddCommGroup V] [Module 𝕜 V]
    (er : i' ≃ i) (ec : j' ≃ j) (C : Module.Basis j 𝕜 U) (R : Module.Basis i 𝕜 V)
    (A B : U →ₗ[𝕜] V) (y : Fin 2 → V) :
    reindexPencil er (ec.sumCongr (.refl Unit)) (appendLinearInput C R A B y) =
      appendLinearInput (C.reindex ec.symm) (R.reindex er.symm) A B y := by
  have h := reindexPencil_linearPencil er ec C R A B
  funext s
  ext i j : 1
  cases j with
  | inl j => exact congrArg (fun P : Pencil i' j' 𝕜 => P s i j) h
  | inr j => simp [reindexPencil,appendLinearInput,Module.Basis.toMatrix_apply,Module.Basis.repr_reindex]

private def balanceColPartition (v n : ℕ) :
    (Option (Fin v) ⊕ Option (Fin n)) ≃ (Option (Fin v ⊕ Fin n) ⊕ Unit) where
  toFun
    | .inl j => .inl (erodeColPartition v n (.inl j))
    | .inr none => .inr ()
    | .inr (some j) => .inl (some (.inr j))
  invFun
    | .inl none => .inl none
    | .inl (some (.inl j)) => .inl (some j)
    | .inl (some (.inr j)) => .inr (some j)
    | .inr _ => .inr none
  left_inv := by
    intro x
    rcases x with (x|x) <;> cases x <;> rfl
  right_inv := by
    intro x
    rcases x with (x|x)
    · cases x with
      | none => rfl
      | some x => cases x <;> rfl
    · cases x
      rfl

private def balanceLink (v n : ℕ) : Pencil (Fin (n+1)) (Option (Fin v)) 𝕜 := erodeLink v n

private theorem balanceOld_is_coupled (v n : ℕ) :
    reindexPencil (.refl _) (balanceColPartition v (n+1))
      (appendLinearInput (Pi.basisFun 𝕜 _) (Pi.basisFun 𝕜 _) (erodeA v n) (erodeB v n) (balanceInput v n)) =
      lowerCoupledPencil (controlRightChain v) (controlRightChain (n+1)) (balanceLink v n) := by
  have h := erodeOld_is_coupled (𝕜 := 𝕜) v n
  funext s
  ext i j : 1
  cases j with
  | inl j =>
    have hh := congrArg (fun P : Pencil (Fin v ⊕ Fin (n+1)) (Option (Fin v) ⊕ Fin (n+1)) 𝕜 => P s i (.inl j)) h
    cases i <;> simpa [reindexPencil,appendLinearInput,balanceColPartition,lowerCoupledPencil,balanceLink] using hh
  | inr j =>
    cases j with
    | some j =>
      have hh := congrArg (fun P : Pencil (Fin v ⊕ Fin (n+1)) (Option (Fin v) ⊕ Fin (n+1)) 𝕜 => P s i (.inr j)) h
      cases i with
      | inl i => simpa [reindexPencil,appendLinearInput,balanceColPartition,lowerCoupledPencil,erodeColPartition] using hh
      | inr i =>
        by_cases hs : s = 0
        · simpa [reindexPencil,appendLinearInput,balanceColPartition,lowerCoupledPencil,erodeColPartition,
            hs,controlRightChain,nilpotentChain,Matrix.one_apply,eq_comm] using hh
        · simpa [reindexPencil,appendLinearInput,balanceColPartition,lowerCoupledPencil,erodeColPartition,
            hs,controlRightChain,nilpotentChain,chainShift] using hh
    | none =>
      cases i with
      | inl i =>
        by_cases hs : s = 0 <;>
          simp [reindexPencil,appendLinearInput,balanceColPartition,lowerCoupledPencil,balanceInput,
            hs,oldLong,erodeStd,Module.Basis.toMatrix_apply,Pi.single_apply]
      | inr i =>
        by_cases hs : s = 0
        · simp [reindexPencil,appendLinearInput,balanceColPartition,lowerCoupledPencil,balanceInput,
            hs,controlRightChain,Module.Basis.toMatrix_apply]
        · have he : i = (⟨0,Nat.zero_lt_succ n⟩ : Fin (n+1)) ↔ i.val = 0 :=
            ⟨fun e => congrArg Fin.val e,fun e => Fin.ext e⟩
          simp [reindexPencil,appendLinearInput,balanceColPartition,lowerCoupledPencil,balanceInput,
            hs,controlRightChain,oldLong,erodeStd,Module.Basis.toMatrix_apply,Pi.single_apply,he]

private theorem balanceNew_is_directSum (v n : ℕ) (hv : v < n)
    (R : Module.Basis (ErosionNewStates v n) 𝕜 (ErosionOldStates v n → 𝕜))
    (C : Module.Basis (Option (ErosionNewStates v n)) 𝕜 (Option (ErosionOldStates v n) → 𝕜))
    (hA : ∀ j, erodeA v n (C j) = j.elim 0 R)
    (hB : ∀ j, erodeB v n (C j) = (erodeSuccessor v n j).elim 0 R)
    (h0 : R (.inr ⟨0, Nat.zero_lt_of_lt hv⟩) = oldLong v n 0) :
    reindexPencil (.refl _) (balanceColPartition (v+1) n)
      (appendLinearInput C R (erodeA v n) (erodeB v n) (balanceInput v n)) =
      directSumPencil (controlRightChain (v+1)) (controlRightChain n) := by
  have h := erodeNew_is_projection v n R C hA hB
  have hp := erodeProjection_is_directSum (𝕜 := 𝕜) v n
  rw [← h] at hp
  funext s
  ext i j : 1
  cases j with
  | inl j =>
    have hh := congrArg (fun P : Pencil (Fin (v+1) ⊕ Fin n) (Option (Fin (v+1)) ⊕ Fin n) 𝕜 => P s i (.inl j)) hp
    cases i <;> simpa [reindexPencil,appendLinearInput,balanceColPartition,directSumPencil] using hh
  | inr j =>
    cases j with
    | some j =>
      have hh := congrArg (fun P : Pencil (Fin (v+1) ⊕ Fin n) (Option (Fin (v+1)) ⊕ Fin n) 𝕜 => P s i (.inr j)) hp
      cases i with
      | inl i => simpa [reindexPencil,appendLinearInput,balanceColPartition,directSumPencil,erodeColPartition] using hh
      | inr i =>
        by_cases hs : s = 0
        · simpa [reindexPencil,appendLinearInput,balanceColPartition,directSumPencil,erodeColPartition,
            hs,controlRightChain,nilpotentChain,Matrix.one_apply,eq_comm] using hh
        · simpa [reindexPencil,appendLinearInput,balanceColPartition,directSumPencil,erodeColPartition,
            hs,controlRightChain,nilpotentChain,chainShift] using hh
    | none =>
      cases i with
      | inl i =>
        by_cases hs : s = 0 <;>
          simp [reindexPencil,appendLinearInput,balanceColPartition,directSumPencil,balanceInput,
            hs,← h0,Module.Basis.toMatrix_apply,Finsupp.single_apply]
      | inr i =>
        by_cases hs : s = 0
        · simp [reindexPencil,appendLinearInput,balanceColPartition,directSumPencil,balanceInput,
            hs,controlRightChain,Module.Basis.toMatrix_apply]
        · have he : (⟨0,Nat.zero_lt_of_lt hv⟩ : Fin n) = i ↔ i.val = 0 :=
            ⟨fun e => (congrArg Fin.val e).symm,fun e => Fin.ext e.symm⟩
          simp [reindexPencil,appendLinearInput,balanceColPartition,directSumPencil,balanceInput,
            hs,controlRightChain,← h0,Module.Basis.toMatrix_apply,Finsupp.single_apply,he]

private noncomputable def balanceColumnEquiv (v n : ℕ) :
    (Option (Fin v) ⊕ Option (Fin (n+1))) ≃ (Option (Fin (v+1)) ⊕ Option (Fin n)) :=
  (balanceColPartition v (n+1)).trans
    (((Equiv.optionCongr (erodeStateEquiv v n)).sumCongr (.refl Unit)).trans (balanceColPartition (v+1) n).symm)

/-- Two right singular chains whose lengths differ by at least two are limits of
the two chains obtained by transferring one state from the longer to the shorter. -/
theorem right_chain_balance_orbit_closure [Infinite 𝕜] (v n : ℕ) (hv : v < n) :
    directSumPencil (controlRightChain (𝕜 := 𝕜) v) (controlRightChain (n+1)) ∈ zariskiClosure (strictOrbit
      (reindexPencil (erodeStateEquiv v n) (balanceColumnEquiv v n)
        (directSumPencil (controlRightChain (v+1)) (controlRightChain n)))) := by
  obtain ⟨R,C,hA,hB,h0⟩ := erosion_exists_chain_bases (𝕜 := 𝕜) v n
  let er := erodeStateEquiv v n
  let ec := Equiv.optionCongr er
  let D := (Pi.basisFun 𝕜 (Option (ErosionOldStates v n)))
  let E := (Pi.basisFun 𝕜 (ErosionOldStates v n))
  have h := appendLinearInput_mem_strictOrbit_of_basis D (C.reindex ec.symm) E (R.reindex er.symm)
    (erodeA v n) (erodeB v n) (balanceInput v n)
  rw [← reindexPencil_appendLinearInput er ec] at h
  have h' := reindexPencil_strictOrbit (.refl _) (balanceColPartition v (n+1)) h
  rw [balanceOld_is_coupled] at h'
  have hidx : reindexPencil (.refl _) (balanceColPartition v (n+1))
      (reindexPencil er (ec.sumCongr (.refl Unit))
        (appendLinearInput C R (erodeA v n) (erodeB v n) (balanceInput v n))) =
      reindexPencil er (balanceColumnEquiv v n) (directSumPencil (controlRightChain (v+1)) (controlRightChain n)) := by
    rw [← balanceNew_is_directSum v n hv R C hA hB (h0 hv),
      reindexPencil_reindexPencil, reindexPencil_reindexPencil]
    have hec : (balanceColPartition v (n+1)).trans (ec.sumCongr (.refl Unit)) =
        (balanceColumnEquiv v n).trans (balanceColPartition (v+1) n) := by
      ext x : 1
      simp [balanceColumnEquiv, ec, er]
    rw [hec]
    rfl
  rw [hidx] at h'
  exact zariskiClosure_mono (strictOrbit_subset_of_mem (strictOrbit_mem_symm h'))
    (directSum_mem_lowerCoupled_orbit_closure _ _ _)


end TriangleTensorNetwork


namespace TriangleTensorNetwork

open Matrix

variable {𝕜 i j r s u w : Type*} [Field 𝕜]
  [Fintype i] [Fintype j] [Fintype r] [Fintype s] [Fintype u] [Fintype w]
  [DecidableEq i] [DecidableEq j] [DecidableEq r] [DecidableEq s] [DecidableEq u] [DecidableEq w]

/-- An orbit-closure relation allowing relabeling of row and column types. -/
def ReindexedOrbitClosure (P : Pencil i j 𝕜) (Q : Pencil r s 𝕜) : Prop :=
  ∃ e : i ≃ r, ∃ f : j ≃ s, P ∈ zariskiClosure (strictOrbit (reindexPencil e f Q))

theorem reindexedOrbitClosure_refl (P : Pencil i j 𝕜) : ReindexedOrbitClosure P P := by
  refine ⟨.refl _,.refl _,?_⟩
  intro f hf
  exact hf P ⟨1,1,by funext s; simp [sandwich]; rfl⟩

omit [Fintype u] [Fintype w] [DecidableEq u] [DecidableEq w] in
theorem reindexedOrbitClosure_trans {P : Pencil i j 𝕜} {Q : Pencil r s 𝕜} {T : Pencil u w 𝕜}
    (hPQ : ReindexedOrbitClosure P Q) (hQT : ReindexedOrbitClosure Q T) :
    ReindexedOrbitClosure P T := by
  obtain ⟨e,f,hP⟩ := hPQ
  obtain ⟨g,k,hQ⟩ := hQT
  refine ⟨e.trans g,f.trans k,?_⟩
  have h := reindexPencil_strictOrbitClosure e f hQ
  rw [show reindexPencil e f (reindexPencil g k T) = reindexPencil (e.trans g) (f.trans k) T from rfl] at h
  exact strictOrbitClosure_trans hP h

theorem reindexedOrbitClosure_of_strictOrbit {P Q : Pencil i j 𝕜} (h : P ∈ strictOrbit Q) :
    ReindexedOrbitClosure P Q := by
  refine ⟨.refl _, .refl _, ?_⟩
  intro f hf
  exact hf P h

omit [Fintype r] [Fintype s] [DecidableEq r] [DecidableEq s] in
theorem reindexedOrbitClosure_directSum (W : Pencil u w 𝕜) {P : Pencil i j 𝕜} {Q : Pencil r s 𝕜}
    (h : ReindexedOrbitClosure P Q) : ReindexedOrbitClosure (directSumPencil P W) (directSumPencil Q W) := by
  obtain ⟨e,f,hP⟩ := h
  refine ⟨e.sumCongr (.refl _),f.sumCongr (.refl _),?_⟩
  have H := directSum_strictOrbitClosure W hP
  have heq : reindexPencil (e.sumCongr (.refl u)) (f.sumCongr (.refl w)) (directSumPencil Q W) =
        directSumPencil (reindexPencil e f Q) W := by
    funext x
    ext a b : 1
    cases a <;> cases b <;> rfl
  rw [heq]
  exact H

omit [Fintype r] [Fintype s] [DecidableEq r] [DecidableEq s] in
theorem reindexedOrbitClosure_transpose {P : Pencil i j 𝕜} {Q : Pencil r s 𝕜}
    (h : ReindexedOrbitClosure P Q) : ReindexedOrbitClosure (transposePencil P) (transposePencil Q) := by
  obtain ⟨e,f,hP⟩ := h
  exact ⟨f,e,transposePencil_strictOrbitClosure hP⟩

omit [DecidableEq r] [DecidableEq s] in
theorem reindexedOrbitClosure_mem_network {P : Pencil i j 𝕜} {Q : Pencil r s 𝕜} {a b : ℕ}
    (hPQ : ReindexedOrbitClosure P Q) (hQ : Q ∈ network a b) : P ∈ network a b := by
  obtain ⟨e,f,hP⟩ := hPQ
  exact strictOrbitClosure_mem_network hP (submatrix_mem_network e f hQ)

/-- Erode any prescribed number of states from one nilpotent regular block into
one right singular chain. -/
theorem nilpotent_trim_orbit_closure [Infinite 𝕜] (v n k : ℕ) (hk : k ≤ n) :
    ReindexedOrbitClosure (directSumPencil (controlRightChain (𝕜 := 𝕜) v) (nilpotentChain n))
      (directSumPencil (controlRightChain (v+k)) (nilpotentChain (n-k))) := by
  induction k generalizing v n with
  | zero =>
    simp only [Nat.add_zero, Nat.sub_zero]
    exact reindexedOrbitClosure_refl _
  | succ k ih =>
    cases n with
    | zero => omega
    | succ n =>
      have hone : ReindexedOrbitClosure
          (directSumPencil (controlRightChain (𝕜 := 𝕜) v) (nilpotentChain (n+1)))
          (directSumPencil (controlRightChain (v+1)) (nilpotentChain n)) :=
        ⟨_,_,nilpotent_erosion_orbit_closure v n⟩
      have h := reindexedOrbitClosure_trans hone (ih (v+1) n (by omega))
      have hnum : v+1+k = v+(k+1) := by omega
      have hsub : n+1-(k+1) = n-k := by omega
      let result (l m : ℕ) := ReindexedOrbitClosure
        (directSumPencil (controlRightChain (𝕜 := 𝕜) v) (nilpotentChain (n+1)))
        (directSumPencil (controlRightChain l) (nilpotentChain m))
      change result (v+(k+1)) (n+1-(k+1))
      rw [← hnum,hsub]
      exact h

/-- Add a scalar multiple of the first slice to the second slice. -/
def shearPencil (c : 𝕜) (P : Pencil i j 𝕜) : Pencil i j 𝕜 := fun x =>
  if x = 0 then P x else P x + c • P 0

theorem shearPencil_strictOrbitClosure (c : 𝕜) {P Q : Pencil i j 𝕜}
    (h : P ∈ zariskiClosure (strictOrbit Q)) :
    shearPencil c P ∈ zariskiClosure (strictOrbit (shearPencil c Q)) := by
  let lift (x : Coordinate i j) : MvPolynomial (Coordinate i j) 𝕜 :=
    if x.1 = 0 then MvPolynomial.X x
    else MvPolynomial.X x + MvPolynomial.C c * MvPolynomial.X (0,x.2.1,x.2.2)
  refine pencilSubstitution_mem_zariskiClosure (shearPencil c) lift ?_ ?_ h
  · intro R x
    by_cases hx : x.1 = 0 <;> simp [lift,coordinates,shearPencil,hx,smul_eq_mul]
  · rintro T ⟨L,R,rfl⟩
    refine ⟨L,R,?_⟩
    funext x
    by_cases hx : x = 0 <;> simp [shearPencil,sandwich,hx,Matrix.mul_add,Matrix.add_mul,
      Matrix.mul_smul,Matrix.smul_mul]

omit [Fintype r] [Fintype s] [DecidableEq r] [DecidableEq s] in
theorem reindexedOrbitClosure_shear (c : 𝕜) {P : Pencil i j 𝕜} {Q : Pencil r s 𝕜}
    (h : ReindexedOrbitClosure P Q) : ReindexedOrbitClosure (shearPencil c P) (shearPencil c Q) := by
  obtain ⟨e,f,hP⟩ := h
  refine ⟨e,f,?_⟩
  have heq : shearPencil c (reindexPencil e f Q) = reindexPencil e f (shearPencil c Q) := by
    funext x
    ext a b : 1
    by_cases hx : x = 0 <;> simp [shearPencil,reindexPencil,hx]
  exact heq ▸ shearPencil_strictOrbitClosure c hP

omit [Fintype i] [Fintype j] [Fintype r] [Fintype s]
  [DecidableEq i] [DecidableEq j] [DecidableEq r] [DecidableEq s] in
theorem shearPencil_directSum (c : 𝕜) (P : Pencil i j 𝕜) (Q : Pencil r s 𝕜) :
    shearPencil c (directSumPencil P Q) = directSumPencil (shearPencil c P) (shearPencil c Q) := by
  funext x
  ext a b : 1
  cases a <;> cases b <;> by_cases hx : x = 0 <;> simp [directSumPencil,shearPencil,hx]

/-- The regular Jordan pencil with eigenvalue c in the normalized chart. -/
def shiftedNilpotentChain (c : 𝕜) (n : ℕ) : Pencil (Fin n) (Fin n) 𝕜 :=
  shearPencil c (nilpotentChain n)

theorem shifted_trim_orbit_closure_of_right_shear [Infinite 𝕜] (c : 𝕜)
    (hS : ∀ v : ℕ, shearPencil c (controlRightChain v) ∈ strictOrbit (controlRightChain v))
    (v n k : ℕ) (hk : k ≤ n) : ReindexedOrbitClosure
      (directSumPencil (controlRightChain v) (shiftedNilpotentChain c n))
      (directSumPencil (controlRightChain (v+k)) (shiftedNilpotentChain c (n-k))) := by
  have hfirst := reindexedOrbitClosure_directSum (shiftedNilpotentChain c n)
    (reindexedOrbitClosure_of_strictOrbit (strictOrbit_mem_symm (hS v)))
  rw [shiftedNilpotentChain, ← shearPencil_directSum] at hfirst
  have hlast := reindexedOrbitClosure_directSum (shiftedNilpotentChain c (n-k))
    (reindexedOrbitClosure_of_strictOrbit (hS (v+k)))
  rw [shiftedNilpotentChain, ← shearPencil_directSum] at hlast
  exact reindexedOrbitClosure_trans hfirst (reindexedOrbitClosure_trans
    (reindexedOrbitClosure_shear c (nilpotent_trim_orbit_closure v n k hk)) hlast)


end TriangleTensorNetwork


namespace TriangleTensorNetwork

open Polynomial

variable {𝕜 : Type*} [Field 𝕜]

/-- The companion matrix obtained from multiplication by the residue class of X. -/
noncomputable def monicCompanion (p : Polynomial 𝕜) (hp : p.Monic) :
    Matrix (Fin p.natDegree) (Fin p.natDegree) 𝕜 :=
  Algebra.leftMulMatrix (AdjoinRoot.powerBasis hp.ne_zero).basis (AdjoinRoot.powerBasis hp.ne_zero).gen

theorem monicCompanion_charpoly (p : Polynomial 𝕜) (hp : p.Monic) :
    (monicCompanion p hp).charpoly = p := by
  exact (charpoly_leftMulMatrix (AdjoinRoot.powerBasis hp.ne_zero)).trans
    (AdjoinRoot.minpoly_powerBasis_gen_of_monic hp)

theorem monicCompanion_aeval_eq_zero (p : Polynomial 𝕜) (hp : p.Monic) {q : Polynomial 𝕜}
    (hq : p ∣ q) : aeval (monicCompanion p hp) q = 0 := by
  obtain ⟨s,rfl⟩ := hq
  have hz : aeval (monicCompanion p hp) p = 0 :=
    congrArg (aeval (monicCompanion p hp)) (monicCompanion_charpoly p hp).symm |>.trans
      (Matrix.aeval_self_charpoly _)
  rw [map_mul, hz, zero_mul]

/-- Specialize the companion pencil of any prescribed monic polynomial to a
singular pair of the same size. -/
theorem markedSingularPair_mem_companion_orbit_closure [Infinite 𝕜] (u v : ℕ)
    (p : Polynomial 𝕜) (hp : p.Monic) (hdeg : p.natDegree = u+v+1) :
    markedSingularPair (𝕜 := 𝕜) u v ∈ zariskiClosure (strictOrbit
      (reindexPencil (finCongr hdeg.symm) (finCongr hdeg.symm)
        (fun s : Fin 2 => if s = 0 then 1 else monicCompanion p hp))) := by
  let D := AdjoinRoot.powerBasis hp.ne_zero
  let e : Fin D.dim ≃ Fin (u+v+1) := finCongr hdeg
  let B : Module.Basis (Fin (u+v+1)) 𝕜 (AdjoinRoot p) := D.basis.reindex e
  let f := Algebra.lmul 𝕜 (AdjoinRoot p) D.gen
  have hfpow (j : ℕ) : (f ^ j) 1 = D.gen ^ j := by
    induction j with
    | zero => simp
    | succ j ih =>
      rw [pow_succ',Module.End.mul_apply, ih]
      change D.gen * D.gen^j = D.gen^(j+1)
      exact (pow_succ' _ _).symm
  have hcyc (i : Fin (u+v+1)) : B i = (f ^ (i : ℕ)) 1 := by
    rw [hfpow, show B i = D.basis (e.symm i) from Module.Basis.reindex_apply _ _ _]
    exact D.basis_eq_pow (e.symm i)
  have h := markedSingularPair_mem_cyclic_orbit_closure u v B f 1 B hcyc
  convert h using 3
  funext s
  ext i j : 1
  by_cases hs : s = 0
  · simp [reindexPencil, endPencil, hs, Matrix.one_apply]
  · simp only [reindexPencil, Matrix.submatrix_apply, endPencil]
    rw [if_neg hs, if_neg hs]
    change (LinearMap.toMatrix D.basis D.basis f) (e.symm i) (e.symm j) =
      (LinearMap.toMatrix B B f) i j
    simp only [LinearMap.toMatrix_apply,B,Module.Basis.reindex_apply,Module.Basis.repr_reindex_apply]


end TriangleTensorNetwork


namespace TriangleTensorNetwork

open Matrix

variable {𝕜 : Type*} [Field 𝕜]

private def pairingRows (u v : ℕ) : (Option (Fin u) ⊕ Fin v) ≃ Fin (u+v+1) :=
  (((Equiv.optionCongr Fin.revPerm).trans (finSuccEquiv' (Fin.last u)).symm).sumCongr (.refl _)).trans
    (finSumFinEquiv.trans (finCongr (by omega)))

private def pairingCols (u v : ℕ) : (Fin u ⊕ Option (Fin v)) ≃ Fin (u+v+1) :=
  (Equiv.sumCongr (Fin.revPerm : Fin u ≃ Fin u) (finSuccEquiv v).symm).trans
    (finSumFinEquiv.trans (finCongr (show u+(v+1) = u+v+1 by omega)))

private theorem pairingRows_none (u v : ℕ) : (pairingRows u v (.inl none)).val = u := by
  simp [pairingRows,finSumFinEquiv_apply_left]

private theorem pairingRows_some (u v : ℕ) (i : Fin u) :
    (pairingRows u v (.inl (some i))).val = u-(i.val+1) := by
  simp [pairingRows,finSumFinEquiv_apply_left,Fin.rev]

private theorem pairingRows_right (u v : ℕ) (i : Fin v) :
    (pairingRows u v (.inr i)).val = u+1+i.val := by
  simp [pairingRows,finSumFinEquiv_apply_right]

private theorem pairingCols_left (u v : ℕ) (i : Fin u) :
    (pairingCols u v (.inl i)).val = u-(i.val+1) := by
  simp [pairingCols,finSumFinEquiv_apply_left,Fin.rev]

private theorem pairingCols_none (u v : ℕ) : (pairingCols u v (.inr none)).val = u := by
  simp [pairingCols,finSumFinEquiv_apply_right]

private theorem pairingCols_some (u v : ℕ) (i : Fin v) :
    (pairingCols u v (.inr (some i))).val = u+(i.val+1) := by
  simp [pairingCols,finSumFinEquiv_apply_right]

private theorem markedSingularPair_is_directSum (u v : ℕ) :
    reindexPencil (pairingRows u v) (pairingCols u v) (markedSingularPair (𝕜 := 𝕜) u v) =
      directSumPencil (transposePencil (controlRightChain u)) (controlRightChain v) := by
  funext s
  ext i j : 1
  cases i <;> cases j
  all_goals try cases ‹Option (Fin u)›
  all_goals try cases ‹Option (Fin v)›
  all_goals by_cases hs : s = 0
  all_goals
    simp only [reindexPencil, Matrix.submatrix_apply, markedSingularPair, hs, if_pos, if_neg,
      Matrix.diagonal_apply, chainShift, Matrix.of_apply, directSumPencil, transposePencil,
      Matrix.transpose_apply, controlRightChain, Matrix.fromBlocks_apply₁₁, Matrix.fromBlocks_apply₁₂,
      Matrix.fromBlocks_apply₂₁, Matrix.fromBlocks_apply₂₂, Matrix.zero_apply]
  all_goals
    simp only [hs, ite_true, ite_false, Matrix.of_apply, Option.some.injEq, reduceCtorEq,
      not_false_eq_true, Fin.ext_iff, pairingRows_none, pairingRows_some, pairingRows_right,
      pairingCols_left, pairingCols_none, pairingCols_some]
  all_goals
    try split_ifs <;> try rfl
    all_goals omega

/-- A companion pencil of arbitrary prescribed monic characteristic polynomial
degenerates to the left and right singular chains of the same total size. -/
theorem singularPair_mem_companion_orbit_closure [Infinite 𝕜] (u v : ℕ)
    (p : Polynomial 𝕜) (hp : p.Monic) (hdeg : p.natDegree = u+v+1) :
    ReindexedOrbitClosure (directSumPencil (transposePencil (controlRightChain u)) (controlRightChain v))
      (fun s : Fin 2 => if s = 0 then 1 else monicCompanion p hp) := by
  have h := markedSingularPair_mem_companion_orbit_closure u v p hp hdeg
  have h' := reindexPencil_strictOrbitClosure (pairingRows u v) (pairingCols u v) h
  rw [markedSingularPair_is_directSum] at h'
  exact ⟨(pairingRows u v).trans (finCongr hdeg.symm), (pairingCols u v).trans (finCongr hdeg.symm), h'⟩


end TriangleTensorNetwork

end

section

open scoped BigOperators

namespace TriangleTensorNetwork

variable {𝕜 σ : Type*} [Field 𝕜]

private theorem tangent_monomial_coeff (d : σ →₀ ℕ) (z : 𝕜) (v : σ → 𝕜)
    (w : σ → Polynomial 𝕜) (m : ℕ) :
    (MvPolynomial.eval₂Hom Polynomial.C (fun i => Polynomial.X * (Polynomial.C (v i) +
      Polynomial.X * w i)) (MvPolynomial.monomial d z)).coeff m =
    if d.degree = m then MvPolynomial.eval v (MvPolynomial.monomial d z)
    else if m < d.degree then 0 else
      (MvPolynomial.eval₂Hom Polynomial.C (fun i => Polynomial.X * (Polynomial.C (v i) +
        Polynomial.X * w i)) (MvPolynomial.monomial d z)).coeff m := by
  classical
  have hh : (MvPolynomial.eval₂Hom Polynomial.C (fun i => Polynomial.X *
      (Polynomial.C (v i) + Polynomial.X * w i)) (MvPolynomial.monomial d z)) =
      Polynomial.X ^ d.degree * (Polynomial.C z * d.prod fun i n =>
        (Polynomial.C (v i) + Polynomial.X * w i) ^ n) := by
    simp only [MvPolynomial.eval₂Hom_monomial, mul_pow, Finsupp.prod,
      Finset.prod_mul_distrib, Finset.prod_pow_eq_pow_sum, Finsupp.degree_apply]
    ring
  by_cases hm : d.degree = m
  · subst m
    rw [if_pos rfl, hh, Polynomial.coeff_X_pow_mul', if_pos le_rfl, Nat.sub_self,
      Polynomial.coeff_zero_eq_eval_zero, MvPolynomial.eval_monomial]
    change (Polynomial.evalRingHom 0) (Polynomial.C z * d.prod fun i n =>
      (Polynomial.C (v i) + Polynomial.X * w i) ^ n) = z * d.prod fun i n => v i ^ n
    simp only [Finsupp.prod, map_mul, map_prod, map_pow, map_add, Polynomial.coe_evalRingHom,
      Polynomial.eval_X, Polynomial.eval_C, zero_mul, add_zero]
  · rw [if_neg hm]
    split_ifs with h
    · rw [hh, Polynomial.coeff_X_pow_mul', if_neg (not_le.mpr h)]
    · rfl

/-- A polynomial vanishing on a family of curves through a fixed point is zero if
each direction occurs as the linear term of one of the curves. -/
theorem eq_zero_of_surjective_polynomial_tangents [Infinite 𝕜] (f : MvPolynomial σ 𝕜) (p : σ → 𝕜)
    (h : ∀ v : σ → 𝕜, ∃ w : σ → Polynomial 𝕜,
      MvPolynomial.eval₂Hom Polynomial.C (fun i => Polynomial.C (p i) +
        Polynomial.X * (Polynomial.C (v i) + Polynomial.X * w i)) f = 0) : f = 0 := by
  classical
  let g := MvPolynomial.bind₁ (fun i => MvPolynomial.C (p i) + MvPolynomial.X i) f
  have hg (v : σ → 𝕜) : ∃ w : σ → Polynomial 𝕜,
      MvPolynomial.eval₂Hom Polynomial.C (fun i => Polynomial.X * (Polynomial.C (v i) +
        Polynomial.X * w i)) g = 0 := by
    obtain ⟨w, hw⟩ := h v
    refine ⟨w, ?_⟩
    change MvPolynomial.aeval _ (MvPolynomial.bind₁ _ f) = 0
    rw [MvPolynomial.aeval_bind₁]
    have hh : (fun i => MvPolynomial.aeval (fun j => Polynomial.X * (Polynomial.C (v j) +
        Polynomial.X * w j)) (MvPolynomial.C (p i) + MvPolynomial.X i)) =
        fun i => Polynomial.C (p i) + Polynomial.X * (Polynomial.C (v i) + Polynomial.X * w i) := by
      funext i
      simp only [map_add, MvPolynomial.aeval_C, MvPolynomial.aeval_X, Polynomial.algebraMap_eq]
    rw [show _ = _ from hh]
    exact hw
  have hg0 : g = 0 := by
    by_contra hne
    have hex : ∃ m, MvPolynomial.homogeneousComponent m g ≠ 0 := by
      by_contra! hh
      apply hne
      rw [← MvPolynomial.sum_homogeneousComponent (φ := g)]
      simp [hh]
    let m := Nat.find hex
    have hm : MvPolynomial.homogeneousComponent m g ≠ 0 := Nat.find_spec hex
    apply hm
    apply MvPolynomial.funext
    intro v
    obtain ⟨w, hw⟩ := hg v
    have hcoeff := congrArg (fun z : Polynomial 𝕜 => z.coeff m) hw
    simp only [Polynomial.coeff_zero] at hcoeff
    rw [map_zero]
    refine Eq.trans ?_ hcoeff
    rw [MvPolynomial.homogeneousComponent_apply, map_sum, Finset.sum_filter]
    conv_rhs => arg 1; arg 2; rw [g.as_sum]
    simp only [map_sum, Polynomial.finsetSum_coeff]
    apply Finset.sum_congr rfl
    intro d hd
    rw [tangent_monomial_coeff]
    by_cases he : d.degree = m
    · simp [he]
    · rcases lt_or_gt_of_ne he with hlt | hgt
      · have hsmall : MvPolynomial.homogeneousComponent d.degree g = 0 := by
          exact not_not.mp (Nat.find_min hex hlt)
        have hs := congrArg (MvPolynomial.coeff d) hsmall
        simp [MvPolynomial.coeff_homogeneousComponent] at hs
        exact (MvPolynomial.mem_support_iff.mp hd hs).elim
      · simp [he, hgt]
  apply MvPolynomial.funext
  intro z
  have hzero := congrArg (MvPolynomial.eval (fun i => z i - p i)) hg0
  change MvPolynomial.aeval (fun i => z i - p i) (MvPolynomial.bind₁ _ f) = _ at hzero
  rw [MvPolynomial.aeval_bind₁] at hzero
  have hh : (fun i => MvPolynomial.aeval (fun j => z j - p j)
      (MvPolynomial.C (p i) + MvPolynomial.X i)) = z := by
    funext i
    simp only [map_add, MvPolynomial.aeval_C, MvPolynomial.aeval_X,
      Algebra.algebraMap_self, RingHom.id_apply]
    abel
  rw [show _ = _ from hh] at hzero
  exact hzero

open Matrix

set_option maxHeartbeats 3000000 in
/-- Surjectivity of the infinitesimal row-column action implies density of the
strict orbit over any infinite field. -/
theorem zariskiClosure_eq_univ_of_surjective_strict_tangent [Infinite 𝕜]
    {i j : Type*} [Fintype i] [Fintype j] [DecidableEq i] [DecidableEq j]
    (P : Pencil i j 𝕜) (S : Set (Pencil i j 𝕜))
    (horbit : ∀ L : (Matrix i i 𝕜)ˣ, ∀ R : (Matrix j j 𝕜)ˣ, sandwich L.val R.val P ∈ S)
    (htangent : ∀ V : Pencil i j 𝕜, ∃ (L : Matrix i i 𝕜) (R : Matrix j j 𝕜),
      ∀ s, L * P s + P s * R = V s) : zariskiClosure S = Set.univ := by
  classical
  apply Set.eq_univ_of_forall
  intro Q f hf
  suffices f = 0 by simp [this]
  apply eq_zero_of_surjective_polynomial_tangents f (coordinates P)
  intro v
  let V : Pencil i j 𝕜 := fun s => Matrix.of fun a b => v (s, a, b)
  obtain ⟨L, R, hLR⟩ := htangent V
  let Lp : Matrix i i (Polynomial 𝕜) := 1 + (Polynomial.X : Polynomial 𝕜) • L.map Polynomial.C
  let Rp : Matrix j j (Polynomial 𝕜) := 1 + (Polynomial.X : Polynomial 𝕜) • R.map Polynomial.C
  let d : Polynomial 𝕜 := Lp.det * Rp.det
  let γ : Pencil i j (Polynomial 𝕜) := fun s => Lp * (P s).map Polynomial.C * Rp
  have hle (t : 𝕜) : Lp.map (Polynomial.evalRingHom t) = 1 + t • L := by
    ext a b : 1
    by_cases hab : a = b <;> simp [Lp, Matrix.map_apply, hab, smul_eq_mul] <;> exact mul_comm _ _
  have hre (t : 𝕜) : Rp.map (Polynomial.evalRingHom t) = 1 + t • R := by
    ext a b : 1
    by_cases hab : a = b <;> simp [Rp, Matrix.map_apply, hab, smul_eq_mul] <;> exact mul_comm _ _
  have hd : d ≠ 0 := by
    intro hz
    have H : (Polynomial.evalRingHom (0 : 𝕜)) d ≠ 0 := by
      change (Polynomial.evalRingHom 0) (Lp.det * Rp.det) ≠ 0
      rw [map_mul, RingHom.map_det, RingHom.map_det, RingHom.mapMatrix_apply,
        RingHom.mapMatrix_apply, hle, hre]
      simp
    rw [hz, map_zero] at H
    exact H rfl
  have hγt (t : 𝕜) (ht : d.eval t ≠ 0) : (fun s => (γ s).map (Polynomial.evalRingHom t)) ∈ S := by
    change (Polynomial.evalRingHom t) (Lp.det * Rp.det) ≠ 0 at ht
    rw [map_mul, RingHom.map_det, RingHom.map_det, RingHom.mapMatrix_apply,
      RingHom.mapMatrix_apply, hle, hre, mul_ne_zero_iff] at ht
    have hl : IsUnit (1 + t • L) := (Matrix.isUnit_iff_isUnit_det _).mpr (isUnit_iff_ne_zero.mpr ht.1)
    have hr : IsUnit (1 + t • R) := (Matrix.isUnit_iff_isUnit_det _).mpr (isUnit_iff_ne_zero.mpr ht.2)
    convert horbit hl.unit hr.unit using 1
    funext s
    have hPe : ((P s).map Polynomial.C).map (Polynomial.evalRingHom t) = P s := by
      ext a b : 1
      simp [Matrix.map_apply]
    simp only [γ, sandwich, Matrix.map_mul, hle, hPe, hre, IsUnit.unit_spec]
  have hz : MvPolynomial.eval₂Hom Polynomial.C (coordinates γ) f = 0 := by
    apply Polynomial.funext
    intro t
    have h := pencilCurve_mem_zariskiClosure γ d hd S hγt t f hf
    change (Polynomial.evalRingHom t) (MvPolynomial.eval₂Hom Polynomial.C (coordinates γ) f) = _
    rw [MvPolynomial.map_eval₂Hom]
    have H : (Polynomial.evalRingHom t).comp Polynomial.C = RingHom.id 𝕜 := by ext c <;> simp
    rw [H]
    have hs : (fun x => (Polynomial.evalRingHom t) (coordinates γ x)) =
        coordinates (fun s => (γ s).map (Polynomial.evalRingHom t)) := by
      funext ⟨s,a,b⟩
      rfl
    rw [hs, Polynomial.eval_zero]
    exact h
  let w : Coordinate i j → Polynomial 𝕜 := fun x => Polynomial.C ((L * P x.1 * R) x.2.1 x.2.2)
  refine ⟨w, ?_⟩
  have he : (fun x => Polynomial.C (coordinates P x) + Polynomial.X *
      (Polynomial.C (v x) + Polynomial.X * w x)) = coordinates γ := by
    funext ⟨s, a, b⟩
    change Polynomial.C (P s a b) + Polynomial.X * (Polynomial.C (v (s,a,b)) +
      Polynomial.X * Polynomial.C ((L * P s * R) a b)) = (Lp * (P s).map Polynomial.C * Rp) a b
    have hv : v (s,a,b) = (L * P s + P s * R) a b :=
      (congrArg (fun M : Matrix i j 𝕜 => M a b) (hLR s)).symm
    rw [hv, Matrix.add_apply, map_add]
    simp only [Lp, Rp, Matrix.add_mul, Matrix.mul_add, Matrix.one_mul, Matrix.mul_one,
      Matrix.smul_mul, Matrix.mul_smul, ← Matrix.map_mul, Matrix.add_apply,
      Matrix.smul_apply, Matrix.map_apply, smul_eq_mul]
    ring
  rw [he]
  exact hz

end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

open Matrix

variable {𝕜 : Type*} [Field 𝕜]

private def diagonalFromLeft (D : ℕ → ℕ → 𝕜) (r : ℕ) : ℕ → 𝕜
  | 0 => D r 0
  | c+1 => D r (c+1) + diagonalFromLeft D (r-1) c

private def diagonalFromRight (D : ℕ → ℕ → 𝕜) (m r : ℕ) : ℕ → 𝕜
  | 0 => 0
  | d+1 => diagonalFromRight D m (r+1) d - D (r+1) (m-d)

private def tangentDiagonal (D : ℕ → ℕ → 𝕜) (m r c : ℕ) : 𝕜 :=
  if c < r then diagonalFromLeft D r c else diagonalFromRight D m r (m-c)

private theorem tangentDiagonal_step (D : ℕ → ℕ → 𝕜) (m r c : ℕ)
    (hr : r+1 ≤ m) (hc : c ≤ m) :
    (if c < m then tangentDiagonal D m (r+1) c else 0) -
      (if 0 < c then tangentDiagonal D m r (c-1) else 0) = D (r+1) c := by
  by_cases hl : c < r+1
  · have hcm : c < m := by omega
    rw [if_pos hcm, tangentDiagonal, if_pos hl]
    cases c with
    | zero => simp [diagonalFromLeft]
    | succ c =>
      have hcr : c < r := by omega
      rw [if_pos (Nat.zero_lt_succ _)]
      simp [tangentDiagonal, hcr, diagonalFromLeft]
  · have hcp : 0 < c := by omega
    have hcr : ¬ c-1 < r := by omega
    rw [if_pos hcp, show tangentDiagonal D m r (c-1) = diagonalFromRight D m r (m-(c-1)) by
      simp only [tangentDiagonal, if_neg hcr]]
    by_cases hcm : c < m
    · rw [if_pos hcm, tangentDiagonal, if_neg hl,
        show m-(c-1) = (m-c)+1 by omega, diagonalFromRight, show m-(m-c) = c by omega]
      abel
    · have he : c = m := by omega
      subst c
      rw [if_neg (Nat.lt_irrefl m), show m-(m-1) = 1 by omega, diagonalFromRight]
      simp [diagonalFromRight]

/-- Block diagonal sum of right singular chains, in consecutive column coordinates. -/
def consecutiveRightChains {ι : Type*} [DecidableEq ι] (n : ι → ℕ) :
    Pencil (Σ i, Fin (n i)) (Σ i, Fin (n i + 1)) 𝕜 :=
  fun s => Matrix.of fun i j =>
    if i.1 = j.1 ∧ j.2.val = i.2.val + (if s = 0 then 0 else 1) then 1 else 0

set_option maxHeartbeats 4000000 in
/-- The row-column action at a right-chain pencil has surjective differential
when the lengths differ by at most one. -/
theorem consecutiveRightChains_tangent {ι : Type*} [Fintype ι] [DecidableEq ι]
    (n : ι → ℕ) (hbal : ∀ i j, n i ≤ n j+1)
    (V : Pencil (Σ i, Fin (n i)) (Σ i, Fin (n i+1)) 𝕜) :
    ∃ (L : Matrix (Σ i, Fin (n i)) (Σ i, Fin (n i)) 𝕜)
      (R : Matrix (Σ i, Fin (n i+1)) (Σ i, Fin (n i+1)) 𝕜),
      ∀ s, L * consecutiveRightChains n s + consecutiveRightChains n s * R = V s := by
  classical
  let ext (s : Fin 2) (i j : ι) (r c : ℕ) : 𝕜 :=
    if hr : r < n i then if hc : c < n j+1 then V s ⟨i, ⟨r, hr⟩⟩ ⟨j, ⟨c, hc⟩⟩ else 0 else 0
  let D (i j : ι) (r c : ℕ) := ext 0 i j r c - ext 1 i j (r-1) c
  let ell (i j : ι) (r c : ℕ) := tangentDiagonal (D i j) (n j) r c
  let L : Matrix (Σ i, Fin (n i)) (Σ i, Fin (n i)) 𝕜 :=
    Matrix.of fun r c => ell r.1 c.1 r.2.val c.2.val
  let R : Matrix (Σ i, Fin (n i+1)) (Σ i, Fin (n i+1)) 𝕜 := Matrix.of fun r c =>
    if r.2.val < n r.1 then ext 0 r.1 c.1 r.2.val c.2.val -
      (if c.2.val < n c.1 then ell r.1 c.1 r.2.val c.2.val else 0)
    else ext 1 r.1 c.1 (r.2.val-1) c.2.val -
      (if 0 < c.2.val then ell r.1 c.1 (r.2.val-1) (c.2.val-1) else 0)
  have hcast (s : Fin 2) (i j : ι) (r : Fin (n i)) (c : Fin (n j+1)) :
      ext s i j r.val c.val = V s ⟨i,r⟩ ⟨j,c⟩ := by
    simp only [ext, dif_pos r.isLt, dif_pos c.isLt, Fin.eta]
  have hleft (s : Fin 2) (i j : ι) (r : Fin (n i)) (c : Fin (n j+1)) :
      (L * consecutiveRightChains (𝕜 := 𝕜) n s : Matrix _ _ 𝕜) ⟨i,r⟩ ⟨j,c⟩ =
        if s = 0 then (if c.val < n j then ell i j r.val c.val else 0)
        else if 0 < c.val then ell i j r.val (c.val-1) else 0 := by
    let k : ℕ := if s = 0 then 0 else 1
    change (∑ x, L ⟨i,r⟩ x * (if x.1 = j ∧ c.val = x.2.val+k then 1 else 0)) = _
    by_cases h : k ≤ c.val ∧ c.val-k < n j
    · let x : Σ j, Fin (n j) := ⟨j, ⟨c.val-k, h.2⟩⟩
      rw [Finset.sum_eq_single x]
      · have hv : c.val = c.val-k+k := by omega
        simp only [x, true_and, if_pos rfl, if_pos hv, mul_one]
        by_cases hs : s = 0
        · have hc : c.val < n j := by simpa [k, hs] using h.2
          simp [hs, hc, L, k]
        · have hc : 0 < c.val := by
            have he : 1 ≤ c.val := by simpa [k, hs] using h.1
            omega
          simp [hs, hc, L, k]
      · rintro ⟨x, a⟩ _ hne
        by_cases he : x = j ∧ c.val = a.val+k
        · obtain ⟨rfl, he⟩ := he
          exfalso
          apply hne
          congr 1
          exact Fin.ext (by simp [x]; omega)
        · simp [he]
      · simp
    · rw [Finset.sum_eq_zero]
      · by_cases hs : s = 0
        · have hc : ¬ c.val < n j := by simpa [k, hs] using h
          simp [hs, hc]
        · have hc : ¬ 0 < c.val := by
            intro hp
            apply h
            constructor <;> simp [k, hs] <;> omega
          simp [hs, hc]
      · rintro ⟨x, a⟩ _
        by_cases he : x = j ∧ c.val = a.val+k
        · obtain ⟨rfl, he⟩ := he
          exact (h ⟨by omega, by have := a.isLt; omega⟩).elim
        · simp [he]
  have hright (s : Fin 2) (i j : ι) (r : Fin (n i)) (c : Fin (n j+1)) :
      (consecutiveRightChains (𝕜 := 𝕜) n s * R : Matrix _ _ 𝕜) ⟨i,r⟩ ⟨j,c⟩ =
        R ⟨i, ⟨r.val + (if s = 0 then 0 else 1), by split <;> omega⟩⟩ ⟨j,c⟩ := by
    let x : Σ i, Fin (n i+1) := ⟨i, ⟨r.val + (if s = 0 then 0 else 1), by split <;> omega⟩⟩
    change (∑ y, (if i = y.1 ∧ y.2.val = r.val + (if s = 0 then 0 else 1) then 1 else 0) *
        R y ⟨j,c⟩) = R x ⟨j,c⟩
    rw [Finset.sum_eq_single x]
    · simp [x]
    · rintro ⟨y,a⟩ _ hne
      by_cases h : i = y ∧ a.val = r.val + (if s = 0 then 0 else 1)
      · obtain ⟨rfl, ha⟩ := h
        exact (hne (by congr 1; exact Fin.ext ha)).elim
      · simp [h]
    · simp
  refine ⟨L, R, fun s => ?_⟩
  ext ⟨i,r⟩ ⟨j,c⟩ : 1
  rw [Matrix.add_apply, hleft, hright]
  by_cases hs : s = 0
  · subst s
    simp only [if_pos rfl, add_zero, R, Matrix.of_apply, r.isLt, if_true, hcast]
    abel
  · have h₁ : s = 1 := by fin_cases s <;> simp_all
    subst s
    have h10 : (1 : Fin 2) ≠ 0 := by decide
    simp only [if_neg h10, R, Matrix.of_apply, Nat.add_sub_cancel]
    rw [← hcast 1 i j r c]
    by_cases hi : r.val+1 < n i
    · rw [if_pos hi]
      have H := tangentDiagonal_step (D i j) (n j) r.val c.val (by have := hbal i j; omega)
        (by have := c.isLt; omega)
      change (if c.val < n j then ell i j (r.val+1) c.val else 0) -
        (if 0 < c.val then ell i j r.val (c.val-1) else 0) = _ at H
      change _ = ext 0 i j (r.val+1) c.val - ext 1 i j (r.val+1-1) c.val at H
      rw [Nat.add_sub_cancel] at H
      linear_combination -H
    · rw [if_neg hi]
      abel

end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

open Matrix

variable {𝕜 : Type*} [Field 𝕜]

def controlChainRowEquiv (n : ℕ) : Fin n ≃ Fin n := Fin.revPerm

def controlChainColEquiv (n : ℕ) : Fin (n+1) ≃ Option (Fin n) :=
  Fin.revPerm.trans (finSuccEquiv n)

theorem controlChainColEquiv_eq_none_iff (n : ℕ) (c : Fin (n+1)) :
    controlChainColEquiv n c = none ↔ c.val = n := by
  rw [controlChainColEquiv, Equiv.trans_apply, finSuccEquiv_eq_none]
  constructor
  · intro h
    have H := congrArg Fin.val h
    simp only [Fin.revPerm_apply, Fin.val_rev, Fin.val_zero] at H
    omega
  · intro h
    apply Fin.ext
    simp [h]

theorem controlChainColEquiv_eq_some_iff (n : ℕ) (c : Fin (n+1)) (a : Fin n) :
    controlChainColEquiv n c = some a ↔ c.val + a.val + 1 = n := by
  unfold controlChainColEquiv
  rw [Equiv.trans_apply]
  constructor
  · intro h
    have H : Fin.revPerm c = a.succ := by
      apply (finSuccEquiv n).injective
      simpa using h
    have H' := congrArg Fin.val H
    simp only [Fin.revPerm_apply, Fin.val_rev, Fin.val_succ] at H'
    omega
  · intro h
    have H : Fin.revPerm c = a.succ := by
      apply Fin.ext
      simp only [Fin.revPerm_apply, Fin.val_rev, Fin.val_succ]
      omega
    simp [H]

theorem controlRightChain_reversed_coordinates (n : ℕ) (s : Fin 2) (r : Fin n) (c : Fin (n+1)) :
    (controlRightChain n s : Matrix _ _ 𝕜) (controlChainRowEquiv n r) (controlChainColEquiv n c) =
      if c.val = r.val + (if s = 0 then 0 else 1) then 1 else 0 := by
  have hr := r.isLt
  have hrow : (controlChainRowEquiv n r).val = n-1-r.val := by
    simp [controlChainRowEquiv]
    omega
  by_cases hs : s = 0
  · have he : controlChainColEquiv n c = some (controlChainRowEquiv n r) ↔ c.val = r.val := by
      rw [controlChainColEquiv_eq_some_iff, hrow]
      omega
    simp [controlRightChain, hs, he]
  · cases h : controlChainColEquiv n c with
    | none =>
      have H := (controlChainColEquiv_eq_none_iff n c).mp h
      have he : (controlChainRowEquiv n r).val = 0 ↔ c.val = r.val+1 := by rw [hrow]; omega
      simp [controlRightChain, hs, h, he]
    | some a =>
      have H := (controlChainColEquiv_eq_some_iff n c a).mp h
      have he : (controlChainRowEquiv n r).val = a.val+1 ↔ c.val = r.val+1 := by rw [hrow]; omega
      simp [controlRightChain, hs, h, he]

def sumControlRightChains {ι : Type*} [DecidableEq ι] (n : ι → ℕ) :
    Pencil (Σ i, Fin (n i)) (Σ i, Option (Fin (n i))) 𝕜 :=
  fun s => Matrix.of fun r c => if h : c.1 = r.1 then
    controlRightChain (n r.1) s r.2 (h ▸ c.2) else 0

theorem reindex_sumControlRightChains {ι : Type*} [DecidableEq ι] (n : ι → ℕ) :
    reindexPencil (Equiv.sigmaCongrRight fun i => controlChainRowEquiv (n i))
      (Equiv.sigmaCongrRight fun i => controlChainColEquiv (n i))
      (sumControlRightChains n : Pencil _ _ 𝕜) = consecutiveRightChains n := by
  funext s
  ext ⟨i,r⟩ ⟨j,c⟩ : 1
  by_cases h : j = i
  · subst j
    simp [reindexPencil, sumControlRightChains, consecutiveRightChains, controlRightChain_reversed_coordinates]
  · simp [reindexPencil, sumControlRightChains, consecutiveRightChains, h, Ne.symm h]

/-- For balanced lengths every equally sized right pencil is a degeneration of the chain sum. -/
theorem sumControlRightChains_dense [Infinite 𝕜] {ι : Type*} [Fintype ι] [DecidableEq ι]
    (n : ι → ℕ) (hbal : ∀ i j, n i ≤ n j+1)
    (Q : Pencil (Σ i, Fin (n i)) (Σ i, Option (Fin (n i))) 𝕜) :
    Q ∈ zariskiClosure (strictOrbit (sumControlRightChains n)) := by
  classical
  let er := Equiv.sigmaCongrRight fun i => controlChainRowEquiv (n i)
  let ec := Equiv.sigmaCongrRight fun i => controlChainColEquiv (n i)
  have hd := zariskiClosure_eq_univ_of_surjective_strict_tangent (consecutiveRightChains n)
    (strictOrbit (consecutiveRightChains n)) (fun L R => ⟨L,R,rfl⟩) (consecutiveRightChains_tangent n hbal :
      ∀ V : Pencil _ _ 𝕜, _)
  have H : reindexPencil er ec Q ∈ zariskiClosure (strictOrbit (consecutiveRightChains n)) :=
    hd.symm ▸ Set.mem_univ _
  have hr : reindexPencil er ec (sumControlRightChains n : Pencil _ _ 𝕜) = consecutiveRightChains n :=
    reindex_sumControlRightChains n
  rw [← hr] at H
  have H' := reindexPencil_strictOrbitClosure er.symm ec.symm H
  have hinv (T : Pencil (Σ i, Fin (n i)) (Σ i, Option (Fin (n i))) 𝕜) :
      reindexPencil er.symm ec.symm (reindexPencil er ec T) = T := by
    funext s
    ext i j : 1
    simp [reindexPencil]
  rwa [hinv, hinv] at H'

end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

open Matrix

variable {𝕜 : Type*} [Field 𝕜]

theorem reindexedOrbitClosure_reindex {i j r s : Type*}
    [Fintype i] [Fintype j] [Fintype r] [Fintype s]
    [DecidableEq i] [DecidableEq j] [DecidableEq r] [DecidableEq s]
    (e : r ≃ i) (f : s ≃ j) (P : Pencil i j 𝕜) :
    ReindexedOrbitClosure (reindexPencil e f P) P := by
  exact ⟨e,f, fun g hg => hg _ ⟨1,1,by funext t; simp [sandwich]⟩⟩

theorem reindexedOrbitClosure_unreindex {i j r s : Type*}
    [Fintype i] [Fintype j] [Fintype r] [Fintype s]
    [DecidableEq i] [DecidableEq j] [DecidableEq r] [DecidableEq s]
    (e : r ≃ i) (f : s ≃ j) (P : Pencil i j 𝕜) :
    ReindexedOrbitClosure P (reindexPencil e f P) := by
  have H := reindexedOrbitClosure_reindex e.symm f.symm (reindexPencil e f P)
  have he : reindexPencil e.symm f.symm (reindexPencil e f P) = P := by
    funext t
    ext a b : 1
    simp [reindexPencil]
  rwa [he] at H

private theorem reindex_directSumPencil_swap {i j k l : Type*} (P : Pencil i j 𝕜) (Q : Pencil k l 𝕜) :
    reindexPencil (Equiv.sumComm k i) (Equiv.sumComm l j) (directSumPencil P Q) =
      directSumPencil Q P := by
  funext t
  ext a b : 1
  cases a <;> cases b <;> rfl

theorem reindexedOrbitClosure_directSum_both {i j r s k l u v : Type*}
    [Fintype i] [Fintype j] [Fintype r] [Fintype s] [Fintype k] [Fintype l] [Fintype u] [Fintype v]
    [DecidableEq i] [DecidableEq j] [DecidableEq r] [DecidableEq s]
    [DecidableEq k] [DecidableEq l] [DecidableEq u] [DecidableEq v]
    {P : Pencil i j 𝕜} {Q : Pencil r s 𝕜} {W : Pencil k l 𝕜} {Z : Pencil u v 𝕜}
    (h₁ : ReindexedOrbitClosure P Q) (h₂ : ReindexedOrbitClosure W Z) :
    ReindexedOrbitClosure (directSumPencil P W) (directSumPencil Q Z) := by
  have H₁ := reindexedOrbitClosure_directSum W h₁
  have H₂ := reindexedOrbitClosure_directSum Q h₂
  have hW := reindexedOrbitClosure_reindex (Equiv.sumComm r k) (Equiv.sumComm s l) (directSumPencil W Q)
  have hZ := reindexedOrbitClosure_unreindex (Equiv.sumComm r u) (Equiv.sumComm s v) (directSumPencil Z Q)
  rw [reindex_directSumPencil_swap] at hW hZ
  exact reindexedOrbitClosure_trans H₁ (reindexedOrbitClosure_trans hW (reindexedOrbitClosure_trans H₂ hZ))

/-- Assemble a finite family of rectangular pencils along their diagonal blocks. -/
def familyBlockPencil {I : Type*} [DecidableEq I] {ι κ : I → Type*}
    (blocks : ∀ t, Pencil (ι t) (κ t) 𝕜) : Pencil (Σ t, ι t) (Σ t, κ t) 𝕜 :=
  fun s => Matrix.of fun a b => if h : b.1 = a.1 then blocks a.1 s a.2 (h ▸ b.2) else 0

def splitSigmaFinSucc {n : ℕ} (X : Fin (n+1) → Type*) :
    (X 0 ⊕ (Σ j : Fin n, X j.succ)) ≃ (Σ j, X j) where
  toFun
    | .inl x => ⟨0,x⟩
    | .inr ⟨j,x⟩ => ⟨j.succ,x⟩
  invFun x := Fin.cases (motive := fun j => X j → _) Sum.inl (fun j y => Sum.inr ⟨j,y⟩) x.1 x.2
  left_inv := by rintro (x|⟨i,x⟩) <;> simp
  right_inv := by
    rintro ⟨i,x⟩
    induction i using Fin.cases <;> simp

theorem reindex_familyBlockPencil_finSucc {n : ℕ} {ι κ : Fin (n+1) → Type*}
    (blocks : ∀ t, Pencil (ι t) (κ t) 𝕜) :
    reindexPencil (splitSigmaFinSucc ι) (splitSigmaFinSucc κ) (familyBlockPencil blocks) =
      directSumPencil (blocks 0) (familyBlockPencil fun j : Fin n => blocks j.succ) := by
  funext t
  ext a b : 1
  rcases a with a|⟨a,x⟩ <;> rcases b with b|⟨b,y⟩
  · simp [reindexPencil, splitSigmaFinSucc, familyBlockPencil, directSumPencil]
  · simp [reindexPencil, splitSigmaFinSucc, familyBlockPencil, directSumPencil]
  · simp [reindexPencil, splitSigmaFinSucc, familyBlockPencil, directSumPencil, Ne.symm (Fin.succ_ne_zero a)]
  · by_cases he : b = a
    · subst b
      simp [reindexPencil, splitSigmaFinSucc, familyBlockPencil, directSumPencil]
    · simp [reindexPencil, splitSigmaFinSucc, familyBlockPencil, directSumPencil, he]

set_option maxHeartbeats 4000000 in
/-- Reindexed orbit closure is compatible with finite block-diagonal sums. -/
theorem reindexedOrbitClosure_familyBlockPencil {n : ℕ} {ι κ ι' κ' : Fin n → Type*}
    [∀ t, Fintype (ι t)] [∀ t, Fintype (κ t)] [∀ t, Fintype (ι' t)] [∀ t, Fintype (κ' t)]
    [∀ t, DecidableEq (ι t)] [∀ t, DecidableEq (κ t)] [∀ t, DecidableEq (ι' t)] [∀ t, DecidableEq (κ' t)]
    (P : ∀ t, Pencil (ι t) (κ t) 𝕜) (Q : ∀ t, Pencil (ι' t) (κ' t) 𝕜)
    (h : ∀ t, ReindexedOrbitClosure (P t) (Q t)) :
    ReindexedOrbitClosure (familyBlockPencil P) (familyBlockPencil Q) := by
  induction n with
  | zero =>
    let e : (Σ t, ι t) ≃ (Σ t, ι' t) := Equiv.equivOfIsEmpty _ _
    let f : (Σ t, κ t) ≃ (Σ t, κ' t) := Equiv.equivOfIsEmpty _ _
    have he : familyBlockPencil P = reindexPencil e f (familyBlockPencil Q) := by
      funext t
      ext a : 1
      exact a.1.elim0
    rw [he]
    exact reindexedOrbitClosure_reindex e f _
  | succ n ih =>
    have H := reindexedOrbitClosure_directSum_both (h 0)
      (ih (fun t => P t.succ) (fun t => Q t.succ) fun t => h t.succ)
    have hP := reindexedOrbitClosure_unreindex (splitSigmaFinSucc ι) (splitSigmaFinSucc κ) (familyBlockPencil P)
    have hQ := reindexedOrbitClosure_reindex (splitSigmaFinSucc ι') (splitSigmaFinSucc κ') (familyBlockPencil Q)
    rw [reindex_familyBlockPencil_finSucc] at hP hQ
    exact reindexedOrbitClosure_trans hP (reindexedOrbitClosure_trans H hQ)

end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

open Matrix

variable {𝕜 : Type*} [Field 𝕜]

theorem balancedRightChains_dominate [Infinite 𝕜] {h : ℕ} {i j : Type*}
    [Fintype i] [Fintype j] [DecidableEq i] [DecidableEq j]
    (n : Fin h → ℕ) (hbal : ∀ t u, n t ≤ n u+1)
    (Q : Pencil i j 𝕜) (hi : Fintype.card i = ∑ t, n t) (hj : Fintype.card j = (∑ t, n t) + h) :
    ReindexedOrbitClosure Q (sumControlRightChains n) := by
  classical
  let er : i ≃ (Σ t, Fin (n t)) := Fintype.equivOfCardEq (by simpa [Fintype.card_sigma] using hi)
  let ec : j ≃ (Σ t, Option (Fin (n t))) := Fintype.equivOfCardEq (by
    simpa [Fintype.card_sigma, Finset.sum_add_distrib] using hj)
  have H := sumControlRightChains_dense n hbal (reindexPencil er.symm ec.symm Q)
  have H' := reindexPencil_strictOrbitClosure er ec H
  have hQ : reindexPencil er ec (reindexPencil er.symm ec.symm Q) = Q := by
    funext s
    ext a b : 1
    simp [reindexPencil]
  exact ⟨er,ec,hQ ▸ H'⟩

theorem balancedLeftChains_dominate [Infinite 𝕜] {h : ℕ} {i j : Type*}
    [Fintype i] [Fintype j] [DecidableEq i] [DecidableEq j]
    (n : Fin h → ℕ) (hbal : ∀ t u, n t ≤ n u+1)
    (Q : Pencil i j 𝕜) (hi : Fintype.card i = (∑ t, n t) + h) (hj : Fintype.card j = ∑ t, n t) :
    ReindexedOrbitClosure Q (transposePencil (sumControlRightChains n)) := by
  have H := reindexedOrbitClosure_transpose (balancedRightChains_dominate n hbal (transposePencil Q) hj hi)
  exact H

theorem familyBlockPencil_transpose {I : Type*} [DecidableEq I] {ι κ : I → Type*}
    (P : ∀ t, Pencil (ι t) (κ t) 𝕜) :
    familyBlockPencil (fun t => transposePencil (P t)) = transposePencil (familyBlockPencil P) := by
  funext s
  ext ⟨a,x⟩ ⟨b,y⟩ : 1
  by_cases h : b = a
  · subst b
    simp [familyBlockPencil, transposePencil]
  · simp [familyBlockPencil, transposePencil, h, Ne.symm h]

theorem reindex_familyBlockPencil_directSum {I : Type*} [DecidableEq I] {ι κ ι' κ' : I → Type*}
    (P : ∀ t, Pencil (ι t) (κ t) 𝕜) (Q : ∀ t, Pencil (ι' t) (κ' t) 𝕜) :
    reindexPencil (Equiv.sigmaSumDistrib ι ι') (Equiv.sigmaSumDistrib κ κ')
      (directSumPencil (familyBlockPencil P) (familyBlockPencil Q)) =
      familyBlockPencil (fun i => directSumPencil (P i) (Q i)) := by
  funext s
  ext ⟨i,a⟩ ⟨j,b⟩ : 1
  by_cases h : j = i
  · subst j
    cases a <;> cases b <;>
      simp [reindexPencil, familyBlockPencil, directSumPencil, Equiv.sigmaSumDistrib]
  · cases a <;> cases b <;>
      simp [reindexPencil, familyBlockPencil, directSumPencil, Equiv.sigmaSumDistrib, h]

theorem familyBlockPencil_square {I : Type*} [DecidableEq I] {ι : I → Type*}
    (P : ∀ t, Pencil (ι t) (ι t) 𝕜) :
    familyBlockPencil P = fun s => Matrix.blockDiagonal' fun t => P t s := by
  funext s
  ext ⟨i,a⟩ ⟨j,b⟩ : 1
  by_cases h : j = i
  · subst j
    simp [familyBlockPencil, Matrix.blockDiagonal'_apply_eq]
  · simp [familyBlockPencil, h, Matrix.blockDiagonal'_apply_ne _ _ _ (Ne.symm h)]

theorem reindex_familyBlockPencil_sumIndex {I J : Type*} [DecidableEq I] [DecidableEq J]
    {ι κ : I ⊕ J → Type*} (P : ∀ t, Pencil (ι t) (κ t) 𝕜) :
    reindexPencil (Equiv.sumSigmaDistrib ι).symm (Equiv.sumSigmaDistrib κ).symm (familyBlockPencil P) =
      directSumPencil (familyBlockPencil fun t => P (.inl t)) (familyBlockPencil fun t => P (.inr t)) := by
  funext s
  ext a b : 1
  rcases a with ⟨i,a⟩|⟨i,a⟩ <;> rcases b with ⟨j,b⟩|⟨j,b⟩
  · by_cases h : j = i
    · subst j
      simp [reindexPencil, familyBlockPencil, directSumPencil, Equiv.sumSigmaDistrib]
    · simp [reindexPencil, familyBlockPencil, directSumPencil, Equiv.sumSigmaDistrib, h]
  · simp [reindexPencil, familyBlockPencil, directSumPencil, Equiv.sumSigmaDistrib]
  · simp [reindexPencil, familyBlockPencil, directSumPencil, Equiv.sumSigmaDistrib]
  · by_cases h : j = i
    · subst j
      simp [reindexPencil, familyBlockPencil, directSumPencil, Equiv.sumSigmaDistrib]
    · simp [reindexPencil, familyBlockPencil, directSumPencil, Equiv.sumSigmaDistrib, h]

set_option maxHeartbeats 4000000 in
/-- Simultaneously replace all paired singular chains by companion pencils. -/
theorem pairedChains_mem_companionFamily_orbit [Infinite 𝕜] {h : ℕ}
    (u v : Fin h → ℕ) (f : Fin h → Polynomial 𝕜) (hf : ∀ t, (f t).Monic)
    (hdeg : ∀ t, (f t).natDegree = u t + v t + 1) :
    ReindexedOrbitClosure (directSumPencil (transposePencil (sumControlRightChains u)) (sumControlRightChains v))
      (familyBlockPencil fun t => fun s : Fin 2 => if s = 0 then 1 else monicCompanion (f t) (hf t)) := by
  let L := fun t => transposePencil (controlRightChain (u t) : Pencil _ _ 𝕜)
  let R := fun t => (controlRightChain (v t) : Pencil _ _ 𝕜)
  have H := reindexedOrbitClosure_familyBlockPencil (fun t => directSumPencil (L t) (R t))
      (fun t => fun s => if s = 0 then 1 else monicCompanion (f t) (hf t))
      (fun t => singularPair_mem_companion_orbit_closure (u t) (v t) (f t) (hf t) (hdeg t))
  rw [← reindex_familyBlockPencil_directSum] at H
  have hR := reindexedOrbitClosure_unreindex (Equiv.sigmaSumDistrib _ _) (Equiv.sigmaSumDistrib _ _)
    (directSumPencil (familyBlockPencil L) (familyBlockPencil R))
  have H' := reindexedOrbitClosure_trans hR H
  rw [show familyBlockPencil L = transposePencil (sumControlRightChains u) from familyBlockPencil_transpose _] at H'
  exact H'

end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

variable {𝕜 : Type*} [Field 𝕜]

private def swapMiddleOfLeftAssociatedSum (a b c : Type*) : (a ⊕ c) ⊕ b ≃ (a ⊕ b) ⊕ c :=
  (Equiv.sumAssoc a c b).trans (((Equiv.refl a).sumCongr (Equiv.sumComm c b)).trans (Equiv.sumAssoc a b c).symm)

theorem directSumPencil_middleSwap {i j k l m n : Type*}
    (P : Pencil i j 𝕜) (Q : Pencil k l 𝕜) (S : Pencil m n 𝕜) :
    reindexPencil (swapMiddleOfLeftAssociatedSum i k m) (swapMiddleOfLeftAssociatedSum j l n)
      (directSumPencil (directSumPencil P Q) S) = directSumPencil (directSumPencil P S) Q := by
  funext t
  ext a b : 1
  rcases a with (a|a)|a <;> rcases b with (b|b)|b <;> rfl

theorem reindexedOrbitClosure_middleSwap {i j k l m n : Type*}
    [Fintype i] [Fintype j] [Fintype k] [Fintype l] [Fintype m] [Fintype n]
    [DecidableEq i] [DecidableEq j] [DecidableEq k] [DecidableEq l] [DecidableEq m] [DecidableEq n]
    (P : Pencil i j 𝕜) (Q : Pencil k l 𝕜) (S : Pencil m n 𝕜) :
    ReindexedOrbitClosure (directSumPencil (directSumPencil P Q) S) (directSumPencil (directSumPencil P S) Q) := by
  have h := reindexedOrbitClosure_unreindex (swapMiddleOfLeftAssociatedSum i k m)
    (swapMiddleOfLeftAssociatedSum j l n) (directSumPencil (directSumPencil P Q) S)
  rwa [directSumPencil_middleSwap] at h

set_option maxHeartbeats 4000000 in
/-- Carry out a sequence of regular-chain erosions on one right chain, then replace
the enlarged right group by any balanced source of the same rectangular size. -/
theorem right_pencil_and_regular_erosion [Infinite 𝕜] {h p E : ℕ}
    {i j k l : Type*} [Fintype i] [Fintype j] [Fintype k] [Fintype l]
    [DecidableEq i] [DecidableEq j] [DecidableEq k] [DecidableEq l]
    (R : Pencil (Fin p) (Fin p ⊕ Fin (h+1)) 𝕜) (J : Pencil i j 𝕜) (J' : Pencil k l 𝕜)
    (w v : Fin (h+1) → ℕ) (hw : ∀ t u, w t ≤ w u+1) (hv : ∀ t u, v t ≤ v u+1)
    (hs : ∑ t, w t = p) (hs' : ∑ t, v t = p+E)
    (he : ReindexedOrbitClosure (directSumPencil (controlRightChain (w 0)) J)
      (directSumPencil (controlRightChain (w 0+E)) J')) :
    ReindexedOrbitClosure (directSumPencil R J) (directSumPencil (sumControlRightChains v) J') := by
  classical
  let W (t : Fin (h+1)) := (controlRightChain (w t) : Pencil _ _ 𝕜)
  let T := familyBlockPencil fun t : Fin h => W t.succ
  let R' := directSumPencil (controlRightChain (w 0+E)) T
  have hR := balancedRightChains_dominate w hw R (by simp [hs]) (by simp [hs])
  have ha : ReindexedOrbitClosure (sumControlRightChains w) (directSumPencil (W 0) T) := by
    change ReindexedOrbitClosure (familyBlockPencil W) _
    have H := reindexedOrbitClosure_unreindex (splitSigmaFinSucc _) (splitSigmaFinSucc _) (familyBlockPencil W)
    rwa [reindex_familyBlockPencil_finSucc] at H
  have hcard : w 0 + (∑ t : Fin h, w t.succ) = p := by rw [← Fin.sum_univ_succ, hs]
  have hi : Fintype.card (Fin (w 0+E) ⊕ (Σ t : Fin h, Fin (w t.succ))) = ∑ t, v t := by
    simp only [Fintype.card_sum, Fintype.card_sigma, Fintype.card_fin, hs']
    omega
  have hj : Fintype.card (Option (Fin (w 0+E)) ⊕ (Σ t : Fin h, Option (Fin (w t.succ)))) =
      (∑ t, v t) + (h+1) := by
    simp [Fintype.card_sigma, hs', Finset.sum_add_distrib]
    omega
  have hfinish := balancedRightChains_dominate v hv R' hi hj
  exact reindexedOrbitClosure_trans (reindexedOrbitClosure_directSum J (reindexedOrbitClosure_trans hR ha))
    (reindexedOrbitClosure_trans (reindexedOrbitClosure_middleSwap (W 0) T J)
      (reindexedOrbitClosure_trans (reindexedOrbitClosure_directSum T he)
        (reindexedOrbitClosure_trans (reindexedOrbitClosure_middleSwap (controlRightChain (w 0+E)) J' T)
          (reindexedOrbitClosure_directSum J' hfinish))))

end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

section CyclicAllocation

private theorem residueIndex_lt_iff {N h i q : ℕ} (hh : 0 < h) (hi : i < h) :
    q*h+i < N ↔ q < N/h + (if i<N%h then 1 else 0) := by
  have hN : N/h*h+N%h = N := by simpa [mul_comm, add_comm] using Nat.mod_add_div N h
  have hr := Nat.mod_lt N hh
  have below (hq : q < N/h) : q*h+i < N := by
    have hmul := Nat.mul_le_mul_right h (Nat.succ_le_of_lt hq)
    rw [Nat.succ_eq_add_one, Nat.add_mul, one_mul] at hmul
    omega
  have above (hq : N/h < q) : N ≤ q*h+i := by
    have hmul := Nat.mul_le_mul_right h (Nat.succ_le_of_lt hq)
    rw [Nat.succ_eq_add_one, Nat.add_mul, one_mul] at hmul
    omega
  rcases lt_trichotomy q (N/h) with hq | he | hg
  · simp [below hq, hq.trans_le (Nat.le_add_right _ _)]
  · subst q
    by_cases hir : i < N%h <;> simp [hir] <;> omega
  · have hzero : ¬ q*h+i < N := by omega
    have hlarge : ¬q < N/h + (if i<N%h then 1 else 0) := by split <;> omega
    simp [hzero, hlarge]

private theorem card_residue_fiber (N h : ℕ) (hh : 0 < h) (i : Fin h) :
    Fintype.card {t : Fin N // t.val % h = i.val} = N/h + (if i.val < N%h then 1 else 0) := by
  let m := N/h + (if i.val < N%h then 1 else 0)
  let e : {t : Fin N // t.val % h = i.val} ≃ Fin m :=
    { toFun := fun t => ⟨t.1.val/h, (residueIndex_lt_iff hh i.isLt).mp (by
        have ht := Nat.mod_add_div t.1.val h
        rw [t.2] at ht
        rw [mul_comm (t.1.val/h), add_comm, ht]
        exact t.1.isLt)⟩
      invFun := fun j => ⟨⟨j.val*h+i.val, (residueIndex_lt_iff hh i.isLt).mpr j.isLt⟩, by
        change (j.val*h+i.val) % h = i.val
        rw [Nat.add_mod]
        simp [Nat.mod_eq_of_lt i.isLt]⟩
      left_inv := by
        intro t
        apply Subtype.ext
        apply Fin.ext
        change t.1.val/h*h+i.val = t.1.val
        simpa [mul_comm, add_comm, t.2] using Nat.mod_add_div t.1.val h
      right_inv := by
        intro j
        apply Fin.ext
        change (j.val*h+i.val)/h = j.val
        rw [add_comm, mul_comm j.val h, Nat.add_mul_div_left _ _ hh, Nat.div_eq_of_lt i.isLt, zero_add] }
  exact (Fintype.card_congr e).trans (Fintype.card_fin m)

/-- Allocating consecutive blocks of slots cyclically gives the desired column sums,
balanced row sums, and per-column capacities. -/
theorem exists_balanced_cyclic_allocation {n h : ℕ} (hh : 0 < h) (δ cap : Fin n → ℕ)
    (hcap : ∀ j, δ j ≤ h * cap j) :
    ∃ X : Fin h → Fin n → ℕ,
      (∀ j, ∑ i, X i j = δ j) ∧ (∀ i j, X i j ≤ cap j) ∧
      ∀ i, ∑ j, X i j = (∑ j, δ j)/h + (if i.val < (∑ j, δ j)%h then 1 else 0) := by
  classical
  let F (j : Fin n) (t : Fin (δ j)) : Fin h := ⟨(finSigmaFinEquiv ⟨j,t⟩).val % h, Nat.mod_lt _ hh⟩
  let X (i : Fin h) (j : Fin n) := Fintype.card {t : Fin (δ j) // F j t = i}
  refine ⟨X, ?_, ?_, ?_⟩
  · intro j
    change (∑ i : Fin h, Fintype.card {t : Fin (δ j) // F j t = i}) = δ j
    rw [← Fintype.card_sigma, Fintype.card_congr (Equiv.sigmaFiberEquiv (F j)), Fintype.card_fin]
  · intro i j
    let g (t : {t : Fin (δ j) // F j t = i}) : Fin (cap j) := ⟨t.1.val / h, by
      apply Nat.div_lt_of_lt_mul
      exact t.1.isLt.trans_le (by simpa [mul_comm] using hcap j)⟩
    have hg : Function.Injective g := by
      intro t u he
      apply Subtype.ext
      apply Fin.ext
      have hq : t.1.val / h = u.1.val / h := congrArg Fin.val he
      have hr : (finSigmaFinEquiv ⟨j,t.1⟩).val % h = (finSigmaFinEquiv ⟨j,u.1⟩).val % h :=
        congrArg Fin.val (t.2.trans u.2.symm)
      simp only [finSigmaFinEquiv_apply] at hr
      have hr' : t.1.val % h = u.1.val % h := Nat.ModEq.add_left_cancel' _ hr
      have ht := Nat.mod_add_div t.1.val h
      have hu := Nat.mod_add_div u.1.val h
      rw [hq, hr'] at ht
      exact ht.symm.trans hu
    simpa [X] using Fintype.card_le_of_injective g hg
  · intro i
    change (∑ j : Fin n, Fintype.card {t : Fin (δ j) // F j t = i}) = _
    rw [← Fintype.card_sigma]
    let e : (Σ j, {t : Fin (δ j) // F j t = i}) ≃
        {s : Σ j, Fin (δ j) // F s.1 s.2 = i} :=
      { toFun := fun z => ⟨⟨z.1, z.2.1⟩, z.2.2⟩
        invFun := fun z => ⟨z.1.1, ⟨z.1.2, z.2⟩⟩
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl }
    rw [Fintype.card_congr e]
    let e' : {s : Σ j, Fin (δ j) // F s.1 s.2 = i} ≃
        {t : Fin (∑ j, δ j) // t.val % h = i.val} :=
      Equiv.subtypeEquiv finSigmaFinEquiv (fun s => ⟨congrArg Fin.val, fun h => Fin.ext (by exact h)⟩)
    rw [Fintype.card_congr e', card_residue_fiber _ _ hh i]

private def cyclicIntervalCount (h start len : ℕ) (i : Fin h) : ℕ :=
  ∑ t : Fin len, if (start+t.val) % h = i.val then 1 else 0

private theorem cyclicIntervalCount_sum {h start len : ℕ} (hh : 0 < h) :
    (∑ i, cyclicIntervalCount h start len i) = len := by
  unfold cyclicIntervalCount
  rw [Finset.sum_comm]
  trans ∑ _t : Fin len, 1
  · apply Finset.sum_congr rfl
    intro t _
    let j : Fin h := ⟨(start+t.val)%h, Nat.mod_lt _ hh⟩
    have he (i : Fin h) : (start+t.val)%h = i.val ↔ j = i :=
      ⟨fun H => Fin.ext (show j.val = i.val from H), congrArg Fin.val⟩
    simp_rw [he]
    simp
  · simp

private theorem cyclicIntervalCount_zero_start {h len : ℕ} (hh : 0 < h) (i : Fin h) :
    cyclicIntervalCount h 0 len i = len/h + (if i.val < len%h then 1 else 0) := by
  rw [← card_residue_fiber len h hh i]
  unfold cyclicIntervalCount
  simp only [zero_add]
  rw [← Finset.sum_filter, Finset.sum_const, smul_eq_mul, mul_one]
  symm
  apply Fintype.card_of_subtype
  simp

private theorem cyclicIntervalCount_balance {h start len : ℕ} (hh : 0 < h) (i j : Fin h) :
    cyclicIntervalCount h start len i ≤ cyclicIntervalCount h start len j + 1 := by
  have formula (x : Fin h) : ∃ y : Fin h, cyclicIntervalCount h start len x = cyclicIntervalCount h 0 len y := by
    let y : Fin h := ⟨(x.val+h-start%h)%h, Nat.mod_lt _ hh⟩
    have hx : (start+y.val)%h = x.val := by
      change (start+(x.val+h-start%h)%h)%h = x.val
      have ha : start%h ≤ x.val+h := (Nat.mod_lt _ hh).le.trans (Nat.le_add_left _ _)
      rw [Nat.add_mod_mod, ← Nat.mod_add_mod start h, Nat.add_comm (start%h),
        Nat.sub_add_cancel ha, Nat.add_mod_right, Nat.mod_eq_of_lt x.isLt]
    refine ⟨y, ?_⟩
    unfold cyclicIntervalCount
    apply Finset.sum_congr rfl
    intro t _
    have he : (start+t.val)%h = x.val ↔ (0+t.val)%h = y.val := by
      rw [zero_add]
      constructor
      · intro ht
        have H : start+t.val ≡ start+y.val [MOD h] := ht.trans hx.symm
        exact (Nat.ModEq.add_left_cancel' start H).trans (Nat.mod_eq_of_lt y.isLt)
      · intro ht
        have H : t.val ≡ y.val [MOD h] := ht.trans (Nat.mod_eq_of_lt y.isLt).symm
        have ht' := Nat.ModEq.add_left start H
        change (start + t.val)%h = (start + y.val)%h at ht'
        exact ht'.trans hx
    simp only [he]
  obtain ⟨x, hx⟩ := formula i
  obtain ⟨y, hy⟩ := formula j
  rw [hx, hy, cyclicIntervalCount_zero_start hh, cyclicIntervalCount_zero_start hh]
  split <;> split <;> omega

/-- Choose balanced left and right lengths whose paired total lengths agree pointwise
with the cyclic allocation of a total budget of `l+r+h`. -/
theorem exists_paired_balanced_lengths {h : ℕ} (hh : 0 < h) (l r : ℕ) :
    ∃ u v : Fin h → ℕ, (∑ i, u i) = l ∧ (∑ i, v i) = r ∧
      (∀ i j, u i ≤ u j+1) ∧ (∀ i j, v i ≤ v j+1) ∧
      ∀ i, u i + v i + 1 = (l+r+h)/h + (if i.val < (l+r+h)%h then 1 else 0) := by
  refine ⟨cyclicIntervalCount h 0 l, cyclicIntervalCount h l r,
    cyclicIntervalCount_sum hh, cyclicIntervalCount_sum hh,
    cyclicIntervalCount_balance hh, cyclicIntervalCount_balance hh, fun i => ?_⟩
  have hsplit : cyclicIntervalCount h 0 l i + cyclicIntervalCount h l r i = cyclicIntervalCount h 0 (l+r) i := by
    unfold cyclicIntervalCount
    rw [Fin.sum_univ_add]
    simp
  rw [hsplit, cyclicIntervalCount_zero_start hh, Nat.add_mod_right, Nat.add_div_right _ hh]
  omega

end CyclicAllocation

end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

private theorem fin_exists_sum_eq_bounded {n : ℕ} (cap : Fin n → ℕ)
    (m : ℕ) (hm : m ≤ ∑ j, cap j) :
    ∃ k : Fin n → ℕ, (∀ j, k j ≤ cap j) ∧ ∑ j, k j = m := by
  induction n generalizing m with
  | zero =>
    have h0 : m = 0 := by simpa using hm
    exact ⟨fun _ => 0, fun j => j.elim0, by simp [h0]⟩
  | succ n ih =>
    rw [Fin.sum_univ_succ] at hm
    obtain ⟨k, hk, hsum⟩ := ih (fun j => cap j.succ) (m-cap 0) (by omega)
    refine ⟨Fin.cons (min m (cap 0)) k, ?_, ?_⟩
    · intro j
      refine Fin.cases ?_ (fun j => ?_) j
      · simp
      · simpa using hk j
    · rw [Fin.sum_univ_succ]
      simp only [Fin.cons_zero, Fin.cons_succ, hsum]
      omega

/-- Truncate the Jordan chains at each designated root to the largest length
allowed by its multiplicity budget. The missing multiplicities are bounded by
the number of singular pairs times the root multiplicity. -/
theorem exists_jordan_trim {n d b h : ℕ} (k : Fin d → ℕ) (len : Fin n → ℕ)
    (root : Fin n → Option (Fin d))
    (hw : ∀ p, k p * (b-h) ≤ ∑ j, if root j = some p then min (len j) (k p) else 0) :
    ∃ trim : Fin n → ℕ, ∃ deficit : Fin d → ℕ,
      (∀ j, trim j ≤ len j) ∧
      (∀ j, ∀ p, root j = some p → trim j ≤ k p) ∧
      (∀ j, root j = none → trim j = 0) ∧
      (∀ p, (∑ j, if root j = some p then trim j else 0) + deficit p = b*k p) ∧
      (∀ p, deficit p ≤ h*k p) := by
  classical
  let cap (p : Fin d) (j : Fin n) := if root j = some p then min (len j) (k p) else 0
  let taken (p : Fin d) := min (∑ j, cap p j) (b*k p)
  have hex (p : Fin d) := fin_exists_sum_eq_bounded (cap p) (taken p) (min_le_left _ _)
  choose chooseLen hle hsum using hex
  let trim (j : Fin n) := (root j).elim 0 fun p => chooseLen p j
  let deficit (p : Fin d) := b*k p - taken p
  have htrim (p : Fin d) (j : Fin n) : (if root j = some p then trim j else 0) = chooseLen p j := by
    by_cases hr : root j = some p
    · simp [hr, trim]
    · have hz : chooseLen p j = 0 := Nat.le_zero.mp (by simpa [cap, hr] using hle p j)
      simp [hr, hz]
  refine ⟨trim, deficit, ?_, ?_, ?_, ?_, ?_⟩
  · intro j
    cases hr : root j with
    | none => simp [trim, hr]
    | some p =>
      have hp : chooseLen p j ≤ min (len j) (k p) := by simpa [cap, hr] using hle p j
      simpa only [trim, hr, Option.elim_some] using hp.trans (min_le_left _ _)
  · intro j p hr
    have hp : chooseLen p j ≤ min (len j) (k p) := by simpa [cap, hr] using hle p j
    simpa only [trim, hr, Option.elim_some] using hp.trans (min_le_right _ _)
  · intro j hr
    simp [trim, hr]
  · intro p
    simp_rw [htrim, hsum]
    have hf : taken p ≤ b*k p := min_le_right _ _
    dsimp [deficit]
    omega
  · intro p
    have hw' : k p * (b-h) ≤ ∑ j, cap p j := hw p
    by_cases hb : b ≤ h
    · exact (Nat.sub_le _ _).trans (Nat.mul_le_mul_right _ hb)
    · have he : b * k p = (b-h)*k p + h*k p := by
        rw [← Nat.add_mul, Nat.sub_add_cancel (Nat.le_of_not_ge hb)]
      have hk0 : k p * (b-h) ≤ b*k p := by
        rw [mul_comm (k p)]
        exact Nat.mul_le_mul_right _ (Nat.sub_le _ _)
      have ht : k p * (b-h) ≤ taken p := le_min hw' hk0
      rw [mul_comm (k p)] at ht
      dsimp [deficit]
      omega

end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

open Matrix Polynomial

section SelectedBlockMinors

variable {ι : Type*} [Fintype ι] [LinearOrder ι]
variable {row col : ι → Type*}

/-- The product of specified minors of independent blocks is itself a minor of the
combined rectangular block-diagonal matrix. -/
theorem blockDiagonal_selected_minor_dvd {R : Type*} [CommRing R]
    (A : ∀ i, Matrix (row i) (col i) R) (sz : ι → ℕ) (d : R) {n : ℕ}
    (hr : ∀ i, Fin (sz i) → row i) (hc : ∀ i, Fin (sz i) → col i)
    (hsz : ∑ i, sz i = n)
    (h : ∀ r : Fin n → (Σ i, row i), ∀ c : Fin n → (Σ i, col i),
      d ∣ ((Matrix.blockDiagonal' A).submatrix r c).det) :
    d ∣ ∏ i, ((A i).submatrix (hr i) (hc i)).det := by
  classical
  let sr (x : Σ i, Fin (sz i)) : Σ i, row i := ⟨x.1, hr x.1 x.2⟩
  let sc (x : Σ i, Fin (sz i)) : Σ i, col i := ⟨x.1, hc x.1 x.2⟩
  let e : Fin n ≃ (Σ i, Fin (sz i)) := Fintype.equivOfCardEq (by
    simp [Fintype.card_sigma, hsz])
  have he : (Matrix.blockDiagonal' A).submatrix sr sc =
      Matrix.blockDiagonal' (fun i => (A i).submatrix (hr i) (hc i)) := by
    ext ⟨i, x⟩ ⟨j, y⟩
    by_cases h : i = j
    · subst j
      simp [Matrix.blockDiagonal', Matrix.submatrix, sr, sc]
    · simp [Matrix.blockDiagonal', Matrix.submatrix, sr, sc, h]
  have H := h (sr ∘ e) (sc ∘ e)
  change d ∣ (((Matrix.blockDiagonal' A).submatrix sr sc).submatrix e e).det at H
  rw [Matrix.det_submatrix_equiv_self, he] at H
  let blocks (i : ι) := (A i).submatrix (hr i) (hc i)
  have hBlock : (Matrix.blockDiagonal' blocks).det = ∏ i, (blocks i).det := by
    rw [(Matrix.blockTriangular_blockDiagonal' blocks).det_fintype]
    apply Finset.prod_congr rfl
    intro i _
    let f : Fin (sz i) ≃ {x : Σ j, Fin (sz j) // x.1 = i} :=
      { toFun := fun x => ⟨⟨i, x⟩, rfl⟩
        invFun := fun x => cast (congrArg (fun j => Fin (sz j)) x.2) x.1.2
        left_inv := fun _ => rfl
        right_inv := by rintro ⟨⟨j, x⟩, h⟩; change j = i at h; subst j; rfl }
    rw [← Matrix.det_submatrix_equiv_self f]
    congr 1
    ext x y
    simp [Matrix.toSquareBlock, Matrix.toSquareBlockProp, Matrix.submatrix, Matrix.blockDiagonal', f]
  rwa [hBlock] at H

variable {𝕜 : Type*} [Field 𝕜]

private theorem rootMultiplicity_prod_of_ne_zero (x : 𝕜) (f : ι → Polynomial 𝕜)
    (hf : ∀ i, f i ≠ 0) : (∏ i, f i).rootMultiplicity x = ∑ i, (f i).rootMultiplicity x := by
  classical
  suffices ∀ t : Finset ι, (∏ i ∈ t, f i).rootMultiplicity x = ∑ i ∈ t, (f i).rootMultiplicity x by
    exact this Finset.univ
  intro t
  induction t using Finset.induction_on with
  | empty => simp
  | @insert i t h it =>
      rw [Finset.prod_insert h, Finset.sum_insert h, Polynomial.rootMultiplicity_mul
        (mul_ne_zero (hf i) (Finset.prod_ne_zero_iff.mpr fun i _ => hf i)), it]

/-- A single selected minor at each root gives the required truncated Weyr bound. The
available full-rank minors contribute `exponent i` to the root multiplicity. Blocks
with larger exponent are replaced by codimension-one minors of multiplicity zero. -/
theorem truncated_exponent_bound_of_selected_minors
    (A : ∀ i, Matrix (row i) (col i) (Polynomial 𝕜)) (p : Polynomial 𝕜)
    (x : 𝕜) (rankSize exponent : ι → ℕ) {m b defect k : ℕ}
    (hb : b ≤ m) (hsum : ∑ i, rankSize i = m-defect) (hdef : defect ≤ m)
    (hk : (X - C x)^k ∣ p) (hpos : ∀ i, k < exponent i → 0 < rankSize i)
    (hr : ∀ i, Fin (rankSize i - if k < exponent i then 1 else 0) → row i)
    (hc : ∀ i, Fin (rankSize i - if k < exponent i then 1 else 0) → col i)
    (hdet : ∀ i, ((A i).submatrix (hr i) (hc i)).det ≠ 0)
    (hval : ∀ i, (((A i).submatrix (hr i) (hc i)).det).rootMultiplicity x =
      if k < exponent i then 0 else exponent i)
    (hdiv : ∀ s : ℕ, 1 ≤ s → s ≤ b →
      ∀ r : Fin (m-b+s) → (Σ i, row i), ∀ c : Fin (m-b+s) → (Σ i, col i),
        p^s ∣ ((Matrix.blockDiagonal' A).submatrix r c).det) :
    k*(b-defect) ≤ ∑ i, min (exponent i) k := by
  classical
  let t := (Finset.univ.filter fun i => k < exponent i).card
  let low := ∑ i, if k < exponent i then 0 else exponent i
  have ht : ∑ i, (if k < exponent i then 1 else 0) = t := by
    rw [← Finset.sum_filter]
    simp [t]
  have htotal : ∑ i, min (exponent i) k = k*t + low := by
    have hterm (i : ι) : min (exponent i) k =
        (if k < exponent i then k else 0) + (if k < exponent i then 0 else exponent i) := by
      by_cases hi : k < exponent i
      · simp [hi, min_eq_right hi.le]
      · simp [hi, min_eq_left (Nat.le_of_not_gt hi)]
    simp_rw [hterm, Finset.sum_add_distrib]
    congr 1
    rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul, mul_comm]
    rfl
  rw [htotal]
  by_cases htbig : b-defect ≤ t
  · exact (Nat.mul_le_mul_left _ htbig).trans (Nat.le_add_right _ _)
  · let s := b-defect-t
    have hs : 1 ≤ s := by omega
    have hsb : s ≤ b := by omega
    have hcount (i : ι) : rankSize i =
        (rankSize i - if k < exponent i then 1 else 0) + (if k < exponent i then 1 else 0) := by
      by_cases hi : k < exponent i
      · simpa [hi] using (Nat.sub_add_cancel (hpos i hi)).symm
      · simp [hi]
    have hrank := congrArg (fun f : ι → ℕ => ∑ i, f i) (funext hcount)
    simp only [Finset.sum_add_distrib] at hrank
    rw [hsum, ht] at hrank
    have hsz : (∑ i, (rankSize i - (if k < exponent i then 1 else 0))) = m-b+s := by omega
    let f (i : ι) := ((A i).submatrix (hr i) (hc i)).det
    have hprod : p^s ∣ ∏ i, f i :=
      blockDiagonal_selected_minor_dvd A _ _ hr hc hsz (hdiv s hs hsb)
    have hp : (X-C x)^(k*s) ∣ ∏ i, f i := by
      rw [pow_mul]
      exact (pow_dvd_pow_of_dvd hk _).trans hprod
    have hprod0 : (∏ i, f i) ≠ 0 := Finset.prod_ne_zero_iff.mpr fun i _ => hdet i
    have H := (Polynomial.le_rootMultiplicity_iff hprod0).2 hp
    rw [rootMultiplicity_prod_of_ne_zero x f hdet] at H
    have hlow : ∑ i, (f i).rootMultiplicity x = low := Finset.sum_congr rfl fun i _ => hval i
    rw [hlow] at H
    have hc' : b-defect = t+s := by omega
    rw [hc', Nat.mul_add]
    exact Nat.add_le_add_left H _

end SelectedBlockMinors

end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

variable {𝕜 : Type*} [Field 𝕜]

private def oneChainEquiv (α : Type*) : α ≃ (Σ _ : Unit, α) where
  toFun x := ⟨(),x⟩
  invFun x := x.2
  left_inv _ := rfl
  right_inv := by rintro ⟨⟨⟩,x⟩; rfl

theorem controlRightChain_dense [Infinite 𝕜] (v : ℕ) (P : Pencil (Fin v) (Option (Fin v)) 𝕜) :
    P ∈ zariskiClosure (strictOrbit (controlRightChain v)) := by
  let er := oneChainEquiv (Fin v)
  let ec := oneChainEquiv (Option (Fin v))
  have h := sumControlRightChains_dense (fun _ : Unit => v) (by omega)
    (reindexPencil er.symm ec.symm P)
  have h' := reindexPencil_strictOrbitClosure er ec h
  have hP : reindexPencil er ec (reindexPencil er.symm ec.symm P) = P := by
    funext s
    ext i j : 1
    simp [reindexPencil,er,ec]
  have hR : reindexPencil er ec (sumControlRightChains (fun _ : Unit => v) : Pencil _ _ 𝕜) = controlRightChain v := by
    funext s
    ext i j : 1
    simp [reindexPencil,sumControlRightChains,oneChainEquiv,er,ec]
  rwa [hP,hR] at h'

private theorem shearPencil_neg_cancel {i j : Type*} (c : 𝕜) (P : Pencil i j 𝕜) :
    shearPencil c (shearPencil (-c) P) = P := by
  funext s
  by_cases hs : s = 0
  · simp [shearPencil,hs]
  · simp [shearPencil,hs]

/-- The right-chain orbit closure is unchanged by adding a multiple of the
first slice to the second. -/
theorem controlRightChain_reindexedOrbitClosure_shear [Infinite 𝕜] (c : 𝕜) (v : ℕ) :
    ReindexedOrbitClosure (shearPencil c (controlRightChain v : Pencil _ _ 𝕜)) (controlRightChain v) ∧
      ReindexedOrbitClosure (controlRightChain v : Pencil _ _ 𝕜) (shearPencil c (controlRightChain v)) := by
  have h := controlRightChain_dense (𝕜 := 𝕜) v (shearPencil (-c) (controlRightChain v))
  have h' := shearPencil_strictOrbitClosure c h
  rw [shearPencil_neg_cancel] at h'
  exact ⟨⟨.refl _,.refl _,controlRightChain_dense v _⟩,⟨.refl _,.refl _,h'⟩⟩

/-- Move any number of states from a Jordan block at eigenvalue c to one right
singular chain. -/
theorem shifted_trim_orbit_closure_of_dense [Infinite 𝕜] (c : 𝕜) (v n k : ℕ) (hk : k ≤ n) :
    ReindexedOrbitClosure (directSumPencil (controlRightChain v) (shiftedNilpotentChain c n))
      (directSumPencil (controlRightChain (v+k)) (shiftedNilpotentChain c (n-k))) := by
  have hfirst := reindexedOrbitClosure_directSum (shiftedNilpotentChain c n)
    (controlRightChain_reindexedOrbitClosure_shear c v).2
  rw [shiftedNilpotentChain, ← shearPencil_directSum] at hfirst
  have hlast := reindexedOrbitClosure_directSum (shiftedNilpotentChain c (n-k))
    (controlRightChain_reindexedOrbitClosure_shear c (v+k)).1
  rw [shiftedNilpotentChain, ← shearPencil_directSum] at hlast
  exact reindexedOrbitClosure_trans hfirst (reindexedOrbitClosure_trans
    (reindexedOrbitClosure_shear c (nilpotent_trim_orbit_closure v n k hk)) hlast)


end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

open Matrix
open scoped BigOperators

variable {𝕜 : Type*} [Field 𝕜]

private def exchangeLastSummands (i j k : Type*) : ((i ⊕ k) ⊕ j) ≃ ((i ⊕ j) ⊕ k) :=
  (Equiv.sumAssoc i k j).trans (((Equiv.refl i).sumCongr (Equiv.sumComm k j)).trans (Equiv.sumAssoc i j k).symm)

private theorem reindexPencil_directSum_assoc {i j l r s u : Type*}
    (A : Pencil i r 𝕜) (B : Pencil j s 𝕜) (C : Pencil l u 𝕜) :
    reindexPencil (Equiv.sumAssoc i j l) (Equiv.sumAssoc r s u)
      (directSumPencil A (directSumPencil B C)) = directSumPencil (directSumPencil A B) C := by
  funext t
  ext a b : 1
  rcases a with ((a|a)|a) <;> rcases b with ((b|b)|b) <;> rfl

private theorem reindexPencil_directSum_exchange {i j l r s u : Type*}
    (A : Pencil i r 𝕜) (B : Pencil j s 𝕜) (C : Pencil l u 𝕜) :
    reindexPencil (exchangeLastSummands i j l) (exchangeLastSummands r s u)
      (directSumPencil (directSumPencil A B) C) = directSumPencil (directSumPencil A C) B := by
  funext t
  ext a b : 1
  rcases a with ((a|a)|a) <;> rcases b with ((b|b)|b) <;> rfl

private theorem orbitClosure_directSum_assoc {i j l r s u : Type*}
    [Fintype i] [Fintype j] [Fintype l] [Fintype r] [Fintype s] [Fintype u]
    [DecidableEq i] [DecidableEq j] [DecidableEq l] [DecidableEq r] [DecidableEq s] [DecidableEq u]
    (A : Pencil i r 𝕜) (B : Pencil j s 𝕜) (C : Pencil l u 𝕜) :
    ReindexedOrbitClosure (directSumPencil (directSumPencil A B) C) (directSumPencil A (directSumPencil B C)) := by
  rw [← reindexPencil_directSum_assoc]
  exact reindexedOrbitClosure_reindex _ _ _

private theorem orbitClosure_directSum_unassoc {i j l r s u : Type*}
    [Fintype i] [Fintype j] [Fintype l] [Fintype r] [Fintype s] [Fintype u]
    [DecidableEq i] [DecidableEq j] [DecidableEq l] [DecidableEq r] [DecidableEq s] [DecidableEq u]
    (A : Pencil i r 𝕜) (B : Pencil j s 𝕜) (C : Pencil l u 𝕜) :
    ReindexedOrbitClosure (directSumPencil A (directSumPencil B C)) (directSumPencil (directSumPencil A B) C) := by
  rw [← reindexPencil_directSum_assoc]
  exact reindexedOrbitClosure_unreindex _ _ _

private theorem orbitClosure_directSum_exchange {i j l r s u : Type*}
    [Fintype i] [Fintype j] [Fintype l] [Fintype r] [Fintype s] [Fintype u]
    [DecidableEq i] [DecidableEq j] [DecidableEq l] [DecidableEq r] [DecidableEq s] [DecidableEq u]
    (A : Pencil i r 𝕜) (B : Pencil j s 𝕜) (C : Pencil l u 𝕜) :
    ReindexedOrbitClosure (directSumPencil (directSumPencil A B) C) (directSumPencil (directSumPencil A C) B) := by
  have h := reindexedOrbitClosure_unreindex (exchangeLastSummands i j l) (exchangeLastSummands r s u)
    (directSumPencil (directSumPencil A B) C)
  rwa [reindexPencil_directSum_exchange A B C] at h

/-- A family of regular Jordan blocks in the normalized chart. -/
def shiftedChainFamily {n : ℕ} (len : Fin n → ℕ) (roots : Fin n → 𝕜) :
    Pencil (Σ i, Fin (len i)) (Σ i, Fin (len i)) 𝕜 :=
  familyBlockPencil fun i => shiftedNilpotentChain (roots i) (len i)

private theorem rightAndFamily_split {n : ℕ} (v : ℕ) (len : Fin (n+1) → ℕ) (roots : Fin (n+1) → 𝕜) :
    ReindexedOrbitClosure
      (directSumPencil (controlRightChain v) (shiftedChainFamily len roots))
      (directSumPencil (directSumPencil (controlRightChain v) (shiftedNilpotentChain (roots 0) (len 0)))
        (shiftedChainFamily (fun i : Fin n => len i.succ) fun i => roots i.succ)) := by
  have h := reindexedOrbitClosure_unreindex (splitSigmaFinSucc (fun i => Fin (len i)))
    (splitSigmaFinSucc (fun i => Fin (len i))) (shiftedChainFamily len roots)
  unfold shiftedChainFamily at h
  rw [reindex_familyBlockPencil_finSucc] at h
  exact reindexedOrbitClosure_trans (reindexedOrbitClosure_directSum_both (reindexedOrbitClosure_refl _) h)
    (orbitClosure_directSum_unassoc _ _ _)

private theorem rightAndFamily_merge {n : ℕ} (v : ℕ) (len : Fin (n+1) → ℕ) (roots : Fin (n+1) → 𝕜) :
    ReindexedOrbitClosure
      (directSumPencil (directSumPencil (controlRightChain v) (shiftedNilpotentChain (roots 0) (len 0)))
        (shiftedChainFamily (fun i : Fin n => len i.succ) fun i => roots i.succ))
      (directSumPencil (controlRightChain v) (shiftedChainFamily len roots)) := by
  have h := reindexedOrbitClosure_reindex (splitSigmaFinSucc (fun i => Fin (len i)))
    (splitSigmaFinSucc (fun i => Fin (len i))) (shiftedChainFamily len roots)
  unfold shiftedChainFamily at h
  rw [reindex_familyBlockPencil_finSucc] at h
  exact reindexedOrbitClosure_trans (orbitClosure_directSum_assoc _ _ _)
    (reindexedOrbitClosure_directSum_both (reindexedOrbitClosure_refl _) h)

set_option maxHeartbeats 2000000 in
/-- Move the indicated portions of a finite family of regular blocks into a
single right singular chain. -/
theorem shiftedFamily_trim_orbit_closure [Infinite 𝕜] {n : ℕ}
    (v : ℕ) (len cut : Fin n → ℕ) (roots : Fin n → 𝕜)
    (hcut : ∀ i, cut i ≤ len i) :
    ReindexedOrbitClosure (directSumPencil (controlRightChain v) (shiftedChainFamily len roots))
      (directSumPencil (controlRightChain (v + ∑ i, cut i)) (shiftedChainFamily (fun i => len i-cut i) roots)) := by
  induction n generalizing v with
  | zero =>
    have hlen : (fun i => len i-cut i) = len := by funext i; exact i.elim0
    let result (m : ℕ) (lengths : Fin 0 → ℕ) := ReindexedOrbitClosure
      (directSumPencil (controlRightChain v) (shiftedChainFamily len roots))
      (directSumPencil (controlRightChain m) (shiftedChainFamily lengths roots))
    change result (v+∑ i, cut i) (fun i => len i-cut i)
    rw [hlen]
    simp only [Fin.sum_univ_zero, Nat.add_zero]
    exact reindexedOrbitClosure_refl _
  | succ n ih =>
    let short := v+cut 0
    let restLen := fun i : Fin n => len i.succ
    let restCut := fun i : Fin n => cut i.succ
    let restRoots := fun i : Fin n => roots i.succ
    let remainLen := fun i : Fin (n+1) => len i-cut i
    let trimHead := shiftedNilpotentChain (roots 0) (remainLen 0)
    let tail := shiftedChainFamily restLen restRoots
    let tailTrimmed := shiftedChainFamily (fun i => restLen i-restCut i) restRoots
    let finalLength := short+∑ i, restCut i
    have hstart := rightAndFamily_split v len roots
    have hstep := reindexedOrbitClosure_directSum tail (shifted_trim_orbit_closure_of_dense
      (roots 0) v (len 0) (cut 0) (hcut 0))
    have hswap := orbitClosure_directSum_exchange (controlRightChain short) trimHead tail
    have hrun := reindexedOrbitClosure_directSum trimHead
      (ih short restLen restCut restRoots fun i => hcut i.succ)
    have hunswap := orbitClosure_directSum_exchange (controlRightChain finalLength) tailTrimmed trimHead
    have hfinish := rightAndFamily_merge finalLength remainLen roots
    have h := reindexedOrbitClosure_trans hstart (reindexedOrbitClosure_trans hstep
      (reindexedOrbitClosure_trans hswap (reindexedOrbitClosure_trans hrun
        (reindexedOrbitClosure_trans hunswap hfinish))))
    have hlen : finalLength = v + ∑ i, cut i := by
      rw [Fin.sum_univ_succ]
      exact Nat.add_assoc _ _ _
    let finish (l : ℕ) := ReindexedOrbitClosure
      (directSumPencil (controlRightChain v) (shiftedChainFamily len roots))
      (directSumPencil (controlRightChain l) (shiftedChainFamily remainLen roots))
    change finish (v+∑ i, cut i)
    rw [← hlen]
    exact h


end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

section NormalizedMoments

open Matrix
open scoped PowerSeries

variable {𝕜 n ι ο : Type*} [Field 𝕜] [Fintype n] [DecidableEq n]

private noncomputable def matrixSeries (A : Matrix n n 𝕜) : Matrix n n (PowerSeries 𝕜) :=
  fun i j => PowerSeries.mk (fun k => (A ^ k) i j)

private theorem coeff_matrixSeries (A : Matrix n n 𝕜) (k : ℕ) :
    (matrixSeries A).map (PowerSeries.coeff k) = A ^ k := by
  ext i j : 1
  exact PowerSeries.coeff_mk (R := 𝕜) k (fun d => (A ^ d) i j)

private theorem coeff_constant_mul_series {i j k : Type*} [Fintype j]
    (A : Matrix i j 𝕜) (S : Matrix j k (PowerSeries 𝕜)) (d : ℕ) :
    (A.map (PowerSeries.C (R := 𝕜)) * S).map (PowerSeries.coeff d) = A * S.map (PowerSeries.coeff d) := by
  ext i k : 1
  simp only [Matrix.map_apply, Matrix.mul_apply, map_sum, PowerSeries.coeff_C_mul]

private theorem coeff_series_mul_constant {i j k : Type*} [Fintype j]
    (S : Matrix i j (PowerSeries 𝕜)) (A : Matrix j k 𝕜) (d : ℕ) :
    (S * A.map (PowerSeries.C (R := 𝕜))).map (PowerSeries.coeff d) = S.map (PowerSeries.coeff d) * A := by
  ext i k : 1
  simp only [Matrix.map_apply, Matrix.mul_apply, map_sum, PowerSeries.coeff_mul_C]

private theorem coeff_X_mul_succ (k : ℕ) (f : PowerSeries 𝕜) :
    PowerSeries.coeff (k + 1) (PowerSeries.X * f) = PowerSeries.coeff k f := by
  simpa only [pow_one] using PowerSeries.coeff_X_pow_mul f 1 k

omit [Fintype n] in
private theorem coeff_matrix_one_zero (i j : n) :
    PowerSeries.coeff 0 ((1 : Matrix n n (PowerSeries 𝕜)) i j) = (1 : Matrix n n 𝕜) i j := by
  by_cases hij : i = j <;> simp [Matrix.one_apply, hij]

omit [Fintype n] in
private theorem coeff_matrix_one_succ (k : ℕ) (i j : n) :
    PowerSeries.coeff (k + 1) ((1 : Matrix n n (PowerSeries 𝕜)) i j) = 0 := by
  by_cases hij : i = j <;> simp [Matrix.one_apply, PowerSeries.coeff_one, hij]

private theorem one_sub_X_mul_matrixSeries (A : Matrix n n 𝕜) :
    (1 - (PowerSeries.X : PowerSeries 𝕜) • A.map PowerSeries.C) * matrixSeries A = 1 := by
  rw [Matrix.sub_mul, Matrix.one_mul, Matrix.smul_mul]
  ext i j : 1
  apply PowerSeries.ext
  intro k
  cases k with
  | zero =>
    rw [Matrix.sub_apply, map_sub, Matrix.smul_apply, smul_eq_mul,
      PowerSeries.coeff_zero_X_mul, sub_zero, coeff_matrix_one_zero]
    simpa using congrArg (fun M : Matrix n n 𝕜 => M i j) (coeff_matrixSeries A 0)
  | succ k =>
    rw [Matrix.sub_apply, map_sub, Matrix.smul_apply, smul_eq_mul,
      coeff_X_mul_succ, coeff_matrix_one_succ]
    have hA := congrArg (fun M : Matrix n n 𝕜 => M i j)
      ((coeff_constant_mul_series A (matrixSeries A) k).trans (by rw [coeff_matrixSeries, ← pow_succ']))
    have hS := congrArg (fun M : Matrix n n 𝕜 => M i j) (coeff_matrixSeries A (k + 1))
    exact sub_eq_zero.mpr (hS.trans hA.symm)

private theorem matrixSeries_mul_one_sub_X (A : Matrix n n 𝕜) :
    matrixSeries A * (1 - (PowerSeries.X : PowerSeries 𝕜) • A.map PowerSeries.C) = 1 := by
  rw [Matrix.mul_sub, Matrix.mul_one, Matrix.mul_smul]
  ext i j : 1
  apply PowerSeries.ext
  intro k
  cases k with
  | zero =>
    rw [Matrix.sub_apply, map_sub, Matrix.smul_apply, smul_eq_mul,
      PowerSeries.coeff_zero_X_mul, sub_zero, coeff_matrix_one_zero]
    simpa using congrArg (fun M : Matrix n n 𝕜 => M i j) (coeff_matrixSeries A 0)
  | succ k =>
    rw [Matrix.sub_apply, map_sub, Matrix.smul_apply, smul_eq_mul,
      coeff_X_mul_succ, coeff_matrix_one_succ]
    have hA := congrArg (fun M : Matrix n n 𝕜 => M i j)
      ((coeff_series_mul_constant (matrixSeries A) A k).trans (by rw [coeff_matrixSeries, ← pow_succ]))
    have hS := congrArg (fun M : Matrix n n 𝕜 => M i j) (coeff_matrixSeries A (k + 1))
    exact sub_eq_zero.mpr (hS.trans hA.symm)

/-- The bordered matrix consists of all state rows and columns and one selected output row
and input column of the rank-normalized pencil. -/
noncomputable def normalizedPencilBorder {R : Type*} [CommRing R] (c : 𝕜 →+* R) (x : R)
    (A : Matrix n n 𝕜) (B : Matrix n ι 𝕜) (C : Matrix ο n 𝕜) (D : Matrix ο ι 𝕜)
    (i : ο) (j : ι) : Matrix (n ⊕ Fin 1) (n ⊕ Fin 1) R :=
  Matrix.fromBlocks (1 - x • A.map c)
    (x • (B.submatrix id (fun _ : Fin 1 => j)).map c)
    (x • (C.submatrix (fun _ : Fin 1 => i) id).map c)
    (x • (D.submatrix (fun _ : Fin 1 => i) (fun _ : Fin 1 => j)).map c)

omit [Fintype n] in
private theorem map_normalizedPencilBorder {R S : Type*} [CommRing R] [CommRing S]
    (c : 𝕜 →+* R) (f : R →+* S) (x : R) (A : Matrix n n 𝕜) (B : Matrix n ι 𝕜)
    (C : Matrix ο n 𝕜) (D : Matrix ο ι 𝕜) (i : ο) (j : ι) :
    (normalizedPencilBorder c x A B C D i j).map f =
      normalizedPencilBorder (f.comp c) (f x) A B C D i j := by
  ext (p | p) (q | q) <;> simp [normalizedPencilBorder, Matrix.map_apply, Matrix.smul_apply,
    smul_eq_mul, Matrix.one_apply]

private theorem normalizedPencilBorder_series_moments (A : Matrix n n 𝕜) (B : Matrix n ι 𝕜)
    (C : Matrix ο n 𝕜) (D : Matrix ο ι 𝕜)
    (h : ∀ (i : ο) (j : ι),
      (normalizedPencilBorder PowerSeries.C PowerSeries.X A B C D i j).det = 0) :
    D = 0 ∧ ∀ k : ℕ, C * A ^ k * B = 0 := by
  let T := 1 - (PowerSeries.X : PowerSeries 𝕜) • A.map PowerSeries.C
  let : Invertible T := ⟨matrixSeries A, matrixSeries_mul_one_sub_X A, one_sub_X_mul_matrixSeries A⟩
  have hinv : ⅟T = matrixSeries A := rfl
  have hT : IsUnit T.det := (Matrix.isUnit_iff_isUnit_det T).mp (isUnit_of_invertible T)
  have H (i : ο) (j : ι) : PowerSeries.C (D i j) = PowerSeries.X *
      (C.map PowerSeries.C * matrixSeries A * B.map PowerSeries.C) i j := by
    let B' := (B.submatrix id (fun _ : Fin 1 => j)).map PowerSeries.C
    let C' := (C.submatrix (fun _ : Fin 1 => i) id).map PowerSeries.C
    let D' := (D.submatrix (fun _ : Fin 1 => i) (fun _ : Fin 1 => j)).map PowerSeries.C
    have hh := h i j
    change (Matrix.fromBlocks T (PowerSeries.X • B') (PowerSeries.X • C') (PowerSeries.X • D')).det = 0 at hh
    rw [Matrix.det_fromBlocks₁₁, Matrix.det_fin_one, hinv] at hh
    let X : PowerSeries 𝕜 := PowerSeries.X
    have hz : ((X • D' - (X • C') * matrixSeries A * (X • B')) : Matrix (Fin 1) (Fin 1) (PowerSeries 𝕜)) 0 0 = 0 := by
      apply hT.mul_left_cancel
      rw [mul_zero]
      exact hh
    apply PowerSeries.X_pow_mul_cancel (k := 1)
    rw [pow_one]
    have he : (C' * matrixSeries A * B') 0 0 =
        (C.map PowerSeries.C * matrixSeries A * B.map PowerSeries.C) i j := by
      simp [C', B', Matrix.mul_apply, Matrix.submatrix_apply, Matrix.map_apply]
    have hD : D' 0 0 = PowerSeries.C (D i j) := rfl
    have hmul : (X • C') * matrixSeries A * (X • B') = X • (X • (C' * matrixSeries A * B')) := by
      rw [Matrix.smul_mul, Matrix.smul_mul, Matrix.mul_smul]
    change (X • D') 0 0 - ((X • C') * matrixSeries A * (X • B')) 0 0 = 0 at hz
    rw [hmul] at hz
    simpa only [X, Matrix.smul_apply, smul_eq_mul, he, hD] using sub_eq_zero.mp hz
  constructor
  · ext i j
    have hz := congrArg (PowerSeries.coeff 0) (H i j)
    simpa only [Matrix.zero_apply, PowerSeries.coeff_zero_C, PowerSeries.coeff_zero_X_mul] using hz
  · intro k
    ext i j
    have hz := congrArg (PowerSeries.coeff (k + 1)) (H i j)
    rw [PowerSeries.coeff_C_of_ne_zero (by omega), coeff_X_mul_succ] at hz
    have hmap := (coeff_series_mul_constant
      (C.map PowerSeries.C * matrixSeries A) B k).trans (by rw [coeff_constant_mul_series, coeff_matrixSeries])
    exact (congrArg (fun M : Matrix ο ι 𝕜 => M i j) hmap).symm.trans hz.symm

/-- If the state's constant block is the identity and all bordered determinants vanish
as polynomials, the input-to-output transfer is zero in every degree. In particular the
opposite-slice corner is zero and the reachable state is unobservable. -/
theorem normalizedPencilBorder_moments (A : Matrix n n 𝕜) (B : Matrix n ι 𝕜)
    (C : Matrix ο n 𝕜) (D : Matrix ο ι 𝕜)
    (h : ∀ (i : ο) (j : ι),
      (normalizedPencilBorder Polynomial.C Polynomial.X A B C D i j).det = 0) :
    D = 0 ∧ ∀ k : ℕ, C * A ^ k * B = 0 := by
  apply normalizedPencilBorder_series_moments A B C D
  intro i j
  let f : Polynomial 𝕜 →+* PowerSeries 𝕜 := Polynomial.coeToPowerSeries.ringHom
  have hh := congrArg f (h i j)
  rw [map_zero, RingHom.map_det, RingHom.mapMatrix_apply, map_normalizedPencilBorder] at hh
  have hC : f.comp Polynomial.C = PowerSeries.C := by ext x : 1; exact Polynomial.coe_C x
  rwa [hC, show f Polynomial.X = PowerSeries.X from Polynomial.coe_X] at hh

/-- Polynomial affine chart of a pencil with constant rank-normal form `diag(I,0)`. -/
noncomputable def rankChartAffinePencil (A : Matrix n n 𝕜) (B : Matrix n ι 𝕜)
    (C : Matrix ο n 𝕜) (D : Matrix ο ι 𝕜) : Matrix (n ⊕ ο) (n ⊕ ι) (Polynomial 𝕜) :=
  let x : Polynomial 𝕜 := Polynomial.X
  Matrix.fromBlocks (1 - x • A.map Polynomial.C)
    (x • B.map Polynomial.C) (x • C.map Polynomial.C) (x • D.map Polynomial.C)

theorem rankChartAffinePencil_moments (A : Matrix n n 𝕜) (B : Matrix n ι 𝕜)
    (C : Matrix ο n 𝕜) (D : Matrix ο ι 𝕜)
    (h : ∀ (r : Fin (Fintype.card n + 1) → n ⊕ ο) (c : Fin (Fintype.card n + 1) → n ⊕ ι),
      ((rankChartAffinePencil A B C D).submatrix r c).det = 0) :
    D = 0 ∧ ∀ k : ℕ, C * A ^ k * B = 0 := by
  apply normalizedPencilBorder_moments A B C D
  intro i j
  let e : Fin (Fintype.card n + 1) ≃ n ⊕ Fin 1 :=
    (Fintype.equivFinOfCardEq (by simp)).symm
  let r : n ⊕ Fin 1 → n ⊕ ο := Sum.elim Sum.inl (fun _ => Sum.inr i)
  let c : n ⊕ Fin 1 → n ⊕ ι := Sum.elim Sum.inl (fun _ => Sum.inr j)
  have heq : (rankChartAffinePencil A B C D).submatrix r c =
      normalizedPencilBorder Polynomial.C Polynomial.X A B C D i j := by
    ext (p | p) (q | q) : 1 <;> rfl
  have H := h (r ∘ e) (c ∘ e)
  rw [← Matrix.submatrix_submatrix, Matrix.det_submatrix_equiv_self, heq] at H
  exact H

end NormalizedMoments

end TriangleTensorNetwork

namespace TriangleTensorNetwork

section Reachability

variable {𝕜 U V W Y : Type*} [Field 𝕜]
variable [AddCommGroup U] [Module 𝕜 U] [AddCommGroup V] [Module 𝕜 V]
variable [AddCommGroup W] [Module 𝕜 W] [AddCommGroup Y] [Module 𝕜 Y]

/-- The least invariant subspace containing the images of every input. -/
def reachableStates (A : Module.End 𝕜 W) (B : U →ₗ[𝕜] W) : Submodule 𝕜 W :=
  ⨆ k : ℕ, LinearMap.range ((A ^ k).comp B)

/-- States annihilated by the observation map at every iterate. -/
def unobservableStates (A : Module.End 𝕜 W) (C : W →ₗ[𝕜] Y) : Submodule 𝕜 W :=
  ⨅ k : ℕ, LinearMap.ker (C.comp (A ^ k))

theorem range_le_reachableStates (A : Module.End 𝕜 W) (B : U →ₗ[𝕜] W) :
    LinearMap.range B ≤ reachableStates A B := by
  have h := le_iSup (fun k : ℕ => LinearMap.range ((A ^ k).comp B)) 0
  simpa [reachableStates, Module.End.one_eq_id] using h

theorem unobservableStates_le_ker (A : Module.End 𝕜 W) (C : W →ₗ[𝕜] Y) :
    unobservableStates A C ≤ LinearMap.ker C := by
  have h := iInf_le (fun k : ℕ => LinearMap.ker (C.comp (A ^ k))) 0
  simpa [unobservableStates, Module.End.one_eq_id] using h

theorem reachableStates_invariant (A : Module.End 𝕜 W) (B : U →ₗ[𝕜] W) :
    (reachableStates A B).map A ≤ reachableStates A B := by
  unfold reachableStates
  rw [Submodule.map_iSup]
  apply iSup_le
  intro k _ hz
  rcases Submodule.mem_map.mp hz with ⟨_, ⟨u, rfl⟩, rfl⟩
  apply (le_iSup (fun k : ℕ => LinearMap.range ((A ^ k).comp B)) (k + 1))
  exact ⟨u, by simp [pow_succ', Module.End.mul_apply]⟩

theorem unobservableStates_invariant (A : Module.End 𝕜 W) (C : W →ₗ[𝕜] Y) :
    (unobservableStates A C).map A ≤ unobservableStates A C := by
  rintro _ ⟨x, hx, rfl⟩
  apply (Submodule.mem_iInf _).mpr
  intro k
  have H := (Submodule.mem_iInf (fun k : ℕ => LinearMap.ker (C.comp (A ^ k)))).mp hx (k + 1)
  simpa [LinearMap.mem_ker, pow_succ, Module.End.mul_apply] using H

theorem reachableStates_le_unobservableStates (A : Module.End 𝕜 W) (B : U →ₗ[𝕜] W)
    (C : W →ₗ[𝕜] Y) (h : ∀ k : ℕ, (C.comp (A ^ k)).comp B = 0) :
    reachableStates A B ≤ unobservableStates A C := by
  apply iSup_le
  intro i
  apply le_iInf
  intro j _ hx
  obtain ⟨u, rfl⟩ := hx
  exact LinearMap.mem_ker.mpr (by
    change C ((A ^ j) ((A ^ i) (B u))) = 0
    simpa [pow_add, Module.End.mul_apply] using LinearMap.congr_fun (h (j + i)) u)

private def couplingMap (A : Module.End 𝕜 W) (B : U →ₗ[𝕜] W) (D : Module.End 𝕜 V) :
    ((V →ₗ[𝕜] W) × (V →ₗ[𝕜] U)) →ₗ[𝕜] (V →ₗ[𝕜] W) where
  toFun c := A.comp c.1 - c.1.comp D + B.comp c.2
  map_add' p q := by
    apply LinearMap.ext
    intro x
    simp [add_sub_add_comm, add_assoc, add_left_comm, add_comm]
  map_smul' c p := by
    apply LinearMap.ext
    intro x
    simp [smul_sub, smul_add]

private theorem pow_input_comp_mem_couplingMap_range (A : Module.End 𝕜 W) (B : U →ₗ[𝕜] W)
    (D : Module.End 𝕜 V) (k : ℕ) (F : V →ₗ[𝕜] U) :
    (A ^ k).comp (B.comp F) ∈ LinearMap.range (couplingMap A B D) := by
  induction k generalizing F with
  | zero =>
    refine ⟨(0, F), ?_⟩
    apply LinearMap.ext
    intro x
    simp [couplingMap, Module.End.one_apply]
  | succ k ih =>
    let X := (A ^ k).comp (B.comp F)
    have h₀ : A.comp X - X.comp D ∈ LinearMap.range (couplingMap A B D) := by
      refine ⟨(X, 0), ?_⟩
      apply LinearMap.ext
      intro x
      simp [couplingMap]
    have h₁ : X.comp D ∈ LinearMap.range (couplingMap A B D) := ih (F.comp D)
    have h₂ := Submodule.add_mem (LinearMap.range (couplingMap A B D)) h₀ h₁
    rw [sub_add_cancel] at h₂
    simpa [X, pow_succ', Module.End.mul_eq_comp, LinearMap.comp_assoc] using h₂

private def rankOneRight (f : V →ₗ[𝕜] 𝕜) : W →ₗ[𝕜] (V →ₗ[𝕜] W) where
  toFun x := f.smulRight x
  map_add' x y := by
    apply LinearMap.ext
    intro v
    simp [smul_add]
  map_smul' c x := by
    apply LinearMap.ext
    intro v
    simp [smul_smul, mul_comm]

private theorem reachable_rankOne_mem_couplingMap_range (A : Module.End 𝕜 W) (B : U →ₗ[𝕜] W)
    (D : Module.End 𝕜 V) (f : V →ₗ[𝕜] 𝕜) {x : W} (hx : x ∈ reachableStates A B) :
    f.smulRight x ∈ LinearMap.range (couplingMap A B D) := by
  have hle : (reachableStates A B).map (rankOneRight f) ≤ LinearMap.range (couplingMap A B D) := by
    unfold reachableStates
    rw [Submodule.map_iSup]
    apply iSup_le
    intro k _ hz
    rcases Submodule.mem_map.mp hz with ⟨_, ⟨u, rfl⟩, rfl⟩
    have hEq : rankOneRight f (((A ^ k).comp B) u) = (A ^ k).comp (B.comp (f.smulRight u)) := by
      apply LinearMap.ext
      intro v
      simp [rankOneRight]
    rw [hEq]
    exact pow_input_comp_mem_couplingMap_range A B D k (f.smulRight u)
  exact hle (Submodule.mem_map_of_mem hx)

/-- If `(A,B)` is reachable, every coupling into the state space can be removed
by a state-basis change and input feedback, independently of the quotient dynamics `D`. -/
theorem reachable_coupling_surjective [Module.Finite 𝕜 V] (A : Module.End 𝕜 W)
    (B : U →ₗ[𝕜] W) (D : Module.End 𝕜 V) (h : reachableStates A B = ⊤)
    (T : V →ₗ[𝕜] W) :
    ∃ (X : V →ₗ[𝕜] W) (F : V →ₗ[𝕜] U), A.comp X - X.comp D + B.comp F = T := by
  classical
  let e := Module.finBasis 𝕜 V
  have hT : T = ∑ i, (e.coord i).smulRight (T (e i)) := by
    apply LinearMap.ext
    intro v
    simp only [LinearMap.sum_apply, LinearMap.smulRight_apply, Module.Basis.coord_apply]
    calc
      T v = T (∑ i, e.repr v i • e i) := congrArg T (e.sum_repr v).symm
      _ = ∑ i, e.repr v i • T (e i) := by rw [map_sum]; simp only [map_smul]
  have hx (i) : T (e i) ∈ reachableStates A B := by rw [h]; trivial
  have hmem : T ∈ LinearMap.range (couplingMap A B D) := by
    rw [hT]
    apply Submodule.sum_mem
    intro i _
    exact reachable_rankOne_mem_couplingMap_range A B D (e.coord i) (hx i)
  rcases hmem with ⟨⟨X, F⟩, hXF⟩
  exact ⟨X, F, hXF⟩

end Reachability

end TriangleTensorNetwork


namespace TriangleTensorNetwork

section StrictReachableSplit

open Matrix

variable {𝕜 r q ι ο : Type*} [Field 𝕜]
variable [Fintype r] [Fintype q] [Fintype ι] [Fintype ο]
variable [DecidableEq r] [DecidableEq q] [DecidableEq ι] [DecidableEq ο]

private theorem reachable_matrix_coupling (A : Matrix r r 𝕜) (B : Matrix r ι 𝕜)
    (D : Matrix q q 𝕜) (H : reachableStates A.toLin' B.toLin' = ⊤) (T : Matrix r q 𝕜) :
    ∃ (X : Matrix r q 𝕜) (F : Matrix ι q 𝕜), A * X - X * D + B * F = T := by
  obtain ⟨X₀, F₀, h⟩ := reachable_coupling_surjective A.toLin' B.toLin' D.toLin' H T.toLin'
  let X := LinearMap.toMatrix' X₀
  let F := LinearMap.toMatrix' F₀
  refine ⟨X, F, ?_⟩
  apply Matrix.toLin'.injective
  rw [map_add, map_sub, Matrix.toLin'_mul, Matrix.toLin'_mul, Matrix.toLin'_mul]
  simpa [X, F] using h

/-- The constant slice of a normalized rectangular pencil. -/
def normalizedConstantSlice (r q ι ο : Type*) [DecidableEq r] [DecidableEq q] :
    Matrix ((r ⊕ q) ⊕ ο) ((r ⊕ q) ⊕ ι) 𝕜 :=
  fromBlocks 1 0 0 0

/-- The variable slice of a normalized pencil in an adapted reachable basis. -/
def reachableCoupledSlice (A : Matrix r r 𝕜) (T : Matrix r q 𝕜) (D : Matrix q q 𝕜)
    (B : Matrix r ι 𝕜) (C : Matrix ο q 𝕜) : Matrix ((r ⊕ q) ⊕ ο) ((r ⊕ q) ⊕ ι) 𝕜 :=
  fromBlocks (fromBlocks A T 0 D) (fromRows B 0) (fromCols 0 C) 0

/-- A reachable state block separates from its quotient by constant invertible row and
column operations. The same operations fix the normalized constant slice. -/
theorem reachableCoupledSlice_strict_split (A : Matrix r r 𝕜) (T : Matrix r q 𝕜)
    (D : Matrix q q 𝕜) (B : Matrix r ι 𝕜) (C : Matrix ο q 𝕜)
    (H : reachableStates A.toLin' B.toLin' = ⊤) :
    ∃ (L : Matrix ((r ⊕ q) ⊕ ο) ((r ⊕ q) ⊕ ο) 𝕜)
      (R : Matrix ((r ⊕ q) ⊕ ι) ((r ⊕ q) ⊕ ι) 𝕜),
      IsUnit L ∧ IsUnit R ∧
      L * normalizedConstantSlice (𝕜 := 𝕜) r q ι ο * R = normalizedConstantSlice r q ι ο ∧
      L * reachableCoupledSlice A T D B C * R = reachableCoupledSlice A 0 D B C := by
  obtain ⟨X, F, h⟩ := reachable_matrix_coupling A B D H (-T)
  let U : Matrix (r ⊕ q) (r ⊕ q) 𝕜 := fromBlocks 1 X 0 1
  let U₀ : Matrix (r ⊕ q) (r ⊕ q) 𝕜 := fromBlocks 1 (-X) 0 1
  let F₀ : Matrix ι (r ⊕ q) 𝕜 := fromCols 0 F
  let L : Matrix ((r ⊕ q) ⊕ ο) ((r ⊕ q) ⊕ ο) 𝕜 := fromBlocks U₀ 0 0 1
  let R : Matrix ((r ⊕ q) ⊕ ι) ((r ⊕ q) ⊕ ι) 𝕜 := fromBlocks U 0 F₀ 1
  have hU₀U : U₀ * U = 1 := by
    simp [U₀, U, Matrix.fromBlocks_multiply, Matrix.fromBlocks_one]
  have hL : IsUnit L := by
    apply (Matrix.isUnit_iff_isUnit_det L).mpr
    simp [L, U₀]
  have hR : IsUnit R := by
    apply (Matrix.isUnit_iff_isUnit_det R).mpr
    simp [R, U]
  refine ⟨L, R, hL, hR, ?_, ?_⟩
  · simp [normalizedConstantSlice, L, R, Matrix.fromBlocks_multiply, hU₀U]
  · let B₀ : Matrix (r ⊕ q) ι 𝕜 := fromRows B 0
    let C₀ : Matrix ο (r ⊕ q) 𝕜 := fromCols 0 C
    have hBF : B₀ * F₀ = fromBlocks 0 (B * F) 0 0 := by
      ext (i | i) (j | j) : 1 <;>
        simp [B₀, F₀, Matrix.mul_apply]
    have hUB : U₀ * B₀ = B₀ := by
      ext (i | i) j : 1 <;>
        simp [U₀, B₀, Matrix.mul_apply, Fintype.sum_sum_type, Matrix.one_apply]
    have hCU : C₀ * U = C₀ := by
      ext i (j | j) : 1 <;>
        simp [U, C₀, Matrix.mul_apply, Fintype.sum_sum_type, Matrix.one_apply]
    have hK : A * X + T + (-X) * D + B * F = 0 := by
      calc
        A * X + T + (-X) * D + B * F = (A * X - X * D + B * F) + T := by
          rw [Matrix.neg_mul, sub_eq_add_neg]
          abel
        _ = 0 := by rw [h, neg_add_cancel]
    have hTop : U₀ * fromBlocks A T 0 D * U + U₀ * B₀ * F₀ = fromBlocks A 0 0 D := by
      rw [hUB, hBF]
      simp only [U₀, U, fromBlocks_multiply, Matrix.one_mul, Matrix.mul_one,
        Matrix.zero_mul, Matrix.mul_zero, add_zero, zero_add, Matrix.fromBlocks_add]
      congr 1
      simpa [add_assoc, add_left_comm, add_comm] using hK
    change L * fromBlocks (fromBlocks A T 0 D) B₀ C₀ 0 * R = fromBlocks (fromBlocks A 0 0 D) B₀ C₀ 0
    rw [hUB] at hTop
    simp [L, R, Matrix.fromBlocks_multiply, hUB, hCU, hTop]

end StrictReachableSplit

end TriangleTensorNetwork


namespace TriangleTensorNetwork

section ReachabilityTransport

variable {𝕜 U U' W W' : Type*} [Field 𝕜]
variable [AddCommGroup U] [Module 𝕜 U] [AddCommGroup U'] [Module 𝕜 U']
variable [AddCommGroup W] [Module 𝕜 W] [AddCommGroup W'] [Module 𝕜 W']

/-- Reachability commutes with an intertwining state map and surjective input map. -/
theorem reachableStates_map_intertwining (A : Module.End 𝕜 W) (B : U →ₗ[𝕜] W)
    (A' : Module.End 𝕜 W') (B' : U' →ₗ[𝕜] W') (e : W →ₗ[𝕜] W') (d : U' →ₗ[𝕜] U)
    (hd : Function.Surjective d) (hA : e.comp A = A'.comp e) (hB : B' = (e.comp B).comp d) :
    (reachableStates A B).map e = reachableStates A' B' := by
  have hp (k : ℕ) (x : W) : e ((A ^ k) x) = (A' ^ k) (e x) := by
    induction k with
    | zero => rfl
    | succ k ih =>
      simp only [pow_succ', Module.End.mul_apply]
      exact (LinearMap.congr_fun hA ((A ^ k) x)).trans (congrArg A' ih)
  unfold reachableStates
  rw [Submodule.map_iSup]
  congr 1
  funext k
  ext x
  constructor
  · rintro ⟨_, ⟨u, rfl⟩, rfl⟩
    obtain ⟨v, rfl⟩ := hd u
    exact ⟨v, by simp [hB, hp]⟩
  · rintro ⟨u, rfl⟩
    refine ⟨(A ^ k) (B (d u)), ⟨d u, rfl⟩, ?_⟩
    simp [hB, hp]

/-- The input system on the reachable subspace is reachable in that whole subspace. -/
theorem reachableStates_restrict_top (A : Module.End 𝕜 W) (B : U →ₗ[𝕜] W)
    (hA : ∀ x ∈ reachableStates A B, A x ∈ reachableStates A B)
    (hB : ∀ u, B u ∈ reachableStates A B) :
    reachableStates (A.restrict hA) (B.codRestrict (reachableStates A B) hB) = ⊤ := by
  let S := reachableStates A B
  let E : Module.End 𝕜 S := A.restrict hA
  let F : U →ₗ[𝕜] S := B.codRestrict S hB
  apply Submodule.map_injective_of_injective (Submodule.injective_subtype S)
  rw [Submodule.map_top, Submodule.range_subtype]
  change (reachableStates E F).map S.subtype = reachableStates A B
  apply reachableStates_map_intertwining E F A B S.subtype (LinearMap.id : U →ₗ[𝕜] U) (fun u => ⟨u, rfl⟩)
  · rfl
  · rfl

theorem reachableStates_le_of_invariant (A : Module.End 𝕜 W) (B : U →ₗ[𝕜] W)
    (S : Submodule 𝕜 W) (hA : ∀ x ∈ S, A x ∈ S) (hB : ∀ u, B u ∈ S) :
    reachableStates A B ≤ S := by
  apply iSup_le
  intro n _ hx
  obtain ⟨u, rfl⟩ := hx
  induction n with
  | zero => exact hB u
  | succ k ih =>
    simpa only [pow_succ', Module.End.mul_apply, LinearMap.comp_apply] using hA _ ih

/-- The lower compression of a reachable system is reachable with the upper state
as its new input space. This is the dimension-decreasing step for the chain split. -/
theorem reachableStates_lowerCompression_top (A : Module.End 𝕜 (W × W'))
    (B : U →ₗ[𝕜] W × W') (hB : ∀ u, (B u).2 = 0) (H : reachableStates A B = ⊤) :
    reachableStates ((LinearMap.snd 𝕜 W W').comp (A.comp (LinearMap.inr 𝕜 W W')))
      ((LinearMap.snd 𝕜 W W').comp (A.comp (LinearMap.inl 𝕜 W W'))) = ⊤ := by
  let D : Module.End 𝕜 W' := (LinearMap.snd 𝕜 W W').comp (A.comp (LinearMap.inr 𝕜 W W'))
  let E : W →ₗ[𝕜] W' := (LinearMap.snd 𝕜 W W').comp (A.comp (LinearMap.inl 𝕜 W W'))
  let Z := reachableStates D E
  let S := (⊤ : Submodule 𝕜 W).prod Z
  have hS₁ (x : W × W') (hx : x ∈ S) : A x ∈ S := by
    refine ⟨Submodule.mem_top, ?_⟩
    have Hx : x = (x.1, 0) + (0, x.2) := by ext <;> simp
    have hLow : (A x).2 = E x.1 + D x.2 := by
      calc
        (A x).2 = (A ((x.1, 0) + (0, x.2))).2 := congrArg (fun z => (A z).2) Hx
        _ = E x.1 + D x.2 := by rw [map_add]; rfl
    rw [hLow]
    exact Z.add_mem (range_le_reachableStates D E (LinearMap.mem_range_self E x.1))
      (reachableStates_invariant D E (Submodule.mem_map_of_mem hx.2))
  have hS₂ (u : U) : B u ∈ S := by
    refine ⟨Submodule.mem_top, ?_⟩
    rw [hB u]
    exact Z.zero_mem
  have H' := reachableStates_le_of_invariant A B S hS₁ hS₂
  rw [H] at H'
  apply top_unique
  intro y _
  exact (H' (show (0, y) ∈ (⊤ : Submodule 𝕜 (W × W')) from Submodule.mem_top)).2

end ReachabilityTransport

end TriangleTensorNetwork


namespace TriangleTensorNetwork

section ReachableAdaptedChart

open Matrix

variable {𝕜 n ι ο : Type*} [Field 𝕜]
variable [Fintype n] [Fintype ι] [Fintype ο]
variable [DecidableEq n] [DecidableEq ι] [DecidableEq ο]

omit [DecidableEq ο] in
/-- Zero transfer moments put the reachable states in the observation kernel.
A state basis adapted to those states therefore gives exactly the block pattern
to which the constant strict splitting theorem applies. -/
theorem exists_reachableAdaptedChart (A : Matrix n n 𝕜) (B : Matrix n ι 𝕜) (C : Matrix ο n 𝕜)
    (H : ∀ k : ℕ, C * A ^ k * B = 0) :
    ∃ (p q : ℕ) (e : Module.Basis (Fin p ⊕ Fin q) 𝕜 (n → 𝕜))
      (A₀ : Matrix (Fin p) (Fin p) 𝕜) (T : Matrix (Fin p) (Fin q) 𝕜) (D : Matrix (Fin q) (Fin q) 𝕜)
      (B₀ : Matrix (Fin p) ι 𝕜) (C₀ : Matrix ο (Fin q) 𝕜),
      Fintype.card n = p + q ∧ LinearMap.toMatrix e e A.toLin' = fromBlocks A₀ T 0 D ∧
      LinearMap.toMatrix (Pi.basisFun 𝕜 ι) e B.toLin' = fromRows B₀ 0 ∧
      LinearMap.toMatrix e (Pi.basisFun 𝕜 ο) C.toLin' = fromCols 0 C₀ ∧
      reachableStates A₀.toLin' B₀.toLin' = ⊤ := by
  classical
  let a := A.toLin'
  let b := B.toLin'
  let c := C.toLin'
  let S := reachableStates a b
  have hm (k : ℕ) : (c.comp (a ^ k)).comp b = 0 := by
    simpa [a, b, c, Matrix.toLin'_mul, Matrix.toLin'_pow] using
      congrArg (fun M : Matrix ο ι 𝕜 => M.toLin') (H k)
  have ha (x : n → 𝕜) (hx : x ∈ S) : a x ∈ S :=
    reachableStates_invariant a b (Submodule.mem_map_of_mem hx)
  have hb (u : ι → 𝕜) : b u ∈ S := range_le_reachableStates a b (LinearMap.mem_range_self b u)
  have hc (x : n → 𝕜) (hx : x ∈ S) : c x = 0 :=
    LinearMap.mem_ker.mp (unobservableStates_le_ker a c (reachableStates_le_unobservableStates a b c hm hx))
  obtain ⟨W, hW⟩ := S.exists_isCompl
  let p := Module.finrank 𝕜 S
  let q := Module.finrank 𝕜 W
  let e₀ : Module.Basis (Fin p) 𝕜 S := Module.finBasis 𝕜 S
  let e₁ : Module.Basis (Fin q) 𝕜 W := Module.finBasis 𝕜 W
  let iso := S.prodEquivOfIsCompl W hW
  let e := (e₀.prod e₁).map iso
  let au : Module.End 𝕜 S := a.restrict ha
  let bu : (ι → 𝕜) →ₗ[𝕜] S := b.codRestrict S hb
  let A₀ := LinearMap.toMatrix e₀ e₀ au
  let B₀ := LinearMap.toMatrix (Pi.basisFun 𝕜 ι) e₀ bu
  let M := LinearMap.toMatrix e e a
  let N := LinearMap.toMatrix (Pi.basisFun 𝕜 ι) e b
  let K := LinearMap.toMatrix e (Pi.basisFun 𝕜 ο) c
  have hei (i : Fin p) : e (Sum.inl i) = (e₀ i : n → 𝕜) := by
    simp [e, iso, Submodule.coe_prodEquivOfIsCompl']
  have hreL (x : S) (i : Fin p) : e.repr (x : n → 𝕜) (Sum.inl i) = e₀.repr x i := by
    change (e₀.prod e₁).repr (iso.symm (x : n → 𝕜)) (Sum.inl i) = _
    rw [show iso.symm (x : n → 𝕜) = (x, 0) from Submodule.prodEquivOfIsCompl_symm_apply_left _ _ _ _]
    rfl
  have hreR (x : S) (i : Fin q) : e.repr (x : n → 𝕜) (Sum.inr i) = 0 := by
    change (e₀.prod e₁).repr (iso.symm (x : n → 𝕜)) (Sum.inr i) = _
    rw [show iso.symm (x : n → 𝕜) = (x, 0) from Submodule.prodEquivOfIsCompl_symm_apply_left _ _ _ _]
    simp
  have hM11 : M.toBlocks₁₁ = A₀ := by
    ext i j : 1
    change M (Sum.inl i) (Sum.inl j) = A₀ i j
    dsimp only [M, A₀]
    simp only [LinearMap.toMatrix_apply, hei]
    exact hreL (au (e₀ j)) i
  have hM21 : M.toBlocks₂₁ = 0 := by
    ext i j : 1
    change M (Sum.inr i) (Sum.inl j) = 0
    dsimp only [M]
    rw [LinearMap.toMatrix_apply, hei]
    exact hreR (au (e₀ j)) i
  have hN : N = fromRows B₀ 0 := by
    ext (i | i) j : 1
    · simp only [fromRows_apply_inl, N, B₀, LinearMap.toMatrix_apply]
      exact hreL (bu ((Pi.basisFun 𝕜 ι) j)) i
    · simp only [fromRows_apply_inr, N, LinearMap.toMatrix_apply, Matrix.zero_apply]
      exact hreR (bu ((Pi.basisFun 𝕜 ι) j)) i
  have hK : K = fromCols 0 K.toCols₂ := by
    ext i (j | j) : 1
    · simp only [fromCols_apply_inl, K, LinearMap.toMatrix_apply, Matrix.zero_apply, hei]
      rw [hc _ (e₀ j).2, map_zero, Finsupp.zero_apply]
    · rfl
  have hCard : Fintype.card n = p + q := by
    simpa only [Module.finrank_fintype_fun_eq_card, Fintype.card_sum, Fintype.card_fin] using
      Module.finrank_eq_card_basis e
  refine ⟨p, q, e, A₀, M.toBlocks₁₂, M.toBlocks₂₂, B₀, K.toCols₂, hCard, ?_, hN, hK, ?_⟩
  · change M = _
    exact (Matrix.fromBlocks_toBlocks M).symm.trans (by rw [hM11, hM21])
  · have hau : e₀.equivFun.toLinearMap.comp au = A₀.toLin'.comp e₀.equivFun.toLinearMap := by
      apply LinearMap.ext
      intro x
      exact (LinearMap.toMatrix_mulVec_repr e₀ e₀ au x).symm
    let idI : (ι → 𝕜) →ₗ[𝕜] (ι → 𝕜) := LinearMap.id
    have hbu : B₀.toLin' = (e₀.equivFun.toLinearMap.comp bu).comp idI := by
      apply LinearMap.ext
      intro x
      have eh := LinearMap.toMatrix_mulVec_repr (Pi.basisFun 𝕜 ι) e₀ bu x
      have hr : (⇑((Pi.basisFun 𝕜 ι).repr x) : ι → 𝕜) = x := funext (Pi.basisFun_repr 𝕜 ι x)
      rw [hr] at eh
      simpa [B₀, Matrix.toLin'_apply, Module.Basis.equivFun_apply, idI] using eh
    rw [← reachableStates_map_intertwining au bu A₀.toLin' B₀.toLin' e₀.equivFun.toLinearMap idI
      Function.surjective_id hau hbu, reachableStates_restrict_top a b ha hb,
      Submodule.map_top, LinearEquiv.range]

end ReachableAdaptedChart

end TriangleTensorNetwork


namespace TriangleTensorNetwork

section BrunovskyFeedbackLift

open Matrix

variable {𝕜 r q ι : Type*} [Field 𝕜]
variable [Fintype r] [Fintype q] [Fintype ι]
variable [DecidableEq r] [DecidableEq q]

omit [Fintype r] [Fintype q] [DecidableEq r] [DecidableEq q] in
/-- Surjectivity of the first input block allows feedback to clear the entire
upper state row. -/
theorem clear_reachable_upper_row (A : Matrix (r ⊕ q) (r ⊕ q) 𝕜)
    (B : Matrix r ι 𝕜) (hB : Function.Surjective B.mulVec) :
    ∃ F : Matrix ι (r ⊕ q) 𝕜,
      A + fromRows B 0 * F = fromBlocks 0 0 A.toBlocks₂₁ A.toBlocks₂₂ := by
  classical
  have hf (j : r ⊕ q) : ∃ x : ι → 𝕜, B *ᵥ x = -(A.toRows₁).col j := hB _
  choose f h using hf
  let F : Matrix ι (r ⊕ q) 𝕜 := fun i j => f j i
  have hBF : B * F = -A.toRows₁ := by
    ext i j : 1
    change (∑ t, B i t * f j t) = -(A.toRows₁ i j)
    exact congrArg (fun x : r → 𝕜 => x i) (h j)
  refine ⟨F, ?_⟩
  ext (i | i) (j | j) : 1
  · have H := congrArg (fun M : Matrix r (r ⊕ q) 𝕜 => M i (Sum.inl j)) hBF
    simpa only [Matrix.add_apply, Matrix.mul_apply, fromRows_apply_inl, Matrix.neg_apply,
      toRows₁_apply, fromBlocks_apply₁₁, Matrix.zero_apply, add_neg_cancel] using
      congrArg (fun x : 𝕜 => A (Sum.inl i) (Sum.inl j) + x) H
  · have H := congrArg (fun M : Matrix r (r ⊕ q) 𝕜 => M i (Sum.inr j)) hBF
    simpa only [Matrix.add_apply, Matrix.mul_apply, fromRows_apply_inl, Matrix.neg_apply,
      toRows₁_apply, fromBlocks_apply₁₂, Matrix.zero_apply, add_neg_cancel] using
      congrArg (fun x : 𝕜 => A (Sum.inl i) (Sum.inr j) + x) H
  · simp [Matrix.toBlocks₂₁]
  · simp [Matrix.toBlocks₂₂]

/-- State feedback for the lower compression lifts to a change of complement
and feedback for the original reachable system. -/
theorem lower_compression_feedback_lifts [DecidableEq ι] (E : Matrix q r 𝕜) (D : Matrix q q 𝕜)
    (B : Matrix r ι 𝕜) (X : Matrix r q 𝕜) (hB : Function.Surjective B.mulVec) :
    ∃ (S Si : Matrix (r ⊕ q) (r ⊕ q) 𝕜) (F : Matrix ι (r ⊕ q) 𝕜),
      S * Si = 1 ∧ Si * S = 1 ∧ Si * fromRows B 0 = fromRows B 0 ∧
      Si * (fromBlocks 0 0 E D * S + fromRows B 0 * F) = fromBlocks 0 0 E (D + E * X) := by
  classical
  let S : Matrix (r ⊕ q) (r ⊕ q) 𝕜 := fromBlocks 1 X 0 1
  let Si : Matrix (r ⊕ q) (r ⊕ q) 𝕜 := fromBlocks 1 (-X) 0 1
  let G := Si * fromBlocks 0 0 E D * S
  have hu : Si * (fromRows B 0 : Matrix (r ⊕ q) ι 𝕜) = fromRows B 0 := by
    ext (i | i) j : 1 <;> simp [Si, Matrix.mul_apply, Fintype.sum_sum_type, Matrix.one_apply]
  have hg : G = fromBlocks ((-X) * E) ((-X) * D + ((-X) * E) * X) E (D + E * X) := by
    simp [G, S, Si, Matrix.fromBlocks_multiply, add_comm]
  obtain ⟨F, hF⟩ := clear_reachable_upper_row G B hB
  refine ⟨S, Si, F, ?_, ?_, hu, ?_⟩
  · simp [S, Si, Matrix.fromBlocks_multiply, Matrix.fromBlocks_one]
  · simp [S, Si, Matrix.fromBlocks_multiply, Matrix.fromBlocks_one]
  · rw [Matrix.mul_add, ← Matrix.mul_assoc, ← Matrix.mul_assoc, hu]
    change G + fromRows B 0 * F = _
    rw [hF, hg, Matrix.toBlocks_fromBlocks₂₁, Matrix.toBlocks_fromBlocks₂₂]

end BrunovskyFeedbackLift

end TriangleTensorNetwork

namespace TriangleTensorNetwork

section ChartStrict

open Matrix

variable {𝕜 n ι ο : Type*} [Field 𝕜]
variable [Fintype n] [Fintype ι] [Fintype ο]
variable [DecidableEq n] [DecidableEq ι] [DecidableEq ο]

/-- Strict separation of the full reachable part of a normalized pencil.
The two coordinate changes are supplied with rectangular inverses because
the target state basis is indexed by the sum of the two block index sets. -/
theorem normalizedPencil_strict_reachable_split (A : Matrix n n 𝕜)
    (B : Matrix n ι 𝕜) (C : Matrix ο n 𝕜) (H : ∀ k : ℕ, C * A ^ k * B = 0) :
    ∃ (p q : ℕ) (A₀ : Matrix (Fin p) (Fin p) 𝕜) (D : Matrix (Fin q) (Fin q) 𝕜)
      (B₀ : Matrix (Fin p) ι 𝕜) (C₀ : Matrix ο (Fin q) 𝕜)
      (L : Matrix ((Fin p ⊕ Fin q) ⊕ ο) (n ⊕ ο) 𝕜)
      (L' : Matrix (n ⊕ ο) ((Fin p ⊕ Fin q) ⊕ ο) 𝕜)
      (R : Matrix (n ⊕ ι) ((Fin p ⊕ Fin q) ⊕ ι) 𝕜)
      (R' : Matrix ((Fin p ⊕ Fin q) ⊕ ι) (n ⊕ ι) 𝕜),
      L * L' = 1 ∧ L' * L = 1 ∧ R * R' = 1 ∧ R' * R = 1 ∧
      L * fromBlocks (1 : Matrix n n 𝕜) 0 0 0 * R = normalizedConstantSlice (𝕜 := 𝕜) (Fin p) (Fin q) ι ο ∧
      L * fromBlocks A B C 0 * R = reachableCoupledSlice A₀ 0 D B₀ C₀ ∧
      reachableStates A₀.toLin' B₀.toLin' = ⊤ := by
  classical
  obtain ⟨p, q, e, A₀, T, D, B₀, C₀, _, hA, hB, hC, H₀⟩ := exists_reachableAdaptedChart A B C H
  obtain ⟨J, K, hJ, hK, hConst, hOther⟩ := reachableCoupledSlice_strict_split A₀ T D B₀ C₀ H₀
  let b := Pi.basisFun 𝕜 n
  let U := (LinearMap.id : (n → 𝕜) →ₗ[𝕜] (n → 𝕜)).toMatrix e b
  let Ui := (LinearMap.id : (n → 𝕜) →ₗ[𝕜] (n → 𝕜)).toMatrix b e
  have hUU : U * Ui = 1 := by
    simp only [U, Ui, ← LinearMap.toMatrix_comp b e b, LinearMap.id_comp, LinearMap.toMatrix_id]
  have hUiU : Ui * U = 1 := by
    simp only [U, Ui, ← LinearMap.toMatrix_comp e b e, LinearMap.id_comp, LinearMap.toMatrix_id]
  have Aeq : Ui * A * U = fromBlocks A₀ T 0 D := by
    rw [← hA]
    conv_lhs => rw [show A = LinearMap.toMatrix b b A.toLin' by simp [b, LinearMap.toMatrix_eq_toMatrix']]
    simp only [U, Ui, ← LinearMap.toMatrix_comp b b e, ← LinearMap.toMatrix_comp e b e,
      LinearMap.id_comp, LinearMap.comp_id]
  have Beq : Ui * B = fromRows B₀ 0 := by
    rw [← hB]
    conv_lhs => rw [show B = LinearMap.toMatrix (Pi.basisFun 𝕜 ι) b B.toLin' by
      ext i j : 1
      simp [b, LinearMap.toMatrix_apply, Matrix.toLin'_apply]]
    simp only [Ui, ← LinearMap.toMatrix_comp (Pi.basisFun 𝕜 ι) b e, LinearMap.id_comp]
  have Ceq : C * U = fromCols 0 C₀ := by
    rw [← hC]
    conv_lhs => rw [show C = LinearMap.toMatrix b (Pi.basisFun 𝕜 ο) C.toLin' by
      ext i j : 1
      simp [b, LinearMap.toMatrix_apply, Matrix.toLin'_apply]]
    simp only [U, ← LinearMap.toMatrix_comp e b (Pi.basisFun 𝕜 ο), LinearMap.comp_id]
  let L₀ : Matrix ((Fin p ⊕ Fin q) ⊕ ο) (n ⊕ ο) 𝕜 := fromBlocks Ui 0 0 1
  let L₀' : Matrix (n ⊕ ο) ((Fin p ⊕ Fin q) ⊕ ο) 𝕜 := fromBlocks U 0 0 1
  let R₀ : Matrix (n ⊕ ι) ((Fin p ⊕ Fin q) ⊕ ι) 𝕜 := fromBlocks U 0 0 1
  let R₀' : Matrix ((Fin p ⊕ Fin q) ⊕ ι) (n ⊕ ι) 𝕜 := fromBlocks Ui 0 0 1
  have hL₀ : L₀ * L₀' = 1 := by simp [L₀, L₀', fromBlocks_multiply, hUiU, fromBlocks_one]
  have hL₀' : L₀' * L₀ = 1 := by simp [L₀, L₀', fromBlocks_multiply, hUU, fromBlocks_one]
  have hR₀ : R₀ * R₀' = 1 := by simp [R₀, R₀', fromBlocks_multiply, hUU, fromBlocks_one]
  have hR₀' : R₀' * R₀ = 1 := by simp [R₀, R₀', fromBlocks_multiply, hUiU, fromBlocks_one]
  have hn : L₀ * fromBlocks (1 : Matrix n n 𝕜) 0 0 0 * R₀ =
      normalizedConstantSlice (𝕜 := 𝕜) (Fin p) (Fin q) ι ο := by
    simp [L₀, R₀, fromBlocks_multiply, hUiU, normalizedConstantSlice]
  have hs : L₀ * fromBlocks A B C 0 * R₀ = reachableCoupledSlice A₀ T D B₀ C₀ := by
    simp [L₀, R₀, fromBlocks_multiply, Aeq, Beq, Ceq, reachableCoupledSlice]
  obtain ⟨j, rfl⟩ := hJ
  obtain ⟨k, rfl⟩ := hK
  refine ⟨p, q, A₀, D, B₀, C₀, j.val * L₀, L₀' * j.inv, R₀ * k.val, k.inv * R₀',
    ?_, ?_, ?_, ?_, ?_, ?_, H₀⟩
  · rw [Matrix.mul_assoc, ← Matrix.mul_assoc L₀ L₀', hL₀, Matrix.one_mul, j.val_inv]
  · rw [Matrix.mul_assoc, ← Matrix.mul_assoc j.inv j.val, j.inv_val, Matrix.one_mul, hL₀']
  · rw [Matrix.mul_assoc, ← Matrix.mul_assoc k.val k.inv, k.val_inv, Matrix.one_mul, hR₀]
  · rw [Matrix.mul_assoc, ← Matrix.mul_assoc R₀' R₀, hR₀', Matrix.one_mul, k.inv_val]
  · let M₀ : Matrix (n ⊕ ο) (n ⊕ ι) 𝕜 := fromBlocks 1 0 0 0
    have h : j.val * (L₀ * M₀ * R₀) * k.val =
        normalizedConstantSlice (𝕜 := 𝕜) (Fin p) (Fin q) ι ο := by
      rw [show L₀ * M₀ * R₀ = _ from hn, hConst]
    simpa only [M₀, Matrix.mul_assoc] using h
  · have h : j.val * (L₀ * fromBlocks A B C 0 * R₀) * k.val = reachableCoupledSlice A₀ 0 D B₀ C₀ := by
      rw [hs, hOther]
    simpa only [Matrix.mul_assoc] using h

end ChartStrict

end TriangleTensorNetwork

namespace TriangleTensorNetwork

section OneSidedSplit

open Matrix

variable {𝕜 n ι ο : Type*} [Field 𝕜]
variable [Fintype n] [Fintype ι] [Fintype ο]
variable [DecidableEq n] [DecidableEq ι] [DecidableEq ο]

/-- A state and input pencil separates into a reachable right pencil and a
regular pencil with identity constant coefficient. -/
theorem normalizedRightPencil_strict_split (A : Matrix n n 𝕜) (B : Matrix n ι 𝕜) :
    ∃ (p q : ℕ) (A₀ : Matrix (Fin p) (Fin p) 𝕜) (D : Matrix (Fin q) (Fin q) 𝕜)
      (B₀ : Matrix (Fin p) ι 𝕜)
      (L : Matrix (Fin p ⊕ Fin q) n 𝕜) (L' : Matrix n (Fin p ⊕ Fin q) 𝕜)
      (R : Matrix (n ⊕ ι) ((Fin p ⊕ Fin q) ⊕ ι) 𝕜)
      (R' : Matrix ((Fin p ⊕ Fin q) ⊕ ι) (n ⊕ ι) 𝕜),
      L * L' = 1 ∧ L' * L = 1 ∧ R * R' = 1 ∧ R' * R = 1 ∧
      L * fromCols (1 : Matrix n n 𝕜) 0 * R = fromCols 1 0 ∧
      L * fromCols A B * R = fromCols (fromBlocks A₀ 0 0 D) (fromRows B₀ 0) ∧
      reachableStates A₀.toLin' B₀.toLin' = ⊤ := by
  classical
  let C : Matrix (Fin 0) n 𝕜 := 0
  obtain ⟨p, q, A₀, D, B₀, C₀, L, L', R, R', hLL', hL'L, hRR', hR'R, hConst, hLinear, hReach⟩ :=
    normalizedPencil_strict_reachable_split A B C (by intro k; simp [C])
  let newRows := (Equiv.sumEmpty (Fin p ⊕ Fin q) (Fin 0)).symm
  let oldRows := (Equiv.sumEmpty n (Fin 0)).symm
  refine ⟨p, q, A₀, D, B₀, L.submatrix newRows oldRows, L'.submatrix oldRows newRows, R, R',
    ?_, ?_, hRR', hR'R, ?_, ?_, hReach⟩
  · rw [submatrix_mul_equiv, hLL', submatrix_one_equiv]
  · rw [submatrix_mul_equiv, hL'L, submatrix_one_equiv]
  · have h := congrArg (fun M : Matrix ((Fin p ⊕ Fin q) ⊕ Fin 0) ((Fin p ⊕ Fin q) ⊕ ι) 𝕜 =>
      M.submatrix newRows (Equiv.refl _)) hConst
    rw [← submatrix_mul_equiv _ _ newRows (Equiv.refl _) (Equiv.refl _),
      ← submatrix_mul_equiv _ _ newRows oldRows (Equiv.refl _)] at h
    exact h
  · have h := congrArg (fun M : Matrix ((Fin p ⊕ Fin q) ⊕ Fin 0) ((Fin p ⊕ Fin q) ⊕ ι) 𝕜 =>
      M.submatrix newRows (Equiv.refl _)) hLinear
    rw [← submatrix_mul_equiv _ _ newRows (Equiv.refl _) (Equiv.refl _),
      ← submatrix_mul_equiv _ _ newRows oldRows (Equiv.refl _)] at h
    exact h

/-- Transpose the reachable strict split to separate the left pencil from the
remaining regular pencil. -/
theorem normalizedLeftPencil_strict_split (A : Matrix n n 𝕜) (C : Matrix ο n 𝕜) :
    ∃ (p q : ℕ) (A₀ : Matrix (Fin p) (Fin p) 𝕜) (D : Matrix (Fin q) (Fin q) 𝕜)
      (C₀ : Matrix ο (Fin p) 𝕜)
      (L : Matrix ((Fin p ⊕ Fin q) ⊕ ο) (n ⊕ ο) 𝕜)
      (L' : Matrix (n ⊕ ο) ((Fin p ⊕ Fin q) ⊕ ο) 𝕜)
      (R : Matrix n (Fin p ⊕ Fin q) 𝕜) (R' : Matrix (Fin p ⊕ Fin q) n 𝕜),
      L * L' = 1 ∧ L' * L = 1 ∧ R * R' = 1 ∧ R' * R = 1 ∧
      L * fromRows (1 : Matrix n n 𝕜) 0 * R = fromRows 1 0 ∧
      L * fromRows A C * R = fromRows (fromBlocks A₀ 0 0 D) (fromCols C₀ 0) ∧
      reachableStates A₀ᵀ.toLin' C₀ᵀ.toLin' = ⊤ := by
  obtain ⟨p, q, A₀, D, B₀, L, L', R, R', hLL', hL'L, hRR', hR'R, hConst, hLinear, hReach⟩ :=
    normalizedRightPencil_strict_split Aᵀ Cᵀ
  refine ⟨p, q, A₀ᵀ, Dᵀ, B₀ᵀ, Rᵀ, R'ᵀ, Lᵀ, L'ᵀ, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simpa using congrArg Matrix.transpose hR'R
  · simpa using congrArg Matrix.transpose hRR'
  · simpa using congrArg Matrix.transpose hL'L
  · simpa using congrArg Matrix.transpose hLL'
  · simpa only [transpose_mul, transpose_fromCols, transpose_one, transpose_zero, ← Matrix.mul_assoc]
      using congrArg Matrix.transpose hConst
  · simpa only [transpose_mul, transpose_fromCols, transpose_fromRows, fromBlocks_transpose,
      transpose_zero, transpose_transpose, ← Matrix.mul_assoc] using congrArg Matrix.transpose hLinear
  · simpa using hReach

end OneSidedSplit

end TriangleTensorNetwork

namespace TriangleTensorNetwork

section ThreeWay

open Matrix

variable {𝕜 n ι ο : Type*} [Field 𝕜]
variable [Fintype n] [Fintype ι] [Fintype ο]
variable [DecidableEq n] [DecidableEq ι] [DecidableEq ο]

private theorem blockStrictSandwich
    {i j i' j' : Type*} [Fintype i] [Fintype j]
    {k l : Type*} [Fintype k] [Fintype l] [DecidableEq k] [DecidableEq l]
    (L : Matrix i' i 𝕜) (M : Matrix i j 𝕜) (R : Matrix j j' 𝕜) (N : Matrix k l 𝕜) :
    fromBlocks (1 : Matrix k k 𝕜) 0 0 L * fromBlocks N 0 0 M *
      fromBlocks (1 : Matrix l l 𝕜) 0 0 R = fromBlocks N 0 0 (L * M * R) := by
  simp [fromBlocks_multiply]

private theorem blockStrictInverse
    {i i' k : Type*} [Fintype i] [Fintype k] [DecidableEq i'] [DecidableEq k]
    {L : Matrix i' i 𝕜} {L' : Matrix i i' 𝕜} (h : L * L' = 1) :
    fromBlocks (1 : Matrix k k 𝕜) 0 0 L * fromBlocks (1 : Matrix k k 𝕜) 0 0 L' = 1 := by
  simp [fromBlocks_multiply, h, fromBlocks_one]

/-- Strict right/left/regular decomposition of a normalized pencil with zero
transfer. The two singular summands are respectively reachable and dual
reachable. The last summand is regular with identity constant slice. -/
theorem normalizedPencil_strict_three_way_split (A : Matrix n n 𝕜)
    (B : Matrix n ι 𝕜) (C : Matrix ο n 𝕜) (H : ∀ k : ℕ, C * A ^ k * B = 0) :
    ∃ (p q r : ℕ) (Aᵣ : Matrix (Fin p) (Fin p) 𝕜)
      (Aₗ : Matrix (Fin q) (Fin q) 𝕜) (D : Matrix (Fin r) (Fin r) 𝕜)
      (Bᵣ : Matrix (Fin p) ι 𝕜) (Cₗ : Matrix ο (Fin q) 𝕜)
      (L : Matrix (Fin p ⊕ ((Fin q ⊕ Fin r) ⊕ ο)) (n ⊕ ο) 𝕜)
      (L' : Matrix (n ⊕ ο) (Fin p ⊕ ((Fin q ⊕ Fin r) ⊕ ο)) 𝕜)
      (R : Matrix (n ⊕ ι) ((Fin p ⊕ ι) ⊕ (Fin q ⊕ Fin r)) 𝕜)
      (R' : Matrix ((Fin p ⊕ ι) ⊕ (Fin q ⊕ Fin r)) (n ⊕ ι) 𝕜),
      L * L' = 1 ∧ L' * L = 1 ∧ R * R' = 1 ∧ R' * R = 1 ∧
      L * fromBlocks (1 : Matrix n n 𝕜) 0 0 0 * R =
        fromBlocks (fromCols 1 0) 0 0 (fromRows 1 0) ∧
      L * fromBlocks A B C 0 * R =
        fromBlocks (fromCols Aᵣ Bᵣ) 0 0 (fromRows (fromBlocks Aₗ 0 0 D) (fromCols Cₗ 0)) ∧
      reachableStates Aᵣ.toLin' Bᵣ.toLin' = ⊤ ∧
      reachableStates Aₗᵀ.toLin' Cₗᵀ.toLin' = ⊤ := by
  obtain ⟨p, s, Aᵣ, D₀, Bᵣ, C₀, L₁, L₁', R₁, R₁', hL₁, hL₁', hR₁, hR₁', hC₁, hV₁, hRe⟩ :=
    normalizedPencil_strict_reachable_split A B C H
  obtain ⟨q, r, Aₗ, D, Cₗ, J, J', K, K', hJ, hJ', hK, hK', hC₂, hV₂, hOb⟩ :=
    normalizedLeftPencil_strict_split D₀ C₀
  let eL := (Equiv.sumAssoc (Fin p) (Fin s) ο).symm
  let eR := (Equiv.sumAssoc (Fin p) ι (Fin s)).trans
    ((Equiv.refl (Fin p)).sumCongr (Equiv.sumComm ι (Fin s))) |>.trans (Equiv.sumAssoc (Fin p) (Fin s) ι).symm
  let L₀ := L₁.submatrix eL (Equiv.refl (n ⊕ ο))
  let L₀' := L₁'.submatrix (Equiv.refl (n ⊕ ο)) eL
  let R₀ := R₁.submatrix (Equiv.refl (n ⊕ ι)) eR
  let R₀' := R₁'.submatrix eR (Equiv.refl (n ⊕ ι))
  have eL₀ : L₀ * L₀' = 1 := by
    dsimp only [L₀, L₀']
    rw [submatrix_mul_equiv, hL₁, submatrix_one_equiv]
  have eL₀' : L₀' * L₀ = 1 := by
    dsimp only [L₀, L₀']
    rw [submatrix_mul_equiv, hL₁', submatrix_one_equiv]
  have eR₀ : R₀ * R₀' = 1 := by
    dsimp only [R₀, R₀']
    rw [submatrix_mul_equiv, hR₁, submatrix_one_equiv]
  have eR₀' : R₀' * R₀ = 1 := by
    dsimp only [R₀, R₀']
    rw [submatrix_mul_equiv, hR₁', submatrix_one_equiv]
  let M₀ : Matrix (n ⊕ ο) (n ⊕ ι) 𝕜 := fromBlocks 1 0 0 0
  let M₁ := fromBlocks A B C 0
  have hM₀ : L₀ * M₀ * R₀ =
      fromBlocks (fromCols (1 : Matrix (Fin p) (Fin p) 𝕜) 0) 0 0 (fromRows (1 : Matrix (Fin s) (Fin s) 𝕜) 0) := by
    have h := congrArg (fun M => M.submatrix eL eR) hC₁
    rw [← submatrix_mul_equiv _ _ eL (Equiv.refl (n ⊕ ι)) eR,
      ← submatrix_mul_equiv _ _ eL (Equiv.refl (n ⊕ ο)) (Equiv.refl (n ⊕ ι))] at h
    rw [show L₀ * M₀ * R₀ = _ from h]
    ext (i | (i | i)) ((j | j) | j) : 1 <;>
      simp [eL, eR, Matrix.one_apply, normalizedConstantSlice]
  have hM₁ : L₀ * M₁ * R₀ = fromBlocks (fromCols Aᵣ Bᵣ) 0 0 (fromRows D₀ C₀) := by
    have h := congrArg (fun M => M.submatrix eL eR) hV₁
    rw [← submatrix_mul_equiv _ _ eL (Equiv.refl (n ⊕ ι)) eR,
      ← submatrix_mul_equiv _ _ eL (Equiv.refl (n ⊕ ο)) (Equiv.refl (n ⊕ ι))] at h
    rw [show L₀ * M₁ * R₀ = _ from h]
    ext (i | (i | i)) ((j | j) | j) : 1 <;> rfl
  let L₂ : Matrix (Fin p ⊕ ((Fin q ⊕ Fin r) ⊕ ο)) (Fin p ⊕ (Fin s ⊕ ο)) 𝕜 := fromBlocks 1 0 0 J
  let L₂' : Matrix (Fin p ⊕ (Fin s ⊕ ο)) (Fin p ⊕ ((Fin q ⊕ Fin r) ⊕ ο)) 𝕜 := fromBlocks 1 0 0 J'
  let R₂ : Matrix ((Fin p ⊕ ι) ⊕ Fin s) ((Fin p ⊕ ι) ⊕ (Fin q ⊕ Fin r)) 𝕜 := fromBlocks 1 0 0 K
  let R₂' : Matrix ((Fin p ⊕ ι) ⊕ (Fin q ⊕ Fin r)) ((Fin p ⊕ ι) ⊕ Fin s) 𝕜 := fromBlocks 1 0 0 K'
  have eL₂ : L₂ * L₂' = 1 := blockStrictInverse hJ
  have eL₂' : L₂' * L₂ = 1 := blockStrictInverse hJ'
  have eR₂ : R₂ * R₂' = 1 := blockStrictInverse hK
  have eR₂' : R₂' * R₂ = 1 := blockStrictInverse hK'
  refine ⟨p, q, r, Aᵣ, Aₗ, D, Bᵣ, Cₗ, L₂ * L₀, L₀' * L₂', R₀ * R₂, R₂' * R₀', ?_, ?_, ?_, ?_, ?_, ?_, hRe, hOb⟩
  · rw [Matrix.mul_assoc, ← Matrix.mul_assoc L₀ L₀', eL₀, Matrix.one_mul, eL₂]
  · rw [Matrix.mul_assoc, ← Matrix.mul_assoc L₂' L₂, eL₂', Matrix.one_mul, eL₀']
  · rw [Matrix.mul_assoc, ← Matrix.mul_assoc R₂ R₂', eR₂, Matrix.one_mul, eR₀]
  · rw [Matrix.mul_assoc, ← Matrix.mul_assoc R₀' R₀, eR₀', Matrix.one_mul, eR₂']
  · have h : L₂ * (L₀ * M₀ * R₀) * R₂ =
        fromBlocks (fromCols (1 : Matrix (Fin p) (Fin p) 𝕜) 0) 0 0 (fromRows 1 0) := by
      dsimp only [L₂, R₂]
      rw [hM₀, blockStrictSandwich, hC₂]
    simpa only [M₀, Matrix.mul_assoc] using h
  · have h : L₂ * (L₀ * M₁ * R₀) * R₂ =
        fromBlocks (fromCols Aᵣ Bᵣ) 0 0 (fromRows (fromBlocks Aₗ 0 0 D) (fromCols Cₗ 0)) := by
      dsimp only [L₂, R₂]
      rw [hM₁, blockStrictSandwich, hV₂]
    simpa only [M₁, Matrix.mul_assoc] using h

end ThreeWay

end TriangleTensorNetwork

namespace TriangleTensorNetwork

section ReachableSelectedMinor

open Matrix

variable {𝕜 n ι ο : Type*} [Field 𝕜]
variable [Fintype n] [Fintype ι] [Fintype ο]
variable [DecidableEq n] [DecidableEq ι] [DecidableEq ο]

/-- At any finite point the evaluated right pencil of a reachable pair is
surjective. Its image contains the inputs and is invariant under the state map. -/
theorem reachable_range_rightPencil (A : Matrix n n 𝕜) (B : Matrix n ι 𝕜)
    (H : reachableStates A.toLin' B.toLin' = ⊤) (x : 𝕜) :
    LinearMap.range (fromCols (1 - x • A) (x • B)).toLin' = ⊤ := by
  let M := fromCols (1 - x • A) (x • B)
  let S := LinearMap.range M.toLin'
  have hs (v : n → 𝕜) : v - x • (A.toLin' v) ∈ S := by
    refine ⟨Sum.elim v 0, ?_⟩
    simp [M, Matrix.toLin'_apply, Matrix.sub_mulVec, Matrix.smul_mulVec]
  have hb (v : ι → 𝕜) : x • (B.toLin' v) ∈ S := by
    refine ⟨Sum.elim 0 v, ?_⟩
    simp [M, Matrix.toLin'_apply, Matrix.smul_mulVec]
  change S = ⊤
  by_cases hx : x = 0
  · apply eq_top_iff.mpr
    intro v _
    simpa [hx] using hs v
  · have hdiv (v : n → 𝕜) (hv : x • v ∈ S) : v ∈ S := by
      simpa [smul_smul, hx] using S.smul_mem x⁻¹ hv
    apply eq_top_iff.mpr
    rw [← H]
    exact reachableStates_le_of_invariant A.toLin' B.toLin' S
      (fun v hv => hdiv _ (by simpa only [sub_sub_cancel] using S.sub_mem hv (hs v)))
      (fun v => hdiv _ (hb v))

/-- A surjective rectangular matrix has an invertible full-row-size
submatrix, obtained by selecting a basis from its columns. -/
theorem exists_selected_minor_ne_zero_of_range_eq_top (M : Matrix n ι 𝕜)
    (hM : LinearMap.range M.toLin' = ⊤) :
    ∃ c : n → ι, Function.Injective c ∧ (M.submatrix id c).det ≠ 0 := by
  classical
  obtain ⟨κ, a, ha, hs, hl⟩ := exists_linearIndependent' 𝕜 M.col
  let : Fintype κ := Fintype.ofInjective a ha
  have hsp : Submodule.span 𝕜 (Set.range (M.col ∘ a)) = ⊤ :=
    hs.trans ((Matrix.range_toLin' M).symm.trans hM)
  let b : Module.Basis κ 𝕜 (n → 𝕜) := Module.Basis.mk hl hsp.ge
  have hCard : Fintype.card n = Fintype.card κ := by
    simpa only [Module.finrank_fintype_fun_eq_card] using Module.finrank_eq_card_basis b
  let e : n ≃ κ := Fintype.equivOfCardEq hCard
  refine ⟨a ∘ e, ha.comp e.injective, ?_⟩
  apply Matrix.nonsingular_iff_det_ne_zero.mp
  apply Matrix.Nonsingular.of_linearIndependent_col
  exact hl.comp e e.injective

/-- The polynomial matrix of the normalized right reachable summand. -/
noncomputable def rightReachableAffinePencil (A : Matrix n n 𝕜) (B : Matrix n ι 𝕜) :
    Matrix n (n ⊕ ι) (Polynomial 𝕜) :=
  let x : Polynomial 𝕜 := Polynomial.X
  fromCols (1 - x • A.map Polynomial.C) (x • B.map Polynomial.C)

/-- A right reachable summand contributes a maximal minor which is a unit
at each chosen finite point. -/
theorem exists_rightReachableAffinePencil_minor_eval_ne_zero (A : Matrix n n 𝕜)
    (B : Matrix n ι 𝕜) (H : reachableStates A.toLin' B.toLin' = ⊤) (x : 𝕜) :
    ∃ c : n → n ⊕ ι, Function.Injective c ∧
      Polynomial.eval x (((rightReachableAffinePencil A B).submatrix id c).det) ≠ 0 := by
  obtain ⟨c, hc, hd⟩ := exists_selected_minor_ne_zero_of_range_eq_top _ (reachable_range_rightPencil A B H x)
  refine ⟨c, hc, ?_⟩
  rw [← Polynomial.coe_evalRingHom, RingHom.map_det]
  convert hd using 2
  ext i j : 1
  rcases h : c j with a | b
  · by_cases hi : i = a <;> simp [rightReachableAffinePencil, Matrix.submatrix_apply, h, hi,
      RingHom.mapMatrix_apply] <;> ring
  · simp [rightReachableAffinePencil, Matrix.submatrix_apply, h, RingHom.mapMatrix_apply]
    ring

/-- The polynomial matrix of the normalized left reachable summand. -/
noncomputable def leftReachableAffinePencil (A : Matrix n n 𝕜) (C : Matrix ο n 𝕜) :
    Matrix (n ⊕ ο) n (Polynomial 𝕜) :=
  let x : Polynomial 𝕜 := Polynomial.X
  fromRows (1 - x • A.map Polynomial.C) (x • C.map Polynomial.C)

/-- The row-minor version for a dual-reachable summand. -/
theorem exists_leftReachableAffinePencil_minor_eval_ne_zero (A : Matrix n n 𝕜)
    (C : Matrix ο n 𝕜) (H : reachableStates Aᵀ.toLin' Cᵀ.toLin' = ⊤) (x : 𝕜) :
    ∃ r : n → n ⊕ ο, Function.Injective r ∧
      Polynomial.eval x (((leftReachableAffinePencil A C).submatrix r id).det) ≠ 0 := by
  obtain ⟨r, hr, hd⟩ := exists_rightReachableAffinePencil_minor_eval_ne_zero Aᵀ Cᵀ H x
  refine ⟨r, hr, ?_⟩
  have ht : (leftReachableAffinePencil A C)ᵀ = rightReachableAffinePencil Aᵀ Cᵀ := by
    simp only [leftReachableAffinePencil, rightReachableAffinePencil, transpose_fromRows,
      transpose_sub, transpose_one, transpose_smul, transpose_map]
  rwa [← ht, ← transpose_submatrix, det_transpose] at hd

/-- Monic affine presentation for a pencil whose constant-rank slice is the
coefficient of the affine variable. -/
noncomputable def rightReachableMonicPencil (A : Matrix n n 𝕜) (B : Matrix n ι 𝕜) :
    Matrix n (n ⊕ ι) (Polynomial 𝕜) :=
  let x : Polynomial 𝕜 := Polynomial.X
  fromCols (x • (1 : Matrix n n (Polynomial 𝕜)) + A.map Polynomial.C) (B.map Polynomial.C)

noncomputable def leftReachableMonicPencil (A : Matrix n n 𝕜) (C : Matrix ο n 𝕜) :
    Matrix (n ⊕ ο) n (Polynomial 𝕜) :=
  let x : Polynomial 𝕜 := Polynomial.X
  fromRows (x • (1 : Matrix n n (Polynomial 𝕜)) + A.map Polynomial.C) (C.map Polynomial.C)

/-- The evaluated monic pencil is onto by the invariant-image criterion. -/
theorem reachable_range_rightMonicPencil (A : Matrix n n 𝕜) (B : Matrix n ι 𝕜)
    (H : reachableStates A.toLin' B.toLin' = ⊤) (x : 𝕜) :
    LinearMap.range (fromCols (x • (1 : Matrix n n 𝕜) + A) B).toLin' = ⊤ := by
  let M := fromCols (x • (1 : Matrix n n 𝕜) + A) B
  let S := LinearMap.range M.toLin'
  have hs (v : n → 𝕜) : x • v + A.toLin' v ∈ S := by
    refine ⟨Sum.elim v 0, ?_⟩
    simp [M, Matrix.toLin'_apply, Matrix.add_mulVec, Matrix.smul_mulVec]
  have hb (v : ι → 𝕜) : B.toLin' v ∈ S := by
    refine ⟨Sum.elim 0 v, ?_⟩
    simp [M, Matrix.toLin'_apply]
  change S = ⊤
  apply eq_top_iff.mpr
  rw [← H]
  exact reachableStates_le_of_invariant A.toLin' B.toLin' S
    (fun v hv => by simpa only [add_sub_cancel_left] using S.sub_mem (hs v) (S.smul_mem x hv)) hb

theorem exists_rightReachableMonicPencil_minor_eval_ne_zero (A : Matrix n n 𝕜)
    (B : Matrix n ι 𝕜) (H : reachableStates A.toLin' B.toLin' = ⊤) (x : 𝕜) :
    ∃ c : n → n ⊕ ι, Function.Injective c ∧
      Polynomial.eval x (((rightReachableMonicPencil A B).submatrix id c).det) ≠ 0 := by
  obtain ⟨c, hc, hd⟩ := exists_selected_minor_ne_zero_of_range_eq_top _ (reachable_range_rightMonicPencil A B H x)
  refine ⟨c, hc, ?_⟩
  rw [← Polynomial.coe_evalRingHom, RingHom.map_det]
  convert hd using 2
  ext i j : 1
  rcases h : c j with a | b
  · by_cases hi : i = a <;> simp [rightReachableMonicPencil, Matrix.submatrix_apply, h, hi,
      RingHom.mapMatrix_apply]
  · simp [rightReachableMonicPencil, Matrix.submatrix_apply, h, RingHom.mapMatrix_apply]

theorem exists_leftReachableMonicPencil_minor_eval_ne_zero (A : Matrix n n 𝕜)
    (C : Matrix ο n 𝕜) (H : reachableStates Aᵀ.toLin' Cᵀ.toLin' = ⊤) (x : 𝕜) :
    ∃ r : n → n ⊕ ο, Function.Injective r ∧
      Polynomial.eval x (((leftReachableMonicPencil A C).submatrix r id).det) ≠ 0 := by
  obtain ⟨r, hr, hd⟩ := exists_rightReachableMonicPencil_minor_eval_ne_zero Aᵀ Cᵀ H x
  refine ⟨r, hr, ?_⟩
  have ht : (leftReachableMonicPencil A C)ᵀ = rightReachableMonicPencil Aᵀ Cᵀ := by
    simp only [leftReachableMonicPencil, rightReachableMonicPencil, transpose_fromRows,
      transpose_add, transpose_one, transpose_smul, transpose_map]
  rwa [← ht, ← transpose_submatrix, det_transpose] at hd

end ReachableSelectedMinor

end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

open Matrix MvPolynomial

section WitnessChart

variable {𝕜 : Type*} [Field 𝕜]

private def firstBinaryPoint (𝕜 : Type*) [Field 𝕜] : Fin 2 → 𝕜 := fun i => if i = 0 then 1 else 0

private theorem binary_degree_two (d : Fin 2 →₀ ℕ) : d.degree = d 0 + d 1 := by
  rw [Finsupp.degree_eq_sum, Fin.sum_univ_two]

private theorem affineBinary_coeff_sum (W : BinaryPolynomial 𝕜) (n : ℕ) :
    (affineBinary W).coeff n = ∑ d ∈ W.support, if d 0 = n then W.coeff d else 0 := by
  conv_lhs => rw [W.as_sum]
  rw [map_sum, Polynomial.finsetSum_coeff]
  apply Finset.sum_congr rfl
  intro d _
  rw [affineBinary, eval₂Hom_monomial, d.prod_fintype _ (fun _ => pow_zero _), Fin.prod_univ_two]
  simp [Polynomial.C_mul_X_pow_eq_monomial, Polynomial.coeff_monomial]

private theorem eval_firstBinaryPoint_sum (W : BinaryPolynomial 𝕜) :
    eval (firstBinaryPoint 𝕜) W = ∑ d ∈ W.support, if d 1 = 0 then W.coeff d else 0 := by
  conv_lhs => rw [W.as_sum]
  rw [map_sum]
  apply Finset.sum_congr rfl
  intro d _
  rw [eval_monomial, d.prod_fintype _ (fun _ => pow_zero _), Fin.prod_univ_two]
  by_cases hd : d 1 = 0
  · simp [firstBinaryPoint, hd]
  · simp [firstBinaryPoint, hd, zero_pow hd]

/-- For a homogeneous binary form, the leading candidate in the second-coordinate
affine chart is its value at the first projective coordinate. -/
theorem affineBinary_coeff_degree_of_homogeneous {a : ℕ} {W : BinaryPolynomial 𝕜}
    (hW : W.IsHomogeneous a) : (affineBinary W).coeff a = eval (firstBinaryPoint 𝕜) W := by
  rw [affineBinary_coeff_sum, eval_firstBinaryPoint_sum]
  apply Finset.sum_congr rfl
  intro d hd
  have hdeg : d 0 + d 1 = a := by
    rw [← binary_degree_two d, Finsupp.degree_eq_weight_one]
    exact hW (mem_support_iff.mp hd)
  have hiff : d 0 = a ↔ d 1 = 0 := by omega
  simp only [hiff]

theorem affineBinary_natDegree_eq_of_eval_first_ne_zero {a : ℕ} {W : BinaryPolynomial 𝕜}
    (hW : W.IsHomogeneous a) (h : eval (firstBinaryPoint 𝕜) W ≠ 0) : (affineBinary W).natDegree = a := by
  apply Polynomial.natDegree_eq_of_le_of_coeff_ne_zero
  · apply Polynomial.natDegree_le_iff_coeff_eq_zero.mpr
    intro n hn
    rw [affineBinary_coeff_sum]
    apply Finset.sum_eq_zero
    intro d hd
    have hdeg : d 0 + d 1 = a := by
      rw [← binary_degree_two d, Finsupp.degree_eq_weight_one]
      exact hW (mem_support_iff.mp hd)
    rw [if_neg (by omega)]
  · rwa [affineBinary_coeff_degree_of_homogeneous hW]

private theorem eval_mixBinary_first (M : Matrix (Fin 2) (Fin 2) 𝕜) (W : BinaryPolynomial 𝕜) :
    eval (firstBinaryPoint 𝕜) (mixBinary M W) = eval (M.row 0) W := by
  change MvPolynomial.aeval (firstBinaryPoint 𝕜) (bind₁ _ W) = MvPolynomial.aeval (M.row 0) W
  rw [aeval_bind₁]
  apply congrArg (fun g : Fin 2 → 𝕜 => MvPolynomial.aeval g W)
  funext i
  change eval (firstBinaryPoint 𝕜) (∑ j, C (M j i) * X j) = _
  simp [firstBinaryPoint, Fin.sum_univ_two, Matrix.row]

private theorem eq_rank_has_minor {u v : Type*} [Fintype u] [Fintype v] (A : Matrix u v 𝕜) :
    ∃ r : Fin A.rank → u, ∃ c : Fin A.rank → v, (A.submatrix r c).det ≠ 0 := by
  generalize hr : A.rank = n
  cases n with
  | zero => exact ⟨Fin.elim0, Fin.elim0, by simp [Matrix.det_isEmpty]⟩
  | succ n =>
    by_contra! h
    have hlt := (rank_le_iff_all_minors_eq_zero A n).mpr h
    omega

private theorem witnessChart_eval_minor {u v : Type*} (P : Pencil u v 𝕜) (l : Fin 2 → 𝕜)
    {n : ℕ} (i : Fin n → u) (j : Fin n → v) :
    eval l (((binaryPencil P).submatrix i j).det) = ((evaluatePencil l P).submatrix i j).det := by
  rw [RingHom.map_det, RingHom.mapMatrix_apply, ← Matrix.submatrix_map, eval_binaryPencil_as_matrix]

/-- The maximal-rank first direction can be chosen off the vanishing locus
of a prescribed nonzero homogeneous divisor. -/
theorem exists_maximal_pencilEvaluation_off_divisor [Infinite 𝕜] {u v : Type*} [Fintype u] [Fintype v]
    {a : ℕ} (P : Pencil u v 𝕜) (W : BinaryPolynomial 𝕜) (ha : 0 < a)
    (hW : W ≠ 0) (hWh : W.IsHomogeneous a) :
    ∃ l : Fin 2 → 𝕜, l ≠ 0 ∧ eval l W ≠ 0 ∧
      ∀ z : Fin 2 → 𝕜, (evaluatePencil z P).rank ≤ (evaluatePencil l P).rank := by
  classical
  obtain ⟨l₀, _, hMax⟩ := exists_maximal_pencilEvaluation P
  obtain ⟨i, j, hminor⟩ := eq_rank_has_minor (evaluatePencil l₀ P)
  let V := ((binaryPencil P).submatrix i j).det
  have hV : V ≠ 0 := by
    intro h
    exact hminor ((witnessChart_eval_minor P l₀ i j).symm.trans (by simp [V, h]))
  obtain ⟨l, hl⟩ : ∃ l : Fin 2 → 𝕜, eval l (W * V) ≠ 0 := by
    by_contra! h
    apply mul_ne_zero hW hV
    apply MvPolynomial.funext
    simpa using h
  rw [map_mul] at hl
  have hlW := left_ne_zero_of_mul hl
  have hlV := right_ne_zero_of_mul hl
  refine ⟨l, ?_, hlW, fun z => (hMax z).trans ?_⟩
  · intro hz
    apply hlW
    have hzCoeff := hWh.coeff_eq_zero (d := (0 : Fin 2 →₀ ℕ)) (by simpa using ha.ne)
    simpa [hz, MvPolynomial.eval_zero, MvPolynomial.constantCoeff_eq] using hzCoeff
  · by_contra! hr
    apply hlV
    exact (witnessChart_eval_minor P l i j).trans (det_submatrix_eq_zero_of_rank_lt _ hr i j)

private theorem mixBinary_witness_homogeneous (M : Matrix (Fin 2) (Fin 2) 𝕜) {a : ℕ}
    {q : BinaryPolynomial 𝕜} (h : q.IsHomogeneous a) : (mixBinary M q).IsHomogeneous a := by
  let f (i : Fin 2) : BinaryPolynomial 𝕜 := ∑ j, C (M j i) * X j
  have hf (i : Fin 2) : (f i).IsHomogeneous 1 := by
    apply IsHomogeneous.sum
    intro j _
    exact isHomogeneous_C_mul_X _ _
  change (bind₁ f q).IsHomogeneous a
  rw [q.as_sum, map_sum]
  apply IsHomogeneous.sum
  intro m hm
  rw [bind₁_monomial]
  have hg : (∏ i ∈ m.support, f i ^ m i).IsHomogeneous (∑ i ∈ m.support, m i) := by
    exact IsHomogeneous.prod m.support (fun i => f i ^ m i) (fun i => m i)
      (fun i _ => by simpa using (hf i).pow (m i))
  have ha : m.degree = a := by rw [Finsupp.degree_eq_weight_one]; exact h (mem_support_iff.mp hm)
  simpa only [← Finsupp.degree_apply, ha] using hg.C_mul (coeff m q)

private theorem eval_sliceMix_witness {u v : Type*} (P : Pencil u v 𝕜)
    (M : Matrix (Fin 2) (Fin 2) 𝕜) (l : Fin 2 → 𝕜) :
    evaluatePencil l (mixSlices M P) = evaluatePencil (fun i => ∑ j, l j * M j i) P := by
  simp only [evaluatePencil, mixSlices, Fin.sum_univ_two, smul_add, add_smul, smul_smul]
  abel

private theorem witnessChart_rank_lt_card_of_det_zero {n : ℕ} (A : Matrix (Fin n) (Fin n) 𝕜)
    (hA : A.det = 0) : A.rank < n := by
  suffices h : A.rank < Fintype.card (Fin n) by simpa only [Fintype.card_fin] using h
  apply (rank_lt_card_width_iff_all_fullColumnMinors_zero A).mpr
  intro r
  by_cases hr : Function.Injective r
  · let e : Equiv.Perm (Fin n) := Equiv.ofBijective r ⟨hr, Finite.surjective_of_injective hr⟩
    change (A.submatrix e id).det = 0
    rw [Matrix.det_permute, hA, mul_zero]
  · simp only [Function.Injective, not_forall] at hr
    obtain ⟨i, j, hij, hne⟩ := hr
    exact Matrix.det_zero_of_row_eq hne (by funext k; simp [Matrix.submatrix_apply, hij])

/-- Normalize a maximal first slice while carrying a divisor whose monic-chart
dehomogenization has the full degree. -/
theorem exists_witness_preserving_maximal_chart [Infinite 𝕜] {a b n : ℕ}
    (P : Pencil (Fin n) (Fin n) 𝕜) (ha : 0 < a) (hP : HasBinaryDivisor a b P) :
    ∃ r ≤ n, ∃ (Q : Pencil (Fin r ⊕ Fin (n-r)) (Fin r ⊕ Fin (n-r)) 𝕜)
      (W : BinaryPolynomial 𝕜),
      Q 0 = fromBlocks 1 0 0 0 ∧ (Q ∈ network a b ↔ P ∈ network a b) ∧
      PencilDivisor a b W Q ∧ W.IsHomogeneous a ∧ affineBinary W ≠ 0 ∧ (affineBinary W).natDegree = a ∧
      (∀ (i j : Fin (r+1) → Fin r ⊕ Fin (n-r)),
        (((binaryPencil Q).map (firstSliceAffine (𝕜 := 𝕜))).submatrix i j).det = 0) ∧
      ((binaryPencil P).det = 0 → 0 < n-r) := by
  classical
  obtain ⟨W₀, hW₀, hWh₀, hD₀⟩ := hP
  obtain ⟨l, hl, hlW, hmax⟩ := exists_maximal_pencilEvaluation_off_divisor P W₀ ha hW₀ hWh₀
  obtain ⟨M, hM⟩ := exists_slice_basis_first_row l hl
  let S := mixSlices M.val P
  let r := (S 0).rank
  have hSlice : S 0 = evaluatePencil l P := by
    change (∑ k, M.val 0 k • P k) = _
    simp [hM, Fin.sum_univ_two, evaluatePencil]
  have hr : r ≤ n := by simpa [r] using Matrix.rank_le_card_height (S 0)
  have hz (i j : Fin (r+1) → Fin n) : ((binaryPencil S).submatrix i j).det = 0 := by
    apply MvPolynomial.funext
    intro x
    rw [map_zero, witnessChart_eval_minor, show S = mixSlices M.val P from rfl, eval_sliceMix_witness]
    apply det_submatrix_eq_zero_of_rank_lt
    exact (hmax _).trans_lt (by rw [← hSlice]; exact Nat.lt_succ_self r)
  obtain ⟨L, R, e₀, hL, hR, he⟩ := Matrix.exists_rank_normal_form (S 0)
  obtain ⟨l', rfl⟩ := hL
  obtain ⟨v', rfl⟩ := hR
  let e : Fin n ≃ Fin r ⊕ Fin (n-r) := e₀.trans
    ((Equiv.refl _).sumCongr (finCongr (by rw [Fintype.card_fin])))
  let T := sandwich l'.val v'.val S
  let Q : Pencil (Fin r ⊕ Fin (n-r)) (Fin r ⊕ Fin (n-r)) 𝕜 := fun s => (T s).submatrix e.symm e.symm
  have hQ0 : Q 0 = fromBlocks 1 0 0 0 := by
    change (l'.val * S 0 * v'.val).submatrix e.symm e.symm = _
    rw [he]
    ext i j
    rcases i with i|i <;> rcases j with j|j <;> simp [e, Matrix.submatrix, Matrix.fromBlocks]
  have hT : (fun s => (Q s).submatrix e e) = T := by
    funext s
    ext i j
    simp [Q, Matrix.submatrix]
  have hSback : sandwich l'.inv v'.inv T = S := by
    funext s
    change l'.inv * (l'.val * S s * v'.val) * v'.inv = S s
    calc
      _ = (l'.inv * l'.val) * S s * (v'.val * v'.inv) := by simp only [Matrix.mul_assoc]
      _ = _ := by rw [l'.inv_val, v'.val_inv, Matrix.one_mul, Matrix.mul_one]
  have hn : Q ∈ network a b ↔ P ∈ network a b := by
    constructor
    · intro h
      have H := submatrix_mem_network e e h
      rw [hT] at H
      apply (mixSlices_unit_iff M).mp
      change S ∈ network a b
      rw [← hSback]
      exact sandwich_mem_network _ _ H
    · intro h
      exact submatrix_mem_network e.symm e.symm (sandwich_mem_network l'.val v'.val (mixSlices_mem_network _ h))
  let W := mixBinary M.val W₀
  have hWh := mixBinary_witness_homogeneous M.val hWh₀
  have hWv : eval (firstBinaryPoint 𝕜) W ≠ 0 := by
    rw [show W = mixBinary M.val W₀ from rfl, eval_mixBinary_first,
      show M.val.row 0 = l from funext hM]
    exact hlW
  have hWA : affineBinary W ≠ 0 := by
    intro H
    apply hWv
    rw [← affineBinary_coeff_degree_of_homogeneous hWh, H, Polynomial.coeff_zero]
  have hdiv : PencilDivisor a b W Q :=
    submatrix_pencilDivisor e.symm e.symm
      (sandwich_pencilDivisor l'.val v'.val (mixSlices_pencilDivisor M.val hD₀))
  have hDefect (hs : (binaryPencil P).det = 0) : 0 < n-r := by
    have H := congrArg (eval l) hs
    rw [RingHom.map_det, RingHom.mapMatrix_apply, eval_binaryPencil_as_matrix, map_zero] at H
    have hEval := witnessChart_rank_lt_card_of_det_zero _ H
    rw [← hSlice] at hEval
    exact Nat.sub_pos_of_lt hEval
  refine ⟨r, hr, Q, W, hQ0, hn, hdiv, hWh, hWA, affineBinary_natDegree_eq_of_eval_first_ne_zero hWh hWv,
    fun i j => ?_, hDefect⟩
  have hbin (i j : Fin (r+1) → Fin n) : ((binaryPencil T).submatrix i j).det = 0 := by
    have hm : binaryPencil T = l'.val.map C * binaryPencil S * v'.val.map C := by
      unfold binaryPencil
      simp only [Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul, ← Matrix.map_mul, sandwich, T]
    rw [hm]
    apply zero_dvd_iff.mp
    exact minor_dvd_mul_right 0 _ (v'.val.map C)
      (minor_dvd_mul_left 0 (binaryPencil S) (l'.val.map C) (fun i j => zero_dvd_iff.mpr (hz i j))) i j
  have hsub : (binaryPencil Q).submatrix i j = (binaryPencil T).submatrix (e.symm ∘ i) (e.symm ∘ j) := by
    ext1 x y
    rfl
  have H := congrArg (firstSliceAffine (𝕜 := 𝕜)) (hbin (e.symm ∘ i) (e.symm ∘ j))
  rw [RingHom.map_det, RingHom.mapMatrix_apply, ← hsub, ← Matrix.submatrix_map, map_zero] at H
  exact H

private theorem rankFirstChart_moments {r h : ℕ}
    (Q : Pencil (Fin r ⊕ Fin h) (Fin r ⊕ Fin h) 𝕜) (hQ : Q 0 = fromBlocks 1 0 0 0)
    (hminor : ∀ (i j : Fin (r+1) → Fin r ⊕ Fin h),
      (((binaryPencil Q).map (firstSliceAffine (𝕜 := 𝕜))).submatrix i j).det = 0) :
    (Q 1).toBlocks₂₂ = 0 ∧ ∀ k : ℕ, (Q 1).toBlocks₂₁ * (Q 1).toBlocks₁₁ ^ k * (Q 1).toBlocks₁₂ = 0 := by
  let A := (Q 1).toBlocks₁₁
  let B := (Q 1).toBlocks₁₂
  let C₀ := (Q 1).toBlocks₂₁
  let D := (Q 1).toBlocks₂₂
  have hA : (binaryPencil Q).map (firstSliceAffine (𝕜 := 𝕜)) = rankChartAffinePencil (-A) B C₀ D := by
    ext (i | i) (j | j) : 1 <;>
      simp [binaryPencil, firstSliceAffine, rankChartAffinePencil, hQ, A, B, C₀, D,
        Matrix.one_apply, Matrix.toBlocks₁₁, Matrix.toBlocks₁₂, Matrix.toBlocks₂₁, Matrix.toBlocks₂₂,
        Matrix.map_apply, smul_eq_mul, apply_ite]
  have H : ∀ (i j : Fin (Fintype.card (Fin r) + 1) → Fin r ⊕ Fin h),
      ((rankChartAffinePencil (-A) B C₀ D).submatrix i j).det = 0 := by
    rw [← hA, Fintype.card_fin]
    exact hminor
  obtain ⟨hD, hm⟩ := rankChartAffinePencil_moments (-A) B C₀ D H
  refine ⟨hD, fun k => ?_⟩
  have hn : (-(1 : Matrix (Fin r) (Fin r) 𝕜)) ^ k = ((-1 : 𝕜) ^ k) • 1 := by
    rw [← neg_one_smul 𝕜 (1 : Matrix (Fin r) (Fin r) 𝕜), smul_pow, one_pow]
  have hk := hm k
  rw [neg_pow, hn, Matrix.smul_mul, Matrix.one_mul, Matrix.mul_smul, Matrix.smul_mul] at hk
  exact (smul_eq_zero.mp hk).resolve_left (pow_ne_zero k (neg_ne_zero.mpr one_ne_zero))

private theorem card_eq_of_rectangular_inverse {i j : Type*} [Fintype i] [Fintype j]
    [DecidableEq i] [DecidableEq j] (L : Matrix i j 𝕜) (R : Matrix j i 𝕜)
    (hL : L * R = 1) (hR : R * L = 1) : Fintype.card i = Fintype.card j := by
  let f := L.toLin'
  let g := R.toLin'
  have hfg : f.comp g = LinearMap.id := by
    simpa only [f, g, Matrix.toLin'_mul, Matrix.toLin'_one] using congrArg (fun M : Matrix i i 𝕜 => M.toLin') hL
  have hgf : g.comp f = LinearMap.id := by
    simpa only [f, g, Matrix.toLin'_mul, Matrix.toLin'_one] using congrArg (fun M : Matrix j j 𝕜 => M.toLin') hR
  let e : (j → 𝕜) ≃ₗ[𝕜] (i → 𝕜) := LinearEquiv.ofLinearMap f g hfg hgf
  simpa only [Module.finrank_fintype_fun_eq_card] using e.finrank_eq.symm

/-- In a critical square pencil with a binary divisor, move a maximal-rank
direction off the roots of that divisor and separate the two singular summands.
Both network membership and the divisor survive the coordinate changes. -/
theorem exists_witness_preserving_three_way_chart [Infinite 𝕜] {a b n : ℕ}
    (P : Pencil (Fin n) (Fin n) 𝕜) (ha : 0 < a) (hP : HasBinaryDivisor a b P) :
    ∃ (p q d h : ℕ) (Aᵣ : Matrix (Fin p) (Fin p) 𝕜) (Aₗ : Matrix (Fin q) (Fin q) 𝕜)
      (D : Matrix (Fin d) (Fin d) 𝕜) (Bᵣ : Matrix (Fin p) (Fin h) 𝕜) (Cₗ : Matrix (Fin h) (Fin q) 𝕜)
      (T : Pencil (Fin p ⊕ ((Fin q ⊕ Fin d) ⊕ Fin h)) ((Fin p ⊕ Fin h) ⊕ (Fin q ⊕ Fin d)) 𝕜)
      (W : BinaryPolynomial 𝕜),
      p + q + d + h = n ∧
      T 0 = fromBlocks (fromCols 1 0) 0 0 (fromRows 1 0) ∧
      T 1 = fromBlocks (fromCols Aᵣ Bᵣ) 0 0 (fromRows (fromBlocks Aₗ 0 0 D) (fromCols Cₗ 0)) ∧
      reachableStates Aᵣ.toLin' Bᵣ.toLin' = ⊤ ∧ reachableStates Aₗᵀ.toLin' Cₗᵀ.toLin' = ⊤ ∧
      (T ∈ network a b ↔ P ∈ network a b) ∧ PencilDivisor a b W T ∧
      W.IsHomogeneous a ∧ affineBinary W ≠ 0 ∧ (affineBinary W).natDegree = a ∧
      ((binaryPencil P).det = 0 → 0 < h) := by
  obtain ⟨r, hr, Q, W, hQ0, hNet, hDiv, hWh, hWne, hWd, hminor, hDefect⟩ :=
    exists_witness_preserving_maximal_chart P ha hP
  obtain ⟨hCorner, hm⟩ := rankFirstChart_moments Q hQ0 hminor
  obtain ⟨p, q, d, Aᵣ, Aₗ, D, Bᵣ, Cₗ, L, L', R, R', hLL', hL'L, hRR', hR'R, hL0, hL1, hRe, hOb⟩ :=
    normalizedPencil_strict_three_way_split (Q 1).toBlocks₁₁ (Q 1).toBlocks₁₂ (Q 1).toBlocks₂₁ hm
  have hQ1 : Q 1 = fromBlocks (Q 1).toBlocks₁₁ (Q 1).toBlocks₁₂ (Q 1).toBlocks₂₁ 0 := by
    nth_rw 1 [← Matrix.fromBlocks_toBlocks (Q 1)]
    rw [hCorner]
  let T := sandwich L R Q
  have hSback : sandwich L' R' T = Q := by
    funext s
    change L' * (L * Q s * R) * R' = Q s
    calc
      _ = (L' * L) * Q s * (R * R') := by simp only [Matrix.mul_assoc]
      _ = _ := by rw [hL'L, hRR', Matrix.one_mul, Matrix.mul_one]
  have hFull : p + q + d + (n-r) = n := by
    have h := card_eq_of_rectangular_inverse L L' hLL' hL'L
    simp only [Fintype.card_sum, Fintype.card_fin] at h
    omega
  refine ⟨p, q, d, n-r, Aᵣ, Aₗ, D, Bᵣ, Cₗ, T, W, hFull, ?_, ?_, hRe, hOb,
    ?_, sandwich_pencilDivisor L R hDiv, hWh, hWne, hWd, hDefect⟩
  · change L * Q 0 * R = _
    rw [hQ0, hL0]
  · change L * Q 1 * R = _
    exact congrArg (fun M => L * M * R) hQ1 |>.trans hL1
  · apply Iff.trans _ hNet
    exact ⟨fun h => hSback ▸ sandwich_mem_network L' R' h, sandwich_mem_network L R⟩

/-- Rescale the binary witness by an invertible scalar so its monic affine
representative has leading coefficient one. -/
theorem exists_monic_affineBinary_witness {u v : Type*} {a b : ℕ} {P : Pencil u v 𝕜}
    {W : BinaryPolynomial 𝕜} (hDiv : PencilDivisor a b W P) (hWh : W.IsHomogeneous a)
    (hWne : affineBinary W ≠ 0) (hWd : (affineBinary W).natDegree = a) :
    ∃ W' : BinaryPolynomial 𝕜, PencilDivisor a b W' P ∧ W'.IsHomogeneous a ∧
      (affineBinary W').Monic ∧ (affineBinary W').natDegree = a := by
  let c := (affineBinary W).leadingCoeff
  have hc : c ≠ 0 := Polynomial.leadingCoeff_ne_zero.mpr hWne
  let W' : BinaryPolynomial 𝕜 := MvPolynomial.C c⁻¹ * W
  have hWW' : W' ∣ W := by
    refine ⟨MvPolynomial.C c, ?_⟩
    change W = (MvPolynomial.C c⁻¹ * W) * MvPolynomial.C c
    calc
      _ = MvPolynomial.C (c⁻¹ * c) * W := by rw [inv_mul_cancel₀ hc, map_one, one_mul]
      _ = _ := by rw [map_mul]; ac_rfl
  have hAff : affineBinary W' = Polynomial.C c⁻¹ * affineBinary W := by
    simp [W', affineBinary]
  refine ⟨W', ?_, hWh.C_mul c⁻¹, ?_, ?_⟩
  · intro s hs hb i j
    exact (pow_dvd_pow_of_dvd hWW' s).trans (hDiv s hs hb i j)
  · change (affineBinary W').leadingCoeff = 1
    rw [hAff, Polynomial.leadingCoeff_mul, Polynomial.leadingCoeff_C]
    exact inv_mul_cancel₀ hc
  · rw [hAff, Polynomial.natDegree_C_mul (inv_ne_zero hc), hWd]

/-- Remove the leading coefficient of a nonzero polynomial over an algebraically
closed field and list its distinct linear factors with positive multiplicities. -/
theorem exists_monic_root_factor_list [IsAlgClosed 𝕜] (f : Polynomial 𝕜)
    (hf : f ≠ 0) :
    ∃ (q : Polynomial 𝕜) (roots : Finset 𝕜) (multiplicity : 𝕜 → ℕ),
      q.Monic ∧ q.natDegree = f.natDegree ∧ q ∣ f ∧
      q = ∏ z ∈ roots, (Polynomial.X - Polynomial.C z) ^ multiplicity z ∧
      (∑ z ∈ roots, multiplicity z) = f.natDegree ∧
      ∀ z ∈ roots, 0 < multiplicity z ∧ (Polynomial.X - Polynomial.C z) ^ multiplicity z ∣ f := by
  classical
  let c := f.leadingCoeff
  have hc : c ≠ 0 := Polynomial.leadingCoeff_ne_zero.mpr hf
  let q := Polynomial.C c⁻¹ * f
  have hMonic : q.Monic := by
    change q.leadingCoeff = 1
    rw [show q = Polynomial.C c⁻¹ * f from rfl, Polynomial.leadingCoeff_mul, Polynomial.leadingCoeff_C]
    exact inv_mul_cancel₀ hc
  have hDeg : q.natDegree = f.natDegree := Polynomial.natDegree_C_mul (inv_ne_zero hc)
  have hqDvd : q ∣ f := by
    refine ⟨Polynomial.C c, ?_⟩
    change f = (Polynomial.C c⁻¹ * f) * Polynomial.C c
    calc
      _ = Polynomial.C (c⁻¹ * c) * f := by rw [inv_mul_cancel₀ hc, map_one, one_mul]
      _ = _ := by rw [map_mul]; ac_rfl
  let S := q.roots.toFinset
  let k (z : 𝕜) := q.roots.count z
  have hsplit := IsAlgClosed.splits q
  refine ⟨q, S, k, hMonic, hDeg, hqDvd, ?_, ?_, ?_⟩
  · exact (hsplit.eq_prod_roots_of_monic hMonic).trans
      (Finset.prod_multiset_map_count q.roots (fun z => Polynomial.X - Polynomial.C z))
  · exact (Multiset.toFinset_sum_count_eq q.roots).trans (hsplit.natDegree_eq_card_roots.symm.trans hDeg)
  · intro z hz
    have hz' : z ∈ q.roots := Multiset.mem_toFinset.mp hz
    refine ⟨Multiset.count_pos.mpr hz', ?_⟩
    exact ((Polynomial.count_roots q).symm ▸ Polynomial.pow_rootMultiplicity_dvd q z).trans hqDvd

/-- The same distinct factors indexed by a finite interval. -/
theorem exists_monic_root_factor_fin [IsAlgClosed 𝕜] (f : Polynomial 𝕜) (hf : f ≠ 0) :
    ∃ (q : Polynomial 𝕜) (n : ℕ) (root : Fin n → 𝕜) (multiplicity : Fin n → ℕ),
      q.Monic ∧ q.natDegree = f.natDegree ∧ q ∣ f ∧ Function.Injective root ∧
      q = ∏ j, (Polynomial.X - Polynomial.C (root j)) ^ multiplicity j ∧
      (∑ j, multiplicity j) = f.natDegree ∧
      ∀ j, 0 < multiplicity j ∧ (Polynomial.X - Polynomial.C (root j)) ^ multiplicity j ∣ f := by
  classical
  obtain ⟨q, S, k, hMon, hDeg, hDvd, hProd, hSum, hRoot⟩ := exists_monic_root_factor_list f hf
  let n := Fintype.card ↥S
  let e : Fin n ≃ ↥S := (Fintype.equivFin ↥S).symm
  let root (j : Fin n) := (e j).val
  let multiplicity (j : Fin n) := k (root j)
  refine ⟨q, n, root, multiplicity, hMon, hDeg, hDvd, Subtype.val_injective.comp e.injective, ?_, ?_, ?_⟩
  · rw [hProd, ← Finset.prod_coe_sort]
    exact (Fintype.prod_equiv e (fun j => (Polynomial.X - Polynomial.C (root j)) ^ multiplicity j)
      (fun z : ↥S => (Polynomial.X - Polynomial.C z.val) ^ k z.val) (fun _ => rfl)).symm
  · calc
      _ = ∑ z : ↥S, k z.val := Fintype.sum_equiv e multiplicity (fun z : ↥S => k z.val) (fun _ => rfl)
      _ = ∑ z ∈ S, k z := Finset.sum_coe_sort S k
      _ = _ := hSum
  · exact fun j => hRoot (e j).val (e j).property

end WitnessChart

end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

section CanonicalMinorWitness

open Matrix Polynomial

variable {𝕜 : Type*} [Field 𝕜]

/-- The projective affine chart y = 1 of a pencil, expressed entrywise. -/
theorem affine_binaryPencil_apply {u v : Type*} (P : Pencil u v 𝕜) (i : u) (j : v) :
    ((binaryPencil P).map affineBinary) i j =
      X * C (P 0 i j) + C (P 1 i j) := by
  simp [binaryPencil, affineBinary, smul_eq_mul]

/-- Affine dehomogenization preserves divisibilities between selected minors. -/
theorem affine_binaryPencil_minor_dvd {u v : Type*} (P : Pencil u v 𝕜)
    {n : ℕ} (r : Fin n → u) (c : Fin n → v) (q : BinaryPolynomial 𝕜)
    (h : q ∣ ((binaryPencil P).submatrix r c).det) :
    affineBinary q ∣ (((binaryPencil P).map affineBinary).submatrix r c).det := by
  have H := map_dvd affineBinary h
  rw [RingHom.map_det, RingHom.mapMatrix_apply] at H
  exact H

/-- Affine dehomogenization commutes with dependent block-diagonal assembly. -/
theorem affine_binaryPencil_blockDiagonal' {ι : Type*} [DecidableEq ι] {r c : ι → Type*}
    (P : ∀ i, Pencil (r i) (c i) 𝕜) :
    (binaryPencil (fun s => Matrix.blockDiagonal' (fun i => P i s))).map affineBinary =
      Matrix.blockDiagonal' (fun i => (binaryPencil (P i)).map affineBinary) := by
  ext ⟨i,a⟩ ⟨j,b⟩ : 1
  rw [affine_binaryPencil_apply]
  by_cases h : i = j
  · subst j
    simp only [Matrix.blockDiagonal'_apply_eq, affine_binaryPencil_apply]
  · simp [Matrix.blockDiagonal'_apply_ne _ _ _ h]

/-- The determinant of a Jordan shift with variable diagonal is the product
of that diagonal. -/
theorem chainMatrix_det_eq_prod {R : Type*} [CommRing R] {n : ℕ} (d : Fin n → R) :
    (chainMatrix d).det = ∏ i, d i := by
  have ht : (chainMatrix d)ᵀ.IsUpperTriangular := by
    intro i j h
    have hij : j ≠ i := ne_of_lt h
    have hs : j.val ≠ i.val + 1 := by have hh : j.val < i.val := h; omega
    simp [chainMatrix, hij, hs]
  rw [← Matrix.det_transpose, Matrix.det_of_isUpperTriangular ht]
  simp [chainMatrix]

/-- Selecting the last rows and first columns of a Jordan shift produces the
unit upper-triangular minor one slot below the main diagonal. -/
theorem chainMatrix_subdiag_minor_det {R : Type*} [CommRing R] {n : ℕ}
    (d : Fin (n+1) → R) :
    ((chainMatrix d).submatrix Fin.succ Fin.castSucc).det = 1 := by
  have ht : ((chainMatrix d).submatrix Fin.succ Fin.castSucc).IsUpperTriangular := by
    intro i j h
    have hn : j.val < i.val := h
    have h1 : i.succ ≠ j.castSucc := by
      intro he
      have he' := congrArg Fin.val he
      simp at he'
      omega
    have h2 : i.val ≠ j.val := by omega
    simp [chainMatrix, Matrix.submatrix_apply, h1, h2]
  rw [Matrix.det_of_isUpperTriangular ht]
  have hdiag (i : Fin n) : i.succ ≠ i.castSucc := by
    intro h
    have H := congrArg Fin.val h
    simp at H
  simp [chainMatrix, Matrix.submatrix_apply, hdiag]

/-- The affine Jordan pencil with projective root z. -/
def rootJordanPencil (n : ℕ) (z : 𝕜) : Pencil (Fin n) (Fin n) 𝕜 :=
  identityFirstPencil (chainMatrix fun _ => -z)

theorem affine_rootJordanPencil {n : ℕ} (z : 𝕜) :
    (binaryPencil (rootJordanPencil n z)).map affineBinary =
      chainMatrix (fun _ : Fin n => X - C z) := by
  ext i j : 1
  rw [affine_binaryPencil_apply]
  by_cases hij : i = j
  · subst j
    simp [rootJordanPencil, chainMatrix, identityFirstPencil, sub_eq_add_neg]
  · simp [rootJordanPencil, chainMatrix, identityFirstPencil, Matrix.one_apply_ne hij, hij]

theorem affine_rootJordan_det {n : ℕ} (z : 𝕜) :
    ((binaryPencil (rootJordanPencil n z)).map affineBinary).det = (X - C z) ^ n := by
  rw [affine_rootJordanPencil, chainMatrix_det_eq_prod]
  simp

theorem affine_rootJordan_subdiag_det {n : ℕ} (z : 𝕜) :
    (((binaryPencil (rootJordanPencil (n+1) z)).map affineBinary).submatrix
      Fin.succ Fin.castSucc).det = 1 := by
  rw [affine_rootJordanPencil, chainMatrix_subdiag_minor_det]

theorem affine_markedSingularPair (u v : ℕ) :
    (binaryPencil (markedSingularPair (𝕜 := 𝕜) u v)).map affineBinary =
      chainMatrix (fun i : Fin (u+v+1) => if i.val = u then 0 else X) := by
  ext i j : 1
  rw [affine_binaryPencil_apply]
  by_cases hij : i = j
  · subst j
    simp [markedSingularPair, chainShift, chainMatrix]
  · simp [markedSingularPair, chainShift, chainMatrix, hij]

/-- A canonical singular pair has vanishing determinant. -/
theorem affine_markedSingularPair_det (u v : ℕ) :
    ((binaryPencil (markedSingularPair (𝕜 := 𝕜) u v)).map affineBinary).det = 0 := by
  rw [affine_markedSingularPair, chainMatrix_det_eq_prod]
  exact Finset.prod_eq_zero (Finset.mem_univ (⟨u,by omega⟩ : Fin (u+v+1))) (by simp)

/-- A canonical singular pair has a unit minor of its normal-rank size. -/
theorem affine_markedSingularPair_subdiag_det (u v : ℕ) :
    (((binaryPencil (markedSingularPair (𝕜 := 𝕜) u v)).map affineBinary).submatrix
      Fin.succ Fin.castSucc).det = 1 := by
  rw [affine_markedSingularPair, chainMatrix_subdiag_minor_det]

/-- For a nonempty Jordan block, the minor selected for the truncated root
multiplicity argument is either the full determinant or its unit subdiagonal minor. -/
theorem affine_rootJordan_selected_minor [DecidableEq 𝕜] (n k : ℕ) (z x : 𝕜) :
    let e := if x = z then n+1 else 0
    let A := (binaryPencil (rootJordanPencil (n+1) z)).map affineBinary
    ∃ (r c : Fin (n+1 - if k < e then 1 else 0) → Fin (n+1)),
      (A.submatrix r c).det ≠ 0 ∧
      (A.submatrix r c).det.rootMultiplicity x = if k < e then 0 else e := by
  dsimp only
  let e := if x = z then n+1 else 0
  let A := (binaryPencil (rootJordanPencil (n+1) z)).map affineBinary
  suffices ∃ s : ℕ, s = n+1 - (if k < e then 1 else 0) ∧
      ∃ (r c : Fin s → Fin (n+1)),
        (A.submatrix r c).det ≠ 0 ∧
        (A.submatrix r c).det.rootMultiplicity x = if k < e then 0 else e by
    obtain ⟨s, hs, r, c, hdet, hval⟩ := this
    subst s
    exact ⟨r,c,hdet,hval⟩
  by_cases h : k < e
  · refine ⟨n, by simp [h], Fin.succ, Fin.castSucc, ?_, ?_⟩
    · rw [affine_rootJordan_subdiag_det]; exact one_ne_zero
    · rw [affine_rootJordan_subdiag_det]; simp [h]
  · refine ⟨n+1, by simp [h], id,id, ?_, ?_⟩
    · rw [Matrix.submatrix_id_id, affine_rootJordan_det]
      exact pow_ne_zero _ (X_sub_C_ne_zero _)
    · rw [Matrix.submatrix_id_id, affine_rootJordan_det]
      rw [if_neg h]
      by_cases he : x = z
      · subst x
        simp [e, Polynomial.rootMultiplicity_X_sub_C_pow]
      · simp only [e, if_neg he]
        apply Polynomial.rootMultiplicity_eq_zero
        simp [Polynomial.IsRoot, sub_ne_zero.mpr he]

end CanonicalMinorWitness

end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

section WeyrThreeWay

open Matrix Polynomial

variable {𝕜 : Type*} [Field 𝕜]

def rightReachablePencil {n ι : Type*} [DecidableEq n] (A : Matrix n n 𝕜)
    (B : Matrix n ι 𝕜) : Pencil n (n ⊕ ι) 𝕜 :=
  fun t => if t = 0 then fromCols 1 0 else fromCols A B

def leftReachablePencil {n ο : Type*} [DecidableEq n] (A : Matrix n n 𝕜)
    (C : Matrix ο n 𝕜) : Pencil (n ⊕ ο) n 𝕜 :=
  fun t => if t = 0 then fromRows 1 0 else fromRows A C

theorem affine_rightReachablePencil {n ι : Type*} [DecidableEq n]
    (A : Matrix n n 𝕜) (B : Matrix n ι 𝕜) :
    (binaryPencil (rightReachablePencil A B)).map affineBinary =
      rightReachableMonicPencil A B := by
  ext i (j|j) : 1
  all_goals rw [affine_binaryPencil_apply]
  · by_cases hij : i = j <;>
      simp [rightReachablePencil, rightReachableMonicPencil, hij, smul_eq_mul]
  · simp [rightReachablePencil, rightReachableMonicPencil]

theorem affine_leftReachablePencil {n ο : Type*} [DecidableEq n]
    (A : Matrix n n 𝕜) (C : Matrix ο n 𝕜) :
    (binaryPencil (leftReachablePencil A C)).map affineBinary =
      leftReachableMonicPencil A C := by
  ext (i|i) j : 1
  all_goals rw [affine_binaryPencil_apply]
  · by_cases hij : i = j <;>
      simp [leftReachablePencil, leftReachableMonicPencil, hij, smul_eq_mul]
  · simp [leftReachablePencil, leftReachableMonicPencil]

/-- The two bottom indices are the rectangular control blocks, followed by
the regular Jordan blocks. -/
abbrev WeyrSplitIndex (d : ℕ) := Option (Option (Fin d))

def weyrSplitRows (p q : ℕ) (ο : Type) {d : ℕ} (sz : Fin d → ℕ) :
    WeyrSplitIndex d → Type
  | none => Fin p
  | some none => Fin q ⊕ ο
  | some (some i) => Fin (sz i)

def weyrSplitCols (p q : ℕ) (ι : Type) {d : ℕ} (sz : Fin d → ℕ) :
    WeyrSplitIndex d → Type
  | none => Fin p ⊕ ι
  | some none => Fin q
  | some (some i) => Fin (sz i)

def weyrSplitBlock {p q d : ℕ} {ι ο : Type} (sz : Fin d → ℕ) (root : Fin d → 𝕜)
    (Aᵣ : Matrix (Fin p) (Fin p) 𝕜) (Bᵣ : Matrix (Fin p) ι 𝕜)
    (Aₗ : Matrix (Fin q) (Fin q) 𝕜) (Cₗ : Matrix ο (Fin q) 𝕜) :
    ∀ j, Pencil (weyrSplitRows p q ο sz j) (weyrSplitCols p q ι sz j) 𝕜
  | none => rightReachablePencil (n := Fin p) Aᵣ Bᵣ
  | some none => leftReachablePencil (n := Fin q) Aₗ Cₗ
  | some (some i) => rootJordanPencil (sz i) (root i)

/-- The dependent block diagonal of the two control summands and the regular
Jordan blocks. -/
def weyrSplitPencil {p q d : ℕ} {ι ο : Type} (sz : Fin d → ℕ) (root : Fin d → 𝕜)
    (Aᵣ : Matrix (Fin p) (Fin p) 𝕜) (Bᵣ : Matrix (Fin p) ι 𝕜)
    (Aₗ : Matrix (Fin q) (Fin q) 𝕜) (Cₗ : Matrix ο (Fin q) 𝕜) :
    Pencil (Σ j, weyrSplitRows p q ο sz j) (Σ j, weyrSplitCols p q ι sz j) 𝕜 :=
  fun t => blockDiagonal' fun j => weyrSplitBlock sz root Aᵣ Bᵣ Aₗ Cₗ j t

private def weyrSplitRank (p q : ℕ) {d : ℕ} (sz : Fin d → ℕ) : WeyrSplitIndex d → ℕ
  | none => p
  | some none => q
  | some (some i) => sz i

private def weyrSplitExponent [DecidableEq 𝕜] {d : ℕ} (sz : Fin d → ℕ)
    (root : Fin d → 𝕜) (x : 𝕜) : WeyrSplitIndex d → ℕ
  | none => 0
  | some none => 0
  | some (some i) => if x = root i then sz i else 0

private theorem sum_weyrSplitIndex {d : ℕ} (f : WeyrSplitIndex d → ℕ) :
    ∑ j, f j = f none + f (some none) + ∑ i, f (some (some i)) := by
  simp only [Fintype.sum_option, add_assoc]

private theorem rootMultiplicity_of_eval_ne_zero {x : 𝕜} {f : 𝕜[X]}
    (h : f.eval x ≠ 0) : f ≠ 0 ∧ f.rootMultiplicity x = 0 := by
  exact ⟨fun he => h (by simp [he]), Polynomial.rootMultiplicity_eq_zero h⟩

private theorem transport_weyr_minor {u v : Type*} {n n' : ℕ} (h : n = n')
    (A : Matrix u v 𝕜[X]) {x : 𝕜} {val : ℕ}
    (H : ∃ (r : Fin n' → u) (c : Fin n' → v),
      (A.submatrix r c).det ≠ 0 ∧ (A.submatrix r c).det.rootMultiplicity x = val) :
    ∃ (r : Fin n → u) (c : Fin n → v),
      (A.submatrix r c).det ≠ 0 ∧ (A.submatrix r c).det.rootMultiplicity x = val := by
  subst n'
  exact H

/-- A right reachable block, a dual-reachable left block, and the Jordan
decomposition of the regular block give the truncated Weyr lower bound for
every root of a homogeneous divisor of the combined pencil. -/
theorem weyr_bound_of_reachable_split {a b p q d defect k : ℕ} {ι ο : Type}
    [Fintype ι] [Fintype ο] [DecidableEq ι] [DecidableEq ο] [DecidableEq 𝕜]
    (sz : Fin d → ℕ) (root : Fin d → 𝕜) (hpos : ∀ j, 0 < sz j)
    (Aᵣ : Matrix (Fin p) (Fin p) 𝕜) (Bᵣ : Matrix (Fin p) ι 𝕜)
    (Aₗ : Matrix (Fin q) (Fin q) 𝕜) (Cₗ : Matrix ο (Fin q) 𝕜)
    (hR : reachableStates Aᵣ.toLin' Bᵣ.toLin' = ⊤)
    (hL : reachableStates Aₗᵀ.toLin' Cₗᵀ.toLin' = ⊤)
    (hb : b ≤ a*b) (hdef : defect ≤ a*b) (hsize : p+q+(∑ i, sz i) = a*b-defect)
    (Q : BinaryPolynomial 𝕜) (hQ : PencilDivisor a b Q (weyrSplitPencil sz root Aᵣ Bᵣ Aₗ Cₗ))
    (x : 𝕜) (hx : (X-C x)^k ∣ affineBinary Q) :
    k * (b-defect) ≤ ∑ i, if x = root i then min (sz i) k else 0 := by
  let : LinearOrder (WeyrSplitIndex d) :=
    inferInstanceAs (LinearOrder (WithBot (WithBot (Fin d))))
  let rk := weyrSplitRank p q sz
  let ex := weyrSplitExponent sz root x
  let P := weyrSplitBlock sz root Aᵣ Bᵣ Aₗ Cₗ
  let A j := (binaryPencil (P j)).map affineBinary
  have hsum : ∑ j, rk j = a*b-defect := by
    rw [sum_weyrSplitIndex]
    exact hsize
  have hrank (j : WeyrSplitIndex d) : k < ex j → 0 < rk j := by
    rcases j with _ | (_ | j)
    · simp [ex, weyrSplitExponent]
    · simp [ex, weyrSplitExponent]
    · intro _
      exact hpos j
  have hminor (j : WeyrSplitIndex d) :
      ∃ (r : Fin (rk j - if k < ex j then 1 else 0) → weyrSplitRows p q ο sz j)
        (c : Fin (rk j - if k < ex j then 1 else 0) → weyrSplitCols p q ι sz j),
        ((A j).submatrix r c).det ≠ 0 ∧
        ((A j).submatrix r c).det.rootMultiplicity x = if k < ex j then 0 else ex j := by
    rcases j with _ | (_ | j)
    · obtain ⟨c, -, hc⟩ := exists_rightReachableMonicPencil_minor_eval_ne_zero Aᵣ Bᵣ hR x
      have H := rootMultiplicity_of_eval_ne_zero hc
      have hlen : (p - if k < (0:ℕ) then 1 else 0) = p := by simp
      have hw : ∃ (r : Fin p → Fin p) (c : Fin p → Fin p ⊕ ι),
          (((binaryPencil (rightReachablePencil Aᵣ Bᵣ)).map affineBinary).submatrix r c).det ≠ 0 ∧
          (((binaryPencil (rightReachablePencil Aᵣ Bᵣ)).map affineBinary).submatrix r c).det.rootMultiplicity x = 0 := by
        rw [affine_rightReachablePencil]
        exact ⟨id,c,H⟩
      change ∃ (r : Fin (p - if k < 0 then 1 else 0) → Fin p)
        (c : Fin (p - if k < 0 then 1 else 0) → Fin p ⊕ ι), _ at ⊢
      simp only [ex, weyrSplitExponent, Nat.not_lt_zero, if_false]
      exact transport_weyr_minor hlen _ hw
    · obtain ⟨r, -, hr⟩ := exists_leftReachableMonicPencil_minor_eval_ne_zero Aₗ Cₗ hL x
      have H := rootMultiplicity_of_eval_ne_zero hr
      have hlen : (q - if k < (0:ℕ) then 1 else 0) = q := by simp
      have hw : ∃ (r : Fin q → Fin q ⊕ ο) (c : Fin q → Fin q),
          (((binaryPencil (leftReachablePencil Aₗ Cₗ)).map affineBinary).submatrix r c).det ≠ 0 ∧
          (((binaryPencil (leftReachablePencil Aₗ Cₗ)).map affineBinary).submatrix r c).det.rootMultiplicity x = 0 := by
        rw [affine_leftReachablePencil]
        exact ⟨r,id,H⟩
      change ∃ (r : Fin (q - if k < 0 then 1 else 0) → Fin q ⊕ ο)
        (c : Fin (q - if k < 0 then 1 else 0) → Fin q), _ at ⊢
      simp only [ex, weyrSplitExponent, Nat.not_lt_zero, if_false]
      exact transport_weyr_minor hlen _ hw
    · obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt (hpos j))
      change ∃ (r c : Fin (sz j - if k < (if x = root j then sz j else 0) then 1 else 0) → Fin (sz j)),
        (((binaryPencil (rootJordanPencil (sz j) (root j))).map affineBinary).submatrix r c).det ≠ 0 ∧
        (((binaryPencil (rootJordanPencil (sz j) (root j))).map affineBinary).submatrix r c).det.rootMultiplicity x =
          if k < (if x = root j then sz j else 0) then 0 else if x = root j then sz j else 0
      rw [hn]
      exact affine_rootJordan_selected_minor n k (root j) x
  choose r c hdet hval using hminor
  have H := truncated_exponent_bound_of_selected_minors A (affineBinary Q) x rk ex
    hb hsum hdef hx hrank r c hdet hval
  have H' : k*(b-defect) ≤ ∑ j, min (ex j) k := H (by
    intro s hs hsb rs cs
    have hp := affine_binaryPencil_minor_dvd _ rs cs (Q^s) (hQ s hs hsb rs cs)
    change affineBinary (Q^s) ∣
      (((binaryPencil (fun t => blockDiagonal' fun j => P j t)).map affineBinary).submatrix rs cs).det at hp
    rw [map_pow, affine_binaryPencil_blockDiagonal'] at hp
    exact hp)
  rw [sum_weyrSplitIndex] at H'
  simpa only [ex, weyrSplitExponent, Nat.zero_min, zero_add, apply_ite (fun t => min t k)] using H'

end WeyrThreeWay

end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

section WeyrThreeWayReindex

open Matrix

variable {𝕜 : Type*} [Field 𝕜]

def weyrSplitRowsEquiv {p q d : ℕ} {ο : Type} (sz : Fin d → ℕ) :
    (Σ j, weyrSplitRows p q ο sz j) ≃ Fin p ⊕ ((Fin q ⊕ (Σ j, Fin (sz j))) ⊕ ο) where
  toFun
    | ⟨none, x⟩ => .inl x
    | ⟨some none, .inl x⟩ => .inr (.inl (.inl x))
    | ⟨some none, .inr x⟩ => .inr (.inr x)
    | ⟨some (some j), x⟩ => .inr (.inl (.inr ⟨j,x⟩))
  invFun
    | .inl x => ⟨none,x⟩
    | .inr (.inl (.inl x)) => ⟨some none,.inl x⟩
    | .inr (.inr x) => ⟨some none,.inr x⟩
    | .inr (.inl (.inr ⟨j,x⟩)) => ⟨some (some j),x⟩
  left_inv := by
    rintro ⟨_ | (_ | j),x⟩
    · rfl
    · cases x <;> rfl
    · rfl
  right_inv := by rintro (x | ((x | ⟨j,x⟩) | x)) <;> rfl

def weyrSplitColsEquiv {p q d : ℕ} {ι : Type} (sz : Fin d → ℕ) :
    (Σ j, weyrSplitCols p q ι sz j) ≃ (Fin p ⊕ ι) ⊕ (Fin q ⊕ (Σ j, Fin (sz j))) where
  toFun
    | ⟨none, x⟩ => .inl x
    | ⟨some none, x⟩ => .inr (.inl x)
    | ⟨some (some j), x⟩ => .inr (.inr ⟨j,x⟩)
  invFun
    | .inl x => ⟨none,x⟩
    | .inr (.inl x) => ⟨some none,x⟩
    | .inr (.inr ⟨j,x⟩) => ⟨some (some j),x⟩
  left_inv := by rintro ⟨_ | (_ | j),x⟩ <;> rfl
  right_inv := by rintro (x | (x | ⟨j,x⟩)) <;> rfl

/-- The three-way split in the nested matrix blocks of the strict splitting theorem,
with the regular summand already expressed in Jordan coordinates. -/
def weyrNestedPencil {p q d : ℕ} {ι ο : Type} (sz : Fin d → ℕ) (root : Fin d → 𝕜)
    (Aᵣ : Matrix (Fin p) (Fin p) 𝕜) (Bᵣ : Matrix (Fin p) ι 𝕜)
    (Aₗ : Matrix (Fin q) (Fin q) 𝕜) (Cₗ : Matrix ο (Fin q) 𝕜) :
    Pencil (Fin p ⊕ ((Fin q ⊕ (Σ j, Fin (sz j))) ⊕ ο))
      ((Fin p ⊕ ι) ⊕ (Fin q ⊕ (Σ j, Fin (sz j)))) 𝕜 :=
  fun s => if s = 0 then fromBlocks (fromCols 1 0) 0 0 (fromRows 1 0)
    else fromBlocks (fromCols Aᵣ Bᵣ) 0 0
      (fromRows (fromBlocks Aₗ 0 0 (blockDiagonal' fun i => chainMatrix fun _ : Fin (sz i) => -(root i)))
        (fromCols Cₗ 0))

theorem weyrSplitPencil_reindex_nested {p q d : ℕ} {ι ο : Type}
    (sz : Fin d → ℕ) (root : Fin d → 𝕜)
    (Aᵣ : Matrix (Fin p) (Fin p) 𝕜) (Bᵣ : Matrix (Fin p) ι 𝕜)
    (Aₗ : Matrix (Fin q) (Fin q) 𝕜) (Cₗ : Matrix ο (Fin q) 𝕜) :
    weyrSplitPencil sz root Aᵣ Bᵣ Aₗ Cₗ =
      fun s => (weyrNestedPencil sz root Aᵣ Bᵣ Aₗ Cₗ s).submatrix
        (weyrSplitRowsEquiv sz) (weyrSplitColsEquiv sz) := by
  funext s
  ext ⟨i,x⟩ ⟨j,y⟩ : 1
  change blockDiagonal' (fun j => weyrSplitBlock sz root Aᵣ Bᵣ Aₗ Cₗ j s) ⟨i,x⟩ ⟨j,y⟩ =
    weyrNestedPencil sz root Aᵣ Bᵣ Aₗ Cₗ s (weyrSplitRowsEquiv sz ⟨i,x⟩) (weyrSplitColsEquiv sz ⟨j,y⟩)
  by_cases h : i = j
  · subst j
    rw [Matrix.blockDiagonal'_apply_eq]
    rcases i with _ | (_ | i)
    · change Fin p at x
      change Fin p ⊕ ι at y
      by_cases hs : s = 0 <;> simp [weyrSplitBlock, weyrNestedPencil, rightReachablePencil,
        weyrSplitRowsEquiv, weyrSplitColsEquiv, hs]
    · change Fin q ⊕ ο at x
      change Fin q at y
      rcases x with x | x <;> by_cases hs : s = 0 <;>
        simp [weyrSplitBlock, weyrNestedPencil, leftReachablePencil, weyrSplitRowsEquiv,
          weyrSplitColsEquiv, Matrix.one_apply, hs]
    · change Fin (sz i) at x y
      by_cases hs : s = 0 <;>
        simp [weyrSplitBlock, weyrNestedPencil, rootJordanPencil, identityFirstPencil, weyrSplitRowsEquiv,
          weyrSplitColsEquiv, Matrix.one_apply, Matrix.blockDiagonal'_apply_eq, Sigma.mk.injEq, hs]
  · rw [Matrix.blockDiagonal'_apply_ne _ _ _ h]
    rcases i with _ | (_ | i) <;> rcases j with _ | (_ | j)
    all_goals try contradiction
    all_goals try (change Fin q ⊕ ο at x; rcases x with x | x)
    all_goals try (change Fin p at x)
    all_goals try (change Fin p ⊕ ι at y)
    all_goals try (change Fin q at y)
    all_goals try (change Fin (sz i) at x)
    all_goals try (change Fin (sz j) at y)
    all_goals by_cases hs : s = 0
    all_goals
      simp [weyrNestedPencil, weyrSplitRowsEquiv, weyrSplitColsEquiv, Matrix.one_apply,
        Sigma.mk.injEq, hs] at h ⊢
    all_goals try simp [Matrix.blockDiagonal'_apply_ne _ _ _ h, h]

/-- The Weyr bound applies in the strict split's nested matrix coordinates. -/
theorem weyr_bound_of_reachable_nested_split {a b p q d defect k : ℕ} {ι ο : Type}
    [Fintype ι] [Fintype ο] [DecidableEq ι] [DecidableEq ο] [DecidableEq 𝕜]
    (sz : Fin d → ℕ) (root : Fin d → 𝕜) (hpos : ∀ j, 0 < sz j)
    (Aᵣ : Matrix (Fin p) (Fin p) 𝕜) (Bᵣ : Matrix (Fin p) ι 𝕜)
    (Aₗ : Matrix (Fin q) (Fin q) 𝕜) (Cₗ : Matrix ο (Fin q) 𝕜)
    (hR : reachableStates Aᵣ.toLin' Bᵣ.toLin' = ⊤)
    (hL : reachableStates Aₗᵀ.toLin' Cₗᵀ.toLin' = ⊤)
    (hb : b ≤ a*b) (hdef : defect ≤ a*b) (hsize : p+q+(∑ i, sz i) = a*b-defect)
    (Q : BinaryPolynomial 𝕜)
    (hQ : PencilDivisor a b Q (weyrNestedPencil sz root Aᵣ Bᵣ Aₗ Cₗ))
    (x : 𝕜) (hx : (Polynomial.X-Polynomial.C x)^k ∣ affineBinary Q) :
    k * (b-defect) ≤ ∑ i, if x = root i then min (sz i) k else 0 := by
  apply weyr_bound_of_reachable_split sz root hpos Aᵣ Bᵣ Aₗ Cₗ hR hL hb hdef hsize Q _ x hx
  rw [weyrSplitPencil_reindex_nested]
  exact submatrix_pencilDivisor (weyrSplitRowsEquiv sz) (weyrSplitColsEquiv sz) hQ

end WeyrThreeWayReindex

end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

section RegularSourceCertificate

open Matrix Polynomial

/-- Convert the normalized regular membership theorem from standard numeric
coordinates to any finite index type. -/
theorem identityFirstPencil_mem_network_of_charpoly_and_aeval_fintype
    {n : Type*} [Fintype n] [DecidableEq n] {a b : ℕ}
    (T : Matrix n n ℂ) (q : ℂ[X]) (hq : q ≠ 0) (hdeg : q.natDegree = a)
    (hchar : T.charpoly = q ^ b) (ha : Polynomial.aeval T q = 0) :
    identityFirstPencil T ∈ network a b := by
  let e := Fintype.equivFin n
  let F := Matrix.reindexAlgEquiv ℂ ℂ e
  have hc : (F T).charpoly = q^b := (Matrix.charpoly_reindex e T).trans hchar
  have hA : Polynomial.aeval (F T) q = 0 := by
    rw [Polynomial.aeval_algHom_apply F, ha, map_zero]
  have H := identityFirstPencil_mem_network_of_charpoly_and_aeval (F T) q hq hdeg hc hA
  have he : (fun s => (identityFirstPencil (F T) s).submatrix e e) = identityFirstPencil T := by
    funext s
    by_cases hs : s = 0
    · simp [identityFirstPencil, hs, Matrix.submatrix_one_equiv]
    · simp only [identityFirstPencil, hs, if_false]
      ext i j : 1
      change T (e.symm (e i)) (e.symm (e j)) = T i j
      simp
  rw [← he]
  exact submatrix_mem_network e e H

/-- Product of the scalar root factors assigned to a block. -/
noncomputable def regularSourceFactor {d : ℕ} (roots : Fin d → ℂ) (exponent : Fin d → ℕ) :
    ℂ[X] := ∏ j, (X - C (roots j)) ^ exponent j

theorem regularSourceFactor_monic {d : ℕ} (roots : Fin d → ℂ) (exponent : Fin d → ℕ) :
    (regularSourceFactor roots exponent).Monic := by
  apply Polynomial.monic_prod_of_monic
  exact fun j _ => (Polynomial.monic_X_sub_C (roots j)).pow (exponent j)

theorem regularSourceFactor_natDegree {d : ℕ} (roots : Fin d → ℂ) (exponent : Fin d → ℕ) :
    (regularSourceFactor roots exponent).natDegree = ∑ j, exponent j := by
  unfold regularSourceFactor
  rw [Polynomial.natDegree_prod_of_monic Finset.univ _ (fun j _ => (Polynomial.monic_X_sub_C (roots j)).pow _)]
  simp [Polynomial.natDegree_pow]

/-- If the root factors in each block divide one common polynomial and their
total multiplicities are exactly the required b copies, the assembled constant-
identity pencil is in the triangle tensor network. The root counts also certify
the full critical size. -/
theorem regularSource_blockDiagonal_mem_network {a b d : ℕ} {t : Type*} [Fintype t] [DecidableEq t]
    (roots : Fin d → ℂ) (multiplicity : Fin d → ℕ)
    (q : ℂ[X]) (hq : q.Monic) (hdeg : q.natDegree = a)
    (hfactor : q = regularSourceFactor roots multiplicity)
    (sz : t → ℕ) (exponent : t → Fin d → ℕ)
    (hcap : ∀ i j, exponent i j ≤ multiplicity j)
    (htotal : ∀ j, ∑ i, exponent i j = b * multiplicity j)
    (T : ∀ i : t, Matrix (Fin (sz i)) (Fin (sz i)) ℂ)
    (hchar : ∀ i, (T i).charpoly = regularSourceFactor roots (exponent i))
    (han : ∀ i, Polynomial.aeval (T i) (regularSourceFactor roots (exponent i)) = 0) :
    (∑ i, sz i = a*b) ∧ identityFirstPencil (blockDiagonal' T) ∈ network a b := by
  let f (i : t) := regularSourceFactor roots (exponent i)
  have hprod : (∏ i, f i) = q^b := by
    calc
      (∏ i, f i) = ∏ j, ∏ i, (X - C (roots j)) ^ exponent i j := Finset.prod_comm
      _ = ∏ j, ((X - C (roots j)) ^ multiplicity j)^b := by
        apply Finset.prod_congr rfl
        intro j _
        rw [Finset.prod_pow_eq_pow_sum, htotal, Nat.mul_comm b, pow_mul]
      _ = q^b := by rw [Finset.prod_pow, hfactor]; rfl
  have hdvd (i : t) : f i ∣ q := by
    rw [hfactor]
    exact Finset.prod_dvd_prod_of_dvd _ _ fun j _ => pow_dvd_pow _ (hcap i j)
  have ha' (i : t) : Polynomial.aeval (T i) q = 0 := by
    obtain ⟨g,hg⟩ := hdvd i
    rw [hg, map_mul, han i, zero_mul]
  have hc : (blockDiagonal' T).charpoly = q^b := by
    rw [charpoly_blockDiagonal'_eq]
    simpa only [hchar] using hprod
  have ha : Polynomial.aeval (blockDiagonal' T) q = 0 := by
    rw [aeval_blockDiagonal'_eq]
    have hZ : (fun i => Polynomial.aeval (T i) q) =
        (0 : ∀ i : t, Matrix (Fin (sz i)) (Fin (sz i)) ℂ) := funext ha'
    rw [hZ, Matrix.blockDiagonal'_zero]
  have hsize := congrArg Polynomial.natDegree hc
  rw [Matrix.charpoly_natDegree_eq_dim, Polynomial.natDegree_pow, hdeg] at hsize
  refine ⟨by simpa [Fintype.card_sigma, Nat.mul_comm] using hsize, ?_⟩
  exact identityFirstPencil_mem_network_of_charpoly_and_aeval_fintype _ q hq.ne_zero hdeg hc ha

/-- The same certificate with the common annihilator formed from the prescribed
roots and multiplicities. -/
theorem regularSource_blockDiagonal_mem_network_of_roots {a b d : ℕ} {t : Type*} [Fintype t] [DecidableEq t]
    (roots : Fin d → ℂ) (multiplicity : Fin d → ℕ) (hdeg : ∑ j, multiplicity j = a)
    (sz : t → ℕ) (exponent : t → Fin d → ℕ)
    (hcap : ∀ i j, exponent i j ≤ multiplicity j)
    (htotal : ∀ j, ∑ i, exponent i j = b * multiplicity j)
    (T : ∀ i : t, Matrix (Fin (sz i)) (Fin (sz i)) ℂ)
    (hchar : ∀ i, (T i).charpoly = regularSourceFactor roots (exponent i))
    (han : ∀ i, Polynomial.aeval (T i) (regularSourceFactor roots (exponent i)) = 0) :
    (∑ i, sz i = a*b) ∧ identityFirstPencil (blockDiagonal' T) ∈ network a b := by
  apply regularSource_blockDiagonal_mem_network roots multiplicity
    (regularSourceFactor roots multiplicity) (regularSourceFactor_monic _ _) _ rfl
    sz exponent hcap htotal T hchar han
  exact (regularSourceFactor_natDegree _ _).trans hdeg

end RegularSourceCertificate

end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

section RootJordanSource

open Matrix Polynomial

variable {𝕜 : Type*} [Field 𝕜]

/-- The eigenvalue of the second slice of the Jordan pencil with affine root x
is -x. -/
theorem rootJordanPencil_slice_one_charpoly (n : ℕ) (x : 𝕜) :
    (rootJordanPencil n x 1).charpoly = (X - C (-x)) ^ n := by
  rw [show rootJordanPencil n x 1 = chainMatrix (fun _ : Fin n => -x) by
    simp [rootJordanPencil, identityFirstPencil]]
  rw [chainMatrix_charpoly]
  simp

theorem rootJordanPencil_slice_one_aeval (n : ℕ) (x : 𝕜) :
    Polynomial.aeval (rootJordanPencil n x 1) ((X - C (-x)) ^ n) = 0 := by
  rw [← rootJordanPencil_slice_one_charpoly]
  exact Matrix.aeval_self_charpoly _

end RootJordanSource

end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

section JordanTransport

open Matrix HefferonLinAlg

variable {p q d : ℕ} {ι ο : Type} [Fintype ι] [Fintype ο]

/-- Put the regular summand of a three-way split into Jordan coordinates by
constant invertible row and column changes. The two singular summands retain
their matrices, and the same binary divisor works in the new coordinates. -/
theorem nested_three_way_chart_jordan {a b : ℕ}
    (Aᵣ : Matrix (Fin p) (Fin p) ℂ) (Bᵣ : Matrix (Fin p) ι ℂ)
    (Aₗ : Matrix (Fin q) (Fin q) ℂ) (Cₗ : Matrix ο (Fin q) ℂ) (D : Matrix (Fin d) (Fin d) ℂ)
    (T : Pencil (Fin p ⊕ ((Fin q ⊕ Fin d) ⊕ ο)) ((Fin p ⊕ ι) ⊕ (Fin q ⊕ Fin d)) ℂ)
    (hT0 : T 0 = fromBlocks (fromCols 1 0) 0 0 (fromRows 1 0))
    (hT1 : T 1 = fromBlocks (fromCols Aᵣ Bᵣ) 0 0 (fromRows (fromBlocks Aₗ 0 0 D) (fromCols Cₗ 0)))
    (W : BinaryPolynomial ℂ) (hDiv : PencilDivisor a b W T) :
    ∃ (k : ℕ) (sz : Fin k → ℕ) (root : Fin k → ℂ),
      (∀ j, 0 < sz j) ∧ (∑ j, sz j) = d ∧
      (weyrNestedPencil sz root Aᵣ Bᵣ Aₗ Cₗ ∈ network a b ↔ T ∈ network a b) ∧
      PencilDivisor a b W (weyrNestedPencil sz root Aᵣ Bᵣ Aₗ Cₗ) := by
  classical
  obtain ⟨k, sz, eig, hpos, e, V, hV, hconj⟩ := HefferonLinAlg.jordan_form_exists D
  let root (j : Fin k) := -eig j
  let J := blockDiagonal' (fun j => chainMatrix (fun _ : Fin (sz j) => -(root j)))
  let U₀ : Matrix (jordanIndex sz) (Fin d) ℂ := V⁻¹.submatrix e.symm (Equiv.refl _)
  let V₀ : Matrix (Fin d) (jordanIndex sz) ℂ := V.submatrix (Equiv.refl _) e.symm
  have hUV : U₀ * V₀ = 1 := by
    dsimp only [U₀, V₀]
    rw [submatrix_mul_equiv, Matrix.nonsing_inv_mul _ hV, Matrix.submatrix_one_equiv]
  have hVU : V₀ * U₀ = 1 := by
    dsimp only [U₀, V₀]
    rw [submatrix_mul_equiv, Matrix.mul_nonsing_inv _ hV, Matrix.submatrix_one_equiv]
  have hUDV : U₀ * D * V₀ = J := by
    change V⁻¹.submatrix e.symm (Equiv.refl _) * D.submatrix (Equiv.refl _) (Equiv.refl _) *
      V.submatrix (Equiv.refl _) e.symm = J
    rw [submatrix_mul_equiv, submatrix_mul_equiv, hconj]
    have hJ : jordanMatrix sz eig = J := by
      simp only [J, root, neg_neg]
      rfl
    rw [hJ]
    ext i j : 1
    simp [Matrix.reindex_apply, Matrix.submatrix]
  let L₀ : Matrix (Fin q ⊕ jordanIndex sz) (Fin q ⊕ Fin d) ℂ := fromBlocks 1 0 0 U₀
  let R₀ : Matrix (Fin q ⊕ Fin d) (Fin q ⊕ jordanIndex sz) ℂ := fromBlocks 1 0 0 V₀
  let L : Matrix (Fin p ⊕ ((Fin q ⊕ jordanIndex sz) ⊕ ο))
      (Fin p ⊕ ((Fin q ⊕ Fin d) ⊕ ο)) ℂ := fromBlocks 1 0 0 (fromBlocks L₀ 0 0 1)
  let L' : Matrix (Fin p ⊕ ((Fin q ⊕ Fin d) ⊕ ο))
      (Fin p ⊕ ((Fin q ⊕ jordanIndex sz) ⊕ ο)) ℂ := fromBlocks 1 0 0 (fromBlocks R₀ 0 0 1)
  let R : Matrix ((Fin p ⊕ ι) ⊕ (Fin q ⊕ Fin d)) ((Fin p ⊕ ι) ⊕ (Fin q ⊕ jordanIndex sz)) ℂ :=
    fromBlocks 1 0 0 R₀
  let R' : Matrix ((Fin p ⊕ ι) ⊕ (Fin q ⊕ jordanIndex sz)) ((Fin p ⊕ ι) ⊕ (Fin q ⊕ Fin d)) ℂ :=
    fromBlocks 1 0 0 L₀
  have hL : L' * L = 1 := by
    simp [L', L, L₀, R₀, fromBlocks_multiply, fromBlocks_one, hVU]
  have hR : R * R' = 1 := by
    simp [R, R', L₀, R₀, fromBlocks_multiply, fromBlocks_one, hVU]
  have hJp : sandwich L R T = weyrNestedPencil sz root Aᵣ Bᵣ Aₗ Cₗ := by
    funext s
    by_cases hs : s = 0
    · subst s
      simp [sandwich, weyrNestedPencil, hT0, L, R, L₀, R₀, fromBlocks_multiply,
        fromBlocks_mul_fromRows, fromBlocks_one, hUV]
    · have hs1 : s = 1 := by omega
      subst s
      simp [sandwich, weyrNestedPencil, hT1, L, R, L₀, R₀, fromBlocks_multiply,
        fromBlocks_mul_fromRows, fromCols_mul_fromBlocks, hUDV, J]
  have hBack : sandwich L' R' (sandwich L R T) = T := by
    funext s
    change L' * (L * T s * R) * R' = _
    calc
      _ = (L' * L) * T s * (R * R') := by simp only [Matrix.mul_assoc]
      _ = _ := by rw [hL, hR, Matrix.one_mul, Matrix.mul_one]
  have hSize : ∑ j, sz j = d := by
    simpa only [jordanIndex, Fintype.card_fin, Fintype.card_sigma] using (Fintype.card_congr e).symm
  refine ⟨k, sz, root, hpos, hSize, ?_, ?_⟩
  · rw [← hJp]
    exact ⟨fun h => hBack ▸ sandwich_mem_network L' R' h, sandwich_mem_network L R⟩
  · rw [← hJp]
    exact sandwich_pencilDivisor L R hDiv

/-- A singular square pencil carrying the simultaneous divisor test admits a
three-way chart with positive defect, normalized affine divisor degree, and a
regular summand already in Jordan form. -/
theorem exists_singular_jordan_three_way_chart {a b n : ℕ}
    (P : Pencil (Fin n) (Fin n) ℂ) (ha : 0 < a) (hP : HasBinaryDivisor a b P)
    (hSing : (binaryPencil P).det = 0) :
    ∃ (p q h k : ℕ) (sz : Fin k → ℕ) (root : Fin k → ℂ)
      (Aᵣ : Matrix (Fin p) (Fin p) ℂ) (Bᵣ : Matrix (Fin p) (Fin h) ℂ)
      (Aₗ : Matrix (Fin q) (Fin q) ℂ) (Cₗ : Matrix (Fin h) (Fin q) ℂ)
      (W : BinaryPolynomial ℂ),
      0 < h ∧ p + q + (∑ j, sz j) + h = n ∧ (∀ j, 0 < sz j) ∧
      reachableStates Aᵣ.toLin' Bᵣ.toLin' = ⊤ ∧ reachableStates Aₗᵀ.toLin' Cₗᵀ.toLin' = ⊤ ∧
      (weyrNestedPencil sz root Aᵣ Bᵣ Aₗ Cₗ ∈ network a b ↔ P ∈ network a b) ∧
      PencilDivisor a b W (weyrNestedPencil sz root Aᵣ Bᵣ Aₗ Cₗ) ∧
      W.IsHomogeneous a ∧ affineBinary W ≠ 0 ∧ (affineBinary W).natDegree = a := by
  obtain ⟨p, q, d, h, Aᵣ, Aₗ, D, Bᵣ, Cₗ, T, W, hSize, hT0, hT1, hRe, hOb, hNet,
    hDiv, hWh, hWne, hWd, hDefect⟩ := exists_witness_preserving_three_way_chart P ha hP
  obtain ⟨k, sz, root, hPos, hJordanSize, hJordanNet, hJordanDiv⟩ :=
    nested_three_way_chart_jordan Aᵣ Bᵣ Aₗ Cₗ D T hT0 hT1 W hDiv
  exact ⟨p, q, h, k, sz, root, Aᵣ, Bᵣ, Aₗ, Cₗ, W, hDefect hSing,
    hJordanSize.symm ▸ hSize, hPos, hRe, hOb, hJordanNet.trans hNet, hJordanDiv, hWh, hWne, hWd⟩

end JordanTransport

end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

section NestedFromOrbit

open Matrix

variable {𝕜 : Type*} [Field 𝕜]

private def nestedOrbitRows (p q j ο : Type) : p ⊕ ((q ⊕ j) ⊕ ο) ≃ (q ⊕ ο) ⊕ (p ⊕ j) where
  toFun
    | .inl x => .inr (.inl x)
    | .inr (.inl (.inl x)) => .inl (.inl x)
    | .inr (.inl (.inr x)) => .inr (.inr x)
    | .inr (.inr x) => .inl (.inr x)
  invFun
    | .inr (.inl x) => .inl x
    | .inl (.inl x) => .inr (.inl (.inl x))
    | .inr (.inr x) => .inr (.inl (.inr x))
    | .inl (.inr x) => .inr (.inr x)
  left_inv := by rintro (x | ((x | x) | x)) <;> rfl
  right_inv := by rintro ((x | x) | (x | x)) <;> rfl

private def nestedOrbitCols (p q j ι : Type) : (p ⊕ ι) ⊕ (q ⊕ j) ≃ q ⊕ ((p ⊕ ι) ⊕ j) where
  toFun
    | .inl x => .inr (.inl x)
    | .inr (.inl x) => .inl x
    | .inr (.inr x) => .inr (.inr x)
  invFun
    | .inr (.inl x) => .inl x
    | .inl x => .inr (.inl x)
    | .inr (.inr x) => .inr (.inr x)
  left_inv := by rintro (x | (x | x)) <;> rfl
  right_inv := by rintro (x | (x | x)) <;> rfl

private theorem shiftedChainFamily_first {d : ℕ} (sz : Fin d → ℕ) (root : Fin d → 𝕜) :
    shiftedChainFamily sz (fun i => -root i) 0 = 1 := by
  unfold shiftedChainFamily
  rw [familyBlockPencil_square]
  simp only [shiftedNilpotentChain, shearPencil, nilpotentChain]
  exact Matrix.blockDiagonal'_one

private theorem shiftedChainFamily_second {d : ℕ} (sz : Fin d → ℕ) (root : Fin d → 𝕜) :
    shiftedChainFamily sz (fun i => -root i) 1 =
      blockDiagonal' (fun j => chainMatrix (fun _ : Fin (sz j) => -root j)) := by
  unfold shiftedChainFamily
  rw [familyBlockPencil_square]
  apply congrArg Matrix.blockDiagonal'
  funext j
  ext i k : 1
  by_cases hi : i = k
  · subst k
    simp [shiftedNilpotentChain, shearPencil, nilpotentChain, chainShift, chainMatrix]
  · simp [shiftedNilpotentChain, shearPencil, nilpotentChain, chainShift, chainMatrix, hi]

/-- The nested Jordan chart is the orbit construction's direct sum after a
constant reordering of its row and column coordinates. -/
theorem nestedPencil_mem_network_of_directSum {a b p q d : ℕ} {ι ο : Type}
    [Fintype ι] [Fintype ο] (sz : Fin d → ℕ) (root : Fin d → 𝕜)
    (Aᵣ : Matrix (Fin p) (Fin p) 𝕜) (Bᵣ : Matrix (Fin p) ι 𝕜)
    (Aₗ : Matrix (Fin q) (Fin q) 𝕜) (Cₗ : Matrix ο (Fin q) 𝕜)
    (h : directSumPencil (leftReachablePencil Aₗ Cₗ)
      (directSumPencil (rightReachablePencil Aᵣ Bᵣ) (shiftedChainFamily sz (fun i => -root i))) ∈ network a b) :
    weyrNestedPencil sz root Aᵣ Bᵣ Aₗ Cₗ ∈ network a b := by
  let J := Σ i, Fin (sz i)
  let e := nestedOrbitRows (Fin p) (Fin q) J ο
  let f := nestedOrbitCols (Fin p) (Fin q) J ι
  let S := directSumPencil (leftReachablePencil Aₗ Cₗ)
    (directSumPencil (rightReachablePencil Aᵣ Bᵣ) (shiftedChainFamily sz (fun i => -root i)))
  have he : (fun s => (S s).submatrix e f) = weyrNestedPencil sz root Aᵣ Bᵣ Aₗ Cₗ := by
    funext s
    by_cases hs : s = 0
    · subst s
      ext (i | ((i | i) | i)) ((j | j) | (j | j)) : 1 <;>
        simp [S, e, f, nestedOrbitRows, nestedOrbitCols, Matrix.submatrix_apply, Matrix.one_apply,
          directSumPencil, leftReachablePencil, rightReachablePencil, weyrNestedPencil, shiftedChainFamily_first]
    · have hs1 : s = 1 := by omega
      subst s
      ext (i | ((i | i) | i)) ((j | j) | (j | j)) : 1 <;>
        simp [S, e, f, nestedOrbitRows, nestedOrbitCols, Matrix.submatrix_apply, directSumPencil,
          leftReachablePencil, rightReachablePencil, weyrNestedPencil, shiftedChainFamily_second]
  rw [← he]
  exact submatrix_mem_network e f h

end NestedFromOrbit

end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

open Matrix

private theorem shiftedNilpotentChain_eq_rootJordanPencil (n : ℕ) (z : ℂ) :
    shiftedNilpotentChain (-z) n = rootJordanPencil n z := by
  funext s
  by_cases hs : s = 0
  · simp [shiftedNilpotentChain, shearPencil, nilpotentChain, rootJordanPencil, identityFirstPencil, hs]
  · ext i j : 1
    simp only [shiftedNilpotentChain, shearPencil, nilpotentChain, rootJordanPencil,
      identityFirstPencil, if_neg hs, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul,
      chainMatrix, chainShift, Matrix.of_apply]
    by_cases he : i = j
    · subst j
      simp
    · simp [he]

private theorem familyBlockPencil_identity {I : Type*} [DecidableEq I] {ι : I → Type*}
    [∀ i, DecidableEq (ι i)] (A : ∀ t, Matrix (ι t) (ι t) ℂ) :
    familyBlockPencil (fun t => identityFirstPencil (A t)) = identityFirstPencil (blockDiagonal' A) := by
  rw [familyBlockPencil_square]
  funext s
  by_cases hs : s = 0 <;> simp [identityFirstPencil, hs]
  exact Matrix.blockDiagonal'_one

private theorem reindexedOrbitClosure_assoc {i j k l m n : Type*}
    [Fintype i] [Fintype j] [Fintype k] [Fintype l] [Fintype m] [Fintype n]
    [DecidableEq i] [DecidableEq j] [DecidableEq k] [DecidableEq l] [DecidableEq m] [DecidableEq n]
    (P : Pencil i j ℂ) (Q : Pencil k l ℂ) (S : Pencil m n ℂ) :
    ReindexedOrbitClosure (directSumPencil P (directSumPencil Q S)) (directSumPencil (directSumPencil P Q) S) := by
  have H := reindexedOrbitClosure_unreindex (Equiv.sumAssoc i k m) (Equiv.sumAssoc j l n)
    (directSumPencil P (directSumPencil Q S))
  have hE : reindexPencil (Equiv.sumAssoc i k m) (Equiv.sumAssoc j l n)
      (directSumPencil P (directSumPencil Q S)) = directSumPencil (directSumPencil P Q) S := by
    funext s
    ext a b : 1
    rcases a with (a|a)|a <;> rcases b with (b|b)|b <;> rfl
  rwa [hE] at H

private noncomputable def matchSpectralRoot {n d : ℕ} (roots : Fin d → ℂ) (z : Fin n → ℂ) (i : Fin n) : Option (Fin d) := by
  classical
  exact if h : ∃ p, roots p = z i then some (Classical.choose h) else none

private theorem matchSpectralRoot_eq_some {n d : ℕ} (roots : Fin d → ℂ) (hroot : Function.Injective roots)
    (z : Fin n → ℂ) (i : Fin n) (p : Fin d) : matchSpectralRoot roots z i = some p ↔ roots p = z i := by
  classical
  unfold matchSpectralRoot
  split_ifs with h
  · simp only [Option.some.injEq]
    exact ⟨fun e => e ▸ Classical.choose_spec h, fun e => hroot ((Classical.choose_spec h).trans e.symm)⟩
  · simp only [false_iff]
    exact fun e => h ⟨p,e⟩

set_option maxHeartbeats 12000000 in
/-- A left block, right block, and regular Jordan family belong to the prescribed
network when the root multiplicity inequalities hold. -/
theorem singular_split_mem_network_of_weyr {a b p q n h d : ℕ} (hh : 0 < h)
    (R : Pencil (Fin p) (Fin p ⊕ Fin h) ℂ) (L : Pencil (Fin q ⊕ Fin h) (Fin q) ℂ)
    (len : Fin n → ℕ) (z : Fin n → ℂ) (roots : Fin d → ℂ) (hinj : Function.Injective roots) (k : Fin d → ℕ)
    (hks : ∑ j, k j = a) (hsize : p+q+(∑ i, len i)+h = a*b)
    (hw : ∀ j, k j * (b-h) ≤ ∑ i, if roots j = z i then min (len i) (k j) else 0) :
    directSumPencil L (directSumPencil R (shiftedChainFamily len fun i => -z i)) ∈ network a b := by
  classical
  obtain ⟨h, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hh)
  let root := matchSpectralRoot roots z
  have hroot (i : Fin n) (j : Fin d) : root i = some j ↔ roots j = z i := matchSpectralRoot_eq_some roots hinj z i j
  obtain ⟨trim, deficit, htl, htk, htn, hcount, hdcap⟩ :=
    exists_jordan_trim k len root (by simpa only [hroot] using hw)
  let cut (i : Fin n) := len i - trim i
  let E := ∑ i, cut i
  have hcut (i : Fin n) : cut i ≤ len i := Nat.sub_le _ _
  have hlen (i : Fin n) : len i-cut i = trim i := by dsimp [cut]; have := htl i; omega
  have hE : E + (∑ i, trim i) = ∑ i, len i := by
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => Nat.sub_add_cancel (htl i)
  have hsumtrim : (∑ j, ∑ i, if root i = some j then trim i else 0) = ∑ i, trim i := by
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i _
    cases hri : root i with
    | none => simp [hri, htn i hri]
    | some j => simp [hri]
  have hsumdef : (∑ j, deficit j) = q+(p+E)+(h+1) := by
    have H : (∑ j, ((∑ i, if root i = some j then trim i else 0) + deficit j)) = ∑ j, b*k j :=
      Finset.sum_congr rfl fun j _ => hcount j
    rw [Finset.sum_add_distrib, hsumtrim, ← Finset.mul_sum, hks, Nat.mul_comm b] at H
    omega
  obtain ⟨X,hXtot,hXcap,hXrow⟩ := exists_balanced_cyclic_allocation hh deficit k hdcap
  obtain ⟨u,v,hu,hv,hubal,hvbal,hpair⟩ := exists_paired_balanced_lengths hh q (p+E)
  obtain ⟨_,w,_,hwsize,_,hwbal,_⟩ := exists_paired_balanced_lengths hh 0 p
  let eig (j : Fin d) := -roots j
  let f (t : Fin (h+1)) := regularSourceFactor eig (X t)
  have hf (t : Fin (h+1)) : (f t).Monic := regularSourceFactor_monic _ _
  have hfd (t : Fin (h+1)) : (f t).natDegree = u t+v t+1 := by
    rw [regularSourceFactor_natDegree, hXrow, hsumdef, hpair]
  let actualLen : Fin (h+1) ⊕ Fin n → ℕ := Sum.elim (fun t => (f t).natDegree) trim
  let expo : (Fin (h+1) ⊕ Fin n) → Fin d → ℕ := Sum.elim X (fun i j => if root i = some j then trim i else 0)
  let A : (t : Fin (h+1) ⊕ Fin n) → Matrix (Fin (actualLen t)) (Fin (actualLen t)) ℂ
    | .inl t => monicCompanion (f t) (hf t)
    | .inr i => chainMatrix fun _ => -z i
  have hcap (t : Fin (h+1) ⊕ Fin n) (j : Fin d) : expo t j ≤ k j := by
    rcases t with t|i
    · exact hXcap t j
    · change (if root i = some j then trim i else 0) ≤ k j
      split_ifs with H
      · exact htk i j H
      · omega
  have ht (j : Fin d) : ∑ t, expo t j = b*k j := by
    rw [Fintype.sum_sum_type]
    change (∑ t, X t j) + (∑ i, if root i = some j then trim i else 0) = _
    rw [hXtot, add_comm, hcount]
  have hc (t : Fin (h+1) ⊕ Fin n) : (A t).charpoly = regularSourceFactor eig (expo t) := by
    rcases t with t|i
    · exact monicCompanion_charpoly (f t) (hf t)
    · change (chainMatrix fun _ : Fin (trim i) => -z i).charpoly =
        regularSourceFactor eig (fun j => if root i = some j then trim i else 0)
      rw [chainMatrix_charpoly]
      classical
      cases hri : root i with
      | none => simp [hri, htn i hri, regularSourceFactor]
      | some j =>
        have hr := (hroot i j).mp hri
        simp [regularSourceFactor, hri, ← hr, eig, Finset.prod_ite_eq]
  have ha (t : Fin (h+1) ⊕ Fin n) : Polynomial.aeval (A t) (regularSourceFactor eig (expo t)) = 0 := by
    rw [← hc]
    exact Matrix.aeval_self_charpoly _
  have hsource := (regularSource_blockDiagonal_mem_network_of_roots eig k hks actualLen expo hcap ht A hc ha).2
  have hsource' : familyBlockPencil (fun t => identityFirstPencil (A t)) ∈ network a b := by
    simpa only [familyBlockPencil_identity] using hsource
  let J := shiftedChainFamily len (fun i => -z i)
  let Jt := shiftedChainFamily trim (fun i => -z i)
  let moveTo (size : Fin n → ℕ) := ReindexedOrbitClosure (directSumPencil (controlRightChain (w 0)) J)
    (directSumPencil (controlRightChain (w 0+E)) (shiftedChainFamily size fun i => -z i))
  have hmove : moveTo (fun i => len i-cut i) := shiftedFamily_trim_orbit_closure (w 0) len cut (fun i => -z i) hcut
  have hm : (fun i => len i-cut i) = trim := funext hlen
  have hmove' : moveTo trim := hm ▸ hmove
  have hright : ReindexedOrbitClosure (directSumPencil R J) (directSumPencil (sumControlRightChains v) Jt) :=
    right_pencil_and_regular_erosion R J Jt w v hwbal hvbal hwsize hv hmove'
  have hleft := balancedLeftChains_dominate u hubal L (by simp [hu]) (by simp [hu])
  have hboth := reindexedOrbitClosure_directSum_both hleft hright
  have hunassoc := reindexedOrbitClosure_assoc (transposePencil (sumControlRightChains u)) (sumControlRightChains v) Jt
  have hpairing := reindexedOrbitClosure_directSum Jt (pairedChains_mem_companionFamily_orbit u v f hf hfd)
  have hsplit := reindexedOrbitClosure_reindex (Equiv.sumSigmaDistrib (fun t => Fin (actualLen t))).symm
    (Equiv.sumSigmaDistrib (fun t => Fin (actualLen t))).symm (familyBlockPencil fun t => identityFirstPencil (A t))
  rw [reindex_familyBlockPencil_sumIndex] at hsplit
  have hj : Jt = familyBlockPencil (fun t : Fin n => identityFirstPencil (A (.inr t))) := by
    unfold Jt shiftedChainFamily
    congr 1
    funext i
    exact shiftedNilpotentChain_eq_rootJordanPencil (trim i) (z i)
  rw [← hj] at hsplit
  exact reindexedOrbitClosure_mem_network (reindexedOrbitClosure_trans hboth
    (reindexedOrbitClosure_trans hunassoc (reindexedOrbitClosure_trans hpairing hsplit))) hsource'

end TriangleTensorNetwork

end

section

namespace TriangleTensorNetwork

open Matrix

/-- The stated simultaneous divisor criterion suffices on singular critical pencils. -/
theorem critical_singular_divisor_mem_network {a b : ℕ} (ha : 0 < a) (hb : 0 < b)
    (P : Pencil (Fin (a*b)) (Fin (a*b)) ℂ) (hsing : (binaryPencil P).det = 0)
    (hdiv : HasBinaryDivisor a b P) : P ∈ network a b := by
  classical
  obtain ⟨p, q, h, n, len, z, Aᵣ, Bᵣ, Aₗ, Cₗ, W, hh, hsize, hlen, hR, hL,
    hnet, hD, _, hWne, hWdeg⟩ := exists_singular_jordan_three_way_chart P ha hdiv hsing
  obtain ⟨F, d, roots, k, _, _, _, hinj, _, hsum, hpow⟩ := exists_monic_root_factor_fin (affineBinary W) hWne
  have hsize' : p+q+(∑ i, len i) = a*b-h := by omega
  have hb' : b ≤ a*b := by simpa using Nat.mul_le_mul_right b (Nat.succ_le_of_lt ha)
  have hw (i : Fin d) : k i * (b-h) ≤ ∑ j, if roots i = z j then min (len j) (k i) else 0 :=
    weyr_bound_of_reachable_nested_split len z hlen Aᵣ Bᵣ Aₗ Cₗ hR hL hb' (by omega) hsize' W hD
      (roots i) (hpow i).2
  have hsource := singular_split_mem_network_of_weyr hh (rightReachablePencil Aᵣ Bᵣ)
    (leftReachablePencil Aₗ Cₗ) len z roots hinj k (hsum.trans hWdeg) hsize hw
  exact hnet.mp (nestedPencil_mem_network_of_directSum len z Aᵣ Bᵣ Aₗ Cₗ hsource)

/-- The exact divisor criterion, including all singular and regular critical pencils. -/
theorem critical_network_iff_binary_divisor {a b : ℕ} (ha : 0 < a) (hb : 0 < b)
    (P : Pencil (Fin (a*b)) (Fin (a*b)) ℂ) : P ∈ network a b ↔ HasBinaryDivisor a b P := by
  constructor
  · exact network_hasBinaryDivisor ha
  · intro h
    by_cases hsing : (binaryPencil P).det = 0
    · exact critical_singular_divisor_mem_network ha hb P hsing h
    · exact critical_regular_divisor_mem_network ha hb P hsing h

section FullCriterion

variable {u v : Type*} [Fintype u] [Fintype v]

/-- The divisor condition and the two flattening ranks characterize the complex
triangle tensor network with both outer bonds equal and a two-dimensional slice. -/
theorem network_iff_flattening_ranks_and_binary_divisor {a b : ℕ} (ha : 0 < a) (hb : 0 < b)
    (P : Pencil u v ℂ) : P ∈ network a b ↔
      (horizontal P).rank ≤ a*b ∧ (vertical P).rank ≤ a*b ∧ HasBinaryDivisor a b P :=
  network_iff_of_critical_iff (critical_network_iff_binary_divisor ha hb) P

/-- The flattening minors and the explicit degree-cutoff Macaulay minors define
the network set-theoretically in all positive block sizes. -/
theorem network_iff_exact_equations {a b : ℕ} (ha : 0 < a) (hb : 0 < b)
    (P : Pencil u v ℂ) : P ∈ network a b ↔
      (∀ (r : Fin (a*b + 1) → u) (c : Fin (a*b + 1) → Fin 2 × v),
        MvPolynomial.eval (coordinates P) (horizontalEquation r c) = 0) ∧
      (∀ (r : Fin (a*b + 1) → Fin 2 × u) (c : Fin (a*b + 1) → v),
        MvPolynomial.eval (coordinates P) (verticalEquation r c) = 0) ∧
      (∀ r c, MvPolynomial.eval (coordinates P)
        (macaulayEquation (divisorEquationDegree a b) (divisorEliminationDegree a b) (divisorEquation a b) r c) = 0) := by
  constructor
  · exact network_satisfies_exact_equations ha hb
  · rintro ⟨hh, hv, hm⟩
    apply (network_iff_flattening_ranks_and_binary_divisor ha hb P).mpr
    exact ⟨(rank_le_iff_all_minors_eq_zero _ _).mpr (fun r c => (eval_horizontalEquation r c P).symm.trans (hh r c)),
      (rank_le_iff_all_minors_eq_zero _ _).mpr (fun r c => (eval_verticalEquation r c P).symm.trans (hv r c)),
      (hasBinaryDivisor_iff_exact_macaulay_equations ha hb P).mpr hm⟩

end FullCriterion

end TriangleTensorNetwork

end
