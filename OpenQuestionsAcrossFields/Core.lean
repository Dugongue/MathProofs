import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace DeletionEntropy

theorem compression_pair (f : ℝ → ℝ)
    (hf : ConvexOn ℝ (Set.Ici 0) f) (c a b : ℝ)
    (hc : 0 ≤ c) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    f (c + a) + f (c + b) ≤ f (c + (a + b)) + f c := by
  by_cases hz : a + b = 0
  · have ha0 : a = 0 := by linarith
    have hb0 : b = 0 := by linarith
    simp [ha0, hb0]
  have hpos : 0 < a + b := lt_of_le_of_ne (add_nonneg ha hb) (fun h => hz h.symm)
  have hs : a / (a + b) + b / (a + b) = 1 := by
    field_simp
  have hAB : 0 ≤ a / (a + b) := div_nonneg ha hpos.le
  have hBA : 0 ≤ b / (a + b) := div_nonneg hb hpos.le
  have hC : c ∈ Set.Ici (0 : ℝ) := hc
  have hD : c + (a + b) ∈ Set.Ici (0 : ℝ) := add_nonneg hc hpos.le
  have h1 := hf.2 hC hD hBA hAB (show b / (a + b) + a / (a + b) = 1 by linarith)
  have h2 := hf.2 hC hD hAB hBA hs
  simp only [smul_eq_mul] at h1 h2
  have e1 : b / (a + b) * c + a / (a + b) * (c + (a + b)) = c + a := by
    field_simp
    <;> ring
  have e2 : a / (a + b) * c + b / (a + b) * (c + (a + b)) = c + b := by
    field_simp
    <;> ring
  rw [e1] at h1
  rw [e2] at h2
  calc
    _ ≤ _ := add_le_add h1 h2
    _ = (a / (a + b) + b / (a + b)) * (f c + f (c + (a + b))) := by ring
    _ = _ := by rw [hs, one_mul, add_comm]

theorem entropy_compression_pair (c a b : ℝ) (hc : 0 ≤ c) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    (c + a) * Real.log (c + a) + (c + b) * Real.log (c + b) ≤
      (c + (a + b)) * Real.log (c + (a + b)) + c * Real.log c :=
  compression_pair (fun x ↦ x * Real.log x) Real.convexOn_mul_log c a b hc ha hb

end DeletionEntropy
