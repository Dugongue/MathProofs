import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Choose

namespace ManinRegisters

/-- Of n+1 consecutive bands of slopes, at least one contains no vertex. -/
private theorem emptyBand {V : Type} [Fintype V] (a r : V → ℤ)
    (hr : ∀ i, 0 < r i) (L : ℤ) (hL : 0 < L) :
    ∃ b : ℤ, 0 ≤ b ∧ b + L ≤ (Fintype.card V + 1 : ℤ) * L ∧
      ∀ i, a i < b * r i ∨ (b + L) * r i ≤ a i := by
  classical
  by_contra h
  have occ (t : Fin (Fintype.card V + 1)) :
      ∃ i, (t.val : ℤ) * L * r i ≤ a i ∧ a i < ((t.val : ℤ) * L + L) * r i := by
    by_contra hn
    apply h
    refine ⟨t.val * L, mul_nonneg (by omega) hL.le, ?_, ?_⟩
    · have ht : (t.val : ℤ) ≤ Fintype.card V := by omega
      linarith [mul_le_mul_of_nonneg_right ht hL.le]
    · intro i
      by_cases hi : (t.val : ℤ) * L * r i ≤ a i
      · exact Or.inr (le_of_not_gt fun hh => hn ⟨i, hi, hh⟩)
      · exact Or.inl (lt_of_not_ge hi)
  choose f hf using occ
  have step (s t : Fin (Fintype.card V + 1)) (hst : s.val < t.val) (he : f s = f t) : False := by
    have hs := (hf s).2
    rw [he] at hs
    have hl : (s.val : ℤ) * L + L ≤ t.val * L := by
      have ht : (s.val : ℤ) + 1 ≤ t.val := by omega
      linarith [mul_le_mul_of_nonneg_right ht hL.le]
    exact (not_lt_of_ge (le_trans (mul_le_mul_of_nonneg_right hl (hr (f t)).le) (hf t).1)) hs
  have hinj : Function.Injective f := by
    intro s t he
    exact Fin.ext (le_antisymm (le_of_not_gt (fun h' => step t s h' he.symm))
      (le_of_not_gt (fun h' => step s t h' he)))
  have bad := Fintype.card_le_of_injective f hinj
  rw [Fintype.card_fin] at bad
  omega

private theorem adjust (x r M b L : ℤ) (hr : 0 < r) (hm : 0 < M)
    (hb : 0 ≤ b) (ht : b + L ≤ M)
    (gap : x % (M * r) < b * r ∨ (b + L) * r ≤ x % (M * r)) :
    ∃ y, M * r ∣ y - x ∧ (b + L) * r ≤ y ∧ y < (b + M) * r := by
  have hp := mul_pos hm hr
  have hd : M * r ∣ x % (M * r) - x := by
    refine ⟨-(x / (M * r)), ?_⟩
    rw [Int.emod_def]
    ring
  rcases gap with h | h
  · refine ⟨x % (M * r) + M * r, ?_, ?_, ?_⟩
    · rw [add_sub_right_comm]
      obtain ⟨q, hq⟩ := hd
      exact ⟨q + 1, by rw [hq, mul_add, mul_one]⟩
    · exact le_trans (mul_le_mul_of_nonneg_right ht hr.le)
        (le_add_of_nonneg_left (Int.emod_nonneg _ hp.ne'))
    · rw [add_mul]
      exact add_lt_add_left h _
  · refine ⟨x % (M * r), hd, h, ?_⟩
    rw [add_mul]
    exact lt_of_lt_of_le (Int.emod_lt_of_pos _ hp)
      (le_add_of_nonneg_left (mul_nonneg hb hr.le))

/-- One congruence modulus gives simultaneous integer lifts on any graph.
    The representatives work at once for every bounded right hand side. -/
theorem determinantLifting {V : Type} [Fintype V] (x r : V → ℤ)
    (hr : ∀ i, 0 < r i) (K M : ℤ) (hk : 0 ≤ K)
    (hm : M = (Fintype.card V + 1 : ℤ) * (K + 1)) :
    ∃ y : V → ℤ, (∀ i, M * r i ∣ y i - x i) ∧
      ∀ i j (k : ℤ), -K ≤ k → k ≤ K →
        M * r i * r j ∣ x i * r j - r i * x j - k →
        y i * r j - r i * y j = k := by
  classical
  have hp : 0 < M := by
    rw [hm]
    exact mul_pos (by omega) (by omega)
  obtain ⟨b, hb, ht, gap⟩ := emptyBand (fun i => x i % (M * r i)) r hr (K+1) (by omega)
  rw [← hm] at ht
  choose y hy using fun i => adjust (x i) (r i) M b (K+1) (hr i) hp hb ht (gap i)
  refine ⟨y, fun i => (hy i).1, ?_⟩
  intro i j k hlo hhi hd
  have bound (s t : V) :
      y s * r t - r s * y t + K < M * r s * r t := by
    have h1 := mul_lt_mul_of_pos_right (hy s).2.2 (hr t)
    have h2 := mul_le_mul_of_nonneg_left (hy t).2.1 (hr s).le
    have h3 : 1 ≤ r s * r t := by have := mul_pos (hr s) (hr t); omega
    have h4 := mul_le_mul_of_nonneg_left h3 hk
    linarith
  obtain ⟨u, hu⟩ := (hy i).1
  obtain ⟨v, hv⟩ := (hy j).1
  obtain ⟨w, hw⟩ := hd
  have he : y i * r j - r i * y j - k = M * r i * r j * (w + u - v) := by
    linear_combination hw + r j * hu - r i * hv
  have hmij := mul_pos (mul_pos hp (hr i)) (hr j)
  have hzero : w + u - v = 0 := by
    rcases lt_trichotomy (w + u - v) 0 with hn | hz | hp'
    · have hm1 : w + u - v ≤ -1 := by omega
      linarith [bound j i, mul_le_mul_of_nonneg_left hm1 hmij.le]
    · exact hz
    · have hm1 : 1 ≤ w + u - v := by omega
      linarith [bound i j, mul_le_mul_of_nonneg_left hm1 hmij.le]
  rw [hzero, mul_zero] at he
  exact sub_eq_zero.mp he

end ManinRegisters
