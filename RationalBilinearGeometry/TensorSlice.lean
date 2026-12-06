import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.NormNum.IsSquare

/-!
# Rank-one completion on two permutation supports

Index the cycles of the relative permutation by `C`. On a cycle of length
`n c`, the first slice prescribes the diagonal entries `a c i` and the second
prescribes the successor entries `b c i`. The last column coincides with the
first. Both slice factors are shared across all cycles.
-/

namespace Dec06TensorSlice

variable {K C : Type*} [Field K]

def admits (n : C → ℕ) (a b : C → ℕ → K) : Prop :=
  ∃ u v : K, u ≠ 0 ∧ v ≠ 0 ∧ ∃ row col : C → ℕ → K, ∀ c,
    col c (n c) = col c 0 ∧ ∀ i < n c,
      u * row c i * col c i = a c i ∧ v * row c i * col c (i + 1) = b c i

def ratioProduct (a b : ℕ → K) (k : ℕ) : K :=
  ∏ i ∈ Finset.range k, b i / a i

private theorem ratioProduct_succ (a b : ℕ → K) (k : ℕ) :
    ratioProduct a b (k+1) = ratioProduct a b k * (b k / a k) := by
  simp only [ratioProduct, Finset.prod_range_succ]

theorem cycleCriterion (n : C → ℕ) (a b : C → ℕ → K)
    (hn : ∀ c, 0 < n c) (ha : ∀ c i, i < n c → a c i ≠ 0)
    (hb : ∀ c i, i < n c → b c i ≠ 0) :
    admits n a b ↔ ∃ t : K, t ≠ 0 ∧ ∀ c, t ^ n c = ratioProduct (a c) (b c) (n c) := by
  constructor
  · rintro ⟨u, v, hu, hv, row, col, h⟩
    refine ⟨v / u, div_ne_zero hv hu, ?_⟩
    intro c
    obtain ⟨hend, he⟩ := h c
    have hcol : ∀ i < n c, col c i ≠ 0 := by
      intro i hi hz
      exact ha c i hi (by simpa [hz] using (he i hi).1.symm)
    have step (i : ℕ) (hi : i < n c) :
        (b c i / a c i) * col c i = (v / u) * col c (i+1) := by
      obtain ⟨hA, hB⟩ := he i hi
      field_simp [ha c i hi, hu]
      rw [← hA, ← hB]
      ring
    have prefixEq : ∀ k, k ≤ n c → ratioProduct (a c) (b c) k * col c 0 =
        (v / u) ^ k * col c k := by
      intro k hk
      induction k with
      | zero => simp [ratioProduct]
      | succ k ih =>
        rw [ratioProduct_succ, pow_succ]
        have hprev := ih (Nat.le_of_succ_le hk)
        have hstep := step k (Nat.lt_of_succ_le hk)
        calc
          _ = (ratioProduct (a c) (b c) k * col c 0) * (b c k / a c k) := by ring
          _ = ((v / u) ^ k) * ((b c k / a c k) * col c k) := by rw [hprev]; ring
          _ = _ := by rw [hstep]; ring
    have eqEnd := prefixEq (n c) le_rfl
    rw [hend] at eqEnd
    exact (mul_right_cancel₀ (hcol 0 (hn c)) eqEnd).symm
  · rintro ⟨t, ht, hroot⟩
    let col : C → ℕ → K := fun c i => ratioProduct (a c) (b c) i / t ^ i
    have hcol (c : C) (i : ℕ) (hi : i ≤ n c) : col c i ≠ 0 := by
      apply div_ne_zero _ (pow_ne_zero _ ht)
      apply Finset.prod_ne_zero_iff.mpr
      intro j hj
      have hj' := lt_of_lt_of_le (Finset.mem_range.mp hj) hi
      exact div_ne_zero (hb c j hj') (ha c j hj')
    refine ⟨1, t, one_ne_zero, ht, fun c i => a c i / col c i, col, ?_⟩
    intro c
    constructor
    · change ratioProduct (a c) (b c) (n c) / t ^ n c = ratioProduct (a c) (b c) 0 / t ^ 0
      rw [← hroot c, div_self (pow_ne_zero _ ht)]
      simp [ratioProduct]
    · intro i hi
      have hc := hcol c i (le_of_lt hi)
      constructor
      · simp [hc]
      · have hnext : col c (i+1) = col c i * (b c i / a c i) / t := by
          dsimp [col]
          rw [ratioProduct_succ, pow_succ]
          ring
        rw [hnext]
        field_simp [hc, ha c i hi, ht]

/-- A sum of `r` separable tensors interpolates both observed matchings. -/
def fits (r : ℕ) (n : C → ℕ) (a b : C → ℕ → K) : Prop :=
  ∃ u v : Fin r → K, ∃ row col : Fin r → C → ℕ → K,
    (∀ j c, col j c (n c) = col j c 0) ∧ ∀ c i, i < n c →
      (∑ j, u j * row j c i * col j c i) = a c i ∧
      (∑ j, v j * row j c i * col j c (i+1)) = b c i

/-- Minimum CP rank among all completions in cycle coordinates. -/
def minimumRank (r : ℕ) (n : C → ℕ) (a b : C → ℕ → K) : Prop :=
  fits r n a b ∧ ∀ k < r, ¬ fits k n a b

theorem fitsTwo (n : C → ℕ) (a b : C → ℕ → K) : fits 2 n a b := by
  refine ⟨fun j => if j = 0 then 1 else 0, fun j => if j = 0 then 0 else 1,
    fun j => if j = 0 then a else b, fun _ _ _ => 1, fun _ _ => rfl, ?_⟩
  intro c i _
  simp [Fin.sum_univ_two]

private theorem fitsOne_iff [Nonempty C] (n : C → ℕ) (a b : C → ℕ → K)
    (hn : ∀ c, 0 < n c) (ha : ∀ c i, i < n c → a c i ≠ 0)
    (hb : ∀ c i, i < n c → b c i ≠ 0) :
    fits 1 n a b ↔ admits n a b := by
  constructor
  · rintro ⟨u, v, row, col, hclose, h⟩
    obtain ⟨c⟩ := ‹Nonempty C›
    have h' (d : C) (i : ℕ) (hi : i < n d) :
        u 0 * row 0 d i * col 0 d i = a d i ∧
          v 0 * row 0 d i * col 0 d (i+1) = b d i := by
      simpa using h d i hi
    refine ⟨u 0, v 0, ?_, ?_, row 0, col 0, fun d => ⟨hclose 0 d, h' d⟩⟩
    · intro hz
      exact ha c 0 (hn c) (by simpa [hz] using (h' c 0 (hn c)).1.symm)
    · intro hz
      exact hb c 0 (hn c) (by simpa [hz] using (h' c 0 (hn c)).2.symm)
  · rintro ⟨u, v, _, _, row, col, h⟩
    exact ⟨fun _ => u, fun _ => v, fun _ => row, fun _ => col,
      fun _ c => (h c).1, fun c i hi => by simpa using (h c).2 i hi⟩

theorem minimumRankDichotomy [Nonempty C] (n : C → ℕ) (a b : C → ℕ → K)
    (hn : ∀ c, 0 < n c) (ha : ∀ c i, i < n c → a c i ≠ 0)
    (hb : ∀ c i, i < n c → b c i ≠ 0) :
    let roots := ∃ t : K, t ≠ 0 ∧ ∀ c, t ^ n c = ratioProduct (a c) (b c) (n c)
    (minimumRank 1 n a b ↔ roots) ∧ (minimumRank 2 n a b ↔ ¬ roots) := by
  dsimp only
  have hOne := (fitsOne_iff n a b hn ha hb).trans (cycleCriterion n a b hn ha hb)
  have hZero : ¬ fits 0 n a b := by
    rintro ⟨_, _, _, _, _, h⟩
    obtain ⟨c⟩ := ‹Nonempty C›
    exact ha c 0 (hn c) (by simpa using (h c 0 (hn c)).1.symm)
  constructor
  · exact ⟨fun h => hOne.mp h.1, fun h => ⟨hOne.mpr h, fun k hk => by
      have : k = 0 := by omega
      simpa [this] using hZero⟩⟩
  · refine ⟨fun h hr => h.2 1 (by decide) (hOne.mpr hr), fun hr => ⟨fitsTwo n a b, ?_⟩⟩
    intro k hk
    have cases : k = 0 ∨ k = 1 := by omega
    rcases cases with rfl | rfl
    · exact hZero
    · exact fun h => hr (hOne.mp h)

/-- Four positive observations: first-slice diagonal `(1,1)`, second-slice
successor entries `(2,1)`. -/
def shifted (_ : Unit) (i : ℕ) : K := if i = 0 then 2 else 1

private theorem exampleCriterion (K : Type*) [Field K] [CharZero K] :
    (minimumRank 1 (fun _ : Unit => 2) (fun _ _ => (1 : K)) shifted ↔
      ∃ t : K, t ^ 2 = 2) ∧
    (minimumRank 2 (fun _ : Unit => 2) (fun _ _ => (1 : K)) shifted ↔
      ¬ ∃ t : K, t ^ 2 = 2) := by
  have h := minimumRankDichotomy (K := K) (fun _ : Unit => 2) (fun _ _ => 1) shifted
    (fun _ => by decide) (fun _ _ _ => one_ne_zero)
    (fun _ i _ => by by_cases hi : i = 0 <;> simp [shifted, hi])
  have eqv : (∃ t : K, t ≠ 0 ∧ ∀ c : Unit, t ^ (2 : ℕ) =
      ratioProduct (fun _ => 1) (shifted c) 2) ↔ ∃ t : K, t ^ 2 = 2 := by
    have ratio (c : Unit) : ratioProduct (fun _ => (1 : K)) (shifted c) 2 = 2 := by
      simp [ratioProduct, shifted]
    constructor
    · rintro ⟨t, _, ht⟩
      exact ⟨t, (ht ()).trans (ratio ())⟩
    · rintro ⟨t, ht⟩
      refine ⟨t, ?_, fun c => ht.trans (ratio c).symm⟩
      rintro rfl
      norm_num at ht
  exact ⟨h.1.trans eqv, h.2.trans (not_congr eqv)⟩

theorem rationalRealGap :
    minimumRank 2 (fun _ : Unit => 2) (fun _ _ => (1 : ℚ)) shifted ∧
    minimumRank 1 (fun _ : Unit => 2) (fun _ _ => (1 : ℝ)) shifted := by
  constructor
  · apply (exampleCriterion ℚ).2.mpr
    rintro ⟨q, hq⟩
    have hn : ¬ IsSquare (2 : ℚ) := by norm_num
    exact hn ⟨q, by simpa [pow_two] using hq.symm⟩
  · exact (exampleCriterion ℝ).1.mpr ⟨Real.sqrt 2, Real.sq_sqrt (by norm_num)⟩

end Dec06TensorSlice
