import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Analysis.Matrix.PosDef
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

open scoped BigOperators ComplexOrder Matrix

namespace SchattenPrefixes

variable {ι : Type*} [DecidableEq ι]

/-- A cost that can always be decreased by one deletion admits compatible optimal-bound
prefixes at every cardinality. The extension beyond the initial cardinality is constant. -/
theorem exists_nested_prefixes (cost : Finset ι → ℝ) (s : Finset ι)
    (step : ∀ u : Finset ι, 1 < u.card →
      ∃ i ∈ u, cost (u.erase i) ≤ cost u) :
    ∃ J : ℕ → Finset ι, J s.card = s ∧
      (∀ k, (J k).card = min k s.card) ∧
      (∀ k, J k ⊆ J (k + 1)) ∧
      (∀ k, 0 < k → k ≤ s.card → cost (J k) ≤ cost s) := by
  refine Finset.strongInductionOn s ?_
  · intro s ih
    by_cases hs : 1 < s.card
    · obtain ⟨i, hi, hcost⟩ := step s hs
      have herase := Finset.card_erase_of_mem hi
      obtain ⟨J, htop, hcard, hnest, hbound⟩ :=
        ih (s.erase i) (Finset.erase_ssubset hi)
      refine ⟨fun k ↦ if k < s.card then J k else s, by simp, ?_, ?_, ?_⟩
      · intro k
        by_cases hk : k < s.card
        · have hk' : k ≤ (s.erase i).card := by omega
          simp [hk, hcard, min_eq_left hk', min_eq_left hk.le]
        · simp [hk, min_eq_right (Nat.le_of_not_gt hk)]
      · intro k
        by_cases hk : k < s.card
        · by_cases hk' : k + 1 < s.card
          · simpa [hk, hk'] using hnest k
          · have hk0 : k = (s.erase i).card := by omega
            simp only [if_pos hk, if_neg hk']
            rw [hk0, htop]
            exact Finset.erase_subset i s
        · have hk' : ¬ k + 1 < s.card := by omega
          simp [hk, hk']
      · intro k hk0 hks
        by_cases hk : k < s.card
        · have hk' : k ≤ (s.erase i).card := by omega
          simpa [hk] using (hbound k hk0 hk').trans hcost
        · simp [hk]
    · refine ⟨fun k ↦ if k = 0 then ∅ else s, ?_, ?_, ?_, ?_⟩
      · by_cases h0 : s.card = 0
        · simp [Finset.card_eq_zero.mp h0]
        · simp [h0]
      · intro k
        by_cases hk : k = 0
        · simp [hk]
        · have hks : s.card ≤ k := by omega
          simp [hk, min_eq_right hks]
      · intro k
        by_cases hk : k = 0 <;> simp [hk]
      · intro k hk _
        simp [hk.ne']

variable {m n : Type*} [Fintype m] [Fintype n]

noncomputable def gramSum (A : ι → Matrix m n ℂ) (s : Finset ι) : Matrix n n ℂ :=
  ∑ i ∈ s, (A i)ᴴ * A i

private theorem gramSum_posSemidef (A : ι → Matrix m n ℂ) (s : Finset ι) :
    (gramSum A s).PosSemidef := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [gramSum, Matrix.PosSemidef.zero]
  | insert i s hi ih =>
    simpa [gramSum, Finset.sum_insert hi] using
      (Matrix.posSemidef_conjTranspose_mul_self (A i)).add ih

private theorem gram_trace_mul_nonneg (Y : Matrix n n ℂ) (hY : Y.PosSemidef)
    (B : Matrix m n ℂ) :
    0 ≤ (Matrix.trace (Y * (Bᴴ * B))).re := by
  have hpos := hY.conjTranspose_mul_mul_same Bᴴ
  have htr := hpos.trace_nonneg
  have htr' : 0 ≤ (Matrix.trace (B * Y * Bᴴ)).re := by
    simpa using (RCLike.nonneg_iff.mp htr).1
  rwa [Matrix.mul_assoc, Matrix.trace_mul_comm B (Y * Bᴴ), Matrix.mul_assoc] at htr'

/-- The fourth power of the Schatten 4 norm, expressed through a Gram matrix. -/
noncomputable def traceFourth (B : Matrix m n ℂ) : ℝ :=
  (Matrix.trace ((Bᴴ * B) * (Bᴴ * B))).re

omit [DecidableEq ι] [Fintype n] in
private theorem gram_finset_sum_eq (A : ι → Matrix m n ℂ)
    (horth : ∀ i j, i ≠ j → (A i)ᴴ * A j = 0) (s : Finset ι) :
    (∑ i ∈ s, A i)ᴴ * (∑ i ∈ s, A i) = gramSum A s := by
  classical
  rw [Matrix.conjTranspose_sum, Matrix.sum_mul]
  unfold gramSum
  refine Finset.sum_congr rfl fun i hi ↦ ?_
  rw [Matrix.mul_sum]
  exact Finset.sum_eq_single_of_mem i hi (fun j _ hj ↦ horth i j hj.symm)

private theorem delete_gram_square
    (A : ι → Matrix m n ℂ) (s : Finset ι) (hs : 1 < s.card) :
    ∃ i ∈ s,
      (Matrix.trace (gramSum A (s.erase i) * gramSum A (s.erase i))).re /
        ((s.erase i).card : ℝ) ≤
      (Matrix.trace (gramSum A s * gramSum A s)).re / (s.card : ℝ) := by
  let X := gramSum A s
  let Y (i : ι) := gramSum A (s.erase i)
  let c (M : Matrix n n ℂ) := (Matrix.trace (M * X)).re
  let B (i : ι) := (A i)ᴴ * A i
  have hsplit (i : ι) (hi : i ∈ s) : Y i + B i = X := by
    exact Finset.sum_erase_add _ _ hi
  have hsplitc (i : ι) (hi : i ∈ s) : c (Y i) + c (B i) = c X := by
    rw [← hsplit i hi]
    simp [c, add_mul, Matrix.trace_add]
  have hsumB : ∑ i ∈ s, c (B i) = c X := by
    unfold c X gramSum
    rw [Finset.sum_mul, Matrix.trace_sum]
    exact (map_sum Complex.reAddGroupHom _ _).symm
  have hcardr : 1 < (s.card : ℝ) := by exact_mod_cast hs
  have hchoose : ∃ i ∈ s, c X / (s.card : ℝ) ≤ c (B i) := by
    by_contra! h
    have hsne : s.Nonempty := Finset.card_pos.mp (by omega)
    have hlt : (∑ i ∈ s, c (B i)) < ∑ _ ∈ s, c X / (s.card : ℝ) :=
      Finset.sum_lt_sum_of_nonempty hsne h
    rw [hsumB, Finset.sum_const, nsmul_eq_mul] at hlt
    have hc0 : (s.card : ℝ) ≠ 0 := by linarith
    have heq : (s.card : ℝ) * (c X / (s.card : ℝ)) = c X := by
      field_simp
    rw [heq] at hlt
    exact (lt_irrefl _ hlt)
  obtain ⟨i, hi, hci⟩ := hchoose
  refine ⟨i, hi, ?_⟩
  have htr : (Matrix.trace (Y i * Y i)).re ≤ c (Y i) := by
    have hpos := gram_trace_mul_nonneg (Y i) (gramSum_posSemidef A _) (A i)
    dsimp only [c]
    rw [← hsplit i hi, mul_add, Matrix.trace_add, Complex.add_re]
    exact le_add_of_nonneg_right hpos
  have hcard : ((s.erase i).card : ℝ) + 1 = (s.card : ℝ) := by
    exact_mod_cast Finset.card_erase_add_one hi
  have hp : 0 < ((s.erase i).card : ℝ) := by linarith
  have heq : c X / (s.card : ℝ) * (s.card : ℝ) = c X :=
    div_mul_cancel₀ _ (by linarith)
  change (Matrix.trace (Y i * Y i)).re / ((s.erase i).card : ℝ) ≤ _
  apply (div_le_iff₀ hp).2
  change (Matrix.trace (Y i * Y i)).re ≤
    c X / (s.card : ℝ) * ((s.erase i).card : ℝ)
  have hmul : c X / (s.card : ℝ) * ((s.erase i).card : ℝ) +
      c X / (s.card : ℝ) = c X := by
    calc
      _ = c X / (s.card : ℝ) * (((s.erase i).card : ℝ) + 1) := by rw [mul_add, mul_one]
      _ = c X := by rw [hcard, heq]
  linarith [hsplitc i hi]

/-- Simultaneous sharp-exponent Schatten prefix upper bound at p = 4 for complex
rectangular matrices. A nested family of subsets of successive cardinalities
specifies an ordering. The inequality is raised to the fourth power. -/
theorem schatten_four_prefixes (A : ι → Matrix m n ℂ)
    (horth : ∀ i j, i ≠ j → (A i)ᴴ * A j = 0) (s : Finset ι) :
    ∃ J : ℕ → Finset ι, J s.card = s ∧
      (∀ k, (J k).card = min k s.card) ∧ (∀ k, J k ⊆ J (k + 1)) ∧
      (∀ k, 0 < k → k ≤ s.card →
        traceFourth (∑ i ∈ J k, A i) ≤
          (k / (s.card : ℝ)) * traceFourth (∑ i ∈ s, A i)) := by
  let cost (u : Finset ι) :=
    (Matrix.trace (gramSum A u * gramSum A u)).re / (u.card : ℝ)
  obtain ⟨J, htop, hcard, hnest, hcost⟩ :=
    exists_nested_prefixes cost s (delete_gram_square A)
  refine ⟨J, htop, hcard, hnest, ?_⟩
  intro k hk hks
  have hcardk := (hcard k).trans (min_eq_left hks)
  have hkr : 0 < (k : ℝ) := by exact_mod_cast hk
  have hc := hcost k hk hks
  dsimp only [cost] at hc
  rw [hcardk] at hc
  unfold traceFourth
  rw [gram_finset_sum_eq A horth, gram_finset_sum_eq A horth]
  refine ((div_le_iff₀ hkr).mp hc).trans_eq ?_
  ring

end SchattenPrefixes

#print axioms SchattenPrefixes.exists_nested_prefixes
#print axioms SchattenPrefixes.schatten_four_prefixes
