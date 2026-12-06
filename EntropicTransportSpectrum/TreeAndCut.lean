import Mathlib.Tactic
import Mathlib.Algebra.Order.Chebyshev

namespace EntropicSpectrum

open scoped BigOperators

/-- Replacing a chord by its tree path bounds its Dirichlet energy.
The drops are signed and the edge weights may tie. -/
theorem path_energy {ι : Type*} (s : Finset ι) (drop weight : ι → ℝ)
    (w : ℝ) (hw : 0 ≤ w) (hpath : ∀ i ∈ s, w ≤ weight i) :
    w * (∑ i ∈ s, drop i)^2 ≤ (s.card : ℝ) * ∑ i ∈ s, weight i * (drop i)^2 := by
  have hCS : (∑ i ∈ s, drop i)^2 ≤ (s.card : ℝ) * ∑ i ∈ s, (drop i)^2 :=
    sq_sum_le_card_mul_sum_sq
  calc
    _ ≤ w * ((s.card : ℝ) * ∑ i ∈ s, (drop i)^2) :=
      mul_le_mul_of_nonneg_left hCS hw
    _ = (s.card : ℝ) * ∑ i ∈ s, w*(drop i)^2 := by rw [← Finset.mul_sum]; ring
    _ ≤ _ := by
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      exact Finset.sum_le_sum fun i hi => mul_le_mul_of_nonneg_right (hpath i hi) (sq_nonneg _)

/-- A shared minimum base rate on both sides of a balanced cut bounds the
unknown multiplicative jump g between the two sets of components. -/
theorem cut_jump {ι κ : Type*} [DecidableEq ι] (outgoing : Finset ι) (incoming : Finset κ)
    (f : ι → ℝ) (h : κ → ℝ) (i : ι) (hi : i ∈ outgoing)
    (g t l u : ℝ) (hg : 0 < g) (ht : 0 < t)
    (hpos : ∀ k ∈ outgoing, 0 ≤ f k) (hlow : g*l*t ≤ f i)
    (hhigh : ∀ k ∈ incoming, h k ≤ u*t/g)
    (hbal : ∑ k ∈ outgoing, f k = ∑ k ∈ incoming, h k) :
    g^2*l ≤ (incoming.card : ℝ)*u := by
  have hs := Finset.single_le_sum hpos hi
  have hu := Finset.sum_le_sum hhigh
  have hb : g*l*t ≤ (incoming.card : ℝ)*(u*t/g) := by
    calc
      _ ≤ f i := hlow
      _ ≤ _ := hs
      _ = _ := hbal
      _ ≤ _ := hu
      _ = _ := by simp
  have hmult := mul_le_mul_of_nonneg_right hb hg.le
  field_simp at hmult
  nlinarith [mul_pos (show 0 < t from ht) (show 0 < g from hg)]

end EntropicSpectrum
