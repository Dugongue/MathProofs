import Mathlib.Data.Matrix.Basis

namespace ThreeArrowRecovery

open Matrix

def shift (R : Type*) [Zero R] [One R] (n : ℕ) : Matrix (Fin (n+1)) (Fin (n+1)) R :=
  Matrix.of fun i j => if j.val = i.val + 1 then 1 else 0

theorem shift_pow_apply (R : Type*) [Semiring R] (n k : ℕ) (i j : Fin (n+1)) :
    ((shift R n) ^ k) i j = (if j.val = i.val + k then 1 else 0) := by
  induction k generalizing i j with
  | zero =>
      rw [pow_zero]
      by_cases h : j.val = i.val
      · have h' : j = i := Fin.ext h
        subst j
        simp
      · have h' : i ≠ j := fun e => h (congrArg Fin.val e.symm)
        simp [h, h']
  | succ k ih =>
      rw [pow_succ', Matrix.mul_apply]
      have hiLt := i.isLt
      have hjLt := j.isLt
      by_cases hi : i.val < n
      · let u : Fin (n+1) := ⟨i.val + 1, by omega⟩
        rw [Finset.sum_eq_single u]
        · have hr : u.val + k = i.val + (k+1) := by dsimp [u]; omega
          rw [ih, hr]
          simp [shift, u]
        · intro v _ hv
          have hv' : v.val ≠ i.val + 1 := fun e => hv (Fin.ext e)
          simp [shift, hv']
        · intro hu
          exact (hu (Finset.mem_univ u)).elim
      · have hj : j.val ≠ i.val + (k+1) := by omega
        rw [if_neg hj]
        apply Finset.sum_eq_zero
        intro v _
        have hvLt := v.isLt
        have hv : v.val ≠ i.val + 1 := by omega
        simp [shift, hv]

theorem recover_matrix_unit (R : Type*) [Semiring R] (n : ℕ) (i j : Fin (n+1)) :
    (shift R n) ^ (n - i.val) * Matrix.single (Fin.last n) (0 : Fin (n+1)) (1 : R) *
      (shift R n) ^ j.val = Matrix.single i j (1 : R) := by
  have hx : (shift R n) ^ (n - i.val) * Matrix.single (Fin.last n) (0 : Fin (n+1)) (1 : R)
      = Matrix.single i 0 1 := by
    ext a b
    by_cases hb : b = 0
    · subst b
      rw [Matrix.mul_single_apply_same, mul_one, shift_pow_apply, Matrix.single_apply]
      have hh : n = a.val + (n - i.val) ↔ i = a := by
        constructor
        · intro h
          apply Fin.ext
          have := i.isLt
          omega
        · rintro rfl
          have := i.isLt
          omega
      simp [Fin.val_last, hh]
    · rw [Matrix.mul_single_apply_of_ne (1 : R) (Fin.last n) (0 : Fin (n+1)) a b hb, Matrix.single_apply]
      simp [Ne.symm hb]
  rw [hx]
  ext a b
  by_cases ha : a = i
  · subst a
    rw [Matrix.single_mul_apply_same, one_mul, shift_pow_apply, Matrix.single_apply]
    by_cases h : j = b
    · subst b
      simp
    · have hv : b.val ≠ j.val := fun e => h (Fin.ext e.symm)
      simp [h, hv]
  · rw [Matrix.single_mul_apply_of_ne (1 : R) i (0 : Fin (n+1)) a b ha, Matrix.single_apply]
    simp [Ne.symm ha]

#print axioms ThreeArrowRecovery.recover_matrix_unit

end ThreeArrowRecovery