import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.Data.ZMod.Basic

/-!
# Integral wires with modified basis vectors

Consider the simultaneous integral approximation problem from OpenAI,
*Arithmetic tensor geometry*, §1. The target may differ from the identity
in up to r arbitrary rows or up to r arbitrary columns. If the modulus
does not divide its determinant, the minimum
squared error is max(n − r, 0). This includes block shears of unbounded height.

The lower bound uses only the determinant condition. It works even if the
determinant is a nonzero zero divisor modulo the modulus. The adjugate
is applied over the integers after incorporating the free correction.
-/

namespace ArithmeticWire

open Matrix Finset

theorem modified_wire {n r e q : ℕ} (_hq : 1 < q)
    (M : Matrix (Fin n) (Fin n) ℤ) (hd : ¬ (q : ℤ) ∣ M.det)
    (s : Finset (Fin n)) (hs : s.card ≤ r)
    (hM : (∀ i ∉ s, ∀ j, M i j = (1 : Matrix (Fin n) (Fin n) ℤ) i j) ∨
      (∀ j ∉ s, ∀ i, M i j = (1 : Matrix (Fin n) (Fin n) ℤ) i j)) :
    (∃ A G : Matrix (Fin n) (Fin n) ℤ, A.rank ≤ r ∧
      (∑ i, ∑ j, (M i j - A i j - (q : ℤ) * G i j).natAbs ^ 2) ≤ e) ↔
    n ≤ r + e := by
  constructor
  · rintro ⟨A, G, hr, he⟩
    let B := M - (q : ℤ) • G
    have hB : B.det ≠ 0 := by
      have hcast : B.map (fun x => (x : ZMod q)) = M.map (fun x => (x : ZMod q)) := by
        ext i j
        simp only [B, Matrix.map_apply, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul]
        simp
      intro h
      apply hd
      rw [← ZMod.intCast_zmod_eq_zero_iff_dvd, Int.cast_det, ← hcast, ← Int.cast_det, h]
      simp
    let cost := fun i => ∑ j, (M i j - A i j - (q : ℤ) * G i j).natAbs ^ 2
    let t := univ.filter (fun i => cost i = 0)
    have ht : (tᶜ).card ≤ e := by
      calc
        _ = ∑ _i ∈ tᶜ, 1 := by simp
        _ ≤ ∑ i ∈ tᶜ, cost i := by
          refine sum_le_sum fun i hi => Nat.one_le_iff_ne_zero.mpr ?_
          simpa [t] using hi
        _ ≤ ∑ i, cost i := sum_le_sum_of_subset (subset_univ _)
        _ ≤ e := he
    have clean (i : ↥t) (j : Fin n) : A i.val j = B i.val j := by
      have hz : cost i.val = 0 := (mem_filter.mp i.property).2
      have hj : (M i.val j - A i.val j - (q : ℤ) * G i.val j).natAbs ^ 2 ≤ cost i.val :=
        single_le_sum (f := fun k => (M i.val k - A i.val k - (q : ℤ) * G i.val k).natAbs ^ 2)
          (fun _ _ => Nat.zero_le _) (mem_univ _)
      rw [hz, Nat.le_zero] at hj
      have heq : M i.val j - A i.val j - (q : ℤ) * G i.val j = 0 := by simpa using hj
      simp only [B, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul]
      omega
    let C := (A * B.adjugate).submatrix (fun i : ↥t => i.val) (fun i : ↥t => i.val)
    have hC : C = B.det • (1 : Matrix ↥t ↥t ℤ) := by
      ext i j
      calc
        _ = (B * B.adjugate) i.val j.val := by simp only [C, submatrix_apply, mul_apply, clean]
        _ = _ := by rw [mul_adjugate]; simp [one_apply]
    have hdC : C.det ≠ 0 := by
      rw [hC, det_smul, det_one, mul_one]
      exact pow_ne_zero _ hB
    have hcard : t.card ≤ r := by
      rw [← Fintype.card_coe, ← rank_of_det_ne_zero hdC]
      exact (rank_submatrix_le _ _ _).trans ((rank_mul_le_left A B.adjugate).trans hr)
    rw [card_compl, Fintype.card_fin] at ht
    omega
  · intro h
    obtain ⟨t, hst, _, ht⟩ := exists_subsuperset_card_eq (subset_univ s)
      (show s.card ≤ min n r from le_min (by simpa using card_le_univ s) hs) (by simp)
    let P : Matrix (Fin n) (Fin n) ℤ := diagonal fun i => if i ∈ t then 1 else 0
    have hp : P.rank ≤ r := by
      refine (P.rank_le_card_of_support_subset t ?_).trans (by omega)
      rw [Function.support_subset_iff']
      intro i hi
      change i ∉ t at hi
      funext j
      simp [Matrix.row, P, diagonal_apply, hi]
    let A := M - (1 - P)
    have ha : A.rank ≤ r := by
      rcases hM with hrow | hcol
      · have heq : A = P * M := by
          ext i j
          by_cases hi : i ∈ t
          · simp [A, P, diagonal_mul, diagonal_apply, one_apply, hi]
          · have his : i ∉ s := fun h => hi (hst h)
            simp [A, P, diagonal_mul, diagonal_apply, one_apply, hi, hrow i his j]
        rw [heq]
        exact (rank_mul_le_left _ _).trans hp
      · have heq : A = M * P := by
          ext i j
          by_cases hj : j ∈ t
          · by_cases hij : i = j
            · subst i
              simp [A, P, mul_diagonal, hj]
            · simp [A, P, mul_diagonal, one_apply, hij, hj]
          · have hjs : j ∉ s := fun h => hj (hst h)
            by_cases hij : i = j
            · subst i
              simp [A, P, mul_diagonal, hj, hcol j hjs j]
            · simp [A, P, mul_diagonal, one_apply, hij, hj, hcol j hjs i]
        rw [heq]
        exact (rank_mul_le_right _ _).trans hp
    refine ⟨A, 0, ha, ?_⟩
    calc
      _ = ∑ i : Fin n, if i ∈ tᶜ then 1 else 0 := by
        refine sum_congr rfl fun i _ => ?_
        by_cases hi : i ∈ t
        · simp [A, P, diagonal_apply, one_apply, hi]
        · simp [A, P, diagonal_apply, one_apply, hi, apply_ite Int.natAbs]
      _ = (tᶜ).card := by rw [sum_boole]; simp only [Nat.cast_id, filter_mem_eq_inter, univ_inter]
      _ ≤ e := by rw [card_compl, Fintype.card_fin]; omega

end ArithmeticWire

