import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Determinant
import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.RingTheory.Nullstellensatz

/-!
The equal-outer-bond, two-slice triangle tensor network.
The affine Zariski closure is defined by all polynomials vanishing on the exact
contractions. Both flattening equations are proved on that closure directly.
This file also proves divisibility for local transforms of repeated diagonal pencils
and the complete equation and membership tests for middle bond dimension one.
The higher-bond closure step and the effective Macaulay elimination degree bound
remain open in this file.
-/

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

private theorem middle_one_factors {a : ℕ} {P : Pencil u v 𝕜}
    (hh : (horizontal P).rank ≤ a) (hv : (vertical P).rank ≤ a) :
    ∃ (L : Matrix u (Fin a) 𝕜) (R : Matrix (Fin a) v 𝕜)
      (K : Pencil (Fin a) (Fin a) 𝕜), ∀ s, L * K s * R = P s := by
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
  exact ⟨L, Rtᵀ, K, H⟩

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
private theorem binaryPencil_factors {a : ℕ} (P : Pencil u v 𝕜)
    (L : Matrix u (Fin a) 𝕜) (R : Matrix (Fin a) v 𝕜)
    (K : Pencil (Fin a) (Fin a) 𝕜) (hK : ∀ s, L * K s * R = P s) :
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

end TriangleTensorNetwork
