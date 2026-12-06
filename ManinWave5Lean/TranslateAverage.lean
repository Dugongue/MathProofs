import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure

/-!
# Finite crossing count in a translated measurable region

For each crossing, the shift sending it into a given region is measure preserving.
Summing the finitely many indicators therefore gives an exact expected count.
-/

open Set Filter MeasureTheory

namespace SymbolicCrossing

private noncomputable def hit {X : Type*} (Q : Set X) (g : X → X → X) (p τ : X) : ℝ :=
  (g p ⁻¹' Q).indicator 1 τ

/-- Exact averaging for a finite set of crossings under a normalized measure.
For a compact abelian group with probability Haar measure, use `g p τ = p - τ`. -/
theorem finite_hit_average {X : Type*} [MeasurableSpace X] (μ : Measure X)
    [IsProbabilityMeasure μ] (P : Finset X) (Q : Set X) (hQ : MeasurableSet Q)
    (g : X → X → X) (hg : ∀ p ∈ P, MeasurePreserving (g p) μ μ) :
    (∫ τ, ∑ p ∈ P, hit Q g p τ ∂μ) = (P.card : ℝ) * μ.real Q := by
  have hs (p : X) (hp : p ∈ P) : MeasurableSet (g p ⁻¹' Q) := (hg p hp).measurable hQ
  have hi (p : X) (hp : p ∈ P) : Integrable (hit Q g p) μ :=
    (integrable_const (1 : ℝ)).indicator (hs p hp)
  rw [integral_finsetSum P hi]
  calc
    ∑ p ∈ P, ∫ τ, hit Q g p τ ∂μ = ∑ _p ∈ P, μ.real Q := by
      refine Finset.sum_congr rfl fun p hp => ?_
      rw [show hit Q g p = (g p ⁻¹' Q).indicator 1 from rfl, integral_indicator_one (hs p hp)]
      exact congrArg ENNReal.toReal ((hg p hp).measure_preimage hQ.nullMeasurableSet)
    _ = _ := by simp [nsmul_eq_mul]

/-- An almost-everywhere word-count bound bounds the expectation, and hence gives an exact
multiplicative lower bound on the word count. -/
theorem finite_hit_average_le {X : Type*} [MeasurableSpace X] (μ : Measure X)
    [IsProbabilityMeasure μ] (P : Finset X) (Q : Set X) (hQ : MeasurableSet Q)
    (g : X → X → X) (hg : ∀ p ∈ P, MeasurePreserving (g p) μ μ) (B : ℝ)
    (hB : ∀ᵐ τ ∂μ, (∑ p ∈ P, (g p ⁻¹' Q).indicator (1 : X → ℝ) τ) ≤ B) :
    (P.card : ℝ) * μ.real Q ≤ B := by
  have hi (p : X) (hp : p ∈ P) : Integrable (hit Q g p) μ :=
    (integrable_const (1 : ℝ)).indicator ((hg p hp).measurable hQ)
  rw [← finite_hit_average μ P Q hQ g hg, ← show (∫ _ : X, B ∂μ) = B by simp]
  exact integral_mono_ae (integrable_finsetSum P hi) (integrable_const B) hB

open Classical in
/-- Count the crossings caught in the shifted union, pool the local crossing counts using
word separation, then average. The two finite comparisons are the geometric inputs. -/
theorem word_card_ge_crossing_density {X W R : Type*} [MeasurableSpace X] [Fintype R]
    (μ : Measure X) [IsProbabilityMeasure μ] (P : Finset X) (Q : Set X) (hQ : MeasurableSet Q)
    (g : X → X → X) (hg : ∀ p ∈ P, MeasurePreserving (g p) μ μ)
    (wordSet : Finset W) (rectangleCrossings : X → R → ℕ)
    (hcount : ∀ᵐ τ ∂μ, (P.filter fun p => g p τ ∈ Q).card ≤ ∑ r, rectangleCrossings τ r)
    (hwords : ∀ᵐ τ ∂μ, (∑ r, rectangleCrossings τ r) ≤ wordSet.card) :
    (P.card : ℝ) * μ.real Q ≤ (wordSet.card : ℝ) := by
  apply finite_hit_average_le μ P Q hQ g hg
  filter_upwards [hcount, hwords] with τ hτ hτ'
  simpa [Set.indicator_apply] using (Nat.cast_le.mpr (hτ.trans hτ') :
    ((P.filter fun p => g p τ ∈ Q).card : ℝ) ≤ (wordSet.card : ℝ))

open Classical in
/-- With the torus crossing count and rectangle area, the comparison gives exactly the
floor-and-binomial lower bound from the symbolic coding argument. -/
theorem torus_word_card_bound {X W R : Type*} [MeasurableSpace X] [Fintype R]
    (μ : Measure X) [IsProbabilityMeasure μ] (P : Finset X) (Q : Set X) (hQ : MeasurableSet Q)
    (g : X → X → X) (hg : ∀ p ∈ P, MeasurePreserving (g p) μ μ)
    (wordSet : Finset W) (rectangleCrossings : X → R → ℕ)
    (hcount : ∀ᵐ τ ∂μ, (P.filter fun p => g p τ ∈ Q).card ≤ ∑ r, rectangleCrossings τ r)
    (hwords : ∀ᵐ τ ∂μ, (∑ r, rectangleCrossings τ r) ≤ wordSet.card)
    (n : ℕ) (hc : P.card = 4 * (n / 80 + 1).choose 3)
    (ha : μ.real Q = (n / 20 : ℕ) / (4 * (n : ℝ))) :
    ((n / 20 : ℕ) : ℝ) / n * ((n / 80 + 1).choose 3 : ℕ) ≤ (wordSet.card : ℝ) := by
  have h := word_card_ge_crossing_density μ P Q hQ g hg wordSet rectangleCrossings hcount hwords
  rw [hc, ha, Nat.cast_mul] at h
  convert h using 1
  push_cast
  ring

/-- The exact floor-and-binomial factor makes the cubic constant explicit from n = 240. -/
theorem torus_factor_cubic (n : ℕ) (hn : 240 ≤ n) :
    (n : ℝ)^3 / (25 * 6 * 160^3) ≤
      ((n / 20 : ℕ) : ℝ) / n * ((n / 80 + 1).choose 3 : ℕ) := by
  let m := n / 80
  have hn0 : 0 < n := by omega
  have hm : 3 ≤ m := by dsimp [m]; omega
  have hM : n ≤ 25 * (n / 20) := by omega
  have hm' : n ≤ 160 * (m - 1) := by dsimp [m]; omega
  have hmsub : (m + 1) - 2 = m - 1 := by omega
  have h3 : (m + 1).choose 3 * 3 = (m + 1).choose 2 * (m - 1) := by
    simpa only [hmsub] using Nat.choose_succ_right_eq (m + 1) 2
  have h2 : (m + 1).choose 2 * 2 = (m + 1) * m := by
    simpa using Nat.choose_succ_right_eq (m + 1) 1
  have hchoose : 6 * (m + 1).choose 3 = (m + 1) * m * (m - 1) := by
    calc
      _ = ((m + 1).choose 3 * 3) * 2 := by ring
      _ = ((m + 1).choose 2 * 2) * (m - 1) := by rw [h3]; ring
      _ = _ := by rw [h2]
  have hchooseReal : (6 : ℝ) * ((m + 1).choose 3 : ℕ) =
      ((m + 1 : ℕ) : ℝ) * (m : ℝ) * ((m - 1 : ℕ) : ℝ) := by exact_mod_cast hchoose
  have hMreal : (1 / 25 : ℝ) ≤ ((n / 20 : ℕ) : ℝ) / n := by
    apply (le_div_iff₀ (by exact_mod_cast hn0)).mpr
    have h : (n : ℝ) ≤ 25 * ((n / 20 : ℕ) : ℝ) := by exact_mod_cast hM
    linarith
  have hmr : (n : ℝ) / 160 ≤ ((m - 1 : ℕ) : ℝ) := by
    apply (div_le_iff₀ (by norm_num)).mpr
    have h : (n : ℝ) ≤ 160 * ((m - 1 : ℕ) : ℝ) := by exact_mod_cast hm'
    linarith
  have hm0 : (0 : ℝ) ≤ (n : ℝ) / 160 := by positivity
  have hml : ((m - 1 : ℕ) : ℝ) ≤ (m : ℝ) := by exact_mod_cast (Nat.sub_le m 1)
  have hm1 : (m : ℝ) ≤ ((m + 1 : ℕ) : ℝ) := by exact_mod_cast (Nat.le_succ m)
  have hmPower : ((n : ℝ) / 160)^3 ≤
      ((m + 1 : ℕ) : ℝ) * (m : ℝ) * ((m - 1 : ℕ) : ℝ) := by
    rw [pow_succ, pow_two]
    exact mul_le_mul (mul_le_mul (hmr.trans (hml.trans hm1)) (hmr.trans hml) hm0 (by positivity))
      hmr hm0 (by positivity)
  have hchooseLow : ((n : ℝ) / 160)^3 / 6 ≤ ((m + 1).choose 3 : ℕ) :=
    (div_le_iff₀ (by norm_num)).mpr (by linarith)
  calc
    _ = (1 / 25 : ℝ) * (((n : ℝ) / 160)^3 / 6) := by ring
    _ ≤ _ := mul_le_mul hMreal hchooseLow (by positivity) (by positivity)

end SymbolicCrossing

#print axioms SymbolicCrossing.finite_hit_average
#print axioms SymbolicCrossing.finite_hit_average_le
#print axioms SymbolicCrossing.word_card_ge_crossing_density
#print axioms SymbolicCrossing.torus_word_card_bound
#print axioms SymbolicCrossing.torus_factor_cubic
