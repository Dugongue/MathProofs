import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Data.ZMod.Basic

/-!
# Rigidity of integral wire approximations

In the two-site arithmetic tensor problem of OpenAI, *Arithmetic tensor
geometry*, §1, allow arbitrary multiples of q in each entry. At integral
precision the error matrix E is congruent to I − A. When q > 2 and A has
rank at most r, the only way to spend at most n − r units of squared error
is to erase exactly n − r diagonal entries. The threshold matters since
the errors 1 and −1 are congruent modulo 2.
-/

namespace ArithmeticWire

open Matrix Finset

theorem optimal_residual {n r q : ℕ} (hr : r ≤ n) (hq : 2 < q)
    (A E : Matrix (Fin n) (Fin n) ℤ) (ha : A.rank ≤ r)
    (hc : ∀ i j, (A i j : ZMod q) + (E i j : ZMod q) =
      (1 : Matrix (Fin n) (Fin n) (ZMod q)) i j) :
    (∑ i, ∑ j, (E i j).natAbs ^ 2) ≤ n - r ↔
      ∃ s : Finset (Fin n), s.card = n - r ∧
        ∀ i j, E i j = if i ∈ s ∧ i = j then 1 else 0 := by
  have : Fact (1 < q) := ⟨by omega⟩
  have count (s : Finset (Fin n)) :
      (∑ i, ∑ j, if i ∈ s ∧ i = j then 1 else 0 : ℕ) = s.card := by
    calc
      _ = ∑ i, if i ∈ s then 1 else 0 := by
        refine sum_congr rfl fun i _ => ?_
        by_cases hi : i ∈ s <;> simp [hi]
      _ = s.card := by simp
  constructor
  · intro he
    let cost := fun i => ∑ j, (E i j).natAbs ^ 2
    let t := univ.filter (fun i => cost i = 0)
    have clean (i) (hi : i ∈ t) (j) : E i j = 0 := by
      have hz : cost i = 0 := (mem_filter.mp hi).2
      have hj : (E i j).natAbs ^ 2 ≤ cost i :=
        single_le_sum (f := fun k => (E i k).natAbs ^ 2)
          (fun _ _ => Nat.zero_le _) (mem_univ _)
      rw [hz, Nat.le_zero] at hj
      simpa using hj
    have lower : r ≤ t.card := by
      have h : (tᶜ).card ≤ n - r := by
        calc
          _ = ∑ _i ∈ tᶜ, 1 := by simp
          _ ≤ ∑ i ∈ tᶜ, cost i := by
            refine sum_le_sum fun i hi => Nat.one_le_iff_ne_zero.mpr ?_
            simpa [t] using hi
          _ ≤ ∑ i, cost i := sum_le_sum_of_subset (subset_univ _)
          _ ≤ n - r := he
      rw [card_compl, Fintype.card_fin] at h
      omega
    -- On adjoining one row to the clean rows, its diagonal entry
    -- determines the entire determinant modulo q.
    have enlarged (i : Fin n) (hi : r < (insert i t).card) : (E i i : ZMod q) = 1 := by
      let u := insert i t
      let a : ↥u := ⟨i, mem_insert_self _ _⟩
      let B := A.submatrix (fun k : ↥u => k.val) (fun k : ↥u => k.val)
      let C := B.map (fun x => (x : ZMod q))
      have hz : B.det = 0 := by
        by_contra h
        have hu : u.card ≤ r := by
          rw [← Fintype.card_coe, ← rank_of_det_ne_zero h]
          exact (rank_submatrix_le A _ _).trans ha
        exact hi.not_ge hu
      have hrow : C = (1 : Matrix ↥u ↥u (ZMod q)).updateRow a (C a) := by
        ext k j
        by_cases hk : k = a
        · subst k
          rw [updateRow_self]
        · rw [updateRow_ne hk]
          have hkt : k.val ∈ t := (mem_insert.mp k.property).resolve_left
            (fun h => hk (Subtype.ext h))
          have h := hc k.val j.val
          rw [clean _ hkt, Int.cast_zero, add_zero] at h
          simpa [C, B, one_apply] using h
      have hdet : C.det = C a a := by
        have h := det_updateRow_sum (1 : Matrix ↥u ↥u (ZMod q)) a (C a)
        rw [← vecMul_eq_sum, vecMul_one, ← hrow, det_one, smul_eq_mul, mul_one] at h
        exact h
      have h0 : (A i i : ZMod q) = 0 := by
        change C a a = 0
        rw [← hdet, show C.det = (B.det : ZMod q) from (Int.cast_det B).symm, hz, Int.cast_zero]
      simpa [h0] using hc i i
    have upper : t.card ≤ r := by
      by_contra! h
      obtain ⟨i, hi⟩ := card_pos.mp (show 0 < t.card by omega)
      have h1 := enlarged i (by rwa [insert_eq_of_mem hi])
      simp [clean i hi] at h1
    have hsize : (tᶜ).card = n - r := by
      rw [card_compl, Fintype.card_fin, le_antisymm upper lower]
    have diagonalError (i) (hi : i ∈ tᶜ) : (E i i : ZMod q) = 1 := by
      apply enlarged
      rw [card_insert_of_notMem (mem_compl.mp hi)]
      omega
    refine ⟨tᶜ, hsize, fun i j => ?_⟩
    let target := fun i j => if i ∈ tᶜ ∧ i = j then 1 else 0
    have cell (i) (_ : i ∈ univ) (j) (_ : j ∈ univ) : target i j ≤ (E i j).natAbs ^ 2 := by
      unfold target
      split
      · rename_i h
        obtain ⟨hi, rfl⟩ := h
        have hn : E i i ≠ 0 := by
          intro h
          simpa [h] using diagonalError i hi
        exact Nat.one_le_iff_ne_zero.mpr (by simp [hn])
      · exact Nat.zero_le _
    have rows (i) (hi : i ∈ univ) : (∑ j, target i j) ≤ cost i :=
      sum_le_sum (cell i hi)
    have equal : (∑ i, ∑ j, target i j) = ∑ i, cost i := by
      refine le_antisymm (sum_le_sum rows) ?_
      exact he.trans_eq (hsize.symm.trans (count tᶜ).symm)
    have rowEq := (sum_eq_sum_iff_of_le rows).mp equal i (mem_univ i)
    have cellEq := (sum_eq_sum_iff_of_le (cell i (mem_univ i))).mp rowEq j (mem_univ j)
    by_cases h : i ∈ tᶜ ∧ i = j
    · rw [if_pos h]
      obtain ⟨hi, rfl⟩ := h
      have habs : (E i i).natAbs = 1 := by
        unfold target at cellEq
        rw [if_pos ⟨hi, rfl⟩] at cellEq
        simpa [Nat.pow_eq_one] using cellEq.symm
      have hsign : E i i = 1 ∨ E i i = -1 := by omega
      refine hsign.resolve_right fun hneg => ?_
      have heq := diagonalError i hi
      rw [hneg, Int.cast_neg, Int.cast_one] at heq
      have htwo : ((2 : ℕ) : ZMod q) = 0 := by
        rw [Nat.cast_two, one_add_one_eq_two.symm, ← neg_eq_iff_add_eq_zero]
        exact heq
      exact (Nat.le_of_dvd (by decide : 0 < 2) ((ZMod.natCast_eq_zero_iff _ _).mp htwo)).not_gt hq
    · rw [if_neg h]
      unfold target at cellEq
      rw [if_neg h] at cellEq
      simpa using cellEq.symm
  · rintro ⟨s, hs, hE⟩
    refine le_of_eq (Eq.trans ?_ ((count s).trans hs))
    refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
    rw [hE]
    split <;> simp

end ArithmeticWire

