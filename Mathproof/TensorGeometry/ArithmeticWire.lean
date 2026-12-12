import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Data.ZMod.Basic

/-!
# Optimal integral approximation of one wire

In the two-site model of OpenAI, *Arithmetic tensor geometry*, §1, the target
is the identity and wire cost is logarithmic in rank. Here all entries are
integral. An arbitrary multiple of the modulus is free at every entry.
Even with this allowance, the exact minimum squared Frobenius error at rank
at most r is the dimension minus r, truncated at zero.
-/

namespace ArithmeticWire

open Matrix Finset

theorem integral_wire (n r e q : ℕ) (hq : 1 < q) :
    (∃ A G : Matrix (Fin n) (Fin n) ℤ, A.rank ≤ r ∧
      (∑ i, ∑ j, (((1 : Matrix (Fin n) (Fin n) ℤ) i j - A i j -
        (q : ℤ) * G i j).natAbs) ^ 2) ≤ e) ↔ n ≤ r + e := by
  constructor
  · rintro ⟨A, G, hr, he⟩
    let E := fun i j => (1 : Matrix (Fin n) (Fin n) ℤ) i j - A i j - (q : ℤ) * G i j
    let cost := fun i => ∑ j, (E i j).natAbs ^ 2
    let s := univ.filter (fun i => cost i = 0)
    have hs : (sᶜ).card ≤ e := by
      calc
        _ = ∑ _i ∈ sᶜ, 1 := by simp
        _ ≤ ∑ i ∈ sᶜ, cost i := by
          refine sum_le_sum fun i hi => Nat.one_le_iff_ne_zero.mpr ?_
          simpa [s] using hi
        _ ≤ ∑ i, cost i := sum_le_sum_of_subset (subset_univ _)
        _ ≤ e := he
    let B := A.submatrix (fun i : ↥s => i.val) (fun i : ↥s => i.val)
    have hm : B.map (fun x => (x : ZMod q)) = 1 := by
      ext i j
      have hz : cost i.val = 0 := (mem_filter.mp i.property).2
      have hj : (E i.val j.val).natAbs ^ 2 ≤ cost i.val :=
        single_le_sum (f := fun k => (E i.val k).natAbs ^ 2)
          (fun _ _ => Nat.zero_le _) (mem_univ _)
      rw [hz, Nat.le_zero] at hj
      have heq : E i.val j.val = 0 := by simpa using hj
      have hc := congrArg (fun x : ℤ => (x : ZMod q)) heq
      have hc' : ((A i.val j.val : ℤ) : ZMod q) =
          (if i.val = j.val then 1 else 0) := by
        symm
        simpa [E, one_apply, sub_eq_zero] using hc
      simpa [B, one_apply] using hc'
    have hd : B.det ≠ 0 := by
      have : Fact (1 < q) := ⟨hq⟩
      intro h
      have h' := Int.cast_det (R := ZMod q) B
      rw [h, Int.cast_zero, hm, det_one] at h'
      exact zero_ne_one h'
    have hcard : s.card ≤ r := by
      rw [← Fintype.card_coe, ← rank_of_det_ne_zero hd]
      exact (rank_submatrix_le A _ _).trans hr
    rw [card_compl, Fintype.card_fin] at hs
    omega
  · intro h
    obtain ⟨s, _, hs⟩ := exists_subset_card_eq
      (s := (univ : Finset (Fin n))) (n := min n r) (by simp)
    let A : Matrix (Fin n) (Fin n) ℤ := Matrix.of fun i j =>
      if i ∈ s then (1 : Matrix (Fin n) (Fin n) ℤ) i j else 0
    refine ⟨A, 0, ?_, ?_⟩
    · refine (A.rank_le_card_of_support_subset s ?_).trans (by omega)
      rw [Function.support_subset_iff']
      intro i hi
      change i ∉ s at hi
      funext j
      simp [Matrix.row, A, hi]
    · calc
        _ = ∑ i : Fin n, if i ∈ sᶜ then 1 else 0 := by
          refine sum_congr rfl fun i _ => ?_
          by_cases hi : i ∈ s
          · simp [A, hi]
          · simp [A, hi, one_apply, apply_ite Int.natAbs]
        _ = (sᶜ).card := by rw [sum_boole]; simp only [Nat.cast_id, filter_mem_eq_inter, univ_inter]
        _ ≤ e := by rw [card_compl, Fintype.card_fin]; omega

end ArithmeticWire

