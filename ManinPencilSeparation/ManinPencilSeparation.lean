import Mathproof.ManinOutputRestriction
import Mathlib.Tactic.FinCases

/-!
# Scalar adjoints of rectangular Kronecker pencils

For a pencil of width at least two the restriction argument is strictly
stronger on this family than searching for a rank-one scalar projection
after an adjoint. We prove scalarity of the full adjoint action and test
two minors of the resulting projection.
-/

namespace ManinBilinear.OutputRestriction

section Adjoint

variable {n : ℕ} (a : Adjoint (pencil (n+1)))

def coeff (i j : Fin (n+1)) : ℤ := right a (Pi.single i 1) j

theorem head_row (x : Fin (n+2) → ℤ) (i : Fin (n+1)) :
    left a x i.castSucc = ∑ j : Fin (n+1), x j.castSucc * coeff a i j := by
  have he := congrFun (adjoint_spec a x (Pi.single i 1)) 0
  change windows (left a x) (Pi.single i 1) 0 =
    windows x (right a (Pi.single i 1)) 0 at he
  simpa [windows, coeff, Pi.single_apply, mul_ite] using he

theorem tail_row (x : Fin (n+2) → ℤ) (i : Fin (n+1)) :
    left a x i.succ = ∑ j : Fin (n+1), x j.succ * coeff a i j := by
  have he := congrFun (adjoint_spec a x (Pi.single i 1)) 1
  change windows (left a x) (Pi.single i 1) 1 =
    windows x (right a (Pi.single i 1)) 1 at he
  simpa [windows, coeff, Pi.single_apply, mul_ite] using he

theorem head_entry (i j : Fin (n+1)) :
    left a (Pi.single j.castSucc 1) i.castSucc = coeff a i j := by
  rw [head_row]
  simp [Pi.single_apply, ite_mul]

theorem tail_entry (i j : Fin (n+1)) :
    left a (Pi.single j.succ 1) i.succ = coeff a i j := by
  rw [tail_row]
  simp [Pi.single_apply, ite_mul]

theorem shift_entry (i j : Fin n) :
    coeff a i.succ j.succ = coeff a i.castSucc j.castSucc := by
  exact (head_entry a i.succ j.succ).symm.trans (tail_entry a i.castSucc j.castSucc)

theorem zero_entry (i : Fin n) : coeff a i.succ 0 = 0 := by
  rw [← head_entry]
  change left a (Pi.single 0 1) i.castSucc.succ = 0
  rw [tail_row]
  simp

theorem last_entry (i : Fin n) : coeff a i.castSucc (Fin.last n) = 0 := by
  rw [← tail_entry]
  change left a (Pi.single (Fin.last (n+1)) 1) i.succ.castSucc = 0
  rw [head_row]
  simp

theorem lower_entry (i : Fin (n+1)) : ∀ j, j < i → coeff a i j = 0 := by
  induction i using Fin.induction with
  | zero => intro j hj; exact False.elim (Nat.not_lt_zero j.val hj)
  | succ i ih =>
    intro j hj
    induction j using Fin.cases with
    | zero => exact zero_entry a i
    | succ j =>
      rw [shift_entry]
      exact ih j.castSucc (Nat.lt_of_succ_lt_succ hj)

theorem upper_entry (j : Fin (n+1)) : ∀ i, i < j → coeff a i j = 0 := by
  induction j using Fin.reverseInduction with
  | last =>
    intro i hi
    induction i using Fin.lastCases with
    | last => omega
    | cast i => exact last_entry a i
  | cast j ih =>
    intro i hi
    induction i using Fin.lastCases with
    | last => exact False.elim (Nat.not_lt_of_ge j.isLt.le hi)
    | cast i =>
      rw [← shift_entry]
      exact ih i.succ (Nat.succ_lt_succ hi)

theorem diagonal_entry (i : Fin (n+1)) : coeff a i i = coeff a 0 0 := by
  induction i using Fin.induction with
  | zero => rfl
  | succ i ih => exact (shift_entry a i i).trans ih

theorem adjoint_scalar (y : Fin (n+1) → ℤ) :
    right a y = coeff a 0 0 • y := by
  have basis (i : Fin (n+1)) :
      right a (Pi.single i 1) = coeff a 0 0 • (Pi.single i 1) := by
    funext j
    change coeff a i j = _
    rcases lt_trichotomy i j with h | rfl | h
    · rw [upper_entry a j i h, Pi.smul_apply, Pi.single_eq_of_ne h.ne', smul_zero]
    · simp [diagonal_entry]
    · rw [lower_entry a i j h, Pi.smul_apply, Pi.single_eq_of_ne h.ne, smul_zero]
  have hy : y = ∑ i, y i • (Pi.single i (1 : ℤ) : Fin (n+1) → ℤ) := by
    funext j
    simp [Finset.sum_apply, Pi.single_apply, mul_ite]
  calc
    right a y = right a (∑ i, y i • Pi.single i 1) := congrArg (right a) hy
    _ = coeff a 0 0 • (∑ i, y i • (Pi.single i (1 : ℤ) : Fin (n+1) → ℤ)) := by
      rw [map_sum, Finset.smul_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [map_smul, basis, smul_comm]
    _ = coeff a 0 0 • y := congrArg (fun z => coeff a 0 0 • z) hy.symm

end Adjoint

section Separation

private theorem expand (F : (Fin 2 → ℤ) →ₗ[ℤ] ℤ) (z : Fin 2 → ℤ) :
    F z = z 0 * F (Pi.single 0 1) + z 1 * F (Pi.single 1 1) := by
  have hz : z = z 0 • Pi.single 0 1 + z 1 • Pi.single 1 1 := by
    funext t
    fin_cases t <;> simp
  exact (congrArg F hz).trans (by simp only [map_add, map_smul, smul_eq_mul])

/-- No adjoint exposes a rank-one scalar projection of a pencil of width
at least two. This includes the identity adjoint. -/
theorem no_compressed_slice {n : ℕ} (a : Adjoint (pencil (n+2)))
    (ℓ : (Fin 2 → ℤ) →ₗ[ℤ] ℤ) :
    ¬ ScalarSlice.RankOne ((pencil (n+2)).comp (left a)) ℓ := by
  rintro ⟨⟨x,y,hxy⟩,hm⟩
  let F : (Fin 2 → ℤ) →ₗ[ℤ] ℤ := coeff a 0 0 • ℓ
  let u := F (Pi.single 0 1)
  let v := F (Pi.single 1 1)
  have value (s : Fin (n+3) → ℤ) (t : Fin (n+2) → ℤ) :
      ℓ (((pencil (n+2)).comp (left a)) s t) =
        windows s t 0 * u + windows s t 1 * v := by
    rw [LinearMap.comp_apply, adjoint_spec a, adjoint_scalar, map_smul, map_smul]
    exact expand F (pencil (n+2) s t)
  have test (s : Fin (n+3) → ℤ) (i : Fin (n+2)) :
      ℓ (((pencil (n+2)).comp (left a)) s (Pi.single i 1)) =
        s i.castSucc * u + s i.succ * v := by
    rw [value]
    simp [windows, Pi.single_apply, mul_ite]
  let e (d : ℕ) (i : Fin (n+3)) : ℤ := if i.val = d then 1 else 0
  let i := (0 : Fin (n+1)).castSucc
  let j := (0 : Fin (n+1)).succ
  have hmod := Nat.mod_eq_of_lt (show 2 < n+3 by omega)
  have hu : u = 0 := by
    have h := hm (e 0) (Pi.single i 1) (e 1) (Pi.single j 1)
    simp only [test] at h
    simpa [e,i,j,hmod,mul_eq_zero] using h
  have hv : v = 0 := by
    have h := hm (e 1) (Pi.single i 1) (e 2) (Pi.single j 1)
    simp only [test] at h
    simpa [e,i,j,hmod,mul_eq_zero] using h
  exact hxy (by rw [value, hu, hv, mul_zero, mul_zero, add_zero])

end Separation
end ManinBilinear.OutputRestriction
