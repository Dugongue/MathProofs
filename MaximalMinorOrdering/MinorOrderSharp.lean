import Mathlib

/-! Every strict order of the six absolute maximal minors of a real 2×4 matrix
is realizable. The order of the entries is (01, 02, 03, 12, 13, 23). -/

namespace MinorOrdering

/-- The six signed maximal minors, indexed by lexicographically ordered column pairs. -/
def maximalMinors24 (X : Matrix (Fin 2) (Fin 4) ℝ) : Fin 6 → ℝ :=
  let d (i j : Fin 4) := X 0 i * X 1 j - X 0 j * X 1 i
  ![d 0 1, d 0 2, d 0 3, d 1 2, d 1 3, d 2 3]

private theorem realize_signed (a b c d e f : ℝ) (ha : a ≠ 0)
    (h : a * f = b * e - c * d) :
    ∃ X : Matrix (Fin 2) (Fin 4) ℝ,
      maximalMinors24 X = ![a, b, c, d, e, f] := by
  refine ⟨!![1, 0, -d / a, -e / a; 0, a, b, c], ?_⟩
  funext i
  fin_cases i <;> simp [maximalMinors24]
  · field_simp
  · field_simp
  · field_simp [ha]
    nlinarith only [h]

private theorem realize_unsigned (v : Fin 6 → ℝ) (hv : ∀ i, 0 < v i)
    (h : v 0 * v 5 = v 1 * v 4 + v 2 * v 3 ∨
      v 1 * v 4 = v 0 * v 5 + v 2 * v 3 ∨
      v 2 * v 3 = v 0 * v 5 + v 1 * v 4) :
    ∃ X : Matrix (Fin 2) (Fin 4) ℝ, ∀ i, |maximalMinors24 X i| = v i := by
  rcases h with ha | hb | hc
  · obtain ⟨X, hX⟩ := realize_signed (v 0) (v 1) (-v 2) (v 3) (v 4) (v 5)
      (ne_of_gt (hv 0)) (by linear_combination ha)
    refine ⟨X, fun i => ?_⟩
    rw [hX]
    fin_cases i <;> simp [abs_of_pos (hv _)]
  · obtain ⟨X, hX⟩ := realize_signed (v 0) (v 1) (v 2) (v 3) (v 4) (v 5)
      (ne_of_gt (hv 0)) (by linear_combination -hb)
    refine ⟨X, fun i => ?_⟩
    rw [hX]
    fin_cases i <;> simp [abs_of_pos (hv _)]
  · obtain ⟨X, hX⟩ := realize_signed (-v 0) (v 1) (v 2) (v 3) (v 4) (v 5)
      (neg_ne_zero.mpr (ne_of_gt (hv 0))) (by linear_combination hc)
    refine ⟨X, fun i => ?_⟩
    rw [hX]
    fin_cases i <;> simp [abs_of_pos (hv _)]

private def partner (i : Fin 6) : Fin 6 := 5 - i

/-- An arbitrary strict order on the six two-column minors of a 2×4 real
matrix is realized by their distinct absolute values. -/
theorem realizes_every_order_24 (rank : Fin 6 → ℕ) (hrank : Function.Injective rank) :
    ∃ X : Matrix (Fin 2) (Fin 4) ℝ,
      ∀ i j, rank i < rank j ↔ |maximalMinors24 X i| < |maximalMinors24 X j| := by
  obtain ⟨k, _, hk⟩ := Finset.exists_max_image (Finset.univ : Finset (Fin 6)) rank
    Finset.univ_nonempty
  have hmax (i : Fin 6) : rank i ≤ rank k := hk i (Finset.mem_univ i)
  let scale : ℝ := 10 * ((rank k : ℝ) + 1)
  have hs : 0 < scale := by dsimp [scale]; positivity
  let w (i : Fin 6) : ℝ := 1 + (rank i : ℝ) / scale
  have hlo (i : Fin 6) : 1 ≤ w i := by
    exact le_add_of_nonneg_right (div_nonneg (Nat.cast_nonneg _) hs.le)
  have hhi (i : Fin 6) : w i ≤ 11 / 10 := by
    have hr : (rank i : ℝ) ≤ (rank k : ℝ) := by exact_mod_cast hmax i
    have hd : (rank i : ℝ) / scale ≤ 1 / 10 :=
      (div_le_iff₀ hs).2 (by dsimp [scale]; linarith)
    dsimp only [w]
    linarith
  have hpos (i : Fin 6) : 0 < w i := lt_of_lt_of_le zero_lt_one (hlo i)
  let total := w 0 * w 5 + w 1 * w 4 + w 2 * w 3
  let rest := total - w k * w (partner k)
  have hrest : 2 ≤ rest := by
    have h0 := one_le_mul_of_one_le_of_one_le (hlo 0) (hlo 5)
    have h1 := one_le_mul_of_one_le_of_one_le (hlo 1) (hlo 4)
    have h2 := one_le_mul_of_one_le_of_one_le (hlo 2) (hlo 3)
    fin_cases k
    · change 2 ≤ total - w 0 * w 5
      dsimp only [total]
      linarith
    · change 2 ≤ total - w 1 * w 4
      dsimp only [total]
      linarith
    · change 2 ≤ total - w 2 * w 3
      dsimp only [total]
      linarith
    · change 2 ≤ total - w 3 * w 2
      dsimp only [total]
      nlinarith
    · change 2 ≤ total - w 4 * w 1
      dsimp only [total]
      nlinarith
    · change 2 ≤ total - w 5 * w 0
      dsimp only [total]
      nlinarith
  let top := rest / w (partner k)
  have htop : 11 / 10 < top := by
    apply (lt_div_iff₀ (hpos (partner k))).2
    linarith [hhi (partner k)]
  let v (i : Fin 6) : ℝ := if i = k then top else w i
  have hv (i : Fin 6) : 0 < v i := by
    by_cases h : i = k
    · simp only [v, if_pos h]
      linarith
    · simpa only [v, if_neg h] using hpos i
  have hp : top * w (partner k) = rest := div_mul_cancel₀ _ (ne_of_gt (hpos _))
  have hbalance : v 0 * v 5 = v 1 * v 4 + v 2 * v 3 ∨
      v 1 * v 4 = v 0 * v 5 + v 2 * v 3 ∨
      v 2 * v 3 = v 0 * v 5 + v 1 * v 4 := by
    fin_cases k
    · left
      change top * w 5 = w 1 * w 4 + w 2 * w 3
      change top * w 5 = total - w 0 * w 5 at hp
      dsimp only [total] at hp
      linarith
    · right; left
      change top * w 4 = w 0 * w 5 + w 2 * w 3
      change top * w 4 = total - w 1 * w 4 at hp
      dsimp only [total] at hp
      linarith
    · right; right
      change top * w 3 = w 0 * w 5 + w 1 * w 4
      change top * w 3 = total - w 2 * w 3 at hp
      dsimp only [total] at hp
      linarith
    · right; right
      change w 2 * top = w 0 * w 5 + w 1 * w 4
      change top * w 2 = total - w 3 * w 2 at hp
      dsimp only [total] at hp
      nlinarith only [hp]
    · right; left
      change w 1 * top = w 0 * w 5 + w 2 * w 3
      change top * w 1 = total - w 4 * w 1 at hp
      dsimp only [total] at hp
      nlinarith only [hp]
    · left
      change w 0 * top = w 1 * w 4 + w 2 * w 3
      change top * w 0 = total - w 5 * w 0 at hp
      dsimp only [total] at hp
      nlinarith only [hp]
  obtain ⟨X, hX⟩ := realize_unsigned v hv hbalance
  refine ⟨X, fun i j => ?_⟩
  rw [hX i, hX j]
  have hlt (i : Fin 6) (hi : i ≠ k) : rank i < rank k :=
    lt_of_le_of_ne (hmax i) (fun h => hi (hrank h))
  have hVlt (i : Fin 6) : w i < top := (hhi i).trans_lt htop
  by_cases hi : i = k <;> by_cases hj : j = k
  · subst i
    subst j
    simp
  · subst i
    simp only [v, if_pos rfl, if_neg hj]
    exact iff_of_false (not_lt_of_ge (hmax j)) (not_lt_of_ge (hVlt j).le)
  · subst j
    simp only [v, if_neg hi, if_pos rfl]
    exact iff_of_true (hlt i hi) (hVlt i)
  · simp only [v, if_neg hi, if_neg hj, w, add_lt_add_iff_left,
      div_lt_div_iff_of_pos_right hs, Nat.cast_lt]

end MinorOrdering
