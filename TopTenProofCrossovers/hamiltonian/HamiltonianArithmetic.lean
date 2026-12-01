import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Tactic

theorem hamiltonianProductGate (x y z e : ℤ) :
    (x + y)^2 + (z - e)^2 = (x - y)^2 + (z + e)^2 ↔ x * y = e * z := by
  constructor
  · intro h
    have h' : 4 * (x * y - e * z) = 0 := by linear_combination h
    exact sub_eq_zero.mp ((mul_eq_zero.mp h').resolve_left (by norm_num))
  · intro h
    linear_combination 4 * h

theorem noRationalSqrtTwoMultiple (r q : ℚ) (h : Real.sqrt 2 * (r : ℝ) = (q : ℝ)) :
    r = 0 := by
  by_contra hr
  have hreal : (r : ℝ) ≠ 0 := by exact_mod_cast hr
  apply irrational_sqrt_two
  refine ⟨q / r, ?_⟩
  push_cast
  exact (div_eq_iff hreal).2 h.symm

theorem hamiltonianTwoScaleNormSeparation (u v : ℝ) (a b c : ℚ)
    (h1 : u ^ 2 - v ^ 2 = (a : ℝ))
    (h2 : u - v = (b : ℝ) ∨ u + v = (b : ℝ))
    (h3 : Real.sqrt 2 * (u - v) = (c : ℝ) ∨
      Real.sqrt 2 * (u + v) = (c : ℝ)) :
    u ^ 2 = v ^ 2 := by
  have prod : (u - v) * (u + v) = (a : ℝ) := by linear_combination h1
  have finish (hz : u - v = 0 ∨ u + v = 0) : u ^ 2 = v ^ 2 := by
    apply sub_eq_zero.mp
    calc
      u ^ 2 - v ^ 2 = (u - v) * (u + v) := by ring
      _ = 0 := by rcases hz with h | h <;> simp [h]
  by_cases hb : b = 0
  · exact finish (by simpa [hb] using h2)
  have hb' : (b : ℝ) ≠ 0 := by exact_mod_cast hb
  have other (x y : ℝ) (hx : x = (b : ℝ)) (hm : x * y = (a : ℝ)) :
      y = ((a / b : ℚ) : ℝ) := by
    rw [hx, mul_comm] at hm
    push_cast
    exact (eq_div_iff hb').2 hm
  have rational_parts :
      ∃ r s : ℚ, u - v = (r : ℝ) ∧ u + v = (s : ℝ) := by
    rcases h2 with h | h
    · exact ⟨b, a / b, h, other _ _ h prod⟩
    · exact ⟨a / b, b, other _ _ h (by rw [mul_comm]; exact prod), h⟩
  obtain ⟨r, s, hr, hs⟩ := rational_parts
  rcases h3 with h | h
  · rw [hr] at h
    rw [noRationalSqrtTwoMultiple r c h, Rat.cast_zero] at hr
    exact finish (Or.inl hr)
  · rw [hs] at h
    rw [noRationalSqrtTwoMultiple s c h, Rat.cast_zero] at hs
    exact finish (Or.inr hs)
