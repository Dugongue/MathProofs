import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Vandermonde

/-!
# Rank of finite damped power tables

The rank of a power table is the smaller of its width and the number of
distinct samples. The same formula applies after any map to a domain.
-/

namespace Mathproof.ArithmeticTensor

variable {R S ι : Type*} [CommRing R]

/-- The first n powers of each sample, starting at the constant column. -/
def powerTable (x : ι → R) (n : ℕ) : Matrix ι (Fin n) R :=
  Matrix.of fun i j => x i ^ (j : ℕ)

@[simp] theorem powerTable_apply (x : ι → R) (n : ℕ) (i : ι) (j : Fin n) :
    powerTable x n i j = x i ^ (j : ℕ) := rfl

/-- The rank counts distinct samples up to the number of columns. -/
theorem rank_powerTable [IsDomain R] [Finite ι] (x : ι → R) (n : ℕ) :
    (powerTable x n).rank = min n (Nat.card (Set.range x)) := by
  classical
  let _ : Fintype (Set.range x) := Fintype.ofFinite _
  let q := Fintype.card (Set.range x)
  let k := min n q
  let f : ι → Set.range x := fun i => ⟨x i, ⟨i, rfl⟩⟩
  let repr : Set.range x → ι := fun y => Classical.choose y.property
  have hrepr (y : Set.range x) : x (repr y) = y := Classical.choose_spec y.property
  have hq : Nat.card (Set.range x) = q := Nat.card_eq_fintype_card
  rw [hq]
  apply le_antisymm
  · refine le_min ?_ ?_
    · simpa only [Fintype.card_fin] using Matrix.rank_le_card_width (powerTable x n)
    · have htable : powerTable x n =
          (powerTable (Subtype.val : Set.range x → R) n).submatrix f id := rfl
      rw [htable]
      exact (Matrix.rank_submatrix_le _ _ _).trans (Matrix.rank_le_card_height _)
  · let c : Fin k → Fin n := fun i => ⟨i, i.isLt.trans_le (min_le_left n q)⟩
    let e : Set.range x ≃ Fin q := Fintype.equivFin _
    let y : Fin k → Set.range x := fun i => e.symm ⟨i, i.isLt.trans_le (min_le_right n q)⟩
    have hy : Function.Injective (fun i => (y i : R)) := by
      intro i j hij
      have h := e.symm.injective (Subtype.ext hij)
      exact Fin.ext (congrArg (fun t : Fin q => t.val) h)
    have hminor : (powerTable x n).submatrix (repr ∘ y) c =
        Matrix.vandermonde (fun i => (y i : R)) := by
      ext i j
      change x (repr (y i)) ^ (j : ℕ) = (y i : R) ^ (j : ℕ)
      rw [hrepr]
    have hminorRank := Matrix.rank_submatrix_le (powerTable x n) (repr ∘ y) c
    rw [hminor, Matrix.rank_of_det_ne_zero (Matrix.det_vandermonde_ne_zero_iff.mpr hy),
      Fintype.card_fin] at hminorRank
    exact hminorRank

/-- Reducing a damped power table amounts to reducing its damped samples. -/
theorem rank_map_damped_powerTable [CommRing S] [IsDomain S] [Finite ι]
    (φ : R →+* S) (u : R) (x : ι → R) (n : ℕ) :
    ((powerTable (fun i => u * x i) n).map φ).rank =
      min n (Nat.card (Set.range fun i => φ u * φ (x i))) := by
  have h : (powerTable (fun i => u * x i) n).map φ =
      powerTable (fun i => φ u * φ (x i)) n := by
    ext i j
    change φ ((u * x i) ^ (j : ℕ)) = (φ u * φ (x i)) ^ (j : ℕ)
    rw [map_pow, map_mul]
  rw [h, rank_powerTable]

/-- With a nonzero damping factor, rank after reduction counts distinct
reduced samples up to the width of the table. -/
theorem rank_map_damped_powerTable_of_nonzero [CommRing S] [IsDomain S] [Finite ι]
    (φ : R →+* S) (u : R) (x : ι → R) (n : ℕ) (hu : φ u ≠ 0) :
    ((powerTable (fun i => u * x i) n).map φ).rank =
      min n (Nat.card (Set.range (φ ∘ x))) := by
  rw [rank_map_damped_powerTable]
  let g : Set.range (φ ∘ x) → Set.range (fun i => φ u * φ (x i)) :=
    fun y => ⟨φ u * y, by
      obtain ⟨i, hi⟩ := y.property
      exact ⟨i, congrArg (φ u * ·) hi⟩⟩
  have hg : Function.Bijective g := by
    constructor
    · intro a b hab
      exact Subtype.ext (mul_left_cancel₀ hu (congrArg Subtype.val hab))
    · intro y
      obtain ⟨i, hi⟩ := y.property
      exact ⟨⟨φ (x i), ⟨i, rfl⟩⟩, Subtype.ext hi⟩
  rw [Nat.card_congr (Equiv.ofBijective g hg)]

/-- The damping factor contributes once for each pair of rows in the
Vandermonde determinant. -/
theorem det_damped_powerTable {n : ℕ} (u : R) (x : Fin n → R) :
    (powerTable (fun i => u * x i) n).det =
      u ^ (∑ i : Fin n, (Finset.Ioi i).card) *
        ∏ i : Fin n, ∏ j ∈ Finset.Ioi i, (x j - x i) := by
  classical
  change (Matrix.vandermonde (fun i => u * x i)).det = _
  rw [Matrix.det_vandermonde]
  simp_rw [← mul_sub, Finset.prod_mul_distrib, Finset.prod_const, Finset.prod_pow_eq_pow_sum]

end Mathproof.ArithmeticTensor

#print axioms Mathproof.ArithmeticTensor.rank_powerTable
#print axioms Mathproof.ArithmeticTensor.rank_map_damped_powerTable
#print axioms Mathproof.ArithmeticTensor.rank_map_damped_powerTable_of_nonzero
#print axioms Mathproof.ArithmeticTensor.det_damped_powerTable
