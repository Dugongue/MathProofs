import Mathlib.Data.Real.Basic
import Mathlib.Data.Finset.Max
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! A weighted graph extension of the spectral estimate for direct sums in
Alman, Conner, Michałek and Vassilevska Williams, *The sharp universal
exponent for asymptotic tensor rank* (Hexagon 2612.05793, § Direct sums).
For any graph of normalized pairwise bounds, three levels suffice for
exact optimization. This concerns the numerical spectral relaxation. -/

namespace HexSum

private theorem layer {ι : Type*} (s : Finset ι) (c a : ι → ℝ) (b : ℝ)
    (ha : ∀ i ∈ s, 0 ≤ a i ∧ a i ≤ b) :
    ∃ t : ℝ, 0 < t ∧
      (∑ i ∈ s, a i * c i) ≤ b * ∑ i ∈ s, if t ≤ a i then c i else 0 := by
  classical
  induction s using Finset.strongInductionOn generalizing a b with
  | _ s ih =>
    rcases s.eq_empty_or_nonempty with h | h
    · subst s
      exact ⟨1, one_pos, by simp⟩
    obtain ⟨j, hj, hm⟩ := s.exists_min_image a h
    have hj0 := (ha j hj).1
    obtain ⟨t, ht, hrec⟩ := ih (s.erase j) (Finset.erase_ssubset hj)
      (fun i => a i - a j) (b - a j) (by
        intro i hi
        have hi' := Finset.mem_of_mem_erase hi
        exact ⟨sub_nonneg.mpr (hm i hi'), by linarith [(ha i hi').2]⟩)
    have hstep : (∑ i ∈ s, (a i - a j) * c i) ≤
        (b - a j) * ∑ i ∈ s, if t + a j ≤ a i then c i else 0 := by
      rw [← Finset.add_sum_erase s _ hj, ← Finset.add_sum_erase s
        (fun i => if t + a j ≤ a i then c i else 0) hj]
      simp only [sub_self, zero_mul, zero_add, if_neg (not_le.mpr (show a j < t + a j by linarith))]
      simpa [not_le.mpr (show a j < t + a j by linarith), le_sub_iff_add_le] using hrec
    simp only [sub_mul, Finset.sum_sub_distrib] at hstep
    rw [← Finset.mul_sum] at hstep
    by_cases hc : (∑ i ∈ s, c i) ≤ ∑ i ∈ s, if t + a j ≤ a i then c i else 0
    · exact ⟨t + a j, by linarith, by linarith [mul_le_mul_of_nonneg_left hc hj0]⟩
    by_cases hz : a j = 0
    · exact ⟨t + a j, by linarith, by simpa [hz] using hstep⟩
    refine ⟨a j, lt_of_le_of_ne hj0 (Ne.symm hz), ?_⟩
    rw [Finset.sum_congr (s₁ := s) (s₂ := s) (g := c) rfl
      (show ∀ i ∈ s, (if a j ≤ a i then c i else 0) = c i from
        fun i hi => if_pos (hm i hi))]
    linarith [mul_le_mul_of_nonneg_left (le_of_not_ge hc)
      (sub_nonneg.mpr (ha j hj).2)]

theorem spectral_rounding {ι : Type*} (s : Finset ι) (E : ι → ι → Prop)
    (w x : ι → ℝ) (d : ℝ) (hd : 0 < d) (hu : d ≤ 1)
    (hw : ∀ i, 0 ≤ w i) (hx : ∀ i, 0 ≤ x i ∧ x i ≤ 1)
    (hp : ∀ i j, E i j → x i * x j ≤ d^2) :
    ∃ y : ι → ℝ, (∀ i, y i = 1 ∨ y i = d ∨ y i = d^2) ∧
      (∀ i j, E i j → y i * y j ≤ d^2) ∧
      (∑ i ∈ s, w i * x i) ≤ ∑ i ∈ s, w i * y i := by
  rcases hu.eq_or_lt with rfl | hu'
  · refine ⟨fun _ => 1, fun _ => Or.inl rfl, fun _ _ _ => by norm_num, ?_⟩
    exact Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (hx i).2 (hw i)
  let a := fun i => if d ≤ x i then x i - d else min (1 - d) ((d - x i) / d)
  let c := fun i => if d ≤ x i then (1 : ℝ) else -d
  have ha : ∀ i, 0 ≤ a i ∧ a i ≤ 1 - d := by
    intro i
    unfold a
    split
    · constructor <;> linarith [(hx i).2]
    · exact ⟨le_min (sub_nonneg.mpr hu)
        (div_nonneg (by linarith) hd.le), min_le_left _ _⟩
  obtain ⟨t, ht, hsum⟩ := layer s (fun i => w i * c i) a (1-d) (fun i _ => ha i)
  let y := fun i => d + (1 - d) * (if t ≤ a i then c i else 0)
  have hy : ∀ i, y i = 1 ∨ y i = d ∨ y i = d^2 := by
    intro i
    unfold y c
    split
    · split
      · left; ring
      · right; right; ring
    · right; left; ring
  have hlow (i : ι) (hi : ¬ d + t ≤ x i) : 0 ≤ y i ∧ y i ≤ d := by
    unfold y c
    split
    · rename_i h
      split
      · rename_i hx'
        simp only [a, if_pos hx'] at h
        linarith
      · constructor <;> nlinarith
    · constructor <;> linarith
  have hforce (i j : ι) (h : d + t ≤ x i) (p : x i * x j ≤ d^2) :
      y i * y j ≤ d^2 := by
    have hi : d ≤ x i := by linarith
    have hi0 : 0 < x i := by linarith
    have hchord : x j ≤ d - d * (x i - d) := by
      apply le_of_mul_le_mul_left _ hi0
      linarith [mul_nonneg hd.le
        (mul_nonneg (sub_nonneg.mpr (hx i).2) (sub_nonneg.mpr hi))]
    have hj : x j < d := by nlinarith
    have ai : t ≤ a i := by simp only [a, if_pos hi]; linarith
    have aj : t ≤ a j := by
      simp only [a, if_neg hj.not_ge]
      exact le_min (by linarith [(hx i).2]) ((le_div_iff₀ hd).mpr (by nlinarith))
    simp only [y, if_pos ai, if_pos aj, c, if_pos hi, if_neg hj.not_ge]
    exact le_of_eq (by ring)
  refine ⟨y, hy, ?_, ?_⟩
  · intro i j hij
    by_cases hi : d + t ≤ x i
    · exact hforce i j hi (hp i j hij)
    by_cases hj : d + t ≤ x j
    · rw [mul_comm]
      exact hforce j i hj (by rw [mul_comm]; exact hp i j hij)
    rw [sq]
    exact mul_le_mul (hlow i hi).2 (hlow j hj).2 (hlow j hj).1 hd.le
  calc
    _ ≤ ∑ i ∈ s, (w i * d + a i * (w i * c i)) := by
      refine Finset.sum_le_sum fun i _ => ?_
      have h : x i ≤ d + a i * c i := by
        unfold a c
        by_cases hi : d ≤ x i
        · simp only [if_pos hi]; linarith
        · simp only [if_neg hi]
          linarith [(le_div_iff₀ hd).mp
            (min_le_right (1 - d) ((d - x i) / d))]
      linarith [mul_le_mul_of_nonneg_left h (hw i)]
    _ ≤ _ := by
      rw [Finset.sum_add_distrib]
      refine (add_le_add (le_refl _) hsum).trans_eq ?_
      rw [Finset.mul_sum, ← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro i _
      unfold y
      split <;> ring


/-- A pairwise product bound of d² yields the sharp numerical envelope
max (p d) (1 + (p−1) d²). Constant d and one 1 among d²'s attain its arms. -/
theorem complete_bound {ι : Type*} (s : Finset ι) (x : ι → ℝ)
    (d : ℝ) (hd : 0 < d) (hu : d ≤ 1)
    (hx : ∀ i, 0 ≤ x i ∧ x i ≤ 1)
    (hp : ∀ i j, i ≠ j → x i * x j ≤ d^2) :
    (∑ i ∈ s, x i) ≤ max (s.card * d) (1 + ((s.card : ℝ) - 1) * d^2) := by
  classical
  obtain ⟨y, hy, he, hs⟩ := spectral_rounding s (· ≠ ·) (fun _ => 1) x d hd hu
    (fun _ => zero_le_one) hx hp
  simp only [one_mul] at hs
  apply hs.trans
  by_cases h : ∃ i ∈ s, y i = 1
  · obtain ⟨i, hi, hi'⟩ := h
    apply le_trans _ (le_max_right _ _)
    rw [← Finset.add_sum_erase s y hi, hi']
    have hcard : ((s.erase i).card : ℝ) + 1 = s.card := by
      exact_mod_cast Finset.card_erase_add_one hi
    calc
      _ ≤ 1 + ∑ _j ∈ s.erase i, d^2 := by
        apply add_le_add (le_refl _)
        apply Finset.sum_le_sum
        intro j hj
        simpa [hi'] using he j i (Finset.mem_erase.mp hj).1
      _ = _ := by rw [Finset.sum_const, nsmul_eq_mul, ← hcard]; ring
  · apply le_trans _ (le_max_left _ _)
    calc
      _ ≤ ∑ _i ∈ s, d := by
        apply Finset.sum_le_sum
        intro i hi
        rcases hy i with h1 | h1 | h1
        · exact (h ⟨i, hi, h1⟩).elim
        · exact h1.le
        · nlinarith
      _ = _ := by rw [Finset.sum_const, nsmul_eq_mul]

end HexSum

