import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
import Mathlib.Tactic

/-!
# Principal ranks of alternating matrices

These are characteristic-independent ingredients for the mixed skew-symmetric
rank method of Geelen and Iwata. The zero diagonal is an explicit hypothesis
to include characteristic two.
-/

open Finset Function Matrix Module

namespace MatchingRank

variable {F : Type*} [Field F] {n m : Type*} [Fintype m]

/-- A spanning independent family of columns of a skew-symmetric matrix restricts
to an independent family on the same row indices. -/
theorem independent_principal_cols_of_skew
    (A : Matrix n n F) (hs : ∀ i j, A i j = -A j i) (f : m → n)
    (hspan : Submodule.span F (Set.range (A.col ∘ f)) =
      Submodule.span F (Set.range A.col))
    (hind : LinearIndependent F (A.col ∘ f)) :
    LinearIndependent F (A.submatrix f f).col := by
  classical
  rw [Fintype.linearIndependent_iff] at hind ⊢
  intro c hc
  let ell : (n → F) →ₗ[F] F := ∑ i, c i • LinearMap.proj (f i)
  have heval (x : n → F) : ell x = ∑ i, c i * x (f i) := by simp [ell]
  have hsk (j : n) :
      ell (A.col j) = -(∑ i, c i * A j (f i)) := by
    rw [heval, ← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro i _
    rw [← mul_neg]
    exact congrArg (c i * ·) (hs (f i) j)
  have hzero (j : m) : ell (A.col (f j)) = 0 := by
    have hcj := congrArg (fun x : m → F => x j) hc
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at hcj
    rw [hsk, show (∑ i, c i * A (f j) (f i)) = 0 from hcj, neg_zero]
  have hspan0 : Submodule.span F (Set.range A.col) ≤ LinearMap.ker ell := by
    rw [← hspan]
    apply Submodule.span_le.mpr
    rintro _ ⟨j, rfl⟩
    exact hzero j
  apply hind c
  funext j
  have hj : ell (A.col j) = 0 := hspan0 (Submodule.subset_span ⟨j, rfl⟩)
  rw [hsk, neg_eq_zero] at hj
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply]
  exact hj

/-- The rank of a skew-symmetric matrix is attained by a principal square submatrix.
The statement does not require a characteristic restriction. -/
theorem exists_full_rank_principal_submatrix [Fintype n] (A : Matrix n n F)
    (hs : ∀ i j, A i j = -A j i) :
    ∃ f : Fin A.rank ↪ n, (A.submatrix f f).rank = A.rank := by
  classical
  obtain ⟨P, g, hg, hsp, hli⟩ := exists_linearIndependent' F A.col
  let : Fintype P := Fintype.ofInjective g hg
  have hcard : Fintype.card P = A.rank := by
    rw [Matrix.rank_eq_finrank_span_cols, ← hsp, finrank_span_eq_card hli]
  let e := (Fintype.equivFinOfCardEq hcard).symm
  let f : Fin A.rank ↪ n := e.toEmbedding.trans ⟨g, hg⟩
  have hfspan : Submodule.span F (Set.range (A.col ∘ f)) =
      Submodule.span F (Set.range A.col) := by
    have hset : Set.range (A.col ∘ f) = Set.range (A.col ∘ g) := by
      ext x
      constructor
      · rintro ⟨i, rfl⟩
        exact ⟨e i, rfl⟩
      · rintro ⟨i, rfl⟩
        obtain ⟨j, rfl⟩ := e.surjective i
        exact ⟨j, rfl⟩
    rwa [hset]
  have hflin : LinearIndependent F (A.col ∘ f) := hli.comp e e.injective
  have hc := independent_principal_cols_of_skew A hs f hfspan hflin
  have hr := LinearIndependent.rank_matrix (M := (A.submatrix f f)ᵀ) hc
  rw [Matrix.rank_transpose, Fintype.card_fin] at hr
  exact ⟨f, hr⟩

/-- The determinant of an odd alternating matrix vanishes over every commutative ring.
A universal matrix over an integer polynomial ring makes the result valid also at 2. -/
theorem det_alternating_eq_zero_of_odd {R : Type*} [CommRing R]
    {k : ℕ} (A : Matrix (Fin k) (Fin k) R) (hk : Odd k)
    (hdiag : ∀ i, A i i = 0) (hskew : ∀ i j, A i j = -A j i) : A.det = 0 := by
  let S := MvPolynomial (Fin k × Fin k) ℤ
  let B : Matrix (Fin k) (Fin k) S := Matrix.of fun i j =>
    if i < j then MvPolynomial.X (i, j)
    else if j < i then -MvPolynomial.X (j, i) else 0
  have hB : Bᵀ = -B := by
    apply Matrix.ext
    intro i j
    rcases lt_trichotomy i j with (h | rfl | h)
    · simp [B, h, not_lt_of_gt h]
    · simp [B]
    · simp [B, h, not_lt_of_gt h]
      exact (neg_neg _).symm
  have hdet : B.det = -B.det := by
    have heq := congrArg Matrix.det hB
    rwa [Matrix.det_transpose, Matrix.det_neg, Fintype.card_fin, hk.neg_one_pow, neg_one_mul]
      at heq
  have hBzero : B.det = 0 := by
    have hz : (2 : S) * B.det = 0 := calc
      _ = B.det + B.det := two_mul _
      _ = -B.det + B.det := congrArg (· + B.det) hdet
      _ = 0 := neg_add_cancel _
    exact (mul_eq_zero.mp hz).resolve_left (by exact_mod_cast (show (2 : ℤ) ≠ 0 by decide))
  let e : S →+* R := MvPolynomial.eval₂Hom (Int.castRingHom R) (fun ij => A ij.1 ij.2)
  have hmap : B.map e = A := by
    apply Matrix.ext
    intro i j
    rcases lt_trichotomy i j with (h | rfl | h)
    · change e (B i j) = A i j
      have hb : B i j = MvPolynomial.X (i, j) := if_pos h
      rw [hb]
      exact MvPolynomial.eval₂Hom_X' _ _ _
    · simp [B, e, hdiag]
    · change e (B i j) = A i j
      have hb : B i j = -MvPolynomial.X (j, i) := by simp [B, h, not_lt_of_gt h]
      rw [hb, map_neg, hskew i j]
      exact congrArg Neg.neg (MvPolynomial.eval₂Hom_X' _ _ _)
  rw [← hmap]
  change (e.mapMatrix B).det = 0
  rw [← e.map_det B, hBzero, map_zero]

/-- Every zero-diagonal skew-symmetric matrix has even rank, including in characteristic two. -/
theorem even_rank_of_alternating [Fintype n] (A : Matrix n n F) (hdiag : ∀ i, A i i = 0)
    (hskew : ∀ i j, A i j = -A j i) : Even A.rank := by
  classical
  by_contra h
  have hk := Nat.not_even_iff_odd.mp h
  obtain ⟨f, hr⟩ := exists_full_rank_principal_submatrix A hskew
  let B := A.submatrix f f
  have hB : B.det = 0 := det_alternating_eq_zero_of_odd B hk
    (fun i => hdiag (f i)) (fun i j => hskew (f i) (f j))
  have he := LinearMap.finrank_range_add_finrank_ker B.mulVecLin
  change B.rank + finrank F (LinearMap.ker B.mulVecLin) = finrank F (Fin A.rank → F) at he
  rw [Module.finrank_pi, Fintype.card_fin] at he
  change B.rank = A.rank at hr
  have hzero : finrank F (LinearMap.ker B.mulVecLin) = 0 := by omega
  have hker : LinearMap.ker B.mulVecLin = ⊥ := Submodule.finrank_eq_zero.mp hzero
  have hunit : IsUnit B := Matrix.mulVec_injective_iff_isUnit.mp (LinearMap.ker_eq_bot.mp hker)
  have hunitdet := (Matrix.isUnit_iff_isUnit_det B).mp hunit
  exact (isUnit_iff_ne_zero.mp hunitdet) hB

end MatchingRank
