import Mathlib.Combinatorics.SetFamily.Shatter
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open Finset
open scoped BigOperators

namespace ManinSymbolic.Upper

abbrev Point := ℝ × ℝ

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def eval (normal : ι → Point) (offset : ι → ℝ) (i : ι) (z : Point) : ℝ :=
  (normal i).1 * z.1 + (normal i).2 * z.2 + offset i

noncomputable def signs (normal : ι → Point) (offset : ι → ℝ) (z : Point) : Finset ι := by
  classical exact univ.filter fun i => 0 ≤ eval normal offset i z

omit [DecidableEq ι] in
@[simp] theorem mem_signs {normal : ι → Point} {offset : ι → ℝ}
    {z : Point} {i : ι} : i ∈ signs normal offset z ↔ 0 ≤ eval normal offset i z := by
  classical simp [signs]

noncomputable def signFamily (normal : ι → Point) (offset : ι → ℝ) : Finset (Finset ι) := by
  classical exact univ.filter fun w => ∃ z, signs normal offset z = w

omit [DecidableEq ι] in
@[simp] theorem mem_signFamily {normal : ι → Point} {offset : ι → ℝ}
    {w : Finset ι} : w ∈ signFamily normal offset ↔ ∃ z, signs normal offset z = w := by
  classical simp [signFamily]

/-- Shattering forces linear independence of the normals, including for weak
sign tests. Opposite labels compare the two copies of the same affine sum. -/
theorem linearIndependent_of_shatters (normal : ι → Point) (offset : ι → ℝ)
    {s : Finset ι} (hs : (signFamily normal offset).Shatters s) :
    LinearIndependent ℝ (fun i : s => normal i.val) := by
  classical
  rw [Fintype.linearIndependent_iff]
  intro a ha
  let c (i : ι) : ℝ := if hi : i ∈ s then a ⟨i, hi⟩ else 0
  obtain ⟨wp, hp, hwp⟩ := hs (filter_subset (fun i => 0 ≤ c i) s)
  obtain ⟨wq, hq, hwq⟩ := hs (filter_subset (fun i => c i ≤ 0) s)
  obtain ⟨p, rfl⟩ := mem_signFamily.mp hp
  obtain ⟨q, rfl⟩ := mem_signFamily.mp hq
  have hp (i : s) : 0 ≤ eval normal offset i.val p ↔ 0 ≤ a i := by
    have h := Finset.ext_iff.mp hwp i.val
    simpa [i.property, c] using h
  have hq (i : s) : 0 ≤ eval normal offset i.val q ↔ a i ≤ 0 := by
    have h := Finset.ext_iff.mp hwq i.val
    simpa [i.property, c] using h
  have hfst := congrArg Prod.fst ha
  have hsnd := congrArg Prod.snd ha
  simp only [Prod.fst_sum, Prod.smul_fst, smul_eq_mul, Prod.fst_zero] at hfst
  simp only [Prod.snd_sum, Prod.smul_snd, smul_eq_mul, Prod.snd_zero] at hsnd
  have hsum (z : Point) :
      (∑ i : s, a i * eval normal offset i.val z) = ∑ i : s, a i * offset i.val := by
    simp only [eval, mul_add, ← mul_assoc, Finset.sum_add_distrib, ← Finset.sum_mul,
      hfst, hsnd, zero_mul, zero_add]
  have hdiff :
      (∑ i : s, (a i * eval normal offset i.val p - a i * eval normal offset i.val q)) = 0 := by
    rw [Finset.sum_sub_distrib, hsum, hsum, sub_self]
  have hnonneg (i : s) :
      0 ≤ a i * eval normal offset i.val p - a i * eval normal offset i.val q := by
    rcases le_total 0 (a i) with h | h
    · rcases h.eq_or_lt with he | hl
      · simp [← he]
      · exact sub_nonneg.mpr
          ((mul_nonpos_of_nonneg_of_nonpos h (le_of_lt (not_le.mp (fun H => hl.not_ge ((hq i).mp H))))).trans
            (mul_nonneg h ((hp i).mpr h)))
    · rcases h.eq_or_lt with he | hl
      · simp [he]
      · exact sub_nonneg.mpr
          ((mul_nonpos_of_nonpos_of_nonneg h ((hq i).mpr h)).trans
            (mul_nonneg_of_nonpos_of_nonpos h (le_of_lt (not_le.mp (fun H => hl.not_ge ((hp i).mp H))))))
  have heq := (Finset.sum_eq_zero_iff_of_nonneg (fun i _ => hnonneg i)).mp hdiff
  intro i
  rcases lt_trichotomy (a i) 0 with h | h | h
  · have hp' : eval normal offset i.val p < 0 := not_le.mp (fun H => h.not_ge ((hp i).mp H))
    have hpp := mul_pos_of_neg_of_neg h hp'
    have hpq := mul_nonpos_of_nonpos_of_nonneg h.le ((hq i).mpr h.le)
    linarith [heq i (mem_univ i)]
  · exact h
  · have hq' : eval normal offset i.val q < 0 := not_le.mp (fun H => h.not_ge ((hq i).mp H))
    have hpq := mul_neg_of_pos_of_neg h hq'
    have hpp := mul_nonneg h.le ((hp i).mpr h.le)
    linarith [heq i (mem_univ i)]

theorem signFamily_card (normal : ι → Point) (offset : ι → ℝ) :
    (signFamily normal offset).card ≤
      1 + Fintype.card ι + (Fintype.card ι).choose 2 := by
  have hv : (signFamily normal offset).vcDim ≤ 2 := by
    unfold Finset.vcDim
    refine Finset.sup_le ?_
    intro s hs
    have h := (linearIndependent_of_shatters normal offset (Finset.mem_shatterer.mp hs)).fintype_card_le_finrank
    simpa [Module.finrank_prod] using h
  have h₁ := (Finset.card_le_card_shatterer (signFamily normal offset)).trans
    (Finset.card_shatterer_le_sum_vcDim (𝒜 := signFamily normal offset))
  have h₂ : (∑ k ∈ Iic (signFamily normal offset).vcDim, (Fintype.card ι).choose k) ≤
      ∑ k ∈ Iic 2, (Fintype.card ι).choose k :=
    Finset.sum_le_sum_of_subset (Finset.Iic_subset_Iic.mpr hv)
  have he : (Iic (2 : ℕ) : Finset ℕ) = {0,1,2} := by decide
  rw [he] at h₂
  simpa [add_assoc] using h₁.trans h₂

end ManinSymbolic.Upper

