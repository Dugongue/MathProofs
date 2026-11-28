import Mathlib

/-!
# Chen's prime congruence at p = 2

Source: Deyi Chen, *Permanents and Kummer-like congruence*, Conjecture 2 at p = 2,
https://mathoverflow.net/questions/404768/permanents-and-kummer-like-congruence.
The indices of the cosine-sign matrix run from 1 through n.
-/

namespace ChenPrimeTwo

/-- The sign of a real number, with integer values. -/
noncomputable def signInt (x : ℝ) : ℤ := by
  classical
  exact if 0 < x then 1 else if x = 0 then 0 else -1

/-- The original cosine-sign matrix defining Chen's sequence. -/
noncomputable def cosineMatrix (n : ℕ) : Matrix (Fin n) (Fin n) ℤ :=
  fun i j => signInt (Real.cos (Real.pi * ((i.val : ℝ) + j.val + 2) / ((n : ℝ) + 1)))

/-- The permanent of the cosine-sign matrix of order n. -/
noncomputable def a (n : ℕ) : ℤ := (cosineMatrix n).permanent

/-- The same matrix with exact integer comparisons against the two sign changes. -/
def thresholdMatrix (n : ℕ) : Matrix (Fin n) (Fin n) ℤ :=
  fun i j =>
    let s := 2 * (i.val + j.val + 2)
    if s < n + 1 ∨ 3 * (n + 1) < s then 1
    else if s = n + 1 ∨ s = 3 * (n + 1) then 0 else -1

theorem comparisonForm (n : ℕ) : cosineMatrix n = thresholdMatrix n := by
  classical
  ext i j
  let d : ℝ := (n : ℝ) + 1
  let s : ℝ := 2 * ((i.val : ℝ) + j.val + 2)
  let x : ℝ := Real.pi * ((i.val : ℝ) + j.val + 2) / d
  have hd : 0 < d := by positivity
  have pi_pos := Real.pi_pos
  have hxd : x * d = Real.pi * s / 2 := by
    dsimp [x, s]
    rw [div_mul_cancel₀ _ hd.ne']
    ring
  have hi : (i.val : ℝ) < n := by exact_mod_cast i.isLt
  have hj : (j.val : ℝ) < n := by exact_mod_cast j.isLt
  have hs : s < 4 * d := by
    dsimp [s, d]
    linarith
  have hx0 : 0 ≤ x := by positivity
  have hx2 : x < 2 * Real.pi := by
    apply (mul_lt_mul_iff_left₀ hd).mp
    rw [hxd]
    nlinarith [mul_lt_mul_of_pos_left hs pi_pos]
  have lt1 : (2 * (i.val + j.val + 2) < n + 1) ↔ x < Real.pi / 2 := by
    have hl : (2 * (i.val + j.val + 2) < n + 1) ↔ s < d := by
      dsimp [s, d]
      exact_mod_cast (Iff.rfl : (2 * (i.val + j.val + 2) < n + 1) ↔ _)
    rw [hl]
    constructor
    · intro h
      apply (mul_lt_mul_iff_left₀ hd).mp
      rw [hxd]
      nlinarith [mul_lt_mul_of_pos_left h pi_pos]
    · intro h
      have H := mul_lt_mul_of_pos_right h hd
      rw [hxd] at H
      apply (mul_lt_mul_iff_right₀ pi_pos).mp
      nlinarith
  have gt3 : (3 * (n + 1) < 2 * (i.val + j.val + 2)) ↔ Real.pi + Real.pi / 2 < x := by
    have hl : (3 * (n + 1) < 2 * (i.val + j.val + 2)) ↔ 3 * d < s := by
      dsimp [s, d]
      exact_mod_cast (Iff.rfl : (3 * (n + 1) < 2 * (i.val + j.val + 2)) ↔ _)
    rw [hl]
    constructor
    · intro h
      apply (mul_lt_mul_iff_left₀ hd).mp
      rw [hxd]
      nlinarith [mul_lt_mul_of_pos_left h pi_pos]
    · intro h
      have H := mul_lt_mul_of_pos_right h hd
      rw [hxd] at H
      apply (mul_lt_mul_iff_right₀ pi_pos).mp
      nlinarith
  have eq1 : (2 * (i.val + j.val + 2) = n + 1) ↔ x = Real.pi / 2 := by
    have hl : (2 * (i.val + j.val + 2) = n + 1) ↔ s = d := by
      dsimp [s, d]
      exact_mod_cast (Iff.rfl : (2 * (i.val + j.val + 2) = n + 1) ↔ _)
    rw [hl]
    constructor
    · intro h
      apply (mul_left_inj' hd.ne').mp
      rw [hxd, h]
      ring
    · intro h
      rw [h] at hxd
      apply (mul_right_inj' pi_pos.ne').mp
      nlinarith
  have eq3 : (2 * (i.val + j.val + 2) = 3 * (n + 1)) ↔ x = Real.pi + Real.pi / 2 := by
    have hl : (2 * (i.val + j.val + 2) = 3 * (n + 1)) ↔ s = 3 * d := by
      dsimp [s, d]
      exact_mod_cast (Iff.rfl : (2 * (i.val + j.val + 2) = 3 * (n + 1)) ↔ _)
    rw [hl]
    constructor
    · intro h
      apply (mul_left_inj' hd.ne').mp
      rw [hxd, h]
      ring
    · intro h
      rw [h] at hxd
      apply (mul_right_inj' pi_pos.ne').mp
      nlinarith
  change signInt (Real.cos x) =
    (if 2 * (i.val + j.val + 2) < n + 1 ∨ 3 * (n + 1) < 2 * (i.val + j.val + 2) then 1
     else if 2 * (i.val + j.val + 2) = n + 1 ∨ 2 * (i.val + j.val + 2) = 3 * (n + 1)
       then 0 else -1)
  simp only [lt1, gt3, eq1, eq3]
  by_cases b₁ : x < Real.pi / 2
  · have h : 0 < Real.cos x := Real.cos_pos_of_mem_Ioo ⟨by linarith, b₁⟩
    simp [signInt, h, b₁]
  by_cases b₃ : Real.pi + Real.pi / 2 < x
  · have h : 0 < Real.cos x := by
      rw [← Real.cos_two_pi_sub x]
      exact Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
    simp [signInt, h, b₃]
  by_cases e₁ : x = Real.pi / 2
  · rw [if_neg (fun h => h.elim b₁ b₃), if_pos (Or.inl e₁)]
    simp [signInt, e₁]
  by_cases e₃ : x = Real.pi + Real.pi / 2
  · have h : Real.cos x = 0 := by
      rw [e₃, add_comm, Real.cos_add_pi, Real.cos_pi_div_two, neg_zero]
    rw [if_neg (fun h => h.elim b₁ b₃), if_pos (Or.inr e₃)]
    simp [signInt, h]
  have h : Real.cos x < 0 :=
    Real.cos_neg_of_pi_div_two_lt_of_lt (by rcases lt_trichotomy x (Real.pi / 2) with h | h | h <;> tauto)
      (by rcases lt_trichotomy x (Real.pi + Real.pi / 2) with h | h | h <;> tauto)
  simp [signInt, b₁, b₃, e₁, e₃, h.ne, not_lt_of_ge h.le]

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
theorem a_five : a 5 = -21 := by
  rw [a, comparisonForm]
  decide +kernel

end ChenPrimeTwo




namespace ChenPrimeTwo

open scoped BigOperators
open Finset

abbrev CornerIndex (m : ℕ) := Option (Fin m ⊕ Fin m)

def colVal {m : ℕ} : CornerIndex m → Fin (m + m + 1)
  | none => ⟨m, by omega⟩
  | some (.inl j) => ⟨j.val, by omega⟩
  | some (.inr j) => ⟨m + m - j.val, by omega⟩

def colDecode {m : ℕ} (j : Fin (m + m + 1)) : CornerIndex m :=
  if hl : j.val < m then some (.inl ⟨j.val, hl⟩)
  else if hm : j.val = m then none
  else some (.inr ⟨m + m - j.val, by have hj := j.isLt; omega⟩)

def colIndex (m : ℕ) : CornerIndex m ≃ Fin (m + m + 1) where
  toFun := colVal
  invFun := colDecode
  left_inv := by
    intro i
    rcases i with _ | (j | j)
    · simp [colDecode, colVal]
    · simp [colDecode, colVal, j.isLt]
    · let v := colVal (some (.inr j))
      have h₁ : ¬ v.val < m := by
        change ¬ m + m - j.val < m
        omega
      have h₂ : v.val ≠ m := by
        change m + m - j.val ≠ m
        omega
      change colDecode v = some (.inr j)
      unfold colDecode
      rw [dif_neg h₁, dif_neg h₂]
      simp only [Option.some.injEq, Sum.inr.injEq]
      apply Fin.ext
      dsimp [v, colVal]
      omega
  right_inv := by
    intro j
    unfold colDecode
    split_ifs with hl hm
    · rfl
    · apply Fin.ext
      exact hm.symm
    · apply Fin.ext
      dsimp [colVal]
      omega

def rowIndex (m : ℕ) : CornerIndex m ≃ Fin (m + m + 1) :=
  (Equiv.optionCongr (Equiv.sumCongr Fin.revPerm Fin.revPerm)).trans (colIndex m)

def correction {m : ℕ} (i j : Fin m) : ℤ :=
  if j.val < i.val then 2 else if j.val = i.val then 1 else 0

def correctionAt {m : ℕ} : CornerIndex m → CornerIndex m → ℤ
  | some (.inl i), some (.inl j) => correction i j
  | some (.inr i), some (.inr j) => correction i j
  | _, _ => 0

def cornerMatrix (m : ℕ) : Matrix (CornerIndex m) (CornerIndex m) ℤ :=
  fun i j => -1 + correctionAt i j

theorem cornerMatrix_eq {m : ℕ} (i j : CornerIndex m) :
    thresholdMatrix (m + m + 1) (rowIndex m i) (colIndex m j) = cornerMatrix m i j := by
  rcases i with _ | (i | i) <;> rcases j with _ | (j | j)
  all_goals
    simp [thresholdMatrix, rowIndex, colIndex, colVal, cornerMatrix, correctionAt, correction,
      Equiv.optionCongr, Equiv.sumCongr, Fin.revPerm, Fin.rev]
    first | omega | (split_ifs <;> omega)

theorem permanent_reindex {α β : Type*} [Fintype α] [DecidableEq α]
    [Fintype β] [DecidableEq β] (row col : β ≃ α) (A : Matrix α α ℤ) :
    (Matrix.of (fun i j => A (row i) (col j))).permanent = A.permanent := by
  calc
    (Matrix.of (fun i j => A (row i) (col j))).permanent =
        (Matrix.of (fun i j => A (col i) (col j))).permanent := by
      let B : Matrix β β ℤ := Matrix.of (fun i j => A (col i) (col j))
      have h : B.submatrix (row.trans col.symm) id =
          Matrix.of (fun i j => A (row i) (col j)) := by
        ext i j
        simp [B, Matrix.submatrix_apply]
      rw [← h]
      exact Matrix.permanent_permute_cols (row.trans col.symm) B
    _ = A.permanent := by
      unfold Matrix.permanent
      apply Fintype.sum_equiv (Equiv.permCongr col)
      intro σ
      apply Fintype.prod_equiv col
      intro j
      simp

theorem a_odd_eq_cornerMatrix (m : ℕ) :
    a (m + m + 1) = (cornerMatrix m).permanent := by
  rw [a, comparisonForm,
    ← permanent_reindex (rowIndex m) (colIndex m) (thresholdMatrix (m + m + 1))]
  congr 1
  ext i j
  exact cornerMatrix_eq i j


end ChenPrimeTwo


namespace ChenPrimeTwo

def castMatrix {α : Type*} (A : Matrix α α ℤ) : Matrix α α (ZMod 2) :=
  fun i j => (A i j : ZMod 2)

private theorem intSign_smul (u : ℤˣ) (x : ZMod 2) : u • x = x := by
  rcases Int.units_eq_one_or u with h | h <;> subst h <;> simp [CharTwo.neg_eq]

theorem castPermanent {α : Type*} [Fintype α] [DecidableEq α] (A : Matrix α α ℤ) :
    (A.permanent : ZMod 2) = (castMatrix A).det := by
  rw [Matrix.permanent, Matrix.det_apply, Int.cast_sum]
  exact Finset.sum_congr rfl (fun σ _ => by rw [Int.cast_prod, intSign_smul]; rfl)

theorem a_even_mod_two (m : ℕ) (hm : 0 < m) : a (2 * m) ≡ 0 [ZMOD 2] := by
  change a (2 * m) ≡ 0 [ZMOD ((2 : ℕ) : ℤ)]
  rw [← ZMod.intCast_eq_intCast_iff _ _ 2, Int.cast_zero, a, comparisonForm, castPermanent]
  have hall : castMatrix (thresholdMatrix (2*m)) = (fun _ _ => (1 : ZMod 2)) := by
    ext i j
    have hne : ¬ (2 * (i.val+j.val+2) = 2*m+1 ∨
        2 * (i.val+j.val+2) = 3*(2*m+1)) := by omega
    unfold castMatrix thresholdMatrix
    dsimp only
    simp only [hne, if_false]
    split_ifs <;> decide
  rw [hall]
  let i : Fin (2*m) := ⟨0, by omega⟩
  let j : Fin (2*m) := ⟨1, by omega⟩
  have hij : i ≠ j := by
    intro h
    have hc : (0 : ℕ) = 1 := congrArg Fin.val h
    omega
  exact Matrix.det_zero_of_row_eq hij rfl

private theorem correction_mod_two {m : ℕ} (i j : Fin m) :
    ((-1 + correction i j : ℤ) : ZMod 2) = (if i = j then 1 else 0) + 1 := by
  by_cases he : i = j
  · subst j
    simp only [correction, lt_irrefl, if_false, if_true]
    decide
  · have hne : j.val ≠ i.val := fun h => he (Fin.ext h.symm)
    by_cases hl : j.val < i.val <;> simp only [correction, he, hne, hl, if_true, if_false] <;> decide

theorem a_odd_mod_two (m : ℕ) : a (m + m + 1) ≡ 1 [ZMOD 2] := by
  change a (m + m + 1) ≡ 1 [ZMOD ((2 : ℕ) : ℤ)]
  rw [← ZMod.intCast_eq_intCast_iff _ _ 2, Int.cast_one, a_odd_eq_cornerMatrix, castPermanent]
  let S := Fin m ⊕ Fin m
  let e : Option S ≃ S ⊕ PUnit.{1} := Equiv.optionEquivSumPUnit S
  let B : Matrix S PUnit.{1} (ZMod 2) := fun _ _ => 1
  let C : Matrix PUnit.{1} S (ZMod 2) := fun _ _ => 1
  have hones (i j : S) : (B * C) i j = 1 := by
    rw [Matrix.mul_apply]
    simp [B, C]
  have hneg : ((-1 : ℤ) : ZMod 2) = 1 := by decide
  have hcorner (i j : Fin m) :
      1 + (correction i j : ZMod 2) = (if i = j then 1 else 0) + 1 := by
    simpa only [Int.cast_add, hneg] using correction_mod_two i j
  have hblocks :
      (castMatrix (cornerMatrix m)).submatrix e.symm e.symm =
        Matrix.fromBlocks (1 + B * C) B C 1 := by
    ext i j
    rcases i with (i | i) <;> rcases j with (j | j)
    · rcases i with (i | i) <;> rcases j with (j | j)
      all_goals
        simp [e, S, castMatrix, cornerMatrix, correctionAt, Matrix.one_apply, hones,
          hcorner, hneg]
    · simp [e, S, castMatrix, cornerMatrix, correctionAt, Matrix.fromBlocks, B, hneg]
    · simp [e, S, castMatrix, cornerMatrix, correctionAt, Matrix.fromBlocks, C, hneg]
    · simp [e, S, castMatrix, cornerMatrix, correctionAt, hneg, Matrix.one_apply]
  rw [← Matrix.det_submatrix_equiv_self e.symm, hblocks, Matrix.det_fromBlocks_one₂₂,
    add_sub_cancel_right, Matrix.det_one]

theorem a_prime_two_period (n : ℕ) (hn : 2 ≤ n) : a n ≡ a (n + 2) [ZMOD 2] := by
  let m := n/2
  have hm : 0 < m := by dsimp [m]; omega
  rcases Nat.mod_two_eq_zero_or_one n with h0 | h1
  · have hn0 : n = 2*m := by dsimp [m]; omega
    have hn2 : n+2 = 2*(m+1) := by omega
    rw [hn2, hn0]
    exact (a_even_mod_two m hm).trans (a_even_mod_two (m+1) (by omega)).symm
  · have hn1 : n = m+m+1 := by dsimp [m]; omega
    have hn2 : n+2 = (m+1)+(m+1)+1 := by omega
    rw [hn2, hn1]
    exact (a_odd_mod_two m).trans (a_odd_mod_two (m+1)).symm

theorem a_two : a 2 = 2 := by
  rw [a, comparisonForm]
  decide +kernel

end ChenPrimeTwo
