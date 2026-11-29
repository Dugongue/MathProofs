import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Tactic

/-!
# Sharp examples for disjoint minors and diagonal rank completion

A directed path on the initial coordinates gives sharp examples for the rank bound from
MathOverflow 339713. All the statements below hold over every field.
-/

open Finset Function Matrix

namespace DiagonalRank

variable {F : Type*} [Field F] {N : ℕ}

/-- The adjacency matrix of the increasing path with edges
from i to i+1 for i<m, padded by zeros in dimension N. -/
def pathMatrix (F : Type*) [Field F] (N m : ℕ) : Matrix (Fin N) (Fin N) F :=
  Matrix.of fun i j => if (j : ℕ) = (i : ℕ) + 1 ∧ (j : ℕ) ≤ m then 1 else 0

/-- A submatrix on two selected sets of coordinate indices. -/
abbrev cut (A : Matrix (Fin N) (Fin N) F) (I J : Finset (Fin N)) :
    Matrix {i // i ∈ I} {j // j ∈ J} F :=
  A.submatrix Subtype.val Subtype.val

theorem path_rank_le (m : ℕ) : (pathMatrix F N m).rank ≤ m := by
  let S : Finset (Fin N) := univ.filter (fun i => (i : ℕ) < m)
  have hcard : S.card ≤ m := by
    let f : {i // i ∈ S} → Fin m := fun i =>
      ⟨i.val.val, (Finset.mem_filter.mp i.property).2⟩
    have hf : Injective f := by
      intro a b h
      apply Subtype.ext
      apply Fin.ext
      exact congrArg (fun x : Fin m => x.val) h
    simpa using Fintype.card_le_of_injective f hf
  apply le_trans ((pathMatrix F N m).rank_le_card_of_support_subset S ?_) hcard
  intro i hi
  by_contra hnot
  apply hi
  funext j
  have hm : m ≤ (i : ℕ) := by
    exact Nat.le_of_not_gt fun h => hnot (Finset.mem_filter.mpr ⟨mem_univ i, h⟩)
  change (if (j : ℕ) = (i : ℕ) + 1 ∧ (j : ℕ) ≤ m then (1 : F) else 0) = 0
  split <;> rename_i h
  · omega
  · rfl

theorem path_completed_rank_ge (m : ℕ) (hm : m < N) (d : Fin N → F) :
    m ≤ (pathMatrix F N m + Matrix.diagonal d).rank := by
  let f : Fin m → Fin N := fun i => ⟨i.val, i.isLt.trans hm⟩
  let g : Fin m → Fin N := fun j => ⟨j.val + 1, by omega⟩
  let B := pathMatrix F N m + Matrix.diagonal d
  have htri : (B.submatrix f g).IsLowerTriangular := by
    intro i j hij
    have hv : (i : ℕ) < (j : ℕ) := hij
    have hf : f i ≠ g j := by
      intro h
      have he := congrArg Fin.val h
      change (i : ℕ) = (j : ℕ) + 1 at he
      omega
    rw [Matrix.submatrix_apply, show B = pathMatrix F N m + Matrix.diagonal d from rfl,
      Matrix.add_apply, Matrix.diagonal_apply_ne _ hf, add_zero]
    change (if (j : ℕ) + 1 = (i : ℕ) + 1 ∧ (j : ℕ) + 1 ≤ m then (1 : F) else 0) = 0
    simp [ne_of_gt hv]
  have hdiag (i : Fin m) : (B.submatrix f g) i i = 1 := by
    have hf : f i ≠ g i := by
      intro h
      have he := congrArg Fin.val h
      change (i : ℕ) = (i : ℕ) + 1 at he
      omega
    rw [Matrix.submatrix_apply, show B = pathMatrix F N m + Matrix.diagonal d from rfl,
      Matrix.add_apply, Matrix.diagonal_apply_ne _ hf, add_zero]
    change (if (i : ℕ) + 1 = (i : ℕ) + 1 ∧ (i : ℕ) + 1 ≤ m then (1 : F) else 0) = 1
    simp [Nat.succ_le_of_lt i.isLt]
  have hdet : (B.submatrix f g).det ≠ 0 := by
    rw [Matrix.det_of_isLowerTriangular _ htri]
    simp only [hdiag, Finset.prod_const_one]
    exact one_ne_zero
  have hrank := Matrix.rank_submatrix_le B f g
  rw [Matrix.rank_of_det_ne_zero hdet, Fintype.card_fin] at hrank
  exact hrank

theorem path_cut_rank_le {m r : ℕ} (hm : m ≤ 2*r)
    (I J : Finset (Fin N)) (hIJ : Disjoint I J) :
    (cut (pathMatrix F N m) I J).rank ≤ r := by
  let X := cut (pathMatrix F N m) I J
  let IS : Finset {i : Fin N // i ∈ I} := univ.filter (fun i => i.val.val ≤ m)
  let JS : Finset {j : Fin N // j ∈ J} := univ.filter (fun j => j.val.val ≤ m)
  have hI : X.rank ≤ IS.card := by
    apply X.rank_le_card_of_support_subset IS
    intro i hi
    by_contra hnot
    apply hi
    funext j
    have hlt : m < i.val.val := by
      exact lt_of_not_ge fun h => hnot (Finset.mem_filter.mpr ⟨mem_univ i, h⟩)
    change (if j.val.val = i.val.val + 1 ∧ j.val.val ≤ m then (1 : F) else 0) = 0
    split <;> rename_i h
    · omega
    · rfl
  have hJ : X.rank ≤ JS.card := by
    rw [← Matrix.rank_transpose X]
    apply Xᵀ.rank_le_card_of_support_subset JS
    intro j hj
    by_contra hnot
    apply hj
    funext i
    have hlt : m < j.val.val := by
      exact lt_of_not_ge fun h => hnot (Finset.mem_filter.mpr ⟨mem_univ j, h⟩)
    change (if j.val.val = i.val.val + 1 ∧ j.val.val ≤ m then (1 : F) else 0) = 0
    simp [not_le_of_gt hlt]
  let f : {i // i ∈ IS} ⊕ {j // j ∈ JS} → Fin (m+1) :=
    Sum.elim
      (fun i => ⟨i.val.val.val, Nat.lt_succ_of_le (Finset.mem_filter.mp i.property).2⟩)
      (fun j => ⟨j.val.val.val, Nat.lt_succ_of_le (Finset.mem_filter.mp j.property).2⟩)
  have hf : Injective f := by
    intro x y h
    cases x with
    | inl i =>
      cases y with
      | inl j =>
        congr 1
        exact Subtype.ext (Subtype.ext (Fin.ext (congrArg (fun x : Fin (m+1) => x.val) h)))
      | inr j =>
        have he : i.val.val = j.val.val := Fin.ext (congrArg (fun x : Fin (m+1) => x.val) h)
        exact (Finset.disjoint_left.mp hIJ i.val.property (he ▸ j.val.property)).elim
    | inr i =>
      cases y with
      | inl j =>
        have he : i.val.val = j.val.val := Fin.ext (congrArg (fun x : Fin (m+1) => x.val) h)
        exact (Finset.disjoint_left.mp hIJ (he ▸ j.val.property) i.val.property).elim
      | inr j =>
        congr 1
        exact Subtype.ext (Subtype.ext (Fin.ext (congrArg (fun x : Fin (m+1) => x.val) h)))
  have hsum : IS.card + JS.card ≤ m + 1 := by
    simpa using Fintype.card_le_of_injective f hf
  change X.rank ≤ r
  omega

theorem path_cut_rank_attained {m r : ℕ} (hN : 2*r ≤ N) (hm : 2*r-1 ≤ m)
    (hm' : m ≤ 2*r) :
    ∃ I J : Finset (Fin N), Disjoint I J ∧ (cut (pathMatrix F N m) I J).rank = r := by
  let f : Fin r → Fin N := fun i => ⟨2*i.val, by omega⟩
  let g : Fin r → Fin N := fun i => ⟨2*i.val+1, by omega⟩
  let I := univ.image f
  let J := univ.image g
  have hIJ : Disjoint I J := by
    rw [Finset.disjoint_left]
    intro x hxI hxJ
    obtain ⟨i, _, hi⟩ := mem_image.mp hxI
    obtain ⟨j, _, hj⟩ := mem_image.mp hxJ
    have he := congrArg Fin.val (hi.trans hj.symm)
    change 2*i.val = 2*j.val+1 at he
    omega
  refine ⟨I, J, hIJ, le_antisymm (path_cut_rank_le hm' I J hIJ) ?_⟩
  let fi : Fin r → {x // x ∈ I} := fun i => ⟨f i, mem_image.mpr ⟨i, mem_univ _, rfl⟩⟩
  let gj : Fin r → {x // x ∈ J} := fun i => ⟨g i, mem_image.mpr ⟨i, mem_univ _, rfl⟩⟩
  have hid : (cut (pathMatrix F N m) I J).submatrix fi gj = 1 := by
    ext i j
    by_cases h : i = j
    · subst j
      rw [Matrix.one_apply_eq]
      change (if 2*i.val+1 = 2*i.val+1 ∧ 2*i.val+1 ≤ m then (1 : F) else 0) = 1
      have hl := i.isLt
      simp [show 2*i.val+1 ≤ m by omega]
    · rw [Matrix.one_apply_ne h]
      change (if 2*j.val+1 = 2*i.val+1 ∧ 2*j.val+1 ≤ m then (1 : F) else 0) = 0
      have hne : ¬ 2*j.val+1 = 2*i.val+1 := by
        intro he
        apply h
        exact Fin.ext (by omega)
      exact if_neg (fun h' => hne h'.1)
  have hle := Matrix.rank_submatrix_le (cut (pathMatrix F N m) I J) fi gj
  rw [hid, Matrix.rank_one, Fintype.card_fin] at hle
  exact hle

/-- For every possible disjoint rank r, there is an N-dimensional matrix with exactly that
disjoint rank whose least diagonal-completion rank is min (N-1) (2*r). -/
theorem sharp_diagonal_completion (F : Type*) [Field F] (N r : ℕ)
    (hN : 0 < N) (hr : 2*r ≤ N) :
    ∃ A : Matrix (Fin N) (Fin N) F,
      (∀ I J : Finset (Fin N), Disjoint I J → (cut A I J).rank ≤ r) ∧
      (∃ I J : Finset (Fin N), Disjoint I J ∧ (cut A I J).rank = r) ∧
      (∀ d : Fin N → F, min (N-1) (2*r) ≤ (A + Matrix.diagonal d).rank) ∧
      (∃ d : Fin N → F, (A + Matrix.diagonal d).rank = min (N-1) (2*r)) := by
  let m := min (N-1) (2*r)
  have hmN : m < N := lt_of_le_of_lt (min_le_left ..) (by omega)
  have hmr : m ≤ 2*r := min_le_right ..
  have hlow : 2*r-1 ≤ m := le_min (by omega) (by omega)
  refine ⟨pathMatrix F N m, path_cut_rank_le hmr, path_cut_rank_attained hr hlow hmr,
    path_completed_rank_ge m hmN, 0, le_antisymm ?_ (path_completed_rank_ge m hmN 0)⟩
  change (pathMatrix F N m + diagonal (fun _ => 0)).rank ≤ m
  rw [Matrix.diagonal_zero, add_zero]
  exact path_rank_le m

end DiagonalRank
